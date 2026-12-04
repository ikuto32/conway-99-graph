"""LP for test-function certificates (rank 44, level 7), Laguerre parametrisation.

Identity (validated in validate.py, column LAG):  with u_n = 4 pi n/7,  L_k = L_k^(21),
    Phi_c(n)  = sum_k b[c][k] L_k(u_n) e^(-u_n/2)                      (c = n mod 7, coefficient of A_n)
    Psi(l)    = 7^22 sum_k (-1)^k m_k L_k(4 pi l) e^(-2 pi l)          (coefficient of B_l, before 7^(-a/2))
    b[c][k]   = m_k + sum_j t[k][j] E^(eps_k)_j(c),   eps_k = (-1)^k,
where E^(+)_j, E^(-)_j run through a basis of the mean-zero eigenvectors of M = Kl/7 for the eigenvalue +1 / -1
(3 each for the 7-class family; (6,-1,-1) / (0,1,-1) on (0,QR,NR) for the 3-class family; the 2-class
family has only (6,-1,-1), i.e. t_k = 0 for odd k).
        sum_n A_n Phi_{n mod 7}(n) = 7^(-a/2) sum_l B_l Psi(l).
The polynomials of the statement are p_c(X) = sum_k a[c][k] L_k(2X/7), a[c][k] = m_k + (1/2) sum_j t[k][j] E_j(c).

LP ("mode A7"):  maximise  V7 = 7^(-a/2) [Psi(0) + sum lb_l Psi(l)] - Phi_0(0) - U8 w8
                 s.t. Phi_0(7) = 1, Phi(n) <= 0 (n >= n0), Psi(l) >= 0 (l >= 1), w8 >= Phi_1(8), w8 >= 0
                 (without U8: Phi_1(8) <= 0).   Then A_7 >= V7.
LP ("mode A8"):  maximise  V8 = 7^(-a/2) [...] - Phi_0(0) - U7 w7
                 s.t. Phi_1(8) = 1, w7 >= Phi_0(7), w7 >= 0, Phi(n) <= 0 (n >= 9), Psi(l) >= 0.  Then A_8 >= V8.
"""
import sys, os, time, json
import mpmath
from mpmath import mp, mpf, pi, exp
import gmpy2
from gmpy2 import mpq
HERE = os.path.dirname(os.path.abspath(__file__))
sys.path.insert(0, os.path.join(HERE, '..', '..', 'modular'))
import hplp

mp.dps = 90
H = 22
LB = {2: 462, 3: 24948, 4: 1398474, 5: 18001368, 6: 86270184, 7: 208016424, 8: 263109924,
      9: 129682476, 10: 28615356, 11: 2910600, 12: 110880}
U7, U7C, U8 = 14058, 941094, 148995
CLS3 = [0, 1, 1, 2, 1, 2, 2]


def lag_table(u, kmax):
    """[L_k^(21)(u) for k <= kmax]"""
    al = H - 1
    out = [mpf(1), 1 + al - u]
    for k in range(1, kmax):
        out.append(((2 * k + 1 + al - u) * out[k] - (k + al) * out[k - 1]) / (k + 1))
    return out[:kmax + 1]


_cacheA, _cacheB = {}, {}


def rowA(n, kmax, alpha=None):
    """L_k(u_n) e^(-u_n/2), u_n = 4 pi alpha n   (alpha = 1/7 by default)"""
    alpha = mpf(1) / 7 if alpha is None else alpha
    key = (n, kmax, mp.nstr(alpha, 30))
    if key not in _cacheA:
        u = 4 * pi * n * alpha
        tab = lag_table(u, kmax)
        # far rows (only used for sign constraints): positive rescaling instead of the Gaussian factor
        g = exp(-u / 2) if u < 4000 else 1 / max(abs(v) for v in tab)
        _cacheA[key] = [v * g for v in tab]
    return _cacheA[key]


