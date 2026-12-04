"""Plain Poisson with sign conditions on RAYS (as in the certificate formalised earlier):
       p(X) <= 0 for all real X >= 16 pi   (i.e. Phi(n) <= 0 for all real n >= 8),
       Q(Y) >= 0 for all real Y >= 2 pi/7  (i.e. Psi(l) >= 0 for all real l >= 1)       [--l0 x: from l = x instead]
   maximise V = lower bound for A_7 (a = 30).   python ray_scan.py alpha d1,d2,... [--l0 x]
Sampled LP (step 1/10) + re-evaluation on a grid of step 1/200 (cutting planes); numerical exploration."""
import sys, time
from fractions import Fraction
import lpcore as L
from mpmath import mp, mpf

al = Fraction(sys.argv[1]); ds = [int(x) for x in sys.argv[2].split(',')]
l0 = Fraction(sys.argv[sys.argv.index('--l0') + 1]) if '--l0' in sys.argv else Fraction(1)
for d in ds:
    P = L.Problem('1', d, 30, 'A7', alpha=al)
    sc = float(1 / (7 * al))
    NS, LS = int((3 * d + 40) * max(sc, 1)), int((d // 2 + 15) / min(sc, 1)) + 5
    f = lambda q: mpf(q.numerator) / q.denominator
    ns = [f(Fraction(80 + i, 10)) for i in range(0, (NS - 8) * 10 + 1)] + [mpf(NS * 2 ** j) for j in range(1, 30)]
    ls = [f(l0 + Fraction(i, 10)) for i in range(0, LS * 10 + 1)] + [mpf(LS * 2 ** j) for j in range(1, 30)]
    fine_n = [f(Fraction(1600 + i, 200)) for i in range(0, (NS - 8) * 200 + 1)]
    fine_l = [f(l0 + Fraction(i, 200)) for i in range(0, LS * 200 + 1)]
    t0 = time.time(); V = None
    for it in range(12):
        out = P.solve(ns, ls, prec=1024)
        if out['status'] != 'optimal' or 'c' not in out:
            break
        c = out['c']
        dot = lambda r: mp.fsum(x * y for x, y in zip(r, c))
        sca = lambda r: mp.fsum(abs(x * y) for x, y in zip(r, c))
        vn = [n for n in fine_n if dot(P.phi_row(n)) > mpf(10) ** -30 * sca(P.phi_row(n))]
        vl = [l for l in fine_l if dot(P.psi_row(l)) < -mpf(10) ** -30 * sca(P.psi_row(l))]
        V = dot(P.obj_row())
        if not vn and not vl:
            break
        ns += vn[::max(1, len(vn) // 40)]; ls += vl[::max(1, len(vl) // 40)]
        V = None
    print('ray plain alpha=%s d=%d l0=%s: %s V=%s cert=%s (%d its, %.0fs)' % (al, d, l0, out['status'], None if V is None else mp.nstr(V, 10), out.get('certified'), it + 1, time.time() - t0), flush=True)
