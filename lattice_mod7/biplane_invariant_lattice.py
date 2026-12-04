"""The part of the eigenlattices that the biplane configuration determines outright.

Assume the norm-14 configuration (S+, S-, T, F) of the note sits in an srg(99,14,1,2) with
adjacency A.  Let W be the space of vectors that are arbitrary on the 14 vertices of S and
equal to alpha(p) + beta(L) on the T vertex with point p and line L, and constant on F.
dim W = 28, W is A-invariant, and the action of A on W is completely determined by the
configuration (section 11 of the note).  So K ∩ W and K'' ∩ W are explicit lattices.

Checks:
  * the derived action satisfies A^2 = 12 I - A + 2 J on W (consistency of the derivation),
  * every vector of K ∩ W must have even norm >= 14 (Lean: fourteen_le_norm, even_norm),
    and a norm-14 vector must be a biplane configuration (norm_eq_fourteen_structure),
  * every vector of K'' ∩ W must have even norm >= 12 (twelve_le_norm_three).
A violation would exclude the configuration.

Usage: python -I biplane_invariant_lattice.py
"""
import itertools
import json
import sys
from fractions import Fraction
from pathlib import Path

HERE = Path(__file__).resolve().parent
sys.path.insert(0, str(HERE))
sys.path.insert(0, str(HERE / "sat"))
from mod7_lattice_check import kernel_lattice, det_bareiss  # noqa: E402
from biplane_extension import LINES, layout  # noqa: E402

T, F = layout()
CELL = {t: (p, li) for (kind, p, li), t in T.items()}


def basis_vectors():
    """28 integer vectors of length 99: e_s (14), tau_p (7), kappa_L for L < 6, phi."""
    vecs, names = [], []
    for s in range(14):
        v = [0] * 99
        v[s] = 1
        vecs.append(v)
        names.append(f"e{s}")
    for p in range(7):
        vecs.append([1 if CELL.get(u, (None, None))[0] == p else 0 for u in range(99)])
        names.append(f"tau{p}")
    for li in range(6):
        vecs.append([1 if CELL.get(u, (None, None))[1] == li else 0 for u in range(99)])
        names.append(f"kappa{li}")
    vecs.append([1 if u in F else 0 for u in range(99)])
    names.append("phi")
    return vecs, names


def image_under_A(c):
    """A applied to sum of c_s e_s + alpha_p tau_p + beta_L kappa_L (7 lines) + c_phi phi,
    returned as the 99-vector.  Uses only facts forced by the configuration."""
    cs, alpha, beta, cphi = c
    out = [Fraction(0)] * 99
    on = lambda p, li: p in LINES[li]
    # S+ vertex p: neighbours are the blocks B_L with p not on L and the row T_p
    for p in range(7):
        out[p] = sum(cs[7 + li] for li in range(7) if not on(p, li)) \
            + sum((1 + on(p, li)) * (alpha[p] + beta[li]) for li in range(7))
    for li in range(7):
        out[7 + li] = sum(cs[p] for p in range(7) if not on(p, li)) \
            + sum((1 + on(p, li)) * (alpha[p] + beta[li]) for p in range(7))
    # T vertex t at (q, M): neighbours q, B_M, and in T:
    #   #neighbours in row T_p    = 2 - [p = q] - [p not on M]
    #   #neighbours in column T^L = 2 - [L = M] - [q not on L]
    # A vector alpha(p)+beta(L) on T is  sum_p alpha_p tau_p + sum_L beta_L kappa_L.
    for t, (q, M) in CELL.items():
        val = cs[q] + cs[7 + M] + 3 * cphi
        val += sum(alpha[p] * (2 - (p == q) - (not on(p, M))) for p in range(7))
        val += sum(beta[L] * (2 - (L == M) - (not on(q, L))) for L in range(7))
        out[t] = val
    # F vertex: 14 neighbours in T, two in every row and two in every column
    for f in F:
        out[f] = 2 * sum(alpha) + 2 * sum(beta)
    return out


def coordinates(vec):
    """Coordinates of a vector of W in the 28-basis (kappa_6 eliminated), or None."""
    cs = [vec[s] for s in range(14)]
    cell_value = {}
    for t, cell in CELL.items():
        if cell_value.setdefault(cell, vec[t]) != vec[t]:
            return None
    if len({vec[f] for f in F}) != 1:
        return None
    alpha = [cell_value[(p, 6)] for p in range(7)]          # beta_6 := 0
    beta = [cell_value[(0, li)] - alpha[0] for li in range(6)]
    for (p, li), val in cell_value.items():
        if val != alpha[p] + (beta[li] if li < 6 else 0):
            return None
    return cs + alpha + beta + [vec[F[0]]]


