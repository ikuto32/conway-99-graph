# At most 6930 norm-16 vectors in the (−4)-eigenlattice of an srg(99,14,1,2)

Status: the whole argument below is formalized in Lean 4 (`lean/Norm16.lean`, no `sorry`, axioms
`propext, Classical.choice, Quot.sound`). The combinatorial steps are in addition confirmed on all
abstract configurations by `lp/level7/norm16_check.py` (output in §9). No classification of the
configurations (the "5 types" of `norm16.py`) is used anywhere in the proof.

## 0. Statement

`A` is the adjacency matrix of a graph `G` with `A² = 12 I − A + 2 J` on 99 vertices (symmetric,
0/1, zero diagonal). A *norm-16 vector* is `x ∈ ℤ^V` with `A x = −4 x` and `x·x = 16`.

**Theorem.** There are at most `99 · 560 / 8 = 6930` norm-16 vectors.

The reason is a rigidity statement:

**Theorem R (rigidity).** Write `x = 1_P − 1_N` (Lemma 1). Let `t ∈ N` and let `S = N(t) ∩ P` be the
set of the 4 neighbours of `t` in `P`. Then `x` is the only norm-16 vector with `t` in its negative
support and with `S` as the set of neighbours of `t` in its positive support.

In the language of the suggested route: a flag `(t; s₁, s₂, s₃, s₄)` (even unordered in the `sᵢ`)
has at most `F = 1` completion, so `#x ≤ 1330560 · 1 / 192 = 6930`.

## 1. Facts about the graph (from `A² = 12 I − A + 2 J`)

- (G1) every vertex has exactly 14 neighbours;
- (G2) two adjacent vertices have exactly 1 common neighbour (`λ = 1`);
- (G3) two distinct non-adjacent vertices have exactly 2 common neighbours (`μ = 2`);
  in particular two distinct vertices have at most 2 common neighbours.

`N(u)` is the set of neighbours of `u`.

## 2. Facts about the lattice (already in Lean before this work)

`K` = the integer vectors `y` with `A y = −4 y`.

- (K1) `y ∈ K`, `y ≠ 0` ⟹ `y·y ≥ 14` (`Conway99.fourteen_le_norm`).
- (K2) `y ∈ K`, any vertex `u`: `y_u² + 7 |y_u| ≤ y·y` (`sq_add_seven_abs_le`). Hence a vector of `K`
  of norm `< 18` has all entries in `{0, ±1}`.
- (K3) every `y ∈ K` has coordinate sum 0.
- (K4) (biplane property of norm-14 vectors, `Conway99d.cn_minus_of_plus`) if `y ∈ K`, `y·y = 14`,
  then for two distinct vertices `a, b` with `y_a = y_b = 1`, **every** common neighbour `z` of `a`
  and `b` has `y_z = −1`.

## 3. Lemma 1 (structure of a norm-16 vector)

Let `x` be a norm-16 vector. Then the entries of `x` are in `{0, ±1}`; with `P = {x = 1}`,
`N = {x = −1}`: `|P| = |N| = 8`, `P` and `N` are independent sets, every vertex of `P` has exactly 4
neighbours in `N`, and every vertex of `N` has exactly 4 neighbours in `P`.

*Proof.* Entries: (K2) with `16 < 18`. By (K3), `|P| = |N|`, and `x·x = |P| + |N| = 16`, so both are 8.
Put `p = 1_P`, `n = 1_N`, `c = A p`, `d = A n` (so `c(u)`, `d(u)` are the numbers of neighbours of `u`
in `P`, in `N`). The eigenvector equation is `c − d = −4 (p − n)`, i.e.

- `d(u) = c(u) + 4` for `u ∈ P`,  `c(u) = d(u) + 4` for `u ∈ N`.

Let `κ_P = Σ_{u∈P} c(u) = p·Ap` and `κ_N = Σ_{u∈N} d(u) = n·An`.

(a) `Σ_u d(u) = 14 · 8 = 112` and `Σ_u d(u)² = n·A²n = 12·8 − κ_N + 2·8² = 224 − κ_N`.

(b) Summing `d = c + 4` over `P`: `p·An = κ_P + 32`. Summing `c = d + 4` over `N`: `n·Ap = κ_N + 32`.
As `A` is symmetric, `p·An = n·Ap`; hence `κ_P = κ_N =: κ`.

(c) For `u ∈ P`: `d² − d = (c+4)(c+3) = 12 + 7c + c² ≥ 12 + 8c` (`c² ≥ c` for an integer). For
`u ∉ P`: `d² − d ≥ 0`. Summing over all `u`: `(224 − κ) − 112 ≥ 12·8 + 8κ`, i.e. `9κ ≤ 16`, `κ ≤ 1`.

