import Mathlib
import TcDefs
import TcEigenLattice
import TcExponent
import TcRank
import TcDual
import TcDet
import LPDefs
import LPBound
import TauCeti.LinearAlgebra.IntegralLattice.PosDef.Covolume

/-!
# The linear programming bound for the `(-4)`-eigenlattice with its known dual vectors (§19)

Let `A` be the adjacency matrix of an `srg(99,14,1,2)`, `K = eigenLattice A (-4)` (rank `44`,
`det K = 9 * 7 ^ a`, all nonzero vectors of norm at least `14`).  The dual lattice of `K` contains
the vectors `P z = Q₁ z / 63` for `z ∈ ℤ^V`, of norm `z ⬝ᵥ Q₁ z / 63 = qf A z / 63`.

`lp_bound_neg_four`: for a real polynomial `p` and `α > 0` with

* `p(π m) ≤ 0` for the integers `m ≥ 14`,
* `q(y) ≥ 0` for `y ≥ 0`, where `q = dualPoly 22 α p`,

and for every finite set `Z` of integer vectors on which `z ↦ Q₁ z` is injective and nonzero,

  `α⁻²² (q(0) + ∑_{z ∈ Z} q(π qf(z)/63) exp(-π qf(z)/(63 α))) ≤ √(9 * 7 ^ a) * p(0)`.

This is `Conway99LP.lp_bound` (Poisson summation, `LPBound.lean`) applied to a realization of `K`
in Euclidean space.
-/

open Matrix Module Polynomial
open scoped InnerProductSpace Real

namespace Conway99T

variable {V : Type*} [Fintype V] [DecidableEq V] {A : Matrix V V ℤ}

/-- `Q₁ z = 27 z - 9 A z + (∑ z) 1`. -/
theorem Q₁_mulVec_eq (A : Matrix V V ℤ) (z : V → ℤ) :
    Q₁ A *ᵥ z = fun u => 27 * z u - 9 * (A *ᵥ z) u + ∑ v, z v := by
  funext u
  simp only [Q₁, Matrix.add_mulVec, Matrix.sub_mulVec, Matrix.smul_mulVec, Matrix.one_mulVec,
    ones_mulVec, Pi.add_apply, Pi.sub_apply, Pi.smul_apply, smul_eq_mul]

/-- `z ⬝ᵥ Q₁ z = qf A z = 63 ‖P z‖²`. -/
theorem dotProduct_Q₁_mulVec (A : Matrix V V ℤ) (z : V → ℤ) :
    z ⬝ᵥ (Q₁ A *ᵥ z) = Conway99LP.qf A z := by
  have h : Q₁ A *ᵥ z = (27 : ℤ) • z - (9 : ℤ) • (A *ᵥ z) + (fun _ => ∑ v, z v) := by
    simp only [Q₁, Matrix.add_mulVec, Matrix.sub_mulVec, Matrix.smul_mulVec, Matrix.one_mulVec,
      ones_mulVec]
  have h3 : z ⬝ᵥ (fun _ => ∑ v, z v) = (∑ u, z u) ^ 2 := by
    simp only [dotProduct]
    rw [← Finset.sum_mul, sq]
  rw [h, dotProduct_add, dotProduct_sub, dotProduct_smul, dotProduct_smul, h3, Conway99LP.qf]
  simp only [smul_eq_mul]

/-- `Q₁` is symmetric: `(Q₁ z) ⬝ᵥ x = z ⬝ᵥ (Q₁ x)`. -/
theorem Q₁_mulVec_dotProduct (hA : Conway99.IsTarget A) (z x : V → ℤ) :
    (Q₁ A *ᵥ z) ⬝ᵥ x = z ⬝ᵥ (Q₁ A *ᵥ x) := by
  rw [dotProduct_comm, Matrix.dotProduct_mulVec, ← Matrix.mulVec_transpose, (Q₁_isSymm hA).eq,
    dotProduct_comm]

