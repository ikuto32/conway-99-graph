import Mathlib
import TauCeti.LinearAlgebra.FiniteBilinearModule.GaussSum
import TauCeti.LinearAlgebra.FiniteBilinearModule.OddCyclic.GaussSum
import TauCeti.LinearAlgebra.FiniteBilinearModule.OddCyclic.Decomposition

/-!
# The Gauss-sum invariant of a nondegenerate quadratic module of odd order, modulo 4

For a nondegenerate finite quadratic module `A` of odd order, the Gauss-sum invariant
`A.gaussSign : ZMod 8` (Tau Ceti: `gaussSum A = √#A · e^{2πi·gaussSign/8}`) is even, and its image
in `ZMod 4` only depends on the order of `A`:

  `gaussSign A ≡ 2 * ∑_{p ≡ 3 (mod 4)} v_p(#A)   (mod 4)`.

Proof: `A` is an orthogonal sum of odd cyclic modules of prime power order `p^k`
(`TauCeti.FiniteQuadraticModule.exists_isometry_pi_oddCyclic`), the invariant is additive
(`gaussSign_pi`), and for one such module it is `k²(1 - p) + 2k(1 - (θ/p))`
(`gaussSign_oddCyclic`), which is `≡ 2k·[p ≡ 3 mod 4] (mod 4)`.

* `Conway99T.threeModFourExponent`: the sum of the exponents of the primes `≡ 3 (mod 4)`.
* `Conway99T.gaussSign_cast_four_of_odd`: the congruence above.
* `Conway99T.even_add_of_card_three_seven`, `Conway99T.odd_add_of_card_seven_eleven`: the two
  special cases used for the `srg(99,14,1,2)` lattices.

Compile with `bash build_tauceti.sh TcGaussSignOdd`.
-/

namespace Conway99T

open TauCeti TauCeti.FiniteQuadraticModule

/-- Sum of the exponents of the primes `≡ 3 (mod 4)` in `n`. -/
def threeModFourExponent (n : ℕ) : ℕ :=
  ∑ p ∈ n.primeFactors with p % 4 = 3, n.factorization p

/-- `threeModFourExponent` as a sum over the factorization. -/
theorem threeModFourExponent_eq_sum (n : ℕ) :
    threeModFourExponent n = n.factorization.sum fun p e ↦ if p % 4 = 3 then e else 0 := by
  rw [threeModFourExponent, Finsupp.sum, Nat.support_factorization, Finset.sum_filter]

@[simp]
theorem threeModFourExponent_one : threeModFourExponent 1 = 0 := by
  simp [threeModFourExponent]

theorem threeModFourExponent_mul {a b : ℕ} (ha : a ≠ 0) (hb : b ≠ 0) :
    threeModFourExponent (a * b) = threeModFourExponent a + threeModFourExponent b := by
  simp only [threeModFourExponent_eq_sum, Nat.factorization_mul ha hb]
  refine Finsupp.sum_add_index' (fun p ↦ by simp) fun p e₁ e₂ ↦ ?_
  split_ifs <;> simp

theorem threeModFourExponent_prime_pow {p : ℕ} (hp : p.Prime) (k : ℕ) :
    threeModFourExponent (p ^ k) = if p % 4 = 3 then k else 0 := by
  rw [threeModFourExponent_eq_sum, hp.factorization_pow, Finsupp.sum_single_index (by simp)]

theorem threeModFourExponent_prod {ι : Type*} (s : Finset ι) (m : ι → ℕ)
    (hm : ∀ i ∈ s, m i ≠ 0) :
    threeModFourExponent (∏ i ∈ s, m i) = ∑ i ∈ s, threeModFourExponent (m i) := by
  classical
  induction s using Finset.induction_on with
  | empty => simp
  | insert a s ha ih =>
    rw [Finset.prod_insert ha, Finset.sum_insert ha,
      threeModFourExponent_mul (hm a (Finset.mem_insert_self a s))
        (Finset.prod_ne_zero_iff.2 fun i hi ↦ hm i (Finset.mem_insert_of_mem hi)),
      ih fun i hi ↦ hm i (Finset.mem_insert_of_mem hi)]

/-- The reduction `ZMod 8 → ZMod 4`. -/
noncomputable abbrev cast84 : ZMod 8 →+* ZMod 4 := ZMod.castHom (show 4 ∣ 8 by norm_num) (ZMod 4)

