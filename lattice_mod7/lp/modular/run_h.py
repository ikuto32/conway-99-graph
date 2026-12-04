"""Hybrid LP (hybrid.py) for K with det 9*7^a:  status, ranges, ladders.

Usage:  python run_h.py <a> <system> [--prec BITS]         system in {H, Hnolink, Hinf0}  (see hybrid.py)

Output results/hybrid/<system>_a<a>.json (rewritten after every step), log next to it.
Every status / optimum is certified in exact rational arithmetic (hplp.exact_*), and stored so that
verify_h.py can re-check it independently: Farkas certificates with explicit multipliers, optima by
their basis (tight inequality rows) + the rows fixed to equality + the independent equalities used.

Steps
 H1  phase 1 (status).  If the equalities alone are inconsistent (exact rank computation) the system is
     infeasible without any LP; this is recorded as status 'infeasible', reason 'equalities'.
 H2  min/max A[7], A[8], A[9], A[10];  min A[8]+A[9];  min A[8]+A[9]+A[10]
 H3  (systems H and Hinf0)
     A-ladder:  for M = 7, 8, ...: min A[M] subject to A[n] = 0 (7 <= n < M); 0 -> fix A[M] = 0, continue;
                v > 0 -> m_K = M:  "A[n] = 0 for 7 <= n < m_K" feasible, "... < m_K + 1" infeasible.
     Lam-ladder: the same with A_Lam (min Lambda >= 2m).  Since A_Lam[n] = A[n] for n <= 10 is part of the
                system, the stages M <= 10 coincide with those of the A-ladder; from M = 11 on the rows
                A_Lam[M] >= 0 are minimised / fixed (group 'ladderL').
"""
import sys, os, json, time
from gmpy2 import mpq
import functionals as fn, problem as pb, hplp, hybrid as hy

HERE = os.path.dirname(os.path.abspath(__file__))
RES = os.path.join(HERE, 'results', 'hybrid')
NA_OBJ = 30


def fstr(x):
    return '%d/%d' % (int(x.p), int(x.q))


def jspec(s):
    return [[list(t) for t in s[0]], int(s[1]), s[2]]


def objectives():
    objs = [('A[%d]' % n, [(1, 'A', n)]) for n in range(7, NA_OBJ + 1)]
    objs += [('LA[%d]' % n, [(1, 'LA', n)]) for n in range(11, NA_OBJ + 1)]
    objs += [('A[8]+A[9]', [(1, 'A', 8), (1, 'A', 9)]), ('A[8]+A[9]+A[10]', [(1, 'A', 8), (1, 'A', 9), (1, 'A', 10)])]
    return objs


