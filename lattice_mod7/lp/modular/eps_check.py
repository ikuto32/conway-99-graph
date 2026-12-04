"""Numerical determination of the root-of-unity factors eps_7(B), eps_9(B) of every block.

For M = [[a,b],[c,d]] in SL2(Z) and weight k = rank/2 we use (f|M)(tau) = (c tau + d)^(-k) f(M tau).

  M7 == S mod 7,  M7 == I mod 9:   theta_B | M7 = eps_7(B) |D_7(B)|^(-1/2) theta_{B_7'}
  M9 == S mod 9,  M9 == I mod 7:   theta_B | M9 = eps_9(B) |D_3(B)|^(-1/2) theta_{B_9'}
  S = [[0,-1],[1,0]]:              theta_B | S  = i^(-k)   det(B)^(-1/2)  theta_{B*}      (exact)

(theta_B is invariant under Gamma(63), so eps_7, eps_9 do not depend on the choice of M7, M9; this
is tested with two different lifts.)  Both sides are evaluated with mpmath (50 digits) at a test
point tau0 = -d/c + i/|c| (then Im(M tau0) = 1/|c| as well), from exact theta coefficients.

Also computed: the normalized Gauss sums g_p(B) = |D_p|^(-1/2) sum_{gamma in D_p(B)} e(gamma.gamma/2)
of the p-parts of the discriminant form, to test the claim eps_7(L) = g_7(L)^(-1), eps_9(L) = g_3(L)^(-1)
for lattices L (sums of blocks) for which |D_3| and |D_7| are squares.

Output: eps.json  (exponents of e(1/8) for eps_7, eps_9, and of g_7, g_3, per block).
"""
import json, sys, os, itertools, random
from fractions import Fraction
import mpmath as mp
import blocks as bk

mp.mp.dps = 50
HERE = os.path.dirname(os.path.abspath(__file__))


def lift(target7, target9, pick=0):
    """A matrix in SL2(Z) congruent to target7 mod 7 and target9 mod 9 (2x2 integer lists).
    `pick` selects among several lifts."""
    def crt(x7, x9):
        for x in range(63):
            if (x - x7) % 7 == 0 and (x - x9) % 9 == 0:
                return x
    a0, b0 = crt(target7[0][0], target9[0][0]), crt(target7[0][1], target9[0][1])
    c0, d0 = crt(target7[1][0], target9[1][0]), crt(target7[1][1], target9[1][1])
    from math import gcd
    found = []
    for c in (c0, c0 - 63, c0 + 63):
        for d in (d0, d0 - 63, d0 + 63, d0 + 126):
            if gcd(c, d) != 1:
                continue
            # a = a0 + 63 s, b = b0 + 63 t with a d - b c = 1
            r = (a0 * d - b0 * c - 1)
            assert r % 63 == 0
            r //= 63                       # need s d - t c = -r
            for s in range(-abs(c) - 1, abs(c) + 2):
                if c != 0 and (s * d + r) % c == 0:
                    t = (s * d + r) // c
                    a, b = a0 + 63 * s, b0 + 63 * t
                    assert a * d - b * c == 1
                    found.append((a, b, c, d))
                    break
    found.sort(key=lambda m: (abs(m[2]), abs(m[0]) + abs(m[1]) + abs(m[3])))
    return found[pick]


S = [[0, -1], [1, 0]]
I2 = [[1, 0], [0, 1]]


def eval_series(coeffs, step, tau):
    """sum_e coeffs[e] exp(2 pi i tau e/step)."""
    q = mp.exp(2j * mp.pi * tau / step)
    tot = mp.mpc(0)
    p = mp.mpc(1)
    for c in coeffs:
        if c:
            tot += c * p
        p *= q
    return tot


def series_for_numerics(name, ybound):
    """Exact series of the block long enough that the tail at Im(tau) = ybound is < 1e-50."""
    nA = int(55 * mp.log(10) / (2 * mp.pi * ybound)) + 5        # exponent bound in q
    b = bk.Block(name, nA, 63 * nA, 7 * nA, 9 * nA)
    return b


