import Mathlib
import TcDefs
import ShortVector

/-!
# The exponents of the discriminant groups of the eigenlattices

For the adjacency matrix `A` of an `srg(99,14,1,2)` (hypothesis `Conway99.IsTarget A`), with `J`
the all-ones matrix:

* `Q₁ = 27 I - 9 A + J` is symmetric, its columns are `(-4)`-eigenvectors and it acts as `63` on
  the `(-4)`-eigenmodule;
* `Q₂ = 11 (A + 4 I) - 2 J` is symmetric, its columns are `3`-eigenvectors and it acts as `77` on
  the `3`-eigenmodule.

Hence (`Conway99T.zsmul_mem_carrier_of_mem_dualCarrier`) `63` (resp. `77`) times a vector of the
dual lattice lies in the lattice:

* `Conway99T.sixtythree_smul_discriminantGroup_neg_four`,
  `Conway99T.seventyseven_smul_discriminantGroup_three`: the discriminant groups are killed by
  `63`, resp. `77`;
* `Conway99T.discriminant_neg_four_dvd`, `Conway99T.discriminant_three_dvd`: the discriminants
  divide `63 ^ rank`, resp. `77 ^ rank`.
-/

open Matrix
open scoped TensorProduct

namespace Conway99T

variable {V : Type*} [Fintype V] [DecidableEq V]

/-! ## Generalities on `ℚ ⊗[ℤ] M` and on the eigenlattices -/

