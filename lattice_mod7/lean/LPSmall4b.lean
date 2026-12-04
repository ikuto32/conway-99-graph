import Mathlib
import ShortVector
import LPDefs
import LPSmall4a

/-!
# Layer 4 of the signed vectors, part (b): ordered 4-tuples by adjacency pattern

`m A true = A` (adjacent), `m A false` = "distinct and not adjacent".  For six Boolean labels
`x1 … x6` of the pairs `ab, ac, ad, bc, bd, cd`,

  `W A x1 … x6 = ∑ a b c d, m x1 a b * m x2 a c * m x3 a d * m x4 b c * m x5 b d * m x6 c d`

is the number of ordered 4-tuples of pairwise distinct vertices with that adjacency pattern.
The basic identity is `flip6`: summing over the label of the pair `cd` leaves a sum that can be
evaluated with `A² = 12 I - A + 2 J` (two vertices of degree two are eliminated).  By symmetry
the same holds for every pair (`flip1 … flip5`), and all 64 numbers follow from `W_K4 = 0`.
-/

open Finset

namespace Conway99LP.L4

open Conway99

variable {V : Type*} [Fintype V] [DecidableEq V] {A : Matrix V V ℤ}

/-- "Distinct and not adjacent". -/
def nA (A : Matrix V V ℤ) (u v : V) : ℤ := if u = v then 0 else 1 - A u v

/-- `m A true = A`, `m A false = nA A`. -/
def m (A : Matrix V V ℤ) (x : Bool) (u v : V) : ℤ := if x then A u v else nA A u v

omit [Fintype V] in
theorem m_true (u v : V) : m A true u v = A u v := rfl

omit [Fintype V] in
theorem m_false (u v : V) : m A false u v = nA A u v := rfl

theorem nA_eq (hA : IsTarget A) (u v : V) :
    nA A u v = 1 - A u v - if u = v then 1 else 0 := by
  unfold nA
  by_cases h : u = v
  · subst h
    simp [hA.diag]
  · simp [h]

theorem m_symm (hA : IsTarget A) (x : Bool) (u v : V) : m A x u v = m A x v u := by
  cases x
  · simp only [m, nA, Bool.false_eq_true, ite_false]
    by_cases h : u = v
    · subst h; rfl
    · rw [ite_eq_right h, ite_eq_right (Ne.symm h), apply_comm hA u v]
  · simp only [m, ite_true]
    exact apply_comm hA u v

theorem m_self (hA : IsTarget A) (x : Bool) (u : V) : m A x u u = 0 := by
  cases x
  · simp [m, nA]
  · simp [m, hA.diag]

/-- The values of `m`. -/
theorem m_cases (hA : IsTarget A) (x : Bool) (u v : V) :
    m A x u v = 0 ∨ (m A x u v = 1 ∧ u ≠ v ∧ A u v = if x then 1 else 0) := by
  by_cases h : u = v
  · left; subst h; exact m_self hA x u
  · cases x
    · simp only [m, nA, Bool.false_eq_true, ite_false, ite_eq_right h]
      rcases hA.entries u v with h1 | h1
      · right; rw [h1]; exact ⟨by norm_num, h, rfl⟩
      · left; rw [h1]; rfl
    · simp only [m, ite_true]
      rcases hA.entries u v with h1 | h1
      · left; exact h1
      · right; exact ⟨h1, h, h1⟩

theorem m_nonneg (hA : IsTarget A) (x : Bool) (u v : V) : 0 ≤ m A x u v := by
  rcases m_cases hA x u v with h | ⟨h, -⟩ <;> omega

theorem m_add (hA : IsTarget A) (u v : V) :
    m A true u v + m A false u v = 1 - if u = v then 1 else 0 := by
  rw [m_true, m_false, nA_eq hA]
  ring

/-- Two labels on the same pair. -/
theorem m_mul_m (hA : IsTarget A) (x y : Bool) (u v : V) :
    m A x u v * m A y u v = if x = y then m A x u v else 0 := by
  by_cases hxy : x = y
  · subst hxy
    rw [ite_eq_left rfl]
    rcases m_cases hA x u v with h | ⟨h, -⟩ <;> rw [h] <;> norm_num
  · rw [ite_eq_right hxy]
    rcases m_cases hA x u v with h | ⟨-, -, hx⟩
    · rw [h, zero_mul]
    · rcases m_cases hA y u v with h | ⟨-, -, hy⟩
      · rw [h, mul_zero]
      · exfalso
        rw [hx] at hy
        cases x <;> cases y <;> simp at hy hxy

