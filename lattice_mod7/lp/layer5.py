"""Layer tables (63 * norm -> count) for supports of size m from the induced subgraph counts."""
import itertools, math, sys, json
import subgraph_counts as sc

def layer_table(n, k, m, form, drop_constant_sign=False):
    c = sc.induced_counts(n, k, m)
    fact = math.factorial(m)
    out = {}
    for H, cnt in c.items():
        if cnt == 0:
            continue
        for eps in itertools.product((1, -1), repeat=m):
            if drop_constant_sign and abs(sum(eps)) == m:
                continue
            s = sum(eps)
            q = form(m, 2 * sum(eps[i] * eps[j] for i, j in H), s)
            out[q] = out.get(q, 0) + cnt
    for q in out:
        assert out[q] % fact == 0
        out[q] //= fact
    return out

if __name__ == "__main__":
    form = lambda zz, zAz, s: 27 * zz - 9 * zAz + s * s
    import dual_lp as d
    cum = d.known_vectors_K(4)
    for m in (1, 2, 3, 4):
        t = layer_table(99, 14, m, form)
        prev = d.known_vectors_K(m - 1) if m > 1 else {}
        cur = d.known_vectors_K(m)
        assert t == {q: cur[q] - prev.get(q, 0) for q in cur if cur[q] - prev.get(q, 0)}, m
    print("layers 1-4 from the general algorithm agree with the hand-derived tables")
    t5 = layer_table(99, 14, 5, form, drop_constant_sign=True)
    t5full = layer_table(99, 14, 5, form)
    assert sum(t5full.values()) == 32 * math.comb(99, 5)
    print("layer 5 (constant-sign vectors dropped):", sorted(t5.items()))
    json.dump({"layer5": {str(q): c for q, c in sorted(t5.items())},
               "layer5_full": {str(q): c for q, c in sorted(t5full.items())}}, open("layer5.json", "w"), indent=1)
    try:
        sc.induced_counts(99, 14, 6)
        print("m = 6: determined")
    except sc.Undetermined as e:
        print("m = 6: not determined by this method; first obstruction:", e)