/-- Every element of `ℚ ⊗[ℤ] M` has a nonzero integer multiple which is a unit pure tensor. -/
theorem exists_intCast_smul_eq_one_tmul {M : Type*} [AddCommGroup M] (y : ℚ ⊗[ℤ] M) :
    ∃ (d : ℤ) (m : M), d ≠ 0 ∧ (d : ℚ) • y = (1 : ℚ) ⊗ₜ[ℤ] m := by
  induction y using TensorProduct.inductionOn with
  | tmul q m =>
    refine ⟨q.den, q.num • m, by exact_mod_cast q.den_ne_zero, ?_⟩
    rw [TensorProduct.smul_tmul', ← TensorProduct.smul_tmul, smul_eq_mul, zsmul_eq_mul, mul_one]
    congr 1
    push_cast
    rw [mul_comm]
    exact Rat.mul_den_eq_num q
  | add y₁ y₂ h₁ h₂ =>
    obtain ⟨d₁, m₁, hd₁, e₁⟩ := h₁
    obtain ⟨d₂, m₂, hd₂, e₂⟩ := h₂
    refine ⟨d₁ * d₂, d₂ • m₁ + d₁ • m₂, mul_ne_zero hd₁ hd₂, ?_⟩
    rw [TensorProduct.tmul_add, TensorProduct.tmul_smul, TensorProduct.tmul_smul, ← e₁, ← e₂,
      smul_add, ← Int.cast_smul_eq_zsmul ℚ d₂, ← Int.cast_smul_eq_zsmul ℚ d₁, smul_smul, smul_smul]
    push_cast
    rw [mul_comm (d₂ : ℚ) (d₁ : ℚ)]

omit [DecidableEq V] in
/-- The eigenlattice is positive definite. -/
theorem isPosDef_eigenLattice' (A : Matrix V V ℤ) (c : ℤ) : (eigenLattice A c).IsPosDef := by
  rw [TauCeti.IntegralLattice.isPosDef_iff]
  intro x hx
  obtain ⟨d, m, hd, hdm⟩ := exists_intCast_smul_eq_one_tmul x
  have hdQ : (d : ℚ) ≠ 0 := Int.cast_ne_zero.mpr hd
  have hm : (m : V → ℤ) ≠ 0 := by
    intro h
    have hm0 : m = 0 := Subtype.ext h
    rw [hm0, TensorProduct.tmul_zero] at hdm
    exact hx ((smul_eq_zero.mp hdm).resolve_left hdQ)
  have hpos : (0 : ℤ) < (m : V → ℤ) ⬝ᵥ (m : V → ℤ) :=
    lt_of_le_of_ne (Finset.sum_nonneg fun i _ => mul_self_nonneg _)
      (fun h => hm (dotProduct_self_eq_zero.mp h.symm))
  have h2 : (eigenLattice A c).form ((d : ℚ) • x) ((d : ℚ) • x) =
      (d : ℚ) * ((d : ℚ) * (eigenLattice A c).form x x) := by
    simp only [map_smul, LinearMap.smul_apply, smul_eq_mul]
  rw [hdm, eigenLattice, TauCeti.IntegralLattice.ofIntegralForm_form,
    LinearMap.BilinForm.baseChange_tmul, dotForm_apply] at h2
  have h3 : (0 : ℚ) < (d : ℚ) * ((d : ℚ) * (eigenLattice A c).form x x) := by
    rw [eigenLattice, TauCeti.IntegralLattice.ofIntegralForm_form, ← h2]
    simpa using hpos
  have h4 : (d : ℚ) * ((d : ℚ) * (eigenLattice A c).form x x) =
      (d : ℚ) ^ 2 * (eigenLattice A c).form x x := by ring
  rw [h4] at h3
  exact (mul_pos_iff_of_pos_left (by positivity)).mp h3

omit [DecidableEq V] in
/-- The eigenlattice is nondegenerate. -/
theorem isNondegenerate_eigenLattice' (A : Matrix V V ℤ) (c : ℤ) :
    (eigenLattice A c).IsNondegenerate :=
  ⟨((eigenLattice A c).isPosDef_iff_isPosSemidef_and_nondegenerate.mp
    (isPosDef_eigenLattice' A c)).2⟩

/-- **Key lemma.** Let `Q` be a symmetric integer matrix whose columns are `c`-eigenvectors of `A`
and which acts as the scalar `N` on the `c`-eigenmodule.  Then `N` times a vector of the dual of
the eigenlattice lies in the eigenlattice. -/
theorem zsmul_mem_carrier_of_mem_dualCarrier {A : Matrix V V ℤ} {c N : ℤ} {Q : Matrix V V ℤ}
    (hQs : Q.IsSymm) (hAQ : A * Q = c • Q)
    (hQ : ∀ m ∈ eigenModule A c, Q *ᵥ m = N • m)
    {y : ℚ ⊗[ℤ] eigenModule A c} (hy : y ∈ (eigenLattice A c).dualCarrier) :
    N • y ∈ (eigenLattice A c).carrier := by
  obtain ⟨d, m, hd, hdm⟩ := exists_intCast_smul_eq_one_tmul y
  have hdQ : (d : ℚ) ≠ 0 := Int.cast_ne_zero.mpr hd
  -- the columns of `Q` lie in the eigenmodule
  have hcol : ∀ i, Q *ᵥ Pi.single i 1 ∈ eigenModule A c := by
    intro i
    rw [mem_eigenModule, Matrix.mulVec_mulVec, hAQ, Matrix.smul_mulVec]
  -- pairing with the columns: `d ∣ N * m i`
  have hdvd : ∀ i, d ∣ N * (m : V → ℤ) i := by
    intro i
    have h1 := ((LinearMap.BilinForm.mem_dualSubmodule _).mp hy)
      ((1 : ℚ) ⊗ₜ[ℤ] (⟨_, hcol i⟩ : eigenModule A c))
      ((TauCeti.IntegralLattice.mem_ofIntegralForm_carrier_iff (dotForm A c)
        (dotForm_isSymm A c) _).2 ⟨_, rfl⟩)
    obtain ⟨k, hk⟩ := Submodule.mem_one.mp h1
    have h2 : (eigenLattice A c).form ((d : ℚ) • y)
        ((1 : ℚ) ⊗ₜ[ℤ] (⟨_, hcol i⟩ : eigenModule A c)) = (d : ℚ) * k := by
      rw [map_smul, LinearMap.smul_apply, ← hk]
      simp
    have h3 : (m : V → ℤ) ⬝ᵥ (Q *ᵥ Pi.single i 1) = N * (m : V → ℤ) i := by
      rw [Matrix.dotProduct_mulVec, ← Matrix.mulVec_transpose, hQs.eq, hQ m m.2]
      simp
    rw [hdm, eigenLattice, TauCeti.IntegralLattice.ofIntegralForm_form,
      LinearMap.BilinForm.baseChange_tmul, dotForm_apply, h3] at h2
    rw [mul_one, zsmul_eq_mul, mul_one] at h2
    exact ⟨k, by exact_mod_cast h2⟩
  -- the quotient vector
  obtain ⟨m', hm'⟩ : ∃ m' : V → ℤ, d • m' = N • (m : V → ℤ) :=
    ⟨fun i => N * (m : V → ℤ) i / d, funext fun i => by
      simp only [Pi.smul_apply, smul_eq_mul]
      exact Int.mul_ediv_cancel' (hdvd i)⟩
  have hm'mem : m' ∈ eigenModule A c := by
    rw [mem_eigenModule]
    have h : d • (A *ᵥ m') = d • (c • m') := by
      rw [smul_comm d c m', ← Matrix.mulVec_smul, hm', Matrix.mulVec_smul,
        mem_eigenModule.mp m.2, smul_comm]
    exact smul_right_injective _ hd h
  refine (TauCeti.IntegralLattice.mem_ofIntegralForm_carrier_iff (dotForm A c)
    (dotForm_isSymm A c) _).2 ⟨⟨m', hm'mem⟩, ?_⟩
  apply smul_right_injective _ hdQ
  change (d : ℚ) • ((1 : ℚ) ⊗ₜ[ℤ] (⟨m', hm'mem⟩ : eigenModule A c)) = (d : ℚ) • (N • y)
  rw [smul_comm (d : ℚ) N y, hdm, Int.cast_smul_eq_zsmul, ← TensorProduct.tmul_smul,
    ← TensorProduct.tmul_smul]
  congr 1
  exact Subtype.ext hm'

/-- Under the hypotheses of `zsmul_mem_carrier_of_mem_dualCarrier` with `N = n` a natural number,
`n` kills the discriminant group of the eigenlattice. -/
theorem nsmul_discriminantGroup_eq_zero {A : Matrix V V ℤ} {c : ℤ} {Q : Matrix V V ℤ} (n : ℕ)
    (hQs : Q.IsSymm) (hAQ : A * Q = c • Q)
    (hQ : ∀ m ∈ eigenModule A c, Q *ᵥ m = (n : ℤ) • m)
    (x : (eigenLattice A c).DiscriminantGroup) : n • x = 0 := by
  induction x using Submodule.Quotient.induction_on with
  | _ y =>
    rw [← Submodule.Quotient.mk_smul, TauCeti.IntegralLattice.discriminantGroup_mk_eq_zero_iff,
      Submodule.coe_smul_of_tower, ← natCast_zsmul]
    exact zsmul_mem_carrier_of_mem_dualCarrier hQs hAQ hQ y.2

omit [DecidableEq V] in
/-- The discriminant divides `n ^ rank` when `n` kills the discriminant group. -/
theorem discriminant_dvd_pow_of_nsmul_eq_zero (A : Matrix V V ℤ) (c : ℤ) (n : ℕ)
    (hn : ∀ x : (eigenLattice A c).DiscriminantGroup, n • x = 0) :
    (eigenLattice A c).discriminant ∣ n ^ Module.finrank ℤ (eigenModule A c) := by
  have := isNondegenerate_eigenLattice' A c
  have h := TauCeti.IntegralLattice.natCard_discriminantGroup_dvd_pow_finrank
    (eigenLattice A c) n hn
  rwa [TauCeti.IntegralLattice.natCard_discriminantGroup,
    ← TauCeti.IntegralLattice.finrank_carrier, ← (eigenEquiv A c).finrank_eq] at h

/-! ## The matrices `Q₁` and `Q₂` -/

section Target

variable {A : Matrix V V ℤ}

omit [DecidableEq V] in
/-- The all-ones matrix applied to a vector. -/
theorem ones_mulVec (m : V → ℤ) :
    (Matrix.of (fun _ _ : V => (1 : ℤ))) *ᵥ m = fun _ => ∑ w, m w := by
  funext i
  simp [Matrix.mulVec, dotProduct]

/-- `A J = 14 J`. -/
theorem mul_ones (hA : Conway99.IsTarget A) :
    A * Matrix.of (fun _ _ : V => (1 : ℤ)) = (14 : ℤ) • Matrix.of (fun _ _ : V => (1 : ℤ)) := by
  ext i j
  simp [Matrix.mul_apply, Conway99.row_sum hA i]

/-- The coordinates of an integer eigenvector for an eigenvalue other than `14` sum to `0`. -/
theorem sum_eq_zero_of_mem_eigenModule (hA : Conway99.IsTarget A) {c : ℤ} (hc : c ≠ 14)
    {x : V → ℤ} (hx : x ∈ eigenModule A c) : ∑ i, x i = 0 := by
  rw [mem_eigenModule] at hx
  have h1 : ∑ u, ∑ w, A u w * x w = 14 * ∑ w, x w := by
    rw [Finset.sum_comm, Finset.mul_sum]
    refine Finset.sum_congr rfl fun w _ => ?_
    rw [← Finset.sum_mul, Conway99.col_sum hA]
  have h2 : ∑ u, ∑ w, A u w * x w = c * ∑ u, x u := by
    rw [Finset.mul_sum]
    refine Finset.sum_congr rfl fun u _ => ?_
    have h := congrFun hx u
    simp only [Matrix.mulVec, dotProduct, Pi.smul_apply, smul_eq_mul] at h
    exact h
  have h3 : (14 - c) * ∑ i, x i = 0 := by linarith
  rcases mul_eq_zero.mp h3 with h | h
  · exact absurd (by omega) hc
  · exact h

/-- `Q₁ = 27 I - 9 A + J`. -/
def Q₁ (A : Matrix V V ℤ) : Matrix V V ℤ :=
  (27 : ℤ) • (1 : Matrix V V ℤ) - (9 : ℤ) • A + Matrix.of (fun _ _ : V => (1 : ℤ))

/-- `Q₂ = 11 (A + 4 I) - 2 J`. -/
def Q₂ (A : Matrix V V ℤ) : Matrix V V ℤ :=
  (11 : ℤ) • (A + (4 : ℤ) • (1 : Matrix V V ℤ)) - (2 : ℤ) • Matrix.of (fun _ _ : V => (1 : ℤ))

theorem Q₁_isSymm (hA : Conway99.IsTarget A) : (Q₁ A).IsSymm := by
  refine Matrix.IsSymm.ext fun i j => ?_
  simp only [Q₁, Matrix.add_apply, Matrix.sub_apply, Matrix.smul_apply, Matrix.of_apply,
    Matrix.one_apply, Conway99.apply_comm hA j i, eq_comm (a := j) (b := i)]

theorem Q₂_isSymm (hA : Conway99.IsTarget A) : (Q₂ A).IsSymm := by
  refine Matrix.IsSymm.ext fun i j => ?_
  simp only [Q₂, Matrix.add_apply, Matrix.sub_apply, Matrix.smul_apply, Matrix.of_apply,
    Matrix.one_apply, Conway99.apply_comm hA j i, eq_comm (a := j) (b := i)]

/-- The columns of `Q₁` are `(-4)`-eigenvectors: `A Q₁ = -4 Q₁`. -/
theorem mul_Q₁ (hA : Conway99.IsTarget A) : A * Q₁ A = (-4 : ℤ) • Q₁ A := by
  rw [Q₁, Matrix.mul_add, Matrix.mul_sub, Matrix.mul_smul, Matrix.mul_smul, Matrix.mul_one,
    hA.sq, mul_ones hA]
  module

/-- The columns of `Q₂` are `3`-eigenvectors: `A Q₂ = 3 Q₂`. -/
theorem mul_Q₂ (hA : Conway99.IsTarget A) : A * Q₂ A = (3 : ℤ) • Q₂ A := by
  rw [Q₂, Matrix.mul_sub, Matrix.mul_smul, Matrix.mul_smul, Matrix.mul_add, Matrix.mul_smul,
    Matrix.mul_one, hA.sq, mul_ones hA]
  module

/-- `Q₁` acts as `63` on the `(-4)`-eigenmodule. -/
theorem Q₁_mulVec (hA : Conway99.IsTarget A) {m : V → ℤ} (hm : m ∈ eigenModule A (-4)) :
    Q₁ A *ᵥ m = (63 : ℤ) • m := by
  have hs := sum_eq_zero_of_mem_eigenModule hA (by norm_num) hm
  rw [mem_eigenModule] at hm
  simp only [Q₁, Matrix.add_mulVec, Matrix.sub_mulVec, Matrix.smul_mulVec, Matrix.one_mulVec,
    hm, ones_mulVec, hs]
  funext i
  simp only [Pi.add_apply, Pi.sub_apply, Pi.smul_apply, smul_eq_mul]
  ring

/-- `Q₂` acts as `77` on the `3`-eigenmodule. -/
theorem Q₂_mulVec (hA : Conway99.IsTarget A) {m : V → ℤ} (hm : m ∈ eigenModule A 3) :
    Q₂ A *ᵥ m = (77 : ℤ) • m := by
  have hs := sum_eq_zero_of_mem_eigenModule hA (by norm_num) hm
  rw [mem_eigenModule] at hm
  simp only [Q₂, Matrix.add_mulVec, Matrix.sub_mulVec, Matrix.smul_mulVec, Matrix.one_mulVec,
    hm, ones_mulVec, hs]
  funext i
  simp only [Pi.add_apply, Pi.sub_apply, Pi.smul_apply, smul_eq_mul]
  ring

/-! ## Main statements -/

/-- 63 kills the discriminant group of the (-4)-eigenlattice. -/
theorem sixtythree_smul_discriminantGroup_neg_four (hA : Conway99.IsTarget A)
    (hcard : Fintype.card V = 99)
    (x : (eigenLattice A (-4)).DiscriminantGroup) : (63 : ℕ) • x = 0 :=
  have _ := hcard
  nsmul_discriminantGroup_eq_zero 63 (Q₁_isSymm hA) (mul_Q₁ hA)
    (fun m hm => by rw [Q₁_mulVec hA hm, Nat.cast_ofNat]) x

/-- 77 kills the discriminant group of the 3-eigenlattice. -/
theorem seventyseven_smul_discriminantGroup_three (hA : Conway99.IsTarget A)
    (hcard : Fintype.card V = 99)
    (x : (eigenLattice A 3).DiscriminantGroup) : (77 : ℕ) • x = 0 :=
  have _ := hcard
  nsmul_discriminantGroup_eq_zero 77 (Q₂_isSymm hA) (mul_Q₂ hA)
    (fun m hm => by rw [Q₂_mulVec hA hm, Nat.cast_ofNat]) x

/-- The discriminant of the (-4)-eigenlattice divides `63 ^ rank`. -/
theorem discriminant_neg_four_dvd (hA : Conway99.IsTarget A) (hcard : Fintype.card V = 99) :
    (eigenLattice A (-4)).discriminant ∣ 63 ^ Module.finrank ℤ (eigenModule A (-4)) :=
  discriminant_dvd_pow_of_nsmul_eq_zero A (-4) 63
    (sixtythree_smul_discriminantGroup_neg_four hA hcard)

/-- The discriminant of the 3-eigenlattice divides `77 ^ rank`. -/
theorem discriminant_three_dvd (hA : Conway99.IsTarget A) (hcard : Fintype.card V = 99) :
    (eigenLattice A 3).discriminant ∣ 77 ^ Module.finrank ℤ (eigenModule A 3) :=
  discriminant_dvd_pow_of_nsmul_eq_zero A 3 77
    (seventyseven_smul_discriminantGroup_three hA hcard)

end Target

end Conway99T

#print axioms Conway99T.sixtythree_smul_discriminantGroup_neg_four
#print axioms Conway99T.seventyseven_smul_discriminantGroup_three
#print axioms Conway99T.discriminant_neg_four_dvd
#print axioms Conway99T.discriminant_three_dvd
