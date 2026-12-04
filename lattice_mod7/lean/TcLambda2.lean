import Mathlib
import TcDefs
import TcEigenLattice
import TcExponent
import TcRank
import TcDual
import TcDet
import LPDefs
import TcLPBound
import TcLambda1
import TauCeti.LinearAlgebra.IntegralLattice.PosDef.Covolume
import TauCeti.Algebra.Module.ZLattice.Integral

/-!
# The index-`3` even overlattice `Λ` of the `(-4)`-eigenlattice

Let `A` be the adjacency matrix of an `srg(99,14,1,2)`, `K = eigenModule A (-4)` (rank `44`,
`det K = 9 * 7 ^ a`), realized in a Euclidean space `E` by a `ℤ`-linear map `φ : K → E` carrying
the dot product to the inner product.  Put

  `Λ = overlattice φ = (1/3) φ (congModule A)`,

where `congModule A` consists of the `w ∈ K` all of whose entries are congruent modulo `3`
(`congModule A = 3 K + ℤ q` for a column `q = Q₁ e_{u₀}` of `Q₁`, so `Λ = φ(K) + ℤ φ(q)/3`).

* `overlattice_even`: `‖x‖² ∈ 2ℤ` for `x ∈ Λ`;
* `overlattice_cases`: `x ∈ Λ` lies in `φ(K)` or has `‖x‖² ≥ 22`; hence
  `overlattice_min`: nonzero vectors of `Λ` have `‖x‖² ≥ 14`;
* `relIndex_overlattice`: `[Λ : φ(K)] = 3`;
* `dualVec hA φ z = φ(Q₁ z)/63`, `dualVec_mem_dual_overlattice`: it lies in the dual of `Λ` if
  `3 ∣ ∑ z`; `exists_eq_dualVec`: every vector of the dual of `φ(K)` is a `dualVec`;
  `seven_mul_norm_sq_dual`: `7 ‖y‖² ∈ 2ℤ` for `y` in the dual of `Λ`;
* `exists_overlattice`: the summary, with `covolume Λ = √(7 ^ a)`.
-/

open Matrix Module
open scoped InnerProductSpace

namespace Conway99T

variable {V : Type*} [Fintype V] [DecidableEq V] {A : Matrix V V ℤ}

section Realization

variable {E : Type*} [NormedAddCommGroup E] [InnerProductSpace ℝ E]

/-- `v ↦ φ v / 3`. -/
noncomputable def third (φ : eigenModule A (-4) →ₗ[ℤ] E) : eigenModule A (-4) →ₗ[ℤ] E where
  toFun v := (3 : ℝ)⁻¹ • φ v
  map_add' x y := by rw [map_add, smul_add]
  map_smul' m x := by rw [map_smul, RingHom.id_apply, smul_comm]

omit [DecidableEq V] in
theorem third_apply (φ : eigenModule A (-4) →ₗ[ℤ] E) (v : eigenModule A (-4)) :
    third φ v = (3 : ℝ)⁻¹ • φ v := rfl

omit [DecidableEq V] in
theorem third_three_smul (φ : eigenModule A (-4) →ₗ[ℤ] E) (v : eigenModule A (-4)) :
    third φ ((3 : ℤ) • v) = φ v := by
  rw [third_apply, map_smul, ← Int.cast_smul_eq_zsmul ℝ, smul_smul]
  norm_num

omit [DecidableEq V] in
theorem third_injective {φ : eigenModule A (-4) →ₗ[ℤ] E} (hφinj : Function.Injective φ) :
    Function.Injective (third φ) := fun _ _ h =>
  hφinj (smul_right_injective _ (by norm_num : (3 : ℝ)⁻¹ ≠ 0) h)

/-- The overlattice `Λ = (1/3) φ (congModule A)` of `φ(K)`. -/
noncomputable def overlattice (φ : eigenModule A (-4) →ₗ[ℤ] E) : Submodule ℤ E :=
  (congModule A).map (third φ)

omit [DecidableEq V] in
theorem range_le_overlattice (φ : eigenModule A (-4) →ₗ[ℤ] E) :
    LinearMap.range φ ≤ overlattice φ := by
  rintro _ ⟨v, rfl⟩
  exact ⟨(3 : ℤ) • v, three_smul_mem_congModule v, third_three_smul φ v⟩

