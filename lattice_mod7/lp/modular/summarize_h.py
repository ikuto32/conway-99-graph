"""Tables for the hybrid LP (run_h.py, verify_h.py) -> results/summary_hybrid.txt (plain text).

flags:  V = certified exactly inside run_h.py (exact vertex + exact dual multipliers / exact Farkas multipliers)
            AND independently re-verified by verify_h.py (python integers / Fractions);
        E = exact certification inside run_h.py only;   ? = not certified (floating point only).
Numbers are decimal renderings (10 significant digits) of the exact rationals stored in results/hybrid/*.json.
"""
import os, json, glob
from fractions import Fraction
import hybrid as hy

HERE = os.path.dirname(os.path.abspath(__file__))
RES = os.path.join(HERE, 'results', 'hybrid')
SYS = ['H', 'Hnolink', 'Hinf0']
AS = list(range(30, 44, 2))


def load(a, s):
    try:
        return json.load(open(os.path.join(RES, '%s_a%d.json' % (s, a))))
    except Exception:
        return None


def parse(s):
    p, q = s.split('/')
    return Fraction(int(p), int(q))


def num(s):
    x = parse(s)
    return str(x.numerator) if x.denominator == 1 else '%.10g' % float(x)


class Book:
    def __init__(self):
        self.ver, self.status, self.lad = {}, {}, {}
        try:
            for r in json.load(open(os.path.join(RES, 'verification_h.json'))):
                k = (r['a'], r['system'])
                self.status[k] = r.get('status_verified')
                for i, x in enumerate(r['optima']):
                    self.ver[k + (i,)] = x['verified'] and x['run_certified']
                for g in ('ladderA', 'ladderL'):
                    if g in r:
                        self.lad[k + (g,)] = r[g]
        except Exception as ex:
            print('no verification_h.json:', ex)

    def flag(self, a, s, i, e):
        if not e.get('certified'):
            return '?'
        return 'V' if self.ver.get((a, s, i)) else 'E'


def find(r, group, name, sense):
    for i, e in enumerate(r.get('optima', [])):
        if e['group'] == group and e['name'] == name and e['sense'] == sense:
            return i, e
    return None, None


def cell(B, a, s, r, group, name, sense):
    i, e = find(r, group, name, sense)
    if e is None:
        return '-'
    if e['lp_status'] != 'optimal':
        return e['lp_status'] + '?'
    if 'value' not in e:
        return '%.10g?' % e['float']
    return num(e['value']) + B.flag(a, s, i, e)


def rng(B, a, s, r, name):
    return '[%s, %s]' % (cell(B, a, s, r, 'H2', name, 'min'), cell(B, a, s, r, 'H2', name, 'max'))


def farkas_description(r):
    out = []
    cert = [(c[0], c[1], c[2], parse(c[3])) for c in r['farkas']]
    used = [c for c in cert if c[3] != 0]
    eqs = [c for c in used if c[2] == 'eq']
    ges = [c for c in used if c[2] == 'ge']
    out.append('    %d equalities (free sign) and %d inequalities (multiplier > 0, sum normalised to 1);  sum mu*rhs = %.6e > 0'
               % (len(eqs), len(ges), float(parse(r['farkas_value']))))
    ek = {}
    for terms, rhs, typ, mu in eqs:
        k = ' '.join(('+' if t[0] > 0 else '-') + hy.NAME[t[1]] for t in terms)
        ek.setdefault(k, []).append(max(t[2] for t in terms))
    out.append('    equalities by type (count, largest index): ' + '; '.join('%s = const: %d (<= %d)' % (k, len(v), max(v)) for k, v in sorted(ek.items())))
    kinds, mx = {}, {}
    for terms, rhs, typ, mu in ges:
        if len(terms) == 1 and terms[0][0] == -1:
            k = 'U7 (-A[7] >= -14058), multiplier %.6e' % float(mu)
        elif len(terms) == 1:
            k = '%s[.] >= %s' % (hy.NAME[terms[0][1]], 'known lower bound (> 0)' if rhs else '0')
        else:
            k = 'relation ' + ' '.join(('+' if t[0] > 0 else '-') + hy.NAME[t[1]] for t in terms) + ' >= 0'
        kinds.setdefault(k, []).append((terms, rhs))
    for k in sorted(kinds):
        per = {}
        for terms, rhs in kinds[k]:
            for coef, kind, idx in terms:
                per[kind] = max(per.get(kind, 0), idx)
        out.append('      %4d x %-46s largest indices: %s' % (len(kinds[k]), k, ', '.join('%s[%d]' % (hy.NAME[q], per[q]) for q in hy.NAME if q in per)))
    for terms, rhs, typ, mu in used:
        for coef, kind, idx in terms:
            mx[kind] = max(mx.get(kind, 0), idx)
    out.append('    largest indices over the whole certificate: ' + ', '.join('%s[%d]' % (hy.NAME[q], mx[q]) for q in hy.NAME if q in mx))
    return out


