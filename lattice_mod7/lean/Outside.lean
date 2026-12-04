import Mathlib

/-!
# Outside the support of a norm-14 vector in the (-4)-eigenlattice

Same setting as `ShortVector2.lean` (the needed material is duplicated here in the namespace
`Conway99c` because the files are compiled stand-alone with `lake env lean`).

Let `x` be an integer `(-4)`-eigenvector with `x ⬝ᵥ x = 14`, and let `posInd x`, `negInd x`
be the indicator vectors of `{u | x u = 1}` and `{u | x u = -1}`.

* `Conway99c.outside_eq_and_le_one` : a vertex `u` with `x u = 0` has equally many neighbours
  in the positive and in the negative support, and at most one of each.
* `Conway99c.card_outside_one` : exactly `70` vertices `u` with `x u = 0` have one neighbour
  in the positive support.
* `Conway99c.card_outside_zero` : if `Fintype.card V = 99`, exactly `15` vertices `u` with
  `x u = 0` have no neighbour in the positive support.
-/

open Matrix Finset

namespace Conway99c

/-- Adjacency matrix of a strongly regular graph with parameters `(v, 14, 1, 2)`. -/
structure IsTarget {V : Type*} [Fintype V] [DecidableEq V] (A : Matrix V V ℤ) : Prop where
  entries : ∀ i j, A i j = 0 ∨ A i j = 1
  symm : A.IsSymm
  diag : ∀ i, A i i = 0
  sq : A * A = (12 : ℤ) • (1 : Matrix V V ℤ) - A + (2 : ℤ) • Matrix.of (fun _ _ => (1 : ℤ))

variable {V : Type*} [Fintype V] [DecidableEq V] {A : Matrix V V ℤ}

/-! ## Elementary facts (as in `ShortVector.lean`) -/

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

/-- Every row sum is `14`. -/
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
theorem mulVec_apply_eq {x : V → ℤ} {c : ℤ} (hx : A *ᵥ x = c • x) (u : V) :
    ∑ w, A u w * x w = c * x u := by
  have h := congrFun hx u
  simp only [Matrix.mulVec, dotProduct, Pi.smul_apply, smul_eq_mul] at h
  exact h

/-- `∑ u, (A *ᵥ q) u = 14 * ∑ q`. -/
theorem sum_mulVec (hA : IsTarget A) (q : V → ℤ) :
    ∑ u, ∑ w, A u w * q w = 14 * ∑ w, q w := by
  rw [Finset.sum_comm, Finset.mul_sum]
  refine Finset.sum_congr rfl fun w _ => ?_
  rw [← Finset.sum_mul, col_sum hA]

/-- An eigenvector for an eigenvalue `c ≠ 14` has coordinate sum `0`. -/
theorem sum_eq_zero (hA : IsTarget A) {x : V → ℤ} {c : ℤ} (hx : A *ᵥ x = c • x)
    (hc : c ≠ 14) : ∑ i, x i = 0 := by
  have h1 := sum_mulVec hA x
  have h2 : ∑ u, ∑ w, A u w * x w = c * ∑ u, x u := by
    rw [Finset.mul_sum]
    exact Finset.sum_congr rfl fun u _ => mulVec_apply_eq hx u
  have h3 : (c - 14) * ∑ i, x i = 0 := by
    rw [sub_mul]
    linarith
  rcases mul_eq_zero.mp h3 with h | h
  · exact absurd (sub_eq_zero.mp h) hc
  · exact h

/-! ## The per-vertex inequality for a general eigenvalue -/

