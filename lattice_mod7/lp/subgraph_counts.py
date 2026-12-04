"""Numbers of induced m-vertex subgraphs of an srg(n,k,1,2), computed from the parameters alone.

hom(F) = number of homomorphisms of a graph F into G is computed recursively with
  * a loop gives 0;
  * lambda = 1: if x != y are both adjacent to the two ends of an edge uv, then x and y have the
    same image: identify them;
  * a vertex of degree 0 / 1: factor n / k;
  * a vertex v of degree 2 with neighbours u, w:  A^2 = (k - mu) I + (lambda - mu) A + mu J, so
    hom(F) = (k-mu) hom(F - v, u = w) + (lambda-mu) hom(F - v + uw) + mu hom(F - v);
  * otherwise the count is not determined by this method (exception).
inj(F) follows by Moebius inversion over set partitions, and the number of induced copies by
inclusion-exclusion over supergraphs.
"""
import itertools, math, sys
from functools import lru_cache

LAM, MU = 1, 2


class Undetermined(Exception):
    pass


def canon(nv, edges):
    """relabel vertices 0..nv-1 keeping only used structure; edges as frozenset of sorted pairs"""
    return nv, frozenset(tuple(sorted(e)) for e in edges)


def contract(nv, edges, x, y):
    """identify y with x; returns (nv-1, edges) or None if a loop appears"""
    m = {}
    j = 0
    for v in range(nv):
        if v == y:
            continue
        m[v] = j; j += 1
    m[y] = m[x]
    new = set()
    for a, b in edges:
        a2, b2 = m[a], m[b]
        if a2 == b2:
            return None
        new.add((min(a2, b2), max(a2, b2)))
    return nv - 1, frozenset(new)


def remove(nv, edges, v):
    m = {u: (u if u < v else u - 1) for u in range(nv) if u != v}
    return nv - 1, frozenset((min(m[a], m[b]), max(m[a], m[b])) for a, b in edges if v not in (a, b))


def make_hom(n, k):
    @lru_cache(maxsize=None)
    def hom(nv, edges):
        if nv == 0:
            return 1
        adj = [set() for _ in range(nv)]
        for a, b in edges:
            adj[a].add(b); adj[b].add(a)
        # lambda = 1 rule
        for (u, v) in edges:
            common = sorted(adj[u] & adj[v])
            if len(common) >= 2:
                r = contract(nv, edges, common[0], common[1])
                return 0 if r is None else hom(*r)
        for v in range(nv):
            if len(adj[v]) == 0:
                return n * hom(*remove(nv, edges, v))
        for v in range(nv):
            if len(adj[v]) == 1:
                return k * hom(*remove(nv, edges, v))
        for v in range(nv):
            if len(adj[v]) == 2:
                u, w = sorted(adj[v])
                nv2, e2 = remove(nv, edges, v)
                u2, w2 = (u if u < v else u - 1), (w if w < v else w - 1)
                total = MU * hom(nv2, e2)
                total += (LAM - MU) * hom(nv2, e2 | {(min(u2, w2), max(u2, w2))})
                r = contract(nv2, e2, u2, w2)
                if r is not None:
                    total += (k - MU) * hom(*r)
                return total
        raise Undetermined((nv, sorted(edges)))
    return hom


def set_partitions(items):
    if not items:
        yield []
        return
    first, rest = items[0], items[1:]
    for p in set_partitions(rest):
        yield [[first]] + p
        for i in range(len(p)):
            yield p[:i] + [[first] + p[i]] + p[i + 1:]


def make_inj(n, k):
    hom = make_hom(n, k)

    @lru_cache(maxsize=None)
    def inj(nv, edges):
        total = 0
        for part in set_partitions(list(range(nv))):
            m = {}
            for i, blk in enumerate(part):
                for v in blk:
                    m[v] = i
            coef = 1
            for blk in part:
                coef *= (-1) ** (len(blk) - 1) * math.factorial(len(blk) - 1)
            new = set()
            loop = False
            for a, b in edges:
                if m[a] == m[b]:
                    loop = True; break
                new.add((min(m[a], m[b]), max(m[a], m[b])))
            if loop:
                continue
            total += coef * hom(len(part), frozenset(new))
        return total
    return inj


def induced_counts(n, k, m):
    """{labelled graph (frozenset of edges on 0..m-1): number of injective maps inducing exactly it}"""
    inj = make_inj(n, k)
    pairs = list(itertools.combinations(range(m), 2))
    out = {}
    for mask in range(1 << len(pairs)):
        H = frozenset(pairs[i] for i in range(len(pairs)) if mask >> i & 1)
        rest = [p for p in pairs if p not in H]
        total = 0
        for r in range(len(rest) + 1):
            for extra in itertools.combinations(rest, r):
                total += (-1) ** r * inj(m, H | frozenset(extra))
        out[H] = total
    return out


def brute_induced(A, m):
    """the same by brute force on an adjacency matrix (list of lists)"""
    n = len(A)
    pairs = list(itertools.combinations(range(m), 2))
    out = {}
    for tup in itertools.permutations(range(n), m):
        H = frozenset(p for p in pairs if A[tup[p[0]]][tup[p[1]]])
        out[H] = out.get(H, 0) + 1
    return out


if __name__ == "__main__":
    # test on Paley(9) = K3 x K3
    verts = [(i, j) for i in range(3) for j in range(3)]
    A9 = [[int(u != v and (u[0] == v[0] or u[1] == v[1])) for v in verts] for u in verts]
    for m in (3, 4, 5):
        c = induced_counts(9, 4, m)
        b = brute_induced(A9, m)
        ok = all(c[H] == b.get(H, 0) for H in c)
        print(f"Paley(9), m = {m}: formulas agree with brute force: {ok}")
    c4 = induced_counts(99, 14, 4)
    by_edges = {}
    for H, v in c4.items():
        by_edges[len(H)] = by_edges.get(len(H), 0) + v
    print("srg(99,14,1,2), m = 4: labelled induced counts by number of edges:", dict(sorted(by_edges.items())))
    print("  total", sum(c4.values()), "=", 99 * 98 * 97 * 96)
