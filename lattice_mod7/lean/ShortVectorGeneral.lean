import Mathlib

/-!
# Short vectors in the `(-t)`-eigenlattice of a putative srg(v, k, 1, 2)

A strongly regular graph with `λ = 1`, `μ = 2` has eigenvalues `k`, `t - 1`, `-t` with
`k = t ^ 2 - t + 2`, and its adjacency matrix satisfies
`A * A = (t ^ 2 - t) • 1 - A + 2 • J` (`J` the all-ones matrix).  The known feasible cases are
`t = 2` (`v = 9`), `t = 4` (`v = 99`, Conway's 99-graph problem), `t = 5` (`v = 243`) and
`t = 11` (`v = 6273`).

This file generalises `ShortVector.lean` (the case `t = 4`) to a parameter `t : ℕ`.
`Conway99Gen.IsTarget t A` says that `A` is a symmetric 0/1 matrix with zero diagonal and
`A * A = (t ^ 2 - t) • 1 - A + 2 • J`.

Main results, for `x : V → ℤ` with `A *ᵥ x = (-t) • x`:

* `Conway99Gen.sq_add_abs_le` (`1 ≤ t`): `x u ^ 2 + (2 * t - 1) * |x u| ≤ x ⬝ᵥ x` for every `u`.
* `Conway99Gen.le_norm_of_entries` (`2 ≤ t`): if `x ≠ 0` has all entries in `{0, 1, -1}` then
  `2 + t * (t - 1) ≤ x ⬝ᵥ x`.
* `Conway99Gen.le_norm` (`2 ≤ t ≤ 5`): if `x ≠ 0` then `2 + t * (t - 1) ≤ x ⬝ᵥ x`.
* `Conway99Gen.le_norm_or` (`2 ≤ t`): if `x ≠ 0` then
  `min (2 + t * (t - 1)) (4 * t + 2) ≤ x ⬝ᵥ x`.

The hypothesis `t ≤ 5` of `le_norm` is exactly `2 + t * (t - 1) ≤ 4 * t + 2`: a vector with an
entry of absolute value at least `2` is only shown to have norm at least `4 * t + 2`
(`Conway99Gen.four_mul_add_two_le_norm`), which for `t = 11` is `46 < 112`.

The specialisations `Conway99Gen.four_le_norm` (`t = 2`), `Conway99Gen.fourteen_le_norm`
(`t = 4`) and `Conway99Gen.twenty_two_le_norm` (`t = 5`) are stated with numerals only.
-/

open Matrix Finset

namespace Conway99Gen

/-- Adjacency matrix of a strongly regular graph with parameters `(v, t ^ 2 - t + 2, 1, 2)`. -/
structure IsTarget {V : Type*} [Fintype V] [DecidableEq V] (t : ℕ) (A : Matrix V V ℤ) :
    Prop where
  entries : ∀ i j, A i j = 0 ∨ A i j = 1
  symm : A.IsSymm
  diag : ∀ i, A i i = 0
  sq : A * A = ((t : ℤ) ^ 2 - t) • (1 : Matrix V V ℤ) - A +
    (2 : ℤ) • Matrix.of (fun _ _ => (1 : ℤ))

variable {V : Type*} [Fintype V] [DecidableEq V] {A : Matrix V V ℤ}

/-! ## Elementary facts -/

/-- Entrywise form of the hypothesis `sq`. -/
theorem sq_apply {t : ℕ} (hA : IsTarget t A) (i j : V) :
    ∑ k, A i k * A k j = (if i = j then (t : ℤ) ^ 2 - t else 0) - A i j + 2 := by
  have h := congrFun (congrFun hA.sq i) j
  simp only [Matrix.mul_apply, Matrix.sub_apply, Matrix.add_apply, Matrix.smul_apply,
    Matrix.one_apply, Matrix.of_apply, smul_eq_mul] at h
  rw [h]
  split_ifs <;> ring

theorem apply_comm {t : ℕ} (hA : IsTarget t A) (i j : V) : A i j = A j i :=
  hA.symm.apply j i

theorem entry_nonneg {t : ℕ} (hA : IsTarget t A) (i j : V) : 0 ≤ A i j := by
  rcases hA.entries i j with h | h <;> omega

theorem one_sub_entry_nonneg {t : ℕ} (hA : IsTarget t A) (i j : V) : 0 ≤ 1 - A i j := by
  rcases hA.entries i j with h | h <;> omega

theorem entry_mul_self {t : ℕ} (hA : IsTarget t A) (i j : V) : A i j * A i j = A i j := by
  rcases hA.entries i j with h | h <;> simp [h]

/-- An integer is bounded in absolute value by its square. -/
theorem int_abs_le_mul_self (a : ℤ) : |a| ≤ a * a := by
  rw [← abs_mul_abs_self a]
  have h0 : 0 ≤ |a| := abs_nonneg a
  rcases h0.eq_or_lt with h | h
  · rw [← h]; norm_num
  · have h1 : 1 ≤ |a| := by omega
    exact le_mul_of_one_le_left h0 h1

theorem int_le_mul_self (a : ℤ) : a ≤ a * a :=
  (le_abs_self a).trans (int_abs_le_mul_self a)

/-- Step 1: every row sum is `k = t ^ 2 - t + 2`. -/
theorem row_sum {t : ℕ} (hA : IsTarget t A) (i : V) : ∑ j, A i j = (t : ℤ) ^ 2 - t + 2 := by
  have h := sq_apply hA i i
  simp only [↓reduceIte, hA.diag i] at h
  calc ∑ j, A i j = ∑ k, A i k * A k i := by
        refine Finset.sum_congr rfl fun k _ => ?_
        rw [apply_comm hA k i, entry_mul_self hA]
    _ = (t : ℤ) ^ 2 - t + 2 := by rw [h]; ring

theorem col_sum {t : ℕ} (hA : IsTarget t A) (j : V) : ∑ i, A i j = (t : ℤ) ^ 2 - t + 2 := by
  rw [← row_sum hA j]
  exact Finset.sum_congr rfl fun i _ => apply_comm hA i j

omit [DecidableEq V] in
/-- Entrywise form of the eigenvector equation. -/
theorem mulVec_apply_eq {c : ℤ} {x : V → ℤ} (hx : A *ᵥ x = c • x) (u : V) :
    ∑ w, A u w * x w = c * x u := by
  have h := congrFun hx u
  simp only [Matrix.mulVec, dotProduct, Pi.smul_apply, smul_eq_mul] at h
  exact h

/-- Step 2: a `(-t)`-eigenvector has coordinate sum `0` (as `-t ≠ k = t ^ 2 - t + 2`). -/
theorem sum_eq_zero {t : ℕ} (hA : IsTarget t A) {x : V → ℤ} (hx : A *ᵥ x = (-(t : ℤ)) • x) :
    ∑ i, x i = 0 := by
  have h1 : ∑ u, ∑ w, A u w * x w = ((t : ℤ) ^ 2 - t + 2) * ∑ w, x w := by
    rw [Finset.sum_comm, Finset.mul_sum]
    refine Finset.sum_congr rfl fun w _ => ?_
    rw [← Finset.sum_mul, col_sum hA]
  have h2 : ∑ u, ∑ w, A u w * x w = -(t : ℤ) * ∑ u, x u := by
    rw [Finset.mul_sum]
    exact Finset.sum_congr rfl fun u _ => mulVec_apply_eq hx u
  have h3 : ((t : ℤ) ^ 2 + 2) * ∑ i, x i = 0 := by linear_combination h2 - h1
  have h4 : (0 : ℤ) < (t : ℤ) ^ 2 + 2 := by positivity
  rcases mul_eq_zero.mp h3 with h | h
  · exact absurd h h4.ne'
  · exact h

/-- Step 3: the key inequality `x u ^ 2 + (2 * t - 1) * |x u| ≤ x ⬝ᵥ x` for every vertex `u`,
valid for every `t ≥ 1`. -/
theorem sq_add_abs_le {t : ℕ} (ht : 1 ≤ t) (hA : IsTarget t A) {x : V → ℤ}
    (hx : A *ᵥ x = (-(t : ℤ)) • x) (u : V) :
    x u ^ 2 + (2 * (t : ℤ) - 1) * |x u| ≤ x ⬝ᵥ x := by
  have ht' : (0 : ℤ) ≤ (t : ℤ) - 1 := by
    have : (1 : ℤ) ≤ (t : ℤ) := by exact_mod_cast ht
    linarith
  have hsum := sum_eq_zero hA hx
  have hAx := mulVec_apply_eq hx u
  have hu : u ∈ (Finset.univ : Finset V) := Finset.mem_univ u
  obtain ⟨S, hS⟩ : ∃ S : Finset V, S = (Finset.univ : Finset V).erase u := ⟨_, rfl⟩
  have e1 : ∑ w ∈ S, A u w * x w = -(t : ℤ) * x u := by
    rw [hS, Finset.sum_erase_eq_sub hu, hAx, hA.diag u]; ring
  have e2 : ∑ w ∈ S, (1 - A u w) * x w = ((t : ℤ) - 1) * x u := by
    have h : ∑ w ∈ S, (1 - A u w) * x w = ∑ w ∈ S, x w - ∑ w ∈ S, A u w * x w := by
      rw [← Finset.sum_sub_distrib]
      exact Finset.sum_congr rfl fun w _ => by ring
    rw [h, e1, hS, Finset.sum_erase_eq_sub hu, hsum]; ring
  have b1 : (t : ℤ) * |x u| ≤ ∑ w ∈ S, A u w * |x w| := by
    calc (t : ℤ) * |x u| = |∑ w ∈ S, A u w * x w| := by
          rw [e1, abs_mul, abs_neg, Nat.abs_cast]
      _ ≤ ∑ w ∈ S, |A u w * x w| := Finset.abs_sum_le_sum_abs _ _
      _ = ∑ w ∈ S, A u w * |x w| := Finset.sum_congr rfl fun w _ => by
          rw [abs_mul, abs_of_nonneg (entry_nonneg hA u w)]
  have b2 : ((t : ℤ) - 1) * |x u| ≤ ∑ w ∈ S, (1 - A u w) * |x w| := by
    calc ((t : ℤ) - 1) * |x u| = |∑ w ∈ S, (1 - A u w) * x w| := by
          rw [e2, abs_mul, abs_of_nonneg ht']
      _ ≤ ∑ w ∈ S, |(1 - A u w) * x w| := Finset.abs_sum_le_sum_abs _ _
      _ = ∑ w ∈ S, (1 - A u w) * |x w| := Finset.sum_congr rfl fun w _ => by
          rw [abs_mul, abs_of_nonneg (one_sub_entry_nonneg hA u w)]
  have b3 : ∑ w ∈ S, |x w| ≤ ∑ w ∈ S, x w * x w :=
    Finset.sum_le_sum fun w _ => int_abs_le_mul_self (x w)
  have b4 : ∑ w ∈ S, |x w| = ∑ w ∈ S, A u w * |x w| + ∑ w ∈ S, (1 - A u w) * |x w| := by
    rw [← Finset.sum_add_distrib]
    exact Finset.sum_congr rfl fun w _ => by ring
  have b5 : x ⬝ᵥ x = x u * x u + ∑ w ∈ S, x w * x w := by
    rw [hS, Finset.sum_erase_eq_sub hu]
    simp only [dotProduct]
    ring
  have b6 : x u ^ 2 = x u * x u := sq (x u)
  have b7 : (2 * (t : ℤ) - 1) * |x u| = (t : ℤ) * |x u| + ((t : ℤ) - 1) * |x u| := by ring
  rw [b5, b6, b7]
  linarith

/-- A `(-t)`-eigenvector with an entry of absolute value at least `2` has norm at least
`4 * t + 2`, for every `t ≥ 1`. -/
theorem four_mul_add_two_le_norm {t : ℕ} (ht : 1 ≤ t) (hA : IsTarget t A) {x : V → ℤ}
    (hx : A *ᵥ x = (-(t : ℤ)) • x) {u : V} (hu : 2 ≤ |x u|) :
    4 * (t : ℤ) + 2 ≤ x ⬝ᵥ x := by
  have h := sq_add_abs_le ht hA hx u
  have h2 : x u ^ 2 = |x u| ^ 2 := (sq_abs (x u)).symm
  have ht' : (1 : ℤ) ≤ (t : ℤ) := by exact_mod_cast ht
  have h3 : (4 : ℤ) ≤ |x u| ^ 2 := by nlinarith
  have h4 : 0 ≤ (2 * (t : ℤ) - 1) * (|x u| - 2) := mul_nonneg (by linarith) (by linarith)
  have h5 : (2 * (t : ℤ) - 1) * (|x u| - 2) = (2 * (t : ℤ) - 1) * |x u| - (4 * (t : ℤ) - 2) := by
    ring
  linarith

/-! ## The counting argument for `{-1, 0, 1}`-vectors -/

/-- `(A *ᵥ n) ⬝ᵥ (A *ᵥ n)` expanded via `A * A = (t ^ 2 - t) • 1 - A + 2 • J`. -/
theorem mulVec_dotProduct_mulVec {t : ℕ} (hA : IsTarget t A) (n : V → ℤ) :
    (A *ᵥ n) ⬝ᵥ (A *ᵥ n) =
      ((t : ℤ) ^ 2 - t) * (n ⬝ᵥ n) - n ⬝ᵥ (A *ᵥ n) + 2 * (∑ w, n w) ^ 2 := by
  have h1 : (A *ᵥ n) ⬝ᵥ (A *ᵥ n) = n ⬝ᵥ ((A * A) *ᵥ n) := by
    rw [← Matrix.mulVec_mulVec, Matrix.dotProduct_mulVec, ← Matrix.mulVec_transpose, hA.symm.eq,
      dotProduct_comm]
  have hJ : (Matrix.of (fun _ _ : V => (1 : ℤ))) *ᵥ n = fun _ => ∑ w, n w := by
    funext i
    simp [Matrix.mulVec, dotProduct]
  have hJ' : n ⬝ᵥ (fun _ : V => ∑ w, n w) = (∑ w, n w) ^ 2 := by
    simp only [dotProduct]
    rw [← Finset.sum_mul, sq]
  rw [h1, hA.sq]
  simp only [Matrix.add_mulVec, Matrix.sub_mulVec, Matrix.smul_mulVec, Matrix.one_mulVec,
    dotProduct_add, dotProduct_sub, dotProduct_smul, smul_eq_mul, hJ, hJ']

/-- The double count: if `p`, `n` are disjoint 0/1 vectors with equal sums and
`p - n` is a `(-t)`-eigenvector, then `(t ^ 2 - t + 2) * m ≤ 2 * m ^ 2` where `m = ∑ n`. -/
theorem key_count {t : ℕ} (ht : 1 ≤ t) (hA : IsTarget t A) (p n : V → ℤ)
    (hp : ∀ u, p u = 0 ∨ p u = 1) (hn : ∀ u, n u = 0 ∨ n u = 1)
    (hdisj : ∀ u, p u = 0 ∨ n u = 0)
    (hsum : ∑ u, p u = ∑ u, n u)
    (hx : ∀ u, ∑ w, A u w * (p w - n w) = -(t : ℤ) * (p u - n u)) :
    ((t : ℤ) ^ 2 - t + 2) * ∑ u, n u ≤ 2 * (∑ u, n u) ^ 2 := by
  have ht' : (1 : ℤ) ≤ (t : ℤ) := by exact_mod_cast ht
  have hp0 : ∀ u, 0 ≤ p u := fun u => by rcases hp u with h | h <;> omega
  have hn0 : ∀ u, 0 ≤ n u := fun u => by rcases hn u with h | h <;> omega
  obtain ⟨d, hd⟩ : ∃ d : V → ℤ, ∀ u, d u = ∑ w, A u w * n w := ⟨_, fun _ => rfl⟩
  have hdmul : A *ᵥ n = d := by
    funext u
    rw [hd u]
    simp only [Matrix.mulVec, dotProduct]
  have hd0 : ∀ u, 0 ≤ d u := fun u => by
    rw [hd u]
    exact Finset.sum_nonneg fun w _ => mul_nonneg (entry_nonneg hA u w) (hn0 w)
  have hAp0 : ∀ u, 0 ≤ ∑ w, A u w * p w := fun u =>
    Finset.sum_nonneg fun w _ => mul_nonneg (entry_nonneg hA u w) (hp0 w)
  have hsplit : ∀ u, ∑ w, A u w * (p w - n w) = ∑ w, A u w * p w - d u := fun u => by
    rw [hd u, ← Finset.sum_sub_distrib]
    exact Finset.sum_congr rfl fun w _ => by ring
  -- pointwise bound
  have key1 : ∀ u, ((t : ℤ) ^ 2 - t) * p u ≤ d u * d u - d u := by
    intro u
    rcases hp u with h | h
    · rw [h]
      have := int_le_mul_self (d u)
      linarith
    · have hnu : n u = 0 := by
        rcases hdisj u with h' | h'
        · rw [h] at h'; norm_num at h'
        · exact h'
      have h4 : (t : ℤ) ≤ d u := by
        have h1 := hx u
        rw [hsplit u, h, hnu] at h1
        have h2 := hAp0 u
        linarith
      have h5 : 0 ≤ (d u - (t : ℤ)) * (d u + (t : ℤ) - 1) :=
        mul_nonneg (by linarith) (by linarith)
      have h6 : (d u - (t : ℤ)) * (d u + (t : ℤ) - 1) =
          d u * d u - d u - ((t : ℤ) ^ 2 - t) * 1 := by ring
      rw [h]
      linarith
  -- the three sums
  have hsumd : ∑ u, d u = ((t : ℤ) ^ 2 - t + 2) * ∑ w, n w := by
    have : ∑ u, d u = ∑ u, ∑ w, A u w * n w := Finset.sum_congr rfl fun u _ => hd u
    rw [this, Finset.sum_comm, Finset.mul_sum]
    refine Finset.sum_congr rfl fun w _ => ?_
    rw [← Finset.sum_mul, col_sum hA]
  have hnn : n ⬝ᵥ n = ∑ u, n u := by
    simp only [dotProduct]
    refine Finset.sum_congr rfl fun u _ => ?_
    rcases hn u with h | h <;> rw [h] <;> norm_num
  have hnd : 0 ≤ n ⬝ᵥ d := by
    simp only [dotProduct]
    exact Finset.sum_nonneg fun u _ => mul_nonneg (hn0 u) (hd0 u)
  have hsumdd : ∑ u, d u * d u =
      ((t : ℤ) ^ 2 - t) * ∑ u, n u - n ⬝ᵥ d + 2 * (∑ w, n w) ^ 2 := by
    have h := mulVec_dotProduct_mulVec hA n
    rw [hdmul, hnn] at h
    rw [← h]
    simp only [dotProduct]
  have hsumK : ((t : ℤ) ^ 2 - t) * ∑ u, p u ≤ ∑ u, d u * d u - ∑ u, d u := by
    rw [Finset.mul_sum, ← Finset.sum_sub_distrib]
    exact Finset.sum_le_sum fun u _ => key1 u
  rw [hsum, hsumdd, hsumd] at hsumK
  linarith

/-- Step 4: the counting bound for vectors with all entries in `{0, 1, -1}`, valid for every
`t ≥ 2`. -/
theorem le_norm_of_entries {t : ℕ} (ht : 2 ≤ t) (hA : IsTarget t A) {x : V → ℤ}
    (hx : A *ᵥ x = (-(t : ℤ)) • x) (hne : x ≠ 0) (h01 : ∀ u, x u = 0 ∨ x u = 1 ∨ x u = -1) :
    2 + (t : ℤ) * (t - 1) ≤ x ⬝ᵥ x := by
  obtain ⟨p, hpdef⟩ : ∃ p : V → ℤ, ∀ u, p u = if x u = 1 then 1 else 0 := ⟨_, fun _ => rfl⟩
  obtain ⟨n, hndef⟩ : ∃ n : V → ℤ, ∀ u, n u = if x u = -1 then 1 else 0 := ⟨_, fun _ => rfl⟩
  have hall : ∀ u, (x u = -1 ∧ p u = 0 ∧ n u = 1) ∨ (x u = 0 ∧ p u = 0 ∧ n u = 0) ∨
      (x u = 1 ∧ p u = 1 ∧ n u = 0) := by
    intro u
    rcases h01 u with h | h | h <;> simp [hpdef, hndef, h]
  have hxpn : ∀ u, x u = p u - n u := fun u => by
    have := hall u
    omega
  have hp : ∀ u, p u = 0 ∨ p u = 1 := fun u => by
    have := hall u
    omega
  have hn : ∀ u, n u = 0 ∨ n u = 1 := fun u => by
    have := hall u
    omega
  have hdisj : ∀ u, p u = 0 ∨ n u = 0 := fun u => by
    have := hall u
    omega
  have hxx : ∀ u, x u * x u = p u + n u := fun u => by
    rcases hall u with ⟨a, b, c⟩ | ⟨a, b, c⟩ | ⟨a, b, c⟩ <;> rw [a, b, c] <;> norm_num
  have hsum : ∑ u, p u = ∑ u, n u := by
    have h0 := sum_eq_zero hA hx
    have h1 : ∑ u, x u = ∑ u, p u - ∑ u, n u := by
      rw [← Finset.sum_sub_distrib]
      exact Finset.sum_congr rfl fun u _ => hxpn u
    linarith
  have hdot : x ⬝ᵥ x = ∑ u, p u + ∑ u, n u := by
    simp only [dotProduct]
    rw [← Finset.sum_add_distrib]
    exact Finset.sum_congr rfl fun u _ => hxx u
  have hx' : ∀ u, ∑ w, A u w * (p w - n w) = -(t : ℤ) * (p u - n u) := fun u => by
    rw [← hxpn u, ← mulVec_apply_eq hx u]
    exact Finset.sum_congr rfl fun w _ => by rw [hxpn w]
  have hkey := key_count (by omega : 1 ≤ t) hA p n hp hn hdisj hsum hx'
  -- `x ≠ 0` gives `1 ≤ 2 * m`
  obtain ⟨u, hu⟩ : ∃ u, x u ≠ 0 := by
    by_contra h
    exact hne (funext fun u => by
      by_contra hu
      exact h ⟨u, hu⟩)
  have hpos : 1 ≤ ∑ v, p v + ∑ v, n v := by
    have h1 : p u + n u ≤ ∑ v, (p v + n v) :=
      Finset.single_le_sum (f := fun v => p v + n v)
        (fun v _ => by have := hall v; omega) (Finset.mem_univ u)
    have h2 : 1 ≤ p u + n u := by
      have := hall u
      omega
    rw [Finset.sum_add_distrib] at h1
    linarith
  rw [hdot, hsum]
  rw [hsum] at hpos
  have hm1 : 1 ≤ ∑ v, n v := by omega
  have hK : (t : ℤ) ^ 2 - t + 2 ≤ 2 * ∑ v, n v := by
    by_contra hcon
    have hcon' := not_le.mp hcon
    have h3 : 0 < ((t : ℤ) ^ 2 - t + 2 - 2 * ∑ v, n v) * ∑ v, n v :=
      mul_pos (by linarith) (by linarith)
    have h4 : ((t : ℤ) ^ 2 - t + 2 - 2 * ∑ v, n v) * ∑ v, n v =
        ((t : ℤ) ^ 2 - t + 2) * ∑ v, n v - 2 * (∑ v, n v) ^ 2 := by ring
    linarith
  have hK' : 2 + (t : ℤ) * (t - 1) = (t : ℤ) ^ 2 - t + 2 := by ring
  rw [hK']
  linarith

/-! ## Main theorems -/

/-- For every `t ≥ 2`: a nonzero integer `(-t)`-eigenvector has squared norm at least
`min (2 + t * (t - 1)) (4 * t + 2)`.  More precisely the norm is at least `2 + t * (t - 1)` if
all entries are `0, ±1` (`le_norm_of_entries`) and at least `4 * t + 2` otherwise
(`four_mul_add_two_le_norm`). -/
theorem le_norm_or {t : ℕ} (ht2 : 2 ≤ t) (hA : IsTarget t A) {x : V → ℤ}
    (hx : A *ᵥ x = (-(t : ℤ)) • x) (hne : x ≠ 0) :
    min (2 + (t : ℤ) * (t - 1)) (4 * t + 2) ≤ x ⬝ᵥ x := by
  by_cases hbig : ∃ u, 2 ≤ |x u|
  · obtain ⟨u, hu⟩ := hbig
    exact (min_le_right _ _).trans (four_mul_add_two_le_norm (by omega) hA hx hu)
  · refine (min_le_left _ _).trans (le_norm_of_entries ht2 hA hx hne fun u => ?_)
    have h1 : |x u| < 2 := lt_of_not_ge fun hu => hbig ⟨u, hu⟩
    have h2 := abs_lt.mp h1
    omega

/-- **Main theorem.** For `2 ≤ t ≤ 5`, a nonzero integer `(-t)`-eigenvector of the adjacency
matrix of a strongly regular graph with parameters `(v, t ^ 2 - t + 2, 1, 2)` has squared norm
at least `2 + t * (t - 1)`. -/
theorem le_norm {t : ℕ} (ht2 : 2 ≤ t) (ht5 : t ≤ 5) (hA : IsTarget t A) {x : V → ℤ}
    (hx : A *ᵥ x = (-(t : ℤ)) • x) (hne : x ≠ 0) : 2 + (t : ℤ) * (t - 1) ≤ x ⬝ᵥ x := by
  have h := le_norm_or ht2 hA hx hne
  have h0 : (0 : ℤ) ≤ (t : ℤ) := Int.natCast_nonneg t
  have h5 : (t : ℤ) ≤ 5 := by exact_mod_cast ht5
  have h6 : 0 ≤ (t : ℤ) * (5 - (t : ℤ)) := mul_nonneg h0 (by linarith)
  have h7 : 2 + (t : ℤ) * (t - 1) ≤ 4 * (t : ℤ) + 2 := by
    have h8 : (t : ℤ) * (5 - (t : ℤ)) = 4 * (t : ℤ) + 2 - (2 + (t : ℤ) * (t - 1)) := by ring
    linarith
  rwa [min_eq_left h7] at h

/-! ## Specialisations with numerals -/

/-- `IsTarget t A` from the four conditions, with the coefficient `t ^ 2 - t` given as a
numeral `c`. -/
theorem isTarget_of_eq {t : ℕ} {c : ℤ} (hc : c = (t : ℤ) ^ 2 - t)
    (hent : ∀ i j, A i j = 0 ∨ A i j = 1) (hsymm : A.IsSymm) (hdiag : ∀ i, A i i = 0)
    (hsq : A * A = c • (1 : Matrix V V ℤ) - A + (2 : ℤ) • Matrix.of (fun _ _ => (1 : ℤ))) :
    IsTarget t A := by
  subst hc
  exact ⟨hent, hsymm, hdiag, hsq⟩

/-- `t = 2` (srg(9, 4, 1, 2)): nonzero `(-2)`-eigenvectors have norm at least `4`. -/
theorem four_le_norm (hent : ∀ i j, A i j = 0 ∨ A i j = 1) (hsymm : A.IsSymm)
    (hdiag : ∀ i, A i i = 0)
    (hsq : A * A = (2 : ℤ) • (1 : Matrix V V ℤ) - A + (2 : ℤ) • Matrix.of (fun _ _ => (1 : ℤ)))
    {x : V → ℤ} (hx : A *ᵥ x = (-2 : ℤ) • x) (hne : x ≠ 0) : 4 ≤ x ⬝ᵥ x := by
  have hA : IsTarget 2 A := isTarget_of_eq (by norm_num) hent hsymm hdiag hsq
  have hx' : A *ᵥ x = (-((2 : ℕ) : ℤ)) • x := by rw [hx]; norm_num
  calc (4 : ℤ) = 2 + ((2 : ℕ) : ℤ) * (((2 : ℕ) : ℤ) - 1) := by norm_num
    _ ≤ x ⬝ᵥ x := le_norm (by norm_num) (by norm_num) hA hx' hne

/-- `t = 4` (srg(99, 14, 1, 2)): nonzero `(-4)`-eigenvectors have norm at least `14`. -/
theorem fourteen_le_norm (hent : ∀ i j, A i j = 0 ∨ A i j = 1) (hsymm : A.IsSymm)
    (hdiag : ∀ i, A i i = 0)
    (hsq : A * A = (12 : ℤ) • (1 : Matrix V V ℤ) - A + (2 : ℤ) • Matrix.of (fun _ _ => (1 : ℤ)))
    {x : V → ℤ} (hx : A *ᵥ x = (-4 : ℤ) • x) (hne : x ≠ 0) : 14 ≤ x ⬝ᵥ x := by
  have hA : IsTarget 4 A := isTarget_of_eq (by norm_num) hent hsymm hdiag hsq
  have hx' : A *ᵥ x = (-((4 : ℕ) : ℤ)) • x := by rw [hx]; norm_num
  calc (14 : ℤ) = 2 + ((4 : ℕ) : ℤ) * (((4 : ℕ) : ℤ) - 1) := by norm_num
    _ ≤ x ⬝ᵥ x := le_norm (by norm_num) (by norm_num) hA hx' hne

/-- `t = 5` (srg(243, 22, 1, 2)): nonzero `(-5)`-eigenvectors have norm at least `22`. -/
theorem twenty_two_le_norm (hent : ∀ i j, A i j = 0 ∨ A i j = 1) (hsymm : A.IsSymm)
    (hdiag : ∀ i, A i i = 0)
    (hsq : A * A = (20 : ℤ) • (1 : Matrix V V ℤ) - A + (2 : ℤ) • Matrix.of (fun _ _ => (1 : ℤ)))
    {x : V → ℤ} (hx : A *ᵥ x = (-5 : ℤ) • x) (hne : x ≠ 0) : 22 ≤ x ⬝ᵥ x := by
  have hA : IsTarget 5 A := isTarget_of_eq (by norm_num) hent hsymm hdiag hsq
  have hx' : A *ᵥ x = (-((5 : ℕ) : ℤ)) • x := by rw [hx]; norm_num
  calc (22 : ℤ) = 2 + ((5 : ℕ) : ℤ) * (((5 : ℕ) : ℤ) - 1) := by norm_num
    _ ≤ x ⬝ᵥ x := le_norm (by norm_num) (by norm_num) hA hx' hne

end Conway99Gen

#print axioms Conway99Gen.sq_add_abs_le
#print axioms Conway99Gen.le_norm_of_entries
#print axioms Conway99Gen.le_norm
#print axioms Conway99Gen.le_norm_or
#print axioms Conway99Gen.four_le_norm
#print axioms Conway99Gen.fourteen_le_norm
#print axioms Conway99Gen.twenty_two_le_norm
