"""plain Poisson only (one radial function p(pi r) e^(-pi alpha r)), scan over alpha:
   python scan_alpha.py MODE a d1,d2,.. alpha1,alpha2,...   [--u8]"""
import sys, time
from fractions import Fraction
import lpcore as L
from mpmath import mp
mode, a = sys.argv[1], int(sys.argv[2])
ds = [int(x) for x in sys.argv[3].split(',')]
als = [Fraction(x) for x in sys.argv[4].split(',')]
u8 = L.U8 if '--u8' in sys.argv else None
for al in als:
    for d in ds:
        P = L.Problem('1', d, a, mode, u7=L.U7 if mode == 'A8' else None, u8=u8, alpha=al)
        t0 = time.time()
        sc = float(1 / (7 * al))
        out, ev = L.cutting_plane(P, nmax0=int((3 * d + 40) * max(sc, 1)), lmax0=int((d // 2 + 15) / min(sc, 1)) + 5,
                                  nfine=int(max(600, 12 * d) * max(sc, 1)), lfine=int(max(150, 3 * d) / min(sc, 1)), far=True)
        if ev is None:
            print('plain %s a=%d alpha=%s d=%d: %s' % (mode, a, al, d, out.get('status')), flush=True); continue
        clean = not ev['viol_n'] and not ev['viol_l']
        print('plain %s a=%d%s alpha=%s d=%d: V=%s cert=%s clean=%s tail=%s phi0=%s phi7=%s phi8=%s (%.0fs)' % (
            mode, a, ' u8' if u8 else '', al, d, mp.nstr(ev['V'], 10), out['certified'], clean, ev['tail'], mp.nstr(ev['phi0'], 5), mp.nstr(ev['phi7'], 5), mp.nstr(ev['phi8'], 5), time.time() - t0), flush=True)