/-! ## Products of two of the matrices -/

/-- The number of common "neighbours" of the two ends of a pair of type `z`,
for the relations `x` and `y`. -/
def pv (x y z : Bool) : ℤ :=
  if x then (if y then (if z then 1 else 2) else 12)
  else (if y then 12 else (if z then 72 else 71))

/-- The number of ordered pairs of type `z`. -/
def tot (z : Bool) : ℤ := if z then 1386 else 8316

theorem sum_AA (hA : IsTarget A) (a b : V) :
    ∑ c, A a c * A b c = (if a = b then 12 else 0) - A a b + 2 := by
  rw [← sq_apply hA a b]
  exact Finset.sum_congr rfl fun c _ => by rw [apply_comm hA b c]

theorem sum_AN (hA : IsTarget A) (a b : V) :
    ∑ c, A a c * nA A b c = 12 - if a = b then 12 else 0 := by
  have h : ∀ c, A a c * nA A b c = A a c - A a c * A b c - if b = c then A a c else 0 := by
    intro c
    rw [nA_eq hA]
    by_cases h : b = c <;> simp [h]
    ring
  rw [Finset.sum_congr rfl fun c _ => h c, Finset.sum_sub_distrib, Finset.sum_sub_distrib,
    row_sum hA, sum_AA hA, Finset.sum_ite_eq, ite_eq_left (Finset.mem_univ b)]
  ring

theorem sum_NA (hA : IsTarget A) (a b : V) :
    ∑ c, nA A a c * A b c = 12 - if a = b then 12 else 0 := by
  have h := sum_AN hA b a
  rw [show (∑ c, nA A a c * A b c) = ∑ c, A b c * nA A a c from
    Finset.sum_congr rfl fun c _ => mul_comm _ _, h]
  by_cases hab : a = b
  · rw [ite_eq_left hab, ite_eq_left hab.symm]
  · rw [ite_eq_right hab, ite_eq_right (Ne.symm hab)]

theorem sum_nA (hA : IsTarget A) (hcard : Fintype.card V = 99) (a : V) :
    ∑ c, nA A a c = 84 := by
  have h : ∀ c, nA A a c = 1 - A a c - if a = c then 1 else 0 := fun c => nA_eq hA a c
  rw [Finset.sum_congr rfl fun c _ => h c, Finset.sum_sub_distrib, Finset.sum_sub_distrib,
    row_sum hA, Finset.sum_ite_eq, ite_eq_left (Finset.mem_univ a), Finset.sum_const,
    Finset.card_univ, hcard]
  norm_num

theorem sum_NN (hA : IsTarget A) (hcard : Fintype.card V = 99) (a b : V) :
    ∑ c, nA A a c * nA A b c = 71 + (if a = b then 13 else 0) + A a b := by
  have h : ∀ c, nA A a c * nA A b c =
      nA A a c - nA A a c * A b c - if b = c then nA A a c else 0 := by
    intro c
    rw [nA_eq hA b c]
    by_cases h : b = c <;> simp [h]
    ring
  rw [Finset.sum_congr rfl fun c _ => h c, Finset.sum_sub_distrib, Finset.sum_sub_distrib,
    sum_nA hA hcard, sum_NA hA, Finset.sum_ite_eq, ite_eq_left (Finset.mem_univ b), nA_eq hA a b]
  by_cases hab : a = b
  · subst hab
    simp [hA.diag]
  · simp [hab]
    ring

/-- The key evaluation: a path `a - c - b` closed by a pair `a b` of type `z`. -/
theorem m_mul_sum (hA : IsTarget A) (hcard : Fintype.card V = 99) (x y z : Bool) (a b : V) :
    m A z a b * ∑ c, m A x a c * m A y b c = pv x y z * m A z a b := by
  rcases m_cases hA z a b with h | ⟨h, hab, hz⟩
  · rw [h, zero_mul, mul_zero]
  · rw [h, one_mul, mul_one]
    cases x <;> cases y
    · simp only [m_false]
      rw [sum_NN hA hcard, hz, ite_eq_right hab]
      cases z <;> simp [pv]
    · simp only [m_false, m_true]
      rw [sum_NA hA, ite_eq_right hab]
      simp [pv]
    · simp only [m_false, m_true]
      rw [sum_AN hA, ite_eq_right hab]
      simp [pv]
    · simp only [m_true]
      rw [sum_AA hA, hz, ite_eq_right hab]
      cases z <;> simp [pv]

