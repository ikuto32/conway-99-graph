import sys
from fractions import Fraction
import sympy as sp, mpmath as mp
import certificate as c, dual_lp as d
kmax, deg, alpha, slack = 4, int(sys.argv[1]), Fraction(sys.argv[2]), float(sys.argv[3])
known = d.known_vectors_K(kmax)
cc = c.rationalise(c.lp_with_slack(deg, float(alpha), known, slack))
pt, qt = c.build_polys(cc, alpha)
x0 = sp.Rational(c.X0.numerator, c.X0.denominator)
print("pt(X0) =", sp.N(pt.eval(x0), 8), " pt(0) =", sp.N(pt.eval(0), 8), "lead", sp.N(pt.LC(), 5))
print("real roots of pt:", [sp.N(r, 10) for r in pt.real_roots()])
print("real roots of qt:", [sp.N(r, 10) for r in qt.real_roots()])

u = sp.symbols("u")
sh = sp.Poly(pt.as_expr().subs(sp.Symbol("X"), x0 + u), u)
print("signs of coefficients of pt(X0+u), low to high:", "".join("+" if v > 0 else "-" if v < 0 else "0" for v in reversed(sh.all_coeffs())))
print("signs of coefficients of qt(Y),   low to high:", "".join("+" if v > 0 else "-" if v < 0 else "0" for v in reversed(qt.all_coeffs())))
print("checks:", c.check_signs(pt, qt))
val, terms, total = c.value_interval(pt, qt, alpha, known)
print("a >=", mp.nstr((2*mp.log(val.a)-mp.log(9))/mp.log(7), 8))
