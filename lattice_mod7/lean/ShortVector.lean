import Mathlib

/-!
# Short vectors in the (-4)-eigenlattice of a putative srg(v, 14, 1, 2)

`A` is a symmetric 0/1 matrix with zero diagonal and
`A * A = 12 • 1 - A + 2 • J` (`J` the all-ones matrix), i.e. the adjacency
matrix of a strongly regular graph with parameters `(v, 14, 1, 2)`.

Main result (`Conway99.fourteen_le_norm`): every nonzero integer vector `x`
with `A *ᵥ x = -4 • x` satisfies `14 ≤ x ⬝ᵥ x`.
-/

open Matrix Finset

namespace Conway99

/-- Adjacency matrix of a strongly regular graph with parameters `(v, 14, 1, 2)`. -/
structure IsTarget {V : Type*} [Fintype V] [DecidableEq V] (A : Matrix V V ℤ) : Prop where
  entries : ∀ i j, A i j = 0 ∨ A i j = 1
  symm : A.IsSymm
  diag : ∀ i, A i i = 0
  sq : A * A = (12 : ℤ) • (1 : Matrix V V ℤ) - A + (2 : ℤ) • Matrix.of (fun _ _ => (1 : ℤ))

variable {V : Type*} [Fintype V] [DecidableEq V] {A : Matrix V V ℤ}

/-! ## Elementary facts -/

/-- Entrywise form of the hypothesis `sq`. -/
theorem sq_apply (hA : IsTarget A) (i j : V) :
    ∑ k, A i k * A k j = (if i = j then 12 else 0) - A i j + 2 := by
  have h := congrFun (congrFun hA.sq i) j
  simp only [Matrix.mul_apply, Matrix.sub_apply, Matrix.add_apply, Matrix.smul_apply,
    Matrix.one_apply, Matrix.of_apply, smul_eq_mul] at h
  rw [h]
  split_ifs <;> ring

theorem apply_comm (hA : IsTarget A) (i j : V) : A i j = A j i :=
  hA.symm.apply j i

theorem entry_nonneg (hA : IsTarget A) (i j : V) : 0 ≤ A i j := by
  rcases hA.entries i j with h | h <;> omega

theorem one_sub_entry_nonneg (hA : IsTarget A) (i j : V) : 0 ≤ 1 - A i j := by
  rcases hA.entries i j with h | h <;> omega

theorem entry_mul_self (hA : IsTarget A) (i j : V) : A i j * A i j = A i j := by
  rcases hA.entries i j with h | h <;> simp [h]

/-- An integer is bounded in absolute value by its square. -/
theorem int_abs_le_mul_self (t : ℤ) : |t| ≤ t * t := by
  rw [← abs_mul_abs_self t]
  have h0 : 0 ≤ |t| := abs_nonneg t
  rcases h0.eq_or_lt with h | h
  · rw [← h]; norm_num
  · have h1 : 1 ≤ |t| := by omega
    exact le_mul_of_one_le_left h0 h1

theorem int_le_mul_self (t : ℤ) : t ≤ t * t :=
  (le_abs_self t).trans (int_abs_le_mul_self t)

/-- Step 1: every row sum is `14`. -/
theorem row_sum (hA : IsTarget A) (i : V) : ∑ j, A i j = 14 := by
  have h := sq_apply hA i i
  simp only [↓reduceIte, hA.diag i] at h
  calc ∑ j, A i j = ∑ k, A i k * A k i := by
        refine Finset.sum_congr rfl fun k _ => ?_
        rw [apply_comm hA k i, entry_mul_self hA]
    _ = 14 := by rw [h]; norm_num

theorem col_sum (hA : IsTarget A) (j : V) : ∑ i, A i j = 14 := by
  rw [← row_sum hA j]
  exact Finset.sum_congr rfl fun i _ => apply_comm hA i j

omit [DecidableEq V] in
/-- Entrywise form of the eigenvector equation. -/
theorem mulVec_apply_eq {x : V → ℤ} (hx : A *ᵥ x = (-4 : ℤ) • x) (u : V) :
    ∑ w, A u w * x w = -4 * x u := by
  have h := congrFun hx u
  simp only [Matrix.mulVec, dotProduct, Pi.smul_apply, smul_eq_mul] at h
  exact h