theorem sum_m (hA : IsTarget A) (hcard : Fintype.card V = 99) (z : Bool) :
    ∑ a, ∑ b, m A z a b = tot z := by
  cases z
  · simp only [m_false, sum_nA hA hcard, Finset.sum_const, Finset.card_univ, hcard, tot]
    norm_num
  · simp only [m_true, row_sum hA, Finset.sum_const, Finset.card_univ, hcard, tot]
    norm_num

/-! ## The pattern counts -/

/-- The number of ordered 4-tuples `(a, b, c, d)` of pairwise distinct vertices with adjacency
pattern `x1 … x6` on the pairs `ab, ac, ad, bc, bd, cd`. -/
def W (A : Matrix V V ℤ) (x1 x2 x3 x4 x5 x6 : Bool) : ℤ :=
  ∑ a, ∑ b, ∑ c, ∑ d,
    m A x1 a b * m A x2 a c * m A x3 a d * m A x4 b c * m A x5 b d * m A x6 c d

theorem W_nonneg (hA : IsTarget A) (x1 x2 x3 x4 x5 x6 : Bool) : 0 ≤ W A x1 x2 x3 x4 x5 x6 := by
  refine Finset.sum_nonneg fun a _ => Finset.sum_nonneg fun b _ => Finset.sum_nonneg fun c _ =>
    Finset.sum_nonneg fun d _ => ?_
  have h1 := m_nonneg hA x1 a b
  have h2 := m_nonneg hA x2 a c
  have h3 := m_nonneg hA x3 a d
  have h4 := m_nonneg hA x4 b c
  have h5 := m_nonneg hA x5 b d
  have h6 := m_nonneg hA x6 c d
  positivity

/-- Exchanging `c` and `d`. -/
theorem W_swapCD (hA : IsTarget A) (x1 x2 x3 x4 x5 x6 : Bool) :
    W A x1 x2 x3 x4 x5 x6 = W A x1 x3 x2 x5 x4 x6 := by
  unfold W
  refine Finset.sum_congr rfl fun a _ => Finset.sum_congr rfl fun b _ => ?_
  rw [Finset.sum_comm]
  refine Finset.sum_congr rfl fun c _ => Finset.sum_congr rfl fun d _ => ?_
  rw [m_symm hA x6 d c]
  ring

/-- Exchanging `b` and `c`. -/
theorem W_swapBC (hA : IsTarget A) (x1 x2 x3 x4 x5 x6 : Bool) :
    W A x1 x2 x3 x4 x5 x6 = W A x2 x1 x3 x4 x6 x5 := by
  unfold W
  refine Finset.sum_congr rfl fun a _ => ?_
  rw [Finset.sum_comm]
  refine Finset.sum_congr rfl fun b _ => Finset.sum_congr rfl fun c _ =>
    Finset.sum_congr rfl fun d _ => ?_
  rw [m_symm hA x4 c b]
  ring

/-- Exchanging `a` and `b`. -/
theorem W_swapAB (hA : IsTarget A) (x1 x2 x3 x4 x5 x6 : Bool) :
    W A x1 x2 x3 x4 x5 x6 = W A x1 x4 x5 x2 x3 x6 := by
  unfold W
  rw [Finset.sum_comm]
  refine Finset.sum_congr rfl fun a _ => Finset.sum_congr rfl fun b _ =>
    Finset.sum_congr rfl fun c _ => Finset.sum_congr rfl fun d _ => ?_
  rw [m_symm hA x1 b a]
  ring

/-- The value of `W … true + W … false` (label of the pair `cd` summed out). -/
def R (x1 x2 x3 x4 x5 : Bool) : ℤ :=
  tot x1 * pv x2 x4 x1 * pv x3 x5 x1 - if x2 = x3 ∧ x4 = x5 then tot x1 * pv x2 x4 x1 else 0

