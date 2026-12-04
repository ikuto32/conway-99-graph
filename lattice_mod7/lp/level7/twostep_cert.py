"""Search for a robust two-step certificate (real-ray sign conditions) for the overlattice Lambda.

Unknown polynomials in X = pi |x|^2 (Laguerre basis l_j(X) = L_j^{(21)}(2X/7), W l_j = (-1)^j l_j):
   p0 = sum u_j l_j (j < D),  pcp = sum_{j even} v_j l_j,  psm = sum_{j odd} w_j l_j
   P_r = p0 + cos(2 pi r/7) pcp + sin(2 pi r/7) psm   (r mod 7),   q0(Y) = sum u_j (-1)^j L_j(14 Y)
Conditions (t = n real, X = 2 pi t):
   P_r(2 pi t) <= -delta * env(t)   for real t >= n_r  (n_r = least n >= n0 with n = r mod 7)
   q0(2 pi l/7) >= delta * envq(l)  for real l >= 0        (q0 on the dual side: Y = 2 pi l/7)
   gap := 7^(22-a/2) (q0(0) + sum_l lb_l q0(2 pi l/7) e^{-2 pi l}) - (P_0(0) + sum_{7<=n<n0} U_n M_n e^{-2 pi n/7}) = 1
   M_n >= P_{n mod 7}(2 pi n), M_n >= 0
maximise delta.  Cutting planes on a grid.
"""
import sys, os, json, pickle
import mpmath as mp
from gmpy2 import mpq
HERE = os.path.dirname(os.path.abspath(__file__))
sys.path.insert(0, os.path.join(HERE, '..', 'modular'))
sys.path.insert(0, os.path.join(HERE, '..'))
import hplp, lam_lp
mp.mp.prec = 700
pi = mp.pi


def toq(x):
    m, e = mp.frexp(x)
    return mpq(int(mp.ldexp(m, 600))) * (mpq(2) ** (int(e) - 600))


