import Mathlib
import TcDefs
import ShortVector
import ShortVector2

/-!
# The integer eigenlattices as Tau Ceti integral lattices: basic invariants

For an integer matrix `A` satisfying `IsTarget A` (the adjacency matrix of an `srg(99,14,1,2)`),
the eigenlattice `Conway99T.eigenLattice A c` of `TcDefs.lean` is studied with the integral lattice
API of Tau Ceti.

* `Conway99T.isPosDef_eigenLattice`: the eigenlattice is positive definite (for every integer
  matrix `A`), hence nondegenerate (an instance).
* `Conway99T.isEven_eigenLattice`: it is even for every eigenvalue `c ≠ 14`.
* `Conway99T.finrank_eigenLattice`: its rank is the rank of the eigenmodule.
* `Conway99T.fourteen_le_minimum`, `Conway99T.twelve_le_minimum_three`: the minimum of the
  `(-4)`-eigenlattice is at least `14`, that of the `3`-eigenlattice at least `12`.
* `Conway99T.gaussSign_eigenLattice`: Milgram's theorem: the Gauss-sum invariant of the
  discriminant form is the rank modulo `8`.
* `Conway99T.minkowski_neg_four`: Minkowski's bound for the `(-4)`-eigenlattice,
  `14ⁿ · πⁿ ≤ 4ⁿ · Γ(n/2 + 1)² · det`.
* `Conway99T.determinant_neg_four_lower_bound_sharp`,
  `Conway99T.determinant_neg_four_lower_bound`: in rank `44` this gives `det ≥ 5153`, in
  particular `det ≥ 5000`.

Compile with `bash build_tauceti.sh TcEigenLattice`.
-/

open Matrix
open scoped TensorProduct

namespace Conway99T

variable {V : Type*} [Fintype V] [DecidableEq V]

omit [DecidableEq V] in
/-- The squared length of a nonzero integer vector is positive. -/
theorem dotProduct_self_pos_of_ne_zero {x : V → ℤ} (hx : x ≠ 0) : 0 < x ⬝ᵥ x := by
  have hnonneg : 0 ≤ x ⬝ᵥ x := Finset.sum_nonneg fun i _ => mul_self_nonneg (x i)
  have hne : x ⬝ᵥ x ≠ 0 := fun h => hx (dotProduct_self_eq_zero.mp h)
  omega

/-- A lattice whose integral norm form is positive definite is positive definite: some nonzero
integer multiple of every ambient vector lies in the lattice.  (This is one direction of
`TauCeti.IntegralLattice.isPosDef_iff_posDef_integralNorm` of
`TauCeti.LinearAlgebra.IntegralLattice.PosDef.Gram`, proved here directly in order not to import
that module.) -/
theorem isPosDef_of_posDef_integralNorm {W : Type*} [AddCommGroup W] [Module ℚ W]
    (L : TauCeti.IntegralLattice W) (h : L.integralNorm.PosDef) : L.IsPosDef := by
  rw [TauCeti.IntegralLattice.isPosDef_iff]
  intro x hx
  obtain ⟨n, hn, hmem⟩ := Submodule.IsLattice.exists_ne_zero_smul_mem ℚ L.carrier
    (Submodule.IsFullLattice.span_eq_top (A := ℚ) (M := L.carrier)) x
  have hnq : (n : ℚ) ≠ 0 := Int.cast_ne_zero.mpr hn
  have hy : (⟨n • x, hmem⟩ : L) ≠ 0 := by
    intro h0
    have h1 : n • x = 0 := congrArg Subtype.val h0
    rw [← Int.cast_smul_eq_zsmul ℚ n x] at h1
    exact hx ((smul_eq_zero.mp h1).resolve_left hnq)
  have hpos := h ⟨n • x, hmem⟩ hy
  rw [TauCeti.IntegralLattice.integralNorm_apply] at hpos
  have hq : (0 : ℚ) < L.form (n • x) (n • x) := by
    rw [← L.integralForm_cast ⟨n • x, hmem⟩ ⟨n • x, hmem⟩]
    exact_mod_cast hpos
  have heq : L.form (n • x) (n • x) = (n : ℚ) ^ 2 * L.form x x := by
    rw [← Int.cast_smul_eq_zsmul ℚ n x]
    simp only [map_smul, LinearMap.smul_apply, smul_eq_mul]
    ring
  rw [heq] at hq
  have h2 : (0 : ℚ) < (n : ℚ) ^ 2 := by positivity
  exact pos_of_mul_pos_right hq h2.le

omit [DecidableEq V] in
/-- **The eigenlattice is positive definite.** -/
theorem isPosDef_eigenLattice (A : Matrix V V ℤ) (c : ℤ) : (eigenLattice A c).IsPosDef := by
  refine isPosDef_of_posDef_integralNorm _ fun y hy => ?_
  obtain ⟨x, rfl⟩ := (eigenEquiv A c).surjective y
  rw [integralNorm_eigenEquiv]
  refine dotProduct_self_pos_of_ne_zero fun h => hy ?_
  have hx : x = 0 := Subtype.ext h
  rw [hx, LinearEquiv.map_zero]

