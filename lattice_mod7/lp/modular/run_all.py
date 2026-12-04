"""Run run_lp.py for all even a in 16..42 and all variants, NPROC jobs in parallel.
Jobs whose result file is already complete are skipped.   Usage: python run_all.py [NPROC] [variants...]   (environment AMIN: smallest a)"""
import sys, os, json, subprocess, time

HERE = os.path.dirname(os.path.abspath(__file__))
RES = os.path.join(HERE, 'results')


def done(a, v):
    p = os.path.join(RES, 'K_a%d_%s.json' % (a, v))
    try:
        return 'seconds' in json.load(open(p))
    except Exception:
        return False


def main():
    nproc = int(sys.argv[1]) if len(sys.argv) > 1 else 14
    variants = sys.argv[2:] or ['inf0', 'full', 'extra']
    os.makedirs(RES, exist_ok=True)
    amin = int(os.environ.get('AMIN', '16'))      # e.g. AMIN=30: only a >= 30
    jobs = [(a, v) for v in variants for a in range(max(16, amin), 44, 2) if not done(a, v)]
    # longest jobs first: feasible 'full'/'extra' cases (a >= 30, with objectives), then 'inf0', then the rest
    jobs.sort(key=lambda j: (0 if (j[1] != 'inf0' and j[0] >= 30) else 1 if j[1] == 'inf0' else 2, j[0]))
    running = []
    t0 = time.time()
    while jobs or running:
        running = [(p, j) for p, j in running if p.poll() is None]
        while jobs and len(running) < nproc:
            a, v = jobs.pop(0)
            out = open(os.path.join(RES, 'out_%d_%s.txt' % (a, v)), 'w')
            p = subprocess.Popen([sys.executable, '-u', os.path.join(HERE, 'run_lp.py'), str(a), v],
                                 stdout=out, stderr=subprocess.STDOUT, cwd=HERE)
            running.append((p, (a, v)))
        time.sleep(3)
    print('all jobs finished (%.0fs)' % (time.time() - t0))


if __name__ == '__main__':
    main()
