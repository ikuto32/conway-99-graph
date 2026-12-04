"""Sanity check of dual_lp on Paley(9) = K3 x K3 (srg(9,4,1,2)): the (-2)-eigenlattice is
A2 (x) A2, rank 4, min 4, det 81, and K* = P Z^9 has 18 vectors of norm 4/9 (+-P e_u).
The LP value must be <= sqrt(det) = 9."""
import dual_lp as d
import mpmath as mp
for known in ({}, {4: 18}):
    for deg in (5, 9, 13, 17):
        best = None
        for alpha in (0.3, 0.4, 0.5, 0.6, 0.8, 1.0, 1.3):
            r = d.solve(4, 4, deg, alpha, known, 9)
            if r and r[0] > 0 and (best is None or r[0] > best[0]):
                best = (r[0], alpha, r)
        wp, wq = d.worst_violation(4, 4, best[1], best[2][1], best[2][2])
        print(len(known), deg, best[1], mp.nstr(best[0], 8), "viol", wp, wq, flush=True)
