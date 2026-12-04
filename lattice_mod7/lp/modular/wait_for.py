"""helper: block until all given files exist (or timeout seconds passed).  Usage: wait_for.py <timeout> file..."""
import sys, os, time
t = float(sys.argv[1])
t0 = time.time()
while time.time() - t0 < t and not all(os.path.exists(f) for f in sys.argv[2:]):
    time.sleep(2)
print('ok' if all(os.path.exists(f) for f in sys.argv[2:]) else 'timeout', '%.0fs' % (time.time() - t0))
