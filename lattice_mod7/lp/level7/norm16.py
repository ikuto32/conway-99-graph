"""Norm-16 vectors of K: configurations and counting bounds.

A norm-16 vector of K is x = 1_{S+} - 1_{S-} with |S+| = |S-| = 8, S+ and S- independent, every vertex
of S+ has exactly 4 neighbours in S- and vice versa, and two vertices on the same side have at most 2
common neighbours on the other side (mu = 2).  So the induced graph is the incidence graph of a
configuration: 8 points, 8 blocks of size 4, 4 blocks per point, two points in <= 2 common blocks,
two blocks with <= 2 common points.

This script enumerates these configurations up to isomorphism (and duality is NOT factored out),
and for each computes an upper bound for the number of induced copies in an srg(99,14,1,2), by a
"seed and closure" argument:
   * a seed (an ordered path t - p - t' in the incidence graph, t, t' non-adjacent in G because the
     sides are independent) has at most 99*14*12 = 16632 images;
   * closure: for two known vertices u, u' on the same side (non-adjacent in G, exactly two common
     neighbours in G):  if they have 2 common neighbours in the configuration, these are the two
     common neighbours in G (if one is known the other is determined; if none is known, 2 labelled
     ways);  if they have exactly 1 common neighbour in the configuration, it is one of the two
     common neighbours in G (2 ways; 1 way if the other common neighbour in G is already used by a
     known configuration vertex -- not exploited).
   #labelled embeddings <= 16632 * 2^(branches);  #vectors of this type = #embeddings / |Aut|,
   Aut = automorphisms of the incidence graph preserving the two sides.
"""
import itertools, sys
from itertools import combinations

P = 8
BLOCKS = [frozenset(c) for c in combinations(range(P), 4)]


def enumerate_configs():
    sols = []
    def rec(start, chosen, deg, pairc):
        if len(chosen) == 8:
            if all(d == 4 for d in deg):
                sols.append(tuple(chosen))
            return
        need = 8 - len(chosen)
        if any(d > 4 for d in deg) or sum(4 - d for d in deg) != 4 * need:
            return
        for bi in range(start, len(BLOCKS)):
            b = BLOCKS[bi]
            if any(deg[p] >= 4 for p in b):
                continue
            if any(len(b & BLOCKS[c]) > 2 for c in chosen):
                continue
            prs = list(combinations(sorted(b), 2))
            if any(pairc[pr] >= 2 for pr in prs):
                continue
            for p in b:
                deg[p] += 1
            for pr in prs:
                pairc[pr] += 1
            chosen.append(bi)
            rec(bi + 1, chosen, deg, pairc)
            chosen.pop()
            for p in b:
                deg[p] -= 1
            for pr in prs:
                pairc[pr] -= 1
    pairc = {pr: 0 for pr in combinations(range(P), 2)}
    rec(0, [], [0] * P, pairc)
    return sols


def incidence_graph(sol):
    import networkx as nx
    G = nx.Graph()
    for p in range(P):
        G.add_node(('p', p), side=0)
    for i, bi in enumerate(sol):
        G.add_node(('b', i), side=1)
        for p in BLOCKS[bi]:
            G.add_edge(('p', p), ('b', i))
    return G


def invariant(sol):
    bl = [BLOCKS[b] for b in sol]
    pp = sorted(sum(1 for b in bl if p in b and q in b) for p, q in combinations(range(P), 2))
    bb = sorted(len(x & y) for x, y in combinations(bl, 2))
    return (tuple(pp), tuple(bb))


def classify(sols):
    import networkx as nx
    from networkx.algorithms.isomorphism import GraphMatcher, categorical_node_match
    classes = {}
    nm = categorical_node_match('side', None)
    for s in sols:
        inv = invariant(s)
        G = incidence_graph(s)
        for rep in classes.setdefault(inv, []):
            if GraphMatcher(rep[1], G, node_match=nm).is_isomorphic():
                rep[2] += 1
                break
        else:
            classes[inv].append([s, G, 1])
    return [r for v in classes.values() for r in v]


def aut_order(G):
    from networkx.algorithms.isomorphism import GraphMatcher, categorical_node_match
    nm = categorical_node_match('side', None)
    return sum(1 for _ in GraphMatcher(G, G, node_match=nm).isomorphisms_iter())


def closure_bound(G):
    """min over ordered seeds (t, p, t') of 2^branches needed to reach all 16 vertices; returns (min exponent, seed)"""
    nodes = list(G.nodes())
    side = {v: G.nodes[v]['side'] for v in nodes}
    nb = {v: set(G[v]) for v in nodes}
    best = None
    memo = {}
    def solve(known):
        """minimal number of branchings to complete from the frozenset `known`; None if impossible"""
        if len(known) == 16:
            return 0
        if known in memo:
            return memo[known]
        # free moves first
        kl = list(known)
        for u, v in combinations(kl, 2):
            if side[u] != side[v]:
                continue
            cn = nb[u] & nb[v]
            if len(cn) == 2:
                unk = [w for w in cn if w not in known]
                if len(unk) == 1:
                    r = solve(known | {unk[0]})
                    memo[known] = r
                    return r
        res = None
        for u, v in combinations(kl, 2):
            if side[u] != side[v]:
                continue
            cn = nb[u] & nb[v]
            unk = [w for w in cn if w not in known]
            if not unk:
                continue
            # len(cn) == 2 with both unknown: 2 labelled ways, both added; len(cn) == 1: 2 ways
            r = solve(known | set(unk))
            if r is not None and (res is None or r + 1 < res):
                res = r + 1
        memo[known] = res
        return res
    for p in nodes:
        for t, t2 in itertools.permutations(nb[p], 2):
            r = solve(frozenset([p, t, t2]))
            if r is not None and (best is None or r < best[0]):
                best = (r, (t, p, t2))
    return best


if __name__ == '__main__':
    sols = enumerate_configs()
    print('labelled solutions (blocks as sets, unordered):', len(sols))
    cl = classify(sols)
    print('isomorphism classes (sides not interchanged):', len(cl))
    total = 0
    for s, G, mult in sorted(cl, key=lambda r: invariant(r[0])):
        inv = invariant(s)
        aut = aut_order(G)
        b = closure_bound(G)
        import networkx as nx
        comp = nx.number_connected_components(G)
        pp = {k: inv[0].count(k) for k in (0, 1, 2)}
        bb = {k: inv[1].count(k) for k in (0, 1, 2)}
        if b is None:
            bound = None
        else:
            bound = 16632 * 2 ** b[0] // aut
            total += bound
        print('pairs(points) %s pairs(blocks) %s  |Aut|=%d  components=%d  branches=%s  bound=%s  (labelled count %d)'
              % (pp, bb, aut, comp, None if b is None else b[0], bound, mult))
    print('sum of bounds (types with a bound):', total)
