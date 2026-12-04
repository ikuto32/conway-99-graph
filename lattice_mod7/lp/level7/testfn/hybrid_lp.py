"""Hybrid family (numerical exploration): class functions at alpha = 1/7 (degree d1, family FAM) plus one
independent radial function used only in the Poisson formula (P) at another rate alpha2 (degree d2):
    Phi(n) = Phi^{class}_{n mod 7}(n) + sum_k m'_k L_k(4 pi alpha2 n) e^(-2 pi alpha2 n)
    Psi(l) = Psi^{class}(l) + alpha2^-22 sum_k (-1)^k m'_k L_k(4 pi l/(7 alpha2)) e^(-2 pi l/(7 alpha2)).
    python hybrid_lp.py FAM MODE a d1 d2 alpha2
The sign conditions are imposed on a sample (n <= NS, l <= LS and geometric far points) and re-evaluated
(90 digits) on n <= 3000, l <= 1500 and far points; no rigorous tail check (two different Gaussians).
"""
import sys, time
from fractions import Fraction
import lpcore as L
from mpmath import mp, mpf


class Hybrid(L.Problem):
    def __init__(self, fam, d1, d2, a, mode, alpha2, u7=None, u8=None):
        super().__init__(fam, d1, a, mode, u7=u7, u8=u8)
        self.d2 = d2
        self.alpha2 = mpf(alpha2.numerator) / alpha2.denominator
        self.alpha2_q = alpha2
        self.off = self.dim
        self.dim += d2 + 1
        self._base_phi = super().phi_row
        self._base_psi = super().psi_row

    def phi_row(self, n):
        r = self._base_phi(n) + [mpf(0)] * (self.d2 + 1)
        r[self.off:] = L.rowA(n, self.d2, self.alpha2) if n < 10 ** 6 else [mpf(0)] * (self.d2 + 1)
        if n >= 10 ** 6:        # far rows are rescaled: only the dominant (slower decaying) part is kept
            pass
        return r

    def psi_row(self, l):
        r = self._base_psi(l) + [mpf(0)] * (self.d2 + 1)
        r[self.off:] = L.rowB(l, self.d2, self.alpha2)
        return r

    def obj_row(self):
        r = self.rhs_row()
        p0 = self.phi_row(0)
        r = [x - y for x, y in zip(r, p0)]
        if self.has_w:
            r[self.idx['w']] = -mpf(self.u8 if self.mode == 'A7' else self.u7)
        return r


def tails(P, cex, NF, LF):
    """sufficient tail criterion: beyond n = NF the class part and the plain part are separately <= 0 (all Taylor
    coefficients at the corresponding u), beyond l = LF both parts of Psi are separately >= 0."""
    ok1 = L.tail_ok(P, cex, NF, LF)
    LM = L.lag_monomials(P.d2)
    pi_lo = L.mpq(314159265358979323846264338327, 10 ** 29)
    al = L.mpq(int(P.alpha2_q.numerator), int(P.alpha2_q.denominator))
    co = [L.mpq(0)] * (P.d2 + 1); cod = [L.mpq(0)] * (P.d2 + 1)
    for k in range(P.d2 + 1):
        for j in range(k + 1):
            co[j] += cex[P.off + k] * LM[k][j]
            cod[j] += (-1) ** k * cex[P.off + k] * LM[k][j]
    ok2 = all(x <= 0 for x in L.taylor_shift(co, 4 * pi_lo * NF * al))
    ok3 = all(x >= 0 for x in L.taylor_shift(cod, 4 * pi_lo * LF / (7 * al)))
    return bool(ok1 and ok2 and ok3)


def run(fam, mode, a, d1, d2, alpha2, verbose=True, NS=None, LS=None):
    P = Hybrid(fam, d1, d2, a, mode, alpha2, u7=L.U7 if mode == 'A8' else None)
    sc = float(1 / (7 * alpha2))
    NS = NS or max(3 * d1 + 40, int((3 * d2 + 40) * max(sc, 1)))
    LS = LS or max(d1 // 2 + 15, int((d2 // 2 + 15) / min(sc, 1)) + 5)
    ns = list(range(P.n0, NS + 1)); ls = list(range(1, LS + 1))
    NF, LF = 3000, 1500
    prec = 1024
    for it in range(15):
        t0 = time.time()
        r = [mpf(0)] * P.dim; r[P.off + P.d2] = mpf(1)
        out = P.solve(ns, ls, prec=prec, lead=True, extra_ge=[(r, mpf(0), 'lead plain')])
        if out['status'] != 'optimal' or 'c' not in out:
            return out, None
        prec = out['prec']
        c = out['c']
        dot = lambda r: mp.fsum(x * y for x, y in zip(r, c))
        sca = lambda r: mp.fsum(abs(x * y) for x, y in zip(r, c))
        vn = [n for n in range(P.n0, NF + 1) if n not in ns and dot(P.phi_row(n)) > mpf(10) ** -40 * sca(P.phi_row(n))]
        vl = [l for l in range(1, LF + 1) if l not in ls and dot(P.psi_row(l)) < -mpf(10) ** -40 * sca(P.psi_row(l))]
        V = dot(P.obj_row())
        if verbose:
            print('   it %d: V=%s cert=%s prec=%d viol n %s l %s (%.0fs)' % (it, mp.nstr(V, 10), out['certified'], prec, vn[:6], vl[:6], time.time() - t0), flush=True)
        if not vn and not vl:
            out['tail'] = tails(P, out['c_exact'], NF, LF)
            return out, V
        ns = sorted(set(ns) | set(vn)); ls = sorted(set(ls) | set(vl))
    return out, None


if __name__ == '__main__':
    fam, mode, a, d1s, d2s, al = sys.argv[1], sys.argv[2], int(sys.argv[3]), sys.argv[4], sys.argv[5], Fraction(sys.argv[6])
    for d1 in [int(x) for x in d1s.split(',')]:
        for d2 in [int(x) for x in d2s.split(',')]:
            t0 = time.time()
            out, V = run(fam, mode, a, d1, d2, al, verbose='-v' in sys.argv)
            print('hybrid %s %s a=%d d1=%d d2=%d alpha2=%s: %s V=%s cert=%s tail_criterion=%s (%.0fs)' % (fam, mode, a, d1, d2, al, out.get('status'), None if V is None else mp.nstr(V, 10), out.get('certified'), out.get('tail'), time.time() - t0), flush=True)
