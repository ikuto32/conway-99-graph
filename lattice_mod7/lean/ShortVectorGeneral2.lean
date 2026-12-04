import Mathlib
import ShortVectorGeneral

/-!
# Shortest vectors in the `(-t)`-eigenlattice of a putative srg(v, t² - t + 2, 1, 2)

Continuation of `ShortVectorGeneral.lean`.  Throughout, `A` is the adjacency matrix of a strongly
regular graph with parameters `(v, t ^ 2 - t + 2, 1, 2)` (`Conway99Gen.IsTarget t A`) and
`x : V → ℤ` satisfies `A *ᵥ x = (-t) • x`.

## Part 1: strictness

* `Conway99Gen.sq_add_abs_lt` (`3 ≤ t`): the inequality `sq_add_abs_le` is strict on the support,
  `x u ^ 2 + (2 * t - 1) * |x u| < x ⬝ᵥ x` if `x u ≠ 0`.
* `Conway99Gen.even_norm`: `x ⬝ᵥ x` is even.
* `Conway99Gen.four_mul_add_four_le_norm` (`3 ≤ t`): an entry of absolute value `≥ 2` forces
  `4 * t + 4 ≤ x ⬝ᵥ x`.
* `Conway99Gen.entries_of_norm_le` (`2 ≤ t ≤ 5`): if `x ⬝ᵥ x ≤ 2 + t * (t - 1)` then all entries
  of `x` are `0, ±1`.  (For `t = 5` the bound `4 * t + 2 = 22 = 2 + t * (t - 1)` of
  `four_mul_add_two_le_norm` is not enough; this is the gap closed by the strict version.)

## Part 2: the equality case

* `Conway99Gen.norm_eq_structure` (`2 ≤ t ≤ 5`): if `x ⬝ᵥ x = 2 + t * (t - 1)` then `x` has
  entries `0, ±1`, both supports have `1 + t * (t - 1) / 2` elements, both are independent, every
  vertex of one support has exactly `t` neighbours in the other, and two distinct vertices of one
  support have exactly `2` common neighbours in the other: the supports carry the incidence graph
  of a biplane `2-(1 + t * (t - 1) / 2, t, 2)`.
* `Conway99Gen.norm_eq_twenty_two_structure`: the numeral specialisation for `t = 5`.
-/

open Matrix Finset

namespace Conway99Gen

variable {V : Type*} [Fintype V] [DecidableEq V] {A : Matrix V V ℤ}

/-! ## Part 1: strictness of the per-vertex inequality -/