/-- The eigenlattice is nondegenerate. -/
instance (A : Matrix V V ℤ) (c : ℤ) : (eigenLattice A c).IsNondegenerate :=
  ⟨((eigenLattice A c).isPosDef_iff_isPosSemidef_and_nondegenerate.mp
    (isPosDef_eigenLattice A c)).2⟩

/-- **The eigenlattices for the eigenvalues other than `14` are even.** -/
theorem isEven_eigenLattice {A : Matrix V V ℤ} (hA : Conway99.IsTarget A) {c : ℤ}
    (hc : c ≠ 14) : (eigenLattice A c).IsEven := by
  intro y
  obtain ⟨x, rfl⟩ := (eigenEquiv A c).surjective y
  rw [integralNorm_eigenEquiv]
  exact Conway99b.even_norm ⟨hA.entries, hA.symm, hA.diag, hA.sq⟩ (mem_eigenModule.mp x.2) hc

omit [DecidableEq V] in
/-- The rank of the eigenlattice is the rank of the eigenmodule. -/
theorem finrank_eigenLattice (A : Matrix V V ℤ) (c : ℤ) :
    Module.finrank ℤ (eigenLattice A c) = Module.finrank ℤ (eigenModule A c) :=
  (eigenEquiv A c).finrank_eq.symm

omit [DecidableEq V] in
/-- A nontrivial eigenmodule gives a nontrivial eigenlattice. -/
theorem nontrivial_eigenLattice (A : Matrix V V ℤ) (c : ℤ) [Nontrivial (eigenModule A c)] :
    Nontrivial (eigenLattice A c) :=
  (eigenEquiv A c).symm.toEquiv.nontrivial

omit [DecidableEq V] in
/-- A lower bound for the squared length of the nonzero integer eigenvectors is a lower bound for
the minimum of the eigenlattice. -/
theorem le_minimum_of_forall_le (A : Matrix V V ℤ) (c : ℤ) [Nontrivial (eigenModule A c)]
    (m : ℕ) (h : ∀ x : V → ℤ, A *ᵥ x = c • x → x ≠ 0 → (m : ℤ) ≤ x ⬝ᵥ x) :
    m ≤ (eigenLattice A c).minimum := by
  have := nontrivial_eigenLattice A c
  obtain ⟨y, hy, hmin⟩ :=
    (isPosDef_eigenLattice A c).isPosSemidef.exists_ne_zero_integralNorm_eq_minimum
  obtain ⟨x, rfl⟩ := (eigenEquiv A c).surjective y
  rw [integralNorm_eigenEquiv] at hmin
  have hx : (x : V → ℤ) ≠ 0 := by
    intro h0
    apply hy
    have hx0 : x = 0 := Subtype.ext h0
    rw [hx0, LinearEquiv.map_zero]
  have hle := h x (mem_eigenModule.mp x.2) hx
  rw [hmin] at hle
  exact_mod_cast hle

/-- **The minimum of the `(-4)`-eigenlattice is at least `14`.** -/
theorem fourteen_le_minimum {A : Matrix V V ℤ} (hA : Conway99.IsTarget A)
    [Nontrivial (eigenModule A (-4))] : 14 ≤ (eigenLattice A (-4)).minimum :=
  le_minimum_of_forall_le A (-4) 14 fun _ hx hne => Conway99.fourteen_le_norm hA hx hne

/-- **The minimum of the `3`-eigenlattice is at least `12`.** -/
theorem twelve_le_minimum_three {A : Matrix V V ℤ} (hA : Conway99.IsTarget A)
    [Nontrivial (eigenModule A 3)] : 12 ≤ (eigenLattice A 3).minimum :=
  le_minimum_of_forall_le A 3 12 fun _ hx hne =>
    Conway99b.twelve_le_norm_three ⟨hA.entries, hA.symm, hA.diag, hA.sq⟩ hx hne

/-- **Milgram's theorem for the eigenlattices.** For an eigenvalue `c ≠ 14` the Gauss-sum
invariant of the discriminant form of the eigenlattice is its rank modulo `8`. -/
theorem gaussSign_eigenLattice {A : Matrix V V ℤ} (hA : Conway99.IsTarget A) {c : ℤ}
    (hc : c ≠ 14) :
    ((eigenLattice A c).discriminantQuadraticModule (isEven_eigenLattice hA hc)).gaussSign =
      (Module.finrank ℤ (eigenModule A c) : ZMod 8) := by
  have hsig := (isPosDef_eigenLattice A c).signature_eq
  simp only [TauCeti.IntegralLattice.signature, Prod.mk.injEq] at hsig
  obtain ⟨hpos, -, hneg⟩ := hsig
  rw [TauCeti.IntegralLattice.gaussSign_discriminantQuadraticModule_eq_sigPos_sub_sigNeg,
    hpos, hneg, finrank_eigenLattice, Nat.cast_zero, sub_zero]

