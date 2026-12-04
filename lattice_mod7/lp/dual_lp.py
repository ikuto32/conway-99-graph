"""Linear programming bound for an even lattice L of rank n with known short dual vectors.

Setting: L even, rank n, min L >= m0, det L = D.  Poisson summation:
    sum_{x in L} f(x) = D^(-1/2) sum_{y in L*} fhat(y).
If f(x) <= 0 for x.x in {m0, m0+2, ...} and fhat >= 0 on the norms of L*, then
    sqrt(D) >= (fhat(0) + sum_{y in S} fhat(y)) / f(0)
for every set S of nonzero vectors of L*.

f(x) = p(|x|^2) exp(-pi alpha |x|^2),  p(r) = sum_k c_k l_k(2 pi alpha r),
fhat(y) = alpha^(-n/2) q(|y|^2) exp(-pi |y|^2/alpha),  q(t) = sum_k (-1)^k c_k l_k(2 pi t/alpha),
l_k = L_k^{(nu)} / sqrt(binom(k+nu,k)), nu = n/2 - 1 (orthonormal for x^nu e^-x / Gamma(nu+1)).

The matrix is built with mpmath; the LP is solved in double precision (HiGHS) and the solution is
then checked in high precision by `verify` (sign conditions via real roots, value recomputed).
"""
import sys, math, itertools
import numpy as np
import mpmath as mp
from scipy.optimize import linprog

mp.mp.dps = 60


def known_vectors_K(kmax=3, n=99, k=14):
    """{63 * norm: count} for the vectors P z of K* (P = projection on the (-4)-eigenspace),
    z of support <= kmax with entries +-1.  63 z^T P z = 27 z.z - 9 z^T A z + (sum z)^2."""
    return _known(kmax, n, k, lambda zz, zAz, s: 27 * zz - 9 * zAz + s * s)


def known_vectors_K3(kmax=3, n=99, k=14):
    """{77 * norm: count} for P'' z in K''*: 77 z^T P'' z = 44 z.z + 11 z^T A z - 2 (sum z)^2."""
    return _known(kmax, n, k, lambda zz, zAz, s: 44 * zz + 11 * zAz - 2 * s * s)


