"""minA = 14: the 15 equalities A[0]=1, A[1..13]=0, B[0]=1 determine f uniquely; check positivity."""
import sys, os
from fractions import Fraction
import flint, lam, lam_lp
data = lam.build()
piv, rank = lam.select(data)
lb = lam_lp.known_lb()
for a in (36, 38, 40, 42):
    h = Fraction(7) ** (a // 2)
    RA = [[Fraction(data[p]['A'][n]) for p in piv] for n in range(lam.N + 1)]
    RB = [[h * Fraction(int(data[p]['scale'].numerator), int(data[p]['scale'].denominator)) * data[p]['B'][l] for p in piv] for l in range(lam.L + 1)]
    rows = [RA[n] for n in range(14)] + [RB[0]]
    rhs = [1] + [0] * 13 + [1]
    M = flint.fmpq_mat([[flint.fmpq(v.numerator, v.denominator) for v in r] for r in rows])
    try:
        c = M.solve(flint.fmpq_mat([[flint.fmpq(v)] for v in rhs]))
    except Exception as e:
        print(a, 'singular', e); continue
    c = [Fraction(int(c[i, 0].p), int(c[i, 0].q)) for i in range(15)]
    A = [sum(x * y for x, y in zip(r, c)) for r in RA]
    B = [sum(x * y for x, y in zip(r, c)) for r in RB]
    badA = [n for n in range(lam.N + 1) if A[n] < 0]
    badB = [l for l in range(1, lam.L + 1) if B[l] < lb.get(l, 0)]
    print('a=%d minA=14: A[14..17] = %s  B[1..4] = %s  violated A: %s  violated B (first): %s'
          % (a, [float(x) for x in A[14:18]], [float(x) for x in B[1:5]], badA[:5], badB[:5]))
