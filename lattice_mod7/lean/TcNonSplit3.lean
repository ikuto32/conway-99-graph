import Mathlib
import TcDet
import TcNonSplit2

/-!
# `rank_{F_7}(A - 3 I + 3 J) ≠ 44` (Theorem 3.3 of the note)

Let `A` be the adjacency matrix of an `srg(99,14,1,2)` and `a = rankSeven A`.  If `a = 44`, the
rank of the `(-4)`-eigenlattice `K`, take a `ℤ`-basis `k_1, …, k_44` of `K` and integer vectors
`x_1, …, x_44` with `x_i ⬝ᵥ k_j = δ_ij` (`K` is a direct summand of `ℤ^V`).  With
`X = (x_i ⬝ᵥ Q₁ x_j)` and `G_K = (k_i ⬝ᵥ k_j)` one finds `Xᵀ G_K = 63 I`, hence
`det X = 63^44 / (9 * 7^44) = 9^43`, a nonzero square modulo `7`.  As `Q₁ ≡ -2 N_A (mod 7)`, the
Gram determinant of the `x_i` for `N_A` is a nonzero square modulo `7` as well, contradicting
`Conway99T.legendreSym_det_gramN`, which gives the Legendre symbol `-(-1)^22 = -1`.
-/

open Matrix
open scoped TensorProduct

namespace Conway99T

variable {V : Type*} [Fintype V] [DecidableEq V]

attribute [local instance] fact_prime_seven

