"""Driver: LP feasibility for the hypothetical lattice K with det K = 9*7^a.

Usage:  python run_lp.py <a> <variant> [--noobj] [--prec BITS] [--dual]
        variant in {inf0, full, extra}  (see problem.py)
        --dual: phase 1 by the dual simplex instead of the artificial-variable primal simplex
                (independent second algorithm; output goes to results/K_a<a>_<variant>_dual.json)

Writes results/K_a<a>_<variant>.json with
   status            'feasible' / 'infeasible'
   certified         True iff the status was confirmed in exact rational arithmetic
   farkas            (infeasible) exact certificate: list of [spec, multiplier "p/q"]
   vertex            (feasible) exact feasible point c (list of "p/q", theta-basis coordinates)
   ranges            (feasible, unless --noobj) min/max of a few quantities over the feasible set,
                     with exact primal value, exact dual bound and whether they coincide; for A[7]
                     and A[8] also the optimal point and the exact dual multipliers
and a log file next to it.
"""
import sys, os, json, time
from gmpy2 import mpq
import functionals as fn, problem as pb, hplp

HERE = os.path.dirname(os.path.abspath(__file__))
RES = os.path.join(HERE, 'results')

OBJECTIVES = {
    'inf0': [('A[7]', [(1, 'A', 7)]), ('A[8]', [(1, 'A', 8)]), ('B[1]', [(1, 'B', 1)]), ('B[14]', [(1, 'B', 14)])],
    'full': [('A[7]', [(1, 'A', 7)]), ('A[8]', [(1, 'A', 8)]), ('B[1]', [(1, 'B', 1)]), ('B[14]', [(1, 'B', 14)]),
             ('C7[1]', [(1, '7', 1)]), ('C7[2]', [(1, '7', 2)]), ('C9[1]', [(1, '9', 1)])],
}
OBJECTIVES['extra'] = OBJECTIVES['full']
KEY_OBJECTIVES = ('A[7]', 'A[8]')      # for these the optimal point and the dual multipliers are stored


def fstr(x):
    return '%d/%d' % (int(x.p), int(x.q))


def main():
    a = int(sys.argv[1])
    variant = sys.argv[2]
    noobj = '--noobj' in sys.argv
    prec = int(sys.argv[sys.argv.index('--prec') + 1]) if '--prec' in sys.argv else 2048
    os.makedirs(RES, exist_ok=True)
    method = 'dual' if '--dual' in sys.argv else 'primal'
    tag = 'K_a%d_%s' % (a, variant) + ('_dual' if method == 'dual' else '')
    logf = open(os.path.join(RES, tag + '.log'), 'w')

    def log(*args):
        s = ' '.join(str(x) for x in args)
        logf.write(s + '\n')
        logf.flush()

    t0 = time.time()
    F = fn.Functionals()
    T = pb.target_K(a)
    objs = [] if noobj else OBJECTIVES[variant]
    P = pb.Problem(F, T, variant, prune=True, objectives=objs)
    log('problem %s: %d equalities, %d inequalities (pruned), %d variables' % (tag, len(P.eq), len(P.ge), P.dim))
    sx = hplp.Simplex(P.eq, P.ge, P.obj, prec=prec, log=log, method=method)
    st = sx.phase1()
    out = {'a': a, 'variant': variant, 'status': st, 'method': method, 'prec_bits': prec, 'n_eq': len(P.eq), 'n_ineq': len(P.ge),
           'pivots_phase1': sx.npiv, 'truncation': {'NA': F.NA, 'JB': F.JB, 'L7': F.L7, 'L9': F.L9}}
    log('phase 1: %s after %d pivots (%.0fs)' % (st, sx.npiv, time.time() - t0))
    if st == 'infeasible':
        N = sx.farkas_support()
        ok, lam, y, value = sx.exact_farkas(N)
        out['certified'] = bool(ok)
        out['farkas_value'] = fstr(value)
        cert = [[list(map(list, P.eq_specs[r][0])), int(P.eq_specs[r][1]), 'eq', fstr(lam[r])] for r in range(len(lam))]
        cert += [[list(map(list, P.ge_specs[N[t]][0])), int(P.ge_specs[N[t]][1]), 'ge', fstr(y[t])]
                 for t in range(len(N)) if y[t] != 0]
        out['farkas'] = cert
        out['farkas_support'] = [pb.spec_label(P.ge_specs[N[t]]) for t in range(len(N)) if y[t] != 0]
        log('exact Farkas certificate valid: %s  (support %d inequalities)' % (ok, len(out['farkas_support'])))
    else:
        ok, c, info = sx.exact_vertex()
        out['certified'] = bool(ok)
        out['vertex_info'] = info
        out['vertex'] = [fstr(x) for x in c]
        log('exact vertex check: %s %s' % (ok, info))
        ranges = {}
        for o, (name, terms) in enumerate(objs):
            for sense in ('min', 'max'):
                p0 = sx.npiv
                res, val = sx.optimise(o, sense)
                entry = {'lp_status': res, 'float': float(val), 'pivots': sx.npiv - p0}
                if res == 'optimal':
                    okp, c, info = sx.exact_vertex()
                    okd, bound, lam, y, N = sx.exact_dual(o, sense)
                    v = sx.exact_value(o, c)
                    entry.update({'primal_exact_ok': bool(okp), 'dual_exact_ok': bool(okd),
                                  'value': fstr(v), 'dual_bound': fstr(bound),
                                  'certified': bool(okp and okd and v == bound),
                                  'value_float': float(mpq(int(v.p), int(v.q)))})
                    if name in KEY_OBJECTIVES:
                        # full exact certificates, re-checked independently by verify_certs.py
                        entry['terms'] = [list(t) for t in terms]
                        entry['vertex'] = [fstr(x) for x in c]
                        cert = [[list(map(list, P.eq_specs[r][0])), int(P.eq_specs[r][1]), 'eq', fstr(lam[r])]
                                for r in range(len(lam))]
                        cert += [[list(map(list, P.ge_specs[N[t]][0])), int(P.ge_specs[N[t]][1]), 'ge', fstr(y[t])]
                                 for t in range(len(N)) if y[t] != 0]
                        entry['dual_cert'] = cert
                ranges.setdefault(name, {})[sense] = entry
                log('%s %s: %s' % (sense, name, {k: v for k, v in entry.items() if k not in ('value', 'dual_bound', 'vertex', 'dual_cert', 'terms')}))
                out['ranges'] = ranges
                json.dump(out, open(os.path.join(RES, tag + '.json'), 'w'))
    out['seconds'] = time.time() - t0
    json.dump(out, open(os.path.join(RES, tag + '.json'), 'w'))
    log('done (%.0fs)' % (time.time() - t0))
    print(tag, st, 'certified' if out['certified'] else 'NOT CERTIFIED', '%.0fs' % (time.time() - t0))


if __name__ == '__main__':
    main()
