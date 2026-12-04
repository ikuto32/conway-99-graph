import Mathlib
import TcDefs
import TcDivSubgroup
import TcExponent

/-!
# The discriminant group of an eigenlattice as a quotient of `ℤ^V`

Let `A` be an integer matrix, `c` an integer, `K = eigenModule A c ⊆ ℤ^V` the module of integer
`c`-eigenvectors and `L = eigenLattice A c` the lattice `K` with the dot product.  Let `Q` be a
symmetric integer matrix whose columns lie in `K` (`A * Q = c • Q`) and which acts as the nonzero
integer `N` on `K`.  Then

  `v ↦ N⁻¹ • (Q *ᵥ v)`

is a surjective homomorphism `ℤ^V → Lᵛ / L` with kernel `divSubgroup Q N = {v | N ∣ Q *ᵥ v}`.

* `Conway99T.mem_eigenModule_of_smul_mem`: `K` is saturated in `ℤ^V`;
* `Conway99T.exists_dotProduct_eq_of_saturated`, `Conway99T.exists_dotProduct_eq`: every integral
  linear functional on a saturated submodule of `ℤ^V` (in particular on `K`) is the dot product
  with an integer vector (a saturated submodule is a direct summand);
* `Conway99T.dualMap`: the homomorphism above, `Conway99T.dualMap_surjective`,
  `Conway99T.dualMap_eq_zero_iff`, `Conway99T.ker_dualMap`: its surjectivity and its kernel;
* `Conway99T.natCard_discriminantGroup_eq_index`, `Conway99T.discriminant_eq_index`: the order of
  the discriminant group, i.e. the discriminant of `L`, is the index of `divSubgroup Q N` in `ℤ^V`.
-/

open Matrix
open scoped TensorProduct

namespace Conway99T

variable {V : Type*} [Fintype V] [DecidableEq V]

/-! ## Saturation and extension of functionals -/

omit [DecidableEq V] in
/-- The eigenmodule is saturated in `ℤ^V`: if a nonzero multiple of `x` is an eigenvector, so is
`x`. -/
theorem mem_eigenModule_of_smul_mem {A : Matrix V V ℤ} {c d : ℤ} (hd : d ≠ 0) {x : V → ℤ}
    (hx : d • x ∈ eigenModule A c) : x ∈ eigenModule A c := by
  rw [mem_eigenModule] at hx ⊢
  apply smul_right_injective _ hd
  change d • (A *ᵥ x) = d • (c • x)
  rw [← Matrix.mulVec_smul, hx, smul_comm]

