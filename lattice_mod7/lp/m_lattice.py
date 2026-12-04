"""LP for M = Z^99 ∩ K^perp (rank 55, det 9*7^a, min >= 9, odd): dual vectors (I-P) z,
63*norm = 63 z.z - qf(z) = 36 z.z + 9 z^T A z - (sum z)^2."""
import sys, dual_lp as d
kmax = int(sys.argv[1]) if len(sys.argv) > 1 else 4
known = d._known(kmax, 99, 14, lambda zz, zAz, s: 36 * zz + 9 * zAz - s * s)
print("known:", sorted(known.items()), flush=True)
for deg in (11, 15, 19, 23):
    best = None
    for alpha in (0.3, 0.4, 0.5, 0.6, 0.7, 0.85, 1.0):
        r = d.solve(55, 9, deg, alpha, known, 63, cont=True)
        if r is None or r[0] <= 0:
            continue
        a = d.log7_bound(r[0], 9)
        if best is None or a > best[0]:
            best = (a, alpha, r)
    if best:
        wp, wq = d.worst_violation(55, 9, best[1], best[2][1], best[2][2], cont=True)
        print(f"M: kmax {kmax} deg {deg}: alpha {best[1]}: a >= {best[0]:.4f}  viol {wp:.1e} {wq:.1e}", flush=True)