def gauss_sum(block, p):
    """normalized Gauss sum of the p-part of the discriminant form of a binary block (exact
    enumeration of cosets), as an mp complex number."""
    if block.name == 'e8':
        return mp.mpc(1)
    gram = block.gram7 if p == 7 else block.gram9
    size = block.d7 if p == 7 else block.d3
    m = 7 if p == 7 else 9           # m * B_p' is contained in B
    tot = mp.mpc(0)
    for i in range(m):
        for j in range(m):
            nrm = i * i * gram[0][0] + 2 * i * j * gram[0][1] + j * j * gram[1][1]
            tot += mp.exp(1j * mp.pi * nrm)          # e(norm/2)
    # every coset of B in B_p' is hit m^2/size times
    tot = tot * size / (m * m)
    return tot / mp.sqrt(size)


def root8(z):
    """(k, error): z ~ e(k/8)."""
    k = int(mp.nint(mp.arg(z) / (2 * mp.pi) * 8)) % 8
    return k, abs(z - mp.exp(2j * mp.pi * k / 8))


def main():
    out = {}
    lifts = {}
    for pick in (0, 1):
        lifts[pick] = (lift(S, I2, pick), lift(I2, S, pick))
    print('M7 lifts:', lifts[0][0], lifts[1][0])
    print('M9 lifts:', lifts[0][1], lifts[1][1])
    for (a, b, c, d) in (lifts[0][0], lifts[1][0]):
        assert a * d - b * c == 1 and (a % 7, b % 7, c % 7, d % 7) == (0, 6, 1, 0) and (a % 9, b % 9, c % 9, d % 9) == (1, 0, 0, 1)
    for (a, b, c, d) in (lifts[0][1], lifts[1][1]):
        assert a * d - b * c == 1 and (a % 9, b % 9, c % 9, d % 9) == (0, 8, 1, 0) and (a % 7, b % 7, c % 7, d % 7) == (1, 0, 0, 1)
    cmax = max(abs(m[2]) for pk in lifts.values() for m in pk)
    ybound = mp.mpf(1) / cmax
    print('series long enough for Im tau >= 1/%d' % cmax)
    blks = {n: series_for_numerics(n, ybound) for n in bk.NAMES}
    print('%-4s %-28s %-28s %-10s %-10s  S-check' % ('blk', 'eps_7 (numeric)', 'eps_9 (numeric)', 'g_7', 'g_3'))
    numeric = {}
    for n in bk.NAMES:
        B = blks[n]
        k = B.rank // 2
        res = {}
        for which in (7, 9):
            vals = []
            for pick in (0, 1):
                a, b, c, d = lifts[pick][0 if which == 7 else 1]
                tau0 = mp.mpf(-d) / c + 1j * mp.mpf(1) / abs(c)
                mtau = (a * tau0 + b) / (c * tau0 + d)
                lhs = (c * tau0 + d) ** (-k) * eval_series(B.thA, 1, mtau)
                if which == 7:
                    rhs = eval_series(B.th7, 7, tau0) / mp.sqrt(B.d7)
                else:
                    rhs = eval_series(B.th9, 9, tau0) / mp.sqrt(B.d3)
                vals.append(lhs / rhs)
                if pick == 0:
                    numeric[(n, which)] = (lhs, rhs)
            kk, err = root8(vals[0])
            kk2, err2 = root8(vals[1])
            assert kk == kk2 and err < mp.mpf(10) ** (-30) and err2 < mp.mpf(10) ** (-30), (n, which, vals)
            res[which] = (kk, max(err, err2), vals[0])
        # S check at tau0 = 0.3 + 1.1 i
        tau0 = mp.mpc(0.3, 1.1)
        lhs = tau0 ** (-k) * eval_series(B.thA, 1, -1 / tau0)
        rhs = (1j) ** (-k) * eval_series(B.thB, 63, tau0) / mp.sqrt(B.det)
        serr = abs(lhs / rhs - 1)
        assert serr < mp.mpf(10) ** (-30)
        g7, e7 = root8(gauss_sum(B, 7))
        g3, e3 = root8(gauss_sum(B, 9))
        assert e7 < mp.mpf(10) ** (-30) and e3 < mp.mpf(10) ** (-30)
        out[n] = {'eps7': res[7][0], 'eps9': res[9][0], 'g7': g7, 'g3': g3,
                  'err7': float(res[7][1]), 'err9': float(res[9][1])}
        print('%-4s e(%d/8) |err|=%-10s      e(%d/8) |err|=%-10s      e(%d/8)     e(%d/8)     %s'
              % (n, res[7][0], mp.nstr(res[7][1], 3), res[9][0], mp.nstr(res[9][1], 3), g7, g3, mp.nstr(serr, 3)))
    json.dump(out, open(os.path.join(HERE, 'eps.json'), 'w'), indent=1)

    # ------------------------------------------------------------------------------------------
    # Test of the claim: for sums L of blocks with |D_3(L)|, |D_7(L)| squares,
    #    eps_7(L) = g_7(L)^(-1),  eps_9(L) = g_3(L)^(-1)      (exponents add over blocks, mod 8)
    # ------------------------------------------------------------------------------------------
    def total(mon, key):
        return sum(out[n][key] * e for n, e in mon.items()) % 8

    def squares(mon):
        d3 = d7 = 1
        for n, e in mon.items():
            d3 *= blks[n].d3 ** e
            d7 *= blks[n].d7 ** e
        r3, r7 = mp.sqrt(d3), mp.sqrt(d7)
        return int(mp.nint(r3)) ** 2 == d3 and int(mp.nint(r7)) ** 2 == d7

    random.seed(1)
    ntest = nok = 0
    bad = []
    names = bk.NAMES
    while ntest < 20000:
        mon = {}
        for _ in range(random.randint(1, 22)):
            n = random.choice(names)
            mon[n] = mon.get(n, 0) + 1
        if not squares(mon):
            continue
        ntest += 1
        ok = (total(mon, 'eps7') + total(mon, 'g7')) % 8 == 0 and (total(mon, 'eps9') + total(mon, 'g3')) % 8 == 0
        nok += ok
        if not ok:
            bad.append(mon)
    print('claim eps_7 = 1/g_7 and eps_9 = 1/g_3 on %d random sums of blocks with |D_3|, |D_7| squares: %d ok'
          % (ntest, nok))
    if bad:
        print('  first failures:', bad[:5])
    # lattices of the same discriminant-form type as K: 3-part Z/9, 7-part of even rank
    print('K-type test lattices (3-part cyclic of order 9, 7-part even rank):')
    print("   (direct = numerical value of [theta_L|M](tau0) / (|D_p|^(-1/2) theta_{L_p'}(tau0)) for the whole lattice,")
    print('    tau0 = -d/c + i/|c|; 7-part non-split <=> g_7 = e(4/8) = -1)')
    for mon in ({'c1': 1, 'b1': 1}, {'c2': 1, 'b1': 1}, {'c3': 1, 'b1': 1}, {'c1': 1, 'b1': 3},
                {'c1': 1, 'b1': 1, 'e8': 5}, {'c2': 1, 'b1': 5, 'e8': 4}, {'c3': 1, 'b1': 21},
                {'c1': 1, 'b1': 5}, {'c2': 1, 'b1': 7}, {'b1': 2}, {'b1': 4}, {'c1': 1, 'c2': 1, 'b1': 2, 'a3': 2}):
        rank = sum(bk.RANK[n] * e for n, e in mon.items())
        direct = {}
        for which in (7, 9):
            lhs = rhs = mp.mpc(1)
            for n, e in mon.items():
                lhs *= numeric[(n, which)][0] ** e
                rhs *= numeric[(n, which)][1] ** e
            direct[which] = lhs / rhs
        print('   %-42s rank %2d  eps_7 = e(%d/8) direct %s   eps_9 = e(%d/8) direct %s   g_7 = e(%d/8)  g_3 = e(%d/8)   i^(-rank/2) = e(%d/8)'
              % (mon, rank, total(mon, 'eps7'), mp.nstr(direct[7], 25), total(mon, 'eps9'), mp.nstr(direct[9], 25),
                 total(mon, 'g7'), total(mon, 'g3'), (-rank) % 8))


if __name__ == '__main__':
    main()
