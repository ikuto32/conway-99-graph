"""Produce an exact certificate (JSON) and verify it with check_cert.py.

    python certgen.py FAM d TARGET [--theta T] [--digits D] [--out NAME]
        FAM    = 3 | 2 | 7 | 4          (class family, see lpcore.py)
        TARGET = T30 | T30c | T32

Steps:
  1. LP optimum V* (exact-certified simplex on the sampled constraints).
  2. "slack LP": maximise delta subject to  V >= theta * U  and
         Phi(n) <= -delta sigma_n,  Psi(l) >= delta sigma'_l,  leading coefficients >= delta * scale,
     sigma = sum of |terms| of the row at the solution of step 1 (cutting-plane loop on a fine grid).
  3. The Laguerre coefficients a[c][k] of p_c(X) = sum_k a[c][k] L_k^(21)(2X/7) are rounded to D significant
     digits (rationals); p_c is expanded exactly in monomials.
  4. check_cert.check (exact rational arithmetic) on the result.
"""
import sys, os, json, time
from fractions import Fraction
import mpmath
from mpmath import mp, mpf
import gmpy2
from gmpy2 import mpq
import lpcore as L
import check_cert

HERE = os.path.dirname(os.path.abspath(__file__))
TARGETS = {'T30': dict(a=30, mode='A7', U7=L.U7, U8=None, n0=8, U=L.U7),
           'T30c': dict(a=30, mode='A7', U7=L.U7C, U8=None, n0=8, U=L.U7C),
           'T32': dict(a=32, mode='A8', U7=L.U7, U8=L.U8, n0=9, U=L.U8)}


def round_sig(x, digits):
    """mpf -> Fraction with `digits` significant decimal digits"""
    if x == 0:
        return Fraction(0)
    s = mp.nstr(x, digits, strip_zeros=False, min_fixed=1, max_fixed=0)      # scientific notation
    return Fraction(s)


class DerivScale:
    """tau_n = max(|u P*'(u)|, |P*(u)|) e^(-u/2) at u = 4 pi n/7 for the class polynomial of the step-1 solution
    (sensitivity of the value to a relative perturbation of pi), same for Psi at u = 4 pi l."""
    def __init__(self, P, cex):
        d = P.d
        LM = L.lag_monomials(d)
        self.P = P
        self.polys = []
        for cl in range(7):
            co = [mpf(0)] * (d + 1)
            for k in range(d + 1):
                b = cex[P.idx[('m', k)]] + sum(cex[P.idx[('t', k, j)]] * L.q_of(v[cl], 60) for j, v in enumerate(P.vec[(-1) ** k]))
                for j in range(k + 1):
                    co[j] += mpf(int((b * LM[k][j]).numerator)) / mpf(int((b * LM[k][j]).denominator))
            self.polys.append(co)
        co = [mpf(0)] * (d + 1)
        for k in range(d + 1):
            for j in range(k + 1):
                v = (-1) ** k * cex[P.idx[('m', k)]] * LM[k][j]
                co[j] += mpf(int(v.numerator)) / mpf(int(v.denominator))
        self.psi = [x * P.alpha ** (-L.H) for x in co]

    @staticmethod
    def _tau(co, u):
        val = mp.polyval(co[::-1], u)
        der = mp.polyval([i * co[i] for i in range(len(co) - 1, 0, -1)], u)
        return max(abs(u * der), abs(val)) * mp.exp(-u / 2)

    def phi(self, n):
        return self._tau(self.polys[n % 7], 4 * mp.pi * n * self.P.alpha)

    def psi_(self, l):
        return self._tau(self.psi, 4 * mp.pi * l / (7 * self.P.alpha))


