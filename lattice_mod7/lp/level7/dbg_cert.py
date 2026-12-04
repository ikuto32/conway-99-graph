import json, sys, os
import mpmath as mp
from fractions import Fraction
import twostep_cert as tc
mp.mp.prec = 700
d = json.load(open('twostep_a30_D20_t1_n8.json'))
co = {}
for (kind, j), s in zip(d['cols'], d['coef']):
    co[(kind, j)] = mp.mpf(Fraction(s).numerator) / mp.mpf(Fraction(s).denominator)
t7 = None
C = tc.Cert(30, 20, 8, {7: 156849, 8: 148995})
c = []
for kind, j in C.cols:
    if kind == 'p0':
        c.append(co[('g0', j)])
    else:
        c.append(co[('t1', j)])
print('n: Phi_n sign check (n=8..40):', [int(mp.sign(mp.fdot(C.Prow(n % 7, n), c))) for n in range(8, 41)])
print('q(l) sign l=0..16:', [int(mp.sign(mp.fdot(C.Qrow(l), c))) for l in range(0, 17)])
P7 = mp.fdot(C.Prow(0, 7, gauss=False), c)
M = max(P7, 0)
gap = C.sc * (mp.fdot(C.Qrow(0), c) + sum(cnt * mp.fdot(C.Qrow(l), c) for l, cnt in C.lb.items())) - (mp.fdot(C.Prow(0, 0), c) + 156849 * M * mp.exp(-2 * mp.pi))
print('P7 =', mp.nstr(P7, 8), ' gap =', mp.nstr(gap, 8), ' P0(0) =', mp.nstr(mp.fdot(C.Prow(0, 0), c), 8), ' q0(0)*sc =', mp.nstr(C.sc * mp.fdot(C.Qrow(0), c), 8))
print('lb:', C.lb)
