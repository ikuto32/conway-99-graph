"""Biplane configurations in the known graphs srg(v, k, 1, 2).

For srg(v,k,1,2) with smallest eigenvalue -t, the counting argument of Theorem 4 gives:
an integer (-t)-eigenvector has norm >= 2(1 + t(t-1)/2), with equality exactly for
x = 1_P - 1_B where P, B are independent sets inducing the incidence graph of a biplane
2-(1 + t(t-1)/2, t, 2).  The parameters are
    t = 2: srg(9,4,1,2)    (Paley 9; "biplane" on 2 points = a 4-cycle),
    t = 4: srg(99,14,1,2)  (unknown; biplane (7,4,2)),
    t = 5: srg(243,22,1,2) (Berlekamp-van Lint-Seidel; biplane (11,5,2)).
This script searches the two known graphs for such configurations through vertex 0.
Both graphs are vertex-transitive (Cayley graphs), so vertex 0 is no restriction.

Usage: python -I relatives_biplane.py
"""
import itertools
import json
from pathlib import Path


def paley9():
    elems = [(a, b) for a in range(3) for b in range(3)]           # F_9 = F_3[i], i^2 = -1
    mul = lambda x, y: ((x[0] * y[0] - x[1] * y[1]) % 3, (x[0] * y[1] + x[1] * y[0]) % 3)
    squares = {mul(x, x) for x in elems if x != (0, 0)}
    return cayley(elems, squares, 3)


def bvls243():
    """Cayley graph on F_3^5 = F_3[x]/(m), connection set {+-x^i}: the 22nd roots of unity.
    m = x^5 + x^4 - x^3 + x^2 - 1 divides x^11 - 1, so x has order 11."""
    def times_x(v):                       # v = (c0..c4);  x^5 = -x^4 + x^3 - x^2 + 1
        c0, c1, c2, c3, c4 = v
        return ((c4) % 3, c0, (c1 - c4) % 3, (c2 + c4) % 3, (c3 - c4) % 3)
    power, conn = (1, 0, 0, 0, 0), set()
    for _ in range(11):
        conn.add(power)
        conn.add(tuple(-c % 3 for c in power))
        power = times_x(power)
    assert power == (1, 0, 0, 0, 0) and len(conn) == 22
    return cayley(list(itertools.product(range(3), repeat=5)), conn, 3)


def cayley(elems, conn, p):
    index = {e: i for i, e in enumerate(elems)}
    nbr = [set() for _ in elems]
    for e in elems:
        for c in conn:
            nbr[index[e]].add(index[tuple((a + b) % p for a, b in zip(e, c))])
    return nbr


def parameters(nbr):
    n = len(nbr)
    k = {len(s) for s in nbr}
    lam = {len(nbr[u] & nbr[v]) for u in range(n) for v in nbr[u]}
    mu = {len(nbr[u] & nbr[v]) for u in range(n) for v in range(u) if v not in nbr[u]}
    assert len(k) == len(lam) == len(mu) == 1
    return n, k.pop(), lam.pop(), mu.pop()


def configurations_through(nbr, v0, t):
    """All (P, B) with v0 in P: P, B independent, |P| = |B| = 1 + t(t-1)/2, and
    1_P - 1_B a (-t)-eigenvector."""
    size = 1 + t * (t - 1) // 2
    found = set()
    edges = []                                      # N(v0) is a perfect matching
    seen = set()
    for u in sorted(nbr[v0]):
        if u not in seen:
            (w,) = nbr[u] & nbr[v0]
            edges.append((u, w))
            seen.update((u, w))
    for chosen in itertools.combinations(edges, t):
        for blocks0 in itertools.product(*chosen):
            points = {v0}
            ok = True
            for b, c in itertools.combinations(blocks0, 2):
                common = nbr[b] & nbr[c]
                if len(common) != 2:                # b, c adjacent
                    ok = False
                    break
                points |= common
            if not ok or len(points) != size:
                continue
            if any(q in nbr[p] for p, q in itertools.combinations(points, 2)):
                continue
            blocks = set()
            for p, q in itertools.combinations(points, 2):
                blocks |= nbr[p] & nbr[q]
            if len(blocks) != size or blocks & points:
                continue
            # (A x)_u = #P-neighbours - #B-neighbours must equal -t x_u
            if any(len(nbr[u] & points) - len(nbr[u] & blocks) != -t * ((u in points) - (u in blocks))
                   for u in range(len(nbr))):
                continue
            found.add((frozenset(points), frozenset(blocks)))
    return found


def describe(nbr, config):
    P, B = config
    outside = [u for u in range(len(nbr)) if u not in P and u not in B]
    T = [u for u in outside if nbr[u] & (P | B)]
    F = [u for u in outside if not nbr[u] & (P | B)]
    profile = lambda u: (len(nbr[u] & P), len(nbr[u] & B), len(nbr[u] & set(T)), len(nbr[u] & set(F)))
    return dict(P=len(P), B=len(B), T=len(T), F=len(F),
                quotient_rows={name: sorted({profile(u) for u in part}) for name, part in
                               (("P", P), ("B", B), ("T", T), ("F", F))},
                F_is_independent=all(not (nbr[u] & set(F)) for u in F))


def main():
    out = {}
    for name, nbr, t in (("srg(9,4,1,2) Paley", paley9(), 2), ("srg(243,22,1,2) BvLS", bvls243(), 5)):
        par = parameters(nbr)
        configs = configurations_through(nbr, 0, t)
        entry = dict(parameters=par, t=t, minimal_norm=2 * (1 + t * (t - 1) // 2),
                     configurations_with_vertex0_positive=len(configs))
        if configs:
            entry["example"] = describe(nbr, next(iter(configs)))
            entry["distinct_partitions"] = sorted(
                {json.dumps(describe(nbr, c), sort_keys=True) for c in configs})
            entry["distinct_partitions"] = len(entry["distinct_partitions"])
        out[name] = entry
        print(name, json.dumps(entry, indent=1))
    Path(__file__).with_suffix(".json").write_text(json.dumps(out, indent=1))


if __name__ == "__main__":
    main()
