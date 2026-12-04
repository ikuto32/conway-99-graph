"""Independent exact re-verification of all LP results in results/K_a*_*.json.

Independent of the simplex code (hplp.py) and of gmpy2/flint: only python ints / Fractions.
Rows are rebuilt directly from basis.pkl:

   A[n]  -> ( A_i[n] )_i
   B[j]  -> ( sD * B_i[j] / sdet_i )_i,           sD = 3*7^(a/2)
   C7[l] -> ( s7 * e7_i * C7_i[l] / s7_i )_i,     s7 = -7^(a/2)
   C9[l] -> ( s9 * e9_i * C9_i[l] / s3_i )_i,     s9 = 3

The list of constraints of the variant is rebuilt (unpruned) with problem.build_specs, which only
produces index patterns ("specs").

 * infeasible: every spec of the certificate must belong to the (unpruned) system; with multipliers
   mu (any sign for equalities, >= 0 for inequalities):  sum mu*row = 0 (as a vector in Q^172) and
   sum mu*rhs > 0.   =>  no c satisfies the system: EXACT proof of infeasibility.
 * feasible: the stored point c satisfies every equality and inequality of the unpruned system.
 * ranges: for the objectives stored with certificates (A[7], A[8]): the optimal point is checked
   against the unpruned system, and the dual multipliers are checked to reproduce the objective row
   and the optimal value (check_ranges).  The other ranges are certified only inside run_lp.py.

Since  inf0 < full < extra  as constraint systems (unpruned), a Farkas certificate found for 'inf0' is
also checked as a certificate for 'full' and 'extra' (membership of its rows in those systems), and a
feasible point found for 'extra' is also checked against 'full' and 'inf0'.
"""
import os, sys, json, pickle, glob
from fractions import Fraction
from math import gcd
import problem as pb

HERE = os.path.dirname(os.path.abspath(__file__))


