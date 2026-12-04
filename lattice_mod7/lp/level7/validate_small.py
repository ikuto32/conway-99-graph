"""Quick validation of the counting rules on small bipartite patterns with non-zero counts,
in srg(243,22,1,2) and in the 3x3 rook graph srg(9,4,1,2)."""
import sys, os, itertools
import networkx as nx
HERE = os.path.dirname(os.path.abspath(__file__))
sys.path.insert(0, os.path.join(HERE, '..', '..'))
import relatives_biplane as rb
import validate_count as vc


def bip(G):
    col = nx.bipartite.color(G)
    for v in G:
        G.nodes[v]['side'] = col[v]
    return G


def count_all(n, side, adj, nbr):
    """labelled induced embeddings, all roots (no transitivity assumed)."""
    order = [0]
    while len(order) < n:
        for v in range(n):
            if v not in order and any(adj[v][u] for u in order):
                order.append(v); break
    anchor = [None] + [next(u for u in order[:i] if adj[order[i]][u]) for i in range(1, n)]
    img = [None] * n
    used = set()
    cnt = 0
    def rec(i):
        nonlocal cnt
        if i == n:
            cnt += 1; return
        v = order[i]
        for w in nbr[img[anchor[i]]]:
            if w in used:
                continue
            if all(adj[v][u] == (w in nbr[img[u]]) for u in order[:i]):
                img[v] = w; used.add(w)
                rec(i + 1)
                used.discard(w)
        img[v] = None
    for r in range(len(nbr)):
        img[order[0]] = r; used.add(r)
        rec(1)
        used.discard(r)
    return cnt


pats = {
    'P3': nx.path_graph(3), 'C4': nx.cycle_graph(4), 'P4': nx.path_graph(4), 'C6': nx.cycle_graph(6),
    'C8': nx.cycle_graph(8), 'Q3': nx.hypercube_graph(3), 'K1,3': nx.star_graph(3), 'K1,4': nx.star_graph(4),
    'Q3-v': nx.hypercube_graph(3).subgraph(list(nx.hypercube_graph(3).nodes())[:7]).copy(),
    'C4+pendant': nx.Graph([(0, 1), (1, 2), (2, 3), (3, 0), (0, 4)]),
    'two C4 sharing an edge': nx.Graph([(0, 1), (1, 2), (2, 3), (3, 0), (0, 4), (4, 5), (5, 1)]),
    'two C4 sharing a vertex': nx.Graph([(0, 1), (1, 2), (2, 3), (3, 0), (0, 4), (4, 5), (5, 6), (6, 0)]),
    'C10': nx.cycle_graph(10),
}
graphs = {'srg(243,22,1,2)': rb.bvls243(), 'srg(9,4,1,2)': rb.paley9()}
for gname, nbr in graphs.items():
    nbr = [set(s) for s in nbr]
    nv, k = len(nbr), len(nbr[0])
    for name, G in pats.items():
        G = bip(nx.convert_node_labels_to_integers(G))
        n, side, adj = vc.pattern_arrays(G)
        b = vc.bound(n, side, adj, nv, k)
        c = count_all(n, side, adj, nbr)
        print('%-16s %-26s actual = %-12d bound = %-14s %s' % (gname, name, c, b, 'OK' if (b is not None and c <= b) else 'VIOLATED'), flush=True)
