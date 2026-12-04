import Mathlib
import TcDefs
import TcBridge
import TcRank
import TcEigenLattice
import TcExponent
import TcGaussSignOdd

/-!
# The eigenlattices of an `srg(99,14,1,2)`: what Milgram and Minkowski give

`K = eigenLattice A (-4)` and `K'' = eigenLattice A 3` for the adjacency matrix `A` of a strongly
regular graph with parameters `(99, 14, 1, 2)`.  Using Tau Ceti's integral lattices:

* `K` is even, positive definite, of rank `44`, with minimum at least `14`;
  `det K = 3 ^ i * 7 ^ j` with `i + j` **even**, and `det K ≥ 5153`.
* `K''` is even, positive definite, of rank `54`, with minimum at least `12`;
  `det K'' = 7 ^ j * 11 ^ l` with `j + l` **odd**.

The parity statements are Milgram's theorem (`TauCeti.IntegralLattice.
gaussSign_discriminantQuadraticModule_eq_sigPos_sub_sigNeg`) combined with the Gauss-sum
invariant of odd cyclic forms (`TauCeti.FiniteQuadraticModule.gaussSign_oddCyclic`) reduced
modulo 4; the bound on the determinant is Minkowski's theorem.

The exact determinants, `det K = 9 * 7 ^ a` and `det K'' = 11 * 7 ^ a` with
`a = rank_{F_7}(A - 3I + 3J)` (Lemmas 1 and 2 of the note), are proved in `TcDet.lean`; with them
the two parity statements both say that `a` is even.
-/

open Matrix

namespace Conway99T

variable {V : Type*} [Fintype V] [DecidableEq V]

/-- A divisor of `(p * q) ^ n` for primes `p`, `q` is `p ^ i * q ^ j`. -/
theorem exists_eq_pow_mul_pow_of_dvd {p q : ℕ} (hp : p.Prime) (hq : q.Prime) {d n : ℕ}
    (h : d ∣ (p * q) ^ n) : ∃ i j : ℕ, d = p ^ i * q ^ j := by
  rw [mul_pow] at h
  obtain ⟨d₁, d₂, h₁, h₂, rfl⟩ := (Nat.dvd_mul).1 h
  obtain ⟨i, -, rfl⟩ := (Nat.dvd_prime_pow hp).1 h₁
  obtain ⟨j, -, rfl⟩ := (Nat.dvd_prime_pow hq).1 h₂
  exact ⟨i, j, rfl⟩

section Matrix

variable {A : Matrix V V ℤ}

omit [DecidableEq V] in
/-- The determinant of an eigenlattice is its discriminant (it is positive). -/
theorem determinant_eq_discriminant (A : Matrix V V ℤ) (c : ℤ) :
    (eigenLattice A c).determinant = ((eigenLattice A c).discriminant : ℤ) := by
  have hpos := (isPosDef_eigenLattice A c).determinant_pos
  rw [TauCeti.IntegralLattice.discriminant_def]
  omega

/-- The discriminant form of an eigenlattice has as many elements as the discriminant. -/
theorem natCard_discriminantQuadraticModule (hA : Conway99.IsTarget A) {c : ℤ} (hc : c ≠ 14) :
    Nat.card ((eigenLattice A c).discriminantQuadraticModule (isEven_eigenLattice hA hc)) =
      (eigenLattice A c).discriminant :=
  TauCeti.IntegralLattice.natCard_discriminantGroup (eigenLattice A c)

/-- **Milgram for `K`**: `det K = 3 ^ i * 7 ^ j` with `i + j` even. -/
theorem determinant_neg_four_parity (hA : Conway99.IsTarget A) (hcard : Fintype.card V = 99) :
    ∃ i j : ℕ, (eigenLattice A (-4)).determinant = 3 ^ i * 7 ^ j ∧ Even (i + j) := by
  have hc : (-4 : ℤ) ≠ 14 := by norm_num
  have hrank := finrank_eigenModule_neg_four hA hcard
  have hdvd := discriminant_neg_four_dvd hA hcard
  rw [hrank] at hdvd
  obtain ⟨i, j, hij⟩ := exists_eq_pow_mul_pow_of_dvd Nat.prime_three (by norm_num : Nat.Prime 7)
    (show (eigenLattice A (-4)).discriminant ∣ (3 * 7) ^ 88 from
      hdvd.trans (by
        rw [show ((3 * 7 : ℕ)) ^ 88 = (63 * 7) ^ 44 by norm_num]
        exact pow_dvd_pow_of_dvd (Dvd.intro _ rfl) 44))
  have hsign := gaussSign_eigenLattice hA hc
  rw [hrank] at hsign
  have h4 : ((44 : ℕ) : ZMod 8) = 4 := by decide
  rw [h4] at hsign
  refine ⟨i, j, ?_, ?_⟩
  · rw [determinant_eq_discriminant, hij]
    push_cast
    rfl
  · exact even_add_of_card_three_seven _
      (TauCeti.IntegralLattice.isNondegenerate_discriminantQuadraticModule _ _)
      ((natCard_discriminantQuadraticModule hA hc).trans hij) hsign

/-- **Milgram for `K''`**: `det K'' = 7 ^ j * 11 ^ l` with `j + l` odd. -/
theorem determinant_three_parity (hA : Conway99.IsTarget A) (hcard : Fintype.card V = 99) :
    ∃ j l : ℕ, (eigenLattice A 3).determinant = 7 ^ j * 11 ^ l ∧ Odd (j + l) := by
  have hc : (3 : ℤ) ≠ 14 := by norm_num
  have hrank := finrank_eigenModule_three hA hcard
  have hdvd := discriminant_three_dvd hA hcard
  rw [hrank] at hdvd
  obtain ⟨j, l, hjl⟩ := exists_eq_pow_mul_pow_of_dvd (by norm_num : Nat.Prime 7)
    (by norm_num : Nat.Prime 11)
    (show (eigenLattice A 3).discriminant ∣ (7 * 11) ^ 54 by
      rw [show (7 * 11 : ℕ) = 77 from rfl]; exact hdvd)
  have hsign := gaussSign_eigenLattice hA hc
  rw [hrank] at hsign
  have h6 : ((54 : ℕ) : ZMod 8) = 6 := by decide
  rw [h6] at hsign
  refine ⟨j, l, ?_, ?_⟩
  · rw [determinant_eq_discriminant, hjl]
    push_cast
    rfl
  · exact odd_add_of_card_seven_eleven _
      (TauCeti.IntegralLattice.isNondegenerate_discriminantQuadraticModule _ _)
      ((natCard_discriminantQuadraticModule hA hc).trans hjl) hsign

end Matrix

section Graph

variable (G : SimpleGraph V) [DecidableRel G.Adj]

/-- **The `(-4)`-eigenlattice of an `srg(99,14,1,2)`.** It is an even positive definite integral
lattice of rank `44` and minimum at least `14`; its determinant is `3 ^ i * 7 ^ j` with `i + j`
even, and is at least `5153`. -/
theorem eigenLattice_neg_four (h : G.IsSRGWith 99 14 1 2) :
    (eigenLattice (G.adjMatrix ℤ) (-4)).IsPosDef ∧
    (eigenLattice (G.adjMatrix ℤ) (-4)).IsEven ∧
    Module.finrank ℤ (eigenLattice (G.adjMatrix ℤ) (-4)) = 44 ∧
    14 ≤ (eigenLattice (G.adjMatrix ℤ) (-4)).minimum ∧
    (5153 : ℤ) ≤ (eigenLattice (G.adjMatrix ℤ) (-4)).determinant ∧
    ∃ i j : ℕ, (eigenLattice (G.adjMatrix ℤ) (-4)).determinant = 3 ^ i * 7 ^ j ∧ Even (i + j) := by
  have hA := isTarget G h
  have hrank := finrank_eigenModule_neg_four hA h.card
  have : Nontrivial (eigenModule (G.adjMatrix ℤ) (-4)) :=
    Module.nontrivial_of_finrank_pos (R := ℤ) (by rw [hrank]; norm_num)
  exact ⟨isPosDef_eigenLattice _ _, isEven_eigenLattice hA (by norm_num),
    (finrank_eigenLattice _ _).trans hrank, fourteen_le_minimum hA,
    determinant_neg_four_lower_bound_sharp hA hrank, determinant_neg_four_parity hA h.card⟩

/-- **The `3`-eigenlattice of an `srg(99,14,1,2)`.** It is an even positive definite integral
lattice of rank `54` and minimum at least `12`; its determinant is `7 ^ j * 11 ^ l` with `j + l`
odd. -/
theorem eigenLattice_three (h : G.IsSRGWith 99 14 1 2) :
    (eigenLattice (G.adjMatrix ℤ) 3).IsPosDef ∧
    (eigenLattice (G.adjMatrix ℤ) 3).IsEven ∧
    Module.finrank ℤ (eigenLattice (G.adjMatrix ℤ) 3) = 54 ∧
    12 ≤ (eigenLattice (G.adjMatrix ℤ) 3).minimum ∧
    ∃ j l : ℕ, (eigenLattice (G.adjMatrix ℤ) 3).determinant = 7 ^ j * 11 ^ l ∧ Odd (j + l) := by
  have hA := isTarget G h
  have hrank := finrank_eigenModule_three hA h.card
  have : Nontrivial (eigenModule (G.adjMatrix ℤ) 3) :=
    Module.nontrivial_of_finrank_pos (R := ℤ) (by rw [hrank]; norm_num)
  exact ⟨isPosDef_eigenLattice _ _, isEven_eigenLattice hA (by norm_num),
    (finrank_eigenLattice _ _).trans hrank, twelve_le_minimum_three hA,
    determinant_three_parity hA h.card⟩

end Graph

end Conway99T

#print axioms Conway99T.determinant_neg_four_parity
#print axioms Conway99T.determinant_three_parity
#print axioms Conway99T.eigenLattice_neg_four
#print axioms Conway99T.eigenLattice_three