/-- For an eigenvalue `c ≠ 14` and any vertex `u`:
`x u ^ 2 + (|c| + |c + 1|) * |x u| ≤ x ⬝ᵥ x`. -/
theorem sq_add_abs_le (hA : IsTarget A) {x : V → ℤ} {c : ℤ} (hx : A *ᵥ x = c • x)
    (hc : c ≠ 14) (u : V) : x u ^ 2 + (|c| + |c + 1|) * |x u| ≤ x ⬝ᵥ x := by
  have hsum := sum_eq_zero hA hx hc
  have hAx := mulVec_apply_eq hx u
  have hu : u ∈ (Finset.univ : Finset V) := Finset.mem_univ u
  obtain ⟨S, hS⟩ : ∃ S : Finset V, S = (Finset.univ : Finset V).erase u := ⟨_, rfl⟩
  have e1 : ∑ w ∈ S, A u w * x w = c * x u := by
    rw [hS, Finset.sum_erase_eq_sub hu, hAx, hA.diag u]; ring
  have e2 : ∑ w ∈ S, (1 - A u w) * x w = -(c + 1) * x u := by
    have h : ∑ w ∈ S, (1 - A u w) * x w = ∑ w ∈ S, x w - ∑ w ∈ S, A u w * x w := by
      rw [← Finset.sum_sub_distrib]
      exact Finset.sum_congr rfl fun w _ => by ring
    rw [h, e1, hS, Finset.sum_erase_eq_sub hu, hsum]; ring
  have b1 : |c| * |x u| ≤ ∑ w ∈ S, A u w * |x w| := by
    calc |c| * |x u| = |∑ w ∈ S, A u w * x w| := by rw [e1, abs_mul]
      _ ≤ ∑ w ∈ S, |A u w * x w| := Finset.abs_sum_le_sum_abs _ _
      _ = ∑ w ∈ S, A u w * |x w| := Finset.sum_congr rfl fun w _ => by
          rw [abs_mul, abs_of_nonneg (entry_nonneg hA u w)]
  have b2 : |c + 1| * |x u| ≤ ∑ w ∈ S, (1 - A u w) * |x w| := by
    calc |c + 1| * |x u| = |∑ w ∈ S, (1 - A u w) * x w| := by rw [e2, abs_mul, abs_neg]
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
  rw [b5, b6, add_mul]
  linarith

/-- The per-vertex inequality for the eigenvalue `-4`. -/
theorem sq_add_seven_abs_le_neg_four (hA : IsTarget A) {x : V → ℤ}
    (hx : A *ᵥ x = (-4 : ℤ) • x) (u : V) : x u ^ 2 + 7 * |x u| ≤ x ⬝ᵥ x := by
  have h := sq_add_abs_le hA hx (by norm_num) u
  have h7 : |(-4 : ℤ)| + |(-4 : ℤ) + 1| = 7 := by norm_num
  rwa [h7] at h

omit [DecidableEq V] in
/-- If `x u ^ 2 + 7 * |x u| ≤ x ⬝ᵥ x` for all `u` and the norm is below `18`,
all entries lie in `{-1, 0, 1}`. -/
theorem entries_small {x : V → ℤ} (h : ∀ u, x u ^ 2 + 7 * |x u| ≤ x ⬝ᵥ x)
    (hlt : x ⬝ᵥ x < 18) (u : V) : x u = -1 ∨ x u = 0 ∨ x u = 1 := by
  have h1 : |x u| < 2 := by
    by_contra hcon
    have h2 : 2 ≤ |x u| := not_lt.mp hcon
    have h3 := h u
    have h4 : x u ^ 2 = |x u| ^ 2 := (sq_abs (x u)).symm
    nlinarith
  have := abs_lt.mp h1
  omega

/-! ## Quadratic form identities -/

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

/-- Sum form of `mulVec_dotProduct_mulVec` for a 0/1 vector `q`, with `d = A *ᵥ q`:
`∑ d u ^ 2 = 12 * ∑ q - ∑ q u * d u + 2 * (∑ q) ^ 2`. -/
theorem sum_mulVec_mul_self (hA : IsTarget A) (q : V → ℤ) (hq : ∀ u, q u = 0 ∨ q u = 1) :
    ∑ u, (∑ w, A u w * q w) * (∑ w, A u w * q w)
      = 12 * ∑ u, q u - ∑ u, q u * ∑ w, A u w * q w + 2 * (∑ w, q w) ^ 2 := by
  have h := mulVec_dotProduct_mulVec hA q
  have hqq : q ⬝ᵥ q = ∑ u, q u := by
    simp only [dotProduct]
    refine Finset.sum_congr rfl fun u _ => ?_
    rcases hq u with h | h <;> simp [h]
  rw [hqq] at h
  simp only [Matrix.mulVec, dotProduct] at h
  exact h

/-! ## Decomposition of a `{-1, 0, 1}`-vector into two 0/1 vectors -/

