import Mathlib
import ShortVector2

/-!
# The equality case of `twelve_le_norm_three` ("double triangular prism")

Same setting as `ShortVector2.lean`: `A` is the adjacency matrix of a putative srg(v, 14, 1, 2).

* `Conway99b.norm_eq_twelve_structure` : structure of the integer `3`-eigenvectors of squared
  norm exactly `12`: the entries are in `{-1, 0, 1}`, there are six `1`s and six `-1`s, there is
  no edge between the positive and the negative support, both supports induce cubic graphs, and
  every vertex of a support lies in exactly one triangle of that support.  (A cubic graph on `6`
  vertices in which every vertex lies in exactly one triangle is the triangular prism.)
-/

open Matrix Finset

namespace Conway99b

variable {V : Type*} [Fintype V] [DecidableEq V] {A : Matrix V V ℤ}

/-! ## Degrees -/

/-- Core of the equality case for the eigenvalue `3`: if `p - n` is a `3`-eigenvector and
`∑ p = 6`, then every vertex of the support of `p` has exactly `3` neighbours in the support of
`p` and none in the support of `n`. -/
theorem three_equality_core (hA : IsTarget A) {p n : V → ℤ} (D : Decomp A 3 p n)
    (hm : ∑ u, p u = 6) :
    (∀ u, p u = 1 → ∑ w, A u w * p w = 3) ∧ (∀ u w, p u = 1 → n w = 1 → A u w = 0) := by
  have hn0 : ∀ u, 0 ≤ n u := fun u => by rcases D.hn u with h | h <;> omega
  obtain ⟨d, hd⟩ : ∃ d : V → ℤ, ∀ u, d u = ∑ w, A u w * p w := ⟨_, fun _ => rfl⟩
  have hAn0 : ∀ u, 0 ≤ ∑ w, A u w * n w := fun u =>
    Finset.sum_nonneg fun w _ => mul_nonneg (entry_nonneg hA u w) (hn0 w)
  have hsplit : ∀ u, ∑ w, A u w * (p w - n w) = d u - ∑ w, A u w * n w := fun u => by
    rw [hd u, ← Finset.sum_sub_distrib]
    exact Finset.sum_congr rfl fun w _ => by ring
  -- for `p u = 1`: `d u = 3 + (A n) u`
  have hdn : ∀ u, p u = 1 → d u = 3 + ∑ w, A u w * n w := by
    intro u h
    have hnu : n u = 0 := by
      rcases D.hdisj u with h' | h'
      · rw [h] at h'; norm_num at h'
      · exact h'
    have h1 := D.heig u
    rw [hsplit u, h, hnu] at h1
    linarith
  have hd3le : ∀ u, p u = 1 → 3 ≤ d u := fun u h => by
    have := hdn u h
    have := hAn0 u
    linarith
  -- pointwise bound
  have key1 : ∀ u, 0 ≤ d u * d u - d u + p u * d u - 9 * p u := by
    intro u
    rcases D.hp u with h | h
    · rw [h]
      have := int_le_mul_self (d u)
      linarith
    · have h3 := hd3le u h
      rw [h]
      nlinarith
  -- the sums
  have hsumd : ∑ u, d u = 14 * ∑ w, p w := by
    rw [← sum_mulVec hA p]
    exact Finset.sum_congr rfl fun u _ => hd u
  have hsumdd : ∑ u, d u * d u
      = 12 * ∑ u, p u - ∑ u, p u * d u + 2 * (∑ w, p w) ^ 2 := by
    have h := sum_mulVec_mul_self hA p D.hp
    simp only [← hd] at h
    exact h
  have hexp : ∑ u, (d u * d u - d u + p u * d u - 9 * p u)
      = ∑ u, d u * d u - ∑ u, d u + ∑ u, p u * d u - 9 * ∑ u, p u := by
    rw [Finset.mul_sum, ← Finset.sum_sub_distrib, ← Finset.sum_add_distrib,
      ← Finset.sum_sub_distrib]
  have htot : ∑ u, (d u * d u - d u + p u * d u - 9 * p u) = 6 := by
    rw [hexp, hsumdd, hsumd, hm]
    ring
  -- `d u = 3` on the support of `p`
  have hd3 : ∀ u, p u = 1 → d u = 3 := by
    intro u h
    have h1 : d u * d u - d u + p u * d u - 9 * p u ≤ 6 := by
      rw [← htot]
      exact Finset.single_le_sum (f := fun u => d u * d u - d u + p u * d u - 9 * p u)
        (fun v _ => key1 v) (Finset.mem_univ u)
    rw [h] at h1
    have h3 := hd3le u h
    have h4 : d u ≤ 3 := by nlinarith
    omega
  refine ⟨fun u h => ?_, ?_⟩
  · rw [← hd u]
    exact hd3 u h
  · intro u w hu hw
    have h1 : ∑ w, A u w * n w = 0 := by
      have := hdn u hu
      have := hd3 u hu
      linarith
    have h2 := (Finset.sum_eq_zero_iff_of_nonneg fun w _ =>
      mul_nonneg (entry_nonneg hA u w) (hn0 w)).mp h1 w (Finset.mem_univ w)
    rw [hw, mul_one] at h2
    exact h2

