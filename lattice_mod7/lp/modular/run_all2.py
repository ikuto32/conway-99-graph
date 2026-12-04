"""Run run2.py (follow-up experiments with U7) for a = 30..42 and the given variants, NPROC jobs in parallel.
Jobs whose result file is complete ('done') are skipped.
Usage: python run_all2.py [NPROC] [variants...]      (environment AMIN / AMAX: range of a)"""
import sys, os, json, subprocess, time

HERE = os.path.dirname(os.path.abspath(__file__))
RES = os.path.join(HERE, 'results', 'U7')


def done(a, v):
    try:
        return bool(json.load(open(os.path.join(RES, 'K_a%d_%s_U7.json' % (a, v)))).get('done'))
    except Exception:
        return False


def main():
    nproc = int(sys.argv[1]) if len(sys.argv) > 1 else 16
    variants = sys.argv[2:] or ['full', 'extra', 'inf0']
    os.makedirs(RES, exist_ok=True)
    amin, amax = int(os.environ.get('AMIN', '30')), int(os.environ.get('AMAX', '42'))
    jobs = [(a, v) for v in variants for a in range(amin, amax + 1, 2) if not done(a, v)]
    jobs.sort(key=lambda j: (0 if j[1] != 'inf0' else 1, j[0]))       # long jobs first
    running = []
    t0 = time.time()
    while jobs or running:
        running = [(p, j) for p, j in running if p.poll() is None]
        while jobs and len(running) < nproc:
            a, v = jobs.pop(0)
            out = open(os.path.join(RES, 'out_%d_%s.txt' % (a, v)), 'w')
            p = subprocess.Popen([sys.executable, '-u', os.path.join(HERE, 'run2.py'), str(a), v],
                                 stdout=out, stderr=subprocess.STDOUT, cwd=HERE)
            running.append((p, (a, v)))
        time.sleep(3)
    print('all jobs finished (%.0fs)' % (time.time() - t0))


if __name__ == '__main__':
    main()
