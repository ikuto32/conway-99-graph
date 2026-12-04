"""Independent checks of the level-7 LP (lam.py / lam_lp.py).

(1) A lattice outside the spanning construction: T = A6^6 + E8 (rank 44, det 7^6, level 7).
    theta_T = theta_{A6}^6 E4 must lie in the 15-dimensional span (exact), and the row for theta_{T*}
    must reproduce theta_{A6*}(Q)^6 E4(Q^7) (direct enumeration of A6 and A6*).
(2) Farkas certificates stored by lam_lp.py are re-verified with python Fractions only.
"""
import sys, json, glob, os
from fractions import Fraction
import flint
import lam

HERE = os.path.dirname(os.path.abspath(__file__))


def a6_series(nmax):
    """dict j -> list over norm S = sum x^2 (S <= nmax): number of x in Z^7 with sum x = j, sum x^2 = S"""
    R = int(nmax ** 0.5) + 1
    cur = {(0, 0): 1}
    for _ in range(7):
        nxt = {}
        for (s, S), c in cur.items():
            for x in range(-R, R + 1):
                S2 = S + x * x
                if S2 <= nmax:
                    key = (s + x, S2)
                    nxt[key] = nxt.get(key, 0) + c
        cur = nxt
    return cur


def test_a6():
    data = lam.build()
    piv, rank = lam.select(data)
    NQ = 260
    cnt = a6_series(2 * NQ)
    thA = [0] * (NQ + 1)                  # theta_{A6}: coefficient of q^n = #{sum x = 0, sum x^2 = 2n}
    for (s, S), c in cnt.items():
        if s == 0 and S % 2 == 0 and S // 2 <= NQ:
            thA[S // 2] += c
    thD = [0] * (NQ + 1)                  # theta_{A6*} in Q: exponent (7 S - j^2)/2, j = 0..6
    for (s, S), c in cnt.items():
        if 0 <= s <= 6:
            e2 = 7 * S - s * s
            assert e2 % 2 == 0
            if e2 // 2 <= NQ:
                thD[e2 // 2] += c
    # (the truncation sum x^2 <= 2 NQ is enough for exponents <= NQ since (7S - j^2)/2 >= 3 S for S >= 9... check)
    print('theta_A6  :', thA[:6])
    print('theta_A6* :', thD[:8])
    e4 = [1] + [240 * lam.sigma(3, n) for n in range(1, NQ + 1)]
    def mul(p, q):
        return [int(x) for x in (flint.fmpz_poly(p) * flint.fmpz_poly(q)).coeffs()[:NQ + 1]]
    def pw(p, e):
        r = [1]
        for _ in range(e):
            r = mul(r, p)
        return r + [0] * (NQ + 1 - len(r))
    e4_7 = [0] * (NQ + 1)
    for n, v in enumerate(e4):
        if 7 * n <= NQ:
            e4_7[7 * n] = v
    A = mul(pw(thA, 6), e4)               # theta_T at infinity
    B = mul(pw(thD, 6), e4_7)             # theta_{T*} in Q
    # coordinates from the first coefficients
    n_use = 40
    M = flint.fmpq_mat([[flint.fmpq(data[p]['A'][n]) for p in piv] for n in range(n_use)])
    rhs = flint.fmpq_mat([[flint.fmpq(A[n])] for n in range(n_use)])
    # least squares is not available exactly; solve with 15 independent rows
    R, den, rk = flint.fmpz_mat([[data[p]['A'][n] for n in range(n_use)] for p in piv]).rref()
    rowsel, col = [], 0
    for r in range(rk):
        while int(R[r, col]) == 0:
            col += 1
        rowsel.append(col); col += 1
    sq = flint.fmpq_mat([[flint.fmpq(data[p]['A'][n]) for p in piv] for n in rowsel])
    c = sq.solve(flint.fmpq_mat([[flint.fmpq(A[n])] for n in rowsel]))
    c = [Fraction(int(c[i, 0].p), int(c[i, 0].q)) for i in range(15)]
    okA = all(sum(ci * data[p]['A'][n] for ci, p in zip(c, piv)) == A[n] for n in range(min(lam.N, NQ) + 1))
    h = 7 ** 3
    okB = all(sum(ci * h * Fraction(int(data[p]['scale'].numerator), int(data[p]['scale'].denominator)) * data[p]['B'][l]
                  for ci, p in zip(c, piv)) == B[l] for l in range(NQ + 1))
    print('A6^6+E8: theta in the 15-dim span (%d coefficients): %s;  dual series predicted by the S-rows (%d coefficients): %s'
          % (min(lam.N, NQ) + 1, okA, NQ + 1, okB))
    return okA and okB


def verify_farkas(path):
    r = json.load(open(path))
    if r['status'] != 'infeasible':
        return None
    data = verify_farkas.data
    piv = verify_farkas.piv
    a = r['a']
    h = Fraction(7) ** (a // 2)
    def rowA(n):
        return [Fraction(data[p]['A'][n]) for p in piv]
    def rowB(l):
        return [h * Fraction(int(data[p]['scale'].numerator), int(data[p]['scale'].denominator)) * data[p]['B'][l] for p in piv]
    import re
    def parse_ineq(lab):
        """returns (row, rhs) of the inequality row >= rhs"""
        m = re.fullmatch(r'([AB])\[(\d+)\]>=(\d+)', lab)
        if m:
            return (rowA if m.group(1) == 'A' else rowB)(int(m.group(2))), Fraction(int(m.group(3)))
        m = re.fullmatch(r'([AB])\[(\d+)\]<=(\d+)', lab)
        if m:
            return [-v for v in (rowA if m.group(1) == 'A' else rowB)(int(m.group(2)))], Fraction(-int(m.group(3)))
        m = re.fullmatch(r'([AB])\[(\d+)\]>=([AB])\[(\d+)\]', lab)
        if m:
            x = (rowA if m.group(1) == 'A' else rowB)(int(m.group(2)))
            y = (rowA if m.group(3) == 'A' else rowB)(int(m.group(4)))
            return [u - v for u, v in zip(x, y)], Fraction(0)
        raise ValueError(lab)
    lam_eq = [Fraction(s) for s in r['farkas']['eq']]
    minA = len(lam_eq) - 1          # equalities: A[0]=1, B[0]=1, A[1..minA-1]=0
    eqs = [(rowA(0), Fraction(1)), (rowB(0), Fraction(1))] + [(rowA(n), Fraction(0)) for n in range(1, minA)]
    tot = [Fraction(0)] * 15
    val = Fraction(0)
    for mu, (row, rhs) in zip(lam_eq, eqs):
        tot = [t + mu * v for t, v in zip(tot, row)]
        val += mu * rhs
    ok = True
    for lab, mu in r['farkas']['ge']:
        mu = Fraction(mu)
        ok = ok and mu >= 0
        row, rhs = parse_ineq(lab)
        tot = [t + mu * v for t, v in zip(tot, row)]
        val += mu * rhs
    ok = ok and all(t == 0 for t in tot) and val > 0
    return ok, float(val), [lab for lab, mu in r['farkas']['ge']]


if __name__ == '__main__':
    ok = test_a6()
    verify_farkas.data = lam.build()
    verify_farkas.piv, _ = lam.select(verify_farkas.data)
    for f in sorted(glob.glob(os.path.join(HERE, 'lam_a*.json'))):
        res = verify_farkas(f)
        if res is not None:
            print(os.path.basename(f), 'Farkas certificate verified with Fractions:', res[0], ' support:', res[2])
