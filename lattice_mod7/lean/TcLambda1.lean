import Mathlib
import TcDefs
import TcExponent
import TcDual
import TcIndex
import LPDefs
import ShortVector

/-!
# The index-`3` overlattice of the `(-4)`-eigenlattice: integer arithmetic

Let `A` be the adjacency matrix of an `srg(99,14,1,2)` and `K = eigenModule A (-4)`.  The vectors
`w ∈ K` all of whose entries are congruent modulo `3` form a submodule `congModule A` of `K`
containing `3 K` with index `3`; `Λ = (1/3) congModule A` is an even overlattice of `K` of index
`3`.  This file contains the integer arithmetic:

* `dotProduct_self_of_cong`: if `∑ w = 0` and `w = t + 3 k` then `w ⬝ᵥ w = 9 ∑ k² - 99 t²`;
* `le_dotProduct_self_of_cong`: for `t = ± 1` this is at least `198`;
* `even_dotProduct_mulVec`: `zᵀ A z` is even;
* `eighteen_dvd_qf`: if `3 ∣ ∑ z` then `18 ∣ qf A z = 27 z·z - 9 zᵀAz + (∑ z)²`;
* `congModule A`, `exists_eq_add_three_mul`, `exists_three_smul`, `qv`, `qv_apply`.
-/

open Matrix

namespace Conway99T

variable {V : Type*} [Fintype V] [DecidableEq V] {A : Matrix V V ℤ}

/-! ## Vectors with all entries congruent modulo `3` -/

omit [DecidableEq V] in
/-- If `w = t + 3 k` has coordinate sum `0` (on `99` coordinates) then `∑ k = -33 t`. -/
theorem sum_eq_of_cong (hcard : Fintype.card V = 99) {w k : V → ℤ} {t : ℤ}
    (hw : ∀ i, w i = t + 3 * k i) (hsum : ∑ i, w i = 0) : ∑ i, k i = -33 * t := by
  have h : ∑ i, w i = 99 * t + 3 * ∑ i, k i := by
    simp only [hw, Finset.sum_add_distrib, Finset.sum_const, Finset.card_univ, hcard,
      ← Finset.mul_sum]
    simp
  linarith

omit [DecidableEq V] in
/-- If `w = t + 3 k` has coordinate sum `0` then `w ⬝ᵥ w = 9 ∑ k² - 99 t²`. -/
theorem dotProduct_self_of_cong (hcard : Fintype.card V = 99) {w k : V → ℤ} {t : ℤ}
    (hw : ∀ i, w i = t + 3 * k i) (hsum : ∑ i, w i = 0) :
    w ⬝ᵥ w = 9 * ∑ i, k i ^ 2 - 99 * t ^ 2 := by
  have hk := sum_eq_of_cong hcard hw hsum
  have h : w ⬝ᵥ w = 99 * t ^ 2 + 6 * t * ∑ i, k i + 9 * ∑ i, k i ^ 2 := by
    have h1 : ∀ i, w i * w i = t ^ 2 + 6 * t * k i + 9 * k i ^ 2 := fun i => by
      rw [hw]; ring
    simp only [dotProduct, h1, Finset.sum_add_distrib, Finset.sum_const, Finset.card_univ, hcard,
      ← Finset.mul_sum]
    simp
  rw [h, hk]
  ring

omit [DecidableEq V] in
/-- `z ⬝ᵥ w` for `w = t + 3 k`. -/
theorem dotProduct_of_cong {w k : V → ℤ} {t : ℤ} (hw : ∀ i, w i = t + 3 * k i) (z : V → ℤ) :
    z ⬝ᵥ w = t * ∑ i, z i + 3 * (z ⬝ᵥ k) := by
  simp only [dotProduct, Finset.mul_sum]
  rw [← Finset.sum_add_distrib]
  exact Finset.sum_congr rfl fun i _ => by rw [hw]; ring

omit [DecidableEq V] in
/-- An integer vector with coordinate sum `± 33` has squared length at least `33`. -/
theorem thirtythree_le_sum_sq {k : V → ℤ} (h : ∑ i, k i = 33 ∨ ∑ i, k i = -33) :
    33 ≤ ∑ i, k i ^ 2 := by
  have h1 : ∑ i, k i ≤ ∑ i, k i ^ 2 := Finset.sum_le_sum fun i _ => Int.le_self_sq (k i)
  have h2 : -∑ i, k i ≤ ∑ i, k i ^ 2 := by
    rw [← Finset.sum_neg_distrib]
    refine Finset.sum_le_sum fun i _ => ?_
    have := Int.le_self_sq (-k i)
    rwa [neg_sq] at this
  rcases h with h | h <;> omega

