"""Independent high-precision (mpmath, 100 digits) re-evaluation of a certificate on a fine set of n and l.

    python numeric_recheck.py CERT.json [...]        (default: all cert_*.json)

Route used here (different from check_cert.py, which goes through the monomials of p_c and dualPoly):
the Laguerre coefficients a[c][k] of the certificate, p_c(X) = sum_k a[c][k] L_k^(21)(2 alpha X), and the fact that
L_k^(21)(2 pi |x|^2) e^(-pi |x|^2) is an eigenfunction of the Fourier transform on R^44 with eigenvalue (-1)^k:
    Phi_c(n) = sum_k b[c][k] L_k(4 pi n/7) e^(-2 pi n/7),     b[c][k] = a[c][k] + (-1)^k (1/7) sum_c' Kl(c,c') a[c'][k],
    Psi(l)   = 7^21 sum_k (-1)^k (sum_c a[c][k]) L_k(4 pi l) e^(-2 pi l)                    (alpha = 1/7)
    Phi(n)   = sum_k a[k] L_k(4 pi alpha n) e^(-2 pi alpha n),
    Psi(l)   = alpha^-22 sum_k (-1)^k a[k] L_k(4 pi l/(7 alpha)) e^(-2 pi l/(7 alpha))      (plain Poisson, any alpha)
with Kl computed numerically from its definition as an exponential sum.
Checks: (i) Phi(n) < 0 for n0 <= n <= NMAX, (ii) Psi(l) > 0 for 1 <= l <= LMAX, (iii) numerically,
and agreement of Phi, Psi with the polynomials P_c, Q of check_cert.py (monomial route) at all these points.
"""
import sys, json, glob
from fractions import Fraction
from mpmath import mp, mpf, mpc, pi, exp
import check_cert as C

mp.dps = 100
NMAX, LMAX = 4000, 800
H = 22


def lag_table(u, kmax):
    al = H - 1
    out = [mpf(1), 1 + al - u]
    for k in range(1, kmax):
        out.append(((2 * k + 1 + al - u) * out[k] - (k + al) * out[k - 1]) / (k + 1))
    return out[:kmax + 1]