def rowB(l, kmax, alpha=None):
    """alpha^-22 (-1)^k L_k(u) e^(-u/2), u = 4 pi l/(7 alpha)"""
    alpha = mpf(1) / 7 if alpha is None else alpha
    key = (l, kmax, mp.nstr(alpha, 30))
    if key not in _cacheB:
        u = 4 * pi * l / (7 * alpha)
        tab = lag_table(u, kmax)
        g = exp(-u / 2) * alpha ** (-H) if u < 4000 else 1 / max(abs(v) for v in tab)
        _cacheB[key] = [(-1) ** k * v * g for k, v in enumerate(tab)]
    return _cacheB[key]


def family_vectors(fam):
    """{+1: [vectors of length 7], -1: [...]}"""
    if fam == '3':
        return {1: [[mpf(6)] + [mpf(-1)] * 6], -1: [[mpf(0)] + [mpf(1) if CLS3[c] == 1 else mpf(-1) for c in range(1, 7)]]}
    if fam == '2':
        return {1: [[mpf(6)] + [mpf(-1)] * 6], -1: []}
    if fam == '1':          # plain Poisson with one radial function (no twisted identities)
        return {1: [], -1: []}
    if fam == '4':          # even class functions: classes {0},{1,6},{2,5},{3,4}
        z = [mp.expj(2 * pi * c / 7) for c in range(7)]
        M = mp.matrix(7, 7)
        for c in range(7):
            for c2 in range(7):
                M[c, c2] = mp.re(sum(z[(-(pow(k, -1, 7) * c + k * c2)) % 7] for k in range(1, 7))) / 7
        out = {}
        for eps, cnt in ((1, 2), (-1, 1)):
            vecs = []
            for c in (1, 2, 3):
                v = mp.matrix([mpf(1) if i in (c, 7 - c) else mpf(0) for i in range(7)]) - 2 * mp.ones(7, 1) / 7
                w = (v + eps * (M * v)) / 2
                cand = vecs + [[w[i] for i in range(7)]]
                sv = mp.svd_r(mp.matrix(cand), compute_uv=False)
                if min(sv) > mpf(10) ** -20 * max(sv):
                    vecs = cand
            assert len(vecs) == cnt, (eps, len(vecs))
            for v in vecs:
                mv = M * mp.matrix(v)
                assert max(abs(mv[i] - eps * v[i]) for i in range(7)) < mpf(10) ** -60
                assert max(abs(v[i] - v[7 - i]) for i in range(1, 7)) < mpf(10) ** -60
            out[eps] = vecs
        return out
    if fam == '7':
        z = [mp.expj(2 * pi * c / 7) for c in range(7)]
        M = mp.matrix(7, 7)
        for c in range(7):
            for c2 in range(7):
                M[c, c2] = mp.re(sum(z[(-(pow(k, -1, 7) * c + k * c2)) % 7] for k in range(1, 7))) / 7
        out = {}
        for eps in (1, -1):
            first = family_vectors('3')[eps][0]
            vecs = [first]
            for c in range(7):
                v = mp.matrix([mpf(1) if i == c else mpf(0) for i in range(7)]) - mp.ones(7, 1) / 7
                w = (v + eps * (M * v)) / 2
                cand = vecs + [[w[i] for i in range(7)]]
                # rank test
                A = mp.matrix(cand)
                sv = mp.svd_r(A, compute_uv=False)
                if min(sv) > mpf(10) ** -20 * max(sv):
                    vecs = cand
                if len(vecs) == 3:
                    break
            assert len(vecs) == 3
            # check eigen-property
            for v in vecs:
                mv = M * mp.matrix(v)
                assert max(abs(mv[i] - eps * v[i]) for i in range(7)) < mpf(10) ** -60
            out[eps] = vecs
        return out
    raise ValueError(fam)


