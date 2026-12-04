import sys, pickle
import mpmath as mp
import twostep_cert as tc
mp.mp.prec = 700
d = pickle.load(open(sys.argv[1], 'rb'))
C = tc.Cert(d['a'], d['D'], d['n0'], d['U'])
c = [mp.mpf(x) for x in d['c']]
co = c[:C.nc]
def ratio(row):
    v = mp.fdot(row, co); s = mp.fsum(abs(a * b) for a, b in zip(row, co))
    return v, v / s
print('integer points n: relative value P/sum|terms|')
print('  ', ' '.join('%d:%s' % (n, mp.nstr(ratio(C.Prow(n % 7, n))[1], 2)) for n in range(7, 30)))
worst = {}
for r in range(7):
    t = mp.mpf(d['ray']); w = None
    while t < 400:
        v, rho = ratio(C.Prow(r, t))
        if w is None or rho > w[0]:
            w = (rho, t)
        t += mp.mpf(1) / 8 if t < 100 else 2
    worst[r] = w
print('ray: max over t>=ray of P/sum|terms| per residue:', {r: (mp.nstr(w[0], 2), mp.nstr(w[1], 5)) for r, w in worst.items()})
l = mp.mpf(d['qray']); w = None
while l < 60:
    v, rho = ratio(C.Qrow(l))
    if w is None or rho < w[0]:
        w = (rho, l)
    l += mp.mpf(1) / 32 if l < 20 else 1
print('q0 ray: min q/sum|terms| =', mp.nstr(w[0], 2), 'at l =', mp.nstr(w[1], 5))
print('q0 at integers:', ' '.join('%d:%s' % (l, mp.nstr(ratio(C.Qrow(l))[1], 2)) for l in range(0, 14)))
q0 = C.sc * mp.fdot(C.Qrow(0), co)
terms = {l: C.sc * cnt * mp.fdot(C.Qrow(l), co) for l, cnt in sorted(C.lb.items())}
P0 = mp.fdot(C.Prow(0, 0), co); P7 = mp.fdot(C.Prow(0, 7, gauss=False), co)
print('dual side: sc*q0(0) =', mp.nstr(q0, 6), ' known-vector terms:', {l: mp.nstr(v, 4) for l, v in terms.items()})
print('lattice side: twoF(0) =', mp.nstr(P0, 6), ' P_0(14 pi) =', mp.nstr(P7, 6), ' U*M*e^-2pi =', mp.nstr(d['U'][7] * max(P7, 0) * mp.exp(-2 * mp.pi), 6))
print('gap =', mp.nstr(q0 + sum(terms.values()) - P0 - d['U'][7] * max(P7, 0) * mp.exp(-2 * mp.pi), 6), ' delta =', mp.nstr(c[-1], 5), ' M var =', mp.nstr(c[C.nc], 6))
lead = [(co[C.cols.index(('p0', C.D - 1))], co[C.cols.index(('ps', C.D - 1))])]
print('leading: u_{D-1} =', mp.nstr(lead[0][0], 5), ' w_{D-1} =', mp.nstr(lead[0][1], 5))