/-! ## Triangles -/

omit [Fintype V] in
/-- A symmetric integer function with zero diagonal has even sum over `s × s`. -/
theorem even_sum_symm {f : V → V → ℤ} (hsymm : ∀ a b, f a b = f b a) (hdiag : ∀ a, f a a = 0)
    (s : Finset V) : Even (∑ a ∈ s, ∑ b ∈ s, f a b) := by
  induction s using Finset.induction_on with
  | empty => simp
  | insert c s hc ih =>
    have h : ∑ a ∈ s, ∑ b ∈ insert c s, f a b
        = ∑ a ∈ s, f c a + ∑ a ∈ s, ∑ b ∈ s, f a b := by
      rw [← Finset.sum_add_distrib]
      exact Finset.sum_congr rfl fun a _ => by rw [Finset.sum_insert hc, hsymm a c]
    rw [Finset.sum_insert hc, Finset.sum_insert hc, hdiag, zero_add, h, ← add_assoc]
    exact Even.add ⟨_, rfl⟩ ih

/-- If `p` is a 0/1 vector with `∑ p = 6` whose support induces a cubic graph, every vertex `u`
of the support lies in exactly one triangle of the support: there are exactly `2` ordered pairs
`(a, b)` of adjacent neighbours of `u` in the support. -/
theorem triangle_core (hA : IsTarget A) {p : V → ℤ} (hp : ∀ u, p u = 0 ∨ p u = 1)
    (hm : ∑ u, p u = 6) (hd : ∀ u, p u = 1 → ∑ w, A u w * p w = 3) {u : V} (hu : p u = 1) :
    ∑ a, ∑ b, A u a * A a b * A b u * (p a * p b) = 2 := by
  have hp0 : ∀ v, 0 ≤ p v := fun v => by rcases hp v with h | h <;> omega
  -- `c b` = number of neighbours of `u` in the support that are adjacent to `b`
  obtain ⟨c, hc⟩ : ∃ c : V → ℤ, ∀ b, c b = ∑ a, A u a * p a * A a b := ⟨_, fun _ => rfl⟩
  have hc0 : ∀ b, 0 ≤ c b := fun b => by
    rw [hc b]
    exact Finset.sum_nonneg fun a _ =>
      mul_nonneg (mul_nonneg (entry_nonneg hA u a) (hp0 a)) (entry_nonneg hA a b)
  have hcle : ∀ b, c b ≤ (if u = b then 12 else 0) - A u b + 2 := fun b => by
    rw [hc b, ← sq_apply hA u b]
    refine Finset.sum_le_sum fun a _ => ?_
    have h1 := mul_nonneg (entry_nonneg hA u a) (entry_nonneg hA a b)
    rcases hp a with h | h <;> rw [h] <;> linarith
  have hcu : c u = 3 := by
    rw [hc u, ← hd u hu]
    refine Finset.sum_congr rfl fun a _ => ?_
    rw [apply_comm hA a u, mul_right_comm, entry_mul_self hA]
  -- the number of paths `u ∼ a ∼ b` inside the support is `9`
  have hsum9 : ∑ b, p b * c b = 9 := by
    have h1 : ∑ b, p b * c b = ∑ a, A u a * p a * ∑ b, A a b * p b := by
      simp only [hc, Finset.mul_sum]
      rw [Finset.sum_comm]
      exact Finset.sum_congr rfl fun a _ => Finset.sum_congr rfl fun b _ => by ring
    have h2 : ∀ a, A u a * p a * ∑ b, A a b * p b = 3 * (A u a * p a) := fun a => by
      rcases hp a with h | h
      · rw [h]; ring
      · rw [hd a h, h]; ring
    have h3 : ∑ a, A u a * p a * ∑ b, A a b * p b = 3 * ∑ a, A u a * p a := by
      rw [Finset.mul_sum]
      exact Finset.sum_congr rfl fun a _ => h2 a
    rw [h1, h3, hd u hu]
    norm_num
  have hT : ∑ a, ∑ b, A u a * A a b * A b u * (p a * p b) = ∑ b, A b u * p b * c b := by
    rw [Finset.sum_comm]
    refine Finset.sum_congr rfl fun b _ => ?_
    rw [hc b, Finset.mul_sum]
    exact Finset.sum_congr rfl fun a _ => by ring
  -- lower bound: at most `7` of the `9` paths end at `u` or at a non-neighbour of `u`
  have key1 : ∀ b, p b * c b
      ≤ A b u * p b * c b + 2 * p b - 2 * (A u b * p b) + (if b = u then 1 else 0) := by
    intro b
    by_cases hbu : b = u
    · rw [hbu, ite_eq_left rfl, hcu, hu, hA.diag u]
      norm_num
    · have hub : ¬u = b := fun h => hbu h.symm
      have h1 := hcle b
      have h0 := hc0 b
      rw [ite_eq_right hub] at h1
      rw [ite_eq_right hbu, apply_comm hA b u]
      rcases hp b with h | h <;> rcases hA.entries u b with h' | h' <;> rw [h'] at h1 <;>
        rw [h, h'] <;> linarith
  have hite : ∑ b : V, (if b = u then (1 : ℤ) else 0) = 1 := by simp
  have hexp : ∑ b, (A b u * p b * c b + 2 * p b - 2 * (A u b * p b) + (if b = u then 1 else 0))
      = ∑ b, A b u * p b * c b + 2 * ∑ b, p b - 2 * ∑ b, A u b * p b + 1 := by
    rw [Finset.sum_add_distrib, Finset.sum_sub_distrib, Finset.sum_add_distrib, hite,
      Finset.mul_sum, Finset.mul_sum]
  have hlow : 2 ≤ ∑ b, A b u * p b * c b := by
    have h := Finset.sum_le_sum fun b (_ : b ∈ (Finset.univ : Finset V)) => key1 b
    rw [hexp, hsum9, hm, hd u hu] at h
    linarith
  -- upper bound: `u` and a neighbour `b` have only one common neighbour
  have key2 : ∀ b, A b u * p b * c b ≤ A u b * p b := by
    intro b
    have h1 := hcle b
    have h0 := hc0 b
    rw [apply_comm hA b u]
    rcases hA.entries u b with h' | h'
    · rw [h']; simp
    · have hub : ¬u = b := fun h => by
        rw [h, hA.diag b] at h'
        exact zero_ne_one h'
      rw [ite_eq_right hub, h'] at h1
      rw [h']
      rcases hp b with h | h <;> rw [h] <;> linarith
  have hupp : ∑ b, A b u * p b * c b ≤ 3 := by
    rw [← hd u hu]
    exact Finset.sum_le_sum fun b _ => key2 b
  -- parity
  have heven : Even (∑ a, ∑ b, A u a * A a b * A b u * (p a * p b)) := by
    refine even_sum_symm (f := fun a b => A u a * A a b * A b u * (p a * p b))
      (fun a b => ?_) (fun a => ?_) Finset.univ
    · rw [apply_comm hA u a, apply_comm hA a b, apply_comm hA b u]
      ring
    · rw [hA.diag a]
      ring
  obtain ⟨k, hk⟩ := heven
  rw [hT] at hk ⊢
  omega

/-! ## The structure theorem -/

/-- Structure of an integer `3`-eigenvector of squared norm exactly `12`:
(a) all entries are in `{-1, 0, 1}`; (b) exactly `6` entries are `1` and exactly `6` are `-1`;
(c) there is no edge between the positive and the negative support;
(d) both supports induce cubic graphs;
(e) every vertex of a support lies in exactly one triangle of that support (there are exactly
`2` ordered pairs `(a, b)` of adjacent neighbours inside the support).
So each support induces a triangular prism. -/
theorem norm_eq_twelve_structure (hA : IsTarget A) {x : V → ℤ}
    (hx : A *ᵥ x = (3 : ℤ) • x) (h12 : x ⬝ᵥ x = 12) :
    (∀ u, x u = -1 ∨ x u = 0 ∨ x u = 1) ∧
    (Finset.univ.filter fun u => x u = 1).card = 6 ∧
    (Finset.univ.filter fun u => x u = -1).card = 6 ∧
    -- no edges between the positive and the negative support
    (∀ u w, x u = 1 → x w = -1 → A u w = 0) ∧
    -- both supports induce cubic graphs
    (∀ u, x u = 1 → ∑ w, A u w * (if x w = 1 then 1 else 0) = 3) ∧
    (∀ u, x u = -1 → ∑ w, A u w * (if x w = -1 then 1 else 0) = 3) ∧
    -- every vertex of a support lies in exactly one triangle of that support
    -- (2 ordered pairs (a, b) of adjacent neighbours inside the support)
    (∀ u, x u = 1 → ∑ a, ∑ b, A u a * A a b * A b u *
        ((if x a = 1 then 1 else 0) * (if x b = 1 then 1 else 0)) = 2) ∧
    (∀ u, x u = -1 → ∑ a, ∑ b, A u a * A a b * A b u *
        ((if x a = -1 then 1 else 0) * (if x b = -1 then 1 else 0)) = 2) := by
  have hcase := entries_small (sq_add_seven_abs_le_three hA hx) (by rw [h12]; norm_num)
  have D := decomp_of_small hA hx (by norm_num) hcase
  have hdot := dot_eq_of_small hcase
  have hsum := D.hsum
  have hp6 : ∑ u, posInd x u = 6 := by linarith
  have hn6 : ∑ u, negInd x u = 6 := by linarith
  obtain ⟨c1, c2⟩ := three_equality_core hA D hp6
  obtain ⟨c3, _⟩ := three_equality_core hA D.swap hn6
  have hpos : ∀ u, x u = 1 → posInd x u = 1 := fun u h => by simp [posInd, h]
  have hneg : ∀ u, x u = -1 → negInd x u = 1 := fun u h => by simp [negInd, h]
  refine ⟨hcase, ?_, ?_, ?_, ?_, ?_, ?_, ?_⟩
  · have h := card_pos_eq x
    rw [hp6] at h
    exact_mod_cast h
  · have h := card_neg_eq x
    rw [hn6] at h
    exact_mod_cast h
  · exact fun u w hu hw => c2 u w (hpos u hu) (hneg w hw)
  · exact fun u hu => c1 u (hpos u hu)
  · exact fun u hu => c3 u (hneg u hu)
  · exact fun u hu => triangle_core hA D.hp hp6 c1 (hpos u hu)
  · exact fun u hu => triangle_core hA D.hn hn6 c3 (hneg u hu)

end Conway99b

#print axioms Conway99b.three_equality_core
#print axioms Conway99b.triangle_core
#print axioms Conway99b.norm_eq_twelve_structure