/-- **Extension of functionals.** Every `ℤ`-linear functional on a saturated submodule `K` of
`ℤ^V` is the dot product with an integer vector.  (The quotient `ℤ^V / K` is finitely generated
and torsion free, hence free, so `K` is a direct summand.) -/
theorem exists_dotProduct_eq_of_saturated (K : Submodule ℤ (V → ℤ))
    (hK : ∀ (d : ℤ) (x : V → ℤ), d ≠ 0 → d • x ∈ K → x ∈ K) (f : K →ₗ[ℤ] ℤ) :
    ∃ v : V → ℤ, ∀ m : K, f m = v ⬝ᵥ (m : V → ℤ) := by
  have htf : Module.IsTorsionFree ℤ ((V → ℤ) ⧸ K) := by
    refine Module.IsTorsionFree.of_smul_eq_zero fun d y hy => ?_
    induction y using Submodule.Quotient.induction_on with
    | _ x =>
      by_cases hd : d = 0
      · exact Or.inl hd
      · right
        rw [← Submodule.Quotient.mk_smul, Submodule.Quotient.mk_eq_zero] at hy
        exact (Submodule.Quotient.mk_eq_zero _).2 (hK d x hd hy)
  -- a section of the quotient map
  obtain ⟨s, hs⟩ := Module.projective_lifting_property K.mkQ
    (LinearMap.id : ((V → ℤ) ⧸ K) →ₗ[ℤ] ((V → ℤ) ⧸ K)) K.mkQ_surjective
  have hs' : ∀ y, K.mkQ (s y) = y := fun y => LinearMap.congr_fun hs y
  -- the corresponding retraction onto `K`
  let q : (V → ℤ) →ₗ[ℤ] (V → ℤ) := LinearMap.id - s ∘ₗ K.mkQ
  have hmem : ∀ x : V → ℤ, q x ∈ K := by
    intro x
    rw [← Submodule.Quotient.mk_eq_zero, ← Submodule.mkQ_apply]
    change K.mkQ (x - s (K.mkQ x)) = 0
    rw [map_sub, hs', sub_self]
  let p : (V → ℤ) →ₗ[ℤ] K := q.codRestrict K hmem
  have hp : ∀ m : K, p (m : V → ℤ) = m := by
    intro m
    apply Subtype.ext
    have h0 : K.mkQ (m : V → ℤ) = 0 := (Submodule.Quotient.mk_eq_zero _).2 m.2
    simp [p, q, h0]
  refine ⟨fun i => (f ∘ₗ p) (fun j => if i = j then 1 else 0), fun m => ?_⟩
  have h := LinearMap.pi_apply_eq_sum_univ (f ∘ₗ p) (m : V → ℤ)
  rw [LinearMap.comp_apply, hp] at h
  rw [h, dotProduct]
  exact Finset.sum_congr rfl fun i _ => by rw [smul_eq_mul, mul_comm]

/-- Every `ℤ`-linear functional on the eigenmodule is the dot product with an integer vector. -/
theorem exists_dotProduct_eq (A : Matrix V V ℤ) (c : ℤ) (f : eigenModule A c →ₗ[ℤ] ℤ) :
    ∃ v : V → ℤ, ∀ m : eigenModule A c, f m = v ⬝ᵥ (m : V → ℤ) :=
  exists_dotProduct_eq_of_saturated (eigenModule A c)
    (fun _ _ hd hx => mem_eigenModule_of_smul_mem hd hx) f

/-! ## The map `ℤ^V → Lᵛ / L` -/

section Dual

variable {A : Matrix V V ℤ} {c N : ℤ} {Q : Matrix V V ℤ}

omit [DecidableEq V] in
/-- If the columns of `Q` are `c`-eigenvectors of `A`, so is every `Q *ᵥ v`. -/
theorem mulVec_mem_eigenModule (hAQ : A * Q = c • Q) (v : V → ℤ) :
    Q *ᵥ v ∈ eigenModule A c := by
  rw [mem_eigenModule, Matrix.mulVec_mulVec, hAQ, Matrix.smul_mulVec]

omit [DecidableEq V] in
/-- The pairing of `N⁻¹ • (Q *ᵥ v)` with a lattice vector `m` is `v ⬝ᵥ m`. -/
theorem form_inv_smul_tmul (hN : N ≠ 0) (hQs : Q.IsSymm) (hAQ : A * Q = c • Q)
    (hQ : ∀ m ∈ eigenModule A c, Q *ᵥ m = N • m) (v : V → ℤ) (m : eigenModule A c) :
    (eigenLattice A c).form
        ((N : ℚ)⁻¹ • ((1 : ℚ) ⊗ₜ[ℤ] (⟨Q *ᵥ v, mulVec_mem_eigenModule hAQ v⟩ : eigenModule A c)))
        ((1 : ℚ) ⊗ₜ[ℤ] m) = ((v ⬝ᵥ (m : V → ℤ) : ℤ) : ℚ) := by
  have hNQ : (N : ℚ) ≠ 0 := Int.cast_ne_zero.mpr hN
  have h : (Q *ᵥ v) ⬝ᵥ (m : V → ℤ) = N * (v ⬝ᵥ (m : V → ℤ)) := by
    rw [dotProduct_comm, Matrix.dotProduct_mulVec, ← Matrix.mulVec_transpose, hQs.eq, hQ m m.2,
      smul_dotProduct, smul_eq_mul, dotProduct_comm]
  rw [map_smul, LinearMap.smul_apply, eigenLattice, TauCeti.IntegralLattice.ofIntegralForm_form,
    LinearMap.BilinForm.baseChange_tmul, dotForm_apply, h]
  simp only [mul_one, zsmul_eq_mul, smul_eq_mul, Int.cast_mul]
  field_simp

/-- The homomorphism `ℤ^V → Lᵛ / L`, `v ↦ N⁻¹ • (Q *ᵥ v)`. -/
noncomputable def dualMap (hN : N ≠ 0) (hQs : Q.IsSymm) (hAQ : A * Q = c • Q)
    (hQ : ∀ m ∈ eigenModule A c, Q *ᵥ m = N • m) :
    (V → ℤ) →ₗ[ℤ] (eigenLattice A c).DiscriminantGroup :=
  (eigenLattice A c).carrierInDual.mkQ ∘ₗ
    LinearMap.codRestrict (eigenLattice A c).dualCarrier
      ((N : ℚ)⁻¹ • ((TensorProduct.mk ℤ ℚ (eigenModule A c) 1) ∘ₗ
        (Matrix.mulVecLin Q).codRestrict (eigenModule A c) (mulVec_mem_eigenModule hAQ)))
      (fun v => by
        refine (LinearMap.BilinForm.mem_dualSubmodule _).mpr fun b hb => ?_
        obtain ⟨m, rfl⟩ := (TauCeti.IntegralLattice.mem_ofIntegralForm_carrier_iff (dotForm A c)
          (dotForm_isSymm A c) _).1 hb
        exact Submodule.mem_one.mpr ⟨v ⬝ᵥ (m : V → ℤ),
          ((form_inv_smul_tmul hN hQs hAQ hQ v m).trans (by simp)).symm⟩)

omit [DecidableEq V] in
/-- The underlying vector of `dualMap v` is `N⁻¹ • (1 ⊗ Q *ᵥ v)`. -/
theorem dualMap_apply (hN : N ≠ 0) (hQs : Q.IsSymm) (hAQ : A * Q = c • Q)
    (hQ : ∀ m ∈ eigenModule A c, Q *ᵥ m = N • m) (v : V → ℤ) :
    ∃ h : (N : ℚ)⁻¹ • ((1 : ℚ) ⊗ₜ[ℤ] (⟨Q *ᵥ v, mulVec_mem_eigenModule hAQ v⟩ : eigenModule A c)) ∈
        (eigenLattice A c).dualCarrier,
      dualMap hN hQs hAQ hQ v = Submodule.Quotient.mk ⟨_, h⟩ :=
  ⟨_, rfl⟩

/-- `dualMap` is surjective: every vector of the dual lattice is `N⁻¹ • (Q *ᵥ v)` for some
integer vector `v`. -/
theorem dualMap_surjective (hN : N ≠ 0) (hQs : Q.IsSymm) (hAQ : A * Q = c • Q)
    (hQ : ∀ m ∈ eigenModule A c, Q *ᵥ m = N • m) :
    Function.Surjective (dualMap hN hQs hAQ hQ) := by
  have hNQ : (N : ℚ) ≠ 0 := Int.cast_ne_zero.mpr hN
  intro z
  induction z using Submodule.Quotient.induction_on with
  | _ y =>
    obtain ⟨y, hy⟩ := y
    obtain ⟨d, m, hd, hdm⟩ := exists_intCast_smul_eq_one_tmul y
    have hdQ : (d : ℚ) ≠ 0 := Int.cast_ne_zero.mpr hd
    -- the functional `k ↦ form y k` on the eigenmodule, as `k ↦ (m ⬝ᵥ k) / d`
    have hex : ∀ k : eigenModule A c, ∃ z : ℤ, d * z = (m : V → ℤ) ⬝ᵥ (k : V → ℤ) := by
      intro k
      have h1 := ((LinearMap.BilinForm.mem_dualSubmodule _).mp hy) ((1 : ℚ) ⊗ₜ[ℤ] k)
        ((TauCeti.IntegralLattice.mem_ofIntegralForm_carrier_iff (dotForm A c)
          (dotForm_isSymm A c) _).2 ⟨_, rfl⟩)
      obtain ⟨z, hz⟩ := Submodule.mem_one.mp h1
      have h2 : (eigenLattice A c).form ((d : ℚ) • y) ((1 : ℚ) ⊗ₜ[ℤ] k) = (d : ℚ) * z := by
        rw [map_smul, LinearMap.smul_apply, ← hz]
        simp
      rw [hdm, eigenLattice, TauCeti.IntegralLattice.ofIntegralForm_form,
        LinearMap.BilinForm.baseChange_tmul, dotForm_apply] at h2
      rw [mul_one, zsmul_eq_mul, mul_one] at h2
      exact ⟨z, by exact_mod_cast h2.symm⟩
    choose f hf using hex
    let fl : eigenModule A c →ₗ[ℤ] ℤ :=
      { toFun := f
        map_add' := fun a b => by
          apply mul_left_cancel₀ hd
          rw [mul_add, hf, hf, hf, Submodule.coe_add, dotProduct_add]
        map_smul' := fun r a => by
          apply mul_left_cancel₀ hd
          rw [hf, RingHom.id_apply, smul_eq_mul, mul_left_comm, hf, Submodule.coe_smul,
            dotProduct_smul, smul_eq_mul] }
    obtain ⟨v, hv⟩ := exists_dotProduct_eq A c fl
    refine ⟨v, ?_⟩
    -- `d • Q v = N • m`, coordinate by coordinate
    have key : d • (Q *ᵥ v) = N • (m : V → ℤ) := by
      funext i
      have h1 := hf ⟨Q *ᵥ Pi.single i 1, mulVec_mem_eigenModule hAQ _⟩
      have h2 : f ⟨Q *ᵥ Pi.single i 1, mulVec_mem_eigenModule hAQ _⟩ =
          v ⬝ᵥ (Q *ᵥ Pi.single i 1) := hv ⟨Q *ᵥ Pi.single i 1, mulVec_mem_eigenModule hAQ _⟩
      have h3 : (m : V → ℤ) ⬝ᵥ (Q *ᵥ Pi.single i 1) = N * (m : V → ℤ) i := by
        rw [Matrix.dotProduct_mulVec, ← Matrix.mulVec_transpose, hQs.eq, hQ m m.2]
        simp
      have h4 : v ⬝ᵥ (Q *ᵥ Pi.single i 1) = (Q *ᵥ v) i := by
        rw [Matrix.dotProduct_mulVec, ← Matrix.mulVec_transpose, hQs.eq]
        simp
      simp only [Pi.smul_apply, smul_eq_mul]
      rw [← h4, ← h2, h1, h3]
    obtain ⟨h, hmk⟩ := dualMap_apply hN hQs hAQ hQ v
    rw [hmk]
    congr 1
    apply Subtype.ext
    apply smul_right_injective _ hdQ
    apply smul_right_injective _ hNQ
    change (N : ℚ) • (d : ℚ) • (N : ℚ)⁻¹ •
      ((1 : ℚ) ⊗ₜ[ℤ] (⟨Q *ᵥ v, mulVec_mem_eigenModule hAQ v⟩ : eigenModule A c)) =
        (N : ℚ) • (d : ℚ) • y
    rw [hdm, smul_comm (d : ℚ) ((N : ℚ)⁻¹), smul_inv_smul₀ hNQ, Int.cast_smul_eq_zsmul,
      Int.cast_smul_eq_zsmul, ← TensorProduct.tmul_smul, ← TensorProduct.tmul_smul]
    congr 1
    exact Subtype.ext key

omit [DecidableEq V] in
/-- The kernel of `dualMap`: `N⁻¹ • (Q *ᵥ v)` lies in the lattice iff `N` divides `Q *ᵥ v`. -/
theorem dualMap_eq_zero_iff (hN : N ≠ 0) (hQs : Q.IsSymm) (hAQ : A * Q = c • Q)
    (hQ : ∀ m ∈ eigenModule A c, Q *ᵥ m = N • m) (v : V → ℤ) :
    dualMap hN hQs hAQ hQ v = 0 ↔ v ∈ divSubgroup Q N := by
  have hNQ : (N : ℚ) ≠ 0 := Int.cast_ne_zero.mpr hN
  obtain ⟨h, hmk⟩ := dualMap_apply hN hQs hAQ hQ v
  rw [hmk, TauCeti.IntegralLattice.discriminantGroup_mk_eq_zero_iff, mem_divSubgroup]
  change (N : ℚ)⁻¹ • ((1 : ℚ) ⊗ₜ[ℤ] (⟨Q *ᵥ v, mulVec_mem_eigenModule hAQ v⟩ : eigenModule A c)) ∈
    (TauCeti.IntegralLattice.ofIntegralForm (dotForm A c) (dotForm_isSymm A c)).carrier ↔ _
  rw [TauCeti.IntegralLattice.mem_ofIntegralForm_carrier_iff]
  constructor
  · rintro ⟨k, hk⟩
    refine ⟨k, ?_⟩
    have h1 : (1 : ℚ) ⊗ₜ[ℤ] (N • k) =
        (1 : ℚ) ⊗ₜ[ℤ] (⟨Q *ᵥ v, mulVec_mem_eigenModule hAQ v⟩ : eigenModule A c) := by
      rw [TensorProduct.tmul_smul, hk, ← Int.cast_smul_eq_zsmul ℚ, smul_inv_smul₀ hNQ]
    -- `m ↦ 1 ⊗ m` is injective
    have h2 : eigenEquiv A c (N • k) = eigenEquiv A c ⟨Q *ᵥ v, mulVec_mem_eigenModule hAQ v⟩ :=
      Subtype.ext
        (((TauCeti.IntegralLattice.ofIntegralForm.coe_carrierEquiv_apply (dotForm A c)
          (dotForm_isSymm A c) (N • k)).trans h1).trans
          (TauCeti.IntegralLattice.ofIntegralForm.coe_carrierEquiv_apply (dotForm A c)
            (dotForm_isSymm A c) _).symm)
    exact (congrArg Subtype.val ((eigenEquiv A c).injective h2)).symm
  · rintro ⟨w, hw⟩
    have hwmem : w ∈ eigenModule A c :=
      mem_eigenModule_of_smul_mem hN (hw ▸ mulVec_mem_eigenModule hAQ v)
    refine ⟨⟨w, hwmem⟩, ?_⟩
    have h1 : (⟨Q *ᵥ v, mulVec_mem_eigenModule hAQ v⟩ : eigenModule A c) = N • ⟨w, hwmem⟩ :=
      Subtype.ext hw
    rw [h1, TensorProduct.tmul_smul, ← Int.cast_smul_eq_zsmul ℚ, inv_smul_smul₀ hNQ]

omit [DecidableEq V] in
/-- The kernel of `dualMap` is `divSubgroup Q N`. -/
theorem ker_dualMap (hN : N ≠ 0) (hQs : Q.IsSymm) (hAQ : A * Q = c • Q)
    (hQ : ∀ m ∈ eigenModule A c, Q *ᵥ m = N • m) :
    (dualMap hN hQs hAQ hQ).toAddMonoidHom.ker = divSubgroup Q N := by
  ext v
  rw [AddMonoidHom.mem_ker]
  exact dualMap_eq_zero_iff hN hQs hAQ hQ v

/-! ## The order of the discriminant group -/

/-- **The order of the discriminant group as an index.** Let `Q` be a symmetric integer matrix
whose columns are `c`-eigenvectors of `A` and which acts as the nonzero integer `N` on the
`c`-eigenmodule.  Then the discriminant group of the eigenlattice has as many elements as the
quotient of `ℤ^V` by the subgroup of the `v` with `N ∣ Q *ᵥ v`. -/
theorem natCard_discriminantGroup_eq_index {A : Matrix V V ℤ} {c N : ℤ} {Q : Matrix V V ℤ}
    (hN : N ≠ 0) (hQs : Q.IsSymm) (hAQ : A * Q = c • Q)
    (hQ : ∀ m ∈ eigenModule A c, Q *ᵥ m = N • m) :
    Nat.card (eigenLattice A c).DiscriminantGroup = (divSubgroup Q N).index := by
  rw [← ker_dualMap hN hQs hAQ hQ, AddSubgroup.index_eq_card]
  exact Nat.card_congr (QuotientAddGroup.quotientKerEquivOfSurjective
    (dualMap hN hQs hAQ hQ).toAddMonoidHom (dualMap_surjective hN hQs hAQ hQ)).toEquiv.symm

/-- **The discriminant as an index.** Under the hypotheses of
`natCard_discriminantGroup_eq_index`, the discriminant of the eigenlattice is the index of
`divSubgroup Q N` in `ℤ^V`. -/
theorem discriminant_eq_index {A : Matrix V V ℤ} {c N : ℤ} {Q : Matrix V V ℤ}
    (hN : N ≠ 0) (hQs : Q.IsSymm) (hAQ : A * Q = c • Q)
    (hQ : ∀ m ∈ eigenModule A c, Q *ᵥ m = N • m) :
    (eigenLattice A c).discriminant = (divSubgroup Q N).index := by
  rw [← TauCeti.IntegralLattice.natCard_discriminantGroup,
    natCard_discriminantGroup_eq_index hN hQs hAQ hQ]

end Dual

end Conway99T

#print axioms Conway99T.exists_dotProduct_eq_of_saturated
#print axioms Conway99T.exists_dotProduct_eq
#print axioms Conway99T.natCard_discriminantGroup_eq_index
#print axioms Conway99T.discriminant_eq_index
