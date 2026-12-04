"""Independent exact re-verification of the hybrid results  results/hybrid/<system>_a<a>.json  (run_h.py).

Independent of the simplex code hplp.py and of hybrid.spec_row / gmpy2: all rows are rebuilt here with
python Fractions,
    K-quantities  A[n], B[j], C7[l], C9[l]   from basis.pkl   (class Rows of verify_certs.py),
    A_Lam[n], B_Lam[l]                       from the integer series of ../level7/lam.py (lam.build, lam.select):
                                             A_Lam[n] = sum_p d_p A_p[n],  B_Lam[l] = 7^(a/2) sum_p d_p scale_p B_p[l].
The list of constraints (index patterns only) is rebuilt UNPRUNED with hybrid.build_specs.

What is checked (python integers; python-flint only solves the square systems, as an untrusted oracle):
  infeasible: stored multipliers mu; every row belongs to the unpruned system, mu >= 0 on inequalities,
              sum mu*row = 0 in Q^187 and sum mu*rhs > 0.
  feasible:   the vertex of the stored basis satisfies ALL equalities (also the linearly dependent ones
              that were not handed to the simplex) and all inequalities of the unpruned system.
  optimum:    primal vertex as above (+ fixed rows hold with equality, objective value = stored value);
              dual multipliers reproduce the objective row, have the right sign on inequality rows, and
              sum mu*rhs = value.   =>  value is the exact min / max over {system + fixed equalities}.
  ladders:    the set of fixed rows of every step must be exactly
                 ladderA, objective A[M]     : {A[n] >= 0 : 7 <= n < M}
                 ladderL, objective A_Lam[M] : {A[n] >= 0 : 7 <= n <= 10} + {A_Lam[n] >= 0 : 11 <= n < M}
              (A_Lam[n] = A[n] for n <= 10 are equalities of the system).
Output: results/hybrid/verification_h.json, results/hybrid/verify_h.log
Usage:  python verify_h.py [NPROC] [substring filters]
"""
import os, sys, json, glob, re, time
from fractions import Fraction
from math import gcd
import flint
import problem as pb
import hybrid as hy
from verify_certs import Rows, parse, key

HERE = os.path.dirname(os.path.abspath(__file__))
RES = os.path.join(HERE, 'results', 'hybrid')


def lcm(a, b):
    return a * b // gcd(a, b)


def introw(row):
    L = 1
    for v in row:
        L = lcm(L, v.denominator)
    return L, [int(v * L) for v in row]


def fq(x):
    return flint.fmpq(x.numerator, x.denominator)


def fr(x):
    return Fraction(int(x.p), int(x.q))


def objective_terms(name):
    m = re.fullmatch(r'(A|LA)\[(\d+)\]', name)
    if m:
        return [(1, m.group(1), int(m.group(2)))]
    if name == 'A[8]+A[9]':
        return [(1, 'A', 8), (1, 'A', 9)]
    if name == 'A[8]+A[9]+A[10]':
        return [(1, 'A', 8), (1, 'A', 9), (1, 'A', 10)]
    raise ValueError(name)


def expected_fixed(group, name):
    if group == 'ladderA':
        M = int(re.fullmatch(r'A\[(\d+)\]', name).group(1))
        return [key([(1, 'A', n)], 0, 'ge') for n in range(7, M)]
    if group == 'ladderL':
        M = int(re.fullmatch(r'LA\[(\d+)\]', name).group(1))
        assert M > hy.NC3
        return [key([(1, 'A', n)], 0, 'ge') for n in range(7, hy.NC3 + 1)] + \
               [key([(1, 'LA', n)], 0, 'ge') for n in range(hy.NC3 + 1, M)]
    return []


