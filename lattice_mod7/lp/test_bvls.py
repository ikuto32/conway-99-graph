"""Validation of the dual-vector LP bound on a graph that exists: the Berlekamp-van Lint-Seidel
graph srg(243,22,1,2) (t = 5 in the family srg(v, t^2-t+2, 1, 2); eigenvalues 22, 4, -5).

K = (-5)-eigenlattice, rank 110, even, min >= 22 (Lean: twenty_two_le_norm).
P = (4 I - A)/9 + (2/243) J,  243 z^T P z = 108 z.z - 27 z^T A z + 2 (sum z)^2,  K* = P Z^243.

Checks: (1) the graph is an srg(243,22,1,2); (2) the formulas for the numbers of induced
4-vertex subgraphs (which only use lambda = 1, mu = 2); (3) P z are pairwise distinct for z of
support <= 2 and (sampled) <= 4; (4) the true det K (via the Smith form of 243 P over Z/243);
(5) the LP lower bound for sqrt(det K) stays below the truth.
"""
import itertools, math, random, sys
import numpy as np
import mpmath as mp
import dual_lp as d


def bvls():
    # columns of a parity check matrix of the ternary Golay code: x^i mod g, g = x^5+x^4-x^3+x^2-1
    g = [-1, 0, 1, -1, 1]          # x^5 = -(x^4 - x^3 + x^2 - 1) = 1 - x^2 + x^3 - x^4  -> coefficients below
    red = [1, 0, -1, 1, -1]        # x^5 mod g, low degree first
    cols, cur = [], [1, 0, 0, 0, 0]
    for _ in range(11):
        cols.append(tuple(c % 3 for c in cur))
        top = cur[4]
        cur = [0] + cur[:4]
        cur = [(cur[i] + top * red[i]) % 3 for i in range(5)]
    verts = list(itertools.product(range(3), repeat=5))
    idx = {v: i for i, v in enumerate(verts)}
    A = np.zeros((243, 243), dtype=np.int64)
    for v in verts:
        for c in cols:
            for sgn in (1, 2):
                w = tuple((v[i] + sgn * c[i]) % 3 for i in range(5))
                A[idx[v], idx[w]] = 1
    return A