def reference_15():
    """the coordinator's 15-dimensional LP (../level7/lam_a*_u7.json): floats as stored there (not recomputed here)"""
    out = []
    for a in AS:
        try:
            r = json.load(open(os.path.join(HERE, '..', 'level7', 'lam_a%d_u7.json' % a)))
        except Exception:
            continue
        if r['status'] != 'feasible':
            out.append('%3d | %s' % (a, r['status'].upper()))
            continue
        s = '%3d | feasible' % a
        for name in ('A[7]', 'A[8]', 'A[9]'):
            e = r.get('ranges', {}).get(name)
            if e:
                s += ' | %s in [%.8g, %.8g]' % (name, e['min']['float'], e['max']['float'])
        out.append(s)
    return out


def reference_extra():
    """E-A results of the 172-dimensional systems full/extra + U7 (results/U7, run2.py / verify2.py)"""
    out = []
    ver = {}
    try:
        for r in json.load(open(os.path.join(HERE, 'results', 'U7', 'verification2.json'))):
            if not r['file'].endswith('_U7.json'):
                continue
            ver[(r['a'], r['variant'], 'status')] = r.get('status_verified')
            for i, x in enumerate(r['optima']):
                ver[(r['a'], r['variant'], i)] = x['verified'] and x['run2_certified']
    except Exception:
        pass
    for v in ('inf0', 'full', 'extra'):
        for a in AS:
            try:
                r = json.load(open(os.path.join(HERE, 'results', 'U7', 'K_a%d_%s_U7.json' % (a, v))))
            except Exception:
                continue
            if 'status' not in r:
                continue
            sf = ('V' if ver.get((a, v, 'status')) else 'E') if r.get('certified') else '?'
            if r['status'] == 'infeasible':
                out.append('%3d | %-5s | INFEASIBLE %s' % (a, v, sf))
                continue

            def c(name, sense):
                for i, e in enumerate(r['optima']):
                    if e['group'] == 'EA' and e['name'] == name and e['sense'] == sense:
                        if 'value' not in e:
                            return e['lp_status'] + '?'
                        return num(e['value']) + (('V' if ver.get((a, v, i)) else 'E') if e.get('certified') else '?')
                return '-'
            s = '%3d | %-5s | feasible %s | A[7] in [%s, %s] | A[8] in [%s, %s] | min A[8]+A[9] = %s | min A[8]+A[9]+A[10] = %s' % (
                a, v, sf, c('A[7]', 'min'), c('A[7]', 'max'), c('A[8]', 'min'), c('A[8]', 'max'), c('A[8]+A[9]', 'min'), c('A[8]+A[9]+A[10]', 'min'))
            if v != 'inf0':
                s += ' | C7[1] in [%s, %s] | C7[2] in [%s, %s]' % (c('C7[1]', 'min'), c('C7[1]', 'max'), c('C7[2]', 'min'), c('C7[2]', 'max'))
            out.append(s)
    return out


def reference_ladders():
    ver = {}
    try:
        for r in json.load(open(os.path.join(HERE, 'results', 'U7', 'verification2.json'))):
            ver[r['file']] = r
    except Exception:
        pass
    out = ['%3s | %-30s | %-30s' % ('a', 'inf0 + U7', 'extra + U7')]
    for a in AS:
        cells = []
        for v, suffix in (('inf0', 'U7'), ('extra', 'U7ladder')):
            name = 'K_a%d_%s_%s.json' % (a, v, suffix)
            try:
                r = json.load(open(os.path.join(HERE, 'results', 'U7', name)))
            except Exception:
                r = None
            if r is None and v == 'extra':
                try:
                    r0 = json.load(open(os.path.join(HERE, 'results', 'U7', 'K_a%d_extra_U7.json' % a)))
                    cells.append('(system infeasible)' if r0.get('status') == 'infeasible' else '(not computed)')
                except Exception:
                    cells.append('(not computed)')
                continue
            if r is None or 'ladderA' not in r or r['ladderA']['m'] is None:
                cells.append('(not finished)')
                continue
            m = r['ladderA']['m']
            es = [e for e in r['optima'] if e['group'] == 'ladderA']
            vl = ver.get(name, {}).get('ladderA', {})
            f = 'V' if (vl.get('complete') and vl.get('index') == m) else ('E' if all(e.get('certified') for e in es) else '?')
            cells.append('%d %s (v = %s)' % (m, f, num(es[-1]['value'])))
        out.append('%3d | %-30s | %-30s' % (a, *cells))
    return out


