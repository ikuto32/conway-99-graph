"""Tables for the follow-up experiments (run2.py, verify2.py)  ->  results/summary2.txt  (plain text).

A value is printed with the flag
   V  if run2.py certified it exactly (exact primal vertex + exact dual multipliers, equal values) AND
      verify2.py re-verified it independently (python integers);
   E  if only the exact certification inside run2.py is available (verify2.py not run / failed);
   ?  if it is NOT certified (floating point only).
All numbers are decimal renderings of exact rationals stored in results/U7/*.json.
"""
import os, json, glob
from fractions import Fraction
import problem as pb

HERE = os.path.dirname(os.path.abspath(__file__))
RES = os.path.join(HERE, 'results', 'U7')
VAR = ['inf0', 'full', 'extra']
AS = list(range(30, 44, 2))
KN = {'A': 'A', 'B': 'B', '7': 'C7', '9': 'C9'}


def load(a, v, suffix='U7'):
    name = 'K_a%d_%s_%s.json' % (a, v, suffix)
    try:
        r = json.load(open(os.path.join(RES, name)))
        r['_file'] = name
        return r
    except Exception:
        return None


def parse(s):
    p, q = s.split('/')
    return Fraction(int(p), int(q))


def num(s):
    x = parse(s)
    if x.denominator == 1:
        return str(x.numerator)
    return '%.10g' % float(x)


class Book:
    def __init__(self):
        self.ver = {}
        self.status = {}
        self.lad = {}
        try:
            for r in json.load(open(os.path.join(RES, 'verification2.json'))):
                k = (r['file'],)
                self.status[r['file']] = r.get('status_verified')
                for i, x in enumerate(r['optima']):
                    self.ver[k + (i,)] = x['verified'] and x['run2_certified']
                for g in ('ladderA', 'ladderC7'):
                    if g in r:
                        self.lad[k + (g,)] = r[g]
        except Exception as ex:
            print('no verification2.json:', ex)

    def flag(self, r, i, e):
        if not e.get('certified'):
            return '?'
        return 'V' if self.ver.get((r['_file'], i)) else 'E'


def find(r, group, name, sense):
    for i, e in enumerate(r.get('optima', [])):
        if e['group'] == group and e['name'] == name and e['sense'] == sense:
            return i, e
    return None, None


def cell(B, a, v, r, group, name, sense):
    i, e = find(r, group, name, sense)
    if e is None:
        return '-'
    if e['lp_status'] != 'optimal':
        return e['lp_status'] + '?'
    if 'value' not in e:
        return '%.10g?' % e['float']
    return num(e['value']) + B.flag(r, i, e)


def rng(B, a, v, r, name):
    return '[%s, %s]' % (cell(B, a, v, r, 'EA', name, 'min'), cell(B, a, v, r, 'EA', name, 'max'))


def farkas_description(r):
    """support statistics of a stored Farkas certificate"""
    out = []
    cert = [(c[0], c[1], c[2], parse(c[3])) for c in r['farkas']]
    used = [c for c in cert if c[3] != 0]
    eqs = [c for c in used if c[2] == 'eq']
    ges = [c for c in used if c[2] == 'ge']
    tot = sum(c[3] for c in ges)
    out.append('    multipliers: %d equalities (free sign), %d inequalities (multiplier > 0); normalisation: sum of the inequality multipliers = %s'
               % (len(eqs), len(ges), num('%d/%d' % (tot.numerator, tot.denominator))))
    out.append('    sum mu*rhs = %.6e > 0   (exact value in the JSON: farkas_value)' % float(parse(r['farkas_value'])))
    out.append('    equalities used: ' + ', '.join(pb.spec_label((c[0], c[1], c[2])) for c in eqs))
    kinds, mx = {}, {}
    for terms, rhs, typ, mu in ges:
        if len(terms) == 1 and terms[0][0] == -1:
            k = 'U7 (-A[7] >= -14058), multiplier %.6e' % float(mu)
        elif len(terms) == 1:
            k = '%s[.] >= %s' % (KN[terms[0][1]], 'known lower bound (> 0)' if rhs else '0')
        else:
            k = 'relation ' + ' '.join(('+' if t[0] > 0 else '-') + KN[t[1]] for t in terms) + ' >= 0'
        kinds.setdefault(k, []).append((terms, rhs))
        for coef, kind, idx in terms:
            mx[kind] = max(mx.get(kind, 0), idx)
    for k in sorted(kinds):
        rows = kinds[k]
        per = {}
        for terms, rhs in rows:
            for coef, kind, idx in terms:
                per[kind] = max(per.get(kind, 0), idx)
        out.append('      %4d x %-44s largest indices: %s' % (len(rows), k, ', '.join('%s[%d]' % (KN[q], per[q]) for q in 'AB79' if q in per)))
    cnt = {q: 0 for q in 'AB79'}
    for terms, rhs, typ, mu in ges:
        for q in {t[1] for t in terms}:
            cnt[q] += 1
    out.append('    inequality rows involving A: %d, B: %d, C7: %d, C9: %d   (a relation row counts for each kind it involves)'
               % (cnt['A'], cnt['B'], cnt['7'], cnt['9']))
    out.append('    largest indices over the whole certificate: ' + ', '.join('%s[%d]' % (KN[q], mx[q]) for q in 'AB79' if q in mx)
               + '   (A[n]: norm 2n in K; B[j]: norm 2j/63 in K*; C7[l]: norm 2l/7 in K_7\'; C9[l]: norm 2l/9 in K_9\')')
    return out


