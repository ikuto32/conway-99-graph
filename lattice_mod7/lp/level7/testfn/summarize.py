"""Collect logs/scan_*.log into feasibility_table.txt.
Per (family, target, degree): V = certified LP optimum of the lower bound for A_7 (a = 30) resp. A_8 (a = 32, given
A_7 <= 14058) obtained from degree-d test functions; margin = V/U; ratio(iii) = RHS/LHS of (iii) at that optimum.
Only rows with cert=True (exact primal/dual LP certificate), clean=True (fine re-evaluation, 90 digits) and a proven
tail (Taylor criterion) are counted as valid."""
import re, glob, collections
U7, U7C, U8 = 14058, 941094, 148995
rows = collections.OrderedDict()
pat = re.compile(r'^(\S+) (A7|A8) a=(\d+)( u8)? (?:alpha=(\S+) )?d=(\d+)(?: dim=\d+)?: V=(\S+) cert=(\w+) clean=(\w+) tail=(\(.*?\)|None) phi0=(\S+) phi7=(\S+) phi8=(\S+)')
for f in sorted(glob.glob('logs/scan_*.log')):
    for line in open(f, encoding='utf-8', errors='replace'):
        m = pat.match(line.strip())
        if not m:
            continue
        fam, mode, a, u8, alpha, d, V, cert, clean, tail, phi0, phi7, phi8 = m.groups()
        fam = {'plain': '1'}.get(fam, fam)
        key = (fam, alpha or '1/7', mode, bool(u8), int(d))
        rows[key] = dict(V=float(V), valid=(cert == 'True' and clean == 'True' and tail != 'None'), phi0=float(phi0), phi7=float(phi7), phi8=float(phi8))
names = {'1': 'plain Poisson (1 function)', '2': '2-class {0, nonzero}', '3': '3-class {0, QR, NR}', '4': '4-class {0, +-1, +-2, +-3} (irrational)', '7': '7-class (irrational)'}
out = []
def fmt(x):
    return '%12.0f' % x
for fam in ('1', '2', '3', '4', '7'):
    for alpha in sorted(set(k[1] for k in rows if k[0] == fam), key=lambda s: eval(s)):
        for mode, u8 in (('A7', False), ('A7', True), ('A8', False)):
            ks = sorted(k for k in rows if k[0] == fam and k[1] == alpha and k[2] == mode and k[3] == u8)
            if not ks:
                continue
            if mode == 'A7':
                out.append('\n%s, alpha = %s, a = 30%s:  V = lower bound for A_7  (T30: V > %d,  T30c: V > %d;  modular-form LP optimum 1916435)' % (names[fam], alpha, ' (using also A_8 <= 148995)' if u8 else ' (Phi(8) <= 0, no U8)', U7, U7C))
                out.append('   d            V     valid   V/U7      V/U7c    ratio(iii) T30   ratio(iii) T30c')
                for k in ks:
                    r = rows[k]
                    extra = (U8 * max(r['phi8'], 0)) if u8 else 0
                    rhs = r['V'] + r['phi0'] + extra
                    out.append('  %3d %s   %-5s %9.3f %9.4f      %8.5f        %8.5f' % (k[4], fmt(r['V']), r['valid'], r['V'] / U7, r['V'] / U7C,
                               rhs / (r['phi0'] + U7 + extra), rhs / (r['phi0'] + U7C + extra)))
            else:
                out.append('\n%s, alpha = %s, a = 32, A_7 <= 14058:  V = lower bound for A_8  (T32: V > %d;  modular-form LP optimum 554516)' % (names[fam], alpha, U8))
                out.append('   d            V     valid   V/U8     ratio(iii) T32')
                for k in ks:
                    r = rows[k]
                    lhs0 = r['phi0'] + U7 * max(r['phi7'], 0)
                    out.append('  %3d %s   %-5s %9.4f     %8.5f' % (k[4], fmt(r['V']), r['valid'], r['V'] / U8, (r['V'] + lhs0) / (U8 + lhs0)))
open('feasibility_table.txt', 'w').write(__doc__ + '\n' + '\n'.join(out) + '\n')
print('\n'.join(out))

# ---- two-function (hybrid) family: logs/hybrid_*.log
hy = []
pat2 = re.compile(r'^hybrid (\S+) A8 a=32 d1=(\d+) d2=(\d+) alpha2=(\S+): optimal V=(\S+) cert=(\w+)(?: tail_criterion=(\w+))?')
seen = set()
for f in sorted(glob.glob('logs/hybrid_*.log')):
    for line in open(f, encoding='utf-8', errors='replace'):
        m = pat2.match(line.strip())
        if m and m.groups()[:4] not in seen:
            seen.add(m.groups()[:4])
            hy.append(m.groups())
extra = ['', 'Two-function family (class functions at alpha = 1/7, degree d1) + (one radial function at alpha2 used only in (P), degree d2),',
         'a = 32, A_7 <= 14058: V = lower bound for A_8 (T32: V > %d).  LP optimum certified; signs re-evaluated on n <= 3000, l <= 1500;' % U8,
         'tail = sufficient Taylor criterion for both parts beyond that range ("None": not run).  family 1 with d1 = 1 is essentially plain Poisson at alpha2.',
         '  family  d1  d2  alpha2            V      V/U8   LPcert  tail']
for fam, d1, d2, al, V, cert, tail in sorted(hy, key=lambda t: (t[0], t[3], int(t[1]), int(t[2]))):
    extra.append('  %-6s %3s %3s  %-6s %12.0f  %8.4f   %-5s  %s' % (fam, d1, d2, al, float(V), float(V) / U8, cert, tail))
open('feasibility_table.txt', 'a').write('\n'.join(extra) + '\n')
print('\n'.join(extra))