/-- Indicator of the positive support `{u | x u = 1}`. -/
def posInd (x : V → ℤ) : V → ℤ := fun u => if x u = 1 then 1 else 0

/-- Indicator of the negative support `{u | x u = -1}`. -/
def negInd (x : V → ℤ) : V → ℤ := fun u => if x u = -1 then 1 else 0

omit [Fintype V] [DecidableEq V] in
theorem ind_cases {x : V → ℤ} {u : V} (h : x u = -1 ∨ x u = 0 ∨ x u = 1) :
    (x u = -1 ∧ posInd x u = 0 ∧ negInd x u = 1) ∨ (x u = 0 ∧ posInd x u = 0 ∧ negInd x u = 0) ∨
      (x u = 1 ∧ posInd x u = 1 ∧ negInd x u = 0) := by
  rcases h with h | h | h <;> simp [posInd, negInd, h]

/-- `p`, `n` are disjoint 0/1 vectors with equal sums such that `p - n` is a `c`-eigenvector. -/
structure Decomp (A : Matrix V V ℤ) (c : ℤ) (p n : V → ℤ) : Prop where
  hp : ∀ u, p u = 0 ∨ p u = 1
  hn : ∀ u, n u = 0 ∨ n u = 1
  hdisj : ∀ u, p u = 0 ∨ n u = 0
  hsum : ∑ u, p u = ∑ u, n u
  heig : ∀ u, ∑ w, A u w * (p w - n w) = c * (p u - n u)

omit [DecidableEq V] in
theorem Decomp.swap {c : ℤ} {p n : V → ℤ} (D : Decomp A c p n) : Decomp A c n p where
  hp := D.hn
  hn := D.hp
  hdisj := fun u => (D.hdisj u).symm
  hsum := D.hsum.symm
  heig := fun u => by
    have h : ∑ w, A u w * (n w - p w) = -∑ w, A u w * (p w - n w) := by
      rw [← Finset.sum_neg_distrib]
      exact Finset.sum_congr rfl fun w _ => by ring
    rw [h, D.heig u]
    ring

theorem decomp_of_small (hA : IsTarget A) {x : V → ℤ} {c : ℤ} (hx : A *ᵥ x = c • x)
    (hc : c ≠ 14) (hcase : ∀ u, x u = -1 ∨ x u = 0 ∨ x u = 1) :
    Decomp A c (posInd x) (negInd x) := by
  have hall := fun u => ind_cases (hcase u)
  have hxpn : ∀ u, x u = posInd x u - negInd x u := fun u => by
    have := hall u
    omega
  refine ⟨fun u => ?_, fun u => ?_, fun u => ?_, ?_, fun u => ?_⟩
  · have := hall u
    omega
  · have := hall u
    omega
  · have := hall u
    omega
  · have h0 := sum_eq_zero hA hx hc
    have h1 : ∑ u, x u = ∑ u, posInd x u - ∑ u, negInd x u := by
      rw [← Finset.sum_sub_distrib]
      exact Finset.sum_congr rfl fun u _ => hxpn u
    linarith
  · rw [← hxpn u, ← mulVec_apply_eq hx u]
    exact Finset.sum_congr rfl fun w _ => by rw [hxpn w]

omit [DecidableEq V] in
theorem dot_eq_of_small {x : V → ℤ} (hcase : ∀ u, x u = -1 ∨ x u = 0 ∨ x u = 1) :
    x ⬝ᵥ x = ∑ u, posInd x u + ∑ u, negInd x u := by
  simp only [dotProduct]
  rw [← Finset.sum_add_distrib]
  refine Finset.sum_congr rfl fun u _ => ?_
  rcases ind_cases (hcase u) with ⟨a, b, c⟩ | ⟨a, b, c⟩ | ⟨a, b, c⟩ <;> rw [a, b, c] <;> norm_num

omit [DecidableEq V] in
theorem card_pos_eq (x : V → ℤ) :
    ((Finset.univ.filter fun u => x u = 1).card : ℤ) = ∑ u, posInd x u := by
  simp [posInd]

omit [DecidableEq V] in
theorem card_neg_eq (x : V → ℤ) :
    ((Finset.univ.filter fun u => x u = -1).card : ℤ) = ∑ u, negInd x u := by
  simp [negInd]

