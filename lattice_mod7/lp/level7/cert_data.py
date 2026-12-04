"""Exact (integer) data of the two-step certificate for a = 30 and emulation of the Lean checker.

u = X/7.  Integer lists (lowest degree first), common denominator D0:
   p0 = a0/D0, pc = ac/D0, ps = as/D0 (polynomials in u);  W a = sum_i a_i Lambda_i (Lambda = lag 22).
   bc = ac + W ac, bs = as - W as, bq = W a0.
Checks (all with python ints):
   point: n = 8..29, corners of the trig box of n mod 7:  K a0 + c bc + s bs <= 0 at u = 2 pi n/7
   ray:   residue r, corners: <= 0 for u >= 1723/64  (<= 2 pi 30/7)
   q:     bq(z) >= 0 for z >= 402/64 (<= 2 pi)
   value: 7^22 (bq(0) + sum_l N_l bq(2 pi l) rho^l) > 7^15 (a0(0) + bc(0) + U M rho),  M >= (a0 + bc)(2 pi)
"""
import sys, os, pickle, json
from fractions import Fraction
from math import comb, factorial, lcm
import mpmath as mp
HERE = os.path.dirname(os.path.abspath(__file__))
PLO, PHI, PD = 3141592653, 3141592654, 10 ** 9
TK = 10 ** 10
TRIG = {0: (TK, TK, 0, 0), 1: (6234898018, 6234898019, 7818314824, 7818314825),
        2: (-2225209340, -2225209339, 9749279121, 9749279122), 3: (-9009688680, -9009688679, 4338837391, 4338837392),
        4: (-9009688680, -9009688679, -4338837392, -4338837391), 5: (-2225209340, -2225209339, -9749279122, -9749279121),
        6: (6234898018, 6234898019, -7818314825, -7818314824)}
RLO, RHI, RD = 18674427, 18674428, 10 ** 10
TABLES = {1: [(28, 198)], 2: [(40, 1386), (54, 8316), (58, 8316), (72, 1386)],
          3: [(36, 462), (54, 16632), (64, 99792), (72, 99792), (82, 623700), (90, 196812), (100, 200970), (118, 16632)],
          4: [(52, 20790), (58, 27720), (70, 266112), (72, 253638), (76, 1031184), (88, 1268190), (90, 3218292), (94, 6602904),
              (106, 3035340), (108, 10869012), (112, 14846832), (124, 2938320), (126, 6503112), (130, 6519744), (144, 1555092),
              (148, 1031184), (162, 182952), (166, 55440), (180, 4158)],
          5: [(64, 110880), (72, 1043658), (82, 5197500), (90, 14586264), (100, 58519692), (108, 75401172), (118, 263556216),
              (126, 201513312), (136, 522560808), (144, 261554832), (154, 395949708), (162, 129499524), (172, 148451688),
              (180, 28611198), (190, 32149656), (198, 2910600), (208, 3800412), (216, 110880), (226, 166320)]}


# ---- list operations exactly as in LPCert1.lean ----
def addL(l, m):
    n = max(len(l), len(m))
    return [(l[i] if i < len(l) else 0) + (m[i] if i < len(m) else 0) for i in range(n)]
def smulL(c, l):
    return [c * a for a in l]
def shiftL(c, l):
    # coefficient list of u -> l(c + u)
    out = []
    for a in reversed(l):
        # out := a + (c + u) * out
        new = [a] + [0] * len(out)
        for i, s in enumerate(out):
            new[i] += c * s
            new[i + 1] += s
        out = new
    return out
def scaleL(d, l):
    n = len(l)
    return [a * d ** (n - 1 - i) for i, a in enumerate(l)]
def lowerL(h, l):
    if not l:
        return 0
    return l[0] + sum(min(b, 0) * h ** j for j, b in enumerate(l) if j >= 1)
def allNonneg(l):
    return all(b >= 0 for b in l)
def lagL(k):
    L = [1]
    for i in range(k):
        # (i + 22) L - X L + X L'
        d = [j * L[j] for j in range(1, len(L))]
        L = addL(addL(smulL(i + 22, L), [0] + smulL(-1, L)), [0] + d)
    return L
def dualU(a):
    out = []
    for i, ai in enumerate(a):
        out = addL(out, smulL(ai, lagL(i)))
    return out
def cornerL(a0, bc, bs, K, c, s):
    return addL(addL(smulL(K, a0), smulL(c, bc)), smulL(s, bs))
def pointLB(l, d, c, h):
    return lowerL(h, shiftL(c, scaleL(d, l)))
def evalF(l, x):
    r = Fraction(0)
    for a in reversed(l):
        r = a + x * r
    return r


def make_nodes(L, c0, maxnodes=4000, hmax=1 << 14):
    """nodes (widths) for checkRay L c0 nodes; L already scaled.  None if a width < 1 would be needed."""
    nodes = []
    c = c0
    while True:
        s = shiftL(c, L)
        if allNonneg(s):
            return nodes
        if lowerL(1, s) < 0:
            return None
        h = 1
        while h < hmax and lowerL(2 * h, s) >= 0:
            h *= 2
        nodes.append(h); c += h
        if len(nodes) > maxnodes:
            return None


def checkRay(L, c, nodes):
    for h in nodes:
        if h < 0 or lowerL(h, shiftL(c, L)) < 0:
            return False
        c += h
    return allNonneg(shiftL(c, L))