/-- The Gauss-sum invariant of an odd cyclic module of prime power order, modulo 4. -/
theorem gaussSign_oddCyclic_cast_four {m : ℕ} (hm : Odd m) {θ : ℤ} (hpp : IsPrimePow m)
    (hθ : IsCoprime (m : ℤ) θ) :
    cast84 (oddCyclic m hm θ).gaussSign = 2 * (threeModFourExponent m : ZMod 4) := by
  obtain ⟨p, k, hp, hk, rfl⟩ := hpp
  have hp' : p.Prime := hp.nat_prime
  have : Fact p.Prime := ⟨hp'⟩
  have hpodd : Odd p := (Nat.odd_pow_iff hk.ne').1 hm
  have hθp : IsCoprime (p : ℤ) θ := by
    rw [Nat.cast_pow] at hθ
    exact hθ.of_isCoprime_of_dvd_left (dvd_pow_self _ hk.ne')
  have hθ0 : (θ : ZMod p) ≠ 0 := by
    intro h0
    have hdvd : (p : ℤ) ∣ θ := (ZMod.intCast_zmod_eq_zero_iff_dvd θ p).1 h0
    have hunit : IsUnit (p : ℤ) := hθp.isUnit_of_dvd' dvd_rfl hdvd
    have : (p : ℤ) = 1 ∨ (p : ℤ) = -1 := Int.isUnit_iff.1 hunit
    have hp1 := hp'.one_lt
    omega
  rw [gaussSign_oddCyclic hpodd k hθp, threeModFourExponent_prime_pow hp' k, map_intCast]
  have hp4 : (p : ZMod 4) = ((p % 4 : ℕ) : ZMod 4) := by
    rw [ZMod.natCast_mod]
  have hmod : p % 4 = 1 ∨ p % 4 = 3 := by
    obtain ⟨t, ht⟩ := hpodd
    omega
  have key : ∀ x P E : ZMod 4, (P = 1 ∨ P = 3) → (E = 1 ∨ E = -1) →
      x ^ 2 * (1 - P) + 2 * x * (1 - E) = 2 * (if P = 3 then x else 0) := by decide
  have hP : (p : ZMod 4) = 1 ∨ (p : ZMod 4) = 3 := by
    rw [hp4]
    rcases hmod with h | h <;> rw [h] <;> simp
  have hE : ((legendreSym p θ : ℤ) : ZMod 4) = 1 ∨ ((legendreSym p θ : ℤ) : ZMod 4) = -1 := by
    rcases legendreSym.eq_one_or_neg_one p hθ0 with h | h <;> rw [h] <;> simp
  have hite : ((if p % 4 = 3 then k else 0 : ℕ) : ZMod 4) =
      if (p : ZMod 4) = 3 then (k : ZMod 4) else 0 := by
    rcases hmod with h | h
    · have h1 : (p : ZMod 4) = 1 := by rw [hp4, h]; simp
      have h13 : ¬ (1 : ZMod 4) = 3 := by decide
      have hn : ¬ p % 4 = 3 := by omega
      simp [hn, h1, h13]
    · have h3 : (p : ZMod 4) = 3 := by rw [hp4, h]; simp
      simp [h, h3]
  rw [hite, ← key _ _ _ hP hE]
  push_cast
  ring

/-- **The Gauss-sum invariant of a nondegenerate quadratic module of odd order, modulo 4**:
`gaussSign A ≡ 2 * ∑_{p ≡ 3 (mod 4)} v_p(#A) (mod 4)`. -/
theorem gaussSign_cast_four_of_odd (A : TauCeti.FiniteQuadraticModule) (hA : A.IsNondegenerate)
    (hodd : Odd (Nat.card A)) :
    ZMod.castHom (show 4 ∣ 8 by norm_num) (ZMod 4) A.gaussSign =
      2 * (threeModFourExponent (Nat.card A) : ZMod 4) := by
  obtain ⟨n, m, hm, θ, hmθ, ⟨f⟩⟩ := A.exists_isometry_pi_oddCyclic hA hodd
  have hcard : Nat.card A = ∏ i, m i := by
    rw [← Nat.card_congr f.toLinearEquiv.toEquiv, Nat.card_pi]
    exact Finset.prod_congr rfl fun i _ ↦ natCard_oddCyclic (m i) (hm i) (θ i)
  have hnd : ∀ i, (oddCyclic (m i) (hm i) (θ i)).IsNondegenerate := fun i ↦
    (isNondegenerate_oddCyclic_iff (m i) (hm i) (θ i)).2 (hmθ i).2
  rw [← f.gaussSign_eq, gaussSign_pi _ hnd, map_sum, hcard,
    threeModFourExponent_prod _ _ fun i _ ↦ (hm i).pos.ne', Nat.cast_sum, Finset.mul_sum]
  exact Finset.sum_congr rfl fun i _ ↦ gaussSign_oddCyclic_cast_four (hm i) (hmθ i).1 (hmθ i).2

theorem two_mul_natCast_zmod_four_eq_zero_iff (n : ℕ) : 2 * (n : ZMod 4) = 0 ↔ Even n := by
  have h4 : (4 : ZMod 4) = 0 := by decide
  constructor
  · intro h
    by_contra hn
    obtain ⟨a, rfl⟩ := Nat.not_even_iff_odd.1 hn
    have : (2 : ZMod 4) = 0 := by
      have h' : 2 * ((2 * a + 1 : ℕ) : ZMod 4) = 4 * (a : ZMod 4) + 2 := by push_cast; ring
      rw [h', h4, zero_mul, zero_add] at h
      exact h
    exact absurd this (by decide)
  · rintro ⟨a, rfl⟩
    have h' : 2 * ((a + a : ℕ) : ZMod 4) = 4 * (a : ZMod 4) := by push_cast; ring
    rw [h', h4, zero_mul]

theorem two_mul_natCast_zmod_four_eq_two_iff (n : ℕ) : 2 * (n : ZMod 4) = 2 ↔ Odd n := by
  have h4 : (4 : ZMod 4) = 0 := by decide
  constructor
  · intro h
    by_contra hn
    have h0 := (two_mul_natCast_zmod_four_eq_zero_iff n).2 (Nat.not_odd_iff_even.1 hn)
    rw [h] at h0
    exact absurd h0 (by decide)
  · rintro ⟨a, rfl⟩
    have h' : 2 * ((2 * a + 1 : ℕ) : ZMod 4) = 4 * (a : ZMod 4) + 2 := by push_cast; ring
    rw [h', h4, zero_mul, zero_add]

/-- If `#A = 3^i * 7^j` and `gaussSign A = 4`, then `i + j` is even. -/
theorem even_add_of_card_three_seven (A : TauCeti.FiniteQuadraticModule) (hA : A.IsNondegenerate)
    {i j : ℕ} (hcard : Nat.card A = 3 ^ i * 7 ^ j) (hsign : A.gaussSign = 4) : Even (i + j) := by
  have hodd : Odd (Nat.card A) := by
    rw [hcard]
    exact ((by decide : Odd 3).pow).mul ((by decide : Odd 7).pow)
  have h := gaussSign_cast_four_of_odd A hA hodd
  have h4 : ZMod.castHom (show 4 ∣ 8 by norm_num) (ZMod 4) (4 : ZMod 8) = 0 := by
    have h4' : (4 : ZMod 8) = ((4 : ℕ) : ZMod 8) := by norm_num
    rw [h4', map_natCast]
    decide
  have e3 : threeModFourExponent (3 ^ i) = i := by
    rw [threeModFourExponent_prime_pow (by norm_num)]; simp
  have e7 : threeModFourExponent (7 ^ j) = j := by
    rw [threeModFourExponent_prime_pow (by norm_num)]; simp
  rw [hsign, hcard, threeModFourExponent_mul (by positivity) (by positivity), e3, e7, h4] at h
  exact (two_mul_natCast_zmod_four_eq_zero_iff _).1 h.symm

/-- If `#A = 7^j * 11^l` and `gaussSign A = 6`, then `j + l` is odd. -/
theorem odd_add_of_card_seven_eleven (A : TauCeti.FiniteQuadraticModule) (hA : A.IsNondegenerate)
    {j l : ℕ} (hcard : Nat.card A = 7 ^ j * 11 ^ l) (hsign : A.gaussSign = 6) : Odd (j + l) := by
  have hodd : Odd (Nat.card A) := by
    rw [hcard]
    exact ((by decide : Odd 7).pow).mul ((by decide : Odd 11).pow)
  have h := gaussSign_cast_four_of_odd A hA hodd
  have h6 : ZMod.castHom (show 4 ∣ 8 by norm_num) (ZMod 4) (6 : ZMod 8) = 2 := by
    have h6' : (6 : ZMod 8) = ((6 : ℕ) : ZMod 8) := by norm_num
    rw [h6', map_natCast]
    decide
  have e7 : threeModFourExponent (7 ^ j) = j := by
    rw [threeModFourExponent_prime_pow (by norm_num)]; simp
  have e11 : threeModFourExponent (11 ^ l) = l := by
    rw [threeModFourExponent_prime_pow (by norm_num)]; simp
  rw [hsign, hcard, threeModFourExponent_mul (by positivity) (by positivity), e7, e11, h6] at h
  exact (two_mul_natCast_zmod_four_eq_two_iff _).1 h.symm

end Conway99T

#print axioms Conway99T.gaussSign_cast_four_of_odd
#print axioms Conway99T.even_add_of_card_three_seven
#print axioms Conway99T.odd_add_of_card_seven_eleven
