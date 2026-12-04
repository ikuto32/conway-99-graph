"""Exact certificate for the two-function ("hybrid") family:
   class functions at alpha = 1/7 (family FAM, degree d1)  +  one radial function at alpha2 used only in (P) (degree d2).

    python certgen_hybrid.py FAM d1 d2 alpha2 TARGET [--theta T] [--xdigits X]

Same steps as certgen.py (LP optimum, slack LP, rounding of the Laguerre coefficients, check_cert.check)."""
import sys, os, json, time
from fractions import Fraction
from mpmath import mp, mpf
from gmpy2 import mpq
import lpcore as L
import certgen as G
import hybrid_lp as HY
import check_cert

HERE = os.path.dirname(os.path.abspath(__file__))


def solve_loop(P, build, NF=3000, LF=1500, verbose=True, label=''):
    """generic cutting-plane loop: build(ns, ls) -> (c, value, slack_n(n), slack_l(l), threshold)"""
    d1, d2 = P.d, P.d2
    sc = float(1 / (7 * P.alpha2_q))
    ns = list(range(P.n0, max(3 * d1 + 40, int((3 * d2 + 40) * max(sc, 1))) + 1))
    ls = list(range(1, max(d1 // 2 + 15, int((d2 // 2 + 15) / min(sc, 1)) + 5) + 1))
    for it in range(15):
        c, val, fn, fl, thr = build(ns, ls)
        vn = [n for n in range(P.n0, NF + 1) if n not in ns and fn(n, c) < thr]
        vl = [l for l in range(1, LF + 1) if l not in ls and fl(l, c) < thr]
        if verbose:
            print('   %s it %d: value %s, new n %s, new l %s' % (label, it, mp.nstr(val, 10), vn[:8], vl[:8]), flush=True)
        if not vn and not vl:
            return c, val, ns, ls
        ns = sorted(set(ns) | set(vn)); ls = sorted(set(ls) | set(vl))
    raise RuntimeError('cutting plane did not converge')


def make(fam, d1, d2, alpha2, target, theta=None, extra_digits=3, verbose=True):
    T = G.TARGETS[target]
    assert d1 % 2 == 1 and d2 % 2 == 1
    P = HY.Hybrid(fam, d1, d2, T['a'], T['mode'], alpha2, u7=T['U7'] if T['mode'] == 'A8' else None)
    U = T['U']
    t0 = time.time()
    dotc = lambda r, c: mp.fsum(x * y for x, y in zip(r, c))
    plain_lead = [mpf(0)] * P.dim; plain_lead[P.off + P.d2] = mpf(1)
    state = {'prec': 1024}

    def build1(ns, ls):
        out = P.solve(ns, ls, prec=state['prec'], lead=True, extra_ge=[(plain_lead, mpf(0), 'lead plain')])
        assert out['status'] == 'optimal' and out['certified'], out
        state['prec'] = out['prec']; state['cex'] = out['c_exact']
        c = out['c']
        sca = lambda r: mp.fsum(abs(x * y) for x, y in zip(r, c))
        return c, dotc(P.obj_row(), c), (lambda n, cc: -dotc(P.phi_row(n), cc) / sca(P.phi_row(n))), (lambda l, cc: dotc(P.psi_row(l), cc) / sca(P.psi_row(l))), -mpf(10) ** -40
    cstar, Vstar, ns, ls = solve_loop(P, build1, verbose=verbose, label='step 1')
    assert HY.tails(P, state['cex'], 3000, 1500), 'tail criterion fails for the LP optimum'
    if verbose:
        print('step 1: V* = %s (V*/U = %s)  [%.0fs]' % (mp.nstr(Vstar, 12), mp.nstr(Vstar / U, 6), time.time() - t0), flush=True)
    assert Vstar > U
    if theta is None:
        theta = min(max(mp.sqrt(Vstar / U), 1 + (Vstar / U - 1) / 2), Vstar / U)
    sig = lambda row: mp.fsum(abs(x * y) for x, y in zip(row, cstar))
    Q = lambda row: [L.q_of(x) for x in row]
    dim = P.dim

    def build2(ns, ls):
        eq, ge = [], []
        if P.mode == 'A7':
            eq.append((Q(P.phi_row(7) + [mpf(0)]), mpq(1)))
        else:
            eq.append((Q(P.phi_row(8) + [mpf(0)]), mpq(1)))
            r = [-x for x in P.phi_row(7)]; r[P.idx['w']] = mpf(1)
            ge.append((Q(r + [mpf(0)]), mpq(0)))
            r = [mpf(0)] * dim; r[P.idx['w']] = mpf(1)
            ge.append((Q(r + [mpf(0)]), mpq(0)))
        for n in ns:
            r = P.phi_row(n)
            ge.append((Q([-x for x in r] + [-sig(r)]), mpq(0)))
        for l in ls:
            r = P.psi_row(l)
            ge.append((Q(r + [-sig(r)]), mpq(0)))
        for r, lab in P.lead_rows() + [(plain_lead, 'lead plain')]:
            s = sig(r) or abs(cstar[P.idx[('m', P.d)]])
            ge.append((Q(r + [-s]), mpq(0)))
        ge.append((Q(P.obj_row() + [mpf(0)]), L.q_of(mpf(theta * U))))
        ge.append(([mpq(0)] * dim + [mpq(-1)], mpq(-1)))
        obj = [('delta', [mpq(0)] * dim + [mpq(1)])]
        prec = state['prec']
        while True:
            sx = L.hplp.Simplex(eq, ge, obj, prec=prec)
            assert sx.phase1() == 'feasible'
            res, val = sx.optimise(0, 'max')
            assert res == 'optimal'
            okp, c, info = sx.exact_vertex()
            try:
                okd, bound, lamb, y, Nn = sx.exact_dual(0, 'max')
                cert = bool(okp and okd and sx.exact_value(0, c) == bound)
            except Exception:
                cert = False
            if cert or prec >= 8192:
                break
            prec *= 2
        cc = [mpf(int(x.p)) / mpf(int(x.q)) for x in c]
        delta, cc = cc[-1], cc[:-1]
        return cc, delta, (lambda n, c_: -dotc(P.phi_row(n), c_) / sig(P.phi_row(n))), (lambda l, c_: dotc(P.psi_row(l), c_) / sig(P.psi_row(l))), delta / 2
    c, delta, ns, ls = solve_loop(P, build2, verbose=verbose, label='step 2')
    assert delta > 0
    sg = lambda row: mp.fsum(abs(x * y) for x, y in zip(row, c))
    worst = min([-dotc(P.phi_row(n), c) / sg(P.phi_row(n)) for n in range(P.n0, 3001)] + [dotc(P.psi_row(l), c) / sg(P.psi_row(l)) for l in range(1, 1501)])
    digits = max(10, int(-mp.log10(worst)) + extra_digits)
    if verbose:
        print('step 2: delta = %s, smallest slack / (Laguerre term scale) = %s -> rounding to %d digits  [%.0fs]' % (mp.nstr(delta, 5), mp.nstr(worst, 4), digits, time.time() - t0), flush=True)
    d = d1
    a_coef = {cl: [c[P.idx[('m', k)]] + sum(c[P.idx[('t', k, j)]] * vec[cl] for j, vec in enumerate(P.vec[(-1) ** k])) / 2 for k in range(d + 1)] for cl in range(7)}
    a2 = [c[P.off + k] for k in range(d2 + 1)]
    norm = max(abs(v) for cl in range(7) for v in a_coef[cl])
    rep = {'1': {i: 0 for i in range(7)}, '3': {0: 0, 1: 1, 2: 1, 4: 1, 3: 3, 5: 3, 6: 3}, '2': {0: 0, 1: 1, 2: 1, 3: 1, 4: 1, 5: 1, 6: 1},
           '7': {i: i for i in range(7)}, '4': {0: 0, 1: 1, 6: 1, 2: 2, 5: 2, 3: 3, 4: 3}}[fam]
    a_rat = {cl: [G.round_sig(v / norm, digits) for v in a_coef[cl]] for cl in sorted(set(rep.values()))}
    a2_rat = [G.round_sig(v / norm, digits) for v in a2]

    def mono(coefs, alpha):
        co = [Fraction(0)] * len(coefs)
        for k, ak in enumerate(coefs):
            lm = G.lag_mono(k, alpha)
            for j in range(k + 1):
                co[j] += ak * lm[j]
        return co
    cert = {
        'description': 'two-function test-function certificate (class functions at alpha = 1/7 + one radial function at alpha2 in the Poisson formula); see check_cert.py',
        'target': target, 'family': fam + '-class + plain', 'rank': 44, 'h': 22, 'a': T['a'], 'alpha': '1/7', 'degree': d1,
        'n0': T['n0'], 'U7': T['U7'], 'U8': T['U8'] if T['n0'] == 9 else None,
        'lb': {str(k): v for k, v in L.LB.items()},
        'class_of_residue': {str(cl): rep[cl] for cl in range(7)},
        'laguerre': {str(cl): [str(v) for v in a_rat[cl]] for cl in a_rat},
        'laguerre_note': 'p_c(X) = sum_k laguerre[c][k] * L_k^(21)(2X/7);  p2(X) = sum_k plain2.laguerre[k] * L_k^(21)(2 alpha2 X);  X = pi |x|^2',
        'p': {str(cl): [str(v) for v in mono(a_rat[rep[cl]], Fraction(1, 7))] for cl in range(7)},
        'plain2': {'alpha': str(alpha2), 'degree': d2, 'laguerre': [str(v) for v in a2_rat], 'p': [str(v) for v in mono(a2_rat, alpha2)]},
        'lp': {'V_star': mp.nstr(Vstar, 15), 'theta': mp.nstr(theta, 8), 'delta': mp.nstr(delta, 8), 'round_digits': digits, 'slack_scale': 'lag'},
    }
    res = check_cert.check(cert, quiet=not verbose)
    if not res:
        print('CHECK FAILED')
        return None
    cert['N1'], cert['L1'] = res['N1'], res['L1']
    cert['verified'] = {'ratio_iii': res['ratio'], 'rational': res['rational'], 'lhs': res['lhs'], 'rhs': res['rhs'], 'worst_rel_slack_n': res['worst_rel_slack']}
    out = os.path.join(HERE, 'cert_%s_%sclass_d%d_plus_plain_alpha%d_%d_d%d.json' % (target, fam, d1, alpha2.numerator, alpha2.denominator, d2))
    json.dump(cert, open(out, 'w'), indent=1)
    print('written', out, ' [%.0fs]' % (time.time() - t0))
    return cert


if __name__ == '__main__':
    args = sys.argv[1:]
    theta = mpf(args[args.index('--theta') + 1]) if '--theta' in args else None
    xd = int(args[args.index('--xdigits') + 1]) if '--xdigits' in args else 3
    make(args[0], int(args[1]), int(args[2]), Fraction(args[3]), args[4], theta=theta, extra_digits=xd)
