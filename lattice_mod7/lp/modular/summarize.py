"""Collect results/K_a*_*.json (+ verification.json, param_inf0.json) into a plain-text table."""
import os, json, glob

HERE = os.path.dirname(os.path.abspath(__file__))
RES = os.environ.get('RESDIR', os.path.join(HERE, 'results'))
VAR = ['inf0', 'full', 'extra']


def load(a, v):
    try:
        return json.load(open(os.path.join(RES, 'K_a%d_%s.json' % (a, v))))
    except Exception:
        return None


def main():
    ver, ver_any = {}, {}
    try:
        for r in json.load(open(os.path.join(RES, 'verification.json'))):
            own = r['source'].startswith('K_a%d_%s' % (r['a'], r['variant']))
            if own:
                ver[(r['a'], r['variant'])] = r['verified']
            elif r['verified']:
                ver_any[(r['a'], r['variant'])] = (r['status'], r['source'])
    except Exception:
        pass
    vr = {}
    try:
        for r in json.load(open(os.path.join(RES, 'verification_ranges.json'))):
            vr[(r['a'], r['variant'], r['quantity'], r['sense'])] = r['verified']
    except Exception:
        pass
    lines = []
    lines.append('status of the LP (E = certified in exact arithmetic inside run_lp.py, V = re-verified by verify_certs.py)')
    lines.append('  "+V(x)": the certificate or point of variant x was also verified against the system of this variant')
    lines.append('%3s | %-28s | %-40s | %-40s' % ('a', 'inf0 (cusps oo, 0)', 'full (4 cusps)', 'extra (full + E1-E3)'))
    for a in range(16, 44, 2):
        cells = []
        for v in VAR:
            r = load(a, v)
            if r is None:
                if (a, v) in ver_any:
                    st, src = ver_any[(a, v)]
                    cells.append('%s [V: cert. of %s]' % (st.upper() if st == 'infeasible' else st, src.split('_')[2].split('.')[0]))
                else:
                    cells.append('(missing)')
                continue
            flag = ('E' if r.get('certified') else '?') + ('V' if ver.get((a, v)) else '')
            extra = ''
            if r['status'] == 'infeasible':
                extra = ' |supp|=%d' % len(r.get('farkas_support', []))
            if (a, v) in ver_any and ver_any[(a, v)][0] == r['status']:
                extra += ' +V(%s)' % ver_any[(a, v)][1].split('_')[2].split('.')[0]
            cells.append('%s [%s]%s' % (r['status'].upper() if r['status'] == 'infeasible' else r['status'], flag, extra))
        lines.append('%3d | %-28s | %-40s | %-40s' % (a, *cells))
    lines.append('')
    lines.append('ranges [min, max] over the feasible set of the (truncated) constraint system;')
    lines.append('  * = optimum certified inside run_lp.py by an exact primal point and exact dual multipliers,')
    lines.append('  V = additionally re-verified independently by verify_certs.py (A[7], A[8] only), ? = not certified')
    names = ['A[7]', 'A[8]', 'B[1]', 'B[14]', 'C7[1]', 'C7[2]', 'C9[1]']
    for v in VAR:
        lines.append('variant %s' % v)
        lines.append('%3s ' % 'a' + ''.join('| %-31s' % n for n in names))
        for a in range(16, 44, 2):
            r = load(a, v)
            if r is None or r['status'] != 'feasible' or 'ranges' not in r:
                continue
            row = '%3d ' % a
            for n in names:
                e = r['ranges'].get(n)
                if not e or 'min' not in e or 'max' not in e:
                    row += '| %-31s' % ''
                    continue

                def f(x, sense):
                    if x['lp_status'] == 'unbounded':
                        return 'unbdd'
                    s = '%.7g' % x.get('value_float', x['float'])
                    return s + ('*' if x.get('certified') else '?') + ('V' if vr.get((a, v, n, sense)) else '')
                row += '| %-31s' % ('[%s, %s]' % (f(e['min'], 'min'), f(e['max'], 'max')))
            lines.append(row)
        lines.append('')
    try:
        p = json.load(open(os.path.join(RES, 'param_inf0.json')))
        lines.append('parametric inf0 (u = 7^(-a/2) continuous): ' + json.dumps({k: {kk: vv for kk, vv in v.items() if kk != 'u'} for k, v in p.items()}))
    except Exception:
        pass
    txt = '\n'.join(lines)
    print(txt)
    open(os.path.join(RES, 'summary.txt'), 'w').write(txt + '\n')


if __name__ == '__main__':
    main()
