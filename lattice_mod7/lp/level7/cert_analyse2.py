import sys, pickle
import mpmath as mp
import twostep_cert as tc
mp.mp.prec = 700
d = pickle.load(open(sys.argv[1], 'rb'))
C = tc.Cert(d['a'], d['D'], d['n0'], d['U'])
c = [mp.mpf(x) for x in d['c']]
co = c[:C.nc]
def comps(t):
    """p0, pcp, psm (without gaussian) at X = 2 pi t"""
    lv = C.lagv(4 * mp.pi * t / 7)
    p0 = mp.fsum(co[i] * lv[j] for i, (k, j) in enumerate(C.cols) if k == 'p0')
    pc = mp.fsum(co[i] * lv[j] for i, (k, j) in enumerate(C.cols) if k == 'pc')
    ps = mp.fsum(co[i] * lv[j] for i, (k, j) in enumerate(C.cols) if k == 'ps')
    return p0, pc, ps
def P(r, t):
    p0, pc, ps = comps(t); cc, ss = C.cs[r % 7]
    return p0 + cc * pc + ss * ps
print(' n   P_r(n)      |p0|       |pcp|      |psm|     rel=P/(|p0|+|pc|+|ps|)   |dP/dt|*t/|P| (pi-sensitivity)')
for n in range(7, 30):
    p0, pc, ps = comps(n); v = P(n, n)
    h = mp.mpf(10) ** -30
    dv = (P(n, n + h) - P(n, n - h)) / (2 * h)
    print('%2d  %s  %s  %s  %s   %s    %s' % (n, mp.nstr(v, 4), mp.nstr(abs(p0), 3), mp.nstr(abs(pc), 3), mp.nstr(abs(ps), 3),
          mp.nstr(v / (abs(p0) + abs(pc) + abs(ps)), 3), mp.nstr(abs(dv) * n / abs(v), 3)))
