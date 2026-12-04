"""Numerical validation of the two-step identities on T = A6^6 + E8 (rank 44, det 7^6, level 7)."""
import mpmath as mp
import flint
import lam, check_lam
mp.mp.dps = 120
NQ = 400
cnt = check_lam.a6_series(2 * NQ)
thA = [0] * (NQ + 1); thD = [0] * (NQ + 1)
for (s, S), c in cnt.items():
    if s == 0 and S % 2 == 0 and S // 2 <= NQ:
        thA[S // 2] += c
    if 0 <= s <= 6:
        e2 = 7 * S - s * s
        if e2 // 2 <= NQ:
            thD[e2 // 2] += c
e4 = [1] + [240 * lam.sigma(3, n) for n in range(1, NQ + 1)]
def mul(p, q):
    r = [int(x) for x in (flint.fmpz_poly(p) * flint.fmpz_poly(q)).coeffs()[:NQ + 1]]
    return r + [0] * (NQ + 1 - len(r))
def pw(p, e):
    r = [1]
    for _ in range(e):
        r = mul(r, p)
    return r
e4_7 = [0] * (NQ + 1)
for n, v in enumerate(e4):
    if 7 * n <= NQ:
        e4_7[7 * n] = v
A = mul(pw(thA, 6), e4); B = mul(pw(thD, 6), e4_7)
a = 6
pi = mp.pi
print('A[:4] =', A[:4], ' B[:8] =', B[:8])
for j in range(0, 9):
    lhs = sum(A[n] * mp.laguerre(j, 21, 4 * pi * n / 7) * mp.exp(-2 * pi * n / 7) for n in range(NQ + 1))
    rhs = (-1) ** j * mp.mpf(7) ** (22 - a // 2) * sum(B[l] * mp.laguerre(j, 21, 4 * pi * l) * mp.exp(-2 * pi * l) for l in range(NQ + 1))
    tr = (lambda t: mp.cos(t)) if j % 2 == 0 else (lambda t: mp.sin(t))
    t1 = sum(A[n] * tr(2 * pi * n / 7) * mp.laguerre(j, 21, 4 * pi * n / 7) * mp.exp(-2 * pi * n / 7) for n in range(NQ + 1))
    t1x = sum(A[n] * (mp.sin if j % 2 == 0 else mp.cos)(2 * pi * n / 7) * mp.laguerre(j, 21, 4 * pi * n / 7) * mp.exp(-2 * pi * n / 7) for n in range(NQ + 1))
    t2 = sum(A[n] * tr(2 * pi * n / 14) * mp.laguerre(j, 21, 4 * pi * n / 14) * mp.exp(-2 * pi * n / 14) for n in range(NQ + 1))
    d1 = sum(B[l] * tr(2 * pi * l / 7) * mp.laguerre(j, 21, 4 * pi * l / 7) * mp.exp(-2 * pi * l / 7) for l in range(NQ + 1))
    d1x = sum(B[l] * (mp.sin if j % 2 == 0 else mp.cos)(2 * pi * l / 7) * mp.laguerre(j, 21, 4 * pi * l / 7) * mp.exp(-2 * pi * l / 7) for l in range(NQ + 1))
    print('j=%d  P: rel.err %s | T1: %s (wrong parity: %s) | T2: %s | D1: %s (wrong parity: %s)  [scale %s]' % (
        j, mp.nstr(abs(lhs - rhs) / abs(lhs), 3), mp.nstr(abs(t1) / abs(lhs), 3), mp.nstr(abs(t1x) / abs(lhs), 3),
        mp.nstr(abs(t2) / abs(lhs), 3), mp.nstr(abs(d1) / abs(lhs), 3), mp.nstr(abs(d1x) / abs(lhs), 3), mp.nstr(abs(lhs), 3)))
