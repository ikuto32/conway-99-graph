"""Hybrid LP:  theta_K in M_22(Gamma_0(63))  (c in Q^172, basis.pkl)  together with
             theta_Lambda in M_22(Gamma_0(7))  (d in Q^15, spanning set of ../level7/lam.py, lam.select),
Lambda = K_3' = K + <3 y0>  (even, index 3 over K, det 7^a, level 7).            Unknown: (c, d) in Q^187.

Quantities ("kinds") of a spec term (coef, kind, index):
   'A','B','7','9' : A[n], B[j], C7[l], C9[l] of K as in problem.py            (functions of c)
   'LA'            : A_Lam[n] = #{x in Lambda  : x.x = 2n}     = sum_p d_p A_p[n]                  (n <= 140)
   'LB'            : B_Lam[l] = #{y in Lambda* : y.y = 2l/7}   = 7^(a/2) sum_p d_p scale_p B_p[l]  (l <= 980)
                     (rows exactly as lam_lp.rows; 7^(a/2) = sqrt(det Lambda) = |s7| of the target)

Constraint blocks (all supplied by the coordinator; numbering as in the task):
   1. K-part:   problem.build_specs(variant)  (variant 'extra' in the main system 'H', 'inf0' in 'Hinf0')
   2. linking equalities (switch link):
          C9[9n] = A_Lam[n]   (0 <= n <= 49)     theta_Lambda = sum_n C9[9n] q^n
          B[9l]  = B_Lam[l]   (0 <= l <= 63)     theta_{Lambda*} = sum_l B[9l] Q^l,  Q = q^(1/7)
   3. A_Lam[n] = A[n] for n <= 10 (switch c3)   (K-specific: the vectors of Lambda outside K have norm >= 22)
   4. U7: A[7] <= 14058 (switch u7);  Lambda-block as in lam_lp.py:
          A_Lam[0] = 1, A_Lam[n] = 0 (0 < n < minLam), B_Lam[0] = 1, A_Lam[n] >= 0, B_Lam[l] >= lb_Lam[l],
          B_Lam[7n] >= A_Lam[n]  (Lambda in Lambda*),   A_Lam[7l] >= B_Lam[l]  (7 Lambda* in Lambda)
   5. known lower bounds: lb_Lam[l] = lbB[9l] (= known[18 l]), plus those of the K-part.
   With c3 the rows A_Lam[n] >= 0 (n <= 10) are omitted (they coincide with A[n] >= 0, which are kept).

Systems:   'H'       = 1(extra) + 2 + 3 + 4 + 5
           'Hnolink' = 1(extra) +     3 + 4 + 5        (K and Lambda only coupled through A_Lam[n] = A[n], n <= 10)
           'Hinf0'   = 1(inf0)  + 2 + 3 + 4 + 5        (no C7/C9 rows of the K-system; the linking rows remain)

The equalities are linearly dependent; an exactly computed maximal independent subset (python-flint,
rational arithmetic) is handed to the simplex, and consistency of the others is checked exactly
(rank of the augmented matrix).
"""
import sys, os
from gmpy2 import mpq
import flint
import functionals as fn, problem as pb

HERE = os.path.dirname(os.path.abspath(__file__))
sys.path.insert(0, os.path.join(HERE, '..', 'level7'))
import lam                                   # coordinator's module (read only)

NLINK_A = 49       # C9[9n] = A_Lam[n] for n <= 49   (9n <= L9 = 441)
NLINK_B = 63       # B[9l] = B_Lam[l]  for l <= 63   (9l <= JB = 567)
NC3 = 10
U7_BOUND = 14058
NAME = {'A': 'A', 'B': 'B', '7': 'C7', '9': 'C9', 'LA': 'A_Lam', 'LB': 'B_Lam'}
KVARIANT = {'H': 'extra', 'Hnolink': 'extra', 'Hinf0': 'inf0'}


class LamData:
    def __init__(self):
        self.data = lam.build()
        self.piv, rank = lam.select(self.data)
        assert rank == 15
        self.N, self.L, self.dim = lam.N, lam.L, 15
        self.mons = [self.data[p]['mon'] for p in self.piv]