def main():
    B = Book()
    R = {(a, v): load(a, v) for a in AS for v in VAR}
    L = []
    L.append('FOLLOW-UP EXPERIMENTS: LP for theta_K in M_22(Gamma_0(63)), det K = 9*7^a, with the extra row  U7: A[7] <= 14058')
    L.append('systems: inf0 = cusps oo and 0;  full = four cusps (oo, 0, M7, M9);  extra = full + E1-E3 (see problem.py);  each + U7')
    L.append('truncation as before: A[n] n<=260, B[j] j<=567, C7[l] l<=280, C9[l] l<=441')
    L.append('flags:  V = certified exactly in run2.py (exact vertex + exact dual multipliers / Farkas multipliers) and')
    L.append('            independently re-verified by verify2.py (python integers);  E = exact in run2.py only;  ? = not certified')
    L.append('')
    L.append('E-A (1)  status of the system with U7')
    L.append('%3s | %-22s | %-22s | %-22s' % ('a', 'inf0 + U7', 'full + U7', 'extra + U7'))
    for a in AS:
        cells = []
        for v in VAR:
            r = R[(a, v)]
            if r is None or 'status' not in r:
                cells.append('(not run / running)')
                continue
            f = ('V' if B.status.get(r['_file']) else 'E') if r.get('certified') else '?'
            cells.append('%s %s' % (r['status'].upper() if r['status'] == 'infeasible' else r['status'], f))
        L.append('%3d | %-22s | %-22s | %-22s' % (a, *cells))
    L.append('')
    for v in VAR:
        r = R[(30, v)]
        if r and r.get('status') == 'infeasible':
            L.append('Farkas certificate of infeasibility, a = 30, %s + U7   (file results/U7/K_a30_%s_U7.json, key "farkas")' % (v, v))
            L += farkas_description(r)
            L.append('')
    L.append('E-A (2)  exact minima / maxima over the system with U7')
    L.append('         ("-" = not computed: the range of A[7] was the last step of the jobs and was only reached by the inf0 runs)')
    for v in VAR:
        L.append('variant %s + U7' % v)
        hdr = '%3s | %-16s | %-30s | %-16s | %-18s' % ('a', 'A[7] [min,max]', 'A[8] [min,max]', 'min A[8]+A[9]', 'min A[8]+A[9]+A[10]')
        if v != 'inf0':
            hdr += ' | %-22s | %-26s' % ('C7[1] [min,max]', 'C7[2] [min,max]')
        L.append(hdr)
        for a in AS:
            r = R[(a, v)]
            if r is None or r.get('status') != 'feasible':
                if r is not None and r.get('status') == 'infeasible':
                    L.append('%3d | (system infeasible)' % a)
                continue
            row = '%3d | %-16s | %-30s | %-16s | %-18s' % (a, rng(B, a, v, r, 'A[7]'), rng(B, a, v, r, 'A[8]'),
                                                           cell(B, a, v, r, 'EA', 'A[8]+A[9]', 'min'),
                                                           cell(B, a, v, r, 'EA', 'A[8]+A[9]+A[10]', 'min'))
            if v != 'inf0':
                row += ' | %-22s | %-26s' % (rng(B, a, v, r, 'C7[1]'), rng(B, a, v, r, 'C7[2]'))
            L.append(row)
        L.append('')
    L.append('NOTE: after the change of priorities the jobs full/extra + U7 were stopped after step E-A; E-B is available for inf0')
    L.append('      (complete runs) and for extra (separate ladder-only runs, files K_a*_extra_U7ladder.json); E-C only for inf0; E-D only')
    L.append('      as far as it is contained in E-A (range of C7[1]); the C7-ladder was not computed.')
    L.append('')
    L.append('E-B  ladder:  m(a) = largest m such that  {system + U7 + A[n] = 0 for 7 <= n < m}  (i.e. min K >= 2m) is feasible')
    L.append('     certified on both sides: an exact vertex with A[7..m-1] = 0, and exact dual multipliers showing')
    L.append('     A[m] >= v(a) > 0 on that set (so A[7..m] = 0, i.e. min K >= 2(m+1), is infeasible).   cell:  m  (v = min A[m])')
    L.append('%3s | %-28s | %-28s | %-28s' % ('a', 'inf0', 'full', 'extra'))
    mm = {}
    for a in AS:
        cells = []
        for v in VAR:
            r = R[(a, v)]
            if r is None or r.get('status') != 'feasible':
                cells.append('(infeasible already)' if r and r.get('status') == 'infeasible' else '-')
                continue
            if 'ladderA' not in r:
                rl = load(a, v, 'U7ladder')
                if rl is None or 'ladderA' not in rl:
                    cells.append('(not computed: dropped)')
                    continue
                r = rl
            es = [(i, e) for i, e in enumerate(r['optima']) if e['group'] == 'ladderA']
            m = r['ladderA']['m']
            if m is None or r['ladderA']['overflow']:
                cells.append('not determined ?')
                continue
            allv = all(B.flag(r, i, e) == 'V' for i, e in es)
            alle = all(e.get('certified') for i, e in es)
            vl = B.lad.get((r['_file'], 'ladderA'), {})
            ok = allv and vl.get('complete') and vl.get('index') == m
            if any(e['group'] == 'S' for e in r['optima']):
                mm[(a, v)] = m
            cells.append('%d %s (v = %s)' % (m, 'V' if ok else 'E' if alle else '?', num(es[-1][1]['value'])))
        L.append('%3d | %-28s | %-28s | %-28s' % (a, *cells))
    L.append('')
    L.append('E-C  (a) min S_M,  S_M = A[7] + ... + A[M],  over the system with U7.   For M < m(a): min S_M = 0 (by E-B, all A[n] >= 0).')
    L.append('     (b) min A[M] subject to A[n] = 0 for 7 <= n < M:  0 for M < m(a);  v(a) of table E-B for M = m(a);')
    L.append('         for M = m(a)+1 the constraint set is empty (infeasible).')
    L.append('%3s | %-7s | %-3s | %-24s | %-24s | %-24s' % ('a', 'variant', 'm', 'min S_m', 'min S_{m+1}', 'min A[m] | A[7..m-1]=0'))
    for a in AS:
        for v in VAR:
            r = R[(a, v)]
            if (a, v) not in mm:
                continue
            m = mm[(a, v)]
            c1 = cell(B, a, v, r, 'S', 'S[%d]' % m, 'min') if m >= 8 else cell(B, a, v, r, 'ladderA', 'A[7]', 'min')
            c2 = cell(B, a, v, r, 'S', 'S[%d]' % (m + 1), 'min')
            c3 = cell(B, a, v, r, 'ladderA', 'A[%d]' % m, 'min')
            L.append('%3d | %-7s | %-3d | %-24s | %-24s | %-24s' % (a, v, m, c1, c2, c3))
    L.append('')
    L.append('E-D  C7[l] = number of vectors of norm 2l/7 in K_7\' = K + 9K*.   Range of C7[1] over the system with U7, and')
    L.append('     L(a) = largest L such that  {system + U7 + C7[l] = 0 for 1 <= l < L}  is feasible  (w = min C7[L] on that set > 0)')
    L.append('%3s | %-7s | %-26s | %-30s' % ('a', 'variant', 'C7[1] [min,max]', 'L  (w = min C7[L])'))
    for a in AS:
        for v in ('full', 'extra'):
            r = R[(a, v)]
            if r is None or r.get('status') != 'feasible':
                continue
            es = [(i, e) for i, e in enumerate(r['optima']) if e['group'] == 'ladderC7']
            if 'ladderC7' not in r or not es:
                lc = '(not computed: dropped)'
            else:
                Lc = r['ladderC7']['L']
                if Lc is None:
                    lc = 'not determined ?'
                elif r['ladderC7']['overflow']:
                    lc = '>= %d (not determined further)' % Lc
                else:
                    allv = all(B.flag(r, i, e) == 'V' for i, e in es)
                    alle = all(e.get('certified') for i, e in es)
                    vl = B.lad.get((r['_file'], 'ladderC7'), {})
                    ok = allv and vl.get('complete') and vl.get('index') == Lc
                    lc = '%d %s (w = %s)' % (Lc, 'V' if ok else 'E' if alle else '?', num(es[-1][1]['value']))
            L.append('%3d | %-7s | %-26s | %-30s' % (a, v, rng(B, a, v, r, 'C7[1]'), lc))
    L.append('')
    # bookkeeping
    nopt = sum(len(r.get('optima', [])) for r in R.values() if r)
    ncert = sum(1 for r in R.values() if r for e in r.get('optima', []) if e.get('certified'))
    nver = sum(1 for x in B.ver.values() if x)
    stopped = ['a=%d %s' % k for k, r in R.items() if r is not None and not r.get('done')]
    L.append('bookkeeping (files K_a*_U7.json): %d optima computed, %d certified exactly in run2.py; verify2.py re-verified %d optima in all files' % (nopt, ncert, nver))
    L.append('jobs stopped after E-A (coordinator: E-B..E-D dropped): %s' % (', '.join(stopped) if stopped else 'none'))
    txt = '\n'.join(L)
    print(txt)
    open(os.path.join(HERE, 'results', 'summary2.txt'), 'w').write(txt + '\n')


if __name__ == '__main__':
    main()
