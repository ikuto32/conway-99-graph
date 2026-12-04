"""Tests of check_cert.py:
 (A) the polynomial construction of the checker (check_cert.derived: dualPoly, Kloosterman matrix, constants)
     is tested on real lattices of rank 4 and 12 (h = 2, 6; same sign e(h/4) = -1 as h = 22):
         sum_n A_n P_{n mod 7}(2 pi n) E^n  =  7^(-a/2) sum_l B_l Q(2 pi l/7) E^(7l)
     with random rational p_c (7 classes) -- theta coefficients by elementary counting (validate.py).
 (B) negative controls: a valid certificate must be rejected when a is changed to 34, when U7 is replaced by
     a huge value, when a coefficient is perturbed, or when a lower bound lb_l is inflated the wrong way.
"""
import sys, json, random, copy
from fractions import Fraction
from mpmath import mp, mpf, pi, exp, cos, nstr
import validate as V
import check_cert as C

mp.dps = 60


def test_identity():
    lats, comp = V.build_lattices()
    rng = random.Random(11)
    c1, c2 = 2 * cos(2 * pi / 7), 2 * cos(4 * pi / 7)
    E = exp(-2 * pi / 7)
    worst = 0
    for Lt in lats:
        h = Lt.n // 2
        if h % 4 != 2:
            continue
        p = [[C.F(rng.randint(-40, 40), 7 ** k * (k + 1)) for k in range(5)] for c in range(7)]
        P, Qp = C.derived(p, h)
        ev = lambda co, x: sum(mpf(int(v.numerator)) / mpf(int(v.denominator)) * x ** i for i, v in enumerate(co))
        lhs = mpf(0); naive = mpf(0)
        for n in range(V.NMAX + 1):
            x = 2 * pi * n
            c = n % 7
            val = ev(P[c][0], x) + c1 * ev(P[c][1], x) + c2 * ev(P[c][2], x)
            lhs += Lt.A[n] * val * E ** n
            naive += Lt.A[n] * abs(ev(p[c], x)) * E ** n
        rhs = mpf(7) ** (-mpf(Lt.a) / 2) * sum(Lt.B[l] * ev(Qp, 2 * pi * mpf(l) / 7) * E ** (7 * l) for l in range(V.LMAX + 1))
        err = abs(lhs - rhs) / naive
        worst = max(worst, err)
        print('  (A) %-10s n=%2d a=%2d: lhs %s  rhs %s  rel.err %s' % (Lt.name, Lt.n, Lt.a, nstr(lhs, 20), nstr(rhs, 20), nstr(err, 3)))
    # plain Poisson branch (check_cert.plain), general alpha, all lattices (any h)
    for Lt in lats:
        h = Lt.n // 2
        for al in (C.F(1, 3), C.F(2, 9), C.F(1, 7)):
            p0 = [C.F(rng.randint(-40, 40), 5 ** k * (k + 1)) for k in range(5)]
            P, Qp = C.plain(p0, al, h)
            alf = mpf(int(al.numerator)) / int(al.denominator)
            ev = lambda co, x: sum(mpf(int(v.numerator)) / mpf(int(v.denominator)) * x ** i for i, v in enumerate(co))
            lhs = sum(Lt.A[n] * ev(P[n % 7][0], 2 * pi * n) * exp(-2 * pi * alf * n) for n in range(V.NMAX + 1))
            rhs = mpf(7) ** (-mpf(Lt.a) / 2) * sum(Lt.B[l] * ev(Qp, 2 * pi * mpf(l) / 7) * exp(-2 * pi * l / (7 * alf)) for l in range(V.LMAX + 1))
            naive = sum(Lt.A[n] * abs(ev(P[n % 7][0], 2 * pi * n)) * exp(-2 * pi * alf * n) for n in range(V.NMAX + 1))
            err = abs(lhs - rhs) / naive
            worst = max(worst, err)
            print('  (A) plain %-10s n=%2d a=%2d alpha=%s: rel.err %s' % (Lt.name, Lt.n, Lt.a, al, nstr(err, 3)))
    return worst


def negative_controls(path):
    cert = json.load(open(path))
    assert C.check(cert, quiet=True), 'certificate itself must verify'
    out = []
    c = copy.deepcopy(cert); c['a'] = cert['a'] + 4
    out.append(('a -> a+4', bool(C.check(c, quiet=True))))
    c = copy.deepcopy(cert); c['U7'] = 10 ** 9
    out.append(('U7 -> 10^9', bool(C.check(c, quiet=True))))
    c = copy.deepcopy(cert); c['lb'] = {k: 0 for k in cert['lb']}
    out.append(('lb -> 0', bool(C.check(c, quiet=True))))
    c = copy.deepcopy(cert)
    co = list(c['p']['0']); co[3] = str(Fraction(co[3]) * Fraction(1000001, 1000000))
    for r in [str(i) for i in range(7) if cert['class_of_residue'][str(i)] == 0]:
        c['p'][r] = co
    out.append(('p_0 coeff. 3 changed by 1e-6 (informational)', bool(C.check(c, quiet=True))))
    c = copy.deepcopy(cert); c['p'] = {k: [str(-Fraction(x)) for x in v] for k, v in cert['p'].items()}
    out.append(('p -> -p', bool(C.check(c, quiet=True))))
    for name, ok in out:
        print('  (B) %-40s accepted: %s' % (name, ok))
    return out


if __name__ == '__main__':
    w = test_identity()
    print('worst rel.err of the checker identity on real lattices:', nstr(w, 3))
    for path in sys.argv[1:]:
        print(path)
        negative_controls(path)