def build_specs(F, T, Lm, system, prune=True, keep=None, u7=True, c3=True, min_lam=7):
    """list of specs (terms, rhs, type) of the hybrid system (type 'eq' or 'ge')."""
    link = system in ('H', 'Hinf0')
    extra = [([(-1, 'A', 7)], -U7_BOUND, 'ge')] if u7 else []
    specs = pb.build_specs(F, T, KVARIANT[system], prune, keep, extra)
    eq, ge = [], []
    eq.append(([(1, 'LA', 0)], 1))
    for n in range(1, min_lam):
        eq.append(([(1, 'LA', n)], 0))
    eq.append(([(1, 'LB', 0)], 1))
    if c3:
        for n in range(T.minA, NC3 + 1):
            eq.append(([(1, 'LA', n), (-1, 'A', n)], 0))
    if link:
        for n in range(0, NLINK_A + 1):
            eq.append(([(1, '9', 9 * n), (-1, 'LA', n)], 0))
        for l in range(0, NLINK_B + 1):
            eq.append(([(1, 'B', 9 * l), (-1, 'LB', l)], 0))
    for n in range(min_lam, Lm.N + 1):
        if c3 and n <= NC3:
            continue
        ge.append(([(1, 'LA', n)], 0))
    for l in range(1, Lm.L + 1):
        ge.append(([(1, 'LB', l)], T.lbB.get(9 * l, 0)))
    for n in range(min_lam, min(Lm.N, Lm.L // 7) + 1):
        ge.append(([(1, 'LB', 7 * n), (-1, 'LA', n)], 0))
    for l in range(1, min(Lm.L, Lm.N // 7) + 1):
        ge.append(([(1, 'LA', 7 * l), (-1, 'LB', l)], 0))
    return specs + [(t, r, 'eq') for t, r in eq] + [(t, r, 'ge') for t, r in ge]


def quantity_row(F, T, Lm, kind, idx):
    """row of length 172 + 15 (gmpy2.mpq)"""
    if kind in ('A', 'B', '7', '9'):
        return list(pb.quantity_row(F, T, kind, idx)) + [mpq(0)] * Lm.dim
    if kind == 'LA':
        return [mpq(0)] * F.dim + [mpq(Lm.data[p]['A'][idx]) for p in Lm.piv]
    if kind == 'LB':
        h = mpq(abs(T.s7))                       # 7^(a/2) = sqrt(det Lambda)
        return [mpq(0)] * F.dim + [h * Lm.data[p]['scale'] * Lm.data[p]['B'][idx] for p in Lm.piv]
    raise ValueError(kind)


def spec_row(F, T, Lm, terms, cache):
    out = None
    for coef, kind, idx in terms:
        k = (kind, idx)
        if k not in cache:
            cache[k] = quantity_row(F, T, Lm, kind, idx)
        r = cache[k]
        if out is None:
            out = [coef * v for v in r] if coef != 1 else list(r)
        else:
            out = [o + coef * v for o, v in zip(out, r)]
    return out


def spec_label(spec):
    terms, rhs, typ = spec
    s = ''
    for coef, kind, idx in terms:
        s += ('+' if coef > 0 else '-') + ('' if abs(coef) == 1 else str(abs(coef))) + '%s[%d]' % (NAME[kind], idx)
    return s.lstrip('+') + ('=' if typ == 'eq' else '>=') + str(rhs)


def independent_equalities(rows, rhs):
    """indices of the lexicographically first maximal independent subset of the rows (exact), the rank,
    and whether the whole system of equalities is consistent (rank of the augmented matrix)."""
    ints, aug = [], []
    for r, h in zip(rows, rhs):
        L = 1
        for v in list(r) + [h]:
            v = mpq(v)
            L = L * int(v.denominator) // int(gmpy_gcd(L, int(v.denominator)))
        ir = [int(mpq(v) * L) for v in r]
        ints.append(ir)
        aug.append(ir + [int(mpq(h) * L)])
    M = flint.fmpz_mat(ints).transpose()
    R, den, rank = M.rref()
    piv, col = [], 0
    for i in range(rank):
        while int(R[i, col]) == 0:
            col += 1
        piv.append(col)
        col += 1
    rank_aug = flint.fmpz_mat(aug).rank()
    return piv, rank, rank_aug == rank


def gmpy_gcd(a, b):
    from math import gcd
    return gcd(a, b)


class HProblem:
    """exact LP data of a hybrid system"""

    def __init__(self, F, T, Lm, system, prune=True, objectives=(), keep=None, u7=True, c3=True, min_lam=7):
        self.F, self.T, self.Lm, self.system = F, T, Lm, system
        self.dim = F.dim + Lm.dim
        self.specs = build_specs(F, T, Lm, system, prune, keep, u7, c3, min_lam)
        self.cache = {}
        row = lambda t: spec_row(F, T, Lm, t, self.cache)
        self.all_eq_specs = [s for s in self.specs if s[2] == 'eq']
        all_eq = [(row(t), mpq(r)) for t, r, ty in self.all_eq_specs]
        piv, rank, consistent = independent_equalities([r for r, _ in all_eq], [h for _, h in all_eq])
        self.eq_rank, self.eq_consistent = rank, consistent
        self.eq_specs = [self.all_eq_specs[i] for i in piv]
        self.eq = [all_eq[i] for i in piv]
        self.ge_specs = [s for s in self.specs if s[2] == 'ge']
        self.ge = [(row(t), mpq(r)) for t, r, ty in self.ge_specs]
        self.obj = [(name, row(terms)) for name, terms in objectives]
