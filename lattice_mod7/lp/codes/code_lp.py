"""Delsarte / MacWilliams linear programme for the codes attached to srg(99,14,1,2) modulo 2, 3 and 7.

Codes (A = adjacency matrix, n = 99):
  q = 2:  C = Im A = Ker(A+I)  (dim 54, even weights),   C^perp = Ker A (dim 45, contains 1)
  q = 3:  C = Ker A            (dim 54, sum-zero words), C^perp = Im A  (dim 45, contains 1)
  q = 7:  C = Im M, M = A - 3I + 3J (M^2 = 0 mod 7; dim a, self-orthogonal), C^perp = Ker M (dim 99-a)

Unknowns: A_i = number of words of weight i in C (i >= 1, only the weights allowed by the hypotheses).
  B_j = q^(-k) (K_j(0) + sum_i A_i K_j(i))  = number of words of weight j in C^perp   (MacWilliams).
Constraints: sum A_i = q^k - 1;  A_i >= lbA_i;  B_j >= lbB_j;  A_i = 0 for 0 < i < d;  B_j = 0 for 0 < j < dp;
  q = 7 additionally B_j >= A_j (C is contained in C^perp).

The LP is solved by lp/modular/hplp.py (multiprecision simplex); every reported status is certified in
exact rational arithmetic there (feasible: exact vertex; infeasible: exact Farkas multipliers).

usage:  code_lp.py q d dp [--a A] [--nolb] [--obj A14,B15,...]
"""
import sys, os, json
from math import comb
from gmpy2 import mpq
HERE = os.path.dirname(os.path.abspath(__file__))
sys.path.insert(0, os.path.join(HERE, '..', 'modular'))
import hplp

N = 99


def kraw(q, j, i, n=N):
    return sum((-1) ** s * (q - 1) ** (j - s) * comb(i, s) * comb(n - i, j - s) for s in range(0, j + 1))


def known_lb(q):
    """words that certainly exist (sums of at most two generators; distinct because the dual distance is >= 7)"""
    lbA, lbB = {}, {}
    if q == 2:
        lbA = {14: 99, 24: 4158, 26: 693}                 # rows of A; r_u + r_v (non-adjacent / adjacent)
        lbB = {15: 99, 24: 693, 26: 4158}                 # closed neighbourhoods; sums of two
    elif q == 3:
        lbA = {24: 1386, 26: 8316}                        # +-(n_u - n_v), n_u = closed neighbourhood (adjacent / not)
        lbB = {14: 198, 24: 8316, 26: 8316 + 1386, 27: 1386, 85: 198, 99: 200}
    elif q == 7:
        lbA = {26: 6 * 99 * 98 // 2}                      # c (m_u - m_v), m_u = row of M
    return lbA, lbB


def build(q, k, d, dp, use_lb=True, sub=False):
    wts = [i for i in range(d, N + 1) if not (q == 2 and i % 2)]
    lbA, lbB = known_lb(q) if use_lb else ({}, {})
    lbA = {i: v for i, v in lbA.items() if i >= d}
    lbB = {j: v for j, v in lbB.items() if j >= dp}
    jmax = N // 2 if q == 2 else N                        # q = 2: B_j = B_{99-j} automatically (even weights)
    Kt = {j: [mpq(kraw(q, j, i)) for i in wts] for j in range(1, N + 1)}
    K0 = {j: mpq(kraw(q, j, 0)) for j in range(1, N + 1)}
    eq, ge, labels = [], [], []
    eq.append(([mpq(1)] * len(wts), mpq(q ** k - 1)))
    for j in range(1, jmax + 1):
        if j < dp:
            eq.append((Kt[j], -K0[j]))
        else:
            ge.append((Kt[j], mpq(q ** k * lbB.get(j, 0)) - K0[j])); labels.append('B%d>=%d' % (j, lbB.get(j, 0)))
    for t, i in enumerate(wts):
        row = [mpq(0)] * len(wts); row[t] = mpq(1)
        ge.append((row, mpq(lbA.get(i, 0)))); labels.append('A%d>=%d' % (i, lbA.get(i, 0)))
    if sub:                                               # C inside C^perp:  q^k B_j - q^k A_j >= 0
        for j in range(max(d, dp), N + 1):
            row = list(Kt[j]); row[wts.index(j)] -= mpq(q ** k)
            ge.append((row, -K0[j])); labels.append('B%d>=A%d' % (j, j))
    return wts, Kt, K0, eq, ge, labels


def solve(q, k, d, dp, use_lb=True, objs=(), sub=False, prec=1024, log=None):
    wts, Kt, K0, eq, ge, labels = build(q, k, d, dp, use_lb, sub)
    obj = []
    for name in objs:
        idx = int(name[1:])
        if name[0] == 'A':
            row = [mpq(0)] * len(wts); row[wts.index(idx)] = mpq(1)
        else:
            row = [v / q ** k for v in Kt[idx]]           # B_idx - K0/q^k
        obj.append((name, row))
    sx = hplp.Simplex(eq, ge, obj, prec=prec, log=log)
    st = sx.phase1()
    out = {'q': q, 'k': k, 'd': d, 'dp': dp, 'lb': use_lb, 'status': st, 'nvar': len(wts), 'neq': len(eq), 'nge': len(ge)}
    if st == 'infeasible':
        Nn = sx.farkas_support()
        ok, lamb, y, value = sx.exact_farkas(Nn)
        out['certified'] = bool(ok)
        out['support'] = [labels[Nn[t]] for t in range(len(Nn)) if y[t] != 0]
    else:
        ok, c, info = sx.exact_vertex()
        out['certified'] = bool(ok)
        out['ranges'] = {}
        for o, name in enumerate(objs):
            shift = 0 if name[0] == 'A' else float(K0[int(name[1:])] / q ** k)
            r = {}
            for sense in ('min', 'max'):
                res, val = sx.optimise(o, sense)
                e = {'lp': res}
                if res == 'optimal':
                    okp, c, info = sx.exact_vertex()
                    okd, bound, lamb, y, Nn = sx.exact_dual(o, sense)
                    v = sx.exact_value(o, c)
                    e['value'] = float(int(v.p) / int(v.q)) + shift if hasattr(v, 'p') else float(val) + shift
                    e['certified'] = bool(okp and okd and v == bound)
                r[sense] = e
            out['ranges'][name] = r
    return out


def main():
    args = sys.argv[1:]
    q, d, dp = int(args[0]), int(args[1]), int(args[2])
    a = int(args[args.index('--a') + 1]) if '--a' in args else None
    k = {2: 54, 3: 54}.get(q, a)
    objs = args[args.index('--obj') + 1].split(',') if '--obj' in args else ()
    out = solve(q, k, d, dp, use_lb='--nolb' not in args, objs=objs, sub=(q == 7))
    print(json.dumps(out))


if __name__ == '__main__':
    main()
