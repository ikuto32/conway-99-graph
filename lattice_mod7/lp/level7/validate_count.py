"""Validation of the seed-and-closure counting bound on real graphs with lambda = 1, mu = 2:
the number of labelled induced embeddings of each of the 5 norm-16 patterns (and of the biplane
pattern) in srg(243,22,1,2) (Berlekamp-van Lint-Seidel) is counted by brute force and compared with
the bound computed by the same rules (99 -> n, 14 -> k).
"""
import sys, os, math, heapq
from itertools import combinations
HERE = os.path.dirname(os.path.abspath(__file__))
sys.path.insert(0, os.path.join(HERE, '..', '..'))
import relatives_biplane as rb
import norm16 as n16


def pattern_arrays(G):
    nodes = list(G.nodes())
    idx = {v: i for i, v in enumerate(nodes)}
    n = len(nodes)
    side = [G.nodes[v]['side'] for v in nodes]
    adj = [[False] * n for _ in range(n)]
    for u, v in G.edges():
        adj[idx[u]][idx[v]] = adj[idx[v]][idx[u]] = True
    return n, side, adj


def bound(n, side, adj, nv, k):
    nb = [sum(1 << j for j in range(n) if adj[i][j]) for i in range(n)]
    full = (1 << n) - 1
    dist = {}
    pq = [(math.log(nv), nv, 1 << i) for i in range(n)]
    heapq.heapify(pq)
    while pq:
        d, prod, st = heapq.heappop(pq)
        if st in dist:
            continue
        dist[st] = prod
        if st == full:
            return prod
        known = [i for i in range(n) if st >> i & 1]
        moves = []
        for u in known:
            kk = bin(nb[u] & st).count('1')
            unk = nb[u] & ~st
            if unk and k - 2 * kk > 0:
                for w in range(n):
                    if unk >> w & 1:
                        moves.append((k - 2 * kk, st | 1 << w))
        for u, v in combinations(known, 2):
            if side[u] != side[v]:
                continue
            cn = nb[u] & nb[v]
            c = bin(cn).count('1')
            unk = cn & ~st
            cu = bin(unk).count('1')
            if cu == 0:
                continue
            moves.append((1 if (c == 2 and cu == 1) else 2, st | unk))
        for cost, s2 in moves:
            if s2 not in dist:
                heapq.heappush(pq, (d + math.log(cost), prod * cost, s2))
    return None


def count_embeddings(n, side, adj, nbr, root_only=True):
    """number of labelled induced embeddings of the pattern with pattern vertex order[0] -> vertex 0
    (the graphs used are vertex-transitive: total = this * number of vertices)."""
    # connected order: each new pattern vertex adjacent to an earlier one
    order = [0]
    while len(order) < n:
        for v in range(n):
            if v not in order and any(adj[v][u] for u in order):
                order.append(v)
                break
    pos = {v: i for i, v in enumerate(order)}
    anchor = [None] + [next(u for u in order[:i] if adj[order[i]][u]) for i in range(1, n)]
    img = [None] * n
    used = set()
    cnt = 0
    def rec(i):
        nonlocal cnt
        if i == n:
            cnt += 1
            return
        v = order[i]
        for w in nbr[img[anchor[i]]]:
            if w in used:
                continue
            ok = True
            for u in order[:i]:
                if adj[v][u] != (w in nbr[img[u]]):
                    ok = False
                    break
            if ok:
                img[v] = w
                used.add(w)
                rec(i + 1)
                used.discard(w)
        img[v] = None
    img[order[0]] = 0
    used.add(0)
    rec(1)
    return cnt


def biplane_pattern():
    import networkx as nx
    fano = [(0, 1, 3), (1, 2, 4), (2, 3, 5), (3, 4, 6), (4, 5, 0), (5, 6, 1), (6, 0, 2)]
    G = nx.Graph()
    for p in range(7):
        G.add_node(('p', p), side=0)
    for i, L in enumerate(fano):
        G.add_node(('b', i), side=1)
        for p in range(7):
            if p not in L:
                G.add_edge(('p', p), ('b', i))
    return G


if __name__ == '__main__':
    nbr = rb.bvls243()
    nbr = {v: set(ns) for v, ns in (nbr.items() if isinstance(nbr, dict) else enumerate(nbr))}
    verts = sorted(nbr)
    # relabel to 0..n-1
    lab = {v: i for i, v in enumerate(verts)}
    nbr = [set(lab[w] for w in nbr[v]) for v in verts]
    nv, k = len(nbr), len(nbr[0])
    print('graph: n = %d, k = %d' % (nv, k))
    sols = n16.enumerate_configs()
    cl = n16.classify(sols)
    pats = [('norm16 type %d' % i, G) for i, (s, G, mult) in enumerate(sorted(cl, key=lambda r: n16.invariant(r[0])))]
    pats.append(('biplane (7,4,2)', biplane_pattern()))
    for name, G in pats:
        n, side, adj = pattern_arrays(G)
        b = bound(n, side, adj, nv, k)
        c = count_embeddings(n, side, adj, nbr) * nv
        print('%-18s actual labelled embeddings = %d   bound = %d   %s' % (name, c, b, 'OK' if c <= b else 'VIOLATED'), flush=True)