def main():
    B = Book()
    R = {(a, s): load(a, s) for a in AS for s in SYS}
    L = []
    L.append('HYBRID LP:  theta_K in M_22(Gamma_0(63)) (c in Q^172)  +  theta_Lambda in M_22(Gamma_0(7)) (d in Q^15),  Lambda = K_3\',  det K = 9*7^a')
    L.append('systems (see hybrid.py):')
    L.append('  H       = `extra` system for K + U7 (A[7] <= 14058) + Lambda-block of lam_lp.py (positivity, known lower bounds, inclusions)')
    L.append('            + linking equalities C9[9n] = A_Lam[n] (n <= 49), B[9l] = B_Lam[l] (l <= 63) + A_Lam[n] = A[n] (n <= 10)')
    L.append('  Hnolink = H without the linking equalities      (K and Lambda coupled only by A_Lam[n] = A[n], n <= 10)')
    L.append('  Hinf0   = H with the K-part reduced to `inf0`   (no C7/C9 rows of the K-system; linking equalities kept)')
    L.append('flags: V = exact certificate in run_h.py + independent re-verification by verify_h.py;  E = exact in run_h.py only;  ? = not certified')
    L.append('')
    L.append('H0  validation of the linking equalities on explicit lattices (sanity_hybrid.py, log sanity_hybrid.log; all exact)')
    try:
        lg = open(os.path.join(HERE, 'sanity_hybrid.log'), encoding='utf-8', errors='replace').read().splitlines()
        nx = sum(1 for x in lg if x.startswith('X = '))
        nok = sum(1 for x in lg if x.startswith('X = ') and x.count('True') == 2 and '0 eq / 0 ineq violated; Hinf0' in x and ', 0 / 0 violated' in x)
        L.append('    %d test lattices X = c_i + b1^k + E8^m (i = 1,2,3; m = 0..5; k = 21 - 4m; a_X = k + 1), overlattice X_3 = b1^(k+1) + E8^m:' % nx)
        L.append('    C9_X[9n] = [q^n] theta_b^(k+1) E4^m (n <= 49), B_X[9l] = S-row of lam.py (l <= 63), and all rows of the unpruned')
        L.append('    systems H / Hinf0 built for the target X hold at (c_X, d_X):  %d of %d lattices pass' % (nok, nx))
        for x in lg:
            if x.startswith('control:') or x.startswith('information:') or x.startswith('[LP]'):
                L.append('    ' + x)
    except Exception as ex:
        L.append('    (sanity_hybrid.log not found: %s)' % ex)
    L.append('')
    L.append('H1  status')
    L.append('%3s | %-20s | %-20s | %-20s' % ('a', 'H', 'Hnolink', 'Hinf0'))
    for a in AS:
        cells = []
        for s in SYS:
            r = R[(a, s)]
            if r is None or 'status' not in r:
                cells.append('(not run / running)')
                continue
            f = ('V' if B.status.get((a, s)) else 'E') if r.get('certified') else '?'
            cells.append('%s %s' % (r['status'].upper() if r['status'] == 'infeasible' else r['status'], f))
        L.append('%3d | %-20s | %-20s | %-20s' % (a, *cells))
    r0 = next((r for r in R.values() if r), None)
    if r0:
        for s_ in SYS:
            rr = next((r for (a, s2), r in R.items() if r and s2 == s_ and 'eq_rank' in r), None)
            if rr:
                L.append('    system %-7s: %d equalities of exact rank %d (consistent), 187 variables, %d inequalities after pruning' % (s_, rr['n_eq_all'], rr['eq_rank'], rr['n_ineq']))
    L.append('')
    for a in AS:
        for s in SYS:
            r = R[(a, s)]
            if r and r.get('status') == 'infeasible' and 'farkas' in r:
                L.append('Farkas certificate, a = %d, system %s  (results/hybrid/%s_a%d.json, key "farkas")' % (a, s, s, a))
                L += farkas_description(r)
                L.append('')
    L.append('H2  exact minima / maxima')
    for s in SYS:
        L.append('system %s' % s)
        L.append('%3s | %-30s | %-32s | %-28s | %-28s | %-18s | %-18s' % ('a', 'A[7] [min,max]', 'A[8] [min,max]', 'A[9] [min,max]', 'A[10] [min,max]',
                                                                        'min A[8]+A[9]', 'min A[8]+A[9]+A[10]'))
        for a in AS:
            r = R[(a, s)]
            if r is None or 'status' not in r:
                continue
            if r['status'] != 'feasible':
                L.append('%3d | (system infeasible)' % a)
                continue
            L.append('%3d | %-30s | %-32s | %-28s | %-28s | %-18s | %-18s' % (
                a, rng(B, a, s, r, 'A[7]'), rng(B, a, s, r, 'A[8]'), rng(B, a, s, r, 'A[9]'), rng(B, a, s, r, 'A[10]'),
                cell(B, a, s, r, 'H2', 'A[8]+A[9]', 'min'), cell(B, a, s, r, 'H2', 'A[8]+A[9]+A[10]', 'min')))
        L.append('')
    L.append('H3  ladders in the systems H and Hinf0   (S = system)')
    L.append('    m_K(a)   = largest m such that {S + A[n] = 0 for 7 <= n < m} is feasible       (min K >= 2m not excluded by S)')
    L.append('    m_Lam(a) = largest m such that {S + A_Lam[n] = 0 for 7 <= n < m} is feasible   (min Lambda >= 2m not excluded by S)')
    L.append('    both sides certified: exact vertex with the zeros, and exact dual multipliers for  min A[m] = v > 0  on that set;')
    L.append('    ">= 31": the ladder was only run up to index 30 (all minima 0 up to there)')
    L.append('%3s | %-6s | %-34s | %-34s' % ('a', 'system', 'm_K  (v = min A[m_K])', 'm_Lam  (v = min A_Lam[m_Lam])'))
    for a in AS:
        for s in ('H', 'Hinf0'):
            r = R[(a, s)]
            if r is None or r.get('status') != 'feasible':
                L.append('%3d | %-6s | %s' % (a, s, '(system infeasible)' if r and r.get('status') == 'infeasible' else '(not run / running)'))
                continue
            cells = []
            for g in ('ladderA', 'ladderL'):
                if g not in r:
                    cells.append('(not finished)')
                    continue
                m = r[g]['m']
                if m is None:
                    cells.append('not determined ?')
                    continue
                la = [(i, e) for i, e in enumerate(r['optima']) if e['group'] == 'ladderA']
                if g == 'ladderL' and not r[g].get('same_as_ladderA'):
                    es = la[:hy.NC3 - 6] + [(i, e) for i, e in enumerate(r['optima']) if e['group'] == 'ladderL']
                else:
                    es = la
                allv = all(B.flag(a, s, i, e) == 'V' for i, e in es)
                alle = all(e.get('certified') for i, e in es)
                vl = B.lad.get((a, s, g), {})
                if r[g]['overflow']:
                    ok = allv and vl.get('zeros_verified_below') == m and not vl.get('broken')
                    cells.append('>= %d %s' % (m, 'V' if ok else 'E' if alle else '?'))
                    continue
                ok = allv and vl.get('complete') and vl.get('index') == m
                cells.append('%d %s (v = %s)' % (m, 'V' if ok else 'E' if alle else '?', num(es[-1][1]['value'])))
            L.append('%3d | %-6s | %-34s | %-34s' % (a, s, *cells))
    L.append('')
    L.append('reference 1: the 15-dimensional LP for Lambda alone (coordinator, ../level7; numbers as quoted in the task, not recomputed here;')
    L.append('             the files ../level7/lam_a*_u7.json were being rewritten with other options while this ran, so they are not read):')
    L.append('             with U7: a = 30 infeasible;  a = 32: A[7] >= 675, A[8] >= 554516.')
    L.append('')
    L.append('reference 2: 172-dimensional systems + U7 without Lambda (E-A; results/U7, flags from run2.py / verify2.py)')
    L += reference_extra()
    L.append('')
    L.append('reference 3: ladder m_K in the 172-dimensional systems + U7 without Lambda (results/U7; inf0: complete runs, extra: ladder-only runs)')
    L.append('             cell: m (v = min A[m] subject to A[n] = 0, 7 <= n < m)')
    L += reference_ladders()
    L.append('')
    nopt = sum(len(r.get('optima', [])) for r in R.values() if r)
    ncert = sum(1 for r in R.values() if r for e in r.get('optima', []) if e.get('certified'))
    nver = sum(1 for x in B.ver.values() if x)
    unfinished = ['%s a=%d' % (s, a) for (a, s), r in R.items() if r is None or not r.get('done')]
    L.append('bookkeeping (hybrid): %d optima computed, %d certified exactly in run_h.py, %d re-verified by verify_h.py' % (nopt, ncert, nver))
    L.append('hybrid jobs not complete: %s' % (', '.join(unfinished) if unfinished else 'none'))
    txt = '\n'.join(L)
    print(txt)
    open(os.path.join(HERE, 'results', 'summary_hybrid.txt'), 'w').write(txt + '\n')


if __name__ == '__main__':
    main()
