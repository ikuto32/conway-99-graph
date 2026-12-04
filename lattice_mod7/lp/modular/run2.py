"""Follow-up experiments E-A .. E-D on the LP for K (det 9*7^a) with the additional valid row

        U7:   A[7] <= 14058            (written as  -A[7] >= -14058)

Usage:  python run2.py <a> <variant> [--prec BITS] [--noU7] [--ladder-only]
        --ladder-only: only phase 1 and step 2 (A-ladder); output K_a<a>_<variant>_U7ladder.json
        variant in {inf0, full, extra}  (see problem.py)

"Base system" = system of the variant (problem.py) + U7.  One simplex dictionary is used for the whole
job; every status and every optimum is certified inside this script in exact rational arithmetic
(hplp.exact_vertex / exact_farkas / exact_dual) and is stored in a form that verify2.py re-checks
independently (only the BASIS is stored: verify2.py recomputes point and multipliers from it).

Steps (results/U7/K_a<a>_<variant>_U7.json is rewritten after every step):

 0. phase 1.  infeasible -> exact Farkas certificate with explicit multipliers ('farkas'); stop.
 1. E-A:  min/max A[8], min A[8]+A[9], min A[8]+A[9]+A[10], min/max C7[1], min/max C7[2].
 2. E-B ("A-ladder"):  for M = 7, 8, ...: minimise A[M] subject to base system + A[n] = 0 (7 <= n < M).
        minimum exactly 0  -> the row A[M] >= 0 is turned into the equality A[M] = 0, next M;
        minimum v > 0      -> stop:  m(a) = M.   The optimal vertex shows that "A[n] = 0 for 7 <= n < m"
                              (i.e. min K >= 2m) is feasible, the dual multipliers show A[m] >= v > 0 on
                              that set, i.e. "min K >= 2(m+1)" is infeasible.
    This also gives the E-C quantity  min A[M] subject to A[n] = 0 (7 <= n < M)  (0 for M < m, v for M = m,
    system infeasible for M = m+1).
 3. E-C:  min S_M, S_M = sum_{n=7}^{M} A[n], over the base system, for M = m and m+1
        (for M < m the minimum is 0 by step 2, since all A[n] >= 0).
 4. E-D ("C7-ladder", variants full/extra):  the same as step 2 with C7[l], l = 1, 2, ...:
        L = first l such that min C7[l] > 0 subject to C7[1..l-1] = 0.
 5. extras: min/max A[7].

Every entry of 'optima':
   group, name, terms (objective), sense, fixed (specs of the rows that are equalities at this step),
   basis (specs of the inequality rows tight at the optimal vertex found), value (exact "p/q"),
   certified (exact primal vertex feasible, exact dual multipliers of the right sign, values coincide).
"""
import sys, os, json, time
from gmpy2 import mpq
import functionals as fn, problem as pb, hplp

HERE = os.path.dirname(os.path.abspath(__file__))
RES = os.path.join(HERE, 'results', 'U7')
U7_BOUND = 14058
NA_OBJ = 30        # A[n], S[n] available as objectives / fixable rows for 7 <= n <= NA_OBJ
L7_OBJ = 30        # C7[l] for 1 <= l <= L7_OBJ


def u7_spec():
    return ([(-1, 'A', 7)], -U7_BOUND, 'ge')


def keep_set():
    return {('A', n) for n in range(7, NA_OBJ + 1)} | {('7', l) for l in range(1, L7_OBJ + 1)}


def objectives(variant):
    objs = [('A[%d]' % n, [(1, 'A', n)]) for n in range(7, NA_OBJ + 1)]
    objs += [('S[%d]' % M, [(1, 'A', n) for n in range(7, M + 1)]) for M in range(8, NA_OBJ + 1)]
    objs += [('A[8]+A[9]', [(1, 'A', 8), (1, 'A', 9)]), ('A[8]+A[9]+A[10]', [(1, 'A', 8), (1, 'A', 9), (1, 'A', 10)])]
    if variant != 'inf0':
        objs += [('C7[%d]' % l, [(1, '7', l)]) for l in range(1, L7_OBJ + 1)]
    return objs


def fstr(x):
    return '%d/%d' % (int(x.p), int(x.q))


def jspec(s):
    return [[list(t) for t in s[0]], int(s[1]), s[2]]