/-- Step 2: a `(-4)`-eigenvector has coordinate sum `0`. -/
theorem sum_eq_zero (hA : IsTarget A) {x : V → ℤ} (hx : A *ᵥ x = (-4 : ℤ) • x) :
    ∑ i, x i = 0 := by
  have h1 : ∑ u, ∑ w, A u w * x w = 14 * ∑ w, x w := by
    rw [Finset.sum_comm, Finset.mul_sum]
    refine Finset.sum_congr rfl fun w _ => ?_
    rw [← Finset.sum_mul, col_sum hA]
  have h2 : ∑ u, ∑ w, A u w * x w = -4 * ∑ u, x u := by
    rw [Finset.mul_sum]
    exact Finset.sum_congr rfl fun u _ => mulVec_apply_eq hx u
  linarith

/-- Step 3: the key inequality `x u ^ 2 + 7 * |x u| ≤ x ⬝ᵥ x` for every vertex `u`. -/
theorem sq_add_seven_abs_le (hA : IsTarget A) {x : V → ℤ} (hx : A *ᵥ x = (-4 : ℤ) • x)
    (u : V) : x u ^ 2 + 7 * |x u| ≤ x ⬝ᵥ x := by
  have hsum := sum_eq_zero hA hx
  have hAx := mulVec_apply_eq hx u
  have hu : u ∈ (Finset.univ : Finset V) := Finset.mem_univ u
  obtain ⟨S, hS⟩ : ∃ S : Finset V, S = (Finset.univ : Finset V).erase u := ⟨_, rfl⟩
  have e1 : ∑ w ∈ S, A u w * x w = -4 * x u := by
    rw [hS, Finset.sum_erase_eq_sub hu, hAx, hA.diag u]; ring
  have e2 : ∑ w ∈ S, (1 - A u w) * x w = 3 * x u := by
    have h : ∑ w ∈ S, (1 - A u w) * x w = ∑ w ∈ S, x w - ∑ w ∈ S, A u w * x w := by
      rw [← Finset.sum_sub_distrib]
      exact Finset.sum_congr rfl fun w _ => by ring
    rw [h, e1, hS, Finset.sum_erase_eq_sub hu, hsum]; ring
  have b1 : 4 * |x u| ≤ ∑ w ∈ S, A u w * |x w| := by
    calc 4 * |x u| = |∑ w ∈ S, A u w * x w| := by rw [e1, abs_mul]; norm_num
      _ ≤ ∑ w ∈ S, |A u w * x w| := Finset.abs_sum_le_sum_abs _ _
      _ = ∑ w ∈ S, A u w * |x w| := Finset.sum_congr rfl fun w _ => by
          rw [abs_mul, abs_of_nonneg (entry_nonneg hA u w)]
  have b2 : 3 * |x u| ≤ ∑ w ∈ S, (1 - A u w) * |x w| := by
    calc 3 * |x u| = |∑ w ∈ S, (1 - A u w) * x w| := by rw [e2, abs_mul]; norm_num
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
  rw [b5, b6]
  linarith

/-! ## The counting argument for `{-1, 0, 1}`-vectors -/