(d) If two vertices `u, w ∈ P` were adjacent, then `c(u) ≥ 1` and `c(w) ≥ 1`, so `κ ≥ 2`. Hence `P`
is independent. The same argument with `p`, `n` exchanged (`κ_N = κ ≤ 1`) shows that `N` is
independent. Then `c = 0` on `P`, so `d = 4` on `P`; and `d = 0` on `N`, so `c = 4` on `N`. ∎

(Lean: `Conway99e.sixteen_core`, `Conway99e.str`, `Conway99e.norm_eq_sixteen_structure`.)

Remark (not used below): for `u` outside `P ∪ N`, `c(u) = d(u)`.

## 4. Local structure at a vertex `t ∈ N`

Fix a norm-16 vector `x = 1_P − 1_N`, a vertex `t ∈ N`, and `S = N(t) ∩ P` (`|S| = 4`). For a vertex
`t` and a set `S ⊆ N(t)` define

    W(t, S) = { v ≠ t : v has at least two neighbours in S }.

**Lemma 2** (`card_nbrIn_le_two`). If `S ⊆ N(t)` and `v ≠ t`, then `v` has at most 2 neighbours in
`S`. *Proof.* They are common neighbours of `v` and `t` (G3). ∎

**Lemma 3** (`card_Wset_le`). If `S ⊆ N(t)` and `|S| = 4`, then `|W(t, S)| ≤ 6`.
*Proof.* By Lemma 2 every `v ∈ W(t,S)` has exactly two neighbours in `S`; this gives a map from
`W(t,S)` to the `C(4,2) = 6` two-element subsets of `S`. It is injective: if `v ≠ v'` in `W(t,S)` had
the same pair `{a, b}`, then `a ≠ b` would have the three distinct common neighbours `v, v', t`,
contradicting (G3). ∎

**Lemma 4** (`five_le`). `|W(t, S) ∩ N| ≥ 5`.
*Proof.* Let `R = N ∖ {t}` (7 vertices) and `a_r = |N(r) ∩ S|` for `r ∈ R`. Every `s ∈ S` lies in `P`,
so it has exactly 4 neighbours in `N`, one of which is `t`; hence 3 in `R`, and counting the edges
between `S` and `R` in two ways gives `Σ_{r∈R} a_r = 4·3 = 12`. By Lemma 2, `a_r ≤ 2`, and `a_r ≤ 1`
unless `r ∈ W(t,S)`. So `12 ≤ 7 + |R ∩ W(t,S)|`. ∎

## 5. Lemma 5 (no clash)

Let `x = 1_P − 1_N` and `x' = 1_{P'} − 1_{N'}` be norm-16 vectors, `t ∈ N'`, `N(t) ∩ P = N(t) ∩ P'`,
and let `F ⊆ N ∩ N'` with `t ∉ F` and `|F| ≥ 4`. Then `N ∩ P' = ∅`.
(`no_clash`; with `x`, `x'` exchanged, and `t ∈ N`: also `N' ∩ P = ∅`.)

*Proof.* Let `v ∈ N ∩ P'`. As `v ∈ P'`, it has exactly 4 neighbours in `N'` (Lemma 1 for `x'`).
None of them is `t`: otherwise `v ∈ N(t) ∩ P' = N(t) ∩ P ⊆ P`, but `v ∈ N`. None of them is in `F`:
`F ⊆ N`, `v ∈ N`, and `N` is independent. So the 4 neighbours lie in `N' ∖ ({t} ∪ F)`, which has
`8 − 1 − |F| ≤ 3` elements. Contradiction. ∎

## 6. Proof of Theorem R (`eq_of_root`)

Let `x ≠ x'` be norm-16 vectors, `t ∈ N ∩ N'`, `S := N(t) ∩ P = N(t) ∩ P'`. Put `W = W(t, S)` and
`F = W ∩ N ∩ N'`.

1. `|F| ≥ 4`: `W ∩ N` and `W ∩ N'` have at least 5 elements each (Lemma 4 for `x` and for `x'`; the
   set `W` is the same because it only depends on `t` and `S`) and both lie in `W`, `|W| ≤ 6`
   (Lemma 3). Also `t ∉ F` (by the definition of `W`).
