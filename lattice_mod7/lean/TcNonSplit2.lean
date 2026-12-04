import Mathlib
import TcDet
import TcNonSplit1

/-!
# The non-split type of the form `N_A` modulo `7` (Theorem 3.2 of the note)

Let `A` be the adjacency matrix of an `srg(99,14,1,2)`, `N_A = A - 3 I + 3 J` and
`a = rank_{F_7} N_A` (`rankSeven A`).  For `x : Fin n → V → ℤ` let
`gramN A x = (x i ⬝ᵥ N_A x j)` be the Gram matrix of the `x i` for the form `N_A`.

* `Conway99T.legendreSym_det_gramN`: if `n = a` and `7 ∤ det (gramN A x)`, then
  `(det (gramN A x) / 7) = -(-1) ^ (a / 2)`;
* `Conway99T.exists_not_dvd_det_gramN`: such `x` exist.

In other words the nondegenerate quadratic form induced by `N_A` on `F_7^V / ker N_A`, of even
dimension `a`, has discriminant `-(-1)^(a/2)` up to squares: it is *not* split.

The proof is the mod-8 information of Milgram's formula for the `(-4)`-eigenlattice `K`.  Its
discriminant form `D` has order `9 * 7 ^ a`, exponent dividing `63` and Gauss-sum invariant
`rank K = 44 ≡ 4 (mod 8)`.  By `TcNonSplit1.lean` its `7`-torsion has an orthogonal basis `e k`
with `b(e k, e k) = t k / 7` and `∏ (t k / 7) = -(-1)^(a/2)`.  On the other hand `D` is the
image of `ℤ^V` under `Ψ : v ↦ Q₁ v / 63` (`TcDual.lean`), `b(Ψ v, Ψ w) = (v ⬝ᵥ Q₁ w) / 63`, and
`Q₁ ≡ -2 N_A (mod 7)`; comparing the two descriptions of the pairing on the classes `Ψ (9 x i)`
gives the statement.
-/

open Matrix
open scoped TensorProduct

namespace Conway99T

variable {V : Type*} [Fintype V] [DecidableEq V]

attribute [local instance] fact_prime_seven

/-- The Gram matrix of the vectors `x i` for the form `N_A = A - 3 I + 3 J`. -/
def gramN (A : Matrix V V ℤ) {n : ℕ} (x : Fin n → V → ℤ) : Matrix (Fin n) (Fin n) ℤ :=
  Matrix.of fun i j => x i ⬝ᵥ (Conway99Mod7.N A *ᵥ x j)

/-- The Gram matrix of the vectors `x i` for the form `Q₁ = 27 I - 9 A + J`. -/
def gramQ (A : Matrix V V ℤ) {n : ℕ} (x : Fin n → V → ℤ) : Matrix (Fin n) (Fin n) ℤ :=
  Matrix.of fun i j => x i ⬝ᵥ (Q₁ A *ᵥ x j)

/-! ## `Q₁` and `N_A` modulo `7` -/

omit [Fintype V] in
/-- `Q₁ = -2 N_A + 7 (3 I - A + J)`. -/
theorem Q₁_eq_neg_two_smul_N_add (A : Matrix V V ℤ) :
    Q₁ A = (-2 : ℤ) • Conway99Mod7.N A +
      (7 : ℤ) • ((3 : ℤ) • (1 : Matrix V V ℤ) - A + Matrix.of fun _ _ => (1 : ℤ)) := by
  rw [Q₁, Conway99Mod7.N_def]
  module

/-- `v ⬝ᵥ Q₁ w ≡ -2 (v ⬝ᵥ N_A w) (mod 7)`. -/
theorem intCast_dotProduct_Q₁_mulVec (A : Matrix V V ℤ) (v w : V → ℤ) :
    ((v ⬝ᵥ (Q₁ A *ᵥ w) : ℤ) : ZMod 7) =
      -2 * ((v ⬝ᵥ (Conway99Mod7.N A *ᵥ w) : ℤ) : ZMod 7) := by
  have h7 : (7 : ZMod 7) = 0 := by decide
  rw [Q₁_eq_neg_two_smul_N_add, Matrix.add_mulVec, Matrix.smul_mulVec, Matrix.smul_mulVec,
    dotProduct_add, dotProduct_smul, dotProduct_smul]
  generalize v ⬝ᵥ (Conway99Mod7.N A *ᵥ w) = g
  generalize v ⬝ᵥ (((3 : ℤ) • (1 : Matrix V V ℤ) - A + Matrix.of fun _ _ => (1 : ℤ)) *ᵥ w) = h
  simp only [smul_eq_mul]
  push_cast
  rw [h7, zero_mul, add_zero]