/-- `(A *ᵥ n) ⬝ᵥ (A *ᵥ n)` expanded via `A * A = 12 • 1 - A + 2 • J`. -/
theorem mulVec_dotProduct_mulVec (hA : IsTarget A) (n : V → ℤ) :
    (A *ᵥ n) ⬝ᵥ (A *ᵥ n) = 12 * (n ⬝ᵥ n) - n ⬝ᵥ (A *ᵥ n) + 2 * (∑ w, n w) ^ 2 := by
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
`p - n` is a `(-4)`-eigenvector, then `14 * m ≤ 2 * m ^ 2` where `m = ∑ n`. -/
theorem key_count (hA : IsTarget A) (p n : V → ℤ)
    (hp : ∀ u, p u = 0 ∨ p u = 1) (hn : ∀ u, n u = 0 ∨ n u = 1)
    (hdisj : ∀ u, p u = 0 ∨ n u = 0)
    (hsum : ∑ u, p u = ∑ u, n u)
    (hx : ∀ u, ∑ w, A u w * (p w - n w) = -4 * (p u - n u)) :
    14 * ∑ u, n u ≤ 2 * (∑ u, n u) ^ 2 := by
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
  have key1 : ∀ u, 12 * p u ≤ d u * d u - d u := by
    intro u
    rcases hp u with h | h
    · rw [h]
      have := int_le_mul_self (d u)
      linarith
    · have hnu : n u = 0 := by
        rcases hdisj u with h' | h'
        · rw [h] at h'; norm_num at h'
        · exact h'
      have h4 : 4 ≤ d u := by
        have h1 := hx u
        rw [hsplit u, h, hnu] at h1
        have h2 := hAp0 u
        linarith
      rw [h]
      nlinarith
  -- the three sums
  have hsumd : ∑ u, d u = 14 * ∑ w, n w := by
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
  have hsumdd : ∑ u, d u * d u = 12 * ∑ u, n u - n ⬝ᵥ d + 2 * (∑ w, n w) ^ 2 := by
    have h := mulVec_dotProduct_mulVec hA n
    rw [hdmul, hnn] at h
    rw [← h]
    simp only [dotProduct]
  have hsum12 : 12 * ∑ u, p u ≤ ∑ u, d u * d u - ∑ u, d u := by
    rw [Finset.mul_sum, ← Finset.sum_sub_distrib]
    exact Finset.sum_le_sum fun u _ => key1 u
  rw [hsum, hsumdd, hsumd] at hsum12
  linarith

/-- Step 4: the case where all entries of `x` lie in `{-1, 0, 1}`. -/
theorem fourteen_le_norm_of_small (hA : IsTarget A) {x : V → ℤ}
    (hx : A *ᵥ x = (-4 : ℤ) • x) (hne : x ≠ 0) (hsmall : ∀ u, |x u| < 2) :
    14 ≤ x ⬝ᵥ x := by
  have hcase : ∀ u, x u = -1 ∨ x u = 0 ∨ x u = 1 := fun u => by
    have := abs_lt.mp (hsmall u)
    omega
  obtain ⟨p, hpdef⟩ : ∃ p : V → ℤ, ∀ u, p u = if x u = 1 then 1 else 0 := ⟨_, fun _ => rfl⟩
  obtain ⟨n, hndef⟩ : ∃ n : V → ℤ, ∀ u, n u = if x u = -1 then 1 else 0 := ⟨_, fun _ => rfl⟩
  have hall : ∀ u, (x u = -1 ∧ p u = 0 ∧ n u = 1) ∨ (x u = 0 ∧ p u = 0 ∧ n u = 0) ∨
      (x u = 1 ∧ p u = 1 ∧ n u = 0) := by
    intro u
    rcases hcase u with h | h | h <;> simp [hpdef, hndef, h]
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
  have hx' : ∀ u, ∑ w, A u w * (p w - n w) = -4 * (p u - n u) := fun u => by
    rw [← hxpn u, ← mulVec_apply_eq hx u]
    exact Finset.sum_congr rfl fun w _ => by rw [hxpn w]
  have hkey := key_count hA p n hp hn hdisj hsum hx'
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
  have hm7 : 7 ≤ ∑ v, n v := by nlinarith
  linarith

/-! ## Main theorem -/

/-- **Main theorem.** A nonzero integer `(-4)`-eigenvector of the adjacency matrix of a
strongly regular graph with parameters `(v, 14, 1, 2)` has squared norm at least `14`. -/
theorem fourteen_le_norm {A : Matrix V V ℤ} (hA : IsTarget A) {x : V → ℤ}
    (hx : A *ᵥ x = (-4 : ℤ) • x) (hne : x ≠ 0) : 14 ≤ x ⬝ᵥ x := by
  by_cases hbig : ∃ u, 2 ≤ |x u|
  · obtain ⟨u, hu⟩ := hbig
    have h := sq_add_seven_abs_le hA hx u
    have h2 : x u ^ 2 = |x u| ^ 2 := (sq_abs (x u)).symm
    nlinarith
  · exact fourteen_le_norm_of_small hA hx hne fun u =>
      lt_of_not_ge fun hu => hbig ⟨u, hu⟩

end Conway99

#print axioms Conway99.fourteen_le_norm