variable {φ : eigenModule A (-4) →ₗ[ℤ] E}

section Inner

variable (hφ : ∀ x y : eigenModule A (-4),
  ⟪φ x, φ y⟫_ℝ = (((x : V → ℤ) ⬝ᵥ (y : V → ℤ) : ℤ) : ℝ))
include hφ

omit [DecidableEq V] in
theorem norm_sq_third (w : eigenModule A (-4)) :
    ‖third φ w‖ ^ 2 = (((w : V → ℤ) ⬝ᵥ (w : V → ℤ) : ℤ) : ℝ) / 9 := by
  rw [← real_inner_self_eq_norm_sq, third_apply, real_inner_smul_left, real_inner_smul_right, hφ]
  ring

omit [DecidableEq V] in
/-- A map carrying the dot product to the inner product is injective. -/
theorem injective_of_inner : Function.Injective φ := by
  intro x y h
  have h0 : φ (x - y) = 0 := by rw [map_sub, h, sub_self]
  have h1 : ((((x - y : eigenModule A (-4)) : V → ℤ) ⬝ᵥ ((x - y : eigenModule A (-4)) : V → ℤ) :
      ℤ) : ℝ) = 0 := by
    rw [← hφ, h0, inner_zero_left]
  have h2 : ((x - y : eigenModule A (-4)) : V → ℤ) = 0 :=
    dotProduct_self_eq_zero.mp (by exact_mod_cast h1)
  exact sub_eq_zero.mp (Subtype.ext h2)

/-- A vector of `Λ` lies in `φ(K)` or has squared norm at least `22`. -/
theorem overlattice_cases (hA : Conway99.IsTarget A) (hcard : Fintype.card V = 99) {x : E}
    (hx : x ∈ overlattice φ) : (∃ v : eigenModule A (-4), φ v = x) ∨ (22 : ℝ) ≤ ‖x‖ ^ 2 := by
  obtain ⟨w, hw, rfl⟩ := hx
  obtain ⟨ε, hε, k, hk⟩ := exists_eq_add_three_mul hw
  rcases hε with rfl | hε
  · left
    obtain ⟨v, rfl⟩ := exists_three_smul (k := k) (fun i => by rw [hk i]; ring)
    exact ⟨v, (third_three_smul φ v).symm⟩
  · right
    have hsum := sum_eq_zero_of_mem_eigenModule hA (by norm_num) w.2
    have h198 := le_dotProduct_self_of_cong hcard hε hk hsum
    rw [norm_sq_third hφ]
    have h : (198 : ℝ) ≤ (((w : V → ℤ) ⬝ᵥ (w : V → ℤ) : ℤ) : ℝ) := by exact_mod_cast h198
    linarith

/-- `Λ` is even. -/
theorem overlattice_even (hA : Conway99.IsTarget A) (hcard : Fintype.card V = 99) {x : E}
    (hx : x ∈ overlattice φ) : ∃ m : ℤ, ‖x‖ ^ 2 = 2 * m := by
  obtain ⟨w, hw, rfl⟩ := hx
  obtain ⟨ε, -, k, hk⟩ := exists_eq_add_three_mul hw
  have hsum := sum_eq_zero_of_mem_eigenModule hA (by norm_num) w.2
  have hdot := dotProduct_self_of_cong hcard hk hsum
  obtain ⟨a, ha⟩ : Even ((w : V → ℤ) ⬝ᵥ (w : V → ℤ)) :=
    Conway99b.even_norm ⟨hA.entries, hA.symm, hA.diag, hA.sq⟩ (mem_eigenModule.mp w.2)
      (by norm_num)
  obtain ⟨N, hN⟩ : ∃ N : ℤ, (w : V → ℤ) ⬝ᵥ (w : V → ℤ) = 9 * N :=
    ⟨∑ i, k i ^ 2 - 11 * ε ^ 2, by rw [hdot]; ring⟩
  obtain ⟨m, hm⟩ : ∃ m : ℤ, N = 2 * m := ⟨N - 4 * N + a - N, by omega⟩
  refine ⟨m, ?_⟩
  rw [norm_sq_third hφ, hN, hm]
  push_cast
  ring

