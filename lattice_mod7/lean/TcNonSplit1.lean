import Mathlib
import TauCeti.LinearAlgebra.FiniteBilinearModule.GaussSum
import TauCeti.LinearAlgebra.FiniteBilinearModule.OddCyclic.GaussSum
import TauCeti.LinearAlgebra.FiniteBilinearModule.OddCyclic.Decomposition

/-!
# Finite quadratic modules of order `9 * 7 ^ a` and exponent `63`: the `7`-part and its sign

This file contains the part of the proof of the "non-split type" statement which only concerns
finite quadratic modules (no lattices, no graphs).

Let `D` be a nondegenerate finite quadratic module with `#D = 9 * 7 ^ a`, killed by `63`, not
killed by `21`, with Gauss-sum invariant `4 ∈ ZMod 8`, and `a` even.  Then
(`Conway99T.exists_sevenFrame`) there are `e : Fin a → D` and integers `t k` prime to `7` with

* `b(e k, e l) = 0` for `k ≠ l` and `b(e k, e k) = t k / 7`;
* every `y` with `7 • y = 0` is an integral combination of the `e k`;
* `∏ k, (t k / 7) = -(-1) ^ (a / 2)` (Legendre symbols).

Consequently (`Conway99T.legendreSym_det_of_sevenFrame`), if `y : Fin a → D` are killed by `7`
and `b(y i, y j) = R i j / 7` for an integer matrix `R` with `7 ∤ det R`, then
`(det R / 7) = ∏ k, (t k / 7)`.

The proof uses Tau Ceti's decomposition of nondegenerate quadratic modules of odd order into odd
cyclic modules (`exists_isometry_pi_oddCyclic`), the additivity of the Gauss-sum invariant
(`gaussSign_pi`) and its value on the odd cyclic modules (`gaussSign_oddCyclic`).
-/

namespace Conway99T

open TauCeti TauCeti.FiniteQuadraticModule

universe u

/-- `7` is prime (as a `Fact`, for `legendreSym 7`). -/
theorem fact_prime_seven : Fact (Nat.Prime 7) := ⟨by norm_num⟩

attribute [local instance] fact_prime_seven

/-! ## Legendre symbols modulo `7` -/

/-- The Legendre symbol only depends on the residue class. -/
theorem legendreSym_congr {p : ℕ} [Fact p.Prime] {a b : ℤ} (h : (a : ZMod p) = (b : ZMod p)) :
    legendreSym p a = legendreSym p b := by
  unfold legendreSym
  rw [h]

/-- The Legendre symbol of a product. -/
theorem legendreSym_prod {p : ℕ} [Fact p.Prime] {ι : Type*} (s : Finset ι) (t : ι → ℤ) :
    legendreSym p (∏ k ∈ s, t k) = ∏ k ∈ s, legendreSym p (t k) := by
  classical
  induction s using Finset.induction_on with
  | empty => simp [legendreSym.at_one]
  | insert a s ha ih => rw [Finset.prod_insert ha, Finset.prod_insert ha, legendreSym.mul, ih]

/-- An integer prime to `p` is nonzero modulo `p`. -/
theorem intCast_zmod_ne_zero_of_isCoprime {p : ℕ} [hp : Fact p.Prime] {θ : ℤ}
    (h : IsCoprime (p : ℤ) θ) : (θ : ZMod p) ≠ 0 := by
  intro h0
  have hdvd : (p : ℤ) ∣ θ := (ZMod.intCast_zmod_eq_zero_iff_dvd θ p).1 h0
  have hunit : IsUnit (p : ℤ) := h.isUnit_of_dvd' dvd_rfl hdvd
  have h1 : (p : ℤ) = 1 ∨ (p : ℤ) = -1 := Int.isUnit_iff.1 hunit
  have hp1 := hp.out.one_lt
  omega

/-! ## Elements of `ℚ/ℤ` -/