def main():
    src = sys.argv[1]
    d = pickle.load(open(src, 'rb'))
    D, cols = d['D'], d['cols']
    mp.mp.prec = 700
    c = [mp.mpf(x) for x in d['c']]
    D1 = 10 ** 44
    def rnd(x):
        return Fraction(int(mp.nint(x * D1)), D1)
    lag = lambda j: [Fraction((-1) ** i * comb(j + 21, j - i) * 2 ** i, factorial(i)) for i in range(j + 1)]
    pol = {'p0': [Fraction(0)] * D, 'pc': [Fraction(0)] * D, 'ps': [Fraction(0)] * D}
    for (kind, j), x in zip(cols, c):
        co = rnd(x) if kind == 'p0' else rnd(x) / 2
        for i, v in enumerate(lag(j)):
            pol[kind][i] += co * v
    D0 = 1
    for k in pol:
        for v in pol[k]:
            D0 = lcm(D0, v.denominator)
    a0 = [int(v * D0) for v in pol['p0']]; ac = [int(v * D0) for v in pol['pc']]; a_s = [int(v * D0) for v in pol['ps']]
    Wc, Ws, bq = dualU(ac), dualU(a_s), dualU(a0)
    print('D0 =', D0, ' digits of largest coefficient:', max(len(str(abs(x))) for x in a0 + ac + a_s + bq))
    print('W ac == ac:', Wc == ac, '  W as == -as:', Ws == smulL(-1, a_s), '  W(W a0) == a0:', dualU(bq) == a0)
    bc = addL(ac, Wc); bs = addL(a_s, smulL(-1, Ws))
    out = {'D0': D0, 'a0': a0, 'ac': ac, 'as': a_s, 'bc': bc, 'bs': bs, 'bq': bq, 'U': d['U'][7]}
    # ---- pointwise n = 8..29 ----
    dP = 7 * PD
    ok = True
    for n in range(8, 30):
        r = n % 7
        clo, chi, slo, shi = TRIG[r]
        corners = {(cc, ss) for cc in (clo, chi) for ss in (slo, shi)}
        for cc, ss in corners:
            L = cornerL(a0, bc, bs, TK, cc, ss)
            lb = pointLB(smulL(-1, L), dP, 2 * n * PLO, 2 * n)
            if lb < 0:
                ok = False; print('  point check FAILS: n = %d corner (%d, %d)' % (n, cc, ss))
    print('pointwise checks n = 8..29:', ok)
    # ---- rays ----
    dR, cR = 64, 1723
    out['dR'], out['cR'], out['rays'] = dR, cR, {}
    tot = 0
    for r in range(7):
        clo, chi, slo, shi = TRIG[r]
        for k, (cc, ss) in enumerate([(clo, slo), (clo, shi), (chi, slo), (chi, shi)]):
            L = scaleL(dR, smulL(-1, cornerL(a0, bc, bs, TK, cc, ss)))
            nodes = make_nodes(L, cR)
            if nodes is None:
                print('  ray FAILS: r = %d corner (%d, %d)' % (r, cc, ss)); ok = False; nodes = []
            else:
                assert checkRay(L, cR, nodes)
            out['rays']['%d,%d' % (r, k)] = nodes
            tot += len(nodes)
            print('  ray r=%d corner %d: %d nodes, end at u = %.2f' % (r, k, len(nodes), (cR + sum(nodes)) / dR), flush=True)
    print('ray checks:', ok, ' total nodes', tot)
    # ---- q ray ----
    dQ, cQ = 64, 402
    nodes = make_nodes(scaleL(dQ, bq), cQ)
    print('q ray:', None if nodes is None else '%d nodes, end at z = %.2f' % (len(nodes), (cQ + sum(nodes)) / dQ))
    out['dQ'], out['cQ'], out['nodesQ'] = dQ, cQ, nodes
    # ---- value (exactly as in TwoStepCert30.lean) ----
    U = d['U'][7]
    assert len(bq) == 24 and len(addL(a0, bc)) == 24
    ab = addL(a0, bc)
    Mlb = pointLB(smulL(-1, ab), PD, 2 * PLO, 2)          # Mlb * PD <= PD^24 * (-(a0+bc)(2 pi))
    Mub = max(-Mlb, 0)
    def qLow(m):
        return pointLB(bq, 9 * PD, PLO * m, m)             # qLow <= (9 PD)^23 bq(pi m / 9)
    def termLB(m):
        if m % 18:
            return 0
        return qLow(m) * RLO ** (m // 18) * RD ** (12 - m // 18)
    okT = all(0 <= m <= 226 and (m % 18 != 0 or qLow(m) >= 0) for t in TABLES.values() for m, _ in t)
    TLB = sum(cnt * termLB(m) for t in TABLES.values() for m, cnt in t)
    h0 = a0[0] + bc[0]; q0 = bq[0]
    lhs = 7 ** 15 * (h0 * PD ** 23 * 9 ** 23 * RD ** 12 + U * Mub * RHI * 9 ** 23 * RD ** 11)
    rhs = 7 ** 22 * (q0 * PD ** 23 * 9 ** 23 * RD ** 12 + TLB)
    print('value: tableOK', okT, ' key lhs < rhs:', lhs < rhs, ' rhs/lhs = %.6f' % (rhs / lhs), ' h0 > 0:', h0 > 0, ' q0 sign:', (q0 > 0) - (q0 < 0), ' U =', U)
    out['Mub'] = Mub; out['h0'] = h0; out['q0'] = q0
    good = bool(ok and nodes is not None and okT and lhs < rhs and D0 > 0)
    out['ok'] = good
    json.dump(out, open(os.path.join(HERE, os.environ.get('OUT', 'cert30_data.json')), 'w'))
    print('all checks:', good)


if __name__ == '__main__':
    main()