/-- Modulo `7`, `gramQ = -2 gramN`. -/
theorem mapMatrix_gramQ (A : Matrix V V ℤ) {n : ℕ} (x : Fin n → V → ℤ) :
    (Int.castRingHom (ZMod 7)).mapMatrix (gramQ A x) =
      (-2 : ZMod 7) • (Int.castRingHom (ZMod 7)).mapMatrix (gramN A x) := by
  ext i j
  simp only [RingHom.mapMatrix_apply, Matrix.map_apply, Matrix.smul_apply, eq_intCast, smul_eq_mul,
    gramQ, gramN, Matrix.of_apply]
  exact intCast_dotProduct_Q₁_mulVec A (x i) (x j)

/-- Modulo `7`, `det gramQ = (-2)^n det gramN`. -/
theorem intCast_det_gramQ (A : Matrix V V ℤ) {n : ℕ} (x : Fin n → V → ℤ) :
    ((gramQ A x).det : ZMod 7) = (-2) ^ n * ((gramN A x).det : ZMod 7) := by
  have h := congrArg Matrix.det (mapMatrix_gramQ A x)
  rw [Matrix.det_smul, ← RingHom.map_det, ← RingHom.map_det, Fintype.card_fin] at h
  simpa only [eq_intCast] using h

/-! ## The discriminant form of the `(-4)`-eigenlattice as a quotient of `ℤ^V` -/

section Target

variable {A : Matrix V V ℤ}

/-- The surjection `Ψ : ℤ^V → Kᵛ / K`, `v ↦ Q₁ v / 63`, for the `(-4)`-eigenlattice `K`. -/
noncomputable def psi (hA : Conway99.IsTarget A) :
    (V → ℤ) →ₗ[ℤ] (eigenLattice A (-4)).DiscriminantGroup :=
  dualMap (N := 63) (by norm_num) (Q₁_isSymm hA) (mul_Q₁ hA) (fun _ hm => Q₁_mulVec hA hm)

theorem psi_surjective (hA : Conway99.IsTarget A) : Function.Surjective (psi hA) :=
  dualMap_surjective (N := 63) (by norm_num) (Q₁_isSymm hA) (mul_Q₁ hA)
    (fun _ hm => Q₁_mulVec hA hm)

/-- The discriminant quadratic module of the `(-4)`-eigenlattice. -/
noncomputable abbrev discNegFour (hA : Conway99.IsTarget A) : TauCeti.FiniteQuadraticModule :=
  (eigenLattice A (-4)).discriminantQuadraticModule (isEven_eigenLattice hA (by norm_num))

omit [DecidableEq V] in
/-- The form on two vectors `N⁻¹ • (Q *ᵥ v)`, `N⁻¹ • (Q *ᵥ w)` of the dual lattice. -/
theorem form_inv_smul_tmul_inv_smul_tmul {c N : ℤ} {Q : Matrix V V ℤ} (hN : N ≠ 0)
    (hQs : Q.IsSymm) (hAQ : A * Q = c • Q) (hQ : ∀ m ∈ eigenModule A c, Q *ᵥ m = N • m)
    (v w : V → ℤ) :
    (eigenLattice A c).form
        ((N : ℚ)⁻¹ • ((1 : ℚ) ⊗ₜ[ℤ] (⟨Q *ᵥ v, mulVec_mem_eigenModule hAQ v⟩ : eigenModule A c)))
        ((N : ℚ)⁻¹ • ((1 : ℚ) ⊗ₜ[ℤ] (⟨Q *ᵥ w, mulVec_mem_eigenModule hAQ w⟩ : eigenModule A c))) =
      ((v ⬝ᵥ (Q *ᵥ w) : ℤ) : ℚ) / N := by
  rw [map_smul, form_inv_smul_tmul hN hQs hAQ hQ v ⟨Q *ᵥ w, mulVec_mem_eigenModule hAQ w⟩,
    smul_eq_mul, inv_mul_eq_div]