def recheck(path):
    cert = json.load(open(path))
    fr = lambda s: mpf(Fraction(s).numerator) / mpf(Fraction(s).denominator)
    alpha_q = Fraction(cert['alpha'])
    alpha = mpf(alpha_q.numerator) / alpha_q.denominator
    rep = cert['class_of_residue']
    a = [[fr(s) for s in cert['laguerre'][str(rep[str(c)])]] for c in range(7)]
    d = len(a[0]) - 1
    n0, U7, U8, aa = cert['n0'], cert['U7'], cert.get('U8'), cert['a']
    if alpha_q == Fraction(1, 7):
        z = [mp.expj(2 * pi * c / 7) for c in range(7)]
        Kl = [[sum(z[(-(pow(k, -1, 7) * c + k * c2)) % 7] for k in range(1, 7)) for c2 in range(7)] for c in range(7)]
        assert max(abs(mp.im(Kl[c][c2])) for c in range(7) for c2 in range(7)) < mpf(10) ** -90
        b = [[a[c][k] + (-1) ** k * sum(mp.re(Kl[c][c2]) * a[c2][k] for c2 in range(7)) / 7 for k in range(d + 1)] for c in range(7)]
        s = [(-1) ** k * sum(a[c][k] for c in range(7)) * mpf(7) ** 21 for k in range(d + 1)]
    else:
        assert all(a[c] == a[0] for c in range(7))
        b = a
        s = [(-1) ** k * a[0][k] * alpha ** (-H) for k in range(d + 1)]
    # monomial route (checker polynomials)
    p = [[C.Q_(x) for x in cert['p'][str(c)]] for c in range(7)]
    if alpha_q == Fraction(1, 7):
        Pm, Qm = C.derived(p)
    else:
        Pm = [[list(p[0]), [C.F(0)], [C.F(0)]] for c in range(7)]
        Qm = C.pscale(C.dual_poly(p[0], C.lam(d), C.Q_(cert['alpha'])), 1 / C.Q_(cert['alpha']) ** H)
    c1, c2 = 2 * mp.cos(2 * pi / 7), 2 * mp.cos(4 * pi / 7)
    f = lambda v: mpf(int(v.numerator)) / mpf(int(v.denominator))
    Pmf = [[sum(w * f(Pm[c][j][i]) for j, w in ((0, 1), (1, c1), (2, c2)) if i < len(Pm[c][j])) for i in range(d + 1)] for c in range(7)]
    Qmf = [f(v) for v in Qm]

    has2 = 'plain2' in cert
    if has2:        # second radial function, only in (P), rate alpha2
        al2q = Fraction(cert['plain2']['alpha'])
        al2 = mpf(al2q.numerator) / al2q.denominator
        a2 = [fr(x) for x in cert['plain2']['laguerre']]
        d2 = len(a2) - 1
        p2m = [f(C.Q_(x)) for x in cert['plain2']['p']]
        q2m = [f(v) for v in C.pscale(C.dual_poly([C.Q_(x) for x in cert['plain2']['p']], C.lam(d2), C.Q_(cert['plain2']['alpha'])), 1 / C.Q_(cert['plain2']['alpha']) ** H)]

    def Phi(n):
        u = 4 * pi * alpha * n
        t = lag_table(u, d)
        v = mp.fsum(b[n % 7][k] * t[k] for k in range(d + 1)) * exp(-u / 2)
        if has2:
            u2 = 4 * pi * al2 * n
            t2 = lag_table(u2, d2)
            v += mp.fsum(a2[k] * t2[k] for k in range(d2 + 1)) * exp(-u2 / 2)
        return v

    def Psi(l):
        u = 4 * pi * l / (7 * alpha)
        t = lag_table(u, d)
        v = mp.fsum(s[k] * t[k] for k in range(d + 1)) * exp(-u / 2)
        if has2:
            u2 = 4 * pi * l / (7 * al2)
            t2 = lag_table(u2, d2)
            v += al2 ** (-H) * mp.fsum((-1) ** k * a2[k] * t2[k] for k in range(d2 + 1)) * exp(-u2 / 2)
        return v

    bad_n, bad_l, maxdev = [], [], mpf(0)
    for n in range(n0, NMAX + 1):
        v = Phi(n)
        if not v < 0:
            bad_n.append(n)
        if n <= 400:
            w = mp.polyval(Pmf[n % 7][::-1], 2 * pi * n) * exp(-2 * pi * alpha * n)
            if has2:
                w += mp.polyval(p2m[::-1], 2 * pi * n) * exp(-2 * pi * al2 * n)
            maxdev = max(maxdev, abs(v - w) / abs(v))
    for l in range(1, LMAX + 1):
        v = Psi(l)
        if not v > 0:
            bad_l.append(l)
        if l <= 100:
            w = mp.polyval(Qmf[::-1], 2 * pi * mpf(l) / 7) * exp(-2 * pi * l / (7 * alpha))
            if has2:
                w += mp.polyval(q2m[::-1], 2 * pi * mpf(l) / 7) * exp(-2 * pi * l / (7 * al2))
            maxdev = max(maxdev, abs(v - w) / abs(v))
    lhs = Phi(0) + U7 * max(Phi(7), 0) + (U8 * max(Phi(8), 0) if n0 == 9 else 0)
    rhs = mpf(7) ** (-(aa // 2)) * (Psi(0) + sum(cnt * Psi(int(l)) for l, cnt in cert['lb'].items()))
    ok = (not bad_n) and (not bad_l) and lhs < rhs and maxdev < mpf(10) ** -25
    print('%-30s (i) n<=%d: %s  (ii) l<=%d: %s  (iii) lhs %s rhs %s ratio %s  |Laguerre route - monomial route| <= %s rel.  => %s' % (
        path, NMAX, 'OK' if not bad_n else 'VIOLATED at %s' % bad_n[:5], LMAX, 'OK' if not bad_l else 'VIOLATED at %s' % bad_l[:5],
        mp.nstr(lhs, 10), mp.nstr(rhs, 10), mp.nstr(rhs / lhs, 8), mp.nstr(maxdev, 3), 'OK' if ok else 'FAIL'), flush=True)
    return ok


if __name__ == '__main__':
    paths = sys.argv[1:] or sorted(glob.glob('cert_*.json'))
    res = [recheck(p) for p in paths]
    sys.exit(0 if all(res) else 1)