class HSystem:
    def __init__(self, a, system, eq_independent):
        self.R = Rows(a)
        self.Lm = hy.LamData()
        self.h = Fraction(7) ** (a // 2)
        self.dim = self.R.dim + 15
        T = pb.target_K(a)
        specs = hy.build_specs(self.R, T, self.Lm, system, prune=False)
        self.specs = [key(t, r, ty) for t, r, ty in specs]
        self.allowed = set(self.specs)
        self.eq = [key(*s) for s in eq_independent]
        assert all(s in self.allowed and s[2] == 'eq' for s in self.eq)
        self.qcache, self.cache = {}, {}
        self.int_all = [introw(self.row(s)) for s in self.specs]

    def quantity(self, kind, idx):
        k = (kind, idx)
        if k not in self.qcache:
            if kind == 'LA':
                r = [Fraction(0)] * self.R.dim + [Fraction(self.Lm.data[p]['A'][idx]) for p in self.Lm.piv]
            elif kind == 'LB':
                r = [Fraction(0)] * self.R.dim + \
                    [self.h * Fraction(int(self.Lm.data[p]['scale'].numerator), int(self.Lm.data[p]['scale'].denominator))
                     * self.Lm.data[p]['B'][idx] for p in self.Lm.piv]
            else:
                r = list(self.R.quantity(kind, idx)) + [Fraction(0)] * 15
            self.qcache[k] = r
        return self.qcache[k]

    def terms_row(self, terms):
        out = [Fraction(0)] * self.dim
        for coef, kind, idx in terms:
            out = [o + coef * v for o, v in zip(out, self.quantity(kind, idx))]
        return out

    def row(self, s):
        if s not in self.cache:
            self.cache[s] = self.terms_row(s[0])
        return self.cache[s]

    def point_ok(self, c, fixed):
        den = 1
        for x in c:
            den = lcm(den, x.denominator)
        C = [int(x * den) for x in c]
        fixed = set(fixed)
        bad = 0
        for s, (L, ir) in zip(self.specs, self.int_all):
            lhs = sum(v * ci for v, ci in zip(ir, C) if v)
            rr = s[1] * L * den
            if s in fixed or s[2] == 'eq':
                bad += lhs != rr
            else:
                bad += lhs < rr
        return bad == 0

    def vertex(self, fixed, basis):
        rows = self.eq + list(fixed) + list(basis)
        if len(rows) != self.dim:
            return None
        M = flint.fmpq_mat([[fq(v) for v in self.row(s)] for s in rows])
        rhs = flint.fmpq_mat([[flint.fmpq(s[1])] for s in rows])
        try:
            c = M.solve(rhs)
        except Exception:
            return None
        return [fr(c[i, 0]) for i in range(self.dim)]

    def check_optimum(self, e):
        name, sense, group = e['name'], e['sense'], e['group']
        if e.get('lp_status') != 'optimal' or 'basis' not in e:
            return False, 'no optimum stored'
        fixed = [key(*s) for s in e['fixed']]
        if fixed != expected_fixed(group, name):
            return False, 'unexpected set of fixed rows'
        basis = [key(*s) for s in e['basis']]
        if any(s not in self.allowed or s[2] != 'ge' for s in basis + fixed):
            return False, 'basis row not in the system'
        if len(set(basis + fixed)) != len(basis) + len(fixed):
            return False, 'repeated rows'
        omega = self.terms_row(objective_terms(name))
        value = parse(e['value'])
        c = self.vertex(fixed, basis)
        if c is None:
            return False, 'singular basis'
        if not self.point_ok(c, fixed):
            return False, 'vertex violates the system'
        if sum(w * x for w, x in zip(omega, c) if w) != value:
            return False, 'value mismatch (primal)'
        rows = self.eq + fixed + basis
        nfree = len(self.eq) + len(fixed)
        M = flint.fmpq_mat([[fq(v) for v in self.row(s)] for s in rows]).transpose()
        mu = M.solve(flint.fmpq_mat([[fq(w)] for w in omega]))
        mu = [fr(mu[i, 0]) for i in range(len(rows))]
        for t in range(nfree, len(rows)):
            if (sense == 'min' and mu[t] < 0) or (sense == 'max' and mu[t] > 0):
                return False, 'dual multiplier of the wrong sign'
        ints = [introw(self.row(s)) for s in rows]
        nu = [m_ / L for m_, (L, ir) in zip(mu, ints)]
        D = 1
        for x in nu:
            D = lcm(D, x.denominator)
        NU = [int(x * D) for x in nu]
        Lo, io = introw(omega)
        for k in range(self.dim):
            if sum(NU[r] * ints[r][1][k] for r in range(len(rows)) if NU[r]) * Lo != D * io[k]:
                return False, 'multipliers do not reproduce the objective'
        if sum(m_ * s[1] for m_, s in zip(mu, rows)) != value:
            return False, 'value mismatch (dual)'
        return True, 'primal vertex + dual multipliers OK'

    def check_farkas(self, cert):
        tot = [Fraction(0)] * self.dim
        val = Fraction(0)
        n = 0
        for terms, rhs, typ, mu in cert:
            mu = parse(mu)
            s = key(terms, rhs, typ)
            if s not in self.allowed:
                return False, 'certificate uses a row that is not in the system'
            if typ == 'ge' and mu < 0:
                return False, 'negative multiplier'
            if mu == 0:
                continue
            n += typ == 'ge'
            tot = [t + mu * v for t, v in zip(tot, self.row(s))]
            val += mu * rhs
        ok = all(t == 0 for t in tot) and val > 0
        return ok, 'Farkas: %d inequalities with positive multiplier, sum mu*rhs = %.6g > 0' % (n, float(val))


def ladder_conclusion(entries, lab, start):
    """entries: verified-result dicts of consecutive ladder stages starting at index `start`."""
    M = start
    for x in entries:
        if x['name'] != '%s[%d]' % (lab, M) or not x['verified']:
            return {'complete': False, 'zeros_verified_below': M, 'broken': True}
        v = parse(x['value'])
        if v != 0:
            return {'complete': True, 'index': M, 'min_at_index': x['value'], 'min_at_index_float': float(v)}
        M += 1
    return {'complete': False, 'zeros_verified_below': M}


def verify_file(path):
    t0 = time.time()
    r = json.load(open(path))
    a, system = r['a'], r['system']
    res = {'file': os.path.basename(path), 'a': a, 'system': system, 'status': r.get('status'), 'optima': [],
           'run_complete': bool(r.get('done')), 'steps_done': r.get('steps_done', [])}
    lines = []
    if r.get('reason') == 'equalities':
        res['status_verified'] = False
        lines.append('a=%2d %-7s equalities inconsistent: not re-verified here' % (a, system))
        return res, lines
    S = HSystem(a, system, r['eq_independent'])
    res['n_constraints_unpruned'] = len(S.specs)
    if r.get('status') == 'infeasible':
        ok, msg = S.check_farkas(r['farkas'])
        res['status_verified'] = bool(ok)
        lines.append('a=%2d %-7s INFEASIBLE  independent exact verification: %s (%s)' % (a, system, 'OK' if ok else 'FAILED', msg))
    elif r.get('status') == 'feasible':
        basis = [key(*s) for s in r['feasible_basis']]
        c = S.vertex([], basis) if all(s in S.allowed for s in basis) else None
        ok = c is not None and S.point_ok(c, [])
        res['status_verified'] = bool(ok)
        lines.append('a=%2d %-7s feasible    independent exact verification: %s (%d constraints checked at the phase-1 vertex)'
                     % (a, system, 'OK' if ok else 'FAILED', len(S.specs)))
        for e in r['optima']:
            ok, msg = S.check_optimum(e)
            res['optima'].append({'group': e['group'], 'name': e['name'], 'sense': e['sense'], 'value': e.get('value'),
                                  'value_float': e.get('value_float'), 'run_certified': bool(e.get('certified')),
                                  'verified': bool(ok), 'detail': msg, 'n_fixed': len(e.get('fixed', []))})
            lines.append('a=%2d %-7s [%-7s] %s %-16s = %-22s %s (%s)' % (a, system, e['group'], e['sense'], e['name'],
                                                                         '%.12g' % e['value_float'] if 'value_float' in e else '-',
                                                                         'OK' if ok else 'FAILED', msg))
        la = [x for x in res['optima'] if x['group'] == 'ladderA']
        ll = [x for x in res['optima'] if x['group'] == 'ladderL']
        if la:
            cA = ladder_conclusion(la, 'A', 7)
            res['ladderA'] = cA
            if cA.get('complete'):
                M = cA['index']
                lines.append('a=%2d %-7s ladderA: VERIFIED  A[n] = 0 for 7 <= n < %d feasible;  min A[%d] = %.10g > 0 on that set (n < %d infeasible)'
                             % (a, system, M, M, cA['min_at_index_float'], M + 1))
                if M <= hy.NC3:
                    res['ladderL'] = dict(cA, same_as_ladderA=True)
                    lines.append('a=%2d %-7s ladderL: identical to ladderA (A_Lam[n] = A[n] for n <= %d): m_Lam = %d' % (a, system, hy.NC3, M))
            else:
                lines.append('a=%2d %-7s ladderA: incomplete %s' % (a, system, cA))
            common_ok = len(la) >= hy.NC3 - 6 and all(x['verified'] and parse(x['value']) == 0 for x in la[:hy.NC3 - 6])
            if ll and common_ok:
                cL = ladder_conclusion(ll, 'LA', hy.NC3 + 1)
                res['ladderL'] = cL
                if cL.get('complete'):
                    M = cL['index']
                    lines.append('a=%2d %-7s ladderL: VERIFIED  A_Lam[n] = 0 for 7 <= n < %d feasible;  min A_Lam[%d] = %.10g > 0 on that set (n < %d infeasible)'
                                 % (a, system, M, M, cL['min_at_index_float'], M + 1))
                else:
                    lines.append('a=%2d %-7s ladderL: incomplete %s' % (a, system, cL))
    res['seconds'] = time.time() - t0
    return res, lines


def main():
    args = sys.argv[1:]
    nproc = int(args.pop(0)) if args and args[0].isdigit() else 8
    files = sorted(glob.glob(os.path.join(RES, 'H*_a*.json')))
    if args:
        files = [f for f in files if any(s in os.path.basename(f) for s in args)]
    from multiprocessing import Pool
    out, log = [], []
    with Pool(min(nproc, max(1, len(files)))) as pool:
        for res, lines in pool.imap(verify_file, files):
            out.append(res)
            log += lines
            print('\n'.join(lines), flush=True)
    suffix = '' if not args else '_partial'
    json.dump(out, open(os.path.join(RES, 'verification_h%s.json' % suffix), 'w'), indent=1)
    open(os.path.join(RES, 'verify_h%s.log' % suffix), 'w').write('\n'.join(log) + '\n')
    nopt = sum(len(r['optima']) for r in out)
    nbad = sum(1 for r in out for x in r['optima'] if not x['verified']) + sum(1 for r in out if not r.get('status_verified'))
    print('files %d, optima %d, failures %d' % (len(out), nopt, nbad))


if __name__ == '__main__':
    main()