class Rows:
    def __init__(self, a):
        d = pickle.load(open(os.path.join(HERE, 'basis.pkl'), 'rb'))
        self.b = d['basis']
        self.NA, self.JB, self.L7, self.L9 = d['NA'], d['JB'], d['L7'], d['L9']
        self.dim = len(self.b)
        h = 7 ** (a // 2)
        self.sD, self.s7, self.s9 = 3 * h, -h, 3
        self.cache = {}

    def quantity(self, kind, idx):
        key = (kind, idx)
        if key not in self.cache:
            if kind == 'A':
                r = [Fraction(x['A'][idx]) for x in self.b]
            elif kind == 'B':
                r = [Fraction(self.sD * x['B'][idx], x['sdet']) for x in self.b]
            elif kind == '7':
                r = [Fraction(self.s7 * x['e7'] * x['C7'][idx], x['s7']) for x in self.b]
            elif kind == '9':
                r = [Fraction(self.s9 * x['e9'] * x['C9'][idx], x['s3']) for x in self.b]
            self.cache[key] = r
        return self.cache[key]

    def row(self, terms):
        out = [Fraction(0)] * self.dim
        for coef, kind, idx in terms:
            q = self.quantity(kind, idx)
            out = [o + coef * v for o, v in zip(out, q)]
        return out


def parse(s):
    p, q = s.split('/')
    return Fraction(int(p), int(q))


def key(terms, rhs, typ):
    return (tuple(tuple(t) for t in terms), int(rhs), typ)


def check(path, as_variant=None):
    """verify the certificate / point stored in `path` against the system of `as_variant`
    (default: the variant it was computed for)."""
    r = json.load(open(path))
    a, variant = r['a'], as_variant or r['variant']
    R = Rows(a)
    T = pb.target_K(a)
    specs = pb.build_specs(R, T, variant, prune=False)
    if r['status'] == 'infeasible':
        allowed = {key(t, rhs, ty) for t, rhs, ty in specs}
        tot = [Fraction(0)] * R.dim
        val = Fraction(0)
        for terms, rhs, typ, mu in r['farkas']:
            mu = parse(mu)
            assert key(terms, rhs, typ) in allowed, 'certificate uses a constraint that is not in the system'
            if typ == 'ge':
                assert mu >= 0
            if mu == 0:
                continue
            row = R.row(terms)
            tot = [t + mu * v for t, v in zip(tot, row)]
            val += mu * rhs
        ok = all(t == 0 for t in tot) and val > 0
        return a, variant, 'infeasible', ok, 'Farkas support %d ineq' % sum(1 for x in r['farkas'] if x[2] == 'ge')
    else:
        c = [parse(s) for s in r['vertex']]
        den = 1
        for x in c:
            den = den * x.denominator // gcd(den, x.denominator)
        C = [int(x * den) for x in c]
        bad = 0
        for terms, rhs, typ in specs:
            row = R.row(terms)
            L = 1
            for v in row:
                L = L * v.denominator // gcd(L, v.denominator)
            lhs = sum(int(v * L) * ci for v, ci in zip(row, C) if v)
            rr = rhs * L * den
            if (typ == 'eq' and lhs != rr) or (typ == 'ge' and lhs < rr):
                bad += 1
        return a, variant, 'feasible', bad == 0, '%d constraints checked, %d violated' % (len(specs), bad)


def point_ok(R, specs, c):
    """exact check of all constraints at the rational point c (list of Fractions)."""
    den = 1
    for x in c:
        den = den * x.denominator // gcd(den, x.denominator)
    C = [int(x * den) for x in c]
    bad = 0
    for terms, rhs, typ in specs:
        row = R.row(terms)
        L = 1
        for v in row:
            L = L * v.denominator // gcd(L, v.denominator)
        lhs = sum(int(v * L) * ci for v, ci in zip(row, C) if v)
        rr = rhs * L * den
        if (typ == 'eq' and lhs != rr) or (typ == 'ge' and lhs < rr):
            bad += 1
    return bad == 0


def check_ranges(path):
    """independent exact verification of the stored optima (objectives with certificates):
       primal: the stored point is feasible (unpruned system) and attains `value`;
       dual:   objective row = sum mu*row with mu >= 0 (min) / <= 0 (max) on inequalities, and
               sum mu*rhs = `value`.   =>  `value` is the exact min / max over the feasible set."""
    r = json.load(open(path))
    out = []
    if r.get('status') != 'feasible' or 'ranges' not in r:
        return out
    a, variant = r['a'], r['variant']
    R = Rows(a)
    T = pb.target_K(a)
    specs = pb.build_specs(R, T, variant, prune=False)
    allowed = {key(t, rhs, ty) for t, rhs, ty in specs}
    for name, d in r['ranges'].items():
        for sense, e in d.items():
            if 'dual_cert' not in e:
                continue
            omega = R.row([tuple(t) for t in e['terms']])
            value = parse(e['value'])
            c = [parse(x) for x in e['vertex']]
            okp = point_ok(R, specs, c) and sum(w * x for w, x in zip(omega, c) if w) == value
            tot = [Fraction(0)] * R.dim
            bound = Fraction(0)
            okd = True
            for terms, rhs, typ, mu in e['dual_cert']:
                mu = parse(mu)
                okd = okd and key(terms, rhs, typ) in allowed
                if typ == 'ge':
                    okd = okd and (mu >= 0 if sense == 'min' else mu <= 0)
                if mu == 0:
                    continue
                row = R.row(terms)
                tot = [t + mu * v for t, v in zip(tot, row)]
                bound += mu * rhs
            okd = okd and tot == omega and bound == value
            out.append((a, variant, name, sense, float(value), okp and okd))
    return out


ORDER = ['inf0', 'full', 'extra']


def main():
    resdir = os.environ.get('RESDIR', os.path.join(HERE, 'results'))      # RESDIR: verify another directory
    files = sorted(glob.glob(os.path.join(resdir, 'K_a*_*.json')))
    if len(sys.argv) > 1:
        files = [f for f in files if any(s in f for s in sys.argv[1:])]
    res = []
    for f in files:
        r = json.load(open(f))
        if 'certified' not in r:
            continue
        own = r['variant']
        if r['status'] == 'infeasible':
            targets = ORDER[ORDER.index(own):]          # certificate also valid for larger systems
        else:
            targets = ORDER[:ORDER.index(own) + 1][::-1]  # point also feasible for smaller systems
        for tv in targets:
            a, variant, st, ok, msg = check(f, tv)
            src = os.path.basename(f)
            print('a=%2d %-6s %-10s independent exact verification: %s  (%s; from %s)'
                  % (a, variant, st, 'OK' if ok else 'FAILED', msg, src), flush=True)
            res.append({'a': a, 'variant': variant, 'status': st, 'verified': bool(ok), 'detail': msg, 'source': src})
    rng = []
    for f in files:
        for a, variant, name, sense, value, ok in check_ranges(f):
            print('a=%2d %-6s %s %-5s = %.10g  independent exact verification (primal point + dual multipliers): %s'
                  % (a, variant, sense, name, value, 'OK' if ok else 'FAILED'), flush=True)
            rng.append({'a': a, 'variant': variant, 'quantity': name, 'sense': sense, 'value': value, 'verified': bool(ok)})
    json.dump(res, open(os.path.join(resdir, 'verification.json'), 'w'), indent=1)
    json.dump(rng, open(os.path.join(resdir, 'verification_ranges.json'), 'w'), indent=1)


if __name__ == '__main__':
    main()
