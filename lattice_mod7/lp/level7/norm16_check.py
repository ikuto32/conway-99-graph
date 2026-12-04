"""Machine check of the combinatorial claims used in norm16_proof.md (at most 6930 norm-16 vectors).

Abstract setting.  A norm-16 vector is x = 1_P - 1_N with |P| = |N| = 8, P and N independent, every
vertex of P has exactly 4 neighbours in N and vice versa, and two distinct vertices have at most 2
common neighbours (Lemma 1 of the note; proved by hand and in Lean, taken as the input here).  The
bipartite graph H between P and N is the incidence graph of a configuration "8 points, 8 blocks of
size 4, 4 blocks per point, two points in <= 2 common blocks, two blocks with <= 2 common points".
norm16.enumerate_configs() lists all of them with labelled points (blocks as an unordered set of 8
distinct 4-subsets of the 8 points).

PART 1 (all labelled configurations; no classification used).  For every configuration and every
root t (any of the 16 vertices), with S = N_H(t) (4 vertices), R = (side of t) \\ {t} (7 vertices)
and a_r = |N_H(r) & S| for r in R:
  (L3.i)   a_r <= 2;
  (L3.ii)  sum_r a_r = 12;
  (L3.iii) e = #{r : a_r = 2} >= 5   (in fact (e, n1, n0) is (5, 2, 0) or (6, 0, 1));
  (L4)     the pairs N_H(r) & S of the vertices r with a_r = 2 are pairwise distinct, so e <= 6;
  (L6.4)   every r with a_r = 2 has exactly 2 neighbours outside S (on the side of S).

PART 2 (rooted pairs; the 5 isomorphism types are used only as a list of representatives of all
rooted configurations).  The combinatorial steps of the rigidity proof on abstract gluings.  Take two
rooted configurations (H, t), (H', t') and a bijection S -> S' (in the graph: t = t', S = S').  A
vertex r != t adjacent to two vertices s_i, s_j of S is the second common neighbour of s_i and s_j,
so the vertices with a_r = 2 of H and of H' coincide exactly when their pairs agree.  Let F be the set
of the common pairs.  Checked for every rooted pair and every bijection:
  (L5.a)  |F| >= 4;
  (L5.b)  |R' \\ F| <= 3, and every vertex w of H' on the side of S', w not in S', has an H'-neighbour
          in F; so w cannot be a vertex of N (N is independent and contains F): no clash N & P'.
          (The same with the roles exchanged is the same statement for the pair in the other order.)
  (L6)    the number of forced agreements 5 + |F| is >= 9  (and the distribution of |F| is printed).

PART 3.  The number of independent k-subsets of a perfect matching on 14 vertices (the neighbourhood
of a vertex) for k = 0..4: 1, 14, 84, 280, 560, and the inequality (k+1) I_{k+1} <= (14 - 2k) I_k.

What is NOT checked here (it cannot be checked on abstract configurations): the facts about the
lattice, i.e. that the difference of two distinct norm-16 vectors has norm >= 14, and the biplane
property of norm-14 vectors.  These are proved in Lean (Conway99.fourteen_le_norm,
Conway99d.cn_minus_of_plus); the whole argument is proved in Lean in lean/Norm16.lean.
"""
import itertools
from itertools import combinations
import norm16 as n16

P = 8


def graph_of(sol):
    """adjacency of the incidence graph: vertices ('p', i), ('b', j)."""
    blocks = [n16.BLOCKS[b] for b in sol]
    nb = {}
    for p in range(P):
        nb[('p', p)] = frozenset(('b', j) for j, bl in enumerate(blocks) if p in bl)
    for j, bl in enumerate(blocks):
        nb[('b', j)] = frozenset(('p', p) for p in bl)
    return nb


def check_hypotheses(nb):
    for v, s in nb.items():
        assert len(s) == 4
    for kind in 'pb':
        vs = [v for v in nb if v[0] == kind]
        assert len(vs) == 8
        for u, w in combinations(vs, 2):
            assert len(nb[u] & nb[w]) <= 2


