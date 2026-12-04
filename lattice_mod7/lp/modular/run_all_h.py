"""Run run_h.py for the given systems and a = AMIN..AMAX (default 30..42), NPROC jobs in parallel; finished jobs are skipped.
Usage: python run_all_h.py NPROC system [system ...]        (systems: H, Hnolink, Hinf0;  environment AMIN, AMAX, ALIST)"""
import sys, os, json, subprocess, time

HERE = os.path.dirname(os.path.abspath(__file__))
RES = os.path.join(HERE, 'results', 'hybrid')


def done(a, s):
    try:
        return bool(json.load(open(os.path.join(RES, '%s_a%d.json' % (s, a)))).get('done'))
    except Exception:
        return False


def main():
    nproc = int(sys.argv[1])
    systems = sys.argv[2:]
    os.makedirs(RES, exist_ok=True)
    if os.environ.get('ALIST'):
        alist = [int(x) for x in os.environ['ALIST'].split(',')]
    else:
        alist = list(range(int(os.environ.get('AMIN', '30')), int(os.environ.get('AMAX', '42')) + 1, 2))
    jobs = [(a, s) for s in systems for a in alist if not done(a, s)]
    running = []
    t0 = time.time()
    while jobs or running:
        running = [(p, j) for p, j in running if p.poll() is None]
        while jobs and len(running) < nproc:
            a, s = jobs.pop(0)
            out = open(os.path.join(RES, 'out_%s_a%d.txt' % (s, a)), 'w')
            p = subprocess.Popen([sys.executable, '-u', os.path.join(HERE, 'run_h.py'), str(a), s],
                                 stdout=out, stderr=subprocess.STDOUT, cwd=HERE)
            running.append((p, (a, s)))
        time.sleep(3)
    print('all jobs finished (%.0fs)' % (time.time() - t0))


if __name__ == '__main__':
    main()
