"""Degree scan: python scan.py FAM MODE a d1,d2,... [--u8] [--prec P]
prints V (lower bound for A_7 resp. A_8 from the degree-d test functions).
cert = LP optimum certified exactly (primal vertex + dual multipliers, for the sampled LP with 45-digit data);
clean = no violation of the sign conditions on n <= nf, l <= lf (90 digits), tail = (nf, lf) for which the
Taylor-shift criterion proves the signs beyond."""
import sys, time, json, os
import lpcore as L
from mpmath import mp

if __name__ == '__main__':
    fam, mode, a = sys.argv[1], sys.argv[2], int(sys.argv[3])
    ds = [int(x) for x in sys.argv[4].split(',')]
    u8 = L.U8 if '--u8' in sys.argv else None
    prec = int(sys.argv[sys.argv.index('--prec') + 1]) if '--prec' in sys.argv else 1024
    for d in ds:
        P = L.Problem(fam, d, a, mode, u7=L.U7 if mode == 'A8' else None, u8=u8)
        t0 = time.time()
        out, ev = L.cutting_plane(P, prec=prec)
        if ev is None:
            print('%s %s a=%d d=%d: %s' % (fam, mode, a, d, {k: v for k, v in out.items() if k in ('status', 'certified', 'prec')}), flush=True)
            continue
        clean = not ev['viol_n'] and not ev['viol_l']
        print('%s %s a=%d%s d=%d dim=%d: V=%s cert=%s clean=%s tail=%s phi0=%s phi7=%s phi8=%s rhs=%s prec=%d piv=%d (%.0fs)' % (
            fam, mode, a, ' u8' if u8 else '', d, P.dim, mp.nstr(ev['V'], 12), out['certified'], clean, ev['tail'], mp.nstr(ev['phi0'], 6), mp.nstr(ev['phi7'], 6),
            mp.nstr(ev['phi8'], 6), mp.nstr(ev['rhs'], 6), out['prec'], out['pivots'], time.time() - t0), flush=True)