def local(nb, t):
    """local data at the root t: S, R, a, E (dict pair -> vertex)."""
    S = sorted(nb[t])
    R = [v for v in nb if v[0] == t[0] and v != t]
    a = {r: len(nb[r] & nb[t]) for r in R}
    E = {}
    for r in R:
        if a[r] == 2:
            pair = frozenset(nb[r] & nb[t])
            assert pair not in E, 'L4 fails: two vertices with the same pair'
            E[pair] = r
    return S, R, a, E


def part1(sols):
    stats = {}
    for sol in sols:
        nb = graph_of(sol)
        check_hypotheses(nb)
        for t in nb:
            S, R, a, E = local(nb, t)
            assert len(S) == 4 and len(R) == 7
            assert all(x <= 2 for x in a.values()), 'L3.i'
            assert sum(a.values()) == 12, 'L3.ii'
            e = len(E)
            n1 = sum(1 for x in a.values() if x == 1)
            n0 = sum(1 for x in a.values() if x == 0)
            assert 5 <= e <= 6, 'L3.iii / L4'
            assert (e, n1, n0) in ((5, 2, 0), (6, 0, 1))
            for r in E.values():
                assert len(nb[r] - nb[t]) == 2, 'L6.4'
            stats[(e, n1, n0)] = stats.get((e, n1, n0), 0) + 1
    return stats


def part2(reps):
    rooted = []
    for idx, sol in enumerate(reps):
        nb = graph_of(sol)
        for t in nb:
            rooted.append((idx, t, nb))
    checked = 0
    distF = {}
    for (i1, t1, nb1) in rooted:
        S1, R1, a1, E1 = local(nb1, t1)
        for (i2, t2, nb2) in rooted:
            S2, R2, a2, E2 = local(nb2, t2)
            side_S2 = S2[0][0]
            others2 = [w for w in nb2 if w[0] == side_S2 and w not in S2]
            assert len(others2) == 4
            for perm in itertools.permutations(range(4)):
                sig = {S1[i]: S2[perm[i]] for i in range(4)}      # S -> S'
                E1img = {frozenset(sig[s] for s in pair) for pair in E1}
                F = E1img & set(E2)
                assert len(F) >= 4, 'L5.a'
                ident2 = {E2[pair] for pair in F}                 # the vertices of F in H'
                assert len(set(R2) - ident2) <= 3, 'L5.b (count)'
                for w in others2:
                    assert nb2[w] & ident2, 'L5.b: a vertex of P\' \\ S\' without neighbour in F'
                    assert t2 not in nb2[w]
                assert 5 + len(F) >= 9, 'L6'
                distF[len(F)] = distF.get(len(F), 0) + 1
                checked += 1
    return checked, distF


def part3():
    match = {v: v ^ 1 for v in range(14)}          # perfect matching {2i, 2i+1}
    I = []
    for k in range(5):
        I.append(sum(1 for c in combinations(range(14), k)
                     if all(match[u] not in c for u in c)))
    assert I == [1, 14, 84, 280, 560], I
    for k in range(4):
        assert (k + 1) * I[k + 1] <= (14 - 2 * k) * I[k]
    return I


if __name__ == '__main__':
    sols = n16.enumerate_configs()
    print('labelled configurations:', len(sols))
    stats = part1(sols)
    print('PART 1 passed for all %d configurations x 16 roots.' % len(sols))
    print('   distribution of (e, n1, n0) over (configuration, root):', stats)
    cl = n16.classify(sols)
    reps = [s for s, G, mult in sorted(cl, key=lambda r: n16.invariant(r[0]))]
    print('isomorphism types (representatives for PART 2):', len(reps))
    for sol in reps:
        nb = graph_of(sol)
        d = {}
        for t in nb:
            S, R, a, E = local(nb, t)
            d[len(E)] = d.get(len(E), 0) + 1
        print('   type', [sorted(n16.BLOCKS[b]) for b in sol], ' roots by e:', d)
    checked, distF = part2(reps)
    print('PART 2 passed: %d (rooted pair, bijection S -> S\') checked;' % checked)
    print('   distribution of |F| (common second neighbours):', dict(sorted(distF.items())))
    I = part3()
    print('PART 3 passed: independent k-subsets of 7 disjoint edges, k = 0..4:', I)
    print('Counting: 99 * 560 / 8 =', 99 * 560 / 8, ' (with C(14,4) = 1001 instead of 560: %s)'
          % (99 * 1001 / 8))