2. By Lemma 5 (both ways) there is no vertex `v` with `x_v x'_v = −1`. So `x_v x'_v ≥ 0` for all
   `v`, and `x_v x'_v = 1` on the `1 + 4 + |F|` vertices of `{t} ∪ S ∪ F` (pairwise disjoint: `t ∈ N`,
   `S ⊆ P`, `F ⊆ N ∖ {t}`). Hence `x·x' ≥ 5 + |F| ≥ 9`.
3. `x − x' ∈ K` is nonzero, so by (K1) `14 ≤ (x−x')·(x−x') = 32 − 2 x·x'`, i.e. `x·x' ≤ 9`
   (`dot_le_nine`). Together with step 2: `x·x' = 9`, `|F| = 4`, and `x_v x'_v = 0` for every `v`
   outside `{t} ∪ S ∪ F`. In particular `y := x − x'` has norm exactly 14.
4. Take `μ ∈ F`. As `μ ∈ N`, it has exactly 4 neighbours in `P`, at most 2 of them in `S` (Lemma 2,
   `μ ≠ t`). So there are two distinct vertices `a, b ∈ P ∖ S` adjacent to `μ`. Neither lies in
   `{t} ∪ S ∪ F` (they are in `P ∖ S`, and `t`, `F` are in `N`), so by step 3 `x'_a = x'_b = 0`, and
   `y_a = y_b = 1`.
5. By (K4) applied to the norm-14 vector `y`, the common neighbour `μ` of `a` and `b` has
   `y_μ = −1`. But `μ ∈ F ⊆ N ∩ N'`, so `y_μ = (−1) − (−1) = 0`. Contradiction. ∎

## 7. Lemma 6 (independent sets of neighbours)

For a vertex `t` let `I_k` be the number of independent `k`-subsets of `N(t)`. Then
`(k+1) I_{k+1} ≤ (14 − 2k) I_k`, and `I_4 ≤ 14·12·10·8 / 24 = 560`.

