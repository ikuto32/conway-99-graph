import Mathlib
import TcDual
import TcIndex
import TcDet

/-!
# The group structure of the discriminant groups of the eigenlattices of an `srg(99,14,1,2)`

Lemma 1 of the note, group structure.  Let `A` be the adjacency matrix of a strongly regular graph
with parameters `(99, 14, 1, 2)`, `K = eigenLattice A (-4)`, `K'' = eigenLattice A 3` and
`a = rankSeven A = rank_{F_7} (A - 3 I + 3 J)`.  Then, as abelian groups,

* `Kᵛ / K ≃ ℤ/9 × (ℤ/7)^a` (`nonempty_discriminantGroup_neg_four_addEquiv`);
* `K''ᵛ / K'' ≃ ℤ/11 × (ℤ/7)^a` (`nonempty_discriminantGroup_three_addEquiv`).

Proof.  By `TcDual.lean` the discriminant group is the quotient of `ℤ^V` by
`divSubgroup Q N` (`Q = Q₁ A`, `N = 63`, resp. `Q = Q₂ A`, `N = 77`), and by `TcIndex.lean`
this subgroup is the intersection of the kernel of `v ↦ ∑ i, v i mod p` (`p = 9`, resp. `11`) and
of the kernel of `v ↦ Q̄ *ᵥ v̄` (reduction modulo `7`).  It is therefore the kernel of

  `sumRedHom p Q : ℤ^V → ℤ/p × range (v ↦ Q̄ *ᵥ v̄)`,

which is surjective because its range and its target both have `p * 7 ^ rank Q̄` elements
(`sumRedHom_surjective`).  The second factor is the column space of `Q̄`, an `F_7`-vector space of
dimension `rank Q̄ = a` (`rangeRedHomEquiv`).

General statements:

* `nonempty_addEquiv_of_ker_eq`: two surjective homomorphisms with the same kernel have isomorphic
  targets;
* `nonempty_addEquiv_of_ker_eq_inf`: a surjective homomorphism from `ℤ^V` with kernel
  `ker (sumHom V p) ⊓ divSubgroup Q 7`, `p` prime to `7`, has target `ℤ/p × (ℤ/7)^(rank Q̄)`.
-/

open Matrix

namespace Conway99T

/-! ## Two surjections with the same kernel -/

/-- Two surjective homomorphisms of additive groups with the same kernel have isomorphic
targets. -/
theorem nonempty_addEquiv_of_ker_eq {G D T : Type*} [AddCommGroup G] [AddCommGroup D]
    [AddCommGroup T] (f : G →+ D) (g : G →+ T) (hf : Function.Surjective f)
    (hg : Function.Surjective g) (h : f.ker = g.ker) : Nonempty (D ≃+ T) :=
  ⟨(QuotientAddGroup.quotientKerEquivOfSurjective f hf).symm.trans
    ((QuotientAddGroup.quotientAddEquivOfEq h).trans
      (QuotientAddGroup.quotientKerEquivOfSurjective g hg))⟩

variable {V : Type*} [Fintype V]

/-! ## The range of the reduction modulo `7` -/

/-- The range of `redHom Q` is, as an additive group, the column space of `Q` modulo `7`. -/
def rangeRedHomEquivRange (Q : Matrix V V ℤ) :
    (redHom Q).range ≃+ LinearMap.range (Q.map (Int.cast : ℤ → ZMod 7)).mulVecLin where
  toFun x := ⟨x.1, (mem_range_redHom Q x.1).1 x.2⟩
  invFun x := ⟨x.1, (mem_range_redHom Q x.1).2 x.2⟩
  left_inv _ := rfl
  right_inv _ := rfl
  map_add' _ _ := rfl

