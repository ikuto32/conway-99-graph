import Mathlib
import TcDet
import TcModSevenKernel

/-!
# The Smith normal form of `A + 4 I`: the `7`-part

Let `A` be the adjacency matrix of a strongly regular graph with parameters `(99, 14, 1, 2)`
(hypothesis `Conway99.IsTarget A`, `Fintype.card V = 99`) and `a = rankSeven A`.  The remark of
the note: the Smith normal form of `A + 4 I` has `a + 1` invariant factors prime to `7`,
`54 - a` invariant factors divisible by `7` exactly once, and `44` zeros.

Formally, for every `snf : Module.Basis.SmithNormalForm (range (A + 4 I)) ι n` (a pair of bases
of `ℤ^V` and of the image of `A + 4 I` in which the inclusion is diagonal, with diagonal entries
`snf.a i`):

* `smithNormalForm_add_four`: `n = 55` (so `99 - 55 = 44` zeros), every `snf.a i` divides `126`,
  exactly `a + 1` of the `snf.a i` are prime to `7`, and the remaining `54 - a` are divisible
  by `7`;
* `not_fortynine_dvd`: no `snf.a i` is divisible by `49`;
* `exists_smithNormalForm_add_four`, `nonempty_smithNormalForm_add_four`: such a diagonal form
  exists.

Ingredients:

* `add_four_mul_sub`: `(A + 4 I)(21 I - A) = 126 I - 2 Q₁`, hence
  `smul_mem_range_of_Q₁_mulVec_eq_zero`: `126 w` is in the image of `A + 4 I` as soon as
  `Q₁ w = 0`;
* `Q₁_mul_add_four`: `Q₁ (A + 4 I) = 0`;
* `finrank_range_add_four`: the image of `A + 4 I` has rank `99 - 44 = 55`;
* `linearIndependent_redLin_basis`: the reduction modulo `7` of a basis of `ℤ^V` is linearly
  independent over `F_7`;
* `range_Mbar_eq_span`: the image of `M̄ = A - 3 I = A + 4 I (mod 7)` is spanned by the reductions
  of the basis vectors `bM (f i)` with `7 ∤ a i`; its dimension is `a + 1` (`rank_Mbar`).
-/

open Matrix

namespace Conway99T

/-- The reduction modulo `7` of a basis of `ℤ^V` is linearly independent over `F_7`. -/
theorem linearIndependent_redLin_basis {V : Type*} [Finite V] {ι : Type*}
    (b : Module.Basis ι ℤ (V → ℤ)) :
    LinearIndependent (ZMod 7) fun j => redLin V (b j) := by
  classical
  have : Finite ι := Module.Finite.finite_basis b
  cases nonempty_fintype ι
  rw [Fintype.linearIndependent_iff]
  intro g hg i
  let t : ι → ℤ := fun j => (g j).cast
  have ht : ∀ j, ((t j : ℤ) : ZMod 7) = g j := fun j => ZMod.intCast_zmod_cast (g j)
  have hx : redLin V (∑ j, t j • b j) = 0 := by
    rw [← hg]
    simp only [map_sum, redLin_zsmul, ht]
  obtain ⟨w, hw⟩ := redLin_eq_zero_iff.mp hx
  have hrepr : b.repr (∑ j, t j • b j) i = t i := congrFun (b.repr_sum_self t) i
  have h7 : t i = 7 * b.repr w i := by
    rw [← hrepr, hw, map_smul]
    simp
  have h70 : (7 : ZMod 7) = 0 := by decide
  rw [← ht i, h7]
  push_cast
  rw [h70, zero_mul]

variable {V : Type*} [Fintype V] [DecidableEq V] {A : Matrix V V ℤ}

/-! ## Matrix identities -/

/-- `(A + 4 I)(21 I - A) = 126 I - 2 Q₁`. -/
theorem add_four_mul_sub (hA : Conway99.IsTarget A) :
    (A + (4 : ℤ) • (1 : Matrix V V ℤ)) * ((21 : ℤ) • (1 : Matrix V V ℤ) - A) =
      (126 : ℤ) • (1 : Matrix V V ℤ) - (2 : ℤ) • Q₁ A := by
  simp only [Q₁, Matrix.add_mul, Matrix.mul_sub, Matrix.mul_smul, Matrix.smul_mul,
    Matrix.mul_one, Matrix.one_mul, hA.sq]
  module

/-- `Q₁ (A + 4 I) = 0`. -/
theorem Q₁_mul_add_four (hA : Conway99.IsTarget A) :
    Q₁ A * (A + (4 : ℤ) • (1 : Matrix V V ℤ)) = 0 := by
  have h : (A + (4 : ℤ) • (1 : Matrix V V ℤ)) * Q₁ A = 0 := by
    rw [Matrix.add_mul, mul_Q₁ hA, Matrix.smul_mul, Matrix.one_mul]
    module
  have ht := congrArg Matrix.transpose h
  rwa [Matrix.transpose_mul, Matrix.transpose_add, Matrix.transpose_smul, Matrix.transpose_one,
    (Q₁_isSymm hA).eq, hA.symm.eq, Matrix.transpose_zero] at ht

