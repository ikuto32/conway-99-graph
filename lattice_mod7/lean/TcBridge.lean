import Mathlib
import TauCeti.Combinatorics.SimpleGraph.StronglyRegular.Spectrum
import ShortVector
import ShortVector2
import ModSeven
import Screen
import Outside

/-!
# Bridge to `SimpleGraph.IsSRGWith`

The base files of this directory state everything for an integer matrix `A` satisfying
`IsTarget A` (entries `0/1`, symmetric, zero diagonal, `A * A = 12 • 1 - A + 2 • J`).
This file connects that hypothesis with Mathlib's `SimpleGraph.IsSRGWith 99 14 1 2`, using the
strongly regular equation of Tau Ceti (`SimpleGraph.isSRGWith_iff_adjMatrix_sq_eq`), and restates
the main results for graphs.

* `Conway99T.adjMatrix_facts`: the adjacency matrix of an `srg(99,14,1,2)` satisfies the four
  conditions of `IsTarget`.
* `Conway99T.exists_graph_of_isTarget`: conversely a matrix on 99 points satisfying them is the
  adjacency matrix of an `srg(99,14,1,2)`.  So the two formulations are equivalent.
* `Conway99T.fourteen_le_norm`, `even_norm`, `twelve_le_norm_three`, `two_mul_rank_le`,
  `induced_rank_le`, `card_outside_one`, `card_outside_zero`: the results of the base files for a
  graph `G` with `G.IsSRGWith 99 14 1 2`.

Compile with `bash build_tauceti.sh` (needs a Lake project that has Tau Ceti as a dependency).
-/

open Matrix

namespace Conway99T

variable {V : Type*} [Fintype V] [DecidableEq V]

section Bridge

variable (G : SimpleGraph V) [DecidableRel G.Adj]

/-- The adjacency matrix of an `srg(99,14,1,2)` satisfies the four conditions of `IsTarget`. -/
theorem adjMatrix_facts (h : G.IsSRGWith 99 14 1 2) :
    (∀ i j, G.adjMatrix ℤ i j = 0 ∨ G.adjMatrix ℤ i j = 1) ∧ (G.adjMatrix ℤ).IsSymm ∧
    (∀ i, G.adjMatrix ℤ i i = 0) ∧
    G.adjMatrix ℤ * G.adjMatrix ℤ =
      (12 : ℤ) • (1 : Matrix V V ℤ) - G.adjMatrix ℤ + (2 : ℤ) • Matrix.of (fun _ _ => (1 : ℤ)) := by
  refine ⟨fun i j => ?_, G.isSymm_adjMatrix, fun i => by simp, ?_⟩
  · by_cases hij : G.Adj i j <;> simp [SimpleGraph.adjMatrix_apply, hij]
  · have hsq := ((SimpleGraph.isSRGWith_iff_adjMatrix_sq_eq (R := ℤ)).1 h).2
    rw [sq] at hsq
    rw [hsq]
    push_cast
    module

theorem isTarget (h : G.IsSRGWith 99 14 1 2) : Conway99.IsTarget (G.adjMatrix ℤ) := by
  obtain ⟨a, b, c, d⟩ := adjMatrix_facts G h
  exact ⟨a, b, c, d⟩

theorem isTarget_b (h : G.IsSRGWith 99 14 1 2) : Conway99b.IsTarget (G.adjMatrix ℤ) := by
  obtain ⟨a, b, c, d⟩ := adjMatrix_facts G h
  exact ⟨a, b, c, d⟩

theorem isTarget_c (h : G.IsSRGWith 99 14 1 2) : Conway99c.IsTarget (G.adjMatrix ℤ) := by
  obtain ⟨a, b, c, d⟩ := adjMatrix_facts G h
  exact ⟨a, b, c, d⟩

theorem isTarget_mod7 (h : G.IsSRGWith 99 14 1 2) : Conway99Mod7.IsTarget (G.adjMatrix ℤ) := by
  obtain ⟨a, b, c, d⟩ := adjMatrix_facts G h
  exact ⟨a, b, c, d⟩

theorem isTarget_screen (h : G.IsSRGWith 99 14 1 2) :
    Conway99Screen.IsTarget (G.adjMatrix ℤ) := by
  obtain ⟨a, b, c, d⟩ := adjMatrix_facts G h
  exact ⟨a, b, c, d⟩

end Bridge

/-- Conversely, a matrix on 99 points satisfying the conditions of `IsTarget` is the adjacency
matrix of a strongly regular graph with parameters `(99, 14, 1, 2)`. -/
theorem exists_graph_of_isTarget {A : Matrix V V ℤ} (hA : Conway99.IsTarget A)
    (hcard : Fintype.card V = 99) :
    ∃ (G : SimpleGraph V) (_ : DecidableRel G.Adj), G.IsSRGWith 99 14 1 2 ∧ G.adjMatrix ℤ = A := by
  have hadj : A.IsAdjMatrix := ⟨hA.entries, hA.symm, hA.diag⟩
  have hmat : hadj.toGraph.adjMatrix ℤ = A := by
    ext i j
    rw [SimpleGraph.adjMatrix_apply]
    rcases hA.entries i j with h0 | h1
    · simp [Matrix.IsAdjMatrix.toGraph, h0]
    · simp [Matrix.IsAdjMatrix.toGraph, h1]
  refine ⟨hadj.toGraph, inferInstance, ?_, hmat⟩
  rw [SimpleGraph.isSRGWith_iff_adjMatrix_sq_eq (R := ℤ)]
  refine ⟨hcard, ?_⟩
  rw [hmat, sq, hA.sq]
  push_cast
  module

