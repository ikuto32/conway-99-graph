"""Eigenlattice / mod-7 checks for srg(99,14,1,2).  Standard library only.

Part 1 calibrates the general statements on known strongly regular graphs:
  * disc(K_theta) = E_theta Z^v / K_theta, where K_theta = V_theta ∩ Z^v,
  * rank_p(A - rI) = 1 + a_p when p || r-s, p ∤ v, p ∤ (k-r),
  * Milgram's formula  prod_p gamma_p = exp(2 pi i rank / 8)  for the even lattice K_theta,
    with the closed form for an elementary abelian odd p-part cross-checked by brute force.
Part 2 applies them to the parameters (99,14,1,2), where no graph is available:
  identities in span{I, A, J}, the forced 15 x 99 block, the Gauss sums, the Blichfeldt table.

Usage: python -I mod7_lattice_check.py [--big]     (--big adds Sp(4,5) and Sp(4,7))
"""
import cmath
import json
import math
import sys
from fractions import Fraction
from itertools import combinations, product
from pathlib import Path

BRUTE_LIMIT = 20000


# ---------------------------------------------------------------- graphs
def from_edges(n, edges):
    A = [[0] * n for _ in range(n)]
    for i, j in edges:
        A[i][j] = A[j][i] = 1
    return A


def triangular(n):
    pairs = list(combinations(range(n), 2))
    edges = [(i, j) for i, j in combinations(range(len(pairs)), 2)
             if set(pairs[i]) & set(pairs[j])]
    return from_edges(len(pairs), edges)


def complement(A):
    n = len(A)
    return [[0 if i == j else 1 - A[i][j] for j in range(n)] for i in range(n)]


def symplectic(q):
    """Collinearity graph of W(3,q), q prime: points of PG(3,q), adjacent iff perpendicular."""
    points = []
    for x in product(range(q), repeat=4):
        lead = next((c for c in x if c), None)
        if lead == 1:
            points.append(x)
    form = lambda x, y: (x[0] * y[1] - x[1] * y[0] + x[2] * y[3] - x[3] * y[2]) % q
    edges = [(i, j) for i, j in combinations(range(len(points)), 2)
             if form(points[i], points[j]) == 0]
    return from_edges(len(points), edges)


def sts13_block_graph():
    blocks = [frozenset(((i + d) % 13) for d in base) for base in ((0, 1, 4), (0, 2, 7))
              for i in range(13)]
    edges = [(i, j) for i, j in combinations(range(26), 2) if blocks[i] & blocks[j]]
    return from_edges(26, edges)


def srg_parameters(A):
    n = len(A)
    masks = [sum(1 << j for j in range(n) if A[i][j]) for i in range(n)]
    degrees = {bin(m).count("1") for m in masks}
    lam = {bin(masks[i] & masks[j]).count("1") for i in range(n) for j in range(i) if A[i][j]}
    mu = {bin(masks[i] & masks[j]).count("1") for i in range(n) for j in range(i) if not A[i][j]}
    assert len(degrees) == len(lam) == len(mu) == 1, "not strongly regular"
    k, lam, mu = degrees.pop(), lam.pop(), mu.pop()
    disc = (lam - mu) ** 2 + 4 * (k - mu)
    root = math.isqrt(disc)
    assert root * root == disc and (lam - mu + root) % 2 == 0, "eigenvalues are not integers"
    r, s = (lam - mu + root) // 2, (lam - mu - root) // 2
    f = Fraction(-k - s * (n - 1), r - s)
    assert f.denominator == 1
    return dict(v=n, k=k, lam=lam, mu=mu, r=r, s=s, f=int(f), g=n - 1 - int(f))


# ---------------------------------------------------------------- linear algebra
def rank_mod(M, p):
    rows = [[x % p for x in row] for row in M]
    rank, ncols = 0, len(rows[0])
    for col in range(ncols):
        piv = next((i for i in range(rank, len(rows)) if rows[i][col]), None)
        if piv is None:
            continue
        rows[rank], rows[piv] = rows[piv], rows[rank]
        inv = pow(rows[rank][col], -1, p)
        prow = rows[rank] = [x * inv % p for x in rows[rank]]
        for i in range(len(rows)):
            if i != rank and rows[i][col]:
                c = rows[i][col]
                rows[i] = [(x - c * y) % p for x, y in zip(rows[i], prow)]
        rank += 1
    return rank