def main():
    a = int(sys.argv[1])
    system = sys.argv[2]
    prec = int(sys.argv[sys.argv.index('--prec') + 1]) if '--prec' in sys.argv else 2048
    os.makedirs(RES, exist_ok=True)
    tag = '%s_a%d' % (system, a)
    logf = open(os.path.join(RES, tag + '.log'), 'w')

    def log(*args):
        logf.write(' '.join(str(x) for x in args) + '\n')
        logf.flush()

    t0 = time.time()
    F = fn.Functionals()
    T = pb.target_K(a)
    Lm = hy.LamData()
    objs = objectives()
    oidx = {name: o for o, (name, terms) in enumerate(objs)}
    keep = {('A', n) for n in range(7, NA_OBJ + 1)}
    P = hy.HProblem(F, T, Lm, system, prune=True, objectives=objs, keep=keep)
    gidx = {}
    for g, (terms, rhs, typ) in enumerate(P.ge_specs):
        if len(terms) == 1 and terms[0][0] == 1 and rhs == 0:
            gidx[(terms[0][1], terms[0][2])] = g
    log('problem %s: %d equalities of rank %d (consistent: %s), %d inequalities (K-part pruned), %d variables'
        % (tag, len(P.all_eq_specs), P.eq_rank, P.eq_consistent, len(P.ge), P.dim))
    out = {'a': a, 'system': system, 'U7': hy.U7_BOUND, 'prec_bits': prec, 'n_eq_all': len(P.all_eq_specs),
           'eq_rank': P.eq_rank, 'n_ineq': len(P.ge), 'eq_independent': [jspec(s) for s in P.eq_specs],
           'truncation': {'NA': F.NA, 'JB': F.JB, 'L7': F.L7, 'L9': F.L9, 'N_Lam': Lm.N, 'L_Lam': Lm.L,
                          'link_A': hy.NLINK_A, 'link_B': hy.NLINK_B, 'c3': hy.NC3},
           'optima': [], 'steps_done': []}
    path = os.path.join(RES, tag + '.json')

    def dump():
        out['seconds'] = time.time() - t0
        tmp = path + '.tmp'
        json.dump(out, open(tmp, 'w'))
        os.replace(tmp, path)

    if not P.eq_consistent:
        out.update({'status': 'infeasible', 'reason': 'equalities', 'certified': True, 'done': True})
        log('the equalities alone are inconsistent (exact rank computation)')
        dump()
        print(tag, 'infeasible (equalities inconsistent)')
        return
    sx = hplp.Simplex(P.eq, P.ge, P.obj, prec=prec, log=log)
    st = sx.phase1()
    out['status'] = st
    out['pivots_phase1'] = sx.npiv
    log('phase 1: %s after %d pivots (%.0fs)' % (st, sx.npiv, time.time() - t0))
    if st == 'infeasible':
        N = sx.farkas_support()
        ok, lam_, y, value = sx.exact_farkas(N)
        out['certified'] = bool(ok)
        out['farkas_value'] = fstr(value)
        cert = [jspec(P.eq_specs[r]) + [fstr(lam_[r])] for r in range(len(lam_))]
        cert += [jspec(P.ge_specs[N[t]]) + [fstr(y[t])] for t in range(len(N)) if y[t] != 0]
        out['farkas'] = cert
        log('exact Farkas certificate valid: %s  (%d inequalities with nonzero multiplier)'
            % (ok, sum(1 for x in cert if x[2] == 'ge')))
        out['done'] = True
        dump()
        print(tag, st, 'certified' if ok else 'NOT CERTIFIED', '%.0fs' % (time.time() - t0))
        return
    ok, c, info = sx.exact_vertex()
    out['certified'] = bool(ok)
    out['feasible_basis'] = [jspec(P.ge_specs[g]) for g in sx.nonbasic()]
    log('exact vertex check: %s %s' % (ok, info))
    dump()

    def solve(group, name, sense):
        o = oidx[name]
        p0, t1 = sx.npiv, time.time()
        res, val = sx.optimise(o, sense)
        entry = {'group': group, 'name': name, 'sense': sense, 'lp_status': res, 'float': float(val),
                 'pivots': sx.npiv - p0, 'fixed': [jspec(P.ge_specs[g]) for g in sx.fixed], 'certified': False}
        v = None
        if res == 'optimal':
            okp, c, info = sx.exact_vertex()
            okd, bound, lam_, y, N = sx.exact_dual(o, sense)
            v = sx.exact_value(o, c)
            entry.update({'basis': [jspec(P.ge_specs[g]) for g in N], 'value': fstr(v), 'dual_bound': fstr(bound),
                          'primal_exact_ok': bool(okp), 'dual_exact_ok': bool(okd),
                          'certified': bool(okp and okd and v == bound),
                          'value_float': float(mpq(int(v.p), int(v.q)))})
            if not entry['certified']:
                v = None
        entry['seconds'] = time.time() - t1
        out['optima'].append(entry)
        log('[%s] %s %s (fixed %d): %s' % (group, sense, name, len(sx.fixed),
                                           {k: w for k, w in entry.items() if k in ('lp_status', 'value_float', 'float', 'pivots', 'certified', 'seconds')}))
        dump()
        return v

    # ---- H2 -----------------------------------------------------------------------------------
    for name in ('A[7]', 'A[8]', 'A[8]+A[9]', 'A[8]+A[9]+A[10]', 'A[9]', 'A[10]'):
        solve('H2', name, 'min')
    out['steps_done'].append('H2min')
    dump()
    S0 = sx.snapshot()
    if system == 'Hnolink' or '--noladder' in sys.argv:
        for name in ('A[7]', 'A[8]', 'A[9]', 'A[10]'):
            solve('H2', name, 'max')
        out['steps_done'].append('H2max')
        out['done'] = True
        dump()
        print(tag, st, 'done', '%.0fs' % (time.time() - t0))
        return

    # ---- H3: ladders --------------------------------------------------------------------------
    def ladder(group, label, kind, start, stop):
        M = start
        while M <= stop:
            v = solve(group, '%s[%d]' % (label, M), 'min')
            if v is None:
                return None, None
            if v != 0:
                return M, v
            sx.fix_zero(gidx[(kind, M)])
            M += 1
        return stop + 1, 0

    mK, v = ladder('ladderA', 'A', 'A', 7, hy.NC3)            # common part: M = 7..10
    S10 = None
    if mK == hy.NC3 + 1:
        S10 = sx.snapshot()                                    # A[7..10] = A_Lam[7..10] = 0 fixed
        mK, v = ladder('ladderA', 'A', 'A', hy.NC3 + 1, NA_OBJ)
    out['ladderA'] = {'m': mK, 'min_at_m': fstr(v) if mK and v else None, 'overflow': bool(mK and mK > NA_OBJ)}
    log('A-ladder: m_K = %s; rounding noise snapped at fixings: %.3e' % (mK, sx.max_snap))
    dump()
    if S10 is None:
        out['ladderL'] = dict(out['ladderA'], same_as_ladderA=True)
    else:
        sx.restore(S10)
        mL, w = ladder('ladderL', 'LA', 'LA', hy.NC3 + 1, NA_OBJ)
        out['ladderL'] = {'m': mL, 'min_at_m': fstr(w) if mL and w else None, 'overflow': bool(mL and mL > NA_OBJ),
                          'same_as_ladderA': False}
        log('Lam-ladder: m_Lam = %s' % mL)
    out['steps_done'].append('H3')
    dump()
    sx.restore(S0)
    for name in ('A[7]', 'A[8]', 'A[9]', 'A[10]'):
        solve('H2', name, 'max')
    out['steps_done'].append('H2max')
    out['done'] = True
    dump()
    log('done (%.0fs)' % (time.time() - t0))
    print(tag, st, 'done', '%.0fs' % (time.time() - t0))


if __name__ == '__main__':
    main()
