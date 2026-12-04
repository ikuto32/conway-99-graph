"""Independent exact re-verification of the follow-up results  results/U7/K_a*_*_U7.json  (run2.py).

Independent of the simplex code hplp.py.  Rows are rebuilt from basis.pkl with python Fractions
(class Rows of verify_certs.py); the list of constraints ("specs") is rebuilt, UNPRUNED, with
problem.build_specs, and the row  U7: -A[7] >= -14058  is appended here.

run2.py stores, for every optimum, only the basis (the inequality rows tight at the optimal vertex)
and the rows that are equalities at that step.  Here the vertex c and the multipliers mu are
recomputed by solving two square linear systems with python-flint (used as an untrusted oracle), and
are then CHECKED with python integers only:

  primal:  every equality and inequality of the unpruned base system holds at c, the fixed rows hold
           with equality at c, and  omega.c = value                    (omega = objective row)
  dual:    omega = sum_r mu_r row_r  as vectors in Q^172, where the rows are equalities / fixed rows
           (mu free) or inequalities of the system (mu >= 0 for a minimum, <= 0 for a maximum), and
           sum_r mu_r rhs_r = value.
  =>  value is the exact minimum / maximum of omega over {base system + fixed equalities}.

The set of fixed rows of each step is not taken on trust: for the ladders it must be exactly
{A[n] >= 0 : 7 <= n < M} resp. {C7[i] >= 0 : 1 <= i < l}, for all other optima it must be empty; the
objective row is rebuilt from the NAME of the objective.

  infeasible status: stored multipliers; all rows belong to the unpruned system (+U7), mu >= 0 on
           inequalities, sum mu*row = 0 and sum mu*rhs > 0, all in Fractions.
  feasible status:   vertex of the stored phase-1 basis, checked as above (primal part).

Ladder conclusions derived here (and only from verified entries):
  A-ladder:  entries M = 7..m with minima 0,...,0,v>0   =>   the system with A[n] = 0 (7 <= n < m) is
             feasible (vertex of the last entry) and A[m] >= v > 0 on it, i.e. the system with
             A[n] = 0 (7 <= n < m+1) is infeasible.
Output: results/U7/verification2.json and results/U7/verify2.log
Usage:  python verify2.py [NPROC] [substring filters of file names]
"""
import os, sys, json, glob, re, time
from fractions import Fraction
from math import gcd
import flint
import problem as pb
from verify_certs import Rows, parse, key

HERE = os.path.dirname(os.path.abspath(__file__))
RES = os.path.join(HERE, 'results', 'U7')


def lcm(a, b):
    return a * b // gcd(a, b)


def introw(row):
    """Fractions -> (L, integers) with row = ints / L"""
    L = 1
    for v in row:
        L = lcm(L, v.denominator)
    return L, [int(v * L) for v in row]


def fq(x):
    return flint.fmpq(x.numerator, x.denominator)


def fr(x):
    return Fraction(int(x.p), int(x.q))


def objective_terms(name):
    m = re.fullmatch(r'A\[(\d+)\]', name)
    if m:
        return [(1, 'A', int(m.group(1)))]
    m = re.fullmatch(r'S\[(\d+)\]', name)
    if m:
        return [(1, 'A', n) for n in range(7, int(m.group(1)) + 1)]
    m = re.fullmatch(r'C7\[(\d+)\]', name)
    if m:
        return [(1, '7', int(m.group(1)))]
    if name == 'A[8]+A[9]':
        return [(1, 'A', 8), (1, 'A', 9)]
    if name == 'A[8]+A[9]+A[10]':
        return [(1, 'A', 8), (1, 'A', 9), (1, 'A', 10)]
    raise ValueError(name)


def expected_fixed(group, name):
    if group == 'ladderA':
        M = int(re.fullmatch(r'A\[(\d+)\]', name).group(1))
        return [key([(1, 'A', n)], 0, 'ge') for n in range(7, M)]
    if group == 'ladderC7':
        l = int(re.fullmatch(r'C7\[(\d+)\]', name).group(1))
        return [key([(1, '7', i)], 0, 'ge') for i in range(1, l)]
    return []


