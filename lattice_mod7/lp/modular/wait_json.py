"""helper: block until every given JSON file exists and contains `done` (or lists STEP in steps_done).
Usage: wait_json.py <timeout seconds> <STEP or 'done'> file..."""
import sys, os, time, json
t, step, files = float(sys.argv[1]), sys.argv[2], sys.argv[3:]
t0 = time.time()


def ok(f):
    try:
        r = json.load(open(f))
    except Exception:
        return False
    return bool(r.get('done')) or step in r.get('steps_done', [])


while time.time() - t0 < t and not all(ok(f) for f in files):
    time.sleep(5)
print('ok' if all(ok(f) for f in files) else 'timeout', '%.0fs' % (time.time() - t0))
