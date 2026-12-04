"""Variant 'inf0' with the determinant as a continuous parameter.

With u = 7^(-a/2) the constraints of the variant 'inf0' are jointly linear in (c, u):
     A[0] = 1, A[1..6] = 0, A[n] >= 0,
     3 beta_0(c) = u,   3 beta_j(c) >= lbB[j] * u   (B[j] = 3 beta_j(c) / u >= lbB[j]),   u >= 0.
So the set of u for which 'inf0' is feasible is an interval [u_min, u_max], obtained from two LPs in
the 173 variables (c, u); 'inf0' is feasible for a given even a  <=>  u_min <= 7^(-a/2) <= u_max.
(This is not possible for the variants 'full'/'extra': the inclusion inequalities between K_7', K_9'
and K, K* are bilinear in (c, u).)

Both optima are certified by exact primal vertices and exact dual multipliers.
Output: results/param_inf0.json
"""
import os, json, math, time
from gmpy2 import mpq
import functionals as fn, problem as pb, hplp

HERE = os.path.dirname(os.path.abspath(__file__))


def main():
    F = fn.Functionals()
    T = pb.target_K(30)                      # only minA and the lower bounds are used
    dim = F.dim
    eq, ge = [], []
    ext = lambda row, ucoef: list(row) + [mpq(ucoef)]
    eq.append((ext(F.MA[0], 0), mpq(1)))
    for n in range(1, T.minA):
        eq.append((ext(F.MA[n], 0), mpq(0)))
    eq.append((ext([3 * v for v in F.MB[0]], -1), mpq(0)))
    for n in range(T.minA, F.NA + 1):
        ge.append((ext(F.MA[n], 0), mpq(0)))
    for j in range(1, F.JB + 1):
        ge.append((ext([3 * v for v in F.MB[j]], -T.lbB.get(j, 0)), mpq(0)))
    ge.append(([mpq(0)] * dim + [mpq(1)], mpq(0)))
    obj = [('u', [mpq(0)] * dim + [mpq(1)])]
    out = {}
    logf = open(os.path.join(HERE, 'results', 'param_inf0.log'), 'w')

    def log(*a):
        logf.write(' '.join(str(x) for x in a) + '\n')
        logf.flush()

    sx = hplp.Simplex(eq, ge, obj, log=log)
    st = sx.phase1()
    ok, c, info = sx.exact_vertex()
    print('phase 1:', st, 'exact:', ok)
    for sense in ('max', 'min'):
        res, val = sx.optimise(0, sense)
        entry = {'lp_status': res}
        if res == 'optimal':
            okp, c, info = sx.exact_vertex()
            okd, bound = sx.exact_dual(0, sense)[:2]
            v = sx.exact_value(0, c)
            entry.update({'primal_exact_ok': bool(okp), 'dual_exact_ok': bool(okd), 'certified': bool(okp and okd and v == bound),
                          'u': '%d/%d' % (int(v.p), int(v.q)), 'u_float': float(mpq(int(v.p), int(v.q)))})
            uf = entry['u_float']
            entry['a_equiv'] = (-2 * math.log(uf) / math.log(7)) if uf > 0 else None
        out[sense] = entry
        print(sense, 'u:', {k: v for k, v in entry.items() if k != 'u'}, flush=True)
    json.dump(out, open(os.path.join(HERE, 'results', 'param_inf0.json'), 'w'), indent=1)


if __name__ == '__main__':
    main()