/-- `Q₁` kills the image of `A + 4 I`. -/
theorem Q₁_mulVec_eq_zero_of_mem_range (hA : Conway99.IsTarget A) {w : V → ℤ}
    (hw : w ∈ LinearMap.range (A + (4 : ℤ) • (1 : Matrix V V ℤ)).mulVecLin) :
    Q₁ A *ᵥ w = 0 := by
  obtain ⟨x, rfl⟩ := hw
  rw [Matrix.mulVecLin_apply, Matrix.mulVec_mulVec, Q₁_mul_add_four hA, Matrix.zero_mulVec]

/-- Every vector orthogonal to the (-4)-eigenlattice (equivalently, killed by `Q₁`) has its
126-fold multiple in the image of `A + 4 I`. -/
theorem smul_mem_range_of_Q₁_mulVec_eq_zero (hA : Conway99.IsTarget A) {w : V → ℤ}
    (hw : Q₁ A *ᵥ w = 0) :
    (126 : ℤ) • w ∈ LinearMap.range (A + (4 : ℤ) • (1 : Matrix V V ℤ)).mulVecLin := by
  refine ⟨((21 : ℤ) • (1 : Matrix V V ℤ) - A) *ᵥ w, ?_⟩
  rw [Matrix.mulVecLin_apply, Matrix.mulVec_mulVec, add_four_mul_sub hA, Matrix.sub_mulVec,
    Matrix.smul_mulVec, Matrix.smul_mulVec, Matrix.one_mulVec, hw, smul_zero, sub_zero]

/-! ## The rank of `A + 4 I` -/

/-- The kernel of `A + 4 I` is the `(-4)`-eigenmodule. -/
theorem ker_add_four (A : Matrix V V ℤ) :
    LinearMap.ker (A + (4 : ℤ) • (1 : Matrix V V ℤ)).mulVecLin = eigenModule A (-4) := by
  ext x
  rw [LinearMap.mem_ker, Matrix.mulVecLin_apply, mem_eigenModule, Matrix.add_mulVec,
    Matrix.smul_mulVec, Matrix.one_mulVec, neg_smul, add_eq_zero_iff_eq_neg]

/-- The image of `A + 4 I` has rank `55 = 99 - 44`. -/
theorem finrank_range_add_four (hA : Conway99.IsTarget A) (hcard : Fintype.card V = 99) :
    Module.finrank ℤ (LinearMap.range (A + (4 : ℤ) • (1 : Matrix V V ℤ)).mulVecLin) = 55 := by
  have h := (A + (4 : ℤ) • (1 : Matrix V V ℤ)).mulVecLin.finrank_range_add_finrank_ker
  rw [ker_add_four, finrank_eigenModule_neg_four hA hcard, Module.finrank_pi, hcard] at h
  omega

/-! ## Reduction modulo `7` -/

omit [Fintype V] in
/-- `A + 4 I` and `A - 3 I` have the same reduction modulo `7`. -/
theorem map_add_four (A : Matrix V V ℤ) :
    (A + (4 : ℤ) • (1 : Matrix V V ℤ)).map (Int.cast : ℤ → ZMod 7) = Mbar A := by
  ext i j
  have h4 : (4 : ZMod 7) = -3 := by decide
  simp only [Mbar, Matrix.map_apply, Matrix.add_apply, Matrix.sub_apply, Matrix.smul_apply,
    smul_eq_mul]
  push_cast
  rw [h4]
  ring

/-- Reduction modulo `7` intertwines `A + 4 I` and `M̄`. -/
theorem redLin_add_four_mulVec (A : Matrix V V ℤ) (x : V → ℤ) :
    redLin V ((A + (4 : ℤ) • (1 : Matrix V V ℤ)) *ᵥ x) = Mbar A *ᵥ redLin V x := by
  rw [redLin_mulVec, map_add_four]

/-! ## Diagonal forms of the image of `A + 4 I` -/

section Smith

variable {ι : Type*} {n : ℕ}
  (snf : Module.Basis.SmithNormalForm
    (LinearMap.range (A + (4 : ℤ) • (1 : Matrix V V ℤ)).mulVecLin) ι n)

/-- The diagonal entries are nonzero. -/
theorem snf_a_ne_zero (i : Fin n) : snf.a i ≠ 0 := by
  intro h
  have h1 := snf.snf i
  rw [h, zero_smul] at h1
  exact snf.bN.ne_zero i (Subtype.ext h1)

