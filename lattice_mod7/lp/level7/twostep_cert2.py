"""Second stage: maximise the RELATIVE margin of a two-step certificate.
Envelopes come from a reference solution (pickle of twostep_cert.py):
   m_P(t) = exp(-2 pi t/7) * sqrt(p0*^2 + pcp*^2 + psm*^2)(2 pi t),
   m_q(l) = exp(-2 pi l) * max_{l <= s <= l + 1/2} |q0*(2 pi s/7)|.
Conditions:  P_r(2 pi t) e^{..} <= -delta m_P(t)  (integers n0 <= n < ray, real t >= ray),
             q0(2 pi l/7) e^{..} >= delta m_q(l)   (real l >= qray),  gap >= gmin (normalised), maximise delta.
"""
import sys, os, pickle
import mpmath as mp
import twostep_cert as tc
mp.mp.prec = 700
pi = mp.pi
HERE = os.path.dirname(os.path.abspath(__file__))


class Cert2(tc.Cert):
    def set_ref(self, cref):
        self.ref = cref[:self.nc]
        self._ep, self._eq = {}, {}

    def comps(self, co, t):
        lv = self.lagv(4 * pi * t / 7)
        out = {'p0': mp.mpf(0), 'pc': mp.mpf(0), 'ps': mp.mpf(0)}
        for i, (k, j) in enumerate(self.cols):
            out[k] += co[i] * lv[j]
        return out

    def env(self, t):
        t = mp.mpf(t)
        if t not in self._ep:
            c = self.comps(self.ref, t)
            self._ep[t] = mp.exp(-2 * pi * t / 7) * mp.sqrt(c['p0'] ** 2 + c['pc'] ** 2 + c['ps'] ** 2)
        return self._ep[t]

    def envq(self, l):
        l = mp.mpf(l)
        if l not in self._eq:
            m = max(abs(mp.fdot(self.Qrow(l + mp.mpf(k) / 8, gauss=False), self.ref)) for k in range(5))
            self._eq[l] = mp.exp(-2 * pi * l) * m
        return self._eq[l]

    def violations2(self, c, ray, qray, tol):
        delta = c[-1]; co = c[:self.nc]
        out, qout = [], []
        for r in range(7):
            t = mp.mpf(ray); worst = None
            while t <= 260:
                if t >= self.nr(r) - 1:
                    v = mp.fdot(self.Prow(r, t), co) + delta * self.env(t) * (1 - tol)
                    if v > 0:
                        rel = v / self.env(t)
                        if worst is None or rel > worst[0]:
                            worst = (rel, t)
                    elif worst is not None:
                        out.append((r, worst[1])); worst = None
                t += mp.mpf(1) / 32 if t < 140 else (mp.mpf(1) / 4 if t < 200 else 2)
            if worst is not None:
                out.append((r, worst[1]))
        l = mp.mpf(qray); worst = None
        while l <= 40:
            v = -mp.fdot(self.Qrow(l), co) + delta * self.envq(l) * (1 - tol)
            if v > 0:
                rel = v / self.envq(l)
                if worst is None or rel > worst[0]:
                    worst = (rel, l)
            elif worst is not None:
                qout.append(worst[1]); worst = None
            l += mp.mpf(1) / 128 if l < 3 else (mp.mpf(1) / 16 if l < 16 else 1)
        if worst is not None:
            qout.append(worst[1])
        return out, qout


def main():
    ref = pickle.load(open(sys.argv[1], 'rb'))
    tag = sys.argv[2]
    a, D, n0, U = ref['a'], ref['D'], ref['n0'], ref['U']
    ray = float(os.environ.get('RAY', 29.5)); qray = float(os.environ.get('QRAY', 0.98))
    C = Cert2(a, D, n0, U)
    C.set_ref([mp.mpf(x) for x in ref['c']])
    pts = [(n % 7, mp.mpf(n)) for n in range(n0, 120)]
    for r in range(7):
        pts += [(r, mp.mpf(ray) + mp.mpf(k) / 2) for k in range(0, 80)]
    qpts = [mp.mpf(qray) + mp.mpf(k) / 8 for k in range(0, 160)] + [mp.mpf(l) for l in range(1, 30)]
    for it in range(80):
        c = C.solve(pts, qpts)
        if c is None:
            print('INFEASIBLE (iteration %d)' % it, flush=True); return
        v, qv = C.violations2(c, ray, qray, mp.mpf('0.02'))
        print('it %d: %d+%d constraints, delta = %s, violations %d+%d' % (it, len(pts), len(qpts), mp.nstr(c[-1], 8), len(v), len(qv)), flush=True)
        if not v and not qv:
            break
        pts += v; qpts += qv
    else:
        print('no convergence'); return
    pickle.dump({'a': a, 'D': D, 'n0': n0, 'U': U, 'ray': ray, 'qray': qray, 'cols': C.cols, 'c': [mp.nstr(x, 150) for x in c],
                 'gmin': C.gmin}, open(os.path.join(HERE, 'twostep_cert2_%s.pkl' % tag), 'wb'))
    print('done: relative margin delta = %s' % mp.nstr(c[-1], 8), flush=True)


if __name__ == '__main__':
    main()