/-- Theorem 3.3 of the note. -/
theorem rankSeven_ne_fortyfour {A : Matrix V V ℤ} (hA : Conway99.IsTarget A)
    (hcard : Fintype.card V = 99) : rankSeven A ≠ 44 := by
  intro h44
  have hrank := finrank_eigenModule_neg_four hA hcard
  obtain ⟨b⟩ : Nonempty (Module.Basis (Fin 44) ℤ (eigenModule A (-4))) :=
    ⟨Module.finBasisOfFinrankEq ℤ _ hrank⟩
  -- dual vectors
  choose x hx using fun i => exists_dotProduct_eq A (-4) (b.coord i)
  have hxb : ∀ i l, x i ⬝ᵥ (b l : V → ℤ) = if i = l then 1 else 0 := by
    intro i l
    rw [← hx i (b l), Module.Basis.coord_apply, Module.Basis.repr_self, Finsupp.single_apply]
    simp only [eq_comm]
  -- the Gram matrix of the basis
  obtain ⟨GK, hGK⟩ : ∃ GK : Matrix (Fin 44) (Fin 44) ℤ,
      ∀ j l, GK j l = (b j : V → ℤ) ⬝ᵥ (b l : V → ℤ) :=
    ⟨Matrix.of fun j l => (b j : V → ℤ) ⬝ᵥ (b l : V → ℤ), fun _ _ => rfl⟩
  have hdetGK : GK.det = 9 * 7 ^ 44 := by
    have h1 := determinant_neg_four_eq hA hcard
    rw [h44, (eigenLattice A (-4)).determinant_eq_gramDet (b.map (eigenEquiv A (-4))),
      TauCeti.IntegralLattice.gramDet_def] at h1
    rw [← h1]
    congr 1
    ext j l
    rw [hGK, TauCeti.IntegralLattice.gramMatrix_apply, Module.Basis.map_apply,
      Module.Basis.map_apply, integralForm_eigenEquiv]
  -- `Xᵀ G_K = 63 I`
  have hXG : (gramQ A x)ᵀ * GK = (63 : ℤ) • (1 : Matrix (Fin 44) (Fin 44) ℤ) := by
    ext i l
    have hmem := mulVec_mem_eigenModule (mul_Q₁ hA) (x i)
    have hq : (⟨Q₁ A *ᵥ x i, hmem⟩ : eigenModule A (-4)) =
        ∑ j, (x j ⬝ᵥ (Q₁ A *ᵥ x i)) • b j := by
      conv_lhs => rw [← b.sum_repr ⟨Q₁ A *ᵥ x i, hmem⟩]
      refine Finset.sum_congr rfl fun j _ => ?_
      rw [← hx j ⟨Q₁ A *ᵥ x i, hmem⟩, Module.Basis.coord_apply]
    have h1 : (Q₁ A *ᵥ x i) ⬝ᵥ (b l : V → ℤ) =
        ∑ j, (x j ⬝ᵥ (Q₁ A *ᵥ x i)) * ((b j : V → ℤ) ⬝ᵥ (b l : V → ℤ)) := by
      have h := congrArg (fun m : eigenModule A (-4) => dotForm A (-4) m (b l)) hq
      simp only [map_sum, LinearMap.sum_apply, map_smul, LinearMap.smul_apply, smul_eq_mul,
        dotForm_apply] at h
      exact h
    have h2 : (Q₁ A *ᵥ x i) ⬝ᵥ (b l : V → ℤ) = 63 * (x i ⬝ᵥ (b l : V → ℤ)) := by
      rw [dotProduct_comm, Matrix.dotProduct_mulVec, ← Matrix.mulVec_transpose, (Q₁_isSymm hA).eq,
        Q₁_mulVec hA (b l).2, smul_dotProduct, smul_eq_mul, dotProduct_comm]
    rw [Matrix.mul_apply, Matrix.smul_apply, Matrix.one_apply, smul_eq_mul]
    simp only [Matrix.transpose_apply, gramQ, Matrix.of_apply, hGK]
    rw [← h1, h2, hxb]
  have hdetX : (gramQ A x).det = 9 ^ 43 := by
    have h := congrArg Matrix.det hXG
    rw [Matrix.det_mul, Matrix.det_transpose, hdetGK, Matrix.det_smul, Matrix.det_one,
      Fintype.card_fin, mul_one] at h
    have h63 : (63 : ℤ) ^ 44 = 9 ^ 43 * (9 * 7 ^ 44) := by norm_num
    rw [h63] at h
    exact mul_right_cancel₀ (by norm_num) h
  -- modulo `7`
  have hmod : ((((-2) ^ 22) ^ 2 * (gramN A x).det : ℤ) : ZMod 7) =
      (((3 ^ 43) ^ 2 : ℤ) : ZMod 7) := by
    have h := intCast_det_gramQ A x
    rw [hdetX] at h
    have h3 : ((3 : ℤ) ^ 43) ^ 2 = 9 ^ 43 := by norm_num
    rw [h3, h]
    push_cast
    ring
  have h30 : (((3 : ℤ) ^ 43 : ℤ) : ZMod 7) ≠ 0 := by
    rw [Int.cast_pow]
    exact pow_ne_zero 43 (by decide : ((3 : ℤ) : ZMod 7) ≠ 0)
  have h20 : (((-2 : ℤ) ^ 22 : ℤ) : ZMod 7) ≠ 0 := by
    rw [Int.cast_pow]
    exact pow_ne_zero 22 (by decide : ((-2 : ℤ) : ZMod 7) ≠ 0)
  have hGne : ((gramN A x).det : ZMod 7) ≠ 0 := by
    intro h0
    rw [Int.cast_mul, h0, mul_zero, Int.cast_pow] at hmod
    exact pow_ne_zero _ h30 hmod.symm
  have hdvd : ¬ (7 : ℤ) ∣ (gramN A x).det := fun h =>
    hGne ((ZMod.intCast_zmod_eq_zero_iff_dvd _ 7).2 (by exact_mod_cast h))
  have h1 := legendreSym_det_gramN_of_eq hA hcard h44.symm x hdvd
  have h2 := legendreSym_congr hmod
  rw [legendreSym.mul, legendreSym.sq_one' 7 h20, legendreSym.sq_one' 7 h30, one_mul] at h2
  rw [h2] at h1
  norm_num at h1

end Conway99T

#print axioms Conway99T.legendreSym_det_gramN
#print axioms Conway99T.exists_not_dvd_det_gramN
#print axioms Conway99T.rankSeven_ne_fortyfour