omit [DecidableEq V] in
/-- If `w = ε + 3 k` with `ε = ± 1` has coordinate sum `0` then `w ⬝ᵥ w ≥ 198`. -/
theorem le_dotProduct_self_of_cong (hcard : Fintype.card V = 99) {w k : V → ℤ} {ε : ℤ}
    (hε : ε = 1 ∨ ε = -1) (hw : ∀ i, w i = ε + 3 * k i) (hsum : ∑ i, w i = 0) :
    198 ≤ w ⬝ᵥ w := by
  have hk := sum_eq_of_cong hcard hw hsum
  have hdot := dotProduct_self_of_cong hcard hw hsum
  have h33 : 33 ≤ ∑ i, k i ^ 2 := by
    apply thirtythree_le_sum_sq
    rcases hε with rfl | rfl
    · right; rw [hk]; norm_num
    · left; rw [hk]; norm_num
  have hε2 : ε ^ 2 = 1 := by rcases hε with rfl | rfl <;> norm_num
  rw [hdot, hε2]
  omega

/-! ## Parities -/

omit [DecidableEq V] in
/-- `x ⬝ᵥ x ≡ ∑ x (mod 2)`. -/
theorem even_dotProduct_self_sub_sum (x : V → ℤ) : Even (x ⬝ᵥ x - ∑ i, x i) := by
  have h : x ⬝ᵥ x - ∑ i, x i = ∑ i, x i * (x i - 1) := by
    simp only [dotProduct]
    rw [← Finset.sum_sub_distrib]
    exact Finset.sum_congr rfl fun i _ => by ring
  rw [h]
  exact Finset.even_sum _ fun i _ => Int.even_mul_pred_self (x i)

/-- The coordinate sum of `A z` is `14 ∑ z`. -/
theorem sum_mulVec (hA : Conway99.IsTarget A) (z : V → ℤ) :
    ∑ i, (A *ᵥ z) i = 14 * ∑ i, z i := by
  simp only [Matrix.mulVec, dotProduct]
  rw [Finset.sum_comm, Finset.mul_sum]
  refine Finset.sum_congr rfl fun w _ => ?_
  rw [← Finset.sum_mul, Conway99.col_sum hA]

/-- `zᵀ A z` is even. -/
theorem even_dotProduct_mulVec (hA : Conway99.IsTarget A) (z : V → ℤ) :
    Even (z ⬝ᵥ (A *ᵥ z)) := by
  obtain ⟨a, ha⟩ := even_dotProduct_self_sub_sum (A *ᵥ z)
  have h := Conway99.mulVec_dotProduct_mulVec hA z
  have hs := sum_mulVec hA z
  refine ⟨6 * (z ⬝ᵥ z) + (∑ w, z w) ^ 2 - a - 7 * ∑ i, z i, ?_⟩
  linarith

/-- If `3 ∣ ∑ z` then `qf A z = 27 z·z - 9 zᵀAz + (∑ z)²` is divisible by `18`. -/
theorem eighteen_dvd_qf (hA : Conway99.IsTarget A) {z : V → ℤ} (h3 : (3 : ℤ) ∣ ∑ u, z u) :
    (18 : ℤ) ∣ Conway99LP.qf A z := by
  obtain ⟨s, hs⟩ := h3
  obtain ⟨a, ha⟩ := even_dotProduct_mulVec hA z
  obtain ⟨b, hb⟩ := even_dotProduct_self_sub_sum z
  obtain ⟨c, hc⟩ := Int.even_mul_succ_self s
  refine ⟨3 * b - a + c + 4 * s, ?_⟩
  rw [Conway99LP.qf]
  linear_combination 27 * hb - 9 * ha + 9 * hc + ((∑ u, z u) + 3 * s + 27) * hs

/-! ## The module of eigenvectors with all entries congruent modulo `3` -/

/-- The `(-4)`-eigenvectors all of whose entries are congruent modulo `3`. -/
def congModule (A : Matrix V V ℤ) : Submodule ℤ (eigenModule A (-4)) where
  carrier := {w | ∃ t : ℤ, ∀ i, (3 : ℤ) ∣ (w : V → ℤ) i - t}
  add_mem' := by
    rintro x y ⟨s, hs⟩ ⟨t, ht⟩
    refine ⟨s + t, fun i => ?_⟩
    have h := dvd_add (hs i) (ht i)
    have e : ((x + y : eigenModule A (-4)) : V → ℤ) i - (s + t) =
        (x : V → ℤ) i - s + ((y : V → ℤ) i - t) := by
      simp only [Submodule.coe_add, Pi.add_apply]
      ring
    rw [e]
    exact h
  zero_mem' := ⟨0, fun i => by simp⟩
  smul_mem' := by
    rintro a x ⟨t, ht⟩
    refine ⟨a * t, fun i => ?_⟩
    have h := dvd_mul_of_dvd_right (ht i) a
    have e : ((a • x : eigenModule A (-4)) : V → ℤ) i - a * t = a * ((x : V → ℤ) i - t) := by
      simp only [Submodule.coe_smul, Pi.smul_apply, smul_eq_mul]
      ring
    rw [e]
    exact h

