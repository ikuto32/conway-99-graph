import Mathlib
import TcMain
import TcDual
import TcIndex

/-!
# The determinants of the eigenlattices of an `srg(99,14,1,2)`

Lemmas 1 and 2 of the note.  Let `A` be the adjacency matrix of a strongly regular graph with
parameters `(99, 14, 1, 2)`, `K = eigenLattice A (-4)`, `K'' = eigenLattice A 3`, and

  `a = rank_{F_7} (A - 3 I + 3 J)`   (`Conway99T.rankSeven A`).

Then

* `det K = 9 * 7 ^ a` and `det K'' = 11 * 7 ^ a`
  (`determinant_neg_four_eq`, `determinant_three_eq`);
* `a` is even (`even_rankSeven`: Milgram's formula for `K`; `even_rankSeven'`: the same
  conclusion from `K''`), and `4 ≤ a ≤ 44` (`four_le_rankSeven`: Minkowski's bound for `K`;
  `rankSeven_le`: the discriminant group of `K` has rank at most `44`).

The proof of the determinant formula: the discriminant group of `K` is `ℤ^V` modulo the vectors
`v` with `Q₁ v ∈ 63 ℤ^V` (`TcDual.lean`; this uses that `K` is a direct summand of the unimodular
lattice `ℤ^V`), and the index of that subgroup is the product of its `3`-part, `9`, and its
`7`-part, `7 ^ rank_{F_7}(Q₁) = 7 ^ a` (`TcIndex.lean`).

The sharper bounds `16 ≤ a ≤ 42` of the note (Blichfeldt's bound on the Hermite constant and the
non-split type of the form over `F_7`) are proved in `TcBounds.lean`.
-/

open Matrix

namespace Conway99T

variable {V : Type*} [Fintype V] [DecidableEq V]

/-- `a = rank_{F_7} (A - 3 I + 3 J)`. -/
noncomputable def rankSeven (A : Matrix V V ℤ) : ℕ :=
  ((A - (3 : ℤ) • (1 : Matrix V V ℤ)
    + (3 : ℤ) • Matrix.of (fun _ _ : V => (1 : ℤ))).map (Int.cast : ℤ → ZMod 7)).rank

omit [Fintype V] in
theorem rankSeven_eq (A : Matrix V V ℤ) :
    rankSeven A = ((Conway99Mod7.N A).map (Int.cast : ℤ → ZMod 7)).rank := rfl

section Matrix

variable {A : Matrix V V ℤ}

/-- **Lemma 1**: the discriminant of the `(-4)`-eigenlattice is `9 * 7 ^ a`. -/
theorem discriminant_neg_four_eq (hA : Conway99.IsTarget A) (hcard : Fintype.card V = 99) :
    (eigenLattice A (-4)).discriminant = 9 * 7 ^ rankSeven A := by
  have : Nonempty V := Fintype.card_pos_iff.mp (by rw [hcard]; norm_num)
  rw [discriminant_eq_index (N := 63) (by norm_num) (Q₁_isSymm hA) (mul_Q₁ hA)
    (fun m hm => Q₁_mulVec hA hm), index_divSubgroup_Q₁, rankSeven_eq]

/-- **Lemma 2**: the discriminant of the `3`-eigenlattice is `11 * 7 ^ a`. -/
theorem discriminant_three_eq (hA : Conway99.IsTarget A) (hcard : Fintype.card V = 99) :
    (eigenLattice A 3).discriminant = 11 * 7 ^ rankSeven A := by
  have : Nonempty V := Fintype.card_pos_iff.mp (by rw [hcard]; norm_num)
  rw [discriminant_eq_index (N := 77) (by norm_num) (Q₂_isSymm hA) (mul_Q₂ hA)
    (fun m hm => Q₂_mulVec hA hm), index_divSubgroup_Q₂, rankSeven_eq]

/-- **Lemma 1**, for the determinant: `det K = 9 * 7 ^ a`. -/
theorem determinant_neg_four_eq (hA : Conway99.IsTarget A) (hcard : Fintype.card V = 99) :
    (eigenLattice A (-4)).determinant = 9 * 7 ^ rankSeven A := by
  rw [determinant_eq_discriminant, discriminant_neg_four_eq hA hcard]
  push_cast
  rfl

/-- **Lemma 2**, for the determinant: `det K'' = 11 * 7 ^ a`. -/
theorem determinant_three_eq (hA : Conway99.IsTarget A) (hcard : Fintype.card V = 99) :
    (eigenLattice A 3).determinant = 11 * 7 ^ rankSeven A := by
  rw [determinant_eq_discriminant, discriminant_three_eq hA hcard]
  push_cast
  rfl

/-- **`a` is even** (Milgram's formula for the `(-4)`-eigenlattice). -/
theorem even_rankSeven (hA : Conway99.IsTarget A) (hcard : Fintype.card V = 99) :
    Even (rankSeven A) := by
  have hc : (-4 : ℤ) ≠ 14 := by norm_num
  have hsign := gaussSign_eigenLattice hA hc
  rw [finrank_eigenModule_neg_four hA hcard] at hsign
  have h4 : ((44 : ℕ) : ZMod 8) = 4 := by decide
  rw [h4] at hsign
  have hc' : Nat.card ((eigenLattice A (-4)).discriminantQuadraticModule
      (isEven_eigenLattice hA hc)) = 3 ^ 2 * 7 ^ rankSeven A := by
    rw [natCard_discriminantQuadraticModule hA hc, discriminant_neg_four_eq hA hcard]
    norm_num
  have h := even_add_of_card_three_seven _
    (TauCeti.IntegralLattice.isNondegenerate_discriminantQuadraticModule _ _) hc' hsign
  exact (Nat.even_add.mp h).mp even_two

/-- **`a` is even**, second proof (Milgram's formula for the `3`-eigenlattice). -/
theorem even_rankSeven' (hA : Conway99.IsTarget A) (hcard : Fintype.card V = 99) :
    Even (rankSeven A) := by
  have hc : (3 : ℤ) ≠ 14 := by norm_num
  have hsign := gaussSign_eigenLattice hA hc
  rw [finrank_eigenModule_three hA hcard] at hsign
  have h6 : ((54 : ℕ) : ZMod 8) = 6 := by decide
  rw [h6] at hsign
  have hc' : Nat.card ((eigenLattice A 3).discriminantQuadraticModule
      (isEven_eigenLattice hA hc)) = 7 ^ rankSeven A * 11 ^ 1 := by
    rw [natCard_discriminantQuadraticModule hA hc, discriminant_three_eq hA hcard]
    ring
  have h := odd_add_of_card_seven_eleven _
    (TauCeti.IntegralLattice.isNondegenerate_discriminantQuadraticModule _ _) hc' hsign
  by_contra hodd
  rw [Nat.not_even_iff_odd] at hodd
  exact (Nat.not_even_iff_odd.mpr h) (hodd.add_odd odd_one)

/-- `4 ≤ a` (Minkowski's bound `det K ≥ 5153`). -/
theorem four_le_rankSeven (hA : Conway99.IsTarget A) (hcard : Fintype.card V = 99) :
    4 ≤ rankSeven A := by
  have hdet := determinant_neg_four_lower_bound_sharp hA (finrank_eigenModule_neg_four hA hcard)
  rw [determinant_neg_four_eq hA hcard] at hdet
  have hnat : 5153 ≤ 9 * 7 ^ rankSeven A := by exact_mod_cast hdet
  by_contra hlt
  have h3 : 7 ^ rankSeven A ≤ 7 ^ 3 := Nat.pow_le_pow_right (by norm_num) (by omega)
  norm_num at h3
  omega

/-- `a ≤ 44` (the discriminant of `K` divides `63 ^ 44`). -/
theorem rankSeven_le (hA : Conway99.IsTarget A) (hcard : Fintype.card V = 99) :
    rankSeven A ≤ 44 := by
  have hdvd := discriminant_neg_four_dvd hA hcard
  rw [finrank_eigenModule_neg_four hA hcard, discriminant_neg_four_eq hA hcard] at hdvd
  have h7 : 7 ^ rankSeven A ∣ 3 ^ 88 * 7 ^ 44 :=
    (Dvd.intro_left 9 rfl).trans (hdvd.trans (by norm_num))
  have hcop : Nat.Coprime (7 ^ rankSeven A) (3 ^ 88) :=
    Nat.Coprime.pow _ _ (by norm_num)
  exact (Nat.pow_dvd_pow_iff_le_right (by norm_num : 1 < 7)).mp (hcop.dvd_of_dvd_mul_left h7)

end Matrix

section Graph

variable (G : SimpleGraph V) [DecidableRel G.Adj]

/-- **The determinants of the eigenlattices of an `srg(99,14,1,2)`.**  With
`a = rank_{F_7}(A - 3I + 3J)`: `det K = 9 * 7 ^ a`, `det K'' = 11 * 7 ^ a`, `a` is even and
`4 ≤ a ≤ 44`. -/
theorem determinant_eigenLattices (h : G.IsSRGWith 99 14 1 2) :
    (eigenLattice (G.adjMatrix ℤ) (-4)).determinant = 9 * 7 ^ rankSeven (G.adjMatrix ℤ) ∧
    (eigenLattice (G.adjMatrix ℤ) 3).determinant = 11 * 7 ^ rankSeven (G.adjMatrix ℤ) ∧
    Even (rankSeven (G.adjMatrix ℤ)) ∧
    4 ≤ rankSeven (G.adjMatrix ℤ) ∧ rankSeven (G.adjMatrix ℤ) ≤ 44 := by
  have hA := isTarget G h
  exact ⟨determinant_neg_four_eq hA h.card, determinant_three_eq hA h.card,
    even_rankSeven hA h.card, four_le_rankSeven hA h.card, rankSeven_le hA h.card⟩

end Graph

end Conway99T

#print axioms Conway99T.determinant_neg_four_eq
#print axioms Conway99T.determinant_three_eq
#print axioms Conway99T.even_rankSeven
#print axioms Conway99T.even_rankSeven'
#print axioms Conway99T.four_le_rankSeven
#print axioms Conway99T.rankSeven_le
#print axioms Conway99T.determinant_eigenLattices