/-! ## (iii) The equality case for the eigenvalue `-4` -/

/-- Core of the equality case: if `p - n` is a `(-4)`-eigenvector and `∑ n = 7`, then the
support of `n` is independent, the support of `p` is independent, every vertex of the
support of `p` has exactly `4` neighbours in the support of `n` and none in the support of `p`,
and every vertex outside the support of `p` has at most one neighbour in the support of `n`. -/
theorem equality_core (hA : IsTarget A) {p n : V → ℤ} (D : Decomp A (-4) p n)
    (hm : ∑ u, n u = 7) :
    (∀ u w, n u = 1 → n w = 1 → A u w = 0) ∧ (∀ u w, p u = 1 → p w = 1 → A u w = 0) ∧
      (∀ u, p u = 1 → ∑ w, A u w * n w = 4) ∧ (∀ u, p u = 1 → ∑ w, A u w * p w = 0) ∧
      (∀ u, p u = 0 → (∑ w, A u w * n w = 0 ∨ ∑ w, A u w * n w = 1)) := by
  have hp0 : ∀ u, 0 ≤ p u := fun u => by rcases D.hp u with h | h <;> omega
  have hn0 : ∀ u, 0 ≤ n u := fun u => by rcases D.hn u with h | h <;> omega
  obtain ⟨d, hd⟩ : ∃ d : V → ℤ, ∀ u, d u = ∑ w, A u w * n w := ⟨_, fun _ => rfl⟩
  have hd0 : ∀ u, 0 ≤ d u := fun u => by
    rw [hd u]
    exact Finset.sum_nonneg fun w _ => mul_nonneg (entry_nonneg hA u w) (hn0 w)
  have hAp0 : ∀ u, 0 ≤ ∑ w, A u w * p w := fun u =>
    Finset.sum_nonneg fun w _ => mul_nonneg (entry_nonneg hA u w) (hp0 w)
  have hsplit : ∀ u, ∑ w, A u w * (p w - n w) = ∑ w, A u w * p w - d u := fun u => by
    rw [hd u, ← Finset.sum_sub_distrib]
    exact Finset.sum_congr rfl fun w _ => by ring
  -- for `p u = 1`: `d u = (A p) u + 4`
  have hdp : ∀ u, p u = 1 → d u = ∑ w, A u w * p w + 4 := by
    intro u h
    have hnu : n u = 0 := by
      rcases D.hdisj u with h' | h'
      · rw [h] at h'; norm_num at h'
      · exact h'
    have h1 := D.heig u
    rw [hsplit u, h, hnu] at h1
    linarith
  -- pointwise bounds
  have key1 : ∀ u, 0 ≤ d u * d u - d u - 12 * p u := by
    intro u
    rcases D.hp u with h | h
    · rw [h]
      have := int_le_mul_self (d u)
      linarith
    · have h4 : 4 ≤ d u := by
        have := hdp u h
        have := hAp0 u
        linarith
      rw [h]
      nlinarith
  have key2 : ∀ u, 0 ≤ n u * d u := fun u => mul_nonneg (hn0 u) (hd0 u)
  -- the sums
  have hsumd : ∑ u, d u = 14 * ∑ w, n w := by
    rw [← sum_mulVec hA n]
    exact Finset.sum_congr rfl fun u _ => hd u
  have hsumdd : ∑ u, d u * d u
      = 12 * ∑ u, n u - ∑ u, n u * d u + 2 * (∑ w, n w) ^ 2 := by
    have h := sum_mulVec_mul_self hA n D.hn
    simp only [← hd] at h
    exact h
  have hexp : ∑ u, (d u * d u - d u - 12 * p u)
      = ∑ u, d u * d u - ∑ u, d u - 12 * ∑ u, p u := by
    rw [Finset.mul_sum, ← Finset.sum_sub_distrib, ← Finset.sum_sub_distrib]
  have htot : ∑ u, (d u * d u - d u - 12 * p u) + ∑ u, n u * d u = 0 := by
    rw [hexp, hsumdd, hsumd, D.hsum, hm]
    ring
  have hs1 : 0 ≤ ∑ u, (d u * d u - d u - 12 * p u) := Finset.sum_nonneg fun u _ => key1 u
  have hs2 : 0 ≤ ∑ u, n u * d u := Finset.sum_nonneg fun u _ => key2 u
  have hz1 : ∑ u, (d u * d u - d u - 12 * p u) = 0 := by linarith
  have hz2 : ∑ u, n u * d u = 0 := by linarith
  have eq1 : ∀ u, d u * d u - d u - 12 * p u = 0 := fun u =>
    (Finset.sum_eq_zero_iff_of_nonneg fun u _ => key1 u).mp hz1 u (Finset.mem_univ u)
  have eq2 : ∀ u, n u * d u = 0 := fun u =>
    (Finset.sum_eq_zero_iff_of_nonneg fun u _ => key2 u).mp hz2 u (Finset.mem_univ u)
  -- `d u = 4` on the support of `p`
  have hd4 : ∀ u, p u = 1 → d u = 4 := by
    intro u h
    have h1 := eq1 u
    rw [h] at h1
    have h4 : 4 ≤ d u := by
      have := hdp u h
      have := hAp0 u
      linarith
    have h5 : d u ≤ 4 := by nlinarith
    omega
  refine ⟨?_, ?_, ?_, ?_, ?_⟩
  · intro u w hu hw
    have h1 := eq2 u
    rw [hu, one_mul, hd u] at h1
    have h2 := (Finset.sum_eq_zero_iff_of_nonneg fun w _ =>
      mul_nonneg (entry_nonneg hA u w) (hn0 w)).mp h1 w (Finset.mem_univ w)
    rw [hw, mul_one] at h2
    exact h2
  · intro u w hu hw
    have h1 : ∑ w, A u w * p w = 0 := by
      have := hdp u hu
      have := hd4 u hu
      linarith
    have h2 := (Finset.sum_eq_zero_iff_of_nonneg fun w _ =>
      mul_nonneg (entry_nonneg hA u w) (hp0 w)).mp h1 w (Finset.mem_univ w)
    rw [hw, mul_one] at h2
    exact h2
  · intro u hu
    rw [← hd u]
    exact hd4 u hu
  · intro u hu
    have := hdp u hu
    have := hd4 u hu
    linarith
  · intro u hu
    have h1 := eq1 u
    rw [hu] at h1
    have h2 : d u * (d u - 1) = 0 := by
      rw [mul_sub, mul_one]
      linarith
    rw [← hd u]
    rcases mul_eq_zero.mp h2 with h | h
    · exact Or.inl h
    · exact Or.inr (by linarith)

