import Mathlib
import ShortVector
import ShortVector2
import LPDefs
import LPSmall

/-!
# Injectivity of `27 I - 9 A + J` on vectors with at most five nonzero entries

Extension of Part A of `LPSmall` (`Qv_injOn_small`, supports of size at most `4`) to supports of
size at most `5`: a vector `v` with entries of absolute value at most `2`, `ℓ¹`-norm at most `10`,
`|∑ v| ≤ 8` and `(27 I - 9 A + J) v = 0` vanishes (`eq_zero_of_Qv_eq_zero_ten`).
-/

open Matrix Finset

namespace Conway99LP

variable {V : Type*} [Fintype V] [DecidableEq V] {A : Matrix V V ℤ}

/-- If `v` has coordinate sum `0`, `A v = 3 v` and an entry `v u = ±2`, then the `ℓ¹`-norm of `v`
is at least `16`: the neighbours of `u` carry mass `6` of the sign of `v u`. -/
theorem sixteen_le_sum_abs (hA : Conway99.IsTarget A) {v : V → ℤ} (hs0 : ∑ w, v w = 0)
    (hx : ∀ u, ∑ w, A u w * v w = 3 * v u) {u : V} {e : ℤ} (he : e = 1 ∨ e = -1)
    (hu : v u = 2 * e) : 16 ≤ ∑ w, |v w| := by
  have hp : ∀ w, 2 * ((if w = u then 2 else 0) + e * (A u w * v w)) - e * v w ≤ |v w| := by
    intro w
    by_cases hw : w = u
    · rw [hw, ite_eq_left rfl, hA.diag, hu]
      rcases he with rfl | rfl <;> norm_num
    · rw [ite_eq_right hw]
      have h1 := le_abs_self (v w)
      have h2 := neg_abs_le (v w)
      rcases hA.entries u w with h | h <;> rcases he with rfl | rfl <;> rw [h] <;> linarith
  have hsum : ∑ w, (2 * ((if w = u then 2 else 0) + e * (A u w * v w)) - e * v w) =
      2 * (2 + e * (3 * v u)) - e * 0 := by
    simp only [Finset.sum_sub_distrib, Finset.sum_add_distrib, ← Finset.mul_sum,
      Finset.sum_ite_eq', Finset.mem_univ, ↓reduceIte, hx u, hs0]
  have h16 := Finset.sum_le_sum (s := Finset.univ) fun w _ => hp w
  rw [hsum, hu] at h16
  rcases he with rfl | rfl <;> linarith

/-- A vector with entries of absolute value at most `2`, `ℓ¹`-norm at most `10`, coordinate sum
of absolute value at most `8` and `(27 I - 9 A + J) v = 0` vanishes. -/
theorem eq_zero_of_Qv_eq_zero_ten (hA : Conway99.IsTarget A) {v : V → ℤ}
    (h2 : ∀ u, |v u| ≤ 2) (h10 : ∑ u, |v u| ≤ 10) (hs : |∑ u, v u| ≤ 8)
    (h : Qv A v = 0) : v = 0 := by
  have hQ : ∀ u, 27 * v u - 9 * (A *ᵥ v) u + ∑ w, v w = 0 := fun u => congrFun h u
  have hs0 : ∀ _ : V, ∑ w, v w = 0 := fun u => by
    have h1 := hQ u
    have h3 := abs_le.mp hs
    omega
  have hx : A *ᵥ v = (3 : ℤ) • v := by
    funext u
    have h1 := hQ u
    rw [hs0 u] at h1
    simp only [Pi.smul_apply, smul_eq_mul]
    omega
  by_contra hne
  have hB : Conway99b.IsTarget A := ⟨hA.entries, hA.symm, hA.diag, hA.sq⟩
  have h12 := Conway99b.twelve_le_norm_three hB hx hne
  by_cases hsmall : ∀ u, |v u| ≤ 1
  · have h10' : v ⬝ᵥ v ≤ 10 := by
      calc v ⬝ᵥ v = ∑ u, v u * v u := rfl
        _ ≤ ∑ u, |v u| := Finset.sum_le_sum fun u _ => by
            rw [← abs_mul_abs_self]
            nlinarith [abs_nonneg (v u), hsmall u]
        _ ≤ 10 := h10
    linarith
  · obtain ⟨u, hu'⟩ := not_forall.mp hsmall
    have hu : 1 < |v u| := not_le.mp hu'
    have h2u := h2 u
    have hx' : ∀ u, ∑ w, A u w * v w = 3 * v u := fun u => by
      have h1 := congrFun hx u
      simp only [Matrix.mulVec, dotProduct, Pi.smul_apply, smul_eq_mul] at h1
      exact h1
    have he : v u = 2 * 1 ∨ v u = 2 * (-1) := by
      rcases abs_cases (v u) with h1 | h1 <;> omega
    rcases he with he | he
    · have h16 := sixteen_le_sum_abs hA (hs0 u) hx' (Or.inl rfl) he
      linarith
    · have h16 := sixteen_le_sum_abs hA (hs0 u) hx' (Or.inr rfl) he
      linarith

/-- `27 I - 9 A + J` is injective on the vectors with entries in `{-1,0,1}` and at most five
nonzero entries, as long as the coordinate sums differ by at most `8`. -/
theorem Qv_injOn_small5 (hA : Conway99.IsTarget A) {z z' : V → ℤ}
    (hz : ∀ u, z u = -1 ∨ z u = 0 ∨ z u = 1) (hz' : ∀ u, z' u = -1 ∨ z' u = 0 ∨ z' u = 1)
    (hk : (Finset.univ.filter fun u => z u ≠ 0).card ≤ 5)
    (hk' : (Finset.univ.filter fun u => z' u ≠ 0).card ≤ 5)
    (hs : |∑ u, z u - ∑ u, z' u| ≤ 8)
    (h : Qv A z = Qv A z') : z = z' := by
  have h2 : ∀ u, |(z - z') u| ≤ 2 := fun u => by
    have h1 := hz u
    have h3 := hz' u
    rw [Pi.sub_apply, abs_le]
    omega
  have h10 : ∑ u, |(z - z') u| ≤ 10 := by
    have hc : (((Finset.univ.filter fun u => z u ≠ 0).card : ℤ)) ≤ 5 := by exact_mod_cast hk
    have hc' : (((Finset.univ.filter fun u => z' u ≠ 0).card : ℤ)) ≤ 5 := by exact_mod_cast hk'
    calc ∑ u, |(z - z') u| ≤ ∑ u, (|z u| + |z' u|) :=
          Finset.sum_le_sum fun u _ => abs_sub (z u) (z' u)
      _ = ∑ u, |z u| + ∑ u, |z' u| := Finset.sum_add_distrib
      _ ≤ 10 := by rw [sum_abs_eq_card hz, sum_abs_eq_card hz']; linarith
  have hs' : |∑ u, (z - z') u| ≤ 8 := by
    have h1 : ∑ u, (z - z') u = ∑ u, z u - ∑ u, z' u := by
      simp only [Pi.sub_apply, Finset.sum_sub_distrib]
    rw [h1]
    exact hs
  have h0 : Qv A (z - z') = 0 := by rw [Qv_sub, h, sub_self]
  exact sub_eq_zero.mp (eq_zero_of_Qv_eq_zero_ten hA h2 h10 hs' h0)

/-- `27 I - 9 A + J` does not kill a nonzero vector with entries in `{-1,0,1}` and at most five
nonzero entries. -/
theorem Qv_ne_zero_of_small5 (hA : Conway99.IsTarget A) {z : V → ℤ}
    (hz : ∀ u, z u = -1 ∨ z u = 0 ∨ z u = 1)
    (hk : (Finset.univ.filter fun u => z u ≠ 0).card ≤ 5) (hne : z ≠ 0) : Qv A z ≠ 0 := by
  intro h
  have h5 : |∑ u, z u| ≤ 5 := by
    have hc : (((Finset.univ.filter fun u => z u ≠ 0).card : ℤ)) ≤ 5 := by exact_mod_cast hk
    calc |∑ u, z u| ≤ ∑ u, |z u| := Finset.abs_sum_le_sum_abs _ _
      _ ≤ 5 := by rw [sum_abs_eq_card hz]; exact hc
  have hs : |∑ u, z u - ∑ u, (0 : V → ℤ) u| ≤ 8 := by
    simp only [Pi.zero_apply, Finset.sum_const_zero, sub_zero]
    linarith
  refine hne (Qv_injOn_small5 hA hz (z' := 0) (fun _ => Or.inr (Or.inl rfl)) hk (by simp) hs ?_)
  rw [h, Qv_zero]

end Conway99LP

#print axioms Conway99LP.eq_zero_of_Qv_eq_zero_ten
#print axioms Conway99LP.Qv_injOn_small5
#print axioms Conway99LP.Qv_ne_zero_of_small5
