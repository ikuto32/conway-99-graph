"""Counting bounds for the 5 norm-16 configuration types (see norm16.py), by seed and closure.

State: set of configuration vertices whose images are fixed.  Moves (number of ways):
  start   one vertex                                                          99
  nbr     a new configuration neighbour w of a known vertex u, where u has k known
          configuration neighbours: w is one of the 14 neighbours of u, not one of the k known ones
          and not adjacent to them (each known neighbour t excludes the third vertex of the triangle
          on the edge u t; these 2k vertices are distinct)                     14 - 2k
  cn2     u, u' known on the same side with 2 common neighbours in the configuration (= their two
          common neighbours in G): one known -> the other is determined         1
                                   none known -> both, labelled                 2
  cn1     u, u' known on the same side with exactly 1 common neighbour in the configuration   2
#labelled induced embeddings <= minimal product of the numbers of ways;  #vectors = #emb / |Aut|.
"""
import heapq, math, itertools
from itertools import combinations
import norm16 as n16


def best_product(G):
    nodes = list(G.nodes())
    idx = {v: i for i, v in enumerate(nodes)}
    side = [G.nodes[v]['side'] for v in nodes]
    nb = [0] * 16
    for v in nodes:
        for w in G[v]:
            nb[idx[v]] |= 1 << idx[w]
    full = (1 << 16) - 1
    dist = {}
    pq = []
    for i in range(16):
        heapq.heappush(pq, (math.log(99), 99, 1 << i))
    while pq:
        d, prod, st = heapq.heappop(pq)
        if st in dist:
            continue
        dist[st] = prod
        if st == full:
            return prod
        known = [i for i in range(16) if st >> i & 1]
        moves = []
        for u in known:
            k = bin(nb[u] & st).count('1')
            unk = nb[u] & ~st
            if unk and 14 - 2 * k > 0:
                for w in range(16):
                    if unk >> w & 1:
                        moves.append((14 - 2 * k, st | 1 << w))
        for u, v in combinations(known, 2):
            if side[u] != side[v]:
                continue
            cn = nb[u] & nb[v]
            c = bin(cn).count('1')
            unk = cn & ~st
            cu = bin(unk).count('1')
            if cu == 0:
                continue
            if c == 2 and cu == 1:
                moves.append((1, st | unk))
            else:
                moves.append((2, st | unk))
        for cost, s2 in moves:
            if s2 not in dist:
                heapq.heappush(pq, (d + math.log(cost), prod * cost, s2))
    return None


if __name__ == '__main__':
    sols = n16.enumerate_configs()
    cl = n16.classify(sols)
    total = 0
    for s, G, mult in sorted(cl, key=lambda r: n16.invariant(r[0])):
        inv = n16.invariant(s)
        aut = n16.aut_order(G)
        prod = best_product(G)
        pp = {k: inv[0].count(k) for k in (0, 1, 2)}
        bound = prod // aut
        total += bound
        print('point pairs by number of common blocks %s  |Aut|=%d  embeddings <= %d  vectors <= %d' % (pp, aut, prod, bound))
        print('    blocks:', [sorted(n16.BLOCKS[b]) for b in s])
    print('total bound for the number of norm-16 vectors: A[8] <=', total)
