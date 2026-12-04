import json
import mpmath as mp
from fractions import Fraction
import twostep as ts
import twostep_cert as tc
mp.mp.prec = 700
d = json.load(open('twostep_a30_D20_t1_n8.json'))
print(d['N'], d['L'], d['status'], d.get('vertex_ok'), len(d['coef']), len(d['cols']))
cols, Phi, Psi = ts.build(30, 20, 40, 16, ['t1'])
c = [mp.mpf(Fraction(s).numerator) / mp.mpf(Fraction(s).denominator) for s in d['coef']]
print('twostep rows: Phi sign n=8..40', [int(mp.sign(mp.fdot(Phi[n], c[:len(cols)]))) for n in range(8, 41)])
print('Psi sign l=1..16', [int(mp.sign(mp.fdot(Psi[l], c[:len(cols)]))) for l in range(1, 17)])
print('coef magnitudes', [mp.nstr(abs(x), 3) for x in c[:6]], '... slack', mp.nstr(c[len(cols)], 5) if len(c) > len(cols) else None)
C = tc.Cert(30, 20, 8, {7: 156849, 8: 148995})
print('row compare n=24:', mp.nstr(mp.fdot(Phi[24], c[:40]), 5), [mp.nstr(Phi[24][k] - C.Prow(3, 24)[kk], 3) for k, kk in ((0, 0), (5, 5), (20, 20), (21, 30), (22, 21))])
print(C.cols[18:24], cols[18:24])