/-- `b(Ψ v, Ψ w) = (v ⬝ᵥ Q₁ w) / 63`. -/
theorem discriminantPairing_psi (hA : Conway99.IsTarget A) (v w : V → ℤ) :
    (eigenLattice A (-4)).discriminantPairing (psi hA v) (psi hA w) =
      (((v ⬝ᵥ (Q₁ A *ᵥ w) : ℤ) / 63 : ℚ) : AddCircle (1 : ℚ)) := by
  obtain ⟨hv, hmkv⟩ := dualMap_apply (N := 63) (by norm_num) (Q₁_isSymm hA) (mul_Q₁ hA)
    (fun _ hm => Q₁_mulVec hA hm) v
  obtain ⟨hw, hmkw⟩ := dualMap_apply (N := 63) (by norm_num) (Q₁_isSymm hA) (mul_Q₁ hA)
    (fun _ hm => Q₁_mulVec hA hm) w
  have hform := form_inv_smul_tmul_inv_smul_tmul (N := 63) (by norm_num) (Q₁_isSymm hA) (mul_Q₁ hA)
    (fun _ hm => Q₁_mulVec hA hm) v w
  rw [psi, hmkv, hmkw, TauCeti.IntegralLattice.discriminantPairing_mk]
  refine (congrArg (fun q : ℚ => (q : AddCircle (1 : ℚ))) hform).trans ?_
  norm_num

/-- `b(Ψ (9 v), Ψ (9 w)) = 9 (v ⬝ᵥ Q₁ w) / 7`. -/
theorem discriminantPairing_psi_nine_nsmul (hA : Conway99.IsTarget A) (v w : V → ℤ) :
    (eigenLattice A (-4)).discriminantPairing (psi hA ((9 : ℕ) • v)) (psi hA ((9 : ℕ) • w)) =
      (((9 * (v ⬝ᵥ (Q₁ A *ᵥ w)) : ℤ) / 7 : ℚ) : AddCircle (1 : ℚ)) := by
  rw [discriminantPairing_psi]
  congr 1
  rw [Matrix.mulVec_smul, dotProduct_smul, smul_dotProduct]
  simp only [nsmul_eq_mul]
  push_cast
  ring

