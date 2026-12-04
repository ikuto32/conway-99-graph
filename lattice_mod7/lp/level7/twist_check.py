"""Numerical check of the chi_k-twisted identity on T = A6^6 + E8 (rank 44, det 7^6, Gauss sum -7^3):
   sum_{y in T*} e(k q(y)) h(y) = - sum_{y in T*} e(-kbar q(y)) h^(y),   h(y) = exp(-pi s |y|^2), k kbar = 1 mod 7.
In coefficients (q(y) = l/7):  sum_l B_l z^(k l) exp(-2 pi s l/7) = - s^(-22) sum_l B_l z^(-kbar l) exp(-2 pi l/(7 s)).
"""
import mpmath as mp
import flint
import lam, check_lam
mp.mp.dps = 80
NQ = 400
cnt = check_lam.a6_series(2 * NQ)
thD = [0] * (NQ + 1)
for (s, S), c in cnt.items():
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
B = mul(pw(thD, 6), e4_7)
z = mp.exp(2j * mp.pi / 7)
for s in (mp.mpf(1), mp.mpf('0.8'), mp.mpf('1.3')):
    for k in range(1, 7):
        kb = pow(k, -1, 7)
        lhs = sum(B[l] * z ** (k * l) * mp.exp(-2 * mp.pi * s * l / 7) for l in range(NQ + 1))
        rhs = -s ** (-22) * sum(B[l] * z ** (-kb * l) * mp.exp(-2 * mp.pi * l / (7 * s)) for l in range(NQ + 1))
        wrong = -s ** (-22) * sum(B[l] * z ** (kb * l) * mp.exp(-2 * mp.pi * l / (7 * s)) for l in range(NQ + 1))
        print('s=%s k=%d: rel.err %s   (with +kbar instead: %s)' % (mp.nstr(s, 3), k, mp.nstr(abs(lhs - rhs) / abs(lhs), 3), mp.nstr(abs(lhs - wrong) / abs(lhs), 3)))