/-- The nonzero vectors of `Λ` have squared norm at least `14`. -/
theorem overlattice_min (hA : Conway99.IsTarget A) (hcard : Fintype.card V = 99) {x : E}
    (hx : x ∈ overlattice φ) (hx0 : x ≠ 0) : (14 : ℝ) ≤ ‖x‖ ^ 2 := by
  rcases overlattice_cases hφ hA hcard hx with ⟨v, rfl⟩ | h
  · have hv0 : (v : V → ℤ) ≠ 0 := by
      intro h0
      apply hx0
      have : v = 0 := Subtype.ext h0
      rw [this, map_zero]
    have h14 := Conway99.fourteen_le_norm hA (mem_eigenModule.mp v.2) hv0
    rw [← real_inner_self_eq_norm_sq, hφ]
    exact_mod_cast h14
  · linarith

/-! ### The dual vectors -/

/-- The dual vector `P z = φ(Q₁ z) / 63`. -/
noncomputable def dualVec (hA : Conway99.IsTarget A) (φ : eigenModule A (-4) →ₗ[ℤ] E)
    (z : V → ℤ) : E :=
  (63 : ℝ)⁻¹ • φ ⟨Q₁ A *ᵥ z, mulVec_mem_eigenModule (mul_Q₁ hA) z⟩

theorem inner_dualVec (hA : Conway99.IsTarget A) (z : V → ℤ) (x : eigenModule A (-4)) :
    ⟪dualVec hA φ z, φ x⟫_ℝ = ((z ⬝ᵥ (x : V → ℤ) : ℤ) : ℝ) := by
  rw [dualVec, real_inner_smul_left, hφ]
  have h1 : (Q₁ A *ᵥ z) ⬝ᵥ (x : V → ℤ) = 63 * (z ⬝ᵥ (x : V → ℤ)) := by
    rw [Q₁_mulVec_dotProduct hA, Q₁_mulVec hA x.2, dotProduct_smul, smul_eq_mul]
  change (63 : ℝ)⁻¹ * (((Q₁ A *ᵥ z) ⬝ᵥ (x : V → ℤ) : ℤ) : ℝ) = _
  rw [h1]
  push_cast
  ring

theorem inner_dualVec_third (hA : Conway99.IsTarget A) (z : V → ℤ) (x : eigenModule A (-4)) :
    ⟪dualVec hA φ z, third φ x⟫_ℝ = ((z ⬝ᵥ (x : V → ℤ) : ℤ) : ℝ) / 3 := by
  rw [third_apply, real_inner_smul_right, inner_dualVec hφ hA]
  ring

theorem norm_sq_dualVec (hA : Conway99.IsTarget A) (z : V → ℤ) :
    ‖dualVec hA φ z‖ ^ 2 = (Conway99LP.qf A z : ℝ) / 63 := by
  rw [← real_inner_self_eq_norm_sq]
  have key : ⟪dualVec hA φ z, dualVec hA φ z⟫_ℝ = (63 : ℝ)⁻¹ * ⟪dualVec hA φ z,
      φ ⟨Q₁ A *ᵥ z, mulVec_mem_eigenModule (mul_Q₁ hA) z⟩⟫_ℝ := real_inner_smul_right _ _ _
  rw [key, inner_dualVec hφ hA]
  have h1 : z ⬝ᵥ (Q₁ A *ᵥ z) = Conway99LP.qf A z := dotProduct_Q₁_mulVec A z
  change (63 : ℝ)⁻¹ * ((z ⬝ᵥ (Q₁ A *ᵥ z) : ℤ) : ℝ) = _
  rw [h1]
  ring