def sym_diag_mod(S, p):
    """Diagonal entries of a congruence diagonalisation of a symmetric matrix over F_p, p odd.
    Their number is the rank; their product is the discriminant of the nondegenerate quotient."""
    n = len(S)
    S = [[x % p for x in row] for row in S]
    active, diag = list(range(n)), []
    while True:
        piv = next((i for i in active if S[i][i]), None)
        if piv is None:
            found = None
            for pos, i in enumerate(active):
                j = next((j for j in active[pos + 1:] if S[i][j]), None)
                if j is not None:
                    found = (i, j)
                    break
            if found is None:
                return diag
            i, j = found
            for t in range(n):
                S[i][t] = (S[i][t] + S[j][t]) % p
            for t in range(n):
                S[t][i] = (S[t][i] + S[t][j]) % p
            piv = i
        d = S[piv][piv]
        dinv = pow(d, -1, p)
        diag.append(d)
        active.remove(piv)
        prow = S[piv]
        for l in active:
            c = S[l][piv] * dinv % p
            if c:
                row = S[l]
                for t in active:
                    row[t] = (row[t] - c * prow[t]) % p


def kernel_lattice(M):
    """A Z-basis of {x in Z^n : M x = 0} (unimodular row reduction of [M^T | I])."""
    n, width = len(M[0]), len(M)
    rows = [[M[i][j] for i in range(width)] + [int(t == j) for t in range(n)] for j in range(n)]
    r = 0
    for col in range(width):
        while True:
            cand = [i for i in range(r, n) if rows[i][col]]
            if not cand:
                break
            piv = min(cand, key=lambda i: abs(rows[i][col]))
            rows[r], rows[piv] = rows[piv], rows[r]
            clean = True
            for i in range(r + 1, n):
                if rows[i][col]:
                    q = rows[i][col] // rows[r][col]
                    rows[i] = [x - q * y for x, y in zip(rows[i], rows[r])]
                    clean = clean and not rows[i][col]
            if clean:
                r += 1
                break
    return [row[width:] for row in rows[r:]]


def det_bareiss(M):
    M = [row[:] for row in M]
    n, sign, prev = len(M), 1, 1
    for k in range(n - 1):
        if M[k][k] == 0:
            swap = next((i for i in range(k + 1, n) if M[i][k]), None)
            if swap is None:
                return 0
            M[k], M[swap] = M[swap], M[k]
            sign = -sign
        for i in range(k + 1, n):
            for j in range(k + 1, n):
                M[i][j] = (M[i][j] * M[k][k] - M[i][k] * M[k][j]) // prev
        prev = M[k][k]
    return sign * M[-1][-1]


def factorize(m):
    out, d = {}, 2
    while d * d <= m:
        while m % d == 0:
            out[d] = out.get(d, 0) + 1
            m //= d
        d += 1
    if m > 1:
        out[m] = out.get(m, 0) + 1
    return out


