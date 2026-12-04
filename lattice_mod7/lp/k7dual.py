"""LP for the 7-rescaled dual K7 = sqrt7 (K* ∩ K/7): even, rank 44, det 9*7^(44-a); its dual contains
sqrt7 K* (norms qf/9).  If min K7 >= m0 then 9*7^(44-a) >= val^2, i.e. a <= 44 - log7(val^2/9)."""
import dual_lp as d, mpmath as mp
known = d.known_vectors_K(4)
for m0 in (2, 4, 6, 8):
    for deg in (15, 23):
        best = None
        for alpha in (0.6, 0.8, 1.0, 1.2, 1.5, 2.0, 2.5, 3.0):
            r = d.solve(44, m0, deg, alpha, known, 9)
            if r is None or r[0] <= 0: continue
            wp, wq = d.worst_violation(44, m0, alpha, r[1], r[2])
            if max(wp, wq) > 1e-2: continue
            L = float((2 * mp.log(r[0]) - mp.log(9)) / mp.log(7))
            if best is None or L > best[0]: best = (L, alpha)
        print(f"min K7 >= {m0}, deg {deg}: 44 - a >= {best[0]:.3f} (alpha {best[1]})  => a <= {44 - best[0]:.3f}", flush=True)
