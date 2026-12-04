"""smallest number P of decimal digits such that check_cert passes with a pi enclosure of width 10^-P
(E and cos enclosures derived from it)."""
import sys, json, glob
import check_cert as C
for path in sorted(glob.glob('cert_*.json')) if len(sys.argv) < 2 else sys.argv[1:]:
    cert = json.load(open(path))
    lo, hi = 3, 60
    assert C.check(cert, pi_digits=hi, quiet=True)
    while hi - lo > 1:
        mid = (lo + hi) // 2
        if C.check(cert, pi_digits=mid, quiet=True, cos_digits=mid):
            hi = mid
        else:
            lo = mid
    r = C.check(cert, pi_digits=40, quiet=True)
    den = max(len(str(C.Fraction(s).denominator)) for c in range(7) for s in cert['p'][str(c)])
    num = max(len(str(abs(C.Fraction(s).numerator))) for c in range(7) for s in cert['p'][str(c)])
    lagd = max(len(str(C.Fraction(s).denominator)) for k in cert['laguerre'] for s in cert['laguerre'][k])
    print('%-28s deg %2d  n0 %d  N1 %3d  L1 %2d  ratio(iii) %.5f  rational %-5s  min pi digits %2d  delta %s  round digits %s  max digits num/den of p coeffs %d/%d' % (
        path, cert['degree'], cert['n0'], r['N1'], r['L1'], r['ratio'], r['rational'], hi, cert['lp']['delta'], cert['lp']['round_digits'], num, den), flush=True)