/-- The sum without any condition on the pair `cd`. -/
theorem sum_free (hA : IsTarget A) (hcard : Fintype.card V = 99) (x1 x2 x3 x4 x5 : Bool) :
    ∑ a, ∑ b, ∑ c, ∑ d, m A x1 a b * m A x2 a c * m A x3 a d * m A x4 b c * m A x5 b d =
      tot x1 * pv x2 x4 x1 * pv x3 x5 x1 := by
  have h : ∀ a b, ∑ c, ∑ d, m A x1 a b * m A x2 a c * m A x3 a d * m A x4 b c * m A x5 b d =
      pv x2 x4 x1 * pv x3 x5 x1 * m A x1 a b := by
    intro a b
    have e : ∀ c, ∑ d, m A x1 a b * m A x2 a c * m A x3 a d * m A x4 b c * m A x5 b d =
        (m A x2 a c * m A x4 b c) * (m A x1 a b * ∑ d, m A x3 a d * m A x5 b d) := by
      intro c
      rw [Finset.mul_sum, Finset.mul_sum]
      exact Finset.sum_congr rfl fun d _ => by ring
    rw [Finset.sum_congr rfl fun c _ => e c, ← Finset.sum_mul, m_mul_sum hA hcard,
      mul_comm, mul_assoc, m_mul_sum hA hcard]
    ring
  rw [Finset.sum_congr rfl fun a _ => Finset.sum_congr rfl fun b _ => h a b]
  simp only [← Finset.mul_sum]
  rw [sum_m hA hcard]
  ring

/-- The sum with `c = d`. -/
theorem sum_diag (hA : IsTarget A) (hcard : Fintype.card V = 99) (x1 x2 x3 x4 x5 : Bool) :
    ∑ a, ∑ b, ∑ c, m A x1 a b * m A x2 a c * m A x3 a c * m A x4 b c * m A x5 b c =
      if x2 = x3 ∧ x4 = x5 then tot x1 * pv x2 x4 x1 else 0 := by
  have e : ∀ a b c, m A x1 a b * m A x2 a c * m A x3 a c * m A x4 b c * m A x5 b c =
      m A x1 a b * ((if x2 = x3 then m A x2 a c else 0) * (if x4 = x5 then m A x4 b c else 0)) := by
    intro a b c
    rw [← m_mul_m hA, ← m_mul_m hA]
    ring
  rw [Finset.sum_congr rfl fun a _ => Finset.sum_congr rfl fun b _ =>
    Finset.sum_congr rfl fun c _ => e a b c]
  by_cases h23 : x2 = x3
  · by_cases h45 : x4 = x5
    · simp only [h23, h45, and_self, ite_true]
      simp only [← Finset.mul_sum, m_mul_sum hA hcard]
      rw [sum_m hA hcard]
      ring
    · simp [h45]
  · simp [h23]

/-- The basic identity: summing over the label of the pair `cd`. -/
theorem flip6 (hA : IsTarget A) (hcard : Fintype.card V = 99) (x1 x2 x3 x4 x5 : Bool) :
    W A x1 x2 x3 x4 x5 true + W A x1 x2 x3 x4 x5 false = R x1 x2 x3 x4 x5 := by
  unfold W R
  rw [← sum_free hA hcard, ← sum_diag hA hcard]
  simp only [← Finset.sum_add_distrib, ← Finset.sum_sub_distrib]
  refine Finset.sum_congr rfl fun a _ => Finset.sum_congr rfl fun b _ =>
    Finset.sum_congr rfl fun c _ => ?_
  have e : ∀ d, m A x1 a b * m A x2 a c * m A x3 a d * m A x4 b c * m A x5 b d * m A true c d +
      m A x1 a b * m A x2 a c * m A x3 a d * m A x4 b c * m A x5 b d * m A false c d =
      m A x1 a b * m A x2 a c * m A x3 a d * m A x4 b c * m A x5 b d -
        if c = d then m A x1 a b * m A x2 a c * m A x3 a d * m A x4 b c * m A x5 b d else 0 := by
    intro d
    rw [← mul_add, m_add hA]
    by_cases h : c = d <;> simp [h]
  rw [Finset.sum_congr rfl fun d _ => e d, Finset.sum_sub_distrib, Finset.sum_ite_eq,
    ite_eq_left (Finset.mem_univ c)]

theorem flip5 (hA : IsTarget A) (hcard : Fintype.card V = 99) (x1 x2 x3 x4 x6 : Bool) :
    W A x1 x2 x3 x4 true x6 + W A x1 x2 x3 x4 false x6 = R x2 x1 x3 x4 x6 := by
  rw [W_swapBC hA x1 x2 x3 x4 true x6, W_swapBC hA x1 x2 x3 x4 false x6]
  exact flip6 hA hcard _ _ _ _ _

