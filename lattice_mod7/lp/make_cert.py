"""Produce and verify, in exact rational arithmetic only, the certificate for a >= 28.

Everything checked here is checked the way the Lean development checks it:

  pt(X) = sum_k a_k X^k            (rational a_k, degree 15),   alpha = 9/20,  h = 22 = 44/2
  Lam_0 = 1,  Lam_{k+1}(u) = (k + h - u) Lam_k(u) + u Lam_k'(u)     (Lam_k = k! L_k^{(h-1)})
  qt(Y) = sum_k a_k alpha^(-k) Lam_k(Y / alpha)

  (C1) pt <= 0 on [X0, oo), X0 = 43.96 < 14 pi         (Taylor shift certificate)
  (C2) qt >= 0 on [0, oo)                              (Taylor shift certificate)
  (C3) alpha^(-22) * sum_m N_m qt(pi m/63) exp(-pi m/(63 alpha)) > 3 * 7^(a0/2) * pt(0)
       for the table N_m of the vectors P z, z in {0,+-1}^99 of support 1..kmax, with
       a0 = 24 (kmax = 3) and a0 = 26 (kmax = 4); lower bounds:
         pi in [PI_LO, PI_HI];  exp(-40 pi/567) >= RHO := 1 - t + t^2/2 - t^3/6, t = 40 PI_HI/567;
         exp(-pi m/(63 alpha)) = exp(-40 pi/567)^(m/2) >= RHO^(m/2)   (m even);
         qt(pi m/63) >= lower bound from the Taylor shift at PI_LO m/63.
"""
import sys, json
from fractions import Fraction as F
import sympy as sp
import certificate as c, dual_lp as d
from cert_check import shift, certify, test

H = 22
ALPHA = F(9, 20)
X0 = F(4396, 100)
PI_LO = F(314159265358979, 10**14)
PI_HI = F(314159265358980, 10**14)


def padd(a, b):
    n = max(len(a), len(b))
    return [(a[i] if i < len(a) else 0) + (b[i] if i < len(b) else 0) for i in range(n)]


def pmul(a, b):
    out = [F(0)] * (len(a) + len(b) - 1)
    for i, x in enumerate(a):
        for j, y in enumerate(b):
            out[i + j] += x * y
    return out


def pderiv(a):
    return [i * a[i] for i in range(1, len(a))] or [F(0)]


def lam(kmax):
    L = [[F(1)]]
    for k in range(kmax):
        L.append(padd(pmul([F(k + H), F(-1)], L[k]), [F(0)] + pderiv(L[k])))
    return L


def dual_poly(a, alpha):
    L = lam(len(a) - 1)
    out = [F(0)]
    for k, ak in enumerate(a):
        comp = [L[k][i] / alpha ** i for i in range(len(L[k]))]     # Lam_k(Y/alpha)
        out = padd(out, [ak / alpha ** k * v for v in comp])
    return out


def peval(a, x):
    acc = F(0)
    for v in reversed(a):
        acc = acc * x + v
    return acc


def round_sig(x, digits):
    if x == 0:
        return F(0)
    s = 1 if x > 0 else -1
    x = abs(x)
    e = 0
    while x >= 10 ** digits:
        x /= 10; e += 1
    while x < 10 ** (digits - 1):
        x *= 10; e -= 1
    return s * F(round(x)) * F(10) ** e


def q_lower(q, y_lo, y_hi):
    """lower bound of q on [y_lo, y_hi] from the Taylor shift at y_lo."""
    b = shift(q, y_lo)
    hgt = y_hi - y_lo
    acc, hp = b[0], F(1)
    for bj in b[1:]:
        hp *= hgt
        if bj < 0:
            acc += bj * hp
    return acc


if __name__ == "__main__":
    deg = 15
    digits = int(sys.argv[1]) if len(sys.argv) > 1 else 24
    known4 = d.known_vectors_K(4)
    cc = c.rationalise(c.lp_with_slack(deg, float(ALPHA), known4, 1e-4), 10)
    pt_sym, qt_sym = c.build_polys(cc, ALPHA)
    a_exact = [F(int(v.p), int(v.q)) for v in reversed(pt_sym.all_coeffs())]
    # normalise pt(0) = 1 approximately and round the monomial coefficients
    a = [round_sig(v / a_exact[0], digits) for v in a_exact]
    q = dual_poly(a, ALPHA)
    # cross-check of the Lam recursion against the Laguerre expansion (before rounding)
    q_chk = dual_poly(a_exact, ALPHA)
    assert q_chk == [F(int(v.p), int(v.q)) for v in reversed(qt_sym.all_coeffs())], "Lam recursion mismatch"
    print("Lam recursion agrees with the Laguerre formula (exact)")
    # exact sign conditions (Sturm) for the rounded data
    X, Y = sp.symbols("X Y")
    P = sp.Poly(sum(sp.Rational(v.numerator, v.denominator) * X ** i for i, v in enumerate(a)), X)
    Q = sp.Poly(sum(sp.Rational(v.numerator, v.denominator) * Y ** i for i, v in enumerate(q)), Y)
    x0 = sp.Rational(X0.numerator, X0.denominator)
    print("Sturm: pt<0 on [X0,oo):", P.eval(x0) < 0 and P.count_roots(x0, sp.oo) == 0,
          " qt>0 on [0,oo):", Q.eval(0) > 0 and Q.count_roots(0, sp.oo) == 0)
    n1 = certify([-v for v in a], X0)
    n2 = certify(q, F(0))
    assert n1 and n2
    print("Taylor shift certificates: %d nodes for pt, %d nodes for qt" % (len(n1), len(n2)))
    # (C3)
    t = 40 * PI_HI / 567
    RHO = 1 - t + t * t / 2 - t ** 3 / 6
    RHO = F(int(RHO * 10 ** 12), 10 ** 12)          # rounded down
    assert RHO <= 1 - t + t * t / 2 - t ** 3 / 6
    res = {}
    for kmax, a0 in ((3, 24), (4, 26)):
        known = d.known_vectors_K(kmax)
        total = F(0)
        for m, cnt in sorted(known.items()):
            assert m % 2 == 0
            lb = q_lower(q, PI_LO * m / 63, PI_HI * m / 63)
            assert lb > 0
            total += cnt * lb * RHO ** (m // 2)
        lhs = total / ALPHA ** 22
        rhs = 3 * 7 ** (a0 // 2) * a[0]
        print(f"kmax {kmax}: lhs/rhs = {float(lhs / rhs):.6f}  (need > 1 for a > {a0})")
        assert lhs > rhs
        res[kmax] = float(lhs / rhs)
    out = {"alpha": str(ALPHA), "h": H, "X0": str(X0), "deg": deg,
           "a": [str(v) for v in a], "q": [str(v) for v in q],
           "nodes_p": [[str(x), None if h is None else str(h)] for x, h in n1],
           "nodes_q": [[str(x), None if h is None else str(h)] for x, h in n2],
           "PI_LO": str(PI_LO), "PI_HI": str(PI_HI), "RHO": str(RHO),
           "table3": {str(m): n for m, n in sorted(d.known_vectors_K(3).items())},
           "table4": {str(m): n for m, n in sorted(known4.items())},
           "ratio": res}
    json.dump(out, open("certificate_final.json", "w"), indent=1)
    print("written certificate_final.json; digits of a_k:", digits,
          " max numerator digits of q:", max(len(str(abs(v.numerator))) for v in q))
