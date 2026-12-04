"""Describe the supports of stored certificates (which constraints carry them).
Usage: python describe_certs.py [a variant]   (default: Farkas certificates of all infeasible inf0 results,
       and the dual certificates of min/max A[7] for the feasible full results)."""
import os, sys, json, glob
import problem as pb
HERE = os.path.dirname(os.path.abspath(__file__))
RES = os.environ.get('RESDIR', os.path.join(HERE, 'results'))


def describe(cert):
    kinds = {}
    known_rows = []
    for terms, rhs, typ, mu in cert:
        if typ == 'eq':
            continue
        lab = pb.spec_label((terms, rhs, typ))
        if len(terms) == 1:
            k = {'A': 'A[n]>=0', 'B': 'B[j]>=known' if rhs else 'B[j]>=0', '7': 'C7[l]>=0',
                 '9': 'C9[l]>=known' if rhs else 'C9[l]>=0'}[terms[0][1]]
            if rhs:
                known_rows.append(lab)
        else:
            k = 'relation ' + '/'.join({'A': 'A', 'B': 'B', '7': 'C7', '9': 'C9'}[t[1]] for t in terms)
        kinds[k] = kinds.get(k, 0) + 1
    return kinds, known_rows


def main():
    for f in sorted(glob.glob(os.path.join(RES, 'K_a*_*.json'))):
        r = json.load(open(f))
        tag = os.path.basename(f)[:-5]
        if r['status'] == 'infeasible' and 'farkas' in r:
            kinds, known_rows = describe(r['farkas'])
            print('%-16s Farkas support: %s' % (tag, kinds))
            print('                 rows with a known lower bound: %s' % ' '.join(known_rows))
        for name in ('A[7]',):
            for sense in ('min', 'max'):
                e = r.get('ranges', {}).get(name, {}).get(sense)
                if e and 'dual_cert' in e:
                    kinds, known_rows = describe(e['dual_cert'])
                    print('%-16s %s %s = %.9g, dual support: %s' % (tag, sense, name, e['value_float'], kinds))
                    print('                 rows with a known lower bound: %s' % ' '.join(known_rows))


if __name__ == '__main__':
    main()