/-- The range of `redHom Q` is isomorphic to `(ℤ/7)^r`, with `r` the rank of `Q` modulo `7`. -/
theorem nonempty_rangeRedHom_addEquiv (Q : Matrix V V ℤ) :
    Nonempty ((redHom Q).range ≃+ (Fin (Q.map (Int.cast : ℤ → ZMod 7)).rank → ZMod 7)) := by
  have : Fact (Nat.Prime 7) := ⟨by norm_num⟩
  have hfin : Module.finrank (ZMod 7)
        (LinearMap.range (Q.map (Int.cast : ℤ → ZMod 7)).mulVecLin) =
      Module.finrank (ZMod 7) (Fin (Q.map (Int.cast : ℤ → ZMod 7)).rank → ZMod 7) := by
    rw [Module.finrank_fin_fun, Matrix.finrank_range_mulVecLin]
  exact ⟨(rangeRedHomEquivRange Q).trans (LinearEquiv.ofFinrankEq _ _ hfin).toAddEquiv⟩

/-- The range of `redHom Q` has `7 ^ r` elements, with `r` the rank of `Q` modulo `7`. -/
theorem natCard_range_redHom (Q : Matrix V V ℤ) :
    Nat.card (redHom Q).range = 7 ^ (Q.map (Int.cast : ℤ → ZMod 7)).rank := by
  rw [← AddSubgroup.index_ker, ← divSubgroup_seven_eq_ker, index_divSubgroup_seven]

/-! ## The sum of the coordinates modulo `p` together with the reduction modulo `7` -/

/-- The homomorphism `v ↦ (∑ i, v i mod p, Q̄ *ᵥ v̄)`, with values in `ℤ/p` times the range of the
reduction modulo `7`. -/
def sumRedHom (p : ℕ) (Q : Matrix V V ℤ) : (V → ℤ) →+ ZMod p × (redHom Q).range :=
  (sumHom V p).prod (redHom Q).rangeRestrict

theorem ker_sumRedHom (p : ℕ) (Q : Matrix V V ℤ) :
    (sumRedHom p Q).ker = (sumHom V p).ker ⊓ divSubgroup Q 7 := by
  rw [sumRedHom, AddMonoidHom.ker_prod, AddMonoidHom.ker_rangeRestrict, divSubgroup_seven_eq_ker]

variable [DecidableEq V] [Nonempty V]

/-- The index of `ker (sumHom V p) ⊓ divSubgroup Q 7` is `p * 7 ^ rank Q̄` if `p` is prime to
`7`. -/
theorem index_ker_sumHom_inf (p : ℕ) (hp : Nat.Coprime p 7) (Q : Matrix V V ℤ) :
    ((sumHom V p).ker ⊓ divSubgroup Q 7).index =
      p * 7 ^ (Q.map (Int.cast : ℤ → ZMod 7)).rank := by
  have h1 := index_ker_sumHom (V := V) p
  have h7 := index_divSubgroup_seven Q
  rw [index_inf_of_coprime, h1, h7]
  rw [h1, h7]
  exact Nat.Coprime.pow_right _ hp

/-- `sumRedHom p Q` is surjective if `p` is positive and prime to `7`: its range and its target
have the same number of elements. -/
theorem sumRedHom_surjective (p : ℕ) [NeZero p] (hp : Nat.Coprime p 7) (Q : Matrix V V ℤ) :
    Function.Surjective (sumRedHom p Q) := by
  have hfin : Finite (redHom Q).range := Finite.of_injective _ Subtype.val_injective
  rw [← AddMonoidHom.range_eq_top, ← AddSubgroup.card_eq_iff_eq_top, ← AddSubgroup.index_ker,
    ker_sumRedHom, index_ker_sumHom_inf p hp Q, Nat.card_prod, Nat.card_zmod,
    natCard_range_redHom]