theorem dualVec_injective (hA : Conway99.IsTarget A) {z z' : V → ℤ}
    (h : dualVec hA φ z = dualVec hA φ z') : Q₁ A *ᵥ z = Q₁ A *ᵥ z' := by
  have h1 := smul_right_injective _ (by norm_num : (63 : ℝ)⁻¹ ≠ 0) h
  exact congrArg Subtype.val (injective_of_inner hφ h1)

/-- `P z` lies in the dual of `Λ` if `3 ∣ ∑ z`. -/
theorem dualVec_mem_dual_overlattice (hA : Conway99.IsTarget A) {z : V → ℤ}
    (h3 : (3 : ℤ) ∣ ∑ u, z u) : dualVec hA φ z ∈ ZLattice.dual (overlattice φ) := by
  rw [ZLattice.mem_dual]
  rintro _ ⟨w, hw, rfl⟩
  obtain ⟨ε, -, k, hk⟩ := exists_eq_add_three_mul hw
  obtain ⟨s, hs⟩ := h3
  refine ⟨ε * s + z ⬝ᵥ k, ?_⟩
  have h := dotProduct_of_cong hk z
  rw [hs] at h
  rw [inner_dualVec_third hφ hA, h]
  push_cast
  ring

/-- Every vector of the dual of `φ(K)` is a `P z`. -/
theorem exists_eq_dualVec (hA : Conway99.IsTarget A)
    (hspan : Submodule.span ℝ (Set.range φ) = ⊤) {y : E}
    (hy : y ∈ ZLattice.dual (LinearMap.range φ)) : ∃ z : V → ℤ, y = dualVec hA φ z := by
  rw [ZLattice.mem_dual] at hy
  have h : ∀ v : eigenModule A (-4), ∃ m : ℤ, ⟪y, φ v⟫_ℝ = m := fun v => hy _ ⟨v, rfl⟩
  choose m hm using h
  let f : eigenModule A (-4) →ₗ[ℤ] ℤ :=
    { toFun := m
      map_add' := fun a b => by
        have : ((m (a + b) : ℤ) : ℝ) = ((m a + m b : ℤ) : ℝ) := by
          rw [← hm, map_add, inner_add_right, hm, hm]
          push_cast
          rfl
        exact_mod_cast this
      map_smul' := fun c a => by
        have : ((m (c • a) : ℤ) : ℝ) = ((c * m a : ℤ) : ℝ) := by
          rw [← hm, map_smul, ← Int.cast_smul_eq_zsmul ℝ, real_inner_smul_right, hm]
          push_cast
          rfl
        have h' : m (c • a) = c * m a := by exact_mod_cast this
        simpa using h' }
  obtain ⟨z, hz⟩ := exists_dotProduct_eq A (-4) f
  refine ⟨z, ?_⟩
  have h0 : ∀ x ∈ Submodule.span ℝ (Set.range φ), ⟪y - dualVec hA φ z, x⟫_ℝ = 0 := by
    intro x hx
    induction hx using Submodule.span_induction with
    | mem x hx =>
      obtain ⟨v, rfl⟩ := hx
      rw [inner_sub_left, hm, inner_dualVec hφ hA, ← hz]
      exact sub_self _
    | zero => exact inner_zero_right _
    | add a b _ _ ha hb => rw [inner_add_right, ha, hb, add_zero]
    | smul c a _ ha => rw [real_inner_smul_right, ha, mul_zero]
  have h1 := h0 (y - dualVec hA φ z) (by rw [hspan]; trivial)
  exact sub_eq_zero.mp (inner_self_eq_zero.mp h1)

/-- `7 ‖y‖² ∈ 2ℤ` for every `y` in the dual of `Λ`. -/
theorem seven_mul_norm_sq_dual (hA : Conway99.IsTarget A)
    (hspan : Submodule.span ℝ (Set.range φ) = ⊤) (u₀ : V) {y : E}
    (hy : y ∈ ZLattice.dual (overlattice φ)) : ∃ m : ℤ, 7 * ‖y‖ ^ 2 = 2 * m := by
  obtain ⟨z, rfl⟩ := exists_eq_dualVec hφ hA hspan
    (ZLattice.dual_anti (range_le_overlattice φ) hy)
  rw [ZLattice.mem_dual] at hy
  obtain ⟨m, hm⟩ := hy _ ⟨qv hA u₀, qv_mem_congModule hA u₀, rfl⟩
  rw [inner_dualVec_third hφ hA] at hm
  obtain ⟨k, hk⟩ := qv_apply hA u₀
  have h1 := dotProduct_of_cong hk z
  have h2 : z ⬝ᵥ (qv hA u₀ : V → ℤ) = 3 * m := by
    have : ((z ⬝ᵥ (qv hA u₀ : V → ℤ) : ℤ) : ℝ) = ((3 * m : ℤ) : ℝ) := by
      push_cast
      linarith
    exact_mod_cast this
  have h3 : (3 : ℤ) ∣ ∑ u, z u := ⟨m - z ⬝ᵥ k, by linarith⟩
  obtain ⟨c, hc⟩ := eighteen_dvd_qf hA h3
  refine ⟨c, ?_⟩
  rw [norm_sq_dualVec hφ hA, hc]
  push_cast
  ring

end Inner

/-! ### The index of `φ(K)` in `Λ` -/

/-- Reduction modulo `3` of the coordinate at `u₀`. -/
def evalMod (A : Matrix V V ℤ) (u₀ : V) : eigenModule A (-4) →+ ZMod 3 where
  toFun w := (((w : V → ℤ) u₀ : ℤ) : ZMod 3)
  map_zero' := by simp
  map_add' x y := by simp

omit [DecidableEq V] in
theorem evalMod_eq_zero_iff (u₀ : V) (w : eigenModule A (-4)) :
    evalMod A u₀ w = 0 ↔ (3 : ℤ) ∣ (w : V → ℤ) u₀ :=
  ZMod.intCast_zmod_eq_zero_iff_dvd _ 3

/-- `[Λ : φ(K)] = 3`. -/
theorem relIndex_overlattice (hA : Conway99.IsTarget A) (hφinj : Function.Injective φ) (u₀ : V) :
    (LinearMap.range φ).toAddSubgroup.relIndex (overlattice φ).toAddSubgroup = 3 := by
  have hψinj : Function.Injective ((third φ : eigenModule A (-4) →ₗ[ℤ] E) :
      eigenModule A (-4) →+ E) := third_injective hφinj
  have h1 : (overlattice φ).toAddSubgroup =
      (congModule A).toAddSubgroup.map ((third φ : eigenModule A (-4) →ₗ[ℤ] E) :
        eigenModule A (-4) →+ E) := Submodule.map_toAddSubgroup _ _
  have h2 : (LinearMap.range φ).toAddSubgroup =
      ((evalMod A u₀).ker ⊓ (congModule A).toAddSubgroup).map
        ((third φ : eigenModule A (-4) →ₗ[ℤ] E) : eigenModule A (-4) →+ E) := by
    ext x
    constructor
    · rintro ⟨v, rfl⟩
      have hker : evalMod A u₀ ((3 : ℤ) • v) = 0 :=
        (evalMod_eq_zero_iff u₀ _).mpr ⟨(v : V → ℤ) u₀, by simp⟩
      exact ⟨(3 : ℤ) • v, ⟨hker, three_smul_mem_congModule v⟩, third_three_smul φ v⟩
    · rintro ⟨w, ⟨hg, ⟨t, ht⟩⟩, rfl⟩
      have hg' : evalMod A u₀ w = 0 := hg
      rw [evalMod_eq_zero_iff] at hg'
      have ht3 : (3 : ℤ) ∣ t := by
        have := ht u₀
        omega
      have h : ∀ i, ∃ k : ℤ, (w : V → ℤ) i = 3 * k := fun i => by
        have := ht i
        obtain ⟨a, ha⟩ : (3 : ℤ) ∣ (w : V → ℤ) i := by omega
        exact ⟨a, ha⟩
      choose k hk using h
      obtain ⟨v, rfl⟩ := exists_three_smul hk
      exact ⟨v, (third_three_smul φ v).symm⟩
  have h3 : (congModule A).toAddSubgroup.map (evalMod A u₀) = ⊤ := by
    refine eq_top_iff.mpr fun c _ => ?_
    refine ⟨((c.val : ℕ) : ℤ) • qv hA u₀, (congModule A).smul_mem _ (qv_mem_congModule hA u₀), ?_⟩
    obtain ⟨k, hk⟩ := qv_apply hA u₀
    have hq : evalMod A u₀ (qv hA u₀) = 1 := by
      change (((qv hA u₀ : V → ℤ) u₀ : ℤ) : ZMod 3) = 1
      rw [hk]
      push_cast
      have : (3 : ZMod 3) = 0 := rfl
      rw [this, zero_mul, add_zero]
    rw [map_zsmul, hq, zsmul_one, Int.cast_natCast, ZMod.natCast_zmod_val]
  rw [h1, h2, AddSubgroup.relIndex_map_map_of_injective _ _ hψinj, AddSubgroup.inf_relIndex_right,
    ← AddMonoidHom.comap_bot, AddSubgroup.relIndex_comap, AddSubgroup.relIndex_bot_left, h3,
    AddSubgroup.card_top, Nat.card_zmod]

end Realization

/-! ### The summary -/

/-- The ambient Euclidean space has dimension `44`. -/
theorem finrank_euclideanSpace_neg_four (hA : Conway99.IsTarget A)
    (hcard : Fintype.card V = 99) :
    Module.finrank ℝ (EuclideanSpace ℝ (Fin (finrank ℤ (eigenLattice A (-4))))) = 44 := by
  rw [finrank_euclideanSpace, Fintype.card_fin, finrank_eigenLattice,
    finrank_eigenModule_neg_four hA hcard]

/-- **The index-`3` overlattice `Λ` of the `(-4)`-eigenlattice.** It is an even lattice in
`ℝ⁴⁴` of covolume `√(7 ^ a)`, whose nonzero vectors have squared norm at least `14`, whose vectors
of squared norm less than `22` are (images of) integer `(-4)`-eigenvectors, and whose dual
consists of vectors `y` with `7 ‖y‖² ∈ 2ℤ` and contains the vectors `w z = P z` (`3 ∣ ∑ z`) of
squared norm `qf A z / 63`. -/
theorem exists_overlattice (hA : Conway99.IsTarget A) (hcard : Fintype.card V = 99) :
    ∃ (L : Submodule ℤ (EuclideanSpace ℝ (Fin (finrank ℤ (eigenLattice A (-4))))))
      (_ : DiscreteTopology L) (_ : IsZLattice ℝ L)
      (w : (V → ℤ) → EuclideanSpace ℝ (Fin (finrank ℤ (eigenLattice A (-4)))))
      (φ : eigenModule A (-4) → EuclideanSpace ℝ (Fin (finrank ℤ (eigenLattice A (-4))))),
      (∀ x ∈ L, ∃ m : ℤ, ‖x‖ ^ 2 = 2 * m) ∧
      (∀ y ∈ ZLattice.dual L, ∃ m : ℤ, 7 * ‖y‖ ^ 2 = 2 * m) ∧
      (∀ x ∈ L, x ≠ 0 → 14 ≤ ‖x‖ ^ 2) ∧
      (∀ x ∈ L, ‖x‖ ^ 2 < 22 → ∃ v : eigenModule A (-4), φ v = x) ∧
      (∀ v v', φ v = φ v' → v = v') ∧
      (∀ v : eigenModule A (-4), ‖φ v‖ ^ 2 = (((v : V → ℤ) ⬝ᵥ (v : V → ℤ) : ℤ) : ℝ)) ∧
      ZLattice.covolume L = Real.sqrt (7 ^ rankSeven A) ∧
      (∀ z : V → ℤ, (3 : ℤ) ∣ ∑ u, z u → w z ∈ ZLattice.dual L) ∧
      (∀ z, ‖w z‖ ^ 2 = (Conway99LP.qf A z : ℝ) / 63) ∧
      (∀ z z', w z = w z' → Q₁ A *ᵥ z = Q₁ A *ᵥ z') := by
  classical
  have hL : (eigenLattice A (-4)).IsPosDef := isPosDef_eigenLattice A (-4)
  have hnd : (eigenLattice A (-4)).IsNondegenerate :=
    ⟨((eigenLattice A (-4)).isPosDef_iff_isPosSemidef_and_nondegenerate.mp hL).2⟩
  obtain ⟨φ₀, hφ₀, hspan₀⟩ := hL.exists_realization
  have hne : Nonempty V := Fintype.card_pos_iff.mp (by rw [hcard]; norm_num)
  obtain ⟨u₀⟩ := hne
  -- the realization as a map on the eigenmodule
  let φ : eigenModule A (-4) →ₗ[ℤ] EuclideanSpace ℝ (Fin (finrank ℤ (eigenLattice A (-4)))) :=
    φ₀ ∘ₗ (eigenEquiv A (-4)).toLinearMap
  have hφ : ∀ x y : eigenModule A (-4),
      ⟪φ x, φ y⟫_ℝ = (((x : V → ℤ) ⬝ᵥ (y : V → ℤ) : ℤ) : ℝ) := by
    intro x y
    change ⟪φ₀ (eigenEquiv A (-4) x), φ₀ (eigenEquiv A (-4) y)⟫_ℝ = _
    rw [hφ₀, integralForm_eigenEquiv]
  have hφinj : Function.Injective φ := injective_of_inner hφ
  have hrange : LinearMap.range φ = LinearMap.range φ₀ :=
    LinearMap.range_comp_of_range_eq_top _ (LinearEquiv.range _)
  have hspan : Submodule.span ℝ (Set.range φ) = ⊤ := by
    have h : Set.range φ = Set.range φ₀ := (eigenEquiv A (-4)).surjective.range_comp φ₀
    rw [h, hspan₀]
  -- the lattice `φ(K)`
  have hdisc := TauCeti.IntegralLattice.discreteTopology_range hφ₀
  have hZL : IsZLattice ℝ (LinearMap.range φ₀) := ⟨by rw [LinearMap.coe_range, hspan₀]⟩
  have hcov : ZLattice.covolume (LinearMap.range φ₀) = Real.sqrt (9 * 7 ^ rankSeven A) := by
    have hsq := TauCeti.IntegralLattice.covolume_range_sq_eq_determinant hφ₀ hspan₀
    rw [determinant_neg_four_eq hA hcard] at hsq
    have hpos := ZLattice.covolume_pos (LinearMap.range φ₀) MeasureTheory.volume
    rw [← Real.sqrt_sq hpos.le, hsq]
    push_cast
    rfl
  -- the overlattice
  have heven : ∀ x ∈ overlattice φ, ∃ m : ℤ, ‖x‖ ^ 2 = 2 * m :=
    fun x hx => overlattice_even hφ hA hcard hx
  have hLdisc : DiscreteTopology (overlattice φ) := ZLattice.IsEven.discreteTopology heven
  have hle : LinearMap.range φ₀ ≤ overlattice φ := hrange ▸ range_le_overlattice φ
  have hLZ : IsZLattice ℝ (overlattice φ) :=
    ⟨eq_top_iff.mpr (by
      rw [← hspan₀, ← LinearMap.coe_range]
      exact Submodule.span_mono hle)⟩
  have hidx := relIndex_overlattice hA hφinj u₀
  rw [hrange] at hidx
  have hquot := ZLattice.covolume_div_covolume_eq_relIndex' (LinearMap.range φ₀) (overlattice φ) hle
  rw [hidx, hcov] at hquot
  have hLpos := ZLattice.covolume_pos (overlattice φ) MeasureTheory.volume
  have hcovL : ZLattice.covolume (overlattice φ) = Real.sqrt (7 ^ rankSeven A) := by
    rw [div_eq_iff hLpos.ne'] at hquot
    have h9 : Real.sqrt (9 * 7 ^ rankSeven A) = 3 * Real.sqrt (7 ^ rankSeven A) := by
      rw [Real.sqrt_mul (by norm_num : (0 : ℝ) ≤ 9), show (9 : ℝ) = 3 ^ 2 by norm_num,
        Real.sqrt_sq (by norm_num : (0 : ℝ) ≤ 3)]
    rw [h9] at hquot
    push_cast at hquot
    linarith
  refine ⟨overlattice φ, hLdisc, hLZ, dualVec hA φ, φ, heven, ?_, ?_, ?_, ?_, ?_, hcovL, ?_, ?_, ?_⟩
  · exact fun y hy => seven_mul_norm_sq_dual hφ hA hspan u₀ hy
  · exact fun x hx hx0 => overlattice_min hφ hA hcard hx hx0
  · intro x hx hlt
    rcases overlattice_cases hφ hA hcard hx with h | h
    · exact h
    · exact absurd hlt (not_lt.mpr h)
  · exact fun v v' h => hφinj h
  · intro v
    rw [← real_inner_self_eq_norm_sq, hφ]
  · exact fun z h3 => dualVec_mem_dual_overlattice hφ hA h3
  · exact fun z => norm_sq_dualVec hφ hA z
  · exact fun z z' h => dualVec_injective hφ hA h

end Conway99T

#print axioms Conway99T.exists_overlattice