/-- The class in `ℚ/ℤ` of a sum. -/
theorem coe_sum_addCircle {ι : Type*} (s : Finset ι) (g : ι → ℚ) :
    ((∑ k ∈ s, g k : ℚ) : AddCircle (1 : ℚ)) = ∑ k ∈ s, (g k : AddCircle (1 : ℚ)) :=
  map_sum (QuotientAddGroup.mk' _) g s

/-- `r / 7 = s / 7` in `ℚ/ℤ` forces `r ≡ s (mod 7)`. -/
theorem intCast_zmod_seven_eq_of_coe_div_eq {r s : ℤ}
    (h : ((r / 7 : ℚ) : AddCircle (1 : ℚ)) = ((s / 7 : ℚ) : AddCircle (1 : ℚ))) :
    (r : ZMod 7) = (s : ZMod 7) := by
  obtain ⟨n, hn⟩ := AddCircle.coe_eq_coe_iff_exists_zsmul.1 h
  rw [zsmul_one] at hn
  have h1 : (r : ℚ) = s + 7 * n := by linarith
  have h2 : r = s + 7 * n := by exact_mod_cast h1
  have h7 : (7 : ZMod 7) = 0 := by decide
  rw [h2]
  push_cast
  rw [h7, zero_mul, add_zero]

/-- `c • (θ / m) = 0` in `ℚ/ℤ` iff `m ∣ c * θ`. -/
theorem zsmul_coe_div_eq_zero_iff {m : ℕ} (hm : m ≠ 0) (c θ : ℤ) :
    c • ((θ / m : ℚ) : AddCircle (1 : ℚ)) = 0 ↔ (m : ℤ) ∣ c * θ := by
  rw [← AddCircle.coe_zsmul, ← AddCircle.coe_intCast_div_natCast_eq_zero_iff hm]
  have h : c • ((θ : ℚ) / m) = ((c * θ : ℤ) : ℚ) / m := by
    rw [zsmul_eq_mul]
    push_cast
    ring
  rw [h]

/-! ## Pairings of integral combinations -/

/-- The pairing is `ℤ`-linear in its first argument. -/
theorem pairing_sum_zsmul_left (B : FiniteBilinearModule.{u}) {ι : Type*} (s : Finset ι)
    (c : ι → ℤ) (e : ι → B) (z : B) :
    B.pairing (∑ k ∈ s, c k • e k) z = ∑ k ∈ s, c k • B.pairing (e k) z := by
  rw [B.pairing_comm, map_sum]
  refine Finset.sum_congr rfl fun k _ => ?_
  rw [map_zsmul, B.pairing_comm]

/-- The pairing of two integral combinations of an orthogonal family. -/
theorem pairing_sum_zsmul (B : FiniteBilinearModule.{u}) {ι : Type*} [Fintype ι] [DecidableEq ι]
    (e : ι → B) (r : ι → ℚ)
    (h : ∀ k l, B.pairing (e k) (e l) = if k = l then ((r k : ℚ) : AddCircle (1 : ℚ)) else 0)
    (c c' : ι → ℤ) :
    B.pairing (∑ k, c k • e k) (∑ l, c' l • e l) =
      ((∑ k, c k * c' k * r k : ℚ) : AddCircle (1 : ℚ)) := by
  rw [pairing_sum_zsmul_left, coe_sum_addCircle]
  refine Finset.sum_congr rfl fun k _ => ?_
  rw [map_sum]
  simp only [map_zsmul, h, smul_ite, smul_zero, Finset.sum_ite_eq, Finset.mem_univ, ite_true]
  rw [← AddCircle.coe_zsmul, ← AddCircle.coe_zsmul]
  congr 1
  simp only [zsmul_eq_mul]
  ring

/-! ## The generator of an odd cyclic module -/

section Gen

variable (m : ℕ) (hm : Odd m) (θ : ℤ)

/-- The generator `1` of `oddCyclic m hm θ`. -/
noncomputable def oddCyclicGen : oddCyclic m hm θ := (1 : ZMod m)

theorem nsmul_oddCyclicGen : m • oddCyclicGen m hm θ = 0 := by
  change (m : ℕ) • (1 : ZMod m) = 0
  simp

theorem exists_zsmul_oddCyclicGen (w : oddCyclic m hm θ) :
    ∃ c : ℤ, w = c • oddCyclicGen m hm θ := by
  obtain ⟨c, hc⟩ := ZMod.intCast_surjective (show ZMod m from w)
  refine ⟨c, ?_⟩
  change (w : ZMod m) = c • (1 : ZMod m)
  rw [zsmul_one]
  exact hc.symm

theorem pairing_oddCyclicGen :
    (oddCyclic m hm θ).toFiniteBilinearModule.pairing (oddCyclicGen m hm θ)
      (oddCyclicGen m hm θ) = ((θ / m : ℚ) : AddCircle (1 : ℚ)) := by
  have h := oddCyclic_pairing_intCast m hm θ 1 1
  simp only [Int.cast_one, mul_one] at h
  exact h

end Gen

/-! ## The Gauss-sum invariant of the cyclic modules of order `7` and `9` -/

/-- `gaussSign_oddCyclic` for an order which is propositionally a prime power. -/
theorem gaussSign_oddCyclic_of_eq_pow {p : ℕ} [Fact p.Prime] (hp : Odd p) (k : ℕ) {m : ℕ}
    (hm : Odd m) {θ : ℤ} (h : m = p ^ k) (hθ : IsCoprime (p : ℤ) θ) :
    (oddCyclic m hm θ).gaussSign =
      ((k ^ 2 * (1 - p) + 2 * k * (1 - legendreSym p θ) : ℤ) : ZMod 8) := by
  subst h
  exact gaussSign_oddCyclic hp k hθ

/-- The cyclic module of order `7` with coefficient `θ` has invariant `2` if `θ` is a square
modulo `7` and `6` otherwise. -/
theorem gaussSign_oddCyclic_seven {m : ℕ} (hm : Odd m) {θ : ℤ} (h7 : m = 7)
    (hθ : IsCoprime (m : ℤ) θ) :
    (oddCyclic m hm θ).gaussSign = ((-4 - 2 * legendreSym 7 θ : ℤ) : ZMod 8) := by
  have hθ' : IsCoprime ((7 : ℕ) : ℤ) θ := h7 ▸ hθ
  rw [gaussSign_oddCyclic_of_eq_pow (p := 7) (by decide) 1 hm (by rw [h7]; norm_num) hθ']
  congr 1
  push_cast
  ring

/-- The cyclic modules of order `9` have invariant `0`. -/
theorem gaussSign_oddCyclic_nine {m : ℕ} (hm : Odd m) {θ : ℤ} (h9 : m = 9)
    (hθ : IsCoprime (m : ℤ) θ) : (oddCyclic m hm θ).gaussSign = 0 := by
  have hθ9 : IsCoprime ((9 : ℕ) : ℤ) θ := h9 ▸ hθ
  have hθ' : IsCoprime ((3 : ℕ) : ℤ) θ :=
    hθ9.of_isCoprime_of_dvd_left (by norm_num)
  rw [gaussSign_oddCyclic_of_eq_pow (p := 3) (by decide) 2 hm (by rw [h9]; norm_num) hθ']
  rcases legendreSym.eq_one_or_neg_one 3 (intCast_zmod_ne_zero_of_isCoprime hθ') with h | h <;>
    rw [h] <;> push_cast <;> decide

/-! ## Arithmetic -/

/-- A prime power dividing `63` is `3`, `7` or `9`. -/
theorem eq_three_or_seven_or_nine {m : ℕ} (hpp : IsPrimePow m) (hd : m ∣ 63) :
    m = 3 ∨ m = 7 ∨ m = 9 := by
  obtain ⟨p, k, hp, hk, rfl⟩ := hpp
  have hp' : p.Prime := hp.nat_prime
  have hp63 : p ∣ 63 := (dvd_pow_self p hk.ne').trans hd
  have hp37 : p = 3 ∨ p = 7 := by
    have h : p ∣ 3 ^ 2 * 7 := by
      rw [show (3 : ℕ) ^ 2 * 7 = 63 by norm_num]
      exact hp63
    rcases (Nat.Prime.dvd_mul hp').1 h with h | h
    · exact Or.inl ((Nat.prime_dvd_prime_iff_eq hp' Nat.prime_three).1 (hp'.dvd_of_dvd_pow h))
    · exact Or.inr ((Nat.prime_dvd_prime_iff_eq hp' (by norm_num)).1 h)
  rcases hp37 with rfl | rfl
  · have hk2 : k ≤ 2 := by
      by_contra hlt
      have h27 : 3 ^ 3 ∣ 63 := (pow_dvd_pow 3 (by omega)).trans hd
      norm_num at h27
    interval_cases k <;> simp
  · have hk1 : k ≤ 1 := by
      by_contra hlt
      have h49 : 7 ^ 2 ∣ 63 := (pow_dvd_pow 7 (by omega)).trans hd
      norm_num at h49
    interval_cases k
    simp

/-- Unique factorisation for the numbers `3 ^ s * 7 ^ b`. -/
theorem three_pow_mul_seven_pow_inj {s b s' b' : ℕ} (h : 3 ^ s * 7 ^ b = 3 ^ s' * 7 ^ b') :
    s = s' ∧ b = b' := by
  have key : ∀ {s b s' b' : ℕ}, 3 ^ s * 7 ^ b = 3 ^ s' * 7 ^ b' → s ≤ s' ∧ b ≤ b' := by
    intro s b s' b' h
    constructor
    · have h3 : 3 ^ s ∣ 3 ^ s' * 7 ^ b' := Dvd.intro _ h
      have hcop : Nat.Coprime (3 ^ s) (7 ^ b') := Nat.Coprime.pow _ _ (by norm_num)
      exact (Nat.pow_dvd_pow_iff_le_right (by norm_num : 1 < 3)).mp
        (hcop.dvd_of_dvd_mul_right h3)
    · have h7 : 7 ^ b ∣ 3 ^ s' * 7 ^ b' := Dvd.intro_left _ h
      have hcop : Nat.Coprime (7 ^ b) (3 ^ s') := Nat.Coprime.pow _ _ (by norm_num)
      exact (Nat.pow_dvd_pow_iff_le_right (by norm_num : 1 < 7)).mp
        (hcop.dvd_of_dvd_mul_left h7)
  exact ⟨le_antisymm (key h).1 (key h.symm).1, le_antisymm (key h).2 (key h.symm).2⟩

/-- **Counting the signs.** If `ε i = ±1` for the `i` of a finite set `s` of even cardinality and
`∑ i ∈ s, (-4 - 2 ε i) ≡ 4 (mod 8)` (every `+1` contributes `2`, every `-1` contributes `6`), then
`∏ i ∈ s, ε i = -(-1) ^ (#s / 2)`. -/
theorem prod_eq_of_sum_sign {ι : Type*} (s : Finset ι) (ε : ι → ℤ)
    (hε : ∀ i ∈ s, ε i = 1 ∨ ε i = -1) (hcard : Even s.card)
    (hsum : ∑ i ∈ s, ((-4 - 2 * ε i : ℤ) : ZMod 8) = 4) :
    ∏ i ∈ s, ε i = -(-1) ^ (s.card / 2) := by
  classical
  have key : ∀ s : Finset ι, (∀ i ∈ s, ε i = 1 ∨ ε i = -1) →
      (∏ i ∈ s, ε i = 1 ∨ ∏ i ∈ s, ε i = -1) ∧
      (8 : ℤ) ∣ (∑ i ∈ s, (-4 - 2 * ε i)) - (2 * s.card + 2 * (1 - ∏ i ∈ s, ε i)) := by
    intro s
    induction s using Finset.induction_on with
    | empty => intro _; simp
    | insert a s ha ih =>
      intro h
      obtain ⟨hP, h8⟩ := ih fun i hi => h i (Finset.mem_insert_of_mem hi)
      have he := h a (Finset.mem_insert_self a s)
      rw [Finset.prod_insert ha, Finset.sum_insert ha, Finset.card_insert_of_notMem ha]
      push_cast
      generalize ∑ i ∈ s, (-4 - 2 * ε i) = S at h8 ⊢
      rcases he with he | he <;> rcases hP with hP | hP <;> rw [hP] at h8 <;> rw [he, hP] <;>
        exact ⟨by norm_num, by omega⟩
  obtain ⟨hP, h8⟩ := key s hε
  have h4 : (8 : ℤ) ∣ (∑ i ∈ s, (-4 - 2 * ε i)) - 4 := by
    have h : (((∑ i ∈ s, (-4 - 2 * ε i)) - 4 : ℤ) : ZMod 8) = 0 := by
      rw [Int.cast_sub, Int.cast_sum, hsum]
      norm_num
    exact_mod_cast (ZMod.intCast_zmod_eq_zero_iff_dvd _ 8).1 h
  generalize ∑ i ∈ s, (-4 - 2 * ε i) = S at h8 h4
  obtain ⟨b, hb⟩ := hcard
  have hdiv : s.card / 2 = b := by omega
  rw [hdiv]
  rcases Nat.even_or_odd b with hb2 | hb2
  · rw [hb2.neg_one_pow]
    obtain ⟨c, hc⟩ := hb2
    rcases hP with hP | hP <;> omega
  · rw [hb2.neg_one_pow]
    obtain ⟨c, hc⟩ := hb2
    rcases hP with hP | hP <;> omega

/-! ## Orthogonal cyclic frames -/

/-- **Nikulin's decomposition, in terms of elements.** A nondegenerate finite quadratic module `D`
of odd order has an orthogonal family of generators `E i`, of odd prime power orders `m i`, with
`b(E i, E i) = θ i / m i` for integers `θ i` prime to `m i`; its Gauss-sum invariant is the sum of
those of the odd cyclic modules `oddCyclic (m i) (θ i)`. -/
theorem exists_frame (D : FiniteQuadraticModule.{u}) (hD : D.IsNondegenerate)
    (hodd : Odd (Nat.card D)) :
    ∃ (n : ℕ) (m : Fin n → ℕ) (hm : ∀ i, Odd (m i)) (θ : Fin n → ℤ) (E : Fin n → D),
      (∀ i, IsPrimePow (m i) ∧ IsCoprime (m i : ℤ) (θ i)) ∧
      Nat.card D = ∏ i, m i ∧
      D.gaussSign = ∑ i, (oddCyclic (m i) (hm i) (θ i)).gaussSign ∧
      (∀ i, m i • E i = 0) ∧
      (∀ i j, D.toFiniteBilinearModule.pairing (E i) (E j) =
        if i = j then ((θ i / m i : ℚ) : AddCircle (1 : ℚ)) else 0) ∧
      (∀ y : D, ∃ c : Fin n → ℤ, y = ∑ i, c i • E i) := by
  obtain ⟨n, m, hm, θ, hmθ, ⟨f⟩⟩ := D.exists_isometry_pi_oddCyclic hD hodd
  have hnd : ∀ i, (oddCyclic (m i) (hm i) (θ i)).IsNondegenerate := fun i ↦
    (isNondegenerate_oddCyclic_iff (m i) (hm i) (θ i)).2 (hmθ i).2
  refine ⟨n, m, hm, θ, fun i => f (Pi.single i (oddCyclicGen (m i) (hm i) (θ i))), hmθ,
    ?_, ?_, ?_, ?_, ?_⟩
  · rw [← Nat.card_congr f.toLinearEquiv.toEquiv, Nat.card_pi]
    exact Finset.prod_congr rfl fun i _ ↦ natCard_oddCyclic (m i) (hm i) (θ i)
  · rw [← f.gaussSign_eq, gaussSign_pi _ hnd]
  · intro i
    rw [← map_nsmul, ← Pi.single_smul, nsmul_oddCyclicGen, Pi.single_zero, map_zero]
  · intro i j
    have h := Hom.map_pairing f.toHom (Pi.single i (oddCyclicGen (m i) (hm i) (θ i)))
      (Pi.single j (oddCyclicGen (m j) (hm j) (θ j)))
    refine h.trans ?_
    rw [pi_pairing]
    by_cases hij : i = j
    · subst hij
      rw [ite_eq_left rfl, Finset.sum_eq_single i (fun k _ hk => by
        rw [Pi.single_eq_of_ne hk, FiniteBilinearModule.pairing_zero_left]) (by simp),
        Pi.single_eq_same, pairing_oddCyclicGen]
    · rw [ite_eq_right hij]
      refine Finset.sum_eq_zero fun k _ => ?_
      by_cases hk : k = i
      · rw [Pi.single_eq_of_ne (show k ≠ j from fun h => hij (hk.symm.trans h)),
          FiniteBilinearModule.pairing_zero_right]
      · rw [Pi.single_eq_of_ne hk, FiniteBilinearModule.pairing_zero_left]
  · intro y
    obtain ⟨z, rfl⟩ := f.surjective y
    choose c hc using fun i => exists_zsmul_oddCyclicGen (m i) (hm i) (θ i) (z i)
    refine ⟨c, ?_⟩
    conv_lhs => rw [← Finset.univ_sum_single z]
    rw [map_sum]
    refine Finset.sum_congr rfl fun i _ => ?_
    rw [hc i, Pi.single_smul, map_zsmul]
    rfl

/-- **The `7`-part of a quadratic module of order `9 * 7 ^ a` and exponent `63`.**
Let `D` be a nondegenerate finite quadratic module of order `9 * 7 ^ a`, `a` even, killed by `63`
but not by `21`, with Gauss-sum invariant `4`.  Then its `7`-torsion has an orthogonal basis
`e k` (`k : Fin a`) with `b(e k, e k) = t k / 7`, and `∏ k, (t k / 7) = -(-1) ^ (a / 2)`. -/
theorem exists_sevenFrame (D : FiniteQuadraticModule.{u}) (hD : D.IsNondegenerate) {a : ℕ}
    (hcard : Nat.card D = 9 * 7 ^ a) (h63 : ∀ x : D, (63 : ℕ) • x = 0)
    (h21 : ∃ y : D, (21 : ℕ) • y ≠ 0) (hsign : D.gaussSign = 4) (ha : Even a) :
    ∃ (e : Fin a → D) (t : Fin a → ℤ), (∀ k, (t k : ZMod 7) ≠ 0) ∧
      (∀ k l, D.toFiniteBilinearModule.pairing (e k) (e l) =
        if k = l then ((t k / 7 : ℚ) : AddCircle (1 : ℚ)) else 0) ∧
      (∀ y : D, (7 : ℕ) • y = 0 → ∃ c : Fin a → ℤ, y = ∑ k, c k • e k) ∧
      ∏ k, legendreSym 7 (t k) = -(-1) ^ (a / 2) := by
  have hodd : Odd (Nat.card D) := by
    rw [hcard]
    exact (by decide : Odd 9).mul (Odd.pow (by decide))
  obtain ⟨n, m, hm, θ, E, hmθ, hprod, hgs, hord, hpair, hspan⟩ := exists_frame D hD hodd
  have hm0 : ∀ i, m i ≠ 0 := fun i => (hm i).pos.ne'
  -- the pairing of a combination with a frame vector
  have hpairE : ∀ (c : Fin n → ℤ) (i : Fin n),
      D.toFiniteBilinearModule.pairing (∑ j, c j • E j) (E i) =
        c i • ((θ i / m i : ℚ) : AddCircle (1 : ℚ)) := by
    intro c i
    rw [pairing_sum_zsmul_left]
    simp only [hpair, smul_ite, smul_zero, Finset.sum_ite_eq', Finset.mem_univ, ite_true]
  -- every order divides `63`
  have hdvd63 : ∀ i, m i ∣ 63 := by
    intro i
    have h2 : D.toFiniteBilinearModule.pairing ((63 : ℕ) • E i) (E i) = 0 := by
      rw [h63 (E i)]
      exact FiniteBilinearModule.pairing_zero_left _ _
    rw [FiniteBilinearModule.pairing_nsmul_left, hpair, ite_eq_left rfl, ← natCast_zsmul,
      zsmul_coe_div_eq_zero_iff (hm0 i)] at h2
    exact Int.natCast_dvd_natCast.1 ((hmθ i).2.dvd_of_dvd_mul_right h2)
  have hcases : ∀ i, m i = 3 ∨ m i = 7 ∨ m i = 9 := fun i =>
    eq_three_or_seven_or_nine (hmθ i).1 (hdvd63 i)
  -- some order is `9`
  have hex9 : ∃ i, m i = 9 := by
    by_contra hno
    push Not at hno
    obtain ⟨y, hy⟩ := h21
    apply hy
    obtain ⟨c, rfl⟩ := hspan y
    rw [Finset.smul_sum]
    refine Finset.sum_eq_zero fun i _ => ?_
    have h21E : (21 : ℕ) • E i = 0 := by
      have h := hord i
      rcases hcases i with h3 | h7 | h9
      · rw [h3] at h
        rw [show (21 : ℕ) = 7 * 3 from rfl, mul_nsmul', h, nsmul_zero]
      · rw [h7] at h
        rw [show (21 : ℕ) = 3 * 7 from rfl, mul_nsmul', h, nsmul_zero]
      · exact absurd h9 (hno i)
    rw [smul_comm, h21E, smul_zero]
  -- counting
  obtain ⟨α, hα⟩ : ∃ α : Fin n → ℕ, ∀ i, α i = if m i = 3 then 1 else if m i = 9 then 2 else 0 :=
    ⟨_, fun _ => rfl⟩
  obtain ⟨β, hβ⟩ : ∃ β : Fin n → ℕ, ∀ i, β i = if m i = 7 then 1 else 0 := ⟨_, fun _ => rfl⟩
  have hdecomp : ∀ i, m i = 3 ^ α i * 7 ^ β i := by
    intro i
    rw [hα, hβ]
    rcases hcases i with h | h | h <;> rw [h] <;> norm_num
  have hprod' : 3 ^ (∑ i, α i) * 7 ^ (∑ i, β i) = 3 ^ 2 * 7 ^ a := by
    have h1 : ∏ i, m i = ∏ i, (3 ^ α i * 7 ^ β i) := Finset.prod_congr rfl fun i _ => hdecomp i
    rw [Finset.prod_mul_distrib, Finset.prod_pow_eq_pow_sum, Finset.prod_pow_eq_pow_sum] at h1
    rw [← h1, ← hprod, hcard]
    norm_num
  obtain ⟨hαsum, hβsum⟩ := three_pow_mul_seven_pow_inj hprod'
  have hno3 : ∀ i, m i ≠ 3 := by
    intro i h3
    obtain ⟨i₀, h9⟩ := hex9
    have hne : i ≠ i₀ := by
      rintro rfl
      omega
    have hle : ∑ j ∈ ({i, i₀} : Finset (Fin n)), α j ≤ ∑ j, α j :=
      Finset.sum_le_sum_of_subset (Finset.subset_univ _)
    rw [Finset.sum_pair hne, hα i, hα i₀, ite_eq_left h3, ite_eq_right (by omega), ite_eq_left h9, hαsum] at hle
    omega
  have h79 : ∀ i, m i = 7 ∨ m i = 9 := fun i => (hcases i).resolve_left (hno3 i)
  have hcard7 : (Finset.univ.filter fun i => m i = 7).card = a := by
    rw [Finset.card_filter, ← hβsum]
    exact Finset.sum_congr rfl fun i _ => (hβ i).symm
  -- the Gauss-sum invariant
  have hθ7 : ∀ i, m i = 7 → (θ i : ZMod 7) ≠ 0 := by
    intro i h7
    have h := (hmθ i).2
    rw [h7] at h
    exact intCast_zmod_ne_zero_of_isCoprime h
  have hgs' : ∀ i, (oddCyclic (m i) (hm i) (θ i)).gaussSign =
      if m i = 7 then ((-4 - 2 * legendreSym 7 (θ i) : ℤ) : ZMod 8) else 0 := by
    intro i
    rcases h79 i with h | h
    · rw [ite_eq_left h]
      exact gaussSign_oddCyclic_seven (hm i) h (hmθ i).2
    · rw [ite_eq_right (by omega)]
      exact gaussSign_oddCyclic_nine (hm i) h (hmθ i).2
  rw [hsign, Finset.sum_congr rfl (fun i _ => hgs' i), ← Finset.sum_filter] at hgs
  have hprodsign : ∏ i ∈ Finset.univ.filter (fun i => m i = 7), legendreSym 7 (θ i) =
      -(-1) ^ (a / 2) := by
    have h := prod_eq_of_sum_sign (Finset.univ.filter fun i => m i = 7)
      (fun i => legendreSym 7 (θ i))
      (fun i hi => legendreSym.eq_one_or_neg_one 7 (hθ7 i (Finset.mem_filter.1 hi).2))
      (by rw [hcard7]; exact ha) hgs.symm
    rw [hcard7] at h
    exact h
  -- reindexing by `Fin a`
  have hcard7' : Fintype.card {i // m i = 7} = a := by
    rw [Fintype.card_subtype]
    exact hcard7
  obtain ⟨σ⟩ : Nonempty (Fin a ≃ {i // m i = 7}) := ⟨(Fintype.equivFinOfCardEq hcard7').symm⟩
  refine ⟨fun k => E (σ k), fun k => θ (σ k), fun k => hθ7 _ (σ k).2, ?_, ?_, ?_⟩
  · intro k l
    rw [hpair]
    by_cases hkl : k = l
    · subst hkl
      rw [ite_eq_left rfl, ite_eq_left rfl, (σ k).2, Nat.cast_ofNat]
    · rw [ite_eq_right hkl, ite_eq_right (fun h => hkl (σ.injective (Subtype.ext h)))]
  · intro y hy
    obtain ⟨c, rfl⟩ := hspan y
    refine ⟨fun k => c (σ k), ?_⟩
    have hzero : ∀ i, m i ≠ 7 → c i • E i = 0 := by
      intro i hi
      have h9 : m i = 9 := (h79 i).resolve_left hi
      have h1 : D.toFiniteBilinearModule.pairing ((7 : ℕ) • ∑ j, c j • E j) (E i) = 0 := by
        rw [hy]
        exact FiniteBilinearModule.pairing_zero_left _ _
      rw [FiniteBilinearModule.pairing_nsmul_left, hpairE, ← natCast_zsmul, smul_smul,
        zsmul_coe_div_eq_zero_iff (hm0 i), h9] at h1
      have hcop := (hmθ i).2
      rw [h9] at hcop
      have h2 : ((9 : ℕ) : ℤ) ∣ ((7 : ℕ) : ℤ) * c i := hcop.dvd_of_dvd_mul_right h1
      have h3 : (9 : ℤ) ∣ c i := by
        push_cast at h2
        omega
      obtain ⟨d, hd⟩ := h3
      have h4 := hord i
      rw [h9, ← natCast_zsmul] at h4
      have h4' : (9 : ℤ) • E i = 0 := by exact_mod_cast h4
      rw [hd, mul_comm, mul_smul, h4', smul_zero]
    calc ∑ j, c j • E j
        = ∑ j ∈ Finset.univ.filter (fun j => m j = 7), c j • E j := by
          rw [Finset.sum_filter]
          refine Finset.sum_congr rfl fun j _ => ?_
          by_cases h : m j = 7
          · rw [ite_eq_left h]
          · rw [ite_eq_right h, hzero j h]
      _ = ∑ j : {i // m i = 7}, c j • E j :=
          Finset.sum_subtype _ (fun x => by simp) _
      _ = ∑ k, c (σ k) • E (σ k) := (Equiv.sum_comp σ fun j => c j • E j).symm
  · rw [← hprodsign]
    calc ∏ k, legendreSym 7 (θ (σ k))
        = ∏ j : {i // m i = 7}, legendreSym 7 (θ j) :=
          Equiv.prod_comp σ fun j => legendreSym 7 (θ j)
      _ = ∏ i ∈ Finset.univ.filter (fun i => m i = 7), legendreSym 7 (θ i) :=
          (Finset.prod_subtype (Finset.univ.filter fun i => m i = 7) (fun x => by simp)
            fun i => legendreSym 7 (θ i)).symm

/-- **The determinant of a Gram matrix on the `7`-torsion.** In the situation of
`exists_sevenFrame`: if the `y i` (`i : Fin a`) are killed by `7` and `b(y i, y j) = R i j / 7`
for an integer matrix `R` whose determinant is prime to `7`, then the Legendre symbol of `det R`
is the product of those of the `t k`. -/
theorem legendreSym_det_of_sevenFrame (B : FiniteBilinearModule.{u}) {a : ℕ} (e : Fin a → B)
    (t : Fin a → ℤ)
    (hpair : ∀ k l, B.pairing (e k) (e l) =
      if k = l then ((t k / 7 : ℚ) : AddCircle (1 : ℚ)) else 0)
    (hspan : ∀ y : B, (7 : ℕ) • y = 0 → ∃ c : Fin a → ℤ, y = ∑ k, c k • e k)
    (y : Fin a → B) (hy : ∀ i, (7 : ℕ) • y i = 0) (R : Matrix (Fin a) (Fin a) ℤ)
    (hR : ∀ i j, B.pairing (y i) (y j) = ((R i j / 7 : ℚ) : AddCircle (1 : ℚ)))
    (hdet : ¬ (7 : ℤ) ∣ R.det) :
    legendreSym 7 R.det = ∏ k, legendreSym 7 (t k) := by
  choose P hP using fun i => hspan (y i) (hy i)
  have hentry : ∀ i j, (R i j : ZMod 7) = ((∑ k, P i k * P j k * t k : ℤ) : ZMod 7) := by
    intro i j
    have h1 := hR i j
    rw [hP i, hP j, pairing_sum_zsmul B e (fun k => (t k / 7 : ℚ)) hpair] at h1
    have h2 : (∑ k, (P i k : ℚ) * (P j k : ℚ) * ((t k : ℚ) / 7)) =
        ((∑ k, P i k * P j k * t k : ℤ) : ℚ) / 7 := by
      push_cast
      rw [Finset.sum_div]
      exact Finset.sum_congr rfl fun k _ => by ring
    rw [h2] at h1
    exact (intCast_zmod_seven_eq_of_coe_div_eq h1).symm
  have hmat : (Int.castRingHom (ZMod 7)).mapMatrix R =
      (Int.castRingHom (ZMod 7)).mapMatrix (Matrix.of P) *
        Matrix.diagonal (fun k => (t k : ZMod 7)) *
        ((Int.castRingHom (ZMod 7)).mapMatrix (Matrix.of P)).transpose := by
    ext i j
    rw [Matrix.mul_apply]
    simp only [RingHom.mapMatrix_apply, Matrix.map_apply, eq_intCast, Matrix.mul_diagonal,
      Matrix.transpose_apply, Matrix.of_apply]
    rw [hentry]
    push_cast
    exact Finset.sum_congr rfl fun k _ => by ring
  have hdetR : (R.det : ZMod 7) =
      (((Matrix.of P).det * (Matrix.of P).det * ∏ k, t k : ℤ) : ZMod 7) := by
    have h := congrArg Matrix.det hmat
    rw [Matrix.det_mul, Matrix.det_mul, Matrix.det_transpose, Matrix.det_diagonal,
      ← RingHom.map_det, ← RingHom.map_det] at h
    simp only [eq_intCast] at h
    rw [h]
    push_cast
    ring
  have hP0 : (((Matrix.of P).det : ℤ) : ZMod 7) ≠ 0 := by
    intro h0
    apply hdet
    have hz : (R.det : ZMod 7) = 0 := by
      rw [hdetR, Int.cast_mul, Int.cast_mul, h0, zero_mul, zero_mul]
    exact_mod_cast (ZMod.intCast_zmod_eq_zero_iff_dvd _ 7).1 hz
  rw [legendreSym_congr hdetR, legendreSym.mul, legendreSym.mul, ← sq, legendreSym.sq_one 7 hP0,
    one_mul, legendreSym_prod]

end Conway99T

#print axioms Conway99T.exists_sevenFrame
#print axioms Conway99T.legendreSym_det_of_sevenFrame