/-- **(iii)** Structure of an integer `(-4)`-eigenvector of squared norm exactly `14`:
(a) all entries are in `{-1, 0, 1}`; (b) exactly `7` entries are `1` and exactly `7` are `-1`;
(c) the positive support and the negative support are both independent sets;
(d) every vertex of the positive support has exactly `4` neighbours in the negative support,
and vice versa. -/
theorem norm_eq_fourteen_structure (hA : IsTarget A) {x : V → ℤ}
    (hx : A *ᵥ x = (-4 : ℤ) • x) (h14 : x ⬝ᵥ x = 14) :
    (∀ u, x u = -1 ∨ x u = 0 ∨ x u = 1) ∧
    (Finset.univ.filter fun u => x u = 1).card = 7 ∧
    (Finset.univ.filter fun u => x u = -1).card = 7 ∧
    (∀ u w, x u = 1 → x w = 1 → A u w = 0) ∧
    (∀ u w, x u = -1 → x w = -1 → A u w = 0) ∧
    (∀ u, x u = 1 → ∑ w, A u w * (if x w = -1 then 1 else 0) = 4) ∧
    (∀ u, x u = -1 → ∑ w, A u w * (if x w = 1 then 1 else 0) = 4) := by
  have hcase := entries_small (sq_add_seven_abs_le_neg_four hA hx) (by rw [h14]; norm_num)
  have D := decomp_of_small hA hx (by norm_num) hcase
  have hdot := dot_eq_of_small hcase
  have hsum := D.hsum
  have hp7 : ∑ u, posInd x u = 7 := by linarith
  have hn7 : ∑ u, negInd x u = 7 := by linarith
  obtain ⟨c1, c2, c3, _, _⟩ := equality_core hA D hn7
  obtain ⟨_, _, c4, _, _⟩ := equality_core hA D.swap hp7
  have hpos : ∀ u, x u = 1 → posInd x u = 1 := fun u h => by simp [posInd, h]
  have hneg : ∀ u, x u = -1 → negInd x u = 1 := fun u h => by simp [negInd, h]
  refine ⟨hcase, ?_, ?_, ?_, ?_, ?_, ?_⟩
  · have h := card_pos_eq x
    rw [hp7] at h
    exact_mod_cast h
  · have h := card_neg_eq x
    rw [hn7] at h
    exact_mod_cast h
  · exact fun u w hu hw => c2 u w (hpos u hu) (hpos w hw)
  · exact fun u w hu hw => c1 u w (hneg u hu) (hneg w hw)
  · exact fun u hu => c3 u (hpos u hu)
  · exact fun u hu => c4 u (hneg u hu)