/-- **The linear programming bound for `K` with known dual vectors.** -/
theorem lp_bound_neg_four (hA : Conway99.IsTarget A) (hcard : Fintype.card V = 99)
    (p : ℝ[X]) {α : ℝ} (hα : 0 < α)
    (hp : ∀ m : ℕ, 14 ≤ m → p.eval (π * m) ≤ 0)
    (hq : ∀ y : ℝ, 0 ≤ y → 0 ≤ (Conway99LP.dualPoly 22 α p).eval y)
    (Z : Finset (V → ℤ))
    (hinj : ∀ z ∈ Z, ∀ z' ∈ Z, Q₁ A *ᵥ z = Q₁ A *ᵥ z' → z = z')
    (hne : ∀ z ∈ Z, Q₁ A *ᵥ z ≠ 0) :
    α ^ (-22 : ℝ) * ((Conway99LP.dualPoly 22 α p).eval 0 +
        ∑ z ∈ Z, (Conway99LP.dualPoly 22 α p).eval (π * (Conway99LP.qf A z : ℝ) / 63) *
          Real.exp (-(π * (Conway99LP.qf A z : ℝ) / 63) / α))
      ≤ Real.sqrt (9 * 7 ^ rankSeven A) * p.eval 0 := by
  classical
  have hL : (eigenLattice A (-4)).IsPosDef := isPosDef_eigenLattice A (-4)
  have hnd : (eigenLattice A (-4)).IsNondegenerate :=
    ⟨((eigenLattice A (-4)).isPosDef_iff_isPosSemidef_and_nondegenerate.mp hL).2⟩
  obtain ⟨φ, hφ, hspan⟩ := hL.exists_realization
  have hrank : finrank ℤ (eigenLattice A (-4)) = 44 := by
    rw [finrank_eigenLattice, finrank_eigenModule_neg_four hA hcard]
  have hdisc := TauCeti.IntegralLattice.discreteTopology_range hφ
  have hZL : IsZLattice ℝ (LinearMap.range φ) := ⟨by rw [LinearMap.coe_range, hspan]⟩
  have hφinj : Function.Injective φ := TauCeti.IntegralLattice.injective_of_inner_eq hφ
  have hfin : (finrank ℝ (EuclideanSpace ℝ (Fin (finrank ℤ (eigenLattice A (-4))))) : ℝ) = 44 := by
    rw [finrank_euclideanSpace, Fintype.card_fin, hrank]
    norm_num
  -- the inner product of realized eigenvectors is the dot product
  have hinner : ∀ x y : eigenModule A (-4),
      ⟪φ (eigenEquiv A (-4) x), φ (eigenEquiv A (-4) y)⟫_ℝ =
        (((x : V → ℤ) ⬝ᵥ (y : V → ℤ) : ℤ) : ℝ) := by
    intro x y
    rw [hφ, integralForm_eigenEquiv]
  -- the dual vector `P z`
  let Qz : (V → ℤ) → eigenModule A (-4) := fun z =>
    ⟨Q₁ A *ᵥ z, mulVec_mem_eigenModule (mul_Q₁ hA) z⟩
  let w : (V → ℤ) → EuclideanSpace ℝ (Fin (finrank ℤ (eigenLattice A (-4)))) := fun z =>
    (63 : ℝ)⁻¹ • φ (eigenEquiv A (-4) (Qz z))
  have hw_dual : ∀ z, w z ∈ ZLattice.dual (LinearMap.range φ) := by
    intro z
    rw [ZLattice.mem_dual]
    rintro _ ⟨y, rfl⟩
    obtain ⟨x, rfl⟩ := (eigenEquiv A (-4)).surjective y
    refine ⟨z ⬝ᵥ (x : V → ℤ), ?_⟩
    rw [inner_smul_left, hinner]
    have h1 : (Qz z : V → ℤ) ⬝ᵥ (x : V → ℤ) = 63 * (z ⬝ᵥ (x : V → ℤ)) := by
      change (Q₁ A *ᵥ z) ⬝ᵥ (x : V → ℤ) = _
      rw [Q₁_mulVec_dotProduct hA, Q₁_mulVec hA x.2, dotProduct_smul, smul_eq_mul]
    rw [h1]
    push_cast
    simp
  have hw_norm : ∀ z, ‖w z‖ ^ 2 = (Conway99LP.qf A z : ℝ) / 63 := by
    intro z
    rw [← real_inner_self_eq_norm_sq, inner_smul_left, inner_smul_right, hinner]
    have h1 : (Qz z : V → ℤ) ⬝ᵥ (Qz z : V → ℤ) = 63 * Conway99LP.qf A z := by
      change (Q₁ A *ᵥ z) ⬝ᵥ (Q₁ A *ᵥ z) = _
      rw [Q₁_mulVec_dotProduct hA, Q₁_mulVec hA (mulVec_mem_eigenModule (mul_Q₁ hA) z),
        dotProduct_smul, smul_eq_mul, dotProduct_Q₁_mulVec]
    rw [h1]
    push_cast
    simp
    ring
  have hw_inj : ∀ z z', w z = w z' → Q₁ A *ᵥ z = Q₁ A *ᵥ z' := by
    intro z z' h
    have h1 : φ (eigenEquiv A (-4) (Qz z)) = φ (eigenEquiv A (-4) (Qz z')) :=
      smul_right_injective _ (by norm_num : (63 : ℝ)⁻¹ ≠ 0) h
    have h2 := (eigenEquiv A (-4)).injective (hφinj h1)
    exact congrArg Subtype.val h2
  have hw_zero : ∀ z, w z = 0 → Q₁ A *ᵥ z = 0 := by
    intro z h
    have hQ0 : Qz 0 = 0 := Subtype.ext (Matrix.mulVec_zero _)
    have hw0 : w 0 = 0 := by
      change (63 : ℝ)⁻¹ • φ (eigenEquiv A (-4) (Qz 0)) = 0
      rw [hQ0, LinearEquiv.map_zero, LinearMap.map_zero, smul_zero]
    have h1 := hw_inj z 0 (h.trans hw0.symm)
    rw [Matrix.mulVec_zero] at h1
    exact h1
  -- apply the general bound
  have hmain := Conway99LP.lp_bound (LinearMap.range φ) p hα
    (by
      rintro _ ⟨y, rfl⟩ hy
      obtain ⟨x, rfl⟩ := (eigenEquiv A (-4)).surjective y
      have hx0 : (x : V → ℤ) ≠ 0 := by
        intro h0
        apply hy
        have : x = 0 := Subtype.ext h0
        rw [this, LinearEquiv.map_zero, LinearMap.map_zero]
      have h14 : 14 ≤ (x : V → ℤ) ⬝ᵥ (x : V → ℤ) :=
        Conway99.fourteen_le_norm hA (mem_eigenModule.mp x.2) hx0
      have hnorm : ‖φ (eigenEquiv A (-4) x)‖ ^ 2 =
          (((x : V → ℤ) ⬝ᵥ (x : V → ℤ)).toNat : ℝ) := by
        rw [← real_inner_self_eq_norm_sq, hinner]
        have : (((x : V → ℤ) ⬝ᵥ (x : V → ℤ)).toNat : ℤ) = (x : V → ℤ) ⬝ᵥ (x : V → ℤ) :=
          Int.toNat_of_nonneg (by omega)
        exact_mod_cast this.symm
      rw [hnorm]
      exact hp _ (by omega))
    (by
      intro y _
      rw [hfin]
      have h22 : (44 : ℝ) / 2 = 22 := by norm_num
      rw [h22]
      exact hq _ (by positivity))
    (Z.image w)
    (by
      intro y hy
      obtain ⟨z, _, rfl⟩ := Finset.mem_image.mp hy
      exact hw_dual z)
    (by
      intro h0
      obtain ⟨z, hz, hz0⟩ := Finset.mem_image.mp h0
      exact hne z hz (hw_zero z hz0))
  rw [hfin] at hmain
  have h22 : (44 : ℝ) / 2 = 22 := by norm_num
  have h22' : -(44 : ℝ) / 2 = -22 := by norm_num
  rw [h22, h22'] at hmain
  have hsum : ∑ y ∈ Z.image w, (Conway99LP.dualPoly 22 α p).eval (π * ‖y‖ ^ 2) *
        Real.exp (-(π * ‖y‖ ^ 2) / α) =
      ∑ z ∈ Z, (Conway99LP.dualPoly 22 α p).eval (π * (Conway99LP.qf A z : ℝ) / 63) *
        Real.exp (-(π * (Conway99LP.qf A z : ℝ) / 63) / α) := by
    rw [Finset.sum_image (fun z hz z' hz' h => hinj z hz z' hz' (hw_inj z z' h))]
    refine Finset.sum_congr rfl fun z _ => ?_
    rw [hw_norm, mul_div_assoc]
  rw [hsum] at hmain
  have hcov : ZLattice.covolume (LinearMap.range φ) = Real.sqrt (9 * 7 ^ rankSeven A) := by
    have hsq := TauCeti.IntegralLattice.covolume_range_sq_eq_determinant hφ hspan
    rw [determinant_neg_four_eq hA hcard] at hsq
    have hpos := ZLattice.covolume_pos (LinearMap.range φ) MeasureTheory.volume
    rw [← Real.sqrt_sq hpos.le, hsq]
    push_cast
    rfl
  rw [hcov] at hmain
  exact hmain

end Conway99T

#print axioms Conway99T.lp_bound_neg_four
