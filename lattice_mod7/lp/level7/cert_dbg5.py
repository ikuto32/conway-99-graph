import json
from fractions import Fraction
import cert_data as cd
d = json.load(open('cert30_data.json'))
a0, bc, bs = d['a0'], d['bc'], d['bs']
clo, chi, slo, shi = cd.TRIG[5]
L0 = cd.smulL(-1, cd.cornerL(a0, bc, bs, cd.TK, clo, slo))
import mpmath as mp
mp.mp.dps = 40
def val(u):
    return cd.evalF(L0, Fraction(u))
scale = abs(val(Fraction(2692, 100)))
us = [Fraction(1723, 64) + Fraction(k, 64) for k in range(0, 200, 4)]
print('values of -P_5 (corner) relative to value at ray start:', [float(val(u) / scale) for u in us][:50])
for dR in (64, 256, 1024, 4096):
    cR = (1723 * dR) // 64
    L = cd.scaleL(dR, L0)
    nodes = cd.make_nodes(L, cR)
    print('d =', dR, 'nodes:', None if nodes is None else (len(nodes), (cR + sum(nodes)) / dR))
    if nodes is None:
        # find where it fails
        c = cR; k = 0
        while True:
            s = cd.shiftL(c, L)
            if cd.allNonneg(s): break
            if cd.lowerL(1, s) < 0:
                print('   fails at u = %.5f after %d nodes; value there rel. %.3e' % (c / dR, k, float(val(Fraction(c, dR)) / scale))); break
            h = 1
            while h < (1 << 14) and cd.lowerL(2 * h, s) >= 0: h *= 2
            c += h; k += 1