*Proof.* Let `S'` be an independent `k`-subset of `N(t)` and
`ext(S') = { s ∈ N(t) ∖ S' : s has no neighbour in S' }`. For every `s ∈ N(t)`:

    [s ∈ ext(S')] + [s ∈ S'] + |N(s) ∩ S'| ≤ 1.

(If `s ∈ S'` or `s ∈ ext(S')` then `|N(s) ∩ S'| = 0`. Otherwise `|N(s) ∩ S'| ≤ 1`, because the
vertices of `N(s) ∩ S'` are common neighbours of the adjacent vertices `s` and `t`, (G2).)
Summing over the 14 vertices `s ∈ N(t)`, and using
`Σ_{s∈N(t)} |N(s) ∩ S'| = Σ_{u∈S'} |N(u) ∩ N(t)| = k` (G2 again, `u` adjacent to `t`):
`|ext(S')| + 2k ≤ 14` (`card_extSet_le`).

The map `(S, s) ↦ (S ∖ {s}, s)` from the pairs (independent `(k+1)`-subset `S` of `N(t)`, `s ∈ S`)
to the pairs (independent `k`-subset `S'`, `s ∈ ext(S')`) is injective, so
`(k+1) I_{k+1} ≤ Σ_{S'} |ext(S')| ≤ (14 − 2k) I_k` (`card_indep_succ`). With `I_0 = 1`:
`I_1 ≤ 14`, `I_2 ≤ 84`, `I_3 ≤ 280`, `I_4 ≤ 560` (`card_indep_four_le`). ∎

## 8. Proof of the Theorem (`eight_mul_card_le`, `card_norm_sixteen_le`)

Let `T` be a finite set of norm-16 vectors. Consider the pairs `(x, t)` with `x ∈ T`, `t ∈ N(x)`
(the negative support): there are `8 |T|` of them (Lemma 1). Map `(x, t)` to `(t, N(t) ∩ P(x))`.
The second component is a 4-subset of `N(t)` (Lemma 1) and it is independent (it lies in `P(x)`).
By Theorem R the map is injective. By Lemma 6 and `|V| = 99` there are at most `99 · 560` pairs
(vertex `t`, independent 4-subset of `N(t)`). Hence `8 |T| ≤ 55440` and `|T| ≤ 6930`. ∎

Without Lemma 6 (all `C(14,4) = 1001` four-subsets of `N(t)`) the same proof gives
`|T| ≤ ⌊99 · 1001 / 8⌋ = 12387`.

## 9. What is proved where

| statement | by hand (this note) | Lean (`lean/Norm16.lean`, namespace `Conway99e`) | `norm16_check.py` |
|---|---|---|---|
| (G1)–(G3) | standard | `card_nbr`, `common_eq_one`, `common_le_one`, `common_le_two` | — |
| (K1), (K2), (K4) | earlier sections of the note | `Conway99.fourteen_le_norm`, `Conway99c.sq_add_seven_abs_le_neg_four`, `Conway99d.cn_minus_of_plus` (existing files) | — |
| Lemma 1 | §3 | `sixteen_core`, `str`, `norm_eq_sixteen_structure` | input of the script |
| Lemma 2, 3 | §4 | `card_nbrIn_le_two`, `card_Wset_le` | PART 1 (L3.i), (L4) |
| Lemma 4 | §4 | `five_le` | PART 1 (L3.ii), (L3.iii) |
| Lemma 5 | §5 | `no_clash` | PART 2 (L5.a), (L5.b) |
| Theorem R | §6 | `dot_le_nine`, `eq_of_root` | PART 1 (L6.4), PART 2 (L6): combinatorial steps only |
| Lemma 6 | §7 | `card_extSet_le`, `card_indep_succ`, `card_indep_four_le` | PART 3 |
| Theorem | §8 | `eight_mul_card_le`, `Conway99e.card_norm_sixteen_le`, `Conway99.card_norm_sixteen_le` | — |

Everything in the table is proved in Lean; nothing in the final bound depends on a computer
enumeration. The script is a redundant check of the combinatorial steps on the abstract
configurations (all 15750 labelled configurations for PART 1; all pairs of rooted configurations
and all bijections `S → S'` for PART 2). The steps that use the lattice ((K1) in step 3 and (K4) in
step 5 of §6) cannot be tested on abstract configurations, since no srg(99,14,1,2) is known; they
are covered by Lean only.

Output of `norm16_check.py`:

```
labelled configurations: 15750
PART 1 passed for all 15750 configurations x 16 roots.
   distribution of (e, n1, n0) over (configuration, root): {(6, 0, 1): 50400, (5, 2, 0): 201600}
isomorphism types (representatives for PART 2): 5
   type [[0, 1, 2, 3], [0, 1, 4, 5], [0, 2, 4, 6], [0, 3, 5, 6], [1, 2, 4, 7], [1, 3, 5, 7], [2, 3, 6, 7], [4, 5, 6, 7]]  roots by e: {6: 16}
   type [[0, 1, 2, 3], [0, 1, 4, 5], [0, 2, 4, 6], [0, 3, 5, 6], [1, 2, 4, 7], [1, 3, 5, 7], [2, 5, 6, 7], [3, 4, 6, 7]]  roots by e: {6: 8, 5: 8}
   type [[0, 1, 2, 3], [0, 1, 4, 5], [0, 2, 4, 6], [0, 3, 5, 6], [1, 2, 4, 7], [1, 3, 6, 7], [2, 5, 6, 7], [3, 4, 5, 7]]  roots by e: {6: 4, 5: 12}
   type [[0, 1, 2, 3], [0, 1, 4, 5], [0, 2, 4, 6], [0, 3, 5, 7], [1, 2, 4, 7], [1, 3, 5, 6], [2, 5, 6, 7], [3, 4, 6, 7]]  roots by e: {5: 16}
   type [[0, 1, 2, 3], [0, 1, 4, 5], [0, 2, 4, 6], [0, 3, 5, 7], [1, 2, 4, 7], [1, 3, 6, 7], [2, 5, 6, 7], [3, 4, 5, 6]]  roots by e: {5: 16}
PART 2 passed: 153600 (rooted pair, bijection S -> S') checked;
   distribution of |F| (common second neighbours): {4: 54080, 5: 80704, 6: 18816}
PART 3 passed: independent k-subsets of 7 disjoint edges, k = 0..4: [1, 14, 84, 280, 560]
Counting: 99 * 560 / 8 = 6930.0  (with C(14,4) = 1001 instead of 560: 12387.375)
```

## 10. Remarks

- The bound 6930 equals the bound that the "seed and closure" count of `norm16b.py` gives for the
  4-cube type alone (`1330560 / 192`); the present proof gives it for all norm-16 vectors together,
  so `U_8 = 148995` of §20.3 of the note can be replaced by `6930`.
- The proof uses the lattice twice (minimum norm 14, and the biplane structure of the norm-14
  vectors); a purely local count with `λ = 1`, `μ = 2` (as in `norm16b.py`) does not see these.
- General principle used in §6: two distinct norm-16 vectors have inner product at most 9, and a
  vertex where they have opposite signs would force the inner product to be at most 7 (by (K2) for
  the difference); here Lemma 5 excludes opposite signs directly, so only (K1) is needed.