/-! ## (vi) Outside the support -/

/-- Summary of the equality case in terms of `e u = ∑ w, A u w * posInd x w`, the number of
neighbours of `u` in the positive support. -/
theorem equality_facts (hA : IsTarget A) {x : V → ℤ}
    (hx : A *ᵥ x = (-4 : ℤ) • x) (h14 : x ⬝ᵥ x = 14) :
    (∀ u, x u = -1 ∨ x u = 0 ∨ x u = 1) ∧ ∑ u, posInd x u = 7 ∧ ∑ u, negInd x u = 7 ∧
    (∀ u, x u = 1 → ∑ w, A u w * posInd x w = 0) ∧
    (∀ u, x u = -1 → ∑ w, A u w * posInd x w = 4) ∧
    (∀ u, x u = 0 → ∑ w, A u w * posInd x w = ∑ w, A u w * negInd x w) ∧
    (∀ u, x u = 0 → (∑ w, A u w * posInd x w = 0 ∨ ∑ w, A u w * posInd x w = 1)) := by
  have hcase := entries_small (sq_add_seven_abs_le_neg_four hA hx) (by rw [h14]; norm_num)
  have D := decomp_of_small hA hx (by norm_num) hcase
  have hdot := dot_eq_of_small hcase
  have hsum := D.hsum
  have hp7 : ∑ u, posInd x u = 7 := by linarith
  have hn7 : ∑ u, negInd x u = 7 := by linarith
  obtain ⟨_, _, _, c1, _⟩ := equality_core hA D hn7
  obtain ⟨_, _, c2, _, c3⟩ := equality_core hA D.swap hp7
  refine ⟨hcase, hp7, hn7, fun u hu => ?_, fun u hu => ?_, fun u hu => ?_, fun u hu => ?_⟩
  · exact c1 u (by simp [posInd, hu])
  · exact c2 u (by simp [negInd, hu])
  · have h := D.heig u
    have hp : posInd x u = 0 := by simp [posInd, hu]
    have hn : negInd x u = 0 := by simp [negInd, hu]
    rw [hp, hn] at h
    have h' : ∑ w, A u w * (posInd x w - negInd x w)
        = ∑ w, A u w * posInd x w - ∑ w, A u w * negInd x w := by
      rw [← Finset.sum_sub_distrib]
      exact Finset.sum_congr rfl fun w _ => by ring
    rw [h'] at h
    linarith
  · exact c3 u (by simp [negInd, hu])

/-- **(vi)(a)** A vertex `u` with `x u = 0` has as many neighbours in the positive support as
in the negative support, and this common number is at most `1`. -/
theorem outside_eq_and_le_one (hA : IsTarget A) {x : V → ℤ}
    (hx : A *ᵥ x = (-4 : ℤ) • x) (h14 : x ⬝ᵥ x = 14) (u : V) (hu : x u = 0) :
    ∑ w, A u w * posInd x w = ∑ w, A u w * negInd x w ∧ ∑ w, A u w * posInd x w ≤ 1 := by
  obtain ⟨_, _, _, _, _, f1, f2⟩ := equality_facts hA hx h14
  refine ⟨f1 u hu, ?_⟩
  rcases f2 u hu with h | h <;> linarith

/-- Integer form of (vi)(b). -/
theorem sum_outside_one (hA : IsTarget A) {x : V → ℤ}
    (hx : A *ᵥ x = (-4 : ℤ) • x) (h14 : x ⬝ᵥ x = 14) :
    ∑ u, (if x u = 0 ∧ ∑ w, A u w * posInd x w = 1 then (1 : ℤ) else 0) = 70 := by
  obtain ⟨hcase, hp7, hn7, f1, f2, _, f4⟩ := equality_facts hA hx h14
  have hz : ∀ u, ∑ w, A u w * posInd x w = 4 * negInd x u
      + (if x u = 0 ∧ ∑ w, A u w * posInd x w = 1 then (1 : ℤ) else 0) := by
    intro u
    rcases ind_cases (hcase u) with ⟨a, b, c⟩ | ⟨a, b, c⟩ | ⟨a, b, c⟩
    · simp [a, c, f2 u a]
    · rcases f4 u a with h | h <;> simp [a, c, h]
    · simp [a, c, f1 u a]
  have htot : ∑ u, ∑ w, A u w * posInd x w = 14 * ∑ w, posInd x w := sum_mulVec hA (posInd x)
  have hsplit : ∑ u, ∑ w, A u w * posInd x w = 4 * ∑ u, negInd x u
      + ∑ u, (if x u = 0 ∧ ∑ w, A u w * posInd x w = 1 then (1 : ℤ) else 0) := by
    rw [Finset.mul_sum, ← Finset.sum_add_distrib]
    exact Finset.sum_congr rfl fun u _ => hz u
  linarith

/-- **(vi)(b)** Exactly `70` vertices `u` with `x u = 0` have exactly one neighbour in the
positive support. -/
theorem card_outside_one (hA : IsTarget A) {x : V → ℤ}
    (hx : A *ᵥ x = (-4 : ℤ) • x) (h14 : x ⬝ᵥ x = 14) :
    (Finset.univ.filter fun u => x u = 0 ∧ ∑ w, A u w * posInd x w = 1).card = 70 := by
  have h := sum_outside_one hA hx h14
  rw [Finset.sum_boole] at h
  exact_mod_cast h

/-- **(vi)(c)** If there are `99` vertices, exactly `15` vertices `u` with `x u = 0` have no
neighbour in the positive support. -/
theorem card_outside_zero (hA : IsTarget A) (hcard : Fintype.card V = 99) {x : V → ℤ}
    (hx : A *ᵥ x = (-4 : ℤ) • x) (h14 : x ⬝ᵥ x = 14) :
    (Finset.univ.filter fun u => x u = 0 ∧ ∑ w, A u w * posInd x w = 0).card = 15 := by
  obtain ⟨hcase, hp7, hn7, _, _, _, f4⟩ := equality_facts hA hx h14
  have h70 := sum_outside_one hA hx h14
  have hpt : ∀ u, (1 : ℤ) = posInd x u + negInd x u
      + (if x u = 0 ∧ ∑ w, A u w * posInd x w = 1 then (1 : ℤ) else 0)
      + (if x u = 0 ∧ ∑ w, A u w * posInd x w = 0 then (1 : ℤ) else 0) := by
    intro u
    rcases ind_cases (hcase u) with ⟨a, b, c⟩ | ⟨a, b, c⟩ | ⟨a, b, c⟩
    · simp [a, b, c]
    · rcases f4 u a with h | h <;> simp [a, b, c, h]
    · simp [a, b, c]
  have hone : ∑ _u : V, (1 : ℤ) = 99 := by simp [hcard]
  have hsplit : ∑ _u : V, (1 : ℤ) = ∑ u, posInd x u + ∑ u, negInd x u
      + ∑ u, (if x u = 0 ∧ ∑ w, A u w * posInd x w = 1 then (1 : ℤ) else 0)
      + ∑ u, (if x u = 0 ∧ ∑ w, A u w * posInd x w = 0 then (1 : ℤ) else 0) := by
    simp only [← Finset.sum_add_distrib]
    exact Finset.sum_congr rfl fun u _ => hpt u
  have h15 : ∑ u, (if x u = 0 ∧ ∑ w, A u w * posInd x w = 0 then (1 : ℤ) else 0) = 15 := by
    linarith
  rw [Finset.sum_boole] at h15
  exact_mod_cast h15

end Conway99c

#print axioms Conway99c.outside_eq_and_le_one
#print axioms Conway99c.card_outside_one
#print axioms Conway99c.card_outside_zero