class System:
    def __init__(self, a, variant, u7):
        self.R = Rows(a)
        T = pb.target_K(a)
        specs = pb.build_specs(self.R, T, variant, prune=False)
        if u7 is not None:
            specs = specs + [([(-1, 'A', 7)], -int(u7), 'ge')]
        self.specs = [key(t, r, ty) for t, r, ty in specs]
        self.allowed = set(self.specs)
        self.eq = [s for s in self.specs if s[2] == 'eq']
        self.cache = {}
        self.int_all = [self.irow(s) for s in self.specs]

    def row(self, s):
        if s not in self.cache:
            self.cache[s] = self.R.row(s[0])
        return self.cache[s]

    def irow(self, s):
        return introw(self.row(s))

    def point_ok(self, c, fixed):
        """all constraints of the unpruned system hold at c; rows in `fixed` hold with equality."""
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
        if len(rows) != self.R.dim:
            return None
        M = flint.fmpq_mat([[fq(v) for v in self.row(s)] for s in rows])
        rhs = flint.fmpq_mat([[flint.fmpq(s[1])] for s in rows])
        try:
            c = M.solve(rhs)
        except Exception:
            return None
        return [fr(c[i, 0]) for i in range(self.R.dim)]

    def check_optimum(self, e):
        """returns (ok, message) for one entry of 'optima'."""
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
        omega = self.R.row(objective_terms(name))
        value = parse(e['value'])
        c = self.vertex(fixed, basis)
        if c is None:
            return False, 'singular basis'
        if not self.point_ok(c, fixed):
            return False, 'vertex violates the system'
        if sum(w * x for w, x in zip(omega, c) if w) != value:
            return False, 'value mismatch (primal)'
        # dual multipliers
        rows = self.eq + fixed + basis
        nfree = len(self.eq) + len(fixed)
        M = flint.fmpq_mat([[fq(v) for v in self.row(s)] for s in rows]).transpose()
        mu = M.solve(flint.fmpq_mat([[fq(w)] for w in omega]))
        mu = [fr(mu[i, 0]) for i in range(len(rows))]
        for t in range(nfree, len(rows)):
            if (sense == 'min' and mu[t] < 0) or (sense == 'max' and mu[t] > 0):
                return False, 'dual multiplier of the wrong sign'
        # integer check of  omega = sum mu_r row_r :  nu_r = mu_r / L_r,  D = common denominator
        ints = [self.irow(s) for s in rows]
        nu = [m_ / L for m_, (L, ir) in zip(mu, ints)]
        D = 1
        for x in nu:
            D = lcm(D, x.denominator)
        NU = [int(x * D) for x in nu]
        Lo, io = introw(omega)
        for k in range(self.R.dim):
            if sum(NU[r] * ints[r][1][k] for r in range(len(rows)) if NU[r]) * Lo != D * io[k]:
                return False, 'multipliers do not reproduce the objective'
        if sum(m_ * s[1] for m_, s in zip(mu, rows)) != value:
            return False, 'value mismatch (dual)'
        return True, 'primal vertex + dual multipliers OK'

    def check_farkas(self, cert):
        tot = [Fraction(0)] * self.R.dim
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


def verify_file(path):
    t0 = time.time()
    r = json.load(open(path))
    a, variant = r['a'], r['variant']
    S = System(a, variant, r.get('U7'))
    res = {'file': os.path.basename(path), 'a': a, 'variant': variant, 'U7': r.get('U7'), 'status': r.get('status'),
           'n_constraints_unpruned': len(S.specs), 'optima': [], 'run_complete': bool(r.get('done')),
           'steps_done': r.get('steps_done', [])}
    lines = []
    if r.get('status') == 'infeasible':
        ok, msg = S.check_farkas(r['farkas'])
        res['status_verified'] = bool(ok)
        lines.append('a=%2d %-5s INFEASIBLE  independent exact verification: %s (%s)' % (a, variant, 'OK' if ok else 'FAILED', msg))
    elif r.get('status') == 'feasible':
        basis = [key(*s) for s in r['feasible_basis']]
        c = S.vertex([], basis) if all(s in S.allowed for s in basis) else None
        ok = c is not None and S.point_ok(c, [])
        res['status_verified'] = bool(ok)
        lines.append('a=%2d %-5s feasible    independent exact verification: %s (%d constraints checked at the phase-1 vertex)'
                     % (a, variant, 'OK' if ok else 'FAILED', len(S.specs)))
        for e in r['optima']:
            ok, msg = S.check_optimum(e)
            if ok:
                # every verified optimum also re-proves feasibility of {base + its fixed rows}
                pass
            res['optima'].append({'group': e['group'], 'name': e['name'], 'sense': e['sense'], 'value': e.get('value'),
                                  'value_float': e.get('value_float'), 'run2_certified': bool(e.get('certified')),
                                  'verified': bool(ok), 'detail': msg, 'n_fixed': len(e.get('fixed', []))})
            lines.append('a=%2d %-5s [%-8s] %s %-16s = %-22s %s (%s)' % (a, variant, e['group'], e['sense'], e['name'],
                                                                         '%.12g' % e['value_float'] if 'value_float' in e else '-',
                                                                         'OK' if ok else 'FAILED', msg))
        for group, lab, start in (('ladderA', 'A', 7), ('ladderC7', 'C7', 1)):
            es = [x for x in res['optima'] if x['group'] == group]
            if not es:
                continue
            concl = {'complete': False}
            M = start
            good = True
            for x in es:
                if x['name'] != '%s[%d]' % (lab, M) or not x['verified']:
                    good = False
                    break
                v = parse(x['value'])
                if v == 0:
                    M += 1
                    continue
                concl = {'complete': True, 'index': M, 'min_at_index': x['value'], 'min_at_index_float': float(v)}
                break
            if good and not concl['complete']:
                concl = {'complete': False, 'zeros_verified_below': M}
            res[group] = concl
            if concl.get('complete'):
                lines.append('a=%2d %-5s %s: VERIFIED  %s[n] = 0 for %d <= n < %d feasible;  min %s[%d] = %.10g > 0 on that set (so n < %d infeasible)'
                             % (a, variant, group, lab, start, M, lab, M, concl['min_at_index_float'], M + 1))
            else:
                lines.append('a=%2d %-5s %s: incomplete %s' % (a, variant, group, concl))
    res['seconds'] = time.time() - t0
    return res, lines


def main():
    args = sys.argv[1:]
    nproc = int(args.pop(0)) if args and args[0].isdigit() else 8
    files = sorted(glob.glob(os.path.join(RES, 'K_a*_*U7.json')) + glob.glob(os.path.join(RES, 'K_a*_*U7ladder.json')))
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
    json.dump(out, open(os.path.join(RES, 'verification2%s.json' % suffix), 'w'), indent=1)
    open(os.path.join(RES, 'verify2%s.log' % suffix), 'w').write('\n'.join(log) + '\n')
    nopt = sum(len(r['optima']) for r in out)
    nbad = sum(1 for r in out for x in r['optima'] if not x['verified']) + sum(1 for r in out if not r.get('status_verified'))
    print('files %d, optima %d, failures %d' % (len(out), nopt, nbad))


if __name__ == '__main__':
    main()