/-- Strictness of `sq_add_abs_le` at a vertex with a positive entry, for `t ≥ 3`. -/
theorem sq_add_lt_of_pos {t : ℕ} (ht : 3 ≤ t) (hA : IsTarget t A) {x : V → ℤ}
    (hx : A *ᵥ x = (-(t : ℤ)) • x) {u : V} (hu : 0 < x u) :
    x u ^ 2 + (2 * (t : ℤ) - 1) * x u < x ⬝ᵥ x := by
  by_contra hcon
  have hcon' := not_lt.mp hcon
  have ht' : (3 : ℤ) ≤ (t : ℤ) := by exact_mod_cast ht
  have hsum := sum_eq_zero hA hx
  have hAx := mulVec_apply_eq hx u
  have hmem : u ∈ (Finset.univ : Finset V) := Finset.mem_univ u
  -- the nonnegative defect `F w = x w ^ 2 + (2 * A u w - 1) * x w`
  have hF : ∀ w, 0 ≤ x w * x w + (2 * A u w - 1) * x w := by
    intro w
    rcases hA.entries u w with h | h <;> rw [h]
    · have := int_le_mul_self (x w)
      linarith
    · have h1 := int_le_mul_self (-x w)
      have h2 : -x w * -x w = x w * x w := by ring
      linarith
  have hFsum : ∑ w, (x w * x w + (2 * A u w - 1) * x w) = x ⬝ᵥ x - 2 * (t : ℤ) * x u := by
    have h1 : ∑ w, (x w * x w + (2 * A u w - 1) * x w) =
        ∑ w, x w * x w + 2 * ∑ w, A u w * x w - ∑ w, x w := by
      rw [Finset.mul_sum, ← Finset.sum_add_distrib, ← Finset.sum_sub_distrib]
      exact Finset.sum_congr rfl fun w _ => by ring
    rw [h1, hAx, hsum]
    simp only [dotProduct]
    ring
  have hFerase : ∑ w ∈ (Finset.univ : Finset V).erase u, (x w * x w + (2 * A u w - 1) * x w) =
      x ⬝ᵥ x - (x u ^ 2 + (2 * (t : ℤ) - 1) * x u) := by
    rw [Finset.sum_erase_eq_sub hmem, hFsum, hA.diag u]
    ring
  have hz : ∑ w ∈ (Finset.univ : Finset V).erase u, (x w * x w + (2 * A u w - 1) * x w) = 0 :=
    le_antisymm (by rw [hFerase]; linarith) (Finset.sum_nonneg fun w _ => hF w)
  have hFz : ∀ w, w ≠ u → x w * x w + (2 * A u w - 1) * x w = 0 := fun w hw =>
    (Finset.sum_eq_zero_iff_of_nonneg fun w _ => hF w).mp hz w
      (Finset.mem_erase.mpr ⟨hw, Finset.mem_univ w⟩)
  -- pointwise consequences: neighbours of `u` have entries in `{-1, 0}`, the others in `{0, 1}`
  have hpt : ∀ w, w ≠ u → 0 ≤ x w + A u w ∧ x w ≤ 1 - A u w := by
    intro w hw
    have h1 := hFz w hw
    rcases hA.entries u w with h | h <;> rw [h] at h1 ⊢
    · have h2 : x w * (x w - 1) = 0 := by linarith
      rcases mul_eq_zero.mp h2 with h3 | h3 <;> constructor <;> omega
    · have h2 : x w * (x w + 1) = 0 := by linarith
      rcases mul_eq_zero.mp h2 with h3 | h3 <;> constructor <;> omega
  -- a non-neighbour `e ≠ u` with `x e = 1`
  have e2 : ∑ w ∈ (Finset.univ : Finset V).erase u, (1 - A u w) * x w = ((t : ℤ) - 1) * x u := by
    have h : ∑ w ∈ (Finset.univ : Finset V).erase u, (1 - A u w) * x w =
        ∑ w, (1 - A u w) * x w - (1 - A u u) * x u := Finset.sum_erase_eq_sub hmem
    have h' : ∑ w, (1 - A u w) * x w = ∑ w, x w - ∑ w, A u w * x w := by
      rw [← Finset.sum_sub_distrib]
      exact Finset.sum_congr rfl fun w _ => by ring
    rw [h, h', hAx, hsum, hA.diag u]
    ring
  obtain ⟨e, he, hepos⟩ : ∃ e ∈ (Finset.univ : Finset V).erase u, 0 < (1 - A u e) * x e := by
    by_contra hno
    have hall : ∀ e ∈ (Finset.univ : Finset V).erase u, (1 - A u e) * x e ≤ 0 := fun e he =>
      not_lt.mp fun h => hno ⟨e, he, h⟩
    have h1 := Finset.sum_nonpos hall
    rw [e2] at h1
    have h2 : 0 < ((t : ℤ) - 1) * x u := mul_pos (by linarith) hu
    linarith
  have heu : e ≠ u := (Finset.mem_erase.mp he).1
  have hAue : A u e = 0 := by
    rcases hA.entries u e with h | h
    · exact h
    · rw [h] at hepos
      norm_num at hepos
  have hxe : x e = 1 := by
    rw [hAue] at hepos
    have h1 := (hpt e heu).2
    rw [hAue] at h1
    have h2 : 0 < x e := by linarith
    omega
  -- the eigen-equation at `e`
  have hAe := mulVec_apply_eq hx e
  rw [hxe] at hAe
  have hsq := sq_apply hA e u
  simp only [heu, ↓reduceIte] at hsq
  rw [apply_comm hA e u, hAue] at hsq
  have hterm : ∀ w, -(A e w * A w u) ≤ A e w * x w := by
    intro w
    by_cases hw : w = u
    · rw [hw, apply_comm hA e u, hAue]
      norm_num
    · have h1 := (hpt w hw).1
      rw [apply_comm hA u w] at h1
      have h2 := mul_nonneg (entry_nonneg hA e w) h1
      have h3 : A e w * (x w + A w u) = A e w * x w + A e w * A w u := by ring
      linarith
  have hle : ∑ w, -(A e w * A w u) ≤ ∑ w, A e w * x w := Finset.sum_le_sum fun w _ => hterm w
  rw [Finset.sum_neg_distrib, hsq, hAe] at hle
  linarith

/-- For `t ≥ 3` the inequality `sq_add_abs_le` is strict at every vertex in the support. -/
theorem sq_add_abs_lt {t : ℕ} (ht : 3 ≤ t) (hA : IsTarget t A) {x : V → ℤ}
    (hx : A *ᵥ x = (-(t : ℤ)) • x) {u : V} (hu : x u ≠ 0) :
    x u ^ 2 + (2 * (t : ℤ) - 1) * |x u| < x ⬝ᵥ x := by
  rcases lt_or_gt_of_ne hu with h | h
  · have hx' : A *ᵥ (-x) = (-(t : ℤ)) • (-x) := by rw [Matrix.mulVec_neg, hx, smul_neg]
    have hpos : 0 < (-x) u := by
      rw [Pi.neg_apply]
      linarith
    have h1 := sq_add_lt_of_pos ht hA hx' hpos
    rw [neg_dotProduct, dotProduct_neg, neg_neg, Pi.neg_apply, neg_sq] at h1
    rw [abs_of_neg h]
    exact h1
  · rw [abs_of_pos h]
    exact sq_add_lt_of_pos ht hA hx h

/-- A `(-t)`-eigenvector has even squared norm. -/
theorem even_norm {t : ℕ} (hA : IsTarget t A) {x : V → ℤ} (hx : A *ᵥ x = (-(t : ℤ)) • x) :
    Even (x ⬝ᵥ x) := by
  have h0 := sum_eq_zero hA hx
  have h1 : x ⬝ᵥ x = ∑ u, x u * (x u - 1) := by
    have h2 : ∑ u, x u * (x u - 1) = ∑ u, x u * x u - ∑ u, x u := by
      rw [← Finset.sum_sub_distrib]
      exact Finset.sum_congr rfl fun u _ => by ring
    rw [h2, h0, sub_zero]
    simp only [dotProduct]
  rw [h1]
  exact Finset.even_sum _ fun u _ => Int.even_mul_pred_self (x u)

/-- Entries of absolute value `≥ 2` force norm `≥ 4 * t + 4` (for `t ≥ 3`; both sides of
`sq_add_abs_le` are even). -/
theorem four_mul_add_four_le_norm {t : ℕ} (ht : 3 ≤ t) (hA : IsTarget t A) {x : V → ℤ}
    (hx : A *ᵥ x = (-(t : ℤ)) • x) {u : V} (hu : 2 ≤ |x u|) : 4 * (t : ℤ) + 4 ≤ x ⬝ᵥ x := by
  have hne : x u ≠ 0 := by
    intro h
    rw [h, abs_zero] at hu
    norm_num at hu
  have hlt := sq_add_abs_lt ht hA hx hne
  have ht' : (3 : ℤ) ≤ (t : ℤ) := by exact_mod_cast ht
  obtain ⟨k, hk⟩ := even_norm hA hx
  obtain ⟨j, hj⟩ := Int.even_mul_pred_self |x u|
  have h2 : x u ^ 2 = |x u| ^ 2 := (sq_abs (x u)).symm
  rw [h2, hk] at hlt
  obtain ⟨a, ha⟩ : ∃ a : ℤ, a = |x u| := ⟨_, rfl⟩
  rw [← ha] at hlt hj hu
  obtain ⟨m, hm⟩ : ∃ m : ℤ, m = (t : ℤ) * a := ⟨_, rfl⟩
  -- `a ^ 2 + (2 * t - 1) * a = (j + j) + 2 * m < k + k`
  have h3 : a ^ 2 + (2 * (t : ℤ) - 1) * a = j + j + 2 * m := by
    rw [hm, ← hj]
    ring
  rw [h3] at hlt
  have h4 : j + j + 2 * m + 2 ≤ k + k := by omega
  -- `4 * t + 2 ≤ a ^ 2 + (2 * t - 1) * a`
  have h5 : (4 : ℤ) ≤ a ^ 2 := by nlinarith
  have h6 : 0 ≤ (2 * (t : ℤ) - 1) * (a - 2) := mul_nonneg (by linarith) (by linarith)
  have h7 : (2 * (t : ℤ) - 1) * (a - 2) = (2 * (t : ℤ) - 1) * a - (4 * (t : ℤ) - 2) := by ring
  rw [hk]
  linarith

/-- For `2 ≤ t ≤ 5`, a `(-t)`-eigenvector of norm at most `2 + t * (t - 1)` has entries
`0, ±1`. -/
theorem entries_of_norm_le {t : ℕ} (ht2 : 2 ≤ t) (ht5 : t ≤ 5) (hA : IsTarget t A) {x : V → ℤ}
    (hx : A *ᵥ x = (-(t : ℤ)) • x) (hnorm : x ⬝ᵥ x ≤ 2 + (t : ℤ) * (t - 1)) (u : V) :
    x u = -1 ∨ x u = 0 ∨ x u = 1 := by
  have h1 : |x u| < 2 := by
    by_contra hcon
    have hbig : 2 ≤ |x u| := not_lt.mp hcon
    have ht2' : (2 : ℤ) ≤ (t : ℤ) := by exact_mod_cast ht2
    rcases Nat.lt_or_ge t 5 with h | h
    · have h4 : (t : ℤ) ≤ 4 := by exact_mod_cast Nat.lt_succ_iff.mp h
      have h5 := four_mul_add_two_le_norm (by omega) hA hx hbig
      have h6 : 0 < (t : ℤ) * (5 - (t : ℤ)) := mul_pos (by linarith) (by linarith)
      have h7 : (t : ℤ) * (5 - (t : ℤ)) = 4 * (t : ℤ) + 2 - (2 + (t : ℤ) * (t - 1)) := by ring
      linarith
    · have h5 : t = 5 := le_antisymm ht5 h
      subst h5
      have h6 := four_mul_add_four_le_norm (by norm_num) hA hx hbig
      norm_num at h6 hnorm
      linarith
  have := abs_lt.mp h1
  omega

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

theorem decomp_of_small {t : ℕ} (hA : IsTarget t A) {x : V → ℤ} (hx : A *ᵥ x = (-(t : ℤ)) • x)
    (hcase : ∀ u, x u = -1 ∨ x u = 0 ∨ x u = 1) :
    Decomp A (-(t : ℤ)) (posInd x) (negInd x) := by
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
  · have h0 := sum_eq_zero hA hx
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

/-! ## Part 2: the equality case -/

/-- Core of the equality case: if `p - n` is a `(-t)`-eigenvector and `2 * ∑ n = 2 + t * (t - 1)`,
then the support of `n` is independent, the support of `p` is independent, every vertex of the
support of `p` has exactly `t` neighbours in the support of `n`, and every vertex outside the
support of `p` has at most one neighbour in the support of `n`. -/
theorem equality_core {t : ℕ} (ht : 1 ≤ t) (hA : IsTarget t A) {p n : V → ℤ}
    (D : Decomp A (-(t : ℤ)) p n) (hm : 2 * ∑ u, n u = 2 + (t : ℤ) * (t - 1)) :
    (∀ u w, n u = 1 → n w = 1 → A u w = 0) ∧ (∀ u w, p u = 1 → p w = 1 → A u w = 0) ∧
      (∀ u, p u = 1 → ∑ w, A u w * n w = t) ∧ (∀ u, p u = 0 → ∑ w, A u w * n w ≤ 1) := by
  have ht' : (1 : ℤ) ≤ (t : ℤ) := by exact_mod_cast ht
  have hp0 : ∀ u, 0 ≤ p u := fun u => by rcases D.hp u with h | h <;> omega
  have hn0 : ∀ u, 0 ≤ n u := fun u => by rcases D.hn u with h | h <;> omega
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
  -- for `p u = 1`: `d u = (A p) u + t`
  have hdp : ∀ u, p u = 1 → d u = ∑ w, A u w * p w + t := by
    intro u h
    have hnu : n u = 0 := by
      rcases D.hdisj u with h' | h'
      · rw [h] at h'; norm_num at h'
      · exact h'
    have h1 := D.heig u
    rw [hsplit u, h, hnu] at h1
    linarith
  have hdt : ∀ u, p u = 1 → (t : ℤ) ≤ d u := fun u h => by
    have := hdp u h
    have := hAp0 u
    linarith
  -- pointwise bounds
  have key1 : ∀ u, 0 ≤ d u * d u - d u - ((t : ℤ) ^ 2 - t) * p u := by
    intro u
    rcases D.hp u with h | h
    · rw [h]
      have := int_le_mul_self (d u)
      linarith
    · have h4 := hdt u h
      have h5 : 0 ≤ (d u - (t : ℤ)) * (d u + (t : ℤ) - 1) :=
        mul_nonneg (by linarith) (by linarith)
      have h6 : (d u - (t : ℤ)) * (d u + (t : ℤ) - 1) =
          d u * d u - d u - ((t : ℤ) ^ 2 - t) * 1 := by ring
      rw [h]
      linarith
  have key2 : ∀ u, 0 ≤ n u * d u := fun u => mul_nonneg (hn0 u) (hd0 u)
  -- the sums
  have hsumd : ∑ u, d u = ((t : ℤ) ^ 2 - t + 2) * ∑ w, n w := by
    have : ∑ u, d u = ∑ u, ∑ w, A u w * n w := Finset.sum_congr rfl fun u _ => hd u
    rw [this, Finset.sum_comm, Finset.mul_sum]
    refine Finset.sum_congr rfl fun w _ => ?_
    rw [← Finset.sum_mul, col_sum hA]
  have hnn : n ⬝ᵥ n = ∑ u, n u := by
    simp only [dotProduct]
    refine Finset.sum_congr rfl fun u _ => ?_
    rcases D.hn u with h | h <;> rw [h] <;> norm_num
  have hsumdd : ∑ u, d u * d u =
      ((t : ℤ) ^ 2 - t) * ∑ u, n u - ∑ u, n u * d u + 2 * (∑ w, n w) ^ 2 := by
    have h := mulVec_dotProduct_mulVec hA n
    rw [hdmul, hnn] at h
    simp only [dotProduct] at h
    exact h
  have hexp : ∑ u, (d u * d u - d u - ((t : ℤ) ^ 2 - t) * p u)
      = ∑ u, d u * d u - ∑ u, d u - ((t : ℤ) ^ 2 - t) * ∑ u, p u := by
    rw [Finset.mul_sum, ← Finset.sum_sub_distrib, ← Finset.sum_sub_distrib]
  have htot : ∑ u, (d u * d u - d u - ((t : ℤ) ^ 2 - t) * p u) + ∑ u, n u * d u = 0 := by
    rw [hexp, hsumdd, hsumd, D.hsum]
    linear_combination (∑ u, n u) * hm
  have hs1 : 0 ≤ ∑ u, (d u * d u - d u - ((t : ℤ) ^ 2 - t) * p u) :=
    Finset.sum_nonneg fun u _ => key1 u
  have hs2 : 0 ≤ ∑ u, n u * d u := Finset.sum_nonneg fun u _ => key2 u
  have hz1 : ∑ u, (d u * d u - d u - ((t : ℤ) ^ 2 - t) * p u) = 0 := by linarith
  have hz2 : ∑ u, n u * d u = 0 := by linarith
  have eq1 : ∀ u, d u * d u - d u - ((t : ℤ) ^ 2 - t) * p u = 0 := fun u =>
    (Finset.sum_eq_zero_iff_of_nonneg fun u _ => key1 u).mp hz1 u (Finset.mem_univ u)
  have eq2 : ∀ u, n u * d u = 0 := fun u =>
    (Finset.sum_eq_zero_iff_of_nonneg fun u _ => key2 u).mp hz2 u (Finset.mem_univ u)
  -- `d u = t` on the support of `p`
  have hdeq : ∀ u, p u = 1 → d u = t := by
    intro u h
    have h1 := eq1 u
    rw [h] at h1
    have h4 := hdt u h
    have h6 : (d u - (t : ℤ)) * (d u + (t : ℤ) - 1) = 0 := by
      have : (d u - (t : ℤ)) * (d u + (t : ℤ) - 1) =
          d u * d u - d u - ((t : ℤ) ^ 2 - t) * 1 := by ring
      rw [this, h1]
    rcases mul_eq_zero.mp h6 with h7 | h7
    · linarith
    · linarith
  refine ⟨?_, ?_, ?_, ?_⟩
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
      have := hdeq u hu
      linarith
    have h2 := (Finset.sum_eq_zero_iff_of_nonneg fun w _ =>
      mul_nonneg (entry_nonneg hA u w) (hp0 w)).mp h1 w (Finset.mem_univ w)
    rw [hw, mul_one] at h2
    exact h2
  · intro u hu
    rw [← hd u]
    exact hdeq u hu
  · intro u hu
    rw [← hd u]
    have h1 := eq1 u
    rw [hu, mul_zero, sub_zero] at h1
    have h2 : d u * (d u - 1) = 0 := by
      have : d u * (d u - 1) = d u * d u - d u := by ring
      rw [this, h1]
    rcases mul_eq_zero.mp h2 with h3 | h3 <;> omega

/-- The biplane property from the conclusions of `equality_core`: two distinct vertices of the
support of `n` have exactly two common neighbours in the support of `p` (and no others). -/
theorem cn_of_core {t : ℕ} (hA : IsTarget t A) {p n : V → ℤ}
    (hp : ∀ u, p u = 0 ∨ p u = 1) (hn : ∀ u, n u = 0 ∨ n u = 1)
    (hind : ∀ u w, n u = 1 → n w = 1 → A u w = 0)
    (hle : ∀ u, p u = 0 → ∑ w, A u w * n w ≤ 1)
    {b b' : V} (hb : n b = 1) (hb' : n b' = 1) (hne : b ≠ b') :
    ∑ z, A b z * A z b' * p z = 2 := by
  have hn0 : ∀ u, 0 ≤ n u := fun u => by rcases hn u with h | h <;> omega
  have hsq := sq_apply hA b b'
  simp only [hne, ↓reduceIte] at hsq
  rw [hind b b' hb hb'] at hsq
  have hsq' : ∑ k, A b k * A k b' = 2 := by linarith
  have hterm : ∀ z, A b z * A z b' * p z = A b z * A z b' := by
    intro z
    rcases hA.entries b z with h1 | h1
    · rw [h1]; ring
    rcases hA.entries z b' with h2 | h2
    · rw [h2]; ring
    rcases hp z with h3 | h3
    · exfalso
      have h4 := hle z h3
      have h5 : ∑ w ∈ ({b, b'} : Finset V), A z w * n w ≤ ∑ w, A z w * n w :=
        Finset.sum_le_univ_sum_of_nonneg fun w => mul_nonneg (entry_nonneg hA z w) (hn0 w)
      rw [Finset.sum_pair hne, apply_comm hA z b, h1, h2, hb, hb'] at h5
      linarith
    · rw [h3, mul_one]
  rw [← hsq']
  exact Finset.sum_congr rfl fun z _ => hterm z

/-- **Structure of the minimal vectors.** For `2 ≤ t ≤ 5`, an integer `(-t)`-eigenvector `x` of
squared norm exactly `2 + t * (t - 1)`:
(a) has all entries in `{-1, 0, 1}`;
(b) has exactly `m = 1 + t * (t - 1) / 2` entries `1` and `m` entries `-1`;
(c) both supports are independent sets;
(d) every vertex of one support has exactly `t` neighbours in the other support;
(e) two distinct vertices of one support have exactly `2` common neighbours in the other support.
So the supports carry the incidence graph of a biplane `2-(1 + t * (t - 1) / 2, t, 2)`. -/
theorem norm_eq_structure {t : ℕ} (ht2 : 2 ≤ t) (ht5 : t ≤ 5) (hA : IsTarget t A) {x : V → ℤ}
    (hx : A *ᵥ x = (-(t : ℤ)) • x) (hnorm : x ⬝ᵥ x = 2 + (t : ℤ) * (t - 1)) :
    (∀ u, x u = -1 ∨ x u = 0 ∨ x u = 1) ∧
    (2 * ((Finset.univ.filter fun u => x u = 1).card : ℤ) = 2 + (t : ℤ) * (t - 1)) ∧
    (2 * ((Finset.univ.filter fun u => x u = -1).card : ℤ) = 2 + (t : ℤ) * (t - 1)) ∧
    (∀ u w, x u = 1 → x w = 1 → A u w = 0) ∧
    (∀ u w, x u = -1 → x w = -1 → A u w = 0) ∧
    (∀ u, x u = 1 → ∑ w, A u w * (if x w = -1 then 1 else 0) = t) ∧
    (∀ u, x u = -1 → ∑ w, A u w * (if x w = 1 then 1 else 0) = t) ∧
    -- biplane property: two distinct vertices of one support have exactly 2 common neighbours
    -- in the other support
    (∀ b b', x b = -1 → x b' = -1 → b ≠ b' →
      ∑ z, A b z * A z b' * (if x z = 1 then 1 else 0) = 2) ∧
    (∀ p p', x p = 1 → x p' = 1 → p ≠ p' →
      ∑ z, A p z * A z p' * (if x z = -1 then 1 else 0) = 2) := by
  have hcase := entries_of_norm_le ht2 ht5 hA hx hnorm.le
  have D := decomp_of_small hA hx hcase
  have hdot := dot_eq_of_small hcase
  have hsum := D.hsum
  have hpm : 2 * ∑ u, posInd x u = 2 + (t : ℤ) * (t - 1) := by linarith
  have hnm : 2 * ∑ u, negInd x u = 2 + (t : ℤ) * (t - 1) := by linarith
  obtain ⟨c1, c2, c3, c5⟩ := equality_core (by omega) hA D hnm
  obtain ⟨_, _, c4, c6⟩ := equality_core (by omega) hA D.swap hpm
  have hpos : ∀ u, x u = 1 → posInd x u = 1 := fun u h => by simp [posInd, h]
  have hneg : ∀ u, x u = -1 → negInd x u = 1 := fun u h => by simp [negInd, h]
  refine ⟨hcase, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_⟩
  · rw [card_pos_eq x]
    exact hpm
  · rw [card_neg_eq x]
    exact hnm
  · exact fun u w hu hw => c2 u w (hpos u hu) (hpos w hw)
  · exact fun u w hu hw => c1 u w (hneg u hu) (hneg w hw)
  · exact fun u hu => c3 u (hpos u hu)
  · exact fun u hu => c4 u (hneg u hu)
  · exact fun b b' hb hb' hne => cn_of_core hA D.hp D.hn c1 c5 (hneg b hb) (hneg b' hb') hne
  · exact fun p p' hp hp' hne => cn_of_core hA D.hn D.hp c2 c6 (hpos p hp) (hpos p' hp') hne

/-! ## Specialisation with numerals -/

/-- `t = 5` (srg(243, 22, 1, 2)): a `(-5)`-eigenvector of norm `22` has entries `0, ±1`, and
exactly `11` entries `1` and `11` entries `-1`. -/
theorem norm_eq_twenty_two_structure (hent : ∀ i j, A i j = 0 ∨ A i j = 1) (hsymm : A.IsSymm)
    (hdiag : ∀ i, A i i = 0)
    (hsq : A * A = (20 : ℤ) • (1 : Matrix V V ℤ) - A + (2 : ℤ) • Matrix.of (fun _ _ => (1 : ℤ)))
    {x : V → ℤ} (hx : A *ᵥ x = (-5 : ℤ) • x) (h22 : x ⬝ᵥ x = 22) :
    (∀ u, x u = -1 ∨ x u = 0 ∨ x u = 1) ∧
    (Finset.univ.filter fun u => x u = 1).card = 11 ∧
    (Finset.univ.filter fun u => x u = -1).card = 11 := by
  have hA : IsTarget 5 A := isTarget_of_eq (by norm_num) hent hsymm hdiag hsq
  have hx' : A *ᵥ x = (-((5 : ℕ) : ℤ)) • x := by rw [hx]; norm_num
  have hnorm : x ⬝ᵥ x = 2 + ((5 : ℕ) : ℤ) * (((5 : ℕ) : ℤ) - 1) := by rw [h22]; norm_num
  obtain ⟨h1, h2, h3, _⟩ := norm_eq_structure (by norm_num) (by norm_num) hA hx' hnorm
  refine ⟨h1, ?_, ?_⟩
  · have h : (((Finset.univ.filter fun u => x u = 1).card : ℕ) : ℤ) = 11 := by
      norm_num at h2
      linarith
    exact_mod_cast h
  · have h : (((Finset.univ.filter fun u => x u = -1).card : ℕ) : ℤ) = 11 := by
      norm_num at h3
      linarith
    exact_mod_cast h

end Conway99Gen

#print axioms Conway99Gen.sq_add_abs_lt
#print axioms Conway99Gen.four_mul_add_four_le_norm
#print axioms Conway99Gen.entries_of_norm_le
#print axioms Conway99Gen.norm_eq_structure
#print axioms Conway99Gen.norm_eq_twenty_two_structure
