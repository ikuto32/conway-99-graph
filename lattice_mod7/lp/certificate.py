"""Rigorous certificate for the dual-vector LP bound on a = rank_7(A - 3I + 3J).

Variables X = pi |x|^2 (x in K), Y = pi |y|^2 (y in K*).  For a rational polynomial pt and
rational alpha > 0 put

    f(x)    = pt(pi |x|^2) exp(-pi alpha |x|^2),
    fhat(y) = alpha^(-22) qt(pi |y|^2) exp(-pi |y|^2 / alpha),
    pt(X) = sum_k c_k L_k^{(21)}(2 alpha X),   qt(Y) = sum_k (-1)^k c_k L_k^{(21)}(2 Y / alpha)

(Fourier transform on R^44; the Laguerre functions are its eigenfunctions).  If

    (C1) pt(X) <= 0 for X >= X0, where X0 <= 14 pi,
    (C2) qt(Y) >= 0 for Y >= 0,
    (C3) pt(0) > 0,

then for every finite set S of nonzero vectors of K*

    sqrt(det K) >= alpha^(-22) (qt(0) + sum_{y in S} qt(pi y.y) exp(-pi y.y / alpha)) / pt(0).

This script (1) finds c_k by a floating point LP with slack, (2) rounds them to rationals,
(3) checks (C1)-(C3) exactly (Sturm sequences, sympy), (4) evaluates the right hand side with
interval arithmetic, and writes the certificate to a JSON file.
"""
import sys, json, math
from fractions import Fraction
import numpy as np
import mpmath as mp
import sympy as sp
from scipy.optimize import linprog
import dual_lp as d

mp.mp.dps = 60
NU = 21
X0 = Fraction(4396, 100)          # 43.96 < 14 pi = 43.9822...
M0 = 13.99                        # the LP imposes pt <= 0 from pi * M0 = 43.951 on


def laguerre_poly(k, nu, var):
    """L_k^{(nu)}(var) as a sympy expression with rational coefficients."""
    return sum(sp.Rational((-1) ** i) * sp.binomial(k + nu, k - i) / sp.factorial(i) * var ** i
               for i in range(k + 1))


def lp_with_slack(deg, alpha, known, slack):
    B, rows, eq, obj = d.build(44, M0, deg, alpha, known, 63, cont=True)
    eqf = np.array([float(v) for v in eq])
    A_ub = np.array(rows) / eqf
    # renormalise the rows after the change of variables
    A_ub = A_ub / np.abs(A_ub).max(axis=1, keepdims=True)
    objf = np.array([float(obj[k] / eq[k]) for k in range(deg + 1)])
    scale = np.abs(objf).max()
    res = linprog(-objf / scale, A_ub=A_ub, b_ub=-slack * np.ones(len(rows)),
                  A_eq=np.ones((1, deg + 1)), b_eq=[1.0],
                  bounds=[(None, None)] * (deg + 1), method="highs")
    assert res.status == 0, res.message
    # coefficients of the unnormalised Laguerre polynomials
    return [mp.mpf(float(res.x[k])) / eq[k] / B.norm[k] for k in range(deg + 1)]


def rationalise(c, digits=18):
    out = []
    for v in c:
        if v == 0:
            out.append(Fraction(0)); continue
        e = int(mp.floor(mp.log10(abs(v))))
        q = Fraction(int(mp.nint(v / mp.mpf(10) ** (e - digits + 1)))) * Fraction(10) ** (e - digits + 1)
        out.append(q)
    return out


def build_polys(c, alpha):
    X, Y = sp.symbols("X Y")
    al = sp.Rational(alpha.numerator, alpha.denominator)
    pt = sum(sp.Rational(ck.numerator, ck.denominator) * laguerre_poly(k, NU, 2 * al * X)
             for k, ck in enumerate(c))
    qt = sum((-1) ** k * sp.Rational(ck.numerator, ck.denominator) * laguerre_poly(k, NU, 2 * Y / al)
             for k, ck in enumerate(c))
    return sp.Poly(sp.expand(pt), X), sp.Poly(sp.expand(qt), Y)


def check_signs(pt, qt):
    x0 = sp.Rational(X0.numerator, X0.denominator)
    ok1 = pt.eval(x0) < 0 and pt.count_roots(x0, sp.oo) == 0
    ok2 = qt.eval(0) > 0 and qt.count_roots(0, sp.oo) == 0
    ok3 = pt.eval(0) > 0
    return ok1, ok2, ok3


def value_interval(pt, qt, alpha, known):
    """Rigorous lower bound for alpha^-22 (qt(0) + sum N_j qt(pi t_j) e^{-pi t_j/alpha}) / pt(0)."""
    iv = mp.iv
    iv.dps = 60
    pi = iv.pi
    al = iv.mpf(alpha.numerator) / iv.mpf(alpha.denominator)
    coeffs = [iv.mpf(int(cf.p)) / iv.mpf(int(cf.q)) for cf in qt.all_coeffs()]

    def q_at(y):
        acc = iv.mpf(0)
        for cf in coeffs:
            acc = acc * y + cf
        return acc

    total = q_at(iv.mpf(0))
    terms = {}
    for m, cnt in sorted(known.items()):
        t = iv.mpf(m) / 63
        term = cnt * q_at(pi * t) * iv.exp(-pi * t / al)
        assert term.a > 0
        terms[m] = term
        total += term
    p0 = pt.eval(0)
    val = total / (iv.mpf(int(p0.p)) / iv.mpf(int(p0.q))) / al ** 22
    return val, terms, total


if __name__ == "__main__":
    kmax = int(sys.argv[1]) if len(sys.argv) > 1 else 4
    deg = int(sys.argv[2]) if len(sys.argv) > 2 else 15
    alpha = Fraction(sys.argv[3]) if len(sys.argv) > 3 else Fraction(9, 20)
    slack = float(sys.argv[4]) if len(sys.argv) > 4 else 1e-4
    digits = int(sys.argv[5]) if len(sys.argv) > 5 else 18
    known = d.known_vectors_K(kmax)
    c = lp_with_slack(deg, float(alpha), known, slack)
    cq = rationalise(c, digits)
    pt, qt = build_polys(cq, alpha)
    ok = check_signs(pt, qt)
    print("sign conditions (C1, C2, C3):", ok)
    val, terms, total = value_interval(pt, qt, alpha, known)
    lo = val.a
    a_lb = (2 * mp.log(lo) - mp.log(9)) / mp.log(7)
    print(f"kmax {kmax} deg {deg} alpha {alpha} slack {slack}: sqrt(det K) >= {mp.nstr(lo, 12)}"
          f"  => a >= {mp.nstr(a_lb, 8)}")
    for a0 in range(16, 44, 2):
        if lo * lo > 9 * mp.mpf(7) ** a0:
            best = a0
    print("=> a >", best, "(so a >= %d by parity)" % (best + 2))
    if all(ok):
        out = {"n": 44, "nu": NU, "alpha": str(alpha), "X0": str(X0), "kmax": kmax, "deg": deg,
               "c": [str(v) for v in cq],
               "pt": [str(sp.Rational(cf)) for cf in pt.all_coeffs()],
               "qt": [str(sp.Rational(cf)) for cf in qt.all_coeffs()],
               "known": {str(m): cnt for m, cnt in sorted(known.items())},
               "sqrt_det_lower": mp.nstr(lo, 30), "a_exceeds": best}
        name = f"certificate_k{kmax}_d{deg}.json"
        json.dump(out, open(name, "w"), indent=1)
        print("written", name)