/-- **Minkowski's bound for the `(-4)`-eigenlattice**: with `n` its rank,
`14ⁿ · πⁿ ≤ 4ⁿ · Γ(n/2 + 1)² · det`. -/
theorem minkowski_neg_four {A : Matrix V V ℤ} (hA : Conway99.IsTarget A)
    [Nontrivial (eigenModule A (-4))] :
    (14 : ℝ) ^ Module.finrank ℤ (eigenModule A (-4)) *
        Real.pi ^ Module.finrank ℤ (eigenModule A (-4)) ≤
      4 ^ Module.finrank ℤ (eigenModule A (-4)) *
        Real.Gamma (Module.finrank ℤ (eigenModule A (-4)) / 2 + 1) ^ 2 *
        (eigenLattice A (-4)).determinant := by
  have h := (isPosDef_eigenLattice A (-4)).minimum_pow_mul_pi_pow_le
  rw [finrank_eigenLattice] at h
  refine le_trans ?_ h
  have hmin : (14 : ℝ) ≤ ((eigenLattice A (-4)).minimum : ℝ) := by
    exact_mod_cast fourteen_le_minimum hA
  gcongr

/-- Minkowski's bound for the `(-4)`-eigenlattice in rank `44`, with explicit constants:
`(14π)⁴⁴ ≤ 4⁴⁴ · (22!)² · det`. -/
theorem minkowski_neg_four_rank {A : Matrix V V ℤ} (hA : Conway99.IsTarget A)
    (hrank : Module.finrank ℤ (eigenModule A (-4)) = 44) :
    (14 : ℝ) ^ 44 * Real.pi ^ 44 ≤
      4 ^ 44 * ((Nat.factorial 22 : ℕ) : ℝ) ^ 2 * (eigenLattice A (-4)).determinant := by
  have : Nontrivial (eigenModule A (-4)) :=
    Module.nontrivial_of_finrank_pos (R := ℤ) (by rw [hrank]; norm_num)
  have h := minkowski_neg_four hA
  rw [hrank] at h
  have hG : Real.Gamma (((44 : ℕ) : ℝ) / 2 + 1) = ((Nat.factorial 22 : ℕ) : ℝ) := by
    rw [← Real.Gamma_nat_eq_factorial]
    norm_num
  rw [hG] at h
  exact h

/-- **Lower bound for the determinant of the `(-4)`-eigenlattice in rank `44`** from Minkowski's
theorem and minimum `≥ 14`: `det ≥ 5153` (`(14π/4)⁴⁴ / (22!)² = 5152.94…`). -/
theorem determinant_neg_four_lower_bound_sharp {A : Matrix V V ℤ} (hA : Conway99.IsTarget A)
    (hrank : Module.finrank ℤ (eigenModule A (-4)) = 44) :
    (5153 : ℤ) ≤ (eigenLattice A (-4)).determinant := by
  have h := minkowski_neg_four_rank hA hrank
  by_contra hlt
  have hle : (eigenLattice A (-4)).determinant ≤ 5152 := by omega
  have hleR : (((eigenLattice A (-4)).determinant : ℤ) : ℝ) ≤ 5152 := by exact_mod_cast hle
  have hpi : (3.141592 : ℝ) ^ 44 ≤ Real.pi ^ 44 :=
    pow_le_pow_left₀ (by norm_num) Real.pi_gt_d6.le 44
  have hfac : ((Nat.factorial 22 : ℕ) : ℝ) = 1124000727777607680000 := by
    norm_num [Nat.factorial]
  rw [hfac] at h
  have h1 : (14 : ℝ) ^ 44 * (3.141592 : ℝ) ^ 44 ≤
      4 ^ 44 * (1124000727777607680000 : ℝ) ^ 2 * 5152 :=
    calc (14 : ℝ) ^ 44 * (3.141592 : ℝ) ^ 44 ≤ (14 : ℝ) ^ 44 * Real.pi ^ 44 := by gcongr
      _ ≤ 4 ^ 44 * (1124000727777607680000 : ℝ) ^ 2 * (eigenLattice A (-4)).determinant := h
      _ ≤ 4 ^ 44 * (1124000727777607680000 : ℝ) ^ 2 * 5152 := by gcongr
  norm_num at h1

/-- In rank `44` the determinant of the `(-4)`-eigenlattice is at least `5000`. -/
theorem determinant_neg_four_lower_bound {A : Matrix V V ℤ} (hA : Conway99.IsTarget A)
    (hrank : Module.finrank ℤ (eigenModule A (-4)) = 44) :
    (5000 : ℤ) ≤ (eigenLattice A (-4)).determinant :=
  le_trans (by norm_num) (determinant_neg_four_lower_bound_sharp hA hrank)

end Conway99T

#print axioms Conway99T.isPosDef_eigenLattice
#print axioms Conway99T.isEven_eigenLattice
#print axioms Conway99T.fourteen_le_minimum
#print axioms Conway99T.twelve_le_minimum_three
#print axioms Conway99T.gaussSign_eigenLattice
#print axioms Conway99T.minkowski_neg_four
#print axioms Conway99T.determinant_neg_four_lower_bound_sharp
#print axioms Conway99T.determinant_neg_four_lower_bound