/-- The classes `Ψ (9 v)` are killed by `7`. -/
theorem seven_nsmul_psi_nine_nsmul (hA : Conway99.IsTarget A) (hcard : Fintype.card V = 99)
    (v : V → ℤ) : (7 : ℕ) • psi hA ((9 : ℕ) • v) = 0 := by
  rw [map_nsmul, ← mul_nsmul']
  exact sixtythree_smul_discriminantGroup_neg_four hA hcard _

/-- The discriminant group of the `(-4)`-eigenlattice is not killed by `21`. -/
theorem exists_twentyone_nsmul_ne_zero (hA : Conway99.IsTarget A) (hcard : Fintype.card V = 99) :
    ∃ y : (eigenLattice A (-4)).DiscriminantGroup, (21 : ℕ) • y ≠ 0 := by
  obtain ⟨u⟩ : Nonempty V := Fintype.card_pos_iff.mp (by rw [hcard]; norm_num)
  have : Nonempty V := ⟨u⟩
  refine ⟨psi hA (Pi.single u 1), fun h => ?_⟩
  rw [← map_nsmul, psi, dualMap_eq_zero_iff, divSubgroup_sixtythree] at h
  have h9 := (AddSubgroup.mem_inf.1 h).1
  rw [divSubgroup_Q₁_nine, mem_ker_sumHom] at h9
  have hv : (21 : ℕ) • (Pi.single u 1 : V → ℤ) = Pi.single u 21 := by
    rw [← Pi.single_smul]
    simp
  rw [hv, Finset.sum_pi_single'] at h9
  simp only [Finset.mem_univ, ite_true] at h9
  omega

/-- **The `7`-part of the discriminant form of the `(-4)`-eigenlattice**: an orthogonal basis
`e k`, `k : Fin a`, of its `7`-torsion, with `b(e k, e k) = t k / 7` and
`∏ (t k / 7) = -(-1)^(a/2)`. -/
theorem exists_sevenFrame_negFour (hA : Conway99.IsTarget A) (hcard : Fintype.card V = 99) :
    ∃ (e : Fin (rankSeven A) → discNegFour hA) (t : Fin (rankSeven A) → ℤ),
      (∀ k, (t k : ZMod 7) ≠ 0) ∧
      (∀ k l, (discNegFour hA).toFiniteBilinearModule.pairing (e k) (e l) =
        if k = l then ((t k / 7 : ℚ) : AddCircle (1 : ℚ)) else 0) ∧
      (∀ y : discNegFour hA, (7 : ℕ) • y = 0 → ∃ c : Fin (rankSeven A) → ℤ, y = ∑ k, c k • e k) ∧
      ∏ k, legendreSym 7 (t k) = -(-1) ^ (rankSeven A / 2) := by
  have hc : (-4 : ℤ) ≠ 14 := by norm_num
  have hsign := gaussSign_eigenLattice hA hc
  rw [finrank_eigenModule_neg_four hA hcard] at hsign
  have h4 : ((44 : ℕ) : ZMod 8) = 4 := by decide
  rw [h4] at hsign
  have hcardD : Nat.card (discNegFour hA) = 9 * 7 ^ rankSeven A := by
    rw [natCard_discriminantQuadraticModule hA hc, discriminant_neg_four_eq hA hcard]
  exact exists_sevenFrame (discNegFour hA)
    (TauCeti.IntegralLattice.isNondegenerate_discriminantQuadraticModule _ _) hcardD
    (fun x => sixtythree_smul_discriminantGroup_neg_four hA hcard x)
    (exists_twentyone_nsmul_ne_zero hA hcard) hsign (even_rankSeven hA hcard)

/-! ## The non-split type -/

/-- `legendreSym_det_gramN` for a family indexed by `Fin n` with `n = rankSeven A`. -/
theorem legendreSym_det_gramN_of_eq (hA : Conway99.IsTarget A) (hcard : Fintype.card V = 99)
    {n : ℕ} (hn : n = rankSeven A) (x : Fin n → V → ℤ)
    (hdet : ¬ (7 : ℤ) ∣ (gramN A x).det) :
    legendreSym 7 (gramN A x).det = -(-1) ^ (n / 2) := by
  subst hn
  obtain ⟨e, t, -, hpair, hspan, hprod⟩ := exists_sevenFrame_negFour hA hcard
  obtain ⟨b, hb⟩ := even_rankSeven hA hcard
  -- the determinant of `R = 9 gramQ` modulo `7`
  have hdetR : (((9 : ℤ) • gramQ A x).det : ZMod 7) =
      (((9 ^ b * (-2) ^ b) ^ 2 * (gramN A x).det : ℤ) : ZMod 7) := by
    have hpow : (9 : ℤ) ^ rankSeven A = (9 ^ b) ^ 2 := by
      rw [hb]
      ring
    have hpow' : (-2 : ZMod 7) ^ rankSeven A = ((-2) ^ b) ^ 2 := by
      rw [hb]
      ring
    rw [Matrix.det_smul, Fintype.card_fin, Int.cast_mul, intCast_det_gramQ, hpow, hpow']
    push_cast
    ring
  have hG0 : ((gramN A x).det : ZMod 7) ≠ 0 := fun h0 =>
    hdet (by exact_mod_cast (ZMod.intCast_zmod_eq_zero_iff_dvd _ 7).1 h0)
  have hc0 : (((9 ^ b * (-2) ^ b : ℤ)) : ZMod 7) ≠ 0 := by
    push_cast
    exact mul_ne_zero (pow_ne_zero _ (by decide)) (pow_ne_zero _ (by decide))
  have hRdvd : ¬ (7 : ℤ) ∣ ((9 : ℤ) • gramQ A x).det := by
    intro h
    have hz : ((((9 : ℤ) • gramQ A x).det : ℤ) : ZMod 7) = 0 :=
      (ZMod.intCast_zmod_eq_zero_iff_dvd _ 7).2 (by exact_mod_cast h)
    rw [hdetR, Int.cast_mul, Int.cast_pow] at hz
    exact mul_ne_zero (pow_ne_zero _ hc0) hG0 hz
  have key := legendreSym_det_of_sevenFrame (discNegFour hA).toFiniteBilinearModule e t hpair hspan
    (fun i => psi hA ((9 : ℕ) • x i)) (fun i => seven_nsmul_psi_nine_nsmul hA hcard (x i))
    ((9 : ℤ) • gramQ A x)
    (fun i j => (discriminantPairing_psi_nine_nsmul hA (x i) (x j)).trans (by
      simp only [gramQ, Matrix.smul_apply, Matrix.of_apply, smul_eq_mul])) hRdvd
  rw [legendreSym_congr hdetR, legendreSym.mul, legendreSym.sq_one' 7 hc0, one_mul, hprod] at key
  exact key

/-- **Non-split type** (Theorem 3.2 of the note). -/
theorem legendreSym_det_gramN {A : Matrix V V ℤ} (hA : Conway99.IsTarget A)
    (hcard : Fintype.card V = 99) (x : Fin (rankSeven A) → V → ℤ)
    (hdet : ¬ (7 : ℤ) ∣ (gramN A x).det) :
    legendreSym 7 (gramN A x).det = -(-1) ^ (rankSeven A / 2) :=
  legendreSym_det_gramN_of_eq hA hcard rfl x hdet

/-- `q / 63 = s / 7` in `ℚ/ℤ` forces `q ≡ 9 s (mod 7)`. -/
theorem intCast_zmod_seven_eq_of_coe_div_sixtythree_eq {q s : ℤ}
    (h : ((q / 63 : ℚ) : AddCircle (1 : ℚ)) = ((s / 7 : ℚ) : AddCircle (1 : ℚ))) :
    (q : ZMod 7) = 9 * (s : ZMod 7) := by
  obtain ⟨n, hn⟩ := AddCircle.coe_eq_coe_iff_exists_zsmul.1 h
  rw [zsmul_one] at hn
  have h1 : (q : ℚ) = 9 * s + 63 * n := by linarith
  have h2 : q = 9 * s + 63 * n := by exact_mod_cast h1
  have h63 : (63 : ZMod 7) = 0 := by decide
  rw [h2]
  push_cast
  rw [h63, zero_mul, add_zero]

/-- Non-vacuity: such `x` exist. -/
theorem exists_not_dvd_det_gramN {A : Matrix V V ℤ} (hA : Conway99.IsTarget A)
    (hcard : Fintype.card V = 99) :
    ∃ x : Fin (rankSeven A) → V → ℤ, ¬ (7 : ℤ) ∣ (gramN A x).det := by
  obtain ⟨e, t, ht, hpair, -, -⟩ := exists_sevenFrame_negFour hA hcard
  choose x hx using fun k => psi_surjective hA (e k)
  refine ⟨x, fun hdvd => ?_⟩
  have hentry : ∀ i j, ((gramQ A x i j : ℤ) : ZMod 7) = if i = j then 9 * (t i : ZMod 7) else 0 := by
    intro i j
    have h1 := discriminantPairing_psi hA (x i) (x j)
    rw [hx i, hx j] at h1
    have h3 : (((x i ⬝ᵥ (Q₁ A *ᵥ x j) : ℤ) / 63 : ℚ) : AddCircle (1 : ℚ)) =
        if i = j then ((t i / 7 : ℚ) : AddCircle (1 : ℚ)) else 0 := h1.symm.trans (hpair i j)
    by_cases hij : i = j
    · rw [ite_eq_left hij] at h3 ⊢
      exact intCast_zmod_seven_eq_of_coe_div_sixtythree_eq h3
    · rw [ite_eq_right hij] at h3 ⊢
      have h0 : (0 : AddCircle (1 : ℚ)) = ((((0 : ℤ) : ℚ) / 7 : ℚ) : AddCircle (1 : ℚ)) := by simp
      rw [h0] at h3
      have h4 := intCast_zmod_seven_eq_of_coe_div_sixtythree_eq h3
      rw [Int.cast_zero, mul_zero] at h4
      exact h4
  have hmat : (Int.castRingHom (ZMod 7)).mapMatrix (gramQ A x) =
      Matrix.diagonal fun i => 9 * (t i : ZMod 7) := by
    ext i j
    rw [RingHom.mapMatrix_apply, Matrix.map_apply, eq_intCast, hentry, Matrix.diagonal_apply]
  have hdetQ : ((gramQ A x).det : ZMod 7) ≠ 0 := by
    have h := congrArg Matrix.det hmat
    rw [← RingHom.map_det, Matrix.det_diagonal, eq_intCast] at h
    rw [h]
    exact Finset.prod_ne_zero_iff.2 fun i _ => mul_ne_zero (by decide) (ht i)
  apply hdetQ
  have hz : ((gramN A x).det : ZMod 7) = 0 :=
    (ZMod.intCast_zmod_eq_zero_iff_dvd _ 7).2 (by exact_mod_cast hdvd)
  rw [intCast_det_gramQ, hz, mul_zero]

end Target

end Conway99T

#print axioms Conway99T.legendreSym_det_gramN
#print axioms Conway99T.exists_not_dvd_det_gramN
