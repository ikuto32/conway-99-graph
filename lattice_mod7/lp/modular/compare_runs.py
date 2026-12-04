"""Cross-check of two complete runs (results/ and results_run1/): statuses must agree and the exact
optimal values (rationals) of all ranges must be identical.
results_run1/ is an earlier run: its 'inf0' results were computed with a different pricing rule
(scaled Dantzig, different pivot path, hence an independent check); its 'full'/'extra' results (a >= 30
only) were computed with the same algorithm as the final run (reproducibility check only)."""
import os, json, glob
HERE = os.path.dirname(os.path.abspath(__file__))
n = nbad = nval = 0
for f in sorted(glob.glob(os.path.join(HERE, 'results', 'K_a*_*.json'))):
    g = os.path.join(HERE, 'results_run1', os.path.basename(f))
    if not os.path.exists(g):
        continue
    r, s = json.load(open(f)), json.load(open(g))
    n += 1
    if r['status'] != s['status']:
        nbad += 1
        print('STATUS MISMATCH', os.path.basename(f))
    for name, d in r.get('ranges', {}).items():
        for sense, e in d.items():
            e2 = s.get('ranges', {}).get(name, {}).get(sense)
            if e2 is None or 'value' not in e or 'value' not in e2:
                continue
            nval += 1
            if e['value'] != e2['value']:
                nbad += 1
                print('VALUE MISMATCH', os.path.basename(f), name, sense, e['value_float'], e2['value_float'])
print('%d result files compared, %d exact optimal values compared, %d mismatches' % (n, nval, nbad))