/-- The diagonal entries divide `126`. -/
theorem snf_a_dvd (hA : Conway99.IsTarget A) (i : Fin n) : snf.a i ∣ 126 := by
  have hQ : Q₁ A *ᵥ snf.bM (snf.f i) = 0 := by
    have h1 := Q₁_mulVec_eq_zero_of_mem_range hA (snf.bN i).2
    rw [snf.snf i, Matrix.mulVec_smul] at h1
    exact (smul_eq_zero.mp h1).resolve_left (snf_a_ne_zero snf i)
  have hmem := smul_mem_range_of_Q₁_mulVec_eq_zero hA hQ
  have h := snf.repr_apply_embedding_eq_repr_smul ⟨_, hmem⟩ (i := i)
  have hr : snf.bN.repr (snf.a i • ⟨_, hmem⟩) i = snf.a i * snf.bN.repr ⟨_, hmem⟩ i := by
    rw [map_smul, Finsupp.smul_apply, smul_eq_mul]
  have hl : snf.bM.repr ((126 : ℤ) • snf.bM (snf.f i)) (snf.f i) = 126 := by
    rw [map_smul, Finsupp.smul_apply, Module.Basis.repr_self, Finsupp.single_eq_same,
      smul_eq_mul, mul_one]
  exact ⟨_, (hl.symm.trans h).trans hr⟩

