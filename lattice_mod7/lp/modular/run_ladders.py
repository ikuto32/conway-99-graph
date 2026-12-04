"""side computation: A-ladder (E-B) in the 172-dimensional system `extra` + U7 without Lambda, a = 32..42
(reference for the ladder m_K of the hybrid system).  Usage: python run_ladders.py [variant]"""
import sys, os, subprocess, time
HERE = os.path.dirname(os.path.abspath(__file__))
RES = os.path.join(HERE, 'results', 'U7')
v = sys.argv[1] if len(sys.argv) > 1 else 'extra'
ps = []
for a in range(32, 44, 2):
    out = open(os.path.join(RES, 'out_ladder_%d_%s.txt' % (a, v)), 'w')
    ps.append(subprocess.Popen([sys.executable, '-u', os.path.join(HERE, 'run2.py'), str(a), v, '--ladder-only'],
                               stdout=out, stderr=subprocess.STDOUT, cwd=HERE))
for p in ps:
    p.wait()
print('done')