def slack_lp(P, cstar, V_min, ns, ls, prec, dscale=None):
    """maximise delta; returns (delta, c)"""
    dim = P.dim
    Q = lambda row: [L.q_of(x) for x in row]
    sig = lambda row: mp.fsum(abs(x * y) for x, y in zip(row, cstar))
    sig_n = (lambda n, r: dscale.phi(n)) if dscale else (lambda n, r: sig(r))
    sig_l = (lambda l, r: dscale.psi_(l)) if dscale else (lambda l, r: sig(r))
    eq, ge = [], []
    if P.mode == 'A7':
        eq.append((Q(P.phi_row(7) + [mpf(0)]), mpq(1)))
        if P.has_w:
            r = [-x for x in P.phi_row(8)]; r[P.idx['w']] = mpf(1)
            ge.append((Q(r + [mpf(0)]), mpq(0)))
    else:
        eq.append((Q(P.phi_row(8) + [mpf(0)]), mpq(1)))
        r = [-x for x in P.phi_row(7)]; r[P.idx['w']] = mpf(1)
        ge.append((Q(r + [mpf(0)]), mpq(0)))
    if P.has_w:
        r = [mpf(0)] * dim; r[P.idx['w']] = mpf(1)
        ge.append((Q(r + [mpf(0)]), mpq(0)))
    for n in ns:
        r = P.phi_row(n)
        ge.append((Q([-x for x in r] + [-sig_n(n, r)]), mpq(0)))
    for l in ls:
        r = P.psi_row(l)
        ge.append((Q(r + [-sig_l(l, r)]), mpq(0)))
    for r, lab in P.lead_rows():
        s = sig(r)
        if s == 0:
            s = abs(cstar[P.idx[('m', P.d)]])
        ge.append((Q(r + [-s]), mpq(0)))
    ge.append((Q(P.obj_row() + [mpf(0)]), L.q_of(mpf(V_min))))
    ge.append(([mpq(0)] * dim + [mpq(-1)], mpq(-1)))           # delta <= 1
    obj = [('delta', [mpq(0)] * dim + [mpq(1)])]
    while True:
        sx = L.hplp.Simplex(eq, ge, obj, prec=prec)
        st = sx.phase1()
        assert st == 'feasible', st
        res, val = sx.optimise(0, 'max')
        assert res == 'optimal', res
        okp, c, info = sx.exact_vertex()
        try:
            okd, bound, lamb, y, Nn = sx.exact_dual(0, 'max')
            cert = bool(okp and okd and sx.exact_value(0, c) == bound)
        except Exception:
            cert = False
        if cert or prec >= 8192:
            cc = [mpf(int(x.p)) / mpf(int(x.q)) for x in c]
            return cc[-1], cc[:-1], cert, prec
        prec *= 2


def rel_slacks(P, c, cstar, nmax, lmax, dscale=None):
    sig = lambda row: mp.fsum(abs(x * y) for x, y in zip(row, cstar))
    dot = lambda row: mp.fsum(x * y for x, y in zip(row, c))
    if dscale:
        sn = {n: -dot(P.phi_row(n)) / dscale.phi(n) for n in range(P.n0, nmax + 1)}
        sl = {l: dot(P.psi_row(l)) / dscale.psi_(l) for l in range(1, lmax + 1)}
    else:
        sn = {n: -dot(P.phi_row(n)) / sig(P.phi_row(n)) for n in range(P.n0, nmax + 1)}
        sl = {l: dot(P.psi_row(l)) / sig(P.psi_row(l)) for l in range(1, lmax + 1)}
    return sn, sl


def lag_mono(k, alpha=Fraction(1, 7)):
    """coefficients of L_k^(21)(2 alpha X) in X (Fractions)"""
    al = L.H - 1
    return [Fraction((-1) ** j * int(gmpy2.comb(k + al, k - j)), int(gmpy2.fac(j))) * (2 * alpha) ** j for j in range(k + 1)]