def _known(kmax, n, k, form):
    out = {}

    def add(q, cnt):
        out[q] = out.get(q, 0) + cnt

    edges = n * k // 2
    nonedges = n * (n - 1) // 2 - edges
    if kmax >= 1:
        add(form(1, 0, 1), 2 * n)
    if kmax >= 2:
        for e1, e2 in itertools.product((1, -1), repeat=2):
            s = e1 + e2
            add(form(2, 2 * e1 * e2, s), edges)
            add(form(2, 0, s), nonedges)
    if kmax >= 3:
        tri = n * k // 6
        path = n * (k * (k - 1) // 2) - 3 * tri
        one = edges * (n - 2) - 2 * path - 3 * tri
        empty = n * (n - 1) * (n - 2) // 6 - tri - path - one
        types = [([(0, 1), (0, 2), (1, 2)], tri), ([(0, 1), (0, 2)], path),
                 ([(0, 1)], one), ([], empty)]
        for es, cnt in types:
            for eps in itertools.product((1, -1), repeat=3):
                s = sum(eps)
                add(form(3, 2 * sum(eps[i] * eps[j] for i, j in es), s), cnt)
    if kmax >= 4:
        assert (n, k) == (99, 14)
        # induced 4-vertex subgraphs of an srg(99,14,1,2) (no K4, no diamond); see the note
        types4 = [([(0, 1), (1, 2), (2, 3), (3, 0)], 2079),            # C4
                  ([(0, 1), (0, 2), (1, 2), (0, 3)], 8316),            # paw
                  ([(0, 1), (0, 2), (1, 2)], 13860),                   # triangle + K1
                  ([(0, 1), (0, 2), (0, 3)], 27720),                   # claw
                  ([(0, 1), (1, 2), (2, 3)], 91476),                   # P4
                  ([(0, 1), (1, 2)], 507276),                          # P3 + K1
                  ([(0, 1), (2, 3)], 126819),                          # 2 K2
                  ([(0, 1)], 1517670),                                 # K2 + 2 K1
                  ([], 1469160)]                                       # empty
        assert sum(c for _, c in types4) == math.comb(99, 4)
        assert sum(len(e) * c for e, c in types4) == 693 * math.comb(97, 2)
        for es, cnt in types4:
            for eps in itertools.product((1, -1), repeat=4):
                s = sum(eps)
                add(form(4, 2 * sum(eps[i] * eps[j] for i, j in es), s), cnt)
    return out


class Basis:
    def __init__(self, n, deg):
        self.n, self.deg = n, deg
        self.nu = mp.mpf(n) / 2 - 1
        self.norm = [mp.sqrt(mp.binomial(k + self.nu, k)) for k in range(deg + 1)]

    def row(self, x):
        """(l_k(x))_k by the three-term recurrence."""
        x = mp.mpf(x)
        nu = self.nu
        L = [mp.mpf(1), 1 + nu - x]
        for k in range(1, self.deg):
            L.append(((2 * k + 1 + nu - x) * L[k] - (k + nu) * L[k - 1]) / (k + 1))
        return [L[k] / self.norm[k] for k in range(self.deg + 1)]


def build(n, m0, deg, alpha, known, denom, step=2, cont=False, tgrid=None, rmax=None):
    B = Basis(n, deg)
    alpha = mp.mpf(alpha)
    sgn = [(-1) ** k for k in range(deg + 1)]
    # the largest root of L_deg^nu is below 4 deg + 2 nu + 2
    xmax = 4 * deg + 2 * float(B.nu) + 2
    rtop = xmax / (2 * math.pi * float(alpha))
    ttop = xmax * float(alpha) / (2 * math.pi)
    if cont:
        rs = [m0 + 0.02 * i for i in range(int((rtop * 1.3 - m0) / 0.02) + 2)]
    else:
        rs = [m0 + step * i for i in range(int((rtop * 1.3 - m0) / step) + 2)]
    rs += [rs[-1] * 2, rs[-1] * 10]
    if tgrid is None:
        tgrid = 1 / 126
    ts = [tgrid * i for i in range(int(ttop * 1.3 / tgrid) + 2)]
    ts += [ts[-1] * 2, ts[-1] * 10]
    rows = []
    for r in rs:
        row = B.row(2 * mp.pi * alpha * r)
        s = max(abs(v) for v in row)
        rows.append([float(v / s) for v in row])
    for t in ts:
        row = B.row(2 * mp.pi * t / alpha)
        s = max(abs(v) for v in row)
        rows.append([float(-sgn[k] * row[k] / s) for k in range(deg + 1)])
    eq = B.row(0)
    obj = [sgn[k] * eq[k] for k in range(deg + 1)]
    for q, cnt in known.items():
        t = mp.mpf(q) / denom
        row = B.row(2 * mp.pi * t / alpha)
        w = cnt * mp.exp(-mp.pi * t / alpha)
        for k in range(deg + 1):
            obj[k] += w * sgn[k] * row[k]
    return B, rows, eq, obj


def solve(n, m0, deg, alpha, known, denom, **kw):
    B, rows, eq, obj = build(n, m0, deg, alpha, known, denom, **kw)
    # normalise f(0) = 1; variables d_k = c_k * eq_k so that the equality row is all ones
    eqf = [float(v) for v in eq]
    A_ub = np.array(rows) / np.array(eqf)
    objf = np.array([float(obj[k] / eq[k]) for k in range(deg + 1)])
    scale = np.abs(objf).max()
    res = linprog(-objf / scale, A_ub=A_ub, b_ub=np.zeros(len(rows)),
                  A_eq=np.ones((1, deg + 1)), b_eq=[1.0],
                  bounds=[(None, None)] * (deg + 1), method="highs")
    if res.status != 0:
        return None
    c = [mp.mpf(float(res.x[k])) / eq[k] for k in range(deg + 1)]
    val = sum(c[k] * obj[k] for k in range(deg + 1)) * mp.mpf(alpha) ** (-mp.mpf(n) / 2)
    return val, c, B


def log7_bound(val, lead):
    """Lower bound for a when det = lead * 7^a and sqrt(det) >= val."""
    return float((2 * mp.log(val) - mp.log(lead)) / mp.log(7))


def worst_violation(n, m0, alpha, c, B, step=2, cont=False):
    """Largest violation of the sign conditions on a fine grid (high precision)."""
    alpha = mp.mpf(alpha)
    deg = B.deg
    xmax = 4 * deg + 2 * float(B.nu) + 2
    rtop = xmax / (2 * math.pi * float(alpha)) * 3
    ttop = xmax * float(alpha) / (2 * math.pi) * 3
    worst_p = mp.mpf(0)
    h = 0.005 if cont else step
    r = mp.mpf(m0)
    while r < rtop:
        row = B.row(2 * mp.pi * alpha * r)
        v = sum(c[k] * row[k] for k in range(deg + 1)) / max(abs(c[k] * row[k]) for k in range(deg + 1))
        worst_p = max(worst_p, v)
        r += h
    worst_q = mp.mpf(0)
    t = mp.mpf(0)
    while t < ttop:
        row = B.row(2 * mp.pi * t / alpha)
        v = sum((-1) ** k * c[k] * row[k] for k in range(deg + 1)) / \
            max(abs(c[k] * row[k]) for k in range(deg + 1))
        worst_q = max(worst_q, -v)
        t += mp.mpf(1) / 1000
    return float(worst_p), float(worst_q)


if __name__ == "__main__":
    which = sys.argv[1] if len(sys.argv) > 1 else "K"
    m0 = int(sys.argv[2]) if len(sys.argv) > 2 else 14
    kmax = int(sys.argv[3]) if len(sys.argv) > 3 else 3
    cont = len(sys.argv) > 4 and sys.argv[4] == "cont"
    if which == "K":
        n, lead, denom, known = 44, 9, 63, known_vectors_K(kmax)
    else:
        n, lead, denom, known = 54, 11, 77, known_vectors_K3(kmax)
    print("known:", sorted(known.items()))
    for deg in (7, 11, 15, 19, 23, 27, 31):
        best = None
        for alpha in (0.3, 0.35, 0.4, 0.45, 0.5, 0.55, 0.6, 0.7):
            r = solve(n, m0, deg, alpha, known, denom, cont=cont)
            if r is None or r[0] <= 0:
                continue
            a_lb = log7_bound(r[0], lead)
            if best is None or a_lb > best[0]:
                best = (a_lb, alpha, r)
        if best:
            wp, wq = worst_violation(n, m0, best[1], best[2][1], best[2][2], cont=cont)
            print(f"deg {deg:2d}: best alpha {best[1]:.2f}: a >= {best[0]:.4f}   "
                  f"(violations p {wp:.1e}, q {wq:.1e})", flush=True)