def main():
    a = int(sys.argv[1])
    variant = sys.argv[2]
    prec = int(sys.argv[sys.argv.index('--prec') + 1]) if '--prec' in sys.argv else 2048
    use_u7 = '--noU7' not in sys.argv
    os.makedirs(RES, exist_ok=True)
    ladder_only = '--ladder-only' in sys.argv
    tag = 'K_a%d_%s_%s' % (a, variant, 'U7' if use_u7 else 'noU7') + ('ladder' if ladder_only else '')
    logf = open(os.path.join(RES, tag + '.log'), 'w')

    def log(*args):
        logf.write(' '.join(str(x) for x in args) + '\n')
        logf.flush()

    t0 = time.time()
    F = fn.Functionals()
    T = pb.target_K(a)
    objs = objectives(variant)
    oidx = {name: o for o, (name, terms) in enumerate(objs)}
    P = pb.Problem(F, T, variant, prune=True, objectives=objs, keep=keep_set(), extra=[u7_spec()] if use_u7 else [])
    gidx = {}                      # (kind, index) -> number of the inequality row  "X >= 0"
    for g, (terms, rhs, typ) in enumerate(P.ge_specs):
        if len(terms) == 1 and terms[0][0] == 1 and rhs == 0:
            gidx[(terms[0][1], terms[0][2])] = g
    log('problem %s: %d equalities, %d inequalities (pruned), %d variables, %d objective rows'
        % (tag, len(P.eq), len(P.ge), P.dim, len(objs)))
    sx = hplp.Simplex(P.eq, P.ge, P.obj, prec=prec, log=log)
    out = {'a': a, 'variant': variant, 'U7': U7_BOUND if use_u7 else None, 'prec_bits': prec,
           'n_eq': len(P.eq), 'n_ineq': len(P.ge), 'truncation': {'NA': F.NA, 'JB': F.JB, 'L7': F.L7, 'L9': F.L9},
           'optima': [], 'steps_done': []}
    path = os.path.join(RES, tag + '.json')

    def dump():
        out['seconds'] = time.time() - t0
        tmp = path + '.tmp'
        json.dump(out, open(tmp, 'w'))
        os.replace(tmp, path)

    st = sx.phase1()
    out['status'] = st
    out['pivots_phase1'] = sx.npiv
    log('phase 1: %s after %d pivots (%.0fs)' % (st, sx.npiv, time.time() - t0))
    if st == 'infeasible':
        N = sx.farkas_support()
        ok, lam, y, value = sx.exact_farkas(N)
        out['certified'] = bool(ok)
        out['farkas_value'] = fstr(value)
        cert = [jspec(P.eq_specs[r]) + [fstr(lam[r])] for r in range(len(lam))]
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
        """optimise objective `name`; exact certification; returns the exact value (fmpq) or None."""
        o = oidx[name]
        p0, t1 = sx.npiv, time.time()
        res, val = sx.optimise(o, sense)
        entry = {'group': group, 'name': name, 'terms': [list(t) for t in objs[o][1]], 'sense': sense,
                 'lp_status': res, 'float': float(val), 'pivots': sx.npiv - p0,
                 'fixed': [jspec(P.ge_specs[g]) for g in sx.fixed], 'certified': False}
        v = None
        if res == 'optimal':
            okp, c, info = sx.exact_vertex()
            okd, bound, lam, y, N = sx.exact_dual(o, sense)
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

    def ladder(group, kind, label, start, stop):
        """returns (M, v): first index M with exact minimum v > 0 of X[M] subject to X[start..M-1] = 0;
        (None, None) if a step could not be certified; (stop + 1, 0) if the minimum is 0 up to `stop`."""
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

    # ---- step 1: E-A --------------------------------------------------------------------------
    if ladder_only:
        m, v = ladder('ladderA', 'A', 'A', 7, NA_OBJ)
        out['ladderA'] = {'m': m, 'min_A_m': fstr(v) if m and v else None, 'overflow': bool(m and m > NA_OBJ)}
        out['steps_done'].append('ladderA')
        out['done'] = True
        dump()
        print(tag, st, 'ladder done, m =', m, '%.0fs' % (time.time() - t0))
        return
    solve('EA', 'A[8]', 'min')
    solve('EA', 'A[8]+A[9]', 'min')
    solve('EA', 'A[8]+A[9]+A[10]', 'min')
    solve('EA', 'A[8]', 'max')
    if variant != 'inf0':
        solve('EA', 'C7[1]', 'min')
        solve('EA', 'C7[2]', 'min')
        solve('EA', 'C7[1]', 'max')
        solve('EA', 'C7[2]', 'max')
    out['steps_done'].append('EA')
    dump()
    S0 = sx.snapshot()

    # ---- step 2: E-B, A-ladder ----------------------------------------------------------------
    m, v = ladder('ladderA', 'A', 'A', 7, NA_OBJ)
    out['ladderA'] = {'m': m, 'min_A_m': fstr(v) if m and v else None, 'overflow': bool(m and m > NA_OBJ)}
    out['steps_done'].append('ladderA')
    log('A-ladder: m = %s, min A[m] = %s; rounding noise snapped at fixings: %.3e' % (m, float(mpq(int(v.p), int(v.q))) if v else v, sx.max_snap))
    dump()

    # ---- step 3: E-C, min S_M for M = m, m+1 --------------------------------------------------
    sx.restore(S0)
    if m and 7 <= m <= NA_OBJ:
        for M in (m, m + 1):
            if 8 <= M <= NA_OBJ:
                solve('S', 'S[%d]' % M, 'min')
    out['steps_done'].append('S')
    dump()

    # ---- step 4: E-D, C7-ladder ---------------------------------------------------------------
    if variant != 'inf0':
        S1 = sx.snapshot()
        L, w = ladder('ladderC7', '7', 'C7', 1, L7_OBJ)
        out['ladderC7'] = {'L': L, 'min_C7_L': fstr(w) if L and w else None, 'overflow': bool(L and L > L7_OBJ)}
        out['steps_done'].append('ladderC7')
        log('C7-ladder: L = %s' % L)
        dump()
        sx.restore(S1)

    # ---- step 5: extras -----------------------------------------------------------------------
    solve('EA', 'A[7]', 'min')
    solve('EA', 'A[7]', 'max')
    out['steps_done'].append('extras')
    out['done'] = True
    dump()
    log('done (%.0fs)' % (time.time() - t0))
    print(tag, st, 'done', '%.0fs' % (time.time() - t0))


if __name__ == '__main__':
    main()
