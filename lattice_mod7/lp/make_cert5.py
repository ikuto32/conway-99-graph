"""Rigorous certificate attempt with the layers <= 5 (constant-sign 5-vectors dropped): a > 28 ?

usage: make_cert5.py deg alpha slack digits
Same exact checks as make_cert.py (Sturm + Taylor-shift nodes + rational lower bound of the value).
"""
import sys, json
from fractions import Fraction as F
import sympy as sp
import certificate as c, dual_lp as d
from cert_check import certify
from make_cert import dual_poly, round_sig, q_lower, PI_LO, PI_HI, X0

if __name__ == "__main__":
    deg = int(sys.argv[1]); ALPHA = F(sys.argv[2]); slack = float(sys.argv[3]); digits = int(sys.argv[4])
    known = d.known_vectors_K(4)
    for q, cnt in json.load(open("layer5.json"))["layer5"].items():
        known[int(q)] = known.get(int(q), 0) + cnt
    cc = c.rationalise(c.lp_with_slack(deg, float(ALPHA), known, slack), 12)
    pt_sym, qt_sym = c.build_polys(cc, ALPHA)
    a_exact = [F(int(v.p), int(v.q)) for v in reversed(pt_sym.all_coeffs())]
    a = [round_sig(v / a_exact[0], digits) for v in a_exact]
    q = dual_poly(a, ALPHA)
    X, Y = sp.symbols("X Y")
    P = sp.Poly(sum(sp.Rational(v.numerator, v.denominator) * X ** i for i, v in enumerate(a)), X)
    Q = sp.Poly(sum(sp.Rational(v.numerator, v.denominator) * Y ** i for i, v in enumerate(q)), Y)
    x0 = sp.Rational(X0.numerator, X0.denominator)
    okp = P.eval(x0) < 0 and P.count_roots(x0, sp.oo) == 0
    okq = Q.eval(0) > 0 and Q.count_roots(0, sp.oo) == 0
    print(f"deg {deg} alpha {ALPHA} slack {slack}: Sturm p {okp} q {okq}", flush=True)
    if not (okp and okq):
        sys.exit(1)
    # value: exp(-pi m/(63 alpha)) = exp(-t0)^(m/2), t0 = 2 pi/(63 alpha)
    t = 2 * PI_HI / (63 * ALPHA)
    RHO = sum((-t) ** j / sp.factorial(j) for j in range(8))      # alternating series, even number of terms: lower bound
    RHO = F(int(F(int(RHO.p), int(RHO.q)) * 10 ** 14), 10 ** 14) if hasattr(RHO, "p") else RHO
    total = F(0)
    for m, cnt in sorted(known.items()):
        assert m % 2 == 0
        lb = q_lower(q, PI_LO * m / 63, PI_HI * m / 63)
        assert lb > 0, m
        total += cnt * lb * RHO ** (m // 2)
    lhs = total / ALPHA ** 22
    for a0 in (26, 28):
        rhs = 3 * 7 ** (a0 // 2) * a[0]
        print(f"   lhs/rhs for a > {a0}: {float(lhs / rhs):.6f}", flush=True)
    if lhs > 3 * 7 ** 14 * a[0]:
        n1 = certify([-v for v in a], X0); n2 = certify(q, F(0))
        print("   nodes:", None if n1 is None else len(n1), None if n2 is None else len(n2))
        json.dump({"alpha": str(ALPHA), "deg": deg, "a": [str(v) for v in a], "q": [str(v) for v in q],
                   "RHO": str(RHO), "ratio28": float(lhs / (3 * 7 ** 14 * a[0])),
                   "table": {str(m): n for m, n in sorted(known.items())}},
                  open(f"certificate5_d{deg}.json", "w"), indent=1)
        print("   written")