def legendre(a, p):
    a %= p
    return 0 if a == 0 else (1 if pow(a, (p - 1) // 2, p) == 1 else -1)


# ---------------------------------------------------------------- discriminant forms
def idempotent(A, par, theta):
    """m and the integer matrix G = m E_theta for the eigenvalue theta in {r, s}."""
    v, k = par["v"], par["k"]
    other = par["s"] if theta == par["r"] else par["r"]
    ca = Fraction(1, theta - other)                     # coefficient of A
    ci = Fraction(-other, theta - other)                # coefficient of I
    cj = Fraction(-(k - other), (theta - other) * v)    # coefficient of J
    m = math.lcm(ca.denominator, ci.denominator, cj.denominator)
    a, i, j = int(ca * m), int(ci * m), int(cj * m)
    G = [[a * A[x][y] + (i if x == y else 0) + j for y in range(v)] for x in range(v)]
    return m, G


def gauss_bruteforce(G, m, p, e):
    """Order and normalised Gauss sum of the p-part {G x / p^e} of E Z^v / K, by enumeration.
    Returns (order, None) when the group is larger than BRUTE_LIMIT."""
    n, mod, c = len(G), p ** e, m // p ** e
    elems = {tuple([0] * n): 0}            # G x mod p^e  ->  numerator of q = num / p^e mod 2
    for u in range(n):
        gen = tuple(G[i][u] % mod for i in range(n))
        if gen in elems:
            continue
        layer = list(elems.items())
        while True:
            # q(y + g_u) = q(y) + q(g_u) + 2 c y_u,  q(g_u) = c G_uu / p^e
            layer = [(tuple((a + b) % mod for a, b in zip(vec, gen)),
                      (num + c * G[u][u] + 2 * c * vec[u]) % (2 * mod)) for vec, num in layer]
            if layer[0][0] in elems:
                break
            for vec, num in layer:
                assert vec not in elems
                elems[vec] = num
            if len(elems) > BRUTE_LIMIT:
                return None, None
        for vec, num in layer:                      # consistency of q on the closed-up coset
            assert elems[vec] == num, "q is not well defined"
    total = sum(cmath.exp(1j * math.pi * num / mod) for num in elems.values())
    return len(elems), total / math.sqrt(len(elems))


def gauss_closed_form(G, m, p):
    """Elementary abelian odd p-part (p || m): rank a, discriminant sign, normalised Gauss sum
    eps_p^a (2/p)^a (det T / p), where T = (m/p) G mod p."""
    c = m // p
    diag = sym_diag_mod([[c * x for x in row] for row in G], p)
    a = len(diag)
    disc = 1
    for d in diag:
        disc *= legendre(d, p)
    eps = 1 if p % 4 == 1 else 1j
    return a, disc, eps ** a * legendre(2, p) ** a * disc


def analyse(name, A, check_lattice=True):
    par = srg_parameters(A)
    v, k, r, s = par["v"], par["k"], par["r"], par["s"]
    report = dict(name=name, **par, lattices=[], rank_relation=[])
    ident = lambda t: [[A[x][y] - (t if x == y else 0) for y in range(v)] for x in range(v)]
    for p in factorize(r - s):
        generic = (r - s) % (p * p) != 0 and v % p != 0 and (k - r) % p != 0
        report["rank_relation"].append(dict(p=p, generic=generic, rank_p=rank_mod(ident(r), p)))
    for theta, rank in ((s, par["g"]), (r, par["f"])):
        m, G = idempotent(A, par, theta)
        entry = dict(theta=theta, rank=rank, m=m, parts=[])
        phase, complete, order = 1, True, 1
        for p, e in factorize(m).items():
            size, gamma = gauss_bruteforce(G, m, p, e)
            part = dict(p=p, e=e)
            if p > 2 and e == 1:
                a, disc, closed = gauss_closed_form(G, m, p)
                part.update(a=a, disc=disc)
                if gamma is not None:
                    assert size == p ** a and abs(gamma - closed) < 1e-9, (name, p, gamma, closed)
                    part["brute_force_agrees"] = True
                size, gamma = p ** a, closed
            if gamma is None:
                complete = False
            else:
                part["order"] = size
                part["gamma"] = [round(gamma.real, 9), round(gamma.imag, 9)]
                phase *= gamma
                order *= size
            entry["parts"].append(part)
        if complete:
            want = cmath.exp(2j * math.pi * rank / 8)
            entry["det"] = order
            entry["milgram_holds"] = abs(phase - want) < 1e-9
            if check_lattice and v <= 40:
                basis = kernel_lattice(ident(theta))
                assert len(basis) == rank
                gram = [[sum(x * y for x, y in zip(b, c)) for c in basis] for b in basis]
                entry["det_from_kernel_basis"] = det_bareiss(gram)
        report["lattices"].append(entry)
    low = report["lattices"][0]
    for rel in report["rank_relation"]:
        part = next((q for q in low["parts"] if q["p"] == rel["p"] and "a" in q), None)
        if part and rel["generic"]:
            rel["a_p"] = part["a"]
            rel["rank_equals_1_plus_a"] = rel["rank_p"] == 1 + part["a"]
    return report


# ---------------------------------------------------------------- srg(99,14,1,2)
def algebra_checks():
    """Identities in span{I, A, J} for A^2 = 12 I - A + 2 J, A J = 14 J, J^2 = 99 J."""
    F = Fraction

    def mul(x, y):
        a1, b1, c1 = x
        a2, b2, c2 = y
        bb = b1 * b2
        return (a1 * a2 + 12 * bb, a1 * b2 + b1 * a2 - bb,
                a1 * c2 + c1 * a2 + 2 * bb + 14 * (b1 * c2 + c1 * b2) + 99 * c1 * c2)

    P = (F(3, 7), F(-1, 7), F(1, 63))       # projection onto the (-4)-eigenspace
    Q = (F(4, 7), F(1, 7), F(-2, 77))       # projection onto the 3-eigenspace
    N = (-3, 1, 3)                          # A - 3I + 3J
    M = (-3, 1, 0)                          # A - 3I
    N2, M2 = mul(N, N), mul(M, M)
    return {
        "P^2=P": mul(P, P) == P, "Q^2=Q": mul(Q, Q) == Q, "PQ=0": mul(P, Q) == (0, 0, 0),
        "P+Q+J/99=I": tuple(x + y + z for x, y, z in zip(P, Q, (0, 0, F(1, 99)))) == (1, 0, 0),
        "trace P = 44": 99 * (P[0] + P[2]) == 44, "trace Q = 54": 99 * (Q[0] + Q[2]) == 54,
        "P_uu = 4/9": P[0] + P[2] == F(4, 9), "Q_uu = 6/11": Q[0] + Q[2] == F(6, 11),
        "63P integral": all((63 * x).denominator == 1 for x in P),
        "77Q integral": all((77 * x).denominator == 1 for x in Q),
        "N^2 = 0 mod 7": all(x % 7 == 0 for x in N2), "N^2": list(N2),
        "(A-3I)^2 = 2J mod 7": [x % 7 for x in M2] == [0, 0, 2], "(A-3I)^2": list(M2),
        "T = 9*63P = 3N mod 7": [9 * 63 * x % 7 for x in P] == [3 * x % 7 for x in N],
    }


def forced_block():
    """Rows of A for a vertex and its 14 neighbours: forced by lambda=1, mu=2 up to labelling.
    Vertex 0, neighbours 1..14 matched as {1,2},...,{13,14}; the 84 remaining vertices are the
    non-adjacent pairs of neighbours (each has v and exactly one more common neighbour)."""
    mate = lambda u: u + 1 if u % 2 else u - 1
    far = {pair: 15 + i for i, pair in enumerate(
        (x, y) for x, y in combinations(range(1, 15), 2) if mate(x) != y)}
    assert len(far) == 84
    rows = [[0] * 99 for _ in range(15)]
    for u in range(1, 15):
        rows[0][u] = 1
        rows[u][0] = rows[u][mate(u)] = 1
        for x in range(1, 15):
            if x not in (u, mate(u)):
                rows[u][far[tuple(sorted((u, x)))]] = 1
    assert all(sum(row) == 14 for row in rows)
    shifted = lambda cj: [[rows[i][j] - (3 if i == j else 0) + cj for j in range(99)]
                          for i in range(15)]
    return {"rank_F7 of 15x99 block of A-3I": rank_mod(shifted(0), 7),
            "rank_F7 of 15x99 block of A-3I+3J": rank_mod(shifted(3), 7),
            "rank_F7 of 15x15 principal block of A-3I+3J":
                rank_mod([row[:15] for row in shifted(3)], 7)}


def gauss_cyclic(order, num):
    """Normalised sum of exp(pi i q) over Z/order with q(k g) = k^2 num/order mod 2."""
    total = sum(cmath.exp(1j * math.pi * num * k * k / order) for k in range(order))
    return total / math.sqrt(order)


def target_tables():
    g3 = gauss_cyclic(9, 4)       # disc(K)_3  = Z/9  with q(g) = 4/9
    g11 = gauss_cyclic(11, 6)     # disc(K'')_11 = Z/11 with q(h) = 6/11
    allowed = []
    for a in range(0, 45):
        for disc in (1, -1):
            lhs_K = g3 * 1j ** a * disc                     # must equal exp(2 pi i 44/8) = -1
            lhs_K2 = g11 * 1j ** a * (-1) ** a * disc       # form on K'' is the negative one
            ok = abs(lhs_K + 1) < 1e-9 and abs(lhs_K2 - cmath.exp(2j * math.pi * 54 / 8)) < 1e-9
            # a = 0: the empty form has disc = +1.
            # a = 44: K = 7 K* at 7, so det T = 7^44/det(K) = 1/9, a square: disc = +1.
            if ok and not (a in (0, 44) and disc == -1):
                allowed.append((a, disc))
    blichfeldt = lambda n: 2 / math.pi * math.exp(2 / n * math.lgamma(2 + n / 2))
    table = []
    for a in range(0, 45, 2):
        bound = blichfeldt(44) * math.exp((math.log(9) + a * math.log(7)) / 44)
        bound2 = blichfeldt(54) * math.exp((math.log(11) + a * math.log(7)) / 54)
        table.append(dict(a=a, hermite_bound_min_K=round(bound, 3),
                          largest_even_norm_allowed=2 * math.floor(bound / 2),
                          hermite_bound_min_K2=round(bound2, 3),
                          largest_even_norm_allowed_K2=2 * math.floor(bound2 / 2)))
    return {"gamma_3": [round(g3.real, 9), round(g3.imag, 9)],
            "gamma_11": [round(g11.real, 9), round(g11.imag, 9)],
            "milgram_allowed_(a,disc)": allowed,
            "blichfeldt_gamma_44": round(blichfeldt(44), 6),
            "blichfeldt_gamma_54": round(blichfeldt(54), 6),
            "min_K_table": table}


def main():
    graphs = [("Petersen", complement(triangular(5))), ("T(5)", triangular(5)),
              ("T(7)", triangular(7)), ("T(8)", triangular(8)), ("T(9)", triangular(9)),
              ("T(12)", triangular(12)), ("T(13)", triangular(13)),
              ("STS(13) block graph", sts13_block_graph()), ("Sp(4,3)", symplectic(3))]
    if "--big" in sys.argv:
        graphs += [("Sp(4,5)", symplectic(5)), ("Sp(4,7)", symplectic(7))]
    out = {"calibration": [], "target": {}}
    for name, A in graphs:
        rep = analyse(name, A)
        out["calibration"].append(rep)
        print(f"{name}: v={rep['v']} k={rep['k']} r={rep['r']} s={rep['s']} "
              f"f={rep['f']} g={rep['g']}")
        for rel in rep["rank_relation"]:
            print("   ", rel)
        for lat in rep["lattices"]:
            parts = "; ".join(
                f"p={q['p']}^{q['e']}" + (f" a={q['a']} disc={q['disc']:+d}" if "a" in q else "")
                + (f" |D_p|={q['order']}" if "order" in q else " (too large)")
                for q in lat["parts"])
            print(f"    theta={lat['theta']:+d} rank={lat['rank']} m={lat['m']}: {parts}"
                  f" | det={lat.get('det')} kernel-basis det={lat.get('det_from_kernel_basis')}"
                  f" Milgram={lat.get('milgram_holds')}")
    out["target"]["algebra"] = algebra_checks()
    out["target"]["forced_block"] = forced_block()
    out["target"]["tables"] = target_tables()
    target = out["target"]
    print("algebra:", {k: v for k, v in target["algebra"].items()})
    print("forced block:", target["forced_block"])
    tables = target["tables"]
    print("gamma_3 =", tables["gamma_3"], " gamma_11 =", tables["gamma_11"])
    print("Milgram-allowed (a, disc):", tables["milgram_allowed_(a,disc)"])
    print("Blichfeldt gamma_44 <=", tables["blichfeldt_gamma_44"],
          " gamma_54 <=", tables["blichfeldt_gamma_54"])
    print("  a  min(K)<=  even   min(K'')<=  even")
    for row in tables["min_K_table"]:
        print(f"{row['a']:3d}  {row['hermite_bound_min_K']:8.3f}  {row['largest_even_norm_allowed']:4d}"
              f"  {row['hermite_bound_min_K2']:9.3f}  {row['largest_even_norm_allowed_K2']:4d}")
    Path(__file__).with_suffix(".json").write_text(json.dumps(out, indent=1, default=str))


if __name__ == "__main__":
    main()
