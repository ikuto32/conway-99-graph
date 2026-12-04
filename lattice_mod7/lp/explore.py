import sys, dual_lp as d
kmax = int(sys.argv[1]); cont = sys.argv[2] == "cont"
degs = [int(x) for x in sys.argv[3].split(",")]
alphas = [float(x) for x in sys.argv[4].split(",")]
known = d.known_vectors_K(kmax)
for deg in degs:
    for alpha in alphas:
        r = d.solve(44, 14, deg, alpha, known, 63, cont=cont)
        if r is None or r[0] <= 0:
            print(deg, alpha, "fail"); continue
        wp, wq = d.worst_violation(44, 14, alpha, r[1], r[2], cont=cont)
        print(f"kmax {kmax} {'cont' if cont else 'disc'} deg {deg:2d} alpha {alpha:.3f}: a >= {d.log7_bound(r[0], 9):.4f}  viol p {wp:.1e} q {wq:.1e}", flush=True)
