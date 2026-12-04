import Mathlib
import TcNonSplit3
import TcModSevenKernel

/-!
# The form `N̄` on `F_7^V / ker N̄` has no Lagrangian

Let `A` be the adjacency matrix of an `srg(99,14,1,2)`, `N̄ = Nbar A` the reduction modulo `7` of
`N_A = A - 3 I + 3 J` and `a = rankSeven A = rank N̄` (an even number).  The symmetric bilinear form
`(u, w) ↦ u ⬝ᵥ N̄ w` on `F_7^V` induces a nondegenerate form on `F_7^V / ker N̄`, of dimension `a`.
By `Conway99T.legendreSym_det_gramN` its discriminant is `-(-1)^(a/2)` up to squares, so it is not
split: its Witt index is at most `a/2 - 1`.

* `Conway99T.two_mul_finrank_map_Nbar_lt` : a subspace `W` of `F_7^V` which is totally isotropic
  for `N̄` satisfies `2 * dim (N̄ W) < a`;
* `Conway99T.not_exists_isotropic_gramN` : if `2 * m = a` there are no integer vectors
  `x_1, …, x_m` whose Gram matrix for `N_A` vanishes modulo `7` and with `N̄ x̄_i` linearly
  independent.

Proof.  If `w_1, …, w_m` (`2 m = a`) are pairwise `N̄`-orthogonal isotropic vectors with `N̄ w_i`
linearly independent, there are `u_j` with `w_i ⬝ᵥ N̄ u_j = δ_ij`; after correcting the `u_j` by
combinations of the `w_i` they are isotropic and pairwise orthogonal as well, and
`w_i + u_i`, `w_i - u_i` is an orthogonal family with Gram determinant `2^m (-2)^m = (-4)^m`, whose
Legendre symbol is `(-1)^m ≠ -(-1)^m`.
-/

open Matrix

namespace Conway99T

variable {V : Type*} [Fintype V] [DecidableEq V] {A : Matrix V V ℤ}

attribute [local instance] fact_prime_seven

/-! ## Hyperbolic families are diagonalisable -/