def lll(basis, gram_of):
    """Textbook LLL with exact rationals on integer row vectors (delta = 3/4)."""
    b = [row[:] for row in basis]
    dot = lambda x, y: sum(a * c for a, c in zip(x, y))
    n = len(b)

    def gso():
        bs, mu = [], [[Fraction(0)] * n for _ in range(n)]
        for i in range(n):
            v = [Fraction(x) for x in b[i]]
            for j in range(i):
                mu[i][j] = dot(b[i], bs[j]) / dot(bs[j], bs[j])
                v = [x - mu[i][j] * y for x, y in zip(v, bs[j])]
            bs.append(v)
        return bs, mu

    k = 1
    bs, mu = gso()
    while k < n:
        for j in range(k - 1, -1, -1):
            q = round(mu[k][j])
            if q:
                b[k] = [x - q * y for x, y in zip(b[k], b[j])]
                bs, mu = gso()
        if dot(bs[k], bs[k]) >= (Fraction(3, 4) - mu[k][k - 1] ** 2) * dot(bs[k - 1], bs[k - 1]):
            k += 1
        else:
            b[k], b[k - 1] = b[k - 1], b[k]
            bs, mu = gso()
            k = max(k - 1, 1)
    return b


def short_vectors(basis, bound):
    """All nonzero lattice vectors (up to sign) of squared norm <= bound (Fincke-Pohst)."""
    dot = lambda x, y: sum(a * c for a, c in zip(x, y))
    n = len(basis)
    bs, mu = [], [[Fraction(0)] * n for _ in range(n)]
    for i in range(n):
        v = [Fraction(x) for x in basis[i]]
        for j in range(i):
            mu[i][j] = dot(basis[i], bs[j]) / dot(bs[j], bs[j])
            v = [x - mu[i][j] * y for x, y in zip(v, bs[j])]
        bs.append(v)
    norms = [dot(v, v) for v in bs]
    found, coeff = [], [0] * n

    def rec(i, remaining):
        if i < 0:
            if any(coeff):
                vec = [sum(coeff[j] * basis[j][t] for j in range(n)) for t in range(len(basis[0]))]
                lead = next(x for x in vec if x)
                if lead > 0:
                    found.append(vec)
            return
        centre = -sum(coeff[j] * mu[j][i] for j in range(i + 1, n))
        # (c - centre)^2 * norms[i] <= remaining
        import math
        radius = math.isqrt(int(remaining / norms[i] * 10 ** 12)) / 10 ** 6 + 1e-6
        lo, hi = math.ceil(float(centre) - radius), math.floor(float(centre) + radius)
        for c in range(lo, hi + 1):
            cost = (c - centre) ** 2 * norms[i]
            if cost <= remaining:
                coeff[i] = c
                rec(i - 1, remaining - cost)
        coeff[i] = 0

    rec(n - 1, Fraction(bound))
    return found


def main():
    vecs, names = basis_vectors()
    dot = lambda x, y: sum(a * c for a, c in zip(x, y))
    # matrix of A on W in the 28-basis
    M = [[0] * 28 for _ in range(28)]
    for j in range(28):
        cs = [1 if j == s else 0 for s in range(14)]
        alpha = [1 if j == 14 + p else 0 for p in range(7)]
        beta = [1 if j == 21 + li else 0 for li in range(6)] + [0]
        img = image_under_A((cs, alpha, beta, 1 if j == 27 else 0))
        col = coordinates(img)
        assert col is not None, f"image of {names[j]} leaves W"
        assert all(Fraction(x).denominator == 1 for x in col)
        for i in range(28):
            M[i][j] = int(col[i])
    # consistency: A^2 = 12 - A + 2J on W, where J v = (sum of v) * all-ones
    ones = coordinates([1] * 99)
    sums = [sum(v) for v in vecs]
    M2 = [[sum(M[i][k] * M[k][j] for k in range(28)) for j in range(28)] for i in range(28)]
    consistent = all(M2[i][j] == 12 * (i == j) - M[i][j] + 2 * ones[i] * sums[j]
                     for i in range(28) for j in range(28))
    report = {"A^2 = 12I - A + 2J holds on W": consistent}
    for theta, floor_norm, label in ((-4, 14, "K∩W"), (3, 12, "K''∩W")):
        shifted = [[M[i][j] - theta * (i == j) for j in range(28)] for i in range(28)]
        coords = kernel_lattice(shifted)
        lattice = [[sum(c[j] * vecs[j][t] for j in range(28)) for t in range(99)] for c in coords]
        lattice = lll(lattice, None)
        gram = [[dot(x, y) for y in lattice] for x in lattice]
        short = short_vectors(lattice, floor_norm + 6)
        by_norm = {}
        for v in short:
            by_norm.setdefault(dot(v, v), []).append(v)
        entry = dict(rank=len(lattice), det=det_bareiss(gram),
                     reduced_basis_norms=sorted(gram[i][i] for i in range(len(lattice))),
                     counts_up_to_sign={n: len(vs) for n, vs in sorted(by_norm.items())},
                     required_minimum=floor_norm,
                     violation=any(n < floor_norm or n % 2 for n in by_norm))
        if theta == -4 and 14 in by_norm:
            entry["norm14_entries"] = sorted({tuple(sorted(set(v))) for v in by_norm[14]})
            entry["norm14_supports_in_S_T_F"] = sorted(
                {(sum(1 for u in range(14) if v[u]), sum(1 for u in range(14, 84) if v[u]),
                  sum(1 for u in range(84, 99) if v[u])) for v in by_norm[14]})
        report[label] = entry
    print(json.dumps(report, indent=1, default=str))
    Path(__file__).with_suffix(".json").write_text(json.dumps(report, indent=1, default=str))


if __name__ == "__main__":
    main()