omit [DecidableEq V] in
theorem mem_congModule {w : eigenModule A (-4)} :
    w ∈ congModule A ↔ ∃ t : ℤ, ∀ i, (3 : ℤ) ∣ (w : V → ℤ) i - t := Iff.rfl

omit [DecidableEq V] in
/-- A vector of `congModule A` is `ε + 3 k` with `ε ∈ {0, 1, -1}`. -/
theorem exists_eq_add_three_mul {w : eigenModule A (-4)} (hw : w ∈ congModule A) :
    ∃ ε : ℤ, (ε = 0 ∨ ε = 1 ∨ ε = -1) ∧ ∃ k : V → ℤ, ∀ i, (w : V → ℤ) i = ε + 3 * k i := by
  obtain ⟨t, ht⟩ := hw
  obtain ⟨ε, hε, hd⟩ : ∃ ε : ℤ, (ε = 0 ∨ ε = 1 ∨ ε = -1) ∧ (3 : ℤ) ∣ t - ε := by
    have h3 : t % 3 = 0 ∨ t % 3 = 1 ∨ t % 3 = 2 := by omega
    rcases h3 with h | h | h
    · exact ⟨0, Or.inl rfl, by omega⟩
    · exact ⟨1, Or.inr (Or.inl rfl), by omega⟩
    · exact ⟨-1, Or.inr (Or.inr rfl), by omega⟩
  have h : ∀ i, ∃ k : ℤ, (w : V → ℤ) i = ε + 3 * k := fun i => by
    obtain ⟨a, ha⟩ := dvd_add (ht i) hd
    exact ⟨a, by linarith⟩
  choose k hk using h
  exact ⟨ε, hε, k, hk⟩

omit [DecidableEq V] in
/-- An eigenvector all of whose entries are divisible by `3` is `3 v` for an eigenvector `v`. -/
theorem exists_three_smul {w : eigenModule A (-4)} {k : V → ℤ}
    (hk : ∀ i, (w : V → ℤ) i = 3 * k i) : ∃ v : eigenModule A (-4), w = (3 : ℤ) • v := by
  have hwk : (w : V → ℤ) = (3 : ℤ) • k := by
    funext i
    simp [hk]
  have hmem : k ∈ eigenModule A (-4) :=
    mem_eigenModule_of_smul_mem (by norm_num) (hwk ▸ w.2)
  exact ⟨⟨k, hmem⟩, Subtype.ext hwk⟩

omit [DecidableEq V] in
theorem three_smul_mem_congModule (v : eigenModule A (-4)) : (3 : ℤ) • v ∈ congModule A :=
  ⟨0, fun i => by simp⟩

/-- The column `Q₁ e_{u₀}` of `Q₁`, an eigenvector all of whose entries are `≡ 1 (mod 3)`. -/
def qv (hA : Conway99.IsTarget A) (u₀ : V) : eigenModule A (-4) :=
  ⟨Q₁ A *ᵥ Pi.single u₀ 1, mulVec_mem_eigenModule (mul_Q₁ hA) _⟩

theorem qv_apply (hA : Conway99.IsTarget A) (u₀ : V) :
    ∃ k : V → ℤ, ∀ i, (qv hA u₀ : V → ℤ) i = 1 + 3 * k i := by
  refine ⟨fun i => 9 * (Pi.single u₀ 1 : V → ℤ) i - 3 * (A *ᵥ (Pi.single u₀ 1 : V → ℤ)) i,
    fun i => ?_⟩
  change (Q₁ A *ᵥ Pi.single u₀ 1) i = _
  rw [Q₁_mulVec_apply]
  have h1 : ∑ j, (Pi.single u₀ 1 : V → ℤ) j = 1 := by
    simp [Pi.single_apply]
  rw [h1]
  ring

theorem qv_mem_congModule (hA : Conway99.IsTarget A) (u₀ : V) : qv hA u₀ ∈ congModule A := by
  obtain ⟨k, hk⟩ := qv_apply hA u₀
  exact ⟨1, fun i => ⟨k i, by rw [hk]; ring⟩⟩

end Conway99T

#print axioms Conway99T.le_dotProduct_self_of_cong
#print axioms Conway99T.eighteen_dvd_qf
#print axioms Conway99T.exists_eq_add_three_mul
#print axioms Conway99T.qv_mem_congModule
