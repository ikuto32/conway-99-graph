import sys, json, dual_lp as d
kmax = int(sys.argv[1]); deg = int(sys.argv[2]); cont = sys.argv[3] == "cont"
if kmax <= 4:
    known = d.known_vectors_K(kmax)
else:
    known = d.known_vectors_K(4)
    for q, c in json.load(open("layer5.json"))["layer5"].items():
        known[int(q)] = known.get(int(q), 0) + c
for m0 in range(14, 34, 2):
    best = None
    for alpha in (0.25, 0.3, 0.35, 0.4, 0.45, 0.5, 0.55):
        r = d.solve(44, m0, deg, alpha, known, 63, cont=cont)
        if r is None or r[0] <= 0: continue
        a = d.log7_bound(r[0], 9)
        wp, wq = d.worst_violation(44, m0, alpha, r[1], r[2], cont=cont)
        if max(wp, wq) > 1e-2: continue
        if best is None or a > best[0]: best = (a, alpha, wp, wq)
    print(f"kmax {kmax} deg {deg} {'cont' if cont else 'disc'}: min K >= {m0} => a >= {best[0]:.3f}  (alpha {best[1]}, viol {best[2]:.0e} {best[3]:.0e})", flush=True)
