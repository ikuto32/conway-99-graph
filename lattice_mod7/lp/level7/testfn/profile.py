"""print, for a certificate, the profile of P_c(2 pi n): value / (|X P'(X)|) and value relative to the local maximum"""
import sys, json
from fractions import Fraction
from mpmath import mp, mpf, pi
import check_cert as C
mp.dps = 120
cert = json.load(open(sys.argv[1]))
p = [[C.Q_(s) for s in cert['p'][str(c)]] for c in range(7)]
P, Qp = C.derived(p)
c1, c2 = 2*mp.cos(2*pi/7), 2*mp.cos(4*pi/7)
f = lambda v: mpf(int(v.numerator))/mpf(int(v.denominator))
polys = [[f(P[c][0][i]) + c1*f(P[c][1][i] if i < len(P[c][1]) else C.F(0)) + c2*f(P[c][2][i] if i < len(P[c][2]) else C.F(0)) for i in range(len(P[c][0]))] for c in range(7)]
def val(co, x): return mp.polyval(co[::-1], x)
def der(co, x): return mp.polyval([i*co[i] for i in range(len(co)-1, 0, -1)], x)
N1 = cert['N1']
print('n  class  P(2 pi n) e^(-2 pi n/7)   P/(X P\')')
for n in range(cert['n0'] - 2, N1 + 3):
    x = 2*pi*n; co = polys[n % 7]
    v = val(co, x); dv = der(co, x)
    print('%4d %d  %12s  %10s' % (n, n % 7, mp.nstr(v*mp.exp(-x/7), 5), mp.nstr(v/(x*dv), 3)))
print('l   Q(2 pi l/7) e^(-2 pi l)  Q/(Y Q\')')
Q = [f(v) for v in Qp]
for l in range(0, cert['L1'] + 2):
    y = 2*pi*l/7
    v = val(Q, y); dv = der(Q, y)
    print('%4d  %12s  %10s' % (l, mp.nstr(v*mp.exp(-2*pi*l), 5), mp.nstr(v/(y*dv), 3) if l else '-'))
