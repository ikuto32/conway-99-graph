"""compact progress overview of all running jobs (U7 follow-up and hybrid)"""
import json, glob, os
HERE = os.path.dirname(os.path.abspath(__file__))
for pat in ('results/U7/K_a*_U7.json', 'results/hybrid/H*_a*.json'):
    for f in sorted(glob.glob(os.path.join(HERE, pat))):
        try:
            r = json.load(open(f))
        except Exception:
            continue
        if r.get('done'):
            continue
        o = r.get('optima', [])
        last = ('%s %s %s=%.6g' % (o[-1]['group'], o[-1]['sense'], o[-1]['name'], o[-1].get('value_float', float('nan')))) if o else ''
        print('%-22s %-10s steps=%s n_opt=%d last: %s' % (os.path.basename(f)[:-5], r.get('status'), ','.join(r.get('steps_done', [])), len(o), last))
done = [os.path.basename(f)[:-5] for pat in ('results/U7/K_a*_U7.json', 'results/hybrid/H*_a*.json')
        for f in sorted(glob.glob(os.path.join(HERE, pat))) if json.load(open(f)).get('done')]
print('done:', ' '.join(done))