/-- A surjective homomorphism from `ℤ^V` whose kernel is the subgroup of the `v` with
`p ∣ ∑ i, v i` and `7 ∣ Q *ᵥ v` (`p` positive and prime to `7`) has target `ℤ/p × (ℤ/7)^r`, with
`r` the rank of `Q` modulo `7`. -/
theorem nonempty_addEquiv_of_ker_eq_inf {D : Type*} [AddCommGroup D] (p : ℕ) [NeZero p]
    (hp : Nat.Coprime p 7) (Q : Matrix V V ℤ) (f : (V → ℤ) →+ D) (hf : Function.Surjective f)
    (hker : f.ker = (sumHom V p).ker ⊓ divSubgroup Q 7) :
    Nonempty (D ≃+ ZMod p × (Fin (Q.map (Int.cast : ℤ → ZMod 7)).rank → ZMod 7)) := by
  obtain ⟨e₁⟩ := nonempty_addEquiv_of_ker_eq f (sumRedHom p Q) hf (sumRedHom_surjective p hp Q)
    (hker.trans (ker_sumRedHom p Q).symm)
  obtain ⟨e₂⟩ := nonempty_rangeRedHom_addEquiv Q
  exact ⟨e₁.trans ((AddEquiv.refl (ZMod p)).prodCongr e₂)⟩

omit [Nonempty V]

/-! ## The discriminant groups -/

/-- Lemma 1 of the note, group structure for K. -/
theorem nonempty_discriminantGroup_neg_four_addEquiv {A : Matrix V V ℤ}
    (hA : Conway99.IsTarget A) (hcard : Fintype.card V = 99) :
    Nonempty ((eigenLattice A (-4)).DiscriminantGroup ≃+
      ZMod 9 × (Fin (rankSeven A) → ZMod 7)) := by
  have : Nonempty V := Fintype.card_pos_iff.mp (by rw [hcard]; norm_num)
  have hN : (63 : ℤ) ≠ 0 := by norm_num
  have hQ : ∀ m ∈ eigenModule A (-4), Q₁ A *ᵥ m = (63 : ℤ) • m := fun m hm => Q₁_mulVec hA hm
  rw [rankSeven_eq, ← rank_Q₁_map]
  refine nonempty_addEquiv_of_ker_eq_inf 9 (by norm_num) (Q₁ A)
    (dualMap hN (Q₁_isSymm hA) (mul_Q₁ hA) hQ).toAddMonoidHom
    (dualMap_surjective hN (Q₁_isSymm hA) (mul_Q₁ hA) hQ) ?_
  rw [ker_dualMap, divSubgroup_sixtythree, divSubgroup_Q₁_nine]

/-- Lemma 1 of the note, group structure for K''. -/
theorem nonempty_discriminantGroup_three_addEquiv {A : Matrix V V ℤ}
    (hA : Conway99.IsTarget A) (hcard : Fintype.card V = 99) :
    Nonempty ((eigenLattice A 3).DiscriminantGroup ≃+
      ZMod 11 × (Fin (rankSeven A) → ZMod 7)) := by
  have : Nonempty V := Fintype.card_pos_iff.mp (by rw [hcard]; norm_num)
  have hN : (77 : ℤ) ≠ 0 := by norm_num
  have hQ : ∀ m ∈ eigenModule A 3, Q₂ A *ᵥ m = (77 : ℤ) • m := fun m hm => Q₂_mulVec hA hm
  rw [rankSeven_eq, ← rank_Q₂_map]
  refine nonempty_addEquiv_of_ker_eq_inf 11 (by norm_num) (Q₂ A)
    (dualMap hN (Q₂_isSymm hA) (mul_Q₂ hA) hQ).toAddMonoidHom
    (dualMap_surjective hN (Q₂_isSymm hA) (mul_Q₂ hA) hQ) ?_
  rw [ker_dualMap, divSubgroup_seventyseven, divSubgroup_Q₂_eleven]

end Conway99T

#print axioms Conway99T.nonempty_discriminantGroup_neg_four_addEquiv
#print axioms Conway99T.nonempty_discriminantGroup_three_addEquiv