def make(fam, d, target, theta=None, digits=None, out=None, verbose=True, scale='lag', extra_digits=7, alpha=None):
    T = TARGETS[target]
    P = L.Problem(fam, d, T['a'], T['mode'], u7=T['U7'] if T['mode'] == 'A8' else None, u8=None, alpha=alpha)
    alpha = Fraction(1, 7) if alpha is None else alpha
    sc = float(1 / (7 * alpha))
    assert P.n0 == T['n0']
    t0 = time.time()
    if alpha == Fraction(1, 7):
        o1, ev1 = L.cutting_plane(P)
    else:
        o1, ev1 = L.cutting_plane(P, nmax0=int((3 * d + 40) * max(sc, 1)), lmax0=int((d // 2 + 15) / min(sc, 1)) + 5,
                                  nfine=int(max(600, 12 * d) * max(sc, 1)), lfine=int(max(150, 3 * d) / min(sc, 1)), far=True)
    assert ev1 is not None and o1['certified'], o1.get('status')
    Vstar = ev1['V']
    U = T['U']
    if verbose:
        print('step 1: V* = %s  (V*/U = %s)  [%.0fs]' % (mp.nstr(Vstar, 12), mp.nstr(Vstar / U, 6), time.time() - t0), flush=True)
    assert Vstar > U, 'target not feasible in this family / degree'
    if theta is None:
        theta = max(mp.sqrt(Vstar / U), mpf(1) + (Vstar / U - 1) / 2)
        theta = min(theta, Vstar / U)
    cstar = o1['c']
    nfine, lfine = ev1['tail'] or (int(max(600, 12 * d) * max(sc, 1)), int(max(150, 3 * d) / min(sc, 1)))
    ns = list(range(P.n0, int((3 * d + 40) * max(sc, 1)) + 1))
    ls = list(range(1, int((d // 2 + 15) / min(sc, 1)) + 6))
    prec = o1['prec']
    dscale = DerivScale(P, o1['c_exact']) if scale == 'deriv' else None
    for it in range(10):
        delta, c, cert, prec = slack_lp(P, cstar, theta * U, ns, ls, prec, dscale)
        sn, sl = rel_slacks(P, c, cstar, nfine, lfine, dscale)
        badn = [n for n, v in sn.items() if v < delta / 2 and n not in ns]
        badl = [l for l, v in sl.items() if v < delta / 2 and l not in ls]
        if verbose:
            print('step 2 (it %d): delta = %s cert=%s prec=%d, new n %s, new l %s  [%.0fs]' % (it, mp.nstr(delta, 5), cert, prec, badn[:10], badl[:10], time.time() - t0), flush=True)
        if not badn and not badl:
            break
        ns = sorted(set(ns) | set(badn)); ls = sorted(set(ls) | set(badl))
    assert delta > 0
    if digits is None:
        # rounding error of Phi(n) is about 10^-digits * (Laguerre term scale): compare with the smallest slack
        sig = lambda row: mp.fsum(abs(x * y) for x, y in zip(row, c))
        dot = lambda row: mp.fsum(x * y for x, y in zip(row, c))
        worst = min([-dot(P.phi_row(n)) / sig(P.phi_row(n)) for n in range(P.n0, nfine + 1)] + [dot(P.psi_row(l)) / sig(P.psi_row(l)) for l in range(1, lfine + 1)])
        digits = max(10, int(-mp.log10(worst)) + extra_digits)
        if verbose:
            print('   smallest slack / (Laguerre term scale) = %s -> rounding to %d digits' % (mp.nstr(worst, 4), digits), flush=True)
    # ---- Laguerre coefficients of p_c
    a_coef = {}
    for cl in range(7):
        a_coef[cl] = []
        for k in range(d + 1):
            v = c[P.idx[('m', k)]] + sum(c[P.idx[('t', k, j)]] * vec[cl] for j, vec in enumerate(P.vec[(-1) ** k])) / 2
            a_coef[cl].append(v)
    # normalise: scale so that the largest |a| is about 1 (pure cosmetics; the certificate is homogeneous)
    norm = max(abs(v) for cl in range(7) for v in a_coef[cl])
    rep = {'1': {i: 0 for i in range(7)}, '3': {0: 0, 1: 1, 2: 1, 4: 1, 3: 3, 5: 3, 6: 3}, '2': {0: 0, 1: 1, 2: 1, 3: 1, 4: 1, 5: 1, 6: 1},
           '7': {i: i for i in range(7)}, '4': {0: 0, 1: 1, 6: 1, 2: 2, 5: 2, 3: 3, 4: 3}}[fam]
    for cl in range(7):
        assert max(abs(x - y) for x, y in zip(a_coef[cl], a_coef[rep[cl]])) < mpf(10) ** -60 * norm
    a_rat = {}
    for cl in sorted(set(rep.values())):
        a_rat[cl] = [round_sig(v / norm, digits) for v in a_coef[cl]]
    LM = [lag_mono(k, alpha) for k in range(d + 1)]
    p_mono = {}
    for cl, coefs in a_rat.items():
        co = [Fraction(0)] * (d + 1)
        for k, ak in enumerate(coefs):
            for j in range(k + 1):
                co[j] += ak * LM[k][j]
        p_mono[cl] = co
    cert = {
        'description': 'test-function certificate: no even lattice of rank 44, level 7, det 7^a, min >= 14 with the stated bounds; see check_cert.py',
        'target': target, 'family': fam + '-class', 'rank': 44, 'h': 22, 'a': T['a'], 'alpha': str(alpha), 'degree': d,
        'n0': T['n0'], 'U7': T['U7'], 'U8': T['U8'] if T['n0'] == 9 else None,
        'lb': {str(k): v for k, v in L.LB.items()},
        'class_of_residue': {str(cl): rep[cl] for cl in range(7)},
        'laguerre': {str(cl): [str(v) for v in a_rat[cl]] for cl in a_rat},
        'laguerre_note': 'p_c(X) = sum_k laguerre[c][k] * L_k^(21)(2 alpha X),  X = pi |x|^2',
        'p': {str(cl): [str(v) for v in p_mono[rep[cl]]] for cl in range(7)},
        'lp': {'V_star': mp.nstr(Vstar, 15), 'theta': mp.nstr(theta, 8), 'delta': mp.nstr(delta, 8), 'round_digits': digits, 'slack_scale': scale},
    }
    res = check_cert.check(cert, quiet=not verbose)
    if not res:
        print('CHECK FAILED')
        return None
    cert['N1'], cert['L1'] = res['N1'], res['L1']
    cert['verified'] = {'ratio_iii': res['ratio'], 'rational': res['rational'], 'lhs': res['lhs'], 'rhs': res['rhs'],
                        'worst_rel_slack_n': res['worst_rel_slack']}
    out = out or os.path.join(HERE, 'cert_%s_%s_d%d.json' % (target, (fam + 'class') if alpha == Fraction(1, 7) else 'plain_alpha%d_%d' % (alpha.numerator, alpha.denominator), d))
    json.dump(cert, open(out, 'w'), indent=1)
    if verbose:
        print('written', out, ' [%.0fs]' % (time.time() - t0))
    return cert


if __name__ == '__main__':
    args = sys.argv[1:]
    fam, d, target = args[0], int(args[1]), args[2]
    theta = mpf(args[args.index('--theta') + 1]) if '--theta' in args else None
    digits = int(args[args.index('--digits') + 1]) if '--digits' in args else None
    out = args[args.index('--out') + 1] if '--out' in args else None
    scale = args[args.index('--scale') + 1] if '--scale' in args else 'lag'
    xd = int(args[args.index('--xdigits') + 1]) if '--xdigits' in args else 7
    alpha = Fraction(args[args.index('--alpha') + 1]) if '--alpha' in args else None
    make(fam, d, target, theta=theta, digits=digits, out=out, scale=scale, extra_digits=xd, alpha=alpha)