def formulas4(n, k):
    E, T = n * k // 2, n * k // 6
    P3 = n * (k * (k - 1) // 2) - 3 * T
    eS = 3 + 4 * (k - 2)
    eR = E - ((2 * k - 1) * k - eS)
    f = {"C4": (n * (n - 1) // 2 - E) // 2, "paw": 3 * T * (k - 2), "tri+K1": T * (n - 3 - 3 * (k - 2)),
         "claw": n * (math.comb(k, 3) - (k // 2) * (k - 2)), "P4": E * (k - 2) * (k - 3),
         "P3+K1": P3 * (n - 3 * k + 4), "2K2": E * eR // 2,
         "K2+2K1": E * (math.comb(n - 2 * k + 1, 2) - eR)}
    f["empty"] = math.comb(n, 4) - sum(f.values())
    return f


def classify(sub):
    """sub: 4x4 0/1 adjacency.  Returns the type name."""
    e = int(sub.sum()) // 2
    deg = sorted(sub.sum(axis=1))
    if e == 0: return "empty"
    if e == 1: return "K2+2K1"
    if e == 2: return "P3+K1" if deg == [0, 1, 1, 2] else "2K2"
    if e == 3:
        if deg == [1, 1, 1, 3]: return "claw"
        if deg == [1, 1, 2, 2]: return "P4"
        return "tri+K1"
    if e == 4: return "C4" if deg == [2, 2, 2, 2] else "paw"
    return "dense"


def smith_valuations(Q, p, e):
    """Valuations (capped at e) of the elementary divisors of the integer matrix Q over Z/p^e."""
    mod = p ** e
    M = [[int(x) % mod for x in row] for row in Q]
    n = len(M)
    vals = []

    def val(x):
        if x == 0: return e
        v = 0
        while x % p == 0:
            x //= p; v += 1
        return v

    for step in range(n):
        best = (e, None, None)
        for i in range(step, n):
            row = M[i]
            for j in range(step, n):
                if row[j]:
                    v = val(row[j])
                    if v < best[0]:
                        best = (v, i, j)
                        if v == 0: break
            if best[0] == 0: break
        v, pi, pj = best
        if pi is None:
            vals += [e] * (n - step)
            break
        M[step], M[pi] = M[pi], M[step]
        for row in M:
            row[step], row[pj] = row[pj], row[step]
        piv = M[step][step]
        unit = piv // p ** v
        inv = pow(unit, -1, mod)
        for i in range(step + 1, n):
            if M[i][step]:
                fac = (M[i][step] // p ** v) * inv % mod
                ri, rs = M[i], M[step]
                M[i] = [(ri[j] - fac * rs[j]) % mod for j in range(n)]
        # the pivot row has minimal valuation, so clearing the row does not change the rest
        for j in range(step + 1, n):
            M[step][j] = 0
        vals.append(v)
    return vals


if __name__ == "__main__":
    A = bvls()
    n, k = 243, 22
    J = np.ones((n, n), dtype=np.int64)
    assert (A == A.T).all() and (A.sum(axis=1) == k).all()
    assert (A @ A == (k - 2) * np.eye(n, dtype=np.int64) - A + 2 * J).all(), "not an srg(243,22,1,2)"
    print("BvLS graph: srg(243,22,1,2) confirmed")

    # (2) 4-vertex counts through vertex 0 (the graph is vertex transitive)
    cnt = {}
    for a, b, c in itertools.combinations(range(1, n), 3):
        ids = [0, a, b, c]
        t = classify(A[np.ix_(ids, ids)])
        cnt[t] = cnt.get(t, 0) + 1
    tot = {t: c * n // 4 for t, c in cnt.items()}
    f = formulas4(n, k)
    print("4-vertex counts (brute force):", tot)
    print("4-vertex counts (formulas)   :", f)
    assert tot == f
    f99 = formulas4(99, 14)
    print("formulas for (99,14):", f99)

    # (3) distinctness of P z
    Q = 108 * np.eye(n, dtype=np.int64) - 27 * A + 2 * J      # 243 P
    seen = {}
    for u in range(n):
        for s in (1, -1):
            seen.setdefault(tuple(s * Q[u]), []).append((u, s))
    for u, v in itertools.combinations(range(n), 2):
        for s1, s2 in itertools.product((1, -1), repeat=2):
            seen.setdefault(tuple(s1 * Q[u] + s2 * Q[v]), []).append((u, v, s1, s2))
    assert all(len(v) == 1 for v in seen.values())
    random.seed(1)
    for _ in range(200000):
        kk = random.choice((3, 4))
        sup = random.sample(range(n), kk)
        vec = sum(random.choice((1, -1)) * Q[u] for u in sup)
        seen.setdefault(tuple(vec), []).append(tuple(sorted(sup)))
    bad = [v for v in seen.values() if len(set(v)) > 1]
    print("distinctness: collisions among supports <= 2 (all) and 200000 random supports 3, 4:", len(bad))

    # (4) det K = index of {z : Q z = 0 mod 243}
    vals = smith_valuations(Q.tolist(), 3, 5)
    logdet3 = sum(5 - v for v in vals)
    print("valuations histogram:", {v: vals.count(v) for v in sorted(set(vals))}, " det K = 3^%d" % logdet3)
    true_sqrt = mp.mpf(3) ** (mp.mpf(logdet3) / 2)

    # (5) LP bound
    def form(zz, zAz, s):
        return 108 * zz - 27 * zAz + 2 * s * s
    for kmax in (0, 1, 2, 3):
        known = d._known(kmax, n, k, form) if kmax else {}
        for deg in (15, 23, 31):
            best = None
            for alpha in (0.3, 0.4, 0.5, 0.6, 0.8):
                r = d.solve(110, 22, deg, alpha, known, 243)
                if r and r[0] > 0 and (best is None or r[0] > best[0]):
                    best = (r[0], alpha)
            if best:
                print(f"kmax {kmax} deg {deg}: log3(det K) >= {float(2 * mp.log(best[0]) / mp.log(3)):.3f}"
                      f"   (truth {logdet3}; alpha {best[1]})", flush=True)