def q_of(x, digits=45):
    """rational approximation (exact value of the mpf rounded to `digits` significant digits)"""
    if x == 0:
        return mpq(0)
    old = mp.dps
    mp.dps = digits
    y = +mpf(x)
    mp.dps = old
    man, e = int(y.man), int(y.exp)
    s = -1 if y < 0 else 1
    return mpq(s * abs(man) * 2 ** e) if e >= 0 else mpq(s * abs(man), 2 ** (-e))


class Problem:
    def __init__(self, fam, d, a, mode, u7=None, u8=None, n0=None, lb=LB, alpha=None):
        self.fam, self.d, self.a, self.mode, self.u7, self.u8 = fam, d, a, mode, u7, u8
        self.alpha = mpf(1) / 7 if alpha is None else mpf(alpha.numerator) / mpf(alpha.denominator)
        self.alpha_q = mpq(1, 7) if alpha is None else mpq(alpha.numerator, alpha.denominator)
        assert alpha is None or fam == '1' or self.alpha_q == mpq(1, 7), 'the twisted identities need alpha = 1/7'
        self.lb = lb
        self.vec = family_vectors(fam)
        # variables: m_0..m_d, then t[k][j], then w
        self.idx = {}
        for k in range(d + 1):
            self.idx[('m', k)] = len(self.idx)
        for k in range(d + 1):
            for j in range(len(self.vec[(-1) ** k])):
                self.idx[('t', k, j)] = len(self.idx)
        self.has_w = (mode == 'A7' and u8 is not None) or (mode == 'A8')
        if self.has_w:
            self.idx['w'] = len(self.idx)
        self.dim = len(self.idx)
        self.n0 = n0 if n0 is not None else (9 if (mode == 'A8' or u8 is not None) else 8)

    # --- functionals as mp rows -----------------------------------------------------------------
    def phi_row(self, n):
        c = n % 7
        r = [mpf(0)] * self.dim
        base = rowA(n, self.d, self.alpha)
        for k in range(self.d + 1):
            r[self.idx[('m', k)]] = base[k]
            for j, v in enumerate(self.vec[(-1) ** k]):
                r[self.idx[('t', k, j)]] = v[c] * base[k]
        return r

    def psi_row(self, l):
        r = [mpf(0)] * self.dim
        base = rowB(l, self.d, self.alpha)
        for k in range(self.d + 1):
            r[self.idx[('m', k)]] = base[k]
        return r

    def rhs_row(self):
        """7^(-a/2) [Psi(0) + sum lb_l Psi(l)]"""
        r = self.psi_row(0)
        for l, cnt in self.lb.items():
            pr = self.psi_row(l)
            r = [x + cnt * y for x, y in zip(r, pr)]
        s = mpf(7) ** (-(self.a // 2))
        return [s * x for x in r]

    def obj_row(self):
        r = self.rhs_row()
        p0 = self.phi_row(0)
        r = [x - y for x, y in zip(r, p0)]
        if self.has_w:
            r[self.idx['w']] = -mpf(self.u8 if self.mode == 'A7' else self.u7)
        return r

    # --- LP -------------------------------------------------------------------------------------
    def build(self, ns, ls):
        Q = lambda row: [q_of(x) for x in row]
        neg = lambda row: [-x for x in row]
        eq, ge, labels = [], [], []
        if self.mode == 'A7':
            eq.append((Q(self.phi_row(7)), mpq(1)))
            if self.has_w:
                r = neg(self.phi_row(8)); r[self.idx['w']] = mpf(1)
                ge.append((Q(r), mpq(0))); labels.append('w>=Phi(8)')
                r = [mpf(0)] * self.dim; r[self.idx['w']] = mpf(1)
                ge.append((Q(r), mpq(0))); labels.append('w>=0')
        else:
            eq.append((Q(self.phi_row(8)), mpq(1)))
            r = neg(self.phi_row(7)); r[self.idx['w']] = mpf(1)
            ge.append((Q(r), mpq(0))); labels.append('w>=Phi(7)')
            r = [mpf(0)] * self.dim; r[self.idx['w']] = mpf(1)
            ge.append((Q(r), mpq(0))); labels.append('w>=0')
        for n in ns:
            if n < self.n0:
                continue
            ge.append((Q(neg(self.phi_row(n))), mpq(0))); labels.append('Phi(%d)<=0' % n)
        for l in ls:
            ge.append((Q(self.psi_row(l)), mpq(0))); labels.append('Psi(%d)>=0' % l)
        return eq, ge, labels

    def lead_rows(self):
        """rows (>= 0): m_d and b[c][d] for all classes (d odd: Phi -> -oo, Psi -> +oo at infinity)"""
        d = self.d
        rows = []
        r = [mpf(0)] * self.dim; r[self.idx[('m', d)]] = mpf(1)
        rows.append((r, 'lead m'))
        seen = set()
        for cl in range(7):
            key = tuple(mp.nstr(v[cl], 30) for v in self.vec[(-1) ** d])
            if key in seen:
                continue
            seen.add(key)
            r = [mpf(0)] * self.dim; r[self.idx[('m', d)]] = mpf(1)
            for j, v in enumerate(self.vec[(-1) ** d]):
                r[self.idx[('t', d, j)]] = v[cl]
            rows.append((r, 'lead b%d' % cl))
        return rows

    def solve(self, ns, ls, prec=1024, log=None, extra_ge=(), maxprec=8192, lead=True):
        eq, ge, labels = self.build(ns, ls)
        if lead and self.d % 2 == 1:
            for r, lab in self.lead_rows():
                ge.append(([q_of(x) for x in r], mpq(0))); labels.append(lab)
        for row, rhs, lab in extra_ge:
            ge.append(([q_of(x) for x in row], q_of(rhs))); labels.append(lab)
        obj = [('V', [q_of(x) for x in self.obj_row()])]
        while True:
            sx = hplp.Simplex(eq, ge, obj, prec=prec, log=log)
            st = sx.phase1()
            if st != 'feasible':
                # certify infeasibility
                Nn = sx.farkas_support()
                try:
                    ok = sx.exact_farkas(Nn)[0]
                except Exception:
                    ok = False
                if ok or prec >= maxprec:
                    return {'status': st, 'certified': bool(ok), 'prec': prec}
                prec *= 2
                continue
            res, val = sx.optimise(0, 'max')
            out = {'status': res, 'value': float(val), 'prec': prec, 'pivots': sx.npiv}
            if res != 'optimal':
                return out
            okp, c, info = sx.exact_vertex()
            try:
                okd, bound, lamb, y, Nn = sx.exact_dual(0, 'max')
                v = sx.exact_value(0, c)
                cert = bool(okp and okd and v == bound)
            except Exception:
                cert = False
            out['certified'] = cert
            if cert or prec >= maxprec:
                out['exact_ok'] = bool(okp)
                out['c_exact'] = [mpq(int(x.p), int(x.q)) for x in c]
                out['c'] = [mpf(int(x.p)) / mpf(int(x.q)) for x in c]
                out['tight'] = [labels[i] for i in sx.nonbasic()]
                return out
            prec *= 2

    # --- evaluation -----------------------------------------------------------------------------
    def evaluate(self, c, nmax=1500, lmax=300):
        """fine re-evaluation: returns dict with violations and value"""
        dot = lambda r: mp.fsum(x * y for x, y in zip(r, c))
        viol_n, viol_l = [], []
        for n in range(self.n0, nmax + 1):
            r = self.phi_row(n)
            v = dot(r)
            sc = mp.fsum(abs(x * y) for x, y in zip(r, c))
            if v > mpf(10) ** -40 * sc:
                viol_n.append((n, v / sc))
        for l in range(1, lmax + 1):
            r = self.psi_row(l)
            v = dot(r)
            sc = mp.fsum(abs(x * y) for x, y in zip(r, c))
            if v < -mpf(10) ** -40 * sc:
                viol_l.append((l, v / sc))
        return {'viol_n': viol_n, 'viol_l': viol_l, 'V': dot(self.obj_row()),
                'phi0': dot(self.phi_row(0)), 'phi7': dot(self.phi_row(7)), 'phi8': dot(self.phi_row(8)),
                'rhs': dot(self.rhs_row())}

    def leading(self, c):
        """b[c][d] for the classes (must all be > 0 for d odd: Phi -> -oo) and m_d (> 0: Psi -> +oo)"""
        d = self.d
        md = c[self.idx[('m', d)]]
        bs = []
        for cl in range(7):
            bs.append(md + sum(c[self.idx[('t', d, j)]] * v[cl] for j, v in enumerate(self.vec[(-1) ** d])))
        return md, bs


def lag_monomials(kmax, dps=None):
    """[[coefficients of u^j in L_k^(21)(u)] for k <= kmax]  (exact mpq)"""
    al = H - 1
    out = []
    for k in range(kmax + 1):
        row = []
        for j in range(k + 1):
            # (-1)^j C(k+al, k-j) / j!
            row.append(mpq((-1) ** j * int(gmpy2.comb(k + al, k - j)), int(gmpy2.fac(j))))
        out.append(row)
    return out


def taylor_shift(co, u0):
    co = list(co)
    n = len(co)
    for i in range(n - 1):
        for j in range(n - 2, i - 1, -1):
            co[j] += u0 * co[j + 1]
    return co


def tail_ok(P, cex, nfine, lfine, digits=40):
    """True iff for every class the polynomial in u of Phi_c has all Taylor coefficients <= 0 at u = 4 pi nfine/7
    (lower rational bound of it) and the polynomial of Psi has all Taylor coefficients >= 0 at u = 4 pi lfine.
    cex: exact mpq solution.  Rational arithmetic (the class vectors are rounded to `digits`-digit rationals)."""
    d = P.d
    LM = lag_monomials(d)
    pi_lo = mpq(314159265358979323846264338327, 10 ** 29)
    res = True
    polys = {}
    for cl in range(7):
        key = tuple(mp.nstr(v[cl], 30) for eps in (1, -1) for v in P.vec[eps])
        if key in polys:
            continue
        co = [mpq(0)] * (d + 1)
        for k in range(d + 1):
            b = cex[P.idx[('m', k)]] + sum(cex[P.idx[('t', k, j)]] * q_of(v[cl], digits) for j, v in enumerate(P.vec[(-1) ** k]))
            for j in range(k + 1):
                co[j] += b * LM[k][j]
        polys[key] = co
        sh = taylor_shift(co, 4 * pi_lo * nfine * P.alpha_q)
        if not all(x <= 0 for x in sh):
            res = False
    co = [mpq(0)] * (d + 1)
    for k in range(d + 1):
        for j in range(k + 1):
            co[j] += (-1) ** k * cex[P.idx[('m', k)]] * LM[k][j]
    sh = taylor_shift(co, 4 * pi_lo * lfine / (7 * P.alpha_q))
    if not all(x >= 0 for x in sh):
        res = False
    return res


def cutting_plane(P, nmax0=None, lmax0=None, prec=1024, verbose=False, maxit=20, nfine=None, lfine=None, far=False):
    d = P.d
    nmax0 = nmax0 or (3 * d + 40)
    lmax0 = lmax0 or (d // 2 + 15)
    nfine = nfine or max(600, 12 * d)
    lfine = lfine or max(150, 3 * d)
    ns = list(range(P.n0, nmax0 + 1))
    ls = list(range(1, lmax0 + 1))
    if far:         # far sample points (geometric), to pin down the asymptotic signs from the start
        ns += [nfine * 2 ** j + c for j in range(1, 40) for c in (range(7) if P.fam != '1' else (0,))]
        ls += [lfine * 2 ** j for j in range(1, 40)]
    out, ev = None, None
    for it in range(maxit):
        t0 = time.time()
        out = P.solve(ns, ls, prec=prec)
        if out['status'] == 'unbounded' and max(ns) < 20 * d:
            ns = sorted(set(ns) | set(range(max(ns) + 1, int(1.5 * max(ns)) + 1)))
            continue
        if out['status'] != 'optimal' or 'c' not in out:
            return out, None
        prec = out['prec']
        ev = P.evaluate(out['c'], nfine, lfine)
        ev['tail'] = None
        if verbose:
            print('    it %d: V=%s cert=%s prec=%d viol n %s l %s  (%.0fs)' % (it, mp.nstr(ev['V'], 10), out['certified'], prec, [v[0] for v in ev['viol_n'][:8]], [v[0] for v in ev['viol_l'][:8]], time.time() - t0), flush=True)
        if not ev['viol_n'] and not ev['viol_l']:
            # tail: Taylor criterion at the end of the fine range; if it fails, look for violations far out
            # (n, l = fine range * 2^j) and add them to the sample
            if tail_ok(P, out['c_exact'], nfine, lfine):
                ev['tail'] = (nfine, lfine)
                return out, ev
            dot = lambda r: mp.fsum(x * y for x, y in zip(r, out['c']))
            far_n = [nfine * 2 ** j + c for j in range(1, 40) for c in range(7)]
            far_l = [lfine * 2 ** j for j in range(1, 40)]
            sca = lambda r: mp.fsum(abs(x * y) for x, y in zip(r, out['c']))
            vn = [n for n in far_n if n not in ns and dot(P.phi_row(n)) > mpf(10) ** -40 * sca(P.phi_row(n))]
            vl = [l for l in far_l if l not in ls and dot(P.psi_row(l)) < -mpf(10) ** -40 * sca(P.psi_row(l))]
            if verbose:
                print('       tail criterion fails; far violations n %s l %s' % (vn[:7], vl[:5]), flush=True)
            if not vn and not vl:
                # no violation found: enlarge the fine range once and accept only if the Taylor criterion holds there
                for mult in (4, 16, 64):
                    if tail_ok(P, out['c_exact'], mult * nfine, mult * lfine):
                        ev2 = P.evaluate(out['c'], mult * nfine, mult * lfine)
                        if not ev2['viol_n'] and not ev2['viol_l']:
                            ev['tail'] = (mult * nfine, mult * lfine)
                            return out, ev
                        ev['viol_n'], ev['viol_l'] = ev2['viol_n'], ev2['viol_l']
                        break
                else:
                    return out, ev          # tail stays None: not proven
            else:
                ev['viol_n'] = [(n, 0) for n in vn]
                ev['viol_l'] = [(l, 0) for l in vl]
        ns = sorted(set(ns) | set(v[0] for v in ev['viol_n']))
        ls = sorted(set(ls) | set(v[0] for v in ev['viol_l']))
    return out, ev


if __name__ == '__main__':
    fam, d, a, mode = sys.argv[1], int(sys.argv[2]), int(sys.argv[3]), sys.argv[4]
    u7 = U7 if mode == 'A8' else None
    u8 = U8 if '--u8' in sys.argv else None
    P = Problem(fam, d, a, mode, u7=u7, u8=u8)
    t0 = time.time()
    out, ev = cutting_plane(P, verbose=True)
    print(fam, d, a, mode, out['status'], 'dim', P.dim, 'time %.0fs' % (time.time() - t0))
    if ev:
        print('  V = %s   phi0 %s phi7 %s phi8 %s rhs %s' % tuple(mp.nstr(ev[k], 12) for k in ('V', 'phi0', 'phi7', 'phi8', 'rhs')))
        md, bs = P.leading(out['c'])
        print('  leading m_d %s   b_d %s' % (mp.nstr(md, 5), [mp.nstr(b, 5) for b in bs]))
        print('  tight:', out['tight'])