theorem flip4 (hA : IsTarget A) (hcard : Fintype.card V = 99) (x1 x2 x3 x5 x6 : Bool) :
    W A x1 x2 x3 true x5 x6 + W A x1 x2 x3 false x5 x6 = R x3 x1 x2 x5 x6 := by
  rw [W_swapCD hA x1 x2 x3 true x5 x6, W_swapCD hA x1 x2 x3 false x5 x6]
  exact flip5 hA hcard _ _ _ _ _

theorem flip3 (hA : IsTarget A) (hcard : Fintype.card V = 99) (x1 x2 x4 x5 x6 : Bool) :
    W A x1 x2 true x4 x5 x6 + W A x1 x2 false x4 x5 x6 = R x4 x1 x5 x2 x6 := by
  rw [W_swapAB hA x1 x2 true x4 x5 x6, W_swapAB hA x1 x2 false x4 x5 x6]
  exact flip5 hA hcard _ _ _ _ _

theorem flip2 (hA : IsTarget A) (hcard : Fintype.card V = 99) (x1 x3 x4 x5 x6 : Bool) :
    W A x1 true x3 x4 x5 x6 + W A x1 false x3 x4 x5 x6 = R x5 x1 x4 x3 x6 := by
  rw [W_swapCD hA x1 true x3 x4 x5 x6, W_swapCD hA x1 false x3 x4 x5 x6]
  exact flip3 hA hcard _ _ _ _ _

theorem flip1 (hA : IsTarget A) (hcard : Fintype.card V = 99) (x2 x3 x4 x5 x6 : Bool) :
    W A true x2 x3 x4 x5 x6 + W A false x2 x3 x4 x5 x6 = R x6 x2 x4 x3 x5 := by
  rw [W_swapBC hA true x2 x3 x4 x5 x6, W_swapBC hA false x2 x3 x4 x5 x6]
  exact flip2 hA hcard _ _ _ _ _

/-- No `K4` (and no diamond): the starting point. -/
theorem W_K4 (hA : IsTarget A) (hcard : Fintype.card V = 99) :
    W A true true true true true true = 0 := by
  have h := flip6 hA hcard true true true true true
  have h1 := W_nonneg hA true true true true true true
  have h2 := W_nonneg hA true true true true true false
  have hR : R true true true true true = 0 := by decide
  rw [hR] at h
  linarith

/-! ## From tuples to patterns -/

/-- `1` for `true`, `0` for `false`. -/
def iota (x : Bool) : ℤ := if x then 1 else 0

theorem iota_decide (hA : IsTarget A) (u v : V) : iota (decide (A u v = 1)) = A u v := by
  rcases hA.entries u v with h | h <;> simp [iota, h]

/-- Decomposition of one pair according to its label. -/
theorem sum_m_mul (hA : IsTarget A) (K : Bool → ℝ) (u v : V) :
    ∑ x, (m A x u v : ℝ) * K x = dd u v * K (decide (A u v = 1)) := by
  rw [Fintype.sum_bool, m_true, m_false]
  by_cases h : u = v
  · subst h
    simp [nA, dd, hA.diag]
  · rcases hA.entries u v with h1 | h1 <;> simp [nA, dd, h, h1]

/-- Decomposition of an ordered 4-tuple according to its pattern. -/
theorem pattern_pointwise (hA : IsTarget A) (K : Bool → Bool → Bool → Bool → Bool → Bool → ℝ)
    (a b c d : V) :
    ∑ x1, ∑ x2, ∑ x3, ∑ x4, ∑ x5, ∑ x6,
      ((m A x1 a b * m A x2 a c * m A x3 a d * m A x4 b c * m A x5 b d * m A x6 c d : ℤ) : ℝ) *
        K x1 x2 x3 x4 x5 x6 =
      ddp a b c d * K (decide (A a b = 1)) (decide (A a c = 1)) (decide (A a d = 1))
        (decide (A b c = 1)) (decide (A b d = 1)) (decide (A c d = 1)) := by
  simp only [Int.cast_mul, mul_assoc, ← Finset.mul_sum, sum_m_mul hA]
  unfold ddp
  ring

end Conway99LP.L4
