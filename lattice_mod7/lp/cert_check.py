"""Elementary (Lean-checkable) verification of the sign conditions by Taylor shifts.

nonneg_on(P, a, b): P >= 0 on [a, b] is certified by a list of nodes a = c_0 < c_1 < ... ;
on [c_i, c_i + h] with P(c_i + u) = sum_j b_j u^j the test is  b_0 - sum_{j>=1} max(-b_j, 0) h^j >= 0.
On a ray [c, oo) the test is: all b_j >= 0.
"""
import sys, json
from fractions import Fraction as F
import certificate as c, dual_lp as d
import sympy as sp

def shift(co, c0):
    """coefficients (low to high) of P(c0 + u)"""
    co = list(co)
    n = len(co)
    for i in range(n - 1):
        for j in range(n - 2, i - 1, -1):
            co[j] += c0 * co[j + 1]
    return co

def test(b, h):
    acc, hp = b[0], F(1)
    for bj in b[1:]:
        hp *= h
        if bj < 0:
            acc += bj * hp
    return acc >= 0

def certify(co, a, grid=F(1, 64), maxsteps=100000):
    """nodes for co >= 0 on [a, oo)."""
    nodes, cur = [], a
    while True:
        b = shift(co, cur)
        if all(x >= 0 for x in b):
            nodes.append((cur, None)); return nodes
        if b[0] <= 0: return None
        h = F(64)
        while h >= grid and not test(b, h):
            h /= 2
        if h < grid:
            # finer
            while not test(b, h):
                h /= 2
                if h < F(1, 2**40): return None
        nodes.append((cur, h)); cur += h
        if len(nodes) > maxsteps: return None

if __name__ == "__main__":
    kmax, deg, alpha, slack, digits = 4, int(sys.argv[1]), F(sys.argv[2]), float(sys.argv[3]), int(sys.argv[4])
    known = d.known_vectors_K(kmax)
    cc = c.rationalise(c.lp_with_slack(deg, float(alpha), known, slack), digits)
    pt, qt = c.build_polys(cc, alpha)
    print("exact (Sturm):", c.check_signs(pt, qt))
    pco = [F(int(v.p), int(v.q)) for v in reversed(pt.all_coeffs())]
    qco = [F(int(v.p), int(v.q)) for v in reversed(qt.all_coeffs())]
    n1 = certify([-v for v in pco], c.X0)
    n2 = certify(qco, F(0))
    print("nodes for -pt >= 0 on [X0,oo):", None if n1 is None else len(n1), " last", None if n1 is None else float(n1[-1][0]))
    print("nodes for  qt >= 0 on [0,oo):", None if n2 is None else len(n2), " last", None if n2 is None else float(n2[-1][0]))
    if n1: print("  smallest h (p):", min(h for _, h in n1 if h))
    if n2: print("  smallest h (q):", min(h for _, h in n2 if h))
    for km in (3, 4):
        kn = d.known_vectors_K(km)
        val, terms, total = c.value_interval(pt, qt, alpha, kn)
        import mpmath as mp
        print(f"value with table kmax={km}: a >= {mp.nstr((2*mp.log(val.a)-mp.log(9))/mp.log(7), 8)}")
    print("max digits of numerators of c:", max(len(str(abs(v.numerator))) for v in cc))