section Results

variable (G : SimpleGraph V) [DecidableRel G.Adj]

/-- In an `srg(99,14,1,2)`, a nonzero integer eigenvector for the eigenvalue `-4` has squared
norm at least `14`. -/
theorem fourteen_le_norm (h : G.IsSRGWith 99 14 1 2) {x : V → ℤ}
    (hx : G.adjMatrix ℤ *ᵥ x = (-4 : ℤ) • x) (hne : x ≠ 0) : 14 ≤ x ⬝ᵥ x :=
  Conway99.fourteen_le_norm (isTarget G h) hx hne

/-- Integer eigenvectors for an eigenvalue other than `14` have even squared norm. -/
theorem even_norm (h : G.IsSRGWith 99 14 1 2) {x : V → ℤ} {c : ℤ}
    (hx : G.adjMatrix ℤ *ᵥ x = c • x) (hc : c ≠ 14) : Even (x ⬝ᵥ x) :=
  Conway99b.even_norm (isTarget_b G h) hx hc

/-- A nonzero integer eigenvector for the eigenvalue `3` has squared norm at least `12`. -/
theorem twelve_le_norm_three (h : G.IsSRGWith 99 14 1 2) {x : V → ℤ}
    (hx : G.adjMatrix ℤ *ᵥ x = (3 : ℤ) • x) (hne : x ≠ 0) : 12 ≤ x ⬝ᵥ x :=
  Conway99b.twelve_le_norm_three (isTarget_b G h) hx hne

/-- `rank_{F_7}(A - 3I + 3J) ≤ 49`. -/
theorem two_mul_rank_le (h : G.IsSRGWith 99 14 1 2) :
    2 * ((G.adjMatrix ℤ - (3 : ℤ) • (1 : Matrix V V ℤ)
      + (3 : ℤ) • Matrix.of (fun _ _ : V => (1 : ℤ))).map (Int.cast : ℤ → ZMod 7)).rank ≤ 99 :=
  Conway99Mod7.two_mul_rank_le (isTarget_mod7 G h) h.card

/-- The mod 7 screen for induced subgraphs: if `H = G.induce s` for an `srg(99,14,1,2)` graph
`G`, then `rank_{F_7}(A_H - 3I + 3J) ≤ 49`. -/
theorem induced_rank_le (h : G.IsSRGWith 99 14 1 2) (s : Set V) [DecidablePred (· ∈ s)] :
    (((G.induce s).adjMatrix ℤ - (3 : ℤ) • (1 : Matrix s s ℤ)
      + (3 : ℤ) • Matrix.of (fun _ _ : s => (1 : ℤ))).map (Int.cast : ℤ → ZMod 7)).rank ≤ 49 := by
  have hsub : (G.induce s).adjMatrix ℤ = (G.adjMatrix ℤ).submatrix Subtype.val Subtype.val := by
    ext i j
    simp [SimpleGraph.adjMatrix_apply]
  rw [hsub]
  exact Conway99Screen.induced_rank_le (isTarget_screen G h) h.card Subtype.val
    Subtype.val_injective

/-- For a norm 14 eigenvector `x`, exactly 70 vertices outside its support have one neighbour
with `x = 1` (and then also one with `x = -1`, by `Conway99c.outside_eq_and_le_one`). -/
theorem card_outside_one (h : G.IsSRGWith 99 14 1 2) {x : V → ℤ}
    (hx : G.adjMatrix ℤ *ᵥ x = (-4 : ℤ) • x) (h14 : x ⬝ᵥ x = 14) :
    (Finset.univ.filter fun u =>
      x u = 0 ∧ ∑ w, G.adjMatrix ℤ u w * Conway99c.posInd x w = 1).card = 70 :=
  Conway99c.card_outside_one (isTarget_c G h) hx h14

/-- For a norm 14 eigenvector `x`, exactly 15 vertices have no neighbour in its support. -/
theorem card_outside_zero (h : G.IsSRGWith 99 14 1 2) {x : V → ℤ}
    (hx : G.adjMatrix ℤ *ᵥ x = (-4 : ℤ) • x) (h14 : x ⬝ᵥ x = 14) :
    (Finset.univ.filter fun u =>
      x u = 0 ∧ ∑ w, G.adjMatrix ℤ u w * Conway99c.posInd x w = 0).card = 15 :=
  Conway99c.card_outside_zero (isTarget_c G h) h.card hx h14

end Results

end Conway99T

#print axioms Conway99T.adjMatrix_facts
#print axioms Conway99T.exists_graph_of_isTarget
#print axioms Conway99T.fourteen_le_norm
#print axioms Conway99T.induced_rank_le
#print axioms Conway99T.card_outside_zero
