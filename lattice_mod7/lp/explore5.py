import sys, json, dual_lp as d
known = d.known_vectors_K(4)
l5 = json.load(open("layer5.json"))["layer5"]
for q, c in l5.items():
    known[int(q)] = known.get(int(q), 0) + c
for deg in (15, 19, 23, 27):
    best = None
    for alpha in (0.40, 0.45, 0.50, 0.55):
        r = d.solve(44, 14, deg, alpha, known, 63, cont=True)
        if r is None or r[0] <= 0: continue
        a = d.log7_bound(r[0], 9)
        if best is None or a > best[0]: best = (a, alpha, r)
    wp, wq = d.worst_violation(44, 14, best[1], best[2][1], best[2][2], cont=True)
    print(f"kmax 5 cont deg {deg}: alpha {best[1]}: a >= {best[0]:.4f}  viol p {wp:.1e} q {wq:.1e}", flush=True)
