"""Change of priorities (coordinator): the U7 jobs (run2.py) are only needed up to step E-A.
This watcher terminates each running `run2.py <a> <variant>` process of this project as soon as its
result file lists 'EA' in steps_done (the JSON written so far stays valid; later steps are simply absent)."""
import os, sys, json, time, subprocess, signal, glob

HERE = os.path.dirname(os.path.abspath(__file__))
RES = os.path.join(HERE, 'results', 'U7')


def procs():
    cmd = ['powershell', '-NoProfile', '-Command',
           "Get-CimInstance Win32_Process -Filter \"Name='python.exe'\" | ForEach-Object { \"$($_.ProcessId)|$($_.CommandLine)\" }"]
    out = subprocess.run(cmd, capture_output=True, text=True).stdout
    res = []
    for line in out.splitlines():
        if '|' in line:
            pid, cl = line.split('|', 1)
            if 'run2.py' in cl:
                res.append((int(pid), cl.strip()))
    return res


def main():
    t0 = time.time()
    while time.time() - t0 < 6 * 3600:
        ps = procs()
        if not ps:
            break
        for f in glob.glob(os.path.join(RES, 'K_a*_U7.json')):
            try:
                r = json.load(open(f))
            except Exception:
                continue
            if 'EA' in r.get('steps_done', []) and not r.get('done'):
                suffix = 'run2.py %d %s' % (r['a'], r['variant'])
                for pid, cl in ps:
                    if cl.endswith(suffix):
                        try:
                            os.kill(pid, signal.SIGTERM)
                            print('stopped', pid, suffix, 'after E-A (%.0fs)' % (time.time() - t0), flush=True)
                        except Exception as ex:
                            print('could not stop', pid, suffix, ex, flush=True)
        time.sleep(20)
    print('watcher finished')


if __name__ == '__main__':
    main()