/-- The image of `M̄` is spanned by the reductions of the basis vectors `bM (f i)` for which
`7 ∤ a i`. -/
theorem range_Mbar_eq_span :
    LinearMap.range (Mbar A).mulVecLin = Submodule.span (ZMod 7)
      (Set.range fun i : {i : Fin n // ¬ (7 : ℤ) ∣ snf.a i} =>
        redLin V (snf.bM (snf.f i))) := by
  have : Fact (Nat.Prime 7) := ⟨by norm_num⟩
  have hcast : ∀ d : ℤ, ((d : ℤ) : ZMod 7) = 0 ↔ (7 : ℤ) ∣ d := fun d => by
    exact_mod_cast ZMod.intCast_zmod_eq_zero_iff_dvd d 7
  apply le_antisymm
  · rintro _ ⟨y, rfl⟩
    obtain ⟨x, rfl⟩ := redLin_surjective y
    rw [Matrix.mulVecLin_apply, ← redLin_add_four_mulVec]
    have hmem : (A + (4 : ℤ) • (1 : Matrix V V ℤ)) *ᵥ x ∈
        LinearMap.range (A + (4 : ℤ) • (1 : Matrix V V ℤ)).mulVecLin := ⟨x, rfl⟩
    have h : (A + (4 : ℤ) • (1 : Matrix V V ℤ)) *ᵥ x =
        ∑ j, snf.bN.repr ⟨_, hmem⟩ j • (snf.a j • snf.bM (snf.f j)) := by
      have h1 := congrArg Subtype.val (snf.bN.sum_repr ⟨_, hmem⟩)
      refine h1.symm.trans ?_
      simp only [Submodule.coe_sum, Submodule.coe_smul, snf.snf]
    rw [h, map_sum]
    refine Submodule.sum_mem _ fun j _ => ?_
    rw [redLin_zsmul, redLin_zsmul]
    by_cases hj : (7 : ℤ) ∣ snf.a j
    · rw [(hcast _).mpr hj, zero_smul, smul_zero]
      exact Submodule.zero_mem _
    · exact Submodule.smul_mem _ _
        (Submodule.smul_mem _ _ (Submodule.subset_span ⟨⟨j, hj⟩, rfl⟩))
  · rw [Submodule.span_le]
    rintro _ ⟨⟨i, hi⟩, rfl⟩
    obtain ⟨y, hy⟩ := (snf.bN i).2
    have h1 : redLin V (snf.bN i : V → ℤ) =
        ((snf.a i : ℤ) : ZMod 7) • redLin V (snf.bM (snf.f i)) := by
      rw [snf.snf i, redLin_zsmul]
    have h2 : redLin V (snf.bN i : V → ℤ) ∈ LinearMap.range (Mbar A).mulVecLin := by
      rw [← hy, Matrix.mulVecLin_apply, redLin_add_four_mulVec]
      exact ⟨_, rfl⟩
    have hne : ((snf.a i : ℤ) : ZMod 7) ≠ 0 := fun h => hi ((hcast _).mp h)
    have h3 : redLin V (snf.bM (snf.f i)) =
        ((snf.a i : ℤ) : ZMod 7)⁻¹ • redLin V (snf.bN i : V → ℤ) := by
      rw [h1, smul_smul, inv_mul_cancel₀ hne, one_smul]
    change redLin V (snf.bM (snf.f i)) ∈ LinearMap.range (Mbar A).mulVecLin
    rw [h3]
    exact Submodule.smul_mem _ _ h2

end Smith

/-- **Smith normal form of `A + 4 I`, 7-part.** For any diagonal form of the image of `A + 4I`
inside `ℤ^V`: there are 55 nonzero diagonal entries, each divides 126 (so none is divisible by
49), exactly `a + 1` of them are prime to 7, and the other `54 - a` are divisible by 7. -/
theorem smithNormalForm_add_four (hA : Conway99.IsTarget A) (hcard : Fintype.card V = 99)
    {ι : Type*} {n : ℕ}
    (snf : Module.Basis.SmithNormalForm
      (LinearMap.range (A + (4 : ℤ) • (1 : Matrix V V ℤ)).mulVecLin) ι n) :
    n = 55 ∧ (∀ i, snf.a i ∣ 126) ∧
    (Finset.univ.filter fun i => ¬ (7 : ℤ) ∣ snf.a i).card = rankSeven A + 1 ∧
    (Finset.univ.filter fun i => (7 : ℤ) ∣ snf.a i).card + rankSeven A = 54 := by
  have : Fact (Nat.Prime 7) := ⟨by norm_num⟩
  have hn : n = 55 := by
    rw [← finrank_range_add_four hA hcard, Module.finrank_eq_card_basis snf.bN, Fintype.card_fin]
  have hli : LinearIndependent (ZMod 7)
      (fun i : {i : Fin n // ¬ (7 : ℤ) ∣ snf.a i} => redLin V (snf.bM (snf.f i))) :=
    (linearIndependent_redLin_basis snf.bM).comp
      (fun i : {i : Fin n // ¬ (7 : ℤ) ∣ snf.a i} => snf.f i)
      (fun i j h => Subtype.ext (snf.f.injective h))
  have hcount : (Finset.univ.filter fun i => ¬ (7 : ℤ) ∣ snf.a i).card = rankSeven A + 1 := by
    rw [← rank_Mbar hA hcard, ← Matrix.finrank_range_mulVecLin, range_Mbar_eq_span snf,
      finrank_span_eq_card hli, Fintype.card_subtype]
  refine ⟨hn, snf_a_dvd snf hA, hcount, ?_⟩
  have h := Finset.card_filter_add_card_filter_not (s := (Finset.univ : Finset (Fin n)))
    (fun i => (7 : ℤ) ∣ snf.a i)
  rw [Finset.card_univ, Fintype.card_fin, hcount] at h
  omega

/-- No diagonal entry is divisible by `49`: the `7`-part of the Smith normal form of `A + 4 I`
consists of `1`s and `7`s only. -/
theorem not_fortynine_dvd (hA : Conway99.IsTarget A) {ι : Type*} {n : ℕ}
    (snf : Module.Basis.SmithNormalForm
      (LinearMap.range (A + (4 : ℤ) • (1 : Matrix V V ℤ)).mulVecLin) ι n) (i : Fin n) :
    ¬ (49 : ℤ) ∣ snf.a i :=
  fun h => absurd (h.trans (snf_a_dvd snf hA i)) (by decide)

/-- A diagonal form of the image of `A + 4 I` exists (with respect to some basis of `ℤ^V`
indexed by `V`). -/
theorem exists_smithNormalForm_add_four (A : Matrix V V ℤ) :
    ∃ n : ℕ, Nonempty (Module.Basis.SmithNormalForm
      (LinearMap.range (A + (4 : ℤ) • (1 : Matrix V V ℤ)).mulVecLin) V n) :=
  let s := Submodule.smithNormalForm (Pi.basisFun ℤ V)
    (LinearMap.range (A + (4 : ℤ) • (1 : Matrix V V ℤ)).mulVecLin)
  ⟨s.1, ⟨s.2⟩⟩

/-- For an `srg(99,14,1,2)`, a diagonal form of the image of `A + 4 I` with `55` diagonal
entries exists, so `smithNormalForm_add_four` is not vacuous. -/
theorem nonempty_smithNormalForm_add_four (hA : Conway99.IsTarget A)
    (hcard : Fintype.card V = 99) :
    Nonempty (Module.Basis.SmithNormalForm
      (LinearMap.range (A + (4 : ℤ) • (1 : Matrix V V ℤ)).mulVecLin) V 55) := by
  obtain ⟨n, ⟨s⟩⟩ := exists_smithNormalForm_add_four A
  obtain rfl := (smithNormalForm_add_four hA hcard s).1
  exact ⟨s⟩

end Conway99T

#print axioms Conway99T.smul_mem_range_of_Q₁_mulVec_eq_zero
#print axioms Conway99T.smithNormalForm_add_four
#print axioms Conway99T.not_fortynine_dvd
#print axioms Conway99T.exists_smithNormalForm_add_four
#print axioms Conway99T.nonempty_smithNormalForm_add_four