/-- If `w i`, `u j` satisfy `B (w i) (w j) = 0` and `B (w i) (u j) = δ_ij` for a symmetric bilinear
form `B` over `F_7`, there is a `B`-orthogonal family `z` indexed by `Fin m ⊕ Fin m` with
`B (z a) (z a) = 2` on the left summand and `-2` on the right one. -/
theorem exists_orthogonal_of_hyperbolic {E : Type*} [AddCommGroup E] [Module (ZMod 7) E]
    (B : LinearMap.BilinForm (ZMod 7) E) (hB : ∀ x y, B x y = B y x) {m : ℕ} (w u : Fin m → E)
    (hww : ∀ i j, B (w i) (w j) = 0) (hwu : ∀ i j, B (w i) (u j) = if i = j then 1 else 0) :
    ∃ z : Fin m ⊕ Fin m → E, ∀ a b, B (z a) (z b) =
      Matrix.diagonal (Sum.elim (fun _ : Fin m => (2 : ZMod 7)) fun _ : Fin m => -2) a b := by
  have h7 : (7 : ZMod 7) = 0 := by decide
  have huw : ∀ i j, B (u i) (w j) = if j = i then 1 else 0 := fun i j => by rw [hB, hwu]
  -- make the `u j` isotropic
  obtain ⟨u', hu'⟩ : ∃ u' : Fin m → E,
      ∀ j, u' j = u j - (4 : ZMod 7) • ∑ k, B (u j) (u k) • w k := ⟨_, fun _ => rfl⟩
  have h1 : ∀ i j, B (w i) (u' j) = if i = j then 1 else 0 := by
    intro i j
    simp only [hu', map_sub, map_smul, map_sum, hww, hwu, smul_zero, Finset.sum_const_zero,
      sub_zero]
  have h1' : ∀ i j, B (u' i) (w j) = if j = i then 1 else 0 := fun i j => by rw [hB, h1]
  have h2 : ∀ i j, B (u' i) (u' j) = 0 := by
    intro i j
    rw [hu' i]
    simp only [map_sub, LinearMap.sub_apply, map_smul, LinearMap.smul_apply, map_sum,
      LinearMap.sum_apply, smul_eq_mul, h1, mul_ite, mul_one, mul_zero, Finset.sum_ite_eq',
      Finset.mem_univ, ite_true]
    rw [hu' j]
    simp only [map_sub, map_smul, map_sum, smul_eq_mul, huw, mul_ite, mul_one, mul_zero,
      Finset.sum_ite_eq', Finset.mem_univ, ite_true]
    rw [hB (u j) (u i)]
    linear_combination (-(B (u i) (u j))) * h7
  refine ⟨Sum.elim (fun i => w i + u' i) (fun i => w i - u' i), ?_⟩
  rintro (i | i) (j | j)
  · simp only [Sum.elim_inl, map_add, LinearMap.add_apply, hww, h1, h1', h2, Matrix.diagonal_apply,
      Sum.inl.injEq]
    by_cases hij : i = j
    · subst hij
      simp only [ite_true]
      ring
    · simp [hij, Ne.symm hij]
  · simp only [Sum.elim_inl, Sum.elim_inr, map_add, map_sub, LinearMap.add_apply,
      hww, h1, h1', h2, Matrix.diagonal_apply, reduceCtorEq, ite_false]
    by_cases hij : i = j
    · subst hij
      simp
    · simp [hij, Ne.symm hij]
  · simp only [Sum.elim_inl, Sum.elim_inr, map_add, map_sub,
      LinearMap.sub_apply, hww, h1, h1', h2, Matrix.diagonal_apply, reduceCtorEq, ite_false]
    by_cases hij : i = j
    · subst hij
      simp
    · simp [hij, Ne.symm hij]
  · simp only [Sum.elim_inr, map_sub, LinearMap.sub_apply, hww, h1, h1', h2,
      Matrix.diagonal_apply, Sum.inr.injEq]
    by_cases hij : i = j
    · subst hij
      simp only [ite_true]
      ring
    · simp [hij, Ne.symm hij]

/-! ## The form `N̄` -/

/-- The form `(u, w) ↦ u ⬝ᵥ N̄ w` is symmetric. -/
theorem dotProduct_Nbar_mulVec_comm (hA : Conway99.IsTarget A) (x y : V → ZMod 7) :
    x ⬝ᵥ (Nbar A *ᵥ y) = y ⬝ᵥ (Nbar A *ᵥ x) := by
  rw [Matrix.dotProduct_mulVec, ← Matrix.mulVec_transpose, Nbar_transpose hA, dotProduct_comm]

/-- The Gram matrix for `N_A` of integer vectors reduces modulo `7` to the Gram matrix for `N̄` of
their reductions. -/
theorem intCast_gramN_apply (A : Matrix V V ℤ) {n : ℕ} (x : Fin n → V → ℤ) (i j : Fin n) :
    ((gramN A x i j : ℤ) : ZMod 7) = redLin V (x i) ⬝ᵥ (Nbar A *ᵥ redLin V (x j)) := by
  rw [← redLin_mulVec]
  exact RingHom.map_dotProduct (Int.castRingHom (ZMod 7)) (x i) (Conway99Mod7.N A *ᵥ x j)

/-- **No Lagrangian, family version.** If `2 m = a`, there are no `w_1, …, w_m` in `F_7^V`,
pairwise orthogonal and isotropic for `N̄`, with `N̄ w_1, …, N̄ w_m` linearly independent. -/
theorem not_linearIndependent_Nbar_of_isotropic (hA : Conway99.IsTarget A)
    (hcard : Fintype.card V = 99) {m : ℕ} (hm : m + m = rankSeven A) (w : Fin m → V → ZMod 7)
    (hiso : ∀ i j, w i ⬝ᵥ (Nbar A *ᵥ w j) = 0) :
    ¬ LinearIndependent (ZMod 7) fun i => Nbar A *ᵥ w i := by
  intro hli
  -- vectors `u j` dual to the `w i`
  have hsurj : (Matrix.of fun i => Nbar A *ᵥ w i : Matrix (Fin m) V (ZMod 7)).mulVec.Surjective :=
    LinearIndependent.mulVec_surjective (M := Matrix.of fun i => Nbar A *ᵥ w i) hli
  choose u hu using fun j : Fin m => hsurj (Pi.single j 1)
  have hwu : ∀ i j, w i ⬝ᵥ (Nbar A *ᵥ u j) = if i = j then 1 else 0 := by
    intro i j
    have h : (Nbar A *ᵥ w i) ⬝ᵥ u j = (Pi.single j 1 : Fin m → ZMod 7) i := congrFun (hu j) i
    rw [dotProduct_Nbar_mulVec_comm hA, dotProduct_comm, h, Pi.single_apply]
  -- an orthogonal family of `a` vectors
  obtain ⟨z, hz⟩ := exists_orthogonal_of_hyperbolic (Matrix.toBilin' (Nbar A))
    (fun x y => by
      rw [Matrix.toBilin'_apply', Matrix.toBilin'_apply', dotProduct_Nbar_mulVec_comm hA])
    w u (fun i j => by rw [Matrix.toBilin'_apply', hiso])
    (fun i j => by rw [Matrix.toBilin'_apply', hwu])
  -- lift to integer vectors
  choose x hx using fun a => redLin_surjective (z a)
  obtain ⟨e⟩ : Nonempty (Fin (rankSeven A) ≃ Fin m ⊕ Fin m) :=
    ⟨(finCongr hm.symm).trans finSumFinEquiv.symm⟩
  have hmap : (Int.castRingHom (ZMod 7)).mapMatrix (gramN A fun k => x (e k)) =
      (Matrix.diagonal (Sum.elim (fun _ : Fin m => (2 : ZMod 7)) fun _ : Fin m => -2)).submatrix
        e e := by
    ext k l
    rw [RingHom.mapMatrix_apply, Matrix.map_apply, eq_intCast, intCast_gramN_apply, hx, hx,
      ← Matrix.toBilin'_apply', hz, Matrix.submatrix_apply]
  have hdet : (((gramN A fun k => x (e k)).det : ℤ) : ZMod 7) = (((-4) ^ m : ℤ) : ZMod 7) := by
    have h := congrArg Matrix.det hmap
    rw [← RingHom.map_det, Matrix.det_submatrix_equiv_self, Matrix.det_diagonal,
      Fintype.prod_sum_type] at h
    simp only [Sum.elim_inl, Sum.elim_inr, Finset.prod_const, Finset.card_univ, Fintype.card_fin,
      eq_intCast] at h
    have h4 : (2 : ZMod 7) * -2 = ((-4 : ℤ) : ZMod 7) := by decide
    rw [h, ← mul_pow, h4, Int.cast_pow]
  have h40 : ∀ k : ℕ, (((-4) ^ k : ℤ) : ZMod 7) ≠ 0 := fun k => by
    rw [Int.cast_pow]
    exact pow_ne_zero k (by decide : ((-4 : ℤ) : ZMod 7) ≠ 0)
  have hdvd : ¬ (7 : ℤ) ∣ (gramN A fun k => x (e k)).det := fun h =>
    h40 m (hdet ▸ (ZMod.intCast_zmod_eq_zero_iff_dvd _ 7).2 (by exact_mod_cast h))
  have h1 := legendreSym_det_gramN hA hcard (fun k => x (e k)) hdvd
  have hhalf : rankSeven A / 2 = m := by omega
  rw [legendreSym_congr hdet, hhalf] at h1
  have hneg : legendreSym 7 (-4) = -1 := (legendreSym.eq_neg_one_iff 7).mpr (by decide)
  obtain ⟨k, rfl | rfl⟩ := Nat.even_or_odd' m
  · rw [pow_mul', legendreSym.sq_one' 7 (h40 k), pow_mul, neg_one_sq, one_pow] at h1
    norm_num at h1
  · rw [pow_succ, legendreSym.mul, pow_mul', legendreSym.sq_one' 7 (h40 k), hneg, pow_succ,
      pow_mul, neg_one_sq, one_pow] at h1
    norm_num at h1

/-! ## The main statements -/

/-- **Witt index.** A subspace `W` of `F_7^V` that is totally isotropic for the form `N̄` has
image of dimension `< a/2` in `F_7^V / ker N̄` (here measured as `dim N̄ W`). -/
theorem two_mul_finrank_map_Nbar_lt (hA : Conway99.IsTarget A) (hcard : Fintype.card V = 99)
    (W : Submodule (ZMod 7) (V → ZMod 7))
    (hW : ∀ u ∈ W, ∀ w ∈ W, u ⬝ᵥ (Nbar A *ᵥ w) = 0) :
    2 * Module.finrank (ZMod 7) (W.map (Nbar A).mulVecLin) < rankSeven A := by
  by_contra hlt
  obtain ⟨m, hm⟩ := even_rankSeven hA hcard
  have hle : m ≤ Module.finrank (ZMod 7) (W.map (Nbar A).mulVecLin) := by omega
  obtain ⟨f, hf⟩ := exists_linearIndependent_of_le_finrank hle
  choose w hwW hw using fun i => Submodule.mem_map.mp (f i).2
  refine not_linearIndependent_Nbar_of_isotropic hA hcard hm.symm w
    (fun i j => hW _ (hwW i) _ (hwW j)) ?_
  have h := hf.map' (Submodule.subtype _) (Submodule.ker_subtype _)
  have heq : (fun i => Nbar A *ᵥ w i) = (W.map (Nbar A).mulVecLin).subtype ∘ f :=
    funext fun i => hw i
  rw [heq]
  exact h

/-- **No Lagrangian, integer version.** If `2 m = a`, there are no integer vectors `x_1, …, x_m`
whose Gram matrix for `N_A = A - 3 I + 3 J` vanishes modulo `7` and such that the vectors
`N̄ x̄_i` of `F_7^V` are linearly independent. -/
theorem not_exists_isotropic_gramN (hA : Conway99.IsTarget A) (hcard : Fintype.card V = 99)
    {m : ℕ} (hm : 2 * m = rankSeven A) :
    ¬ ∃ x : Fin m → V → ℤ, (∀ i j, (7 : ℤ) ∣ gramN A x i j) ∧
      LinearIndependent (ZMod 7) fun i => Nbar A *ᵥ redLin V (x i) := by
  rintro ⟨x, hx, hli⟩
  refine not_linearIndependent_Nbar_of_isotropic hA hcard (by omega) (fun i => redLin V (x i))
    (fun i j => ?_) hli
  rw [← intCast_gramN_apply]
  exact (ZMod.intCast_zmod_eq_zero_iff_dvd _ 7).2 (by exact_mod_cast hx i j)

end Conway99T

#print axioms Conway99T.not_linearIndependent_Nbar_of_isotropic
#print axioms Conway99T.two_mul_finrank_map_Nbar_lt
#print axioms Conway99T.not_exists_isotropic_gramN
