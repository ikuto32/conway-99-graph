"""LP for theta_Lambda, Lambda = K_3' (rank 44, det 7^a, level 7, min >= 14).

Unknown f in M_22(Gamma_0(7)) (15 coordinates).  Constraints:
   A[0] = 1, A[1..6] = 0, A[n] >= 0;  B[0] = 1, B[l] >= lb[l]   (B = 7^(a/2) * (-(f|S)) coefficients)
   optional: A[7] <= U7 (norm-14 vectors of Lambda are those of K: biplane configurations)
   lb[l] = known[18 l]: the vectors P z (z in {0,+-1}^99 of small support) with 3 | sum z lie in Lambda*
           and have norm qf(z)/63 = 2 l/7 with l = qf/18.
Usage: python lam_lp.py a [--u7 U] [--nolb] [--minA m]
"""
import sys, os, json, re
from gmpy2 import mpq
HERE = os.path.dirname(os.path.abspath(__file__))
sys.path.insert(0, os.path.join(HERE, '..', 'modular'))
sys.path.insert(0, os.path.join(HERE, '..'))
import lam, hplp


def known_lb():
    import dual_lp as d
    known = d.known_vectors_K(4)
    for q, c in json.load(open(os.path.join(HERE, '..', 'layer5.json')))['layer5'].items():
        known[int(q)] = known.get(int(q), 0) + c
    return {m // 18: c for m, c in known.items() if m % 18 == 0}


def rows(a, data, piv):
    h = mpq(7) ** (a // 2)
    RA = [[mpq(data[p]['A'][n]) for p in piv] for n in range(lam.N + 1)]
    RB = [[h * data[p]['scale'] * data[p]['B'][l] for p in piv] for l in range(lam.L + 1)]
    return RA, RB


def solve(a, u7=None, lb=None, minA=7, NA=None, LB=None, objs=(), log=None):
    data = solve.data
    piv = solve.piv
    RA, RB = rows(a, data, piv)
    NA = NA or lam.N
    LB = LB or lam.L
    eq = [(RA[0], mpq(1)), (RB[0], mpq(1))] + [(RA[n], mpq(0)) for n in range(1, minA)]
    ge, labels = [], []
    for n in range(minA, NA + 1):
        ge.append((RA[n], mpq(0))); labels.append('A[%d]>=0' % n)
    for l in range(1, LB + 1):
        b = (lb or {}).get(l, 0)
        ge.append((RB[l], mpq(b))); labels.append('B[%d]>=%d' % (l, b))
    if u7 is not None:
        ge.append(([-v for v in RA[7]], mpq(-u7))); labels.append('A[7]<=%d' % u7)
    if solve.incl:
        # Lambda in Lambda*:  B[7n] >= A[n];   7 Lambda* in Lambda:  A[7l] >= B[l]
        for n in range(minA, min(NA, LB // 7) + 1):
            ge.append(([x - y for x, y in zip(RB[7 * n], RA[n])], mpq(0))); labels.append('B[%d]>=A[%d]' % (7 * n, n))
        for l in range(1, min(LB, NA // 7) + 1):
            ge.append(([x - y for x, y in zip(RA[7 * l], RB[l])], mpq(0))); labels.append('A[%d]>=B[%d]' % (7 * l, l))
    for extra in solve.extra:      # (kind, idx, sense, value): e.g. ('A', 8, 'le', 50000)
        kind, idx, sense, val = extra
        row = RA[idx] if kind == 'A' else RB[idx]
        if sense == 'le':
            ge.append(([-v for v in row], mpq(-val))); labels.append('%s[%d]<=%d' % (kind, idx, val))
        else:
            ge.append((list(row), mpq(val))); labels.append('%s[%d]>=%d' % (kind, idx, val))
    obj = []
    for name in objs:
        kind, idx = name[0], int(name[2:-1])
        obj.append((name, RA[idx] if kind == 'A' else RB[idx]))
    sx = hplp.Simplex(eq, ge, obj, prec=1024, log=log)
    st = sx.phase1()
    out = {'a': a, 'status': st}
    if st == 'infeasible':
        Nn = sx.farkas_support()
        ok, lamb, y, value = sx.exact_farkas(Nn)
        out['certified'] = bool(ok)
        out['support'] = [labels[Nn[t]] for t in range(len(Nn)) if y[t] != 0]
        out['farkas'] = {'eq': [str(x) for x in lamb], 'ge': [[labels[Nn[t]], str(y[t])] for t in range(len(Nn)) if y[t] != 0]}
    else:
        ok, c, info = sx.exact_vertex()
        out['certified'] = bool(ok)
        out['ranges'] = {}
        for o, name in enumerate(objs):
            r = {}
            for sense in ('min', 'max'):
                res, val = sx.optimise(o, sense)
                e = {'lp': res, 'float': float(val)}
                if res == 'optimal':
                    okp, c, info = sx.exact_vertex()
                    okd, bound, lamb, y, Nn = sx.exact_dual(o, sense)
                    v = sx.exact_value(o, c)
                    e['certified'] = bool(okp and okd and v == bound)
                r[sense] = e
            out['ranges'][name] = r
    return out


def main():
    args = sys.argv[1:]
    a_list = [int(x) for x in args[0].split(',')]
    u7 = int(args[args.index('--u7') + 1]) if '--u7' in args else None
    minA = int(args[args.index('--minA') + 1]) if '--minA' in args else 7
    lb = None if '--nolb' in args else known_lb()
    objs = args[args.index('--obj') + 1].split(',') if '--obj' in args else ()
    solve.incl = '--incl' in args
    solve.extra = []
    if '--extra' in args:
        for item in args[args.index('--extra') + 1].split(','):
            m = re.match(r'([AB])\[(\d+)\](<=|>=)(\d+)', item)
            solve.extra.append((m.group(1), int(m.group(2)), 'le' if m.group(3) == '<=' else 'ge', int(m.group(4))))
    solve.data = lam.build()
    solve.piv, rank = lam.select(solve.data)
    assert rank == 15
    if lb is not None:
        print('lower bounds B[l]:', {l: lb[l] for l in sorted(lb)[:12]})
    for a in a_list:
        out = solve(a, u7=u7, lb=lb, minA=minA, objs=objs)
        s = 'a=%d: %s certified=%s' % (a, out['status'], out['certified'])
        if out['status'] == 'infeasible':
            s += '  support: ' + ', '.join(out['support'])
        else:
            for name, r in out['ranges'].items():
                s += '  %s in [%.6g%s, %.6g%s]' % (name, r['min']['float'], '*' if r['min'].get('certified') else '?',
                                                  r['max']['float'], '*' if r['max'].get('certified') else '?')
        print(s, flush=True)
        json.dump(out, open(os.path.join(HERE, 'lam_a%d%s%s.json' % (a, '_u7' if u7 is not None else '', '_nolb' if lb is None else '')), 'w'))


if __name__ == '__main__':
    main()