class Cert:
    def __init__(self, a, D, n0, U, Lmax=14, dualfam=False):
        self.a, self.D, self.n0, self.U = a, D, n0, U
        self.cols = [('p0', j) for j in range(D)] + [('pc', j) for j in range(0, D, 2)] + [('ps', j) for j in range(1, D, 2)]
        self.nc = len(self.cols)
        self.extra = list(range(7, n0))
        self.nv = self.nc + len(self.extra) + 1          # + M_n + delta
        self.lb = {l: c for l, c in lam_lp.known_lb().items() if l <= Lmax}
        self.sc = mp.mpf(7) ** (22 - a // 2)
        self.gmin = float(os.environ.get('GMIN', 0.05))
        self.cs = [(mp.cos(2 * pi * r / 7), mp.sin(2 * pi * r / 7)) for r in range(7)]
        self.cs[0] = (mp.mpf(1), mp.mpf(0))

    def lagv(self, x):
        # L_j^{(21)}(x) = sum_i (-1)^i C(j+21, j-i) x^i / i!   (explicit sum, exact integer binomials)
        x = mp.mpf(x)
        pw = [mp.mpf(1)]
        for i in range(1, self.D):
            pw.append(pw[-1] * x / i)
        return [mp.fsum((-1) ** i * int(mp.binomial(j + 21, j - i)) * pw[i] for i in range(j + 1)) for j in range(self.D)]

    def Prow(self, r, t, gauss=True):
        """coefficients of P_r(2 pi t) [times exp(-2 pi t/7)]"""
        x = 4 * pi * t / 7
        lv = self.lagv(x)
        g = mp.exp(-2 * pi * t / 7) if gauss else 1
        c, s = self.cs[r % 7]
        row = []
        for kind, j in self.cols:
            row.append(lv[j] * g * (1 if kind == 'p0' else c if kind == 'pc' else s))
        return row

    def Qrow(self, l, gauss=True):
        """coefficients of q0(2 pi l/7) [times exp(-2 pi l)]"""
        lv = self.lagv(4 * pi * l)
        g = mp.exp(-2 * pi * l) if gauss else 1
        return [((-1) ** j * lv[j] * g if kind == 'p0' else mp.mpf(0)) for kind, j in self.cols]

    def env(self, t):
        x = 4 * pi * t / 7
        return mp.exp(-2 * pi * t / 7) * (1 + x ** (self.D - 1) / mp.factorial(self.D - 1))

    def envq(self, l):
        x = 4 * pi * l
        return mp.exp(-2 * pi * l) * (1 + x ** (self.D - 1) / mp.factorial(self.D - 1))

    def nr(self, r):
        n = self.n0
        while n % 7 != r:
            n += 1
        return n

    def solve(self, pts, qpts, maximise=True, log=None):
        nv, nc = self.nv, self.nc
        iD = nv - 1
        def full(row, extra=None):
            r = [toq(v) for v in row] + [mpq(0)] * (nv - nc)
            for k, v in (extra or {}).items():
                r[k] = toq(v)
            return r
        ge = []
        for (r, t) in pts:
            ge.append((full([-v for v in self.Prow(r, t)], {iD: -self.env(t)}), mpq(0)))
        for l in qpts:
            ge.append((full(self.Qrow(l), {iD: -self.envq(l)}), mpq(0)))
        for i, n in enumerate(self.extra):
            ge.append((full([-v for v in self.Prow(n % 7, n, gauss=False)], {nc + i: mp.mpf(1)}), mpq(0)))
            ge.append((full([mp.mpf(0)] * nc, {nc + i: mp.mpf(1)}), mpq(0)))
        ge.append((full([mp.mpf(0)] * nc, {iD: mp.mpf(1)}), mpq(0)))        # delta >= 0
        # normalisation: sc * sum_l lb_l q0(2 pi l/7) e^{-2 pi l} = 1 ;  gap >= gmin
        val = [self.sc * (q0 + sum(c * ql for c, ql in zip(self.lb.values(), qs))) - p
               for q0, p, *qs in zip(self.Qrow(0), self.Prow(0, 0), *[self.Qrow(l) for l in self.lb])]
        nrm = [self.sc * sum(c * ql for c, ql in zip(self.lb.values(), qs))
               for qs in zip(*[self.Qrow(l) for l in self.lb])]
        ex = {nc + i: -self.U[n] * mp.exp(-2 * pi * n / 7) for i, n in enumerate(self.extra)}
        eq = [(full(nrm), mpq(1))]
        ge.append((full(val, ex), toq(mp.mpf(self.gmin))))
        obj = [('delta', [mpq(0)] * iD + [mpq(1)])]
        sx = hplp.Simplex(eq, ge, obj, prec=1500, log=log)
        st = sx.phase1()
        if st == 'infeasible':
            return None
        if maximise:
            res, val = sx.optimise(0, 'max'); print('   optimise:', res, mp.nstr(mp.mpf(str(val)), 8), flush=True)
        ok, c, info = sx.exact_vertex()
        c = [mp.mpf(int(x.p)) / mp.mpf(int(x.q)) for x in c]
        return c

    def violations(self, c, tmax, step, qmax, qstep, tol, ray, qray):
        """grid violations: P_r on real t >= max(n_r, ray) (integers below are always in the LP);
        q0 on real l >= qray"""
        delta = c[-1]
        co = c[:self.nc]
        out, qout = [], []
        for r in range(7):
            t = mp.mpf(max(self.nr(r), ray))
            worst = None
            while t <= tmax:
                v = mp.fdot(self.Prow(r, t), co) + delta * self.env(t) * (1 - tol)
                if v > 0:
                    rel = v / self.env(t)
                    if worst is None or rel > worst[0]:
                        worst = (rel, t)
                else:
                    if worst is not None:
                        out.append((r, worst[1])); worst = None
                t += step
            if worst is not None:
                out.append((r, worst[1]))
        l = mp.mpf(max(qray, 1))
        worst = None
        while l <= qmax:
            v = -mp.fdot(self.Qrow(l), co) + delta * self.envq(l) * (1 - tol)
            if v > 0:
                rel = v / self.envq(l)
                if worst is None or rel > worst[0]:
                    worst = (rel, l)
            else:
                if worst is not None:
                    qout.append(worst[1]); worst = None
            l += qstep
        if worst is not None:
            qout.append(worst[1])
        return out, qout


def main():
    a = int(sys.argv[1]); D = int(sys.argv[2]); n0 = int(sys.argv[3])
    U = {7: int(os.environ.get('U7', 156849)), 8: int(os.environ.get('U8', 148995))}
    tmax = float(os.environ.get('TMAX', 90)); qmax = float(os.environ.get('QMAX', 16))
    C = Cert(a, D, n0, U)
    ray = float(os.environ.get('RAY', 40)); qray = float(os.environ.get('QRAY', 6))
    tag = os.environ.get('TAG', '')
    pts = [(n % 7, mp.mpf(n)) for n in range(n0, int(tmax) + 1)]
    for r in range(7):
        pts += [(r, mp.mpf(ray) + mp.mpf(k) / 2) for k in range(0, 2 * 30) if mp.mpf(ray) + mp.mpf(k) / 2 >= C.nr(r) and ray <= tmax]
    qpts = [mp.mpf(l) for l in range(1, int(qmax) + 1)] + [mp.mpf(qray) + mp.mpf(k) / 4 for k in range(0, int(4 * (qmax - qray)) + 1)]
    for it in range(60):
        c = C.solve(pts, qpts)
        if c is None:
            print('a=%d D=%d n0=%d: INFEASIBLE with %d+%d constraints (iteration %d)' % (a, D, n0, len(pts), len(qpts), it), flush=True)
            return
        v, qv = C.violations(c, tmax, mp.mpf(1) / 16, qmax, mp.mpf(1) / 64, mp.mpf('1e-3'), ray, qray)
        print('it %d: %d+%d constraints, delta = %s, violations %d+%d' % (it, len(pts), len(qpts), mp.nstr(c[-1], 8), len(v), len(qv)), flush=True)
        if not v and not qv:
            break
        pts += v; qpts += qv
    else:
        print('no convergence'); return
    pickle.dump({'a': a, 'D': D, 'n0': n0, 'U': U, 'ray': ray, 'qray': qray, 'cols': C.cols, 'c': [mp.nstr(x, 150) for x in c]},
                open(os.path.join(HERE, 'twostep_cert_a%d_D%d_n%d%s.pkl' % (a, D, n0, tag)), 'wb'))
    print('a=%d D=%d n0=%d U7=%d: robust certificate candidate, delta = %s' % (a, D, n0, U[7], mp.nstr(c[-1], 8)), flush=True)


if __name__ == '__main__':
    main()
