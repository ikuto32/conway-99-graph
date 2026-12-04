import Mathlib
import ShortVector
import LPDefs
import LPSmall4a
import LPSmall4b
import LPSmall4c
import LPSmall5a

/-!
# Layer 5 of the signed vectors, part (b): ordered 5-tuples by adjacency pattern

For ten Boolean labels `x1 … x10` of the pairs `ab, ac, ad, ae, bc, bd, be, cd, ce, de`,
`W5 A x1 … x10` is the number of ordered 5-tuples of pairwise distinct vertices with that
adjacency pattern (`true` = adjacent; notation `m`, `nA` of `LPSmall4b`).

The basic identity is `flip10`: `W5 … true + W5 … false = R5 …` (label of the pair `de` summed
out).  Without the condition on `de` the sum over `d` and the sum over `e` separate: for a triple
`(a, b, c)` of pattern `p` the number `N3 y a b c` of vertices `d` with prescribed relations `y`
to `a, b, c` is `al p y + be y * t3 a b c` (`N3_val`), where `t3 a b c` is the number of common
neighbours of `a, b, c`; and `t3 a b c ∈ {0, 1}` for distinct `a, b, c` (`t3_mul_self`), because
two distinct vertices have at most two common neighbours.  So the product of the two sums is
again affine in `t3`, and `∑ T3 p * t3` is a 4-tuple count (`W4val`).  The term `d = e` is a
4-tuple count as well.
-/

open Finset

namespace Conway99LP.L5

open Conway99 Conway99LP.L4

variable {V : Type*} [Fintype V] [DecidableEq V] {A : Matrix V V ℤ}

/-! ## The 4-tuple counts as a function -/

/-- The values of `L4.W` (see `LPSmall4c`). -/
def W4val : Bool → Bool → Bool → Bool → Bool → Bool → ℤ
  | true, true, true, true, true, true => 0
  | true, true, true, true, true, false => 0
  | true, true, true, true, false, true => 0
  | true, true, true, true, false, false => 16632
  | true, true, true, false, true, true => 0
  | true, true, true, false, true, false => 16632
  | true, true, true, false, false, true => 16632
  | true, true, true, false, false, false => 166320
  | true, true, false, true, true, true => 0
  | true, true, false, true, true, false => 16632
  | true, true, false, true, false, true => 16632
  | true, true, false, true, false, false => 83160
  | true, true, false, false, true, true => 16632
  | true, true, false, false, true, false => 182952
  | true, true, false, false, false, true => 182952
  | true, true, false, false, false, false => 1014552
  | true, false, true, true, true, true => 0
  | true, false, true, true, true, false => 16632
  | true, false, true, true, false, true => 16632
  | true, false, true, true, false, false => 182952
  | true, false, true, false, true, true => 16632
  | true, false, true, false, true, false => 83160
  | true, false, true, false, false, true => 182952
  | true, false, true, false, false, false => 1014552
  | true, false, false, true, true, true => 16632
  | true, false, false, true, true, false => 166320
  | true, false, false, true, false, true => 182952
  | true, false, false, true, false, false => 1014552
  | true, false, false, false, true, true => 182952
  | true, false, false, false, true, false => 1014552
  | true, false, false, false, false, true => 1014552
  | true, false, false, false, false, false => 6070680
  | false, true, true, true, true, true => 0
  | false, true, true, true, true, false => 16632
  | false, true, true, true, false, true => 16632
  | false, true, true, true, false, false => 182952
  | false, true, true, false, true, true => 16632
  | false, true, true, false, true, false => 182952
  | false, true, true, false, false, true => 83160
  | false, true, true, false, false, false => 1014552
  | false, true, false, true, true, true => 16632
  | false, true, false, true, true, false => 182952
  | false, true, false, true, false, true => 166320
  | false, true, false, true, false, false => 1014552
  | false, true, false, false, true, true => 182952
  | false, true, false, false, true, false => 1014552
  | false, true, false, false, false, true => 1014552
  | false, true, false, false, false, false => 6070680
  | false, false, true, true, true, true => 16632
  | false, false, true, true, true, false => 182952
  | false, false, true, true, false, true => 182952
  | false, false, true, true, false, false => 1014552
  | false, false, true, false, true, true => 166320
  | false, false, true, false, true, false => 1014552
  | false, false, true, false, false, true => 1014552
  | false, false, true, false, false, false => 6070680
  | false, false, false, true, true, true => 83160
  | false, false, false, true, true, false => 1014552
  | false, false, false, true, false, true => 1014552
  | false, false, false, true, false, false => 6070680
  | false, false, false, false, true, true => 1014552
  | false, false, false, false, true, false => 6070680
  | false, false, false, false, false, true => 6070680
  | false, false, false, false, false, false => 35259840

theorem W_eq_W4val (hA : IsTarget A) (hcard : Fintype.card V = 99) :
    ∀ x1 x2 x3 x4 x5 x6 : Bool, W A x1 x2 x3 x4 x5 x6 = W4val x1 x2 x3 x4 x5 x6
  | true, true, true, true, true, true => W_tttttt hA hcard
  | true, true, true, true, true, false => W_tttttf hA hcard
  | true, true, true, true, false, true => W_ttttft hA hcard
  | true, true, true, true, false, false => W_ttttff hA hcard
  | true, true, true, false, true, true => W_tttftt hA hcard
  | true, true, true, false, true, false => W_tttftf hA hcard
  | true, true, true, false, false, true => W_tttfft hA hcard
  | true, true, true, false, false, false => W_tttfff hA hcard
  | true, true, false, true, true, true => W_ttfttt hA hcard
  | true, true, false, true, true, false => W_ttfttf hA hcard
  | true, true, false, true, false, true => W_ttftft hA hcard
  | true, true, false, true, false, false => W_ttftff hA hcard
  | true, true, false, false, true, true => W_ttfftt hA hcard
  | true, true, false, false, true, false => W_ttfftf hA hcard
  | true, true, false, false, false, true => W_ttffft hA hcard
  | true, true, false, false, false, false => W_ttffff hA hcard
  | true, false, true, true, true, true => W_tftttt hA hcard
  | true, false, true, true, true, false => W_tftttf hA hcard
  | true, false, true, true, false, true => W_tfttft hA hcard
  | true, false, true, true, false, false => W_tfttff hA hcard
  | true, false, true, false, true, true => W_tftftt hA hcard
  | true, false, true, false, true, false => W_tftftf hA hcard
  | true, false, true, false, false, true => W_tftfft hA hcard
  | true, false, true, false, false, false => W_tftfff hA hcard
  | true, false, false, true, true, true => W_tffttt hA hcard
  | true, false, false, true, true, false => W_tffttf hA hcard
  | true, false, false, true, false, true => W_tfftft hA hcard
  | true, false, false, true, false, false => W_tfftff hA hcard
  | true, false, false, false, true, true => W_tffftt hA hcard
  | true, false, false, false, true, false => W_tffftf hA hcard
  | true, false, false, false, false, true => W_tfffft hA hcard
  | true, false, false, false, false, false => W_tfffff hA hcard
  | false, true, true, true, true, true => W_fttttt hA hcard
  | false, true, true, true, true, false => W_fttttf hA hcard
  | false, true, true, true, false, true => W_ftttft hA hcard
  | false, true, true, true, false, false => W_ftttff hA hcard
  | false, true, true, false, true, true => W_fttftt hA hcard
  | false, true, true, false, true, false => W_fttftf hA hcard
  | false, true, true, false, false, true => W_fttfft hA hcard
  | false, true, true, false, false, false => W_fttfff hA hcard
  | false, true, false, true, true, true => W_ftfttt hA hcard
  | false, true, false, true, true, false => W_ftfttf hA hcard
  | false, true, false, true, false, true => W_ftftft hA hcard
  | false, true, false, true, false, false => W_ftftff hA hcard
  | false, true, false, false, true, true => W_ftfftt hA hcard
  | false, true, false, false, true, false => W_ftfftf hA hcard
  | false, true, false, false, false, true => W_ftffft hA hcard
  | false, true, false, false, false, false => W_ftffff hA hcard
  | false, false, true, true, true, true => W_fftttt hA hcard
  | false, false, true, true, true, false => W_fftttf hA hcard
  | false, false, true, true, false, true => W_ffttft hA hcard
  | false, false, true, true, false, false => W_ffttff hA hcard
  | false, false, true, false, true, true => W_fftftt hA hcard
  | false, false, true, false, true, false => W_fftftf hA hcard
  | false, false, true, false, false, true => W_fftfft hA hcard
  | false, false, true, false, false, false => W_fftfff hA hcard
  | false, false, false, true, true, true => W_fffttt hA hcard
  | false, false, false, true, true, false => W_fffttf hA hcard
  | false, false, false, true, false, true => W_ffftft hA hcard
  | false, false, false, true, false, false => W_ffftff hA hcard
  | false, false, false, false, true, true => W_fffftt hA hcard
  | false, false, false, false, true, false => W_fffftf hA hcard
  | false, false, false, false, false, true => W_ffffft hA hcard
  | false, false, false, false, false, false => W_ffffff hA hcard

/-! ## Triples -/

/-- The number of common neighbours of three vertices. -/
def t3 (A : Matrix V V ℤ) (a b c : V) : ℤ := ∑ d, A a d * A b d * A c d

/-- The number of vertices with prescribed relations to three vertices. -/
def N3 (A : Matrix V V ℤ) (y1 y2 y3 : Bool) (a b c : V) : ℤ :=
  ∑ d, m A y1 a d * m A y2 b d * m A y3 c d

theorem N3_ttt (a b c : V) : N3 A true true true a b c = t3 A a b c := rfl

/-- If the pair `u v` has type `p`, it does not have the other type. -/
theorem m_of_one (hA : IsTarget A) {p : Bool} {u v : V} (h : m A p u v = 1) (y : Bool) :
    m A y u v = if y = p then 1 else 0 := by
  have h1 := m_mul_m hA y p u v
  rw [h, mul_one] at h1
  by_cases hy : y = p
  · subst hy
    rw [ite_eq_left rfl]
    exact h
  · rw [ite_eq_right hy] at h1 ⊢
    exact h1

theorem ne_of_m_one (hA : IsTarget A) {p : Bool} {u v : V} (h : m A p u v = 1) : u ≠ v := by
  rintro rfl
  rw [m_self hA] at h
  exact absurd h (by decide)

/-- The two-point sums along a pair of known type. -/
theorem sum_m_m (hA : IsTarget A) (hcard : Fintype.card V = 99) {p : Bool} {u v : V}
    (h : m A p u v = 1) (x y : Bool) : ∑ d, m A x u d * m A y v d = pv x y p := by
  have h1 := m_mul_sum hA hcard x y p u v
  rw [h, one_mul, mul_one] at h1
  exact h1

/-- Summing out the third relation. -/
theorem N3_flip3 (hA : IsTarget A) (y1 y2 : Bool) (a b c : V) :
    N3 A y1 y2 true a b c + N3 A y1 y2 false a b c =
      ∑ d, m A y1 a d * m A y2 b d - m A y1 a c * m A y2 b c := by
  unfold N3
  rw [← Finset.sum_add_distrib]
  have e : ∀ d, m A y1 a d * m A y2 b d * m A true c d + m A y1 a d * m A y2 b d * m A false c d =
      m A y1 a d * m A y2 b d - if c = d then m A y1 a d * m A y2 b d else 0 := by
    intro d
    rw [← mul_add, m_add hA]
    by_cases h : c = d <;> simp [h]
  rw [Finset.sum_congr rfl fun d _ => e d, Finset.sum_sub_distrib, Finset.sum_ite_eq,
    ite_eq_left (Finset.mem_univ c)]

/-- Summing out the second relation. -/
theorem N3_flip2 (hA : IsTarget A) (y1 y3 : Bool) (a b c : V) :
    N3 A y1 true y3 a b c + N3 A y1 false y3 a b c =
      ∑ d, m A y1 a d * m A y3 c d - m A y1 a b * m A y3 c b := by
  have h := N3_flip3 hA y1 y3 a c b
  rw [← h]
  unfold N3
  rw [← Finset.sum_add_distrib, ← Finset.sum_add_distrib]
  exact Finset.sum_congr rfl fun d _ => by ring

/-- Summing out the first relation. -/
theorem N3_flip1 (hA : IsTarget A) (y2 y3 : Bool) (a b c : V) :
    N3 A true y2 y3 a b c + N3 A false y2 y3 a b c =
      ∑ d, m A y2 b d * m A y3 c d - m A y2 b a * m A y3 c a := by
  have h := N3_flip3 hA y2 y3 b c a
  rw [← h]
  unfold N3
  rw [← Finset.sum_add_distrib, ← Finset.sum_add_distrib]
  exact Finset.sum_congr rfl fun d _ => by ring

/-- The constant term of `N3` on a triple of pattern `p1 p2 p3` (pairs `ab, ac, bc`). -/
def al (p1 p2 p3 : Bool) : Bool → Bool → Bool → ℤ
  | true, true, true => 0
  | true, true, false => pv true true p1 - iota p2 * iota p3
  | true, false, true => pv true true p2 - iota p1 * iota p3
  | false, true, true => pv true true p3 - iota p1 * iota p2
  | true, false, false => 12 - iota p2 * iota (!p3) - (pv true true p2 - iota p1 * iota p3)
  | false, true, false => 12 - iota (!p2) * iota p3 - (pv true true p3 - iota p1 * iota p2)
  | false, false, true => 12 - iota (!p1) * iota p3 - (pv true true p3 - iota p1 * iota p2)
  | false, false, false => pv false false p1 - iota (!p2) * iota (!p3) -
      (12 - iota (!p1) * iota p3 - (pv true true p3 - iota p1 * iota p2))

/-- The coefficient of `t3` in `N3`. -/
def be : Bool → Bool → Bool → ℤ
  | true, true, true => 1
  | true, true, false => -1
  | true, false, true => -1
  | false, true, true => -1
  | true, false, false => 1
  | false, true, false => 1
  | false, false, true => 1
  | false, false, false => -1

theorem ite_eq_iota_true (p : Bool) : (if true = p then (1 : ℤ) else 0) = iota p := by
  cases p <;> rfl

theorem ite_eq_iota_false (p : Bool) : (if false = p then (1 : ℤ) else 0) = iota (!p) := by
  cases p <;> rfl

/-- `N3` is an affine function of `t3` on the triples of a given pattern. -/
theorem N3_val (hA : IsTarget A) (hcard : Fintype.card V = 99) {p1 p2 p3 : Bool} {a b c : V}
    (h1 : m A p1 a b = 1) (h2 : m A p2 a c = 1) (h3 : m A p3 b c = 1) (y1 y2 y3 : Bool) :
    N3 A y1 y2 y3 a b c = al p1 p2 p3 y1 y2 y3 + be y1 y2 y3 * t3 A a b c := by
  have h1' : m A p1 b a = 1 := by rw [m_symm hA]; exact h1
  have h2' : m A p2 c a = 1 := by rw [m_symm hA]; exact h2
  have h3' : m A p3 c b = 1 := by rw [m_symm hA]; exact h3
  have ettt := N3_ttt (A := A) a b c
  have ettf := N3_flip3 hA true true a b c
  rw [sum_m_m hA hcard h1, m_of_one hA h2, m_of_one hA h3, ite_eq_iota_true,
    ite_eq_iota_true] at ettf
  have etft := N3_flip2 hA true true a b c
  rw [sum_m_m hA hcard h2, m_of_one hA h1, m_of_one hA h3', ite_eq_iota_true,
    ite_eq_iota_true] at etft
  have eftt := N3_flip1 hA true true a b c
  rw [sum_m_m hA hcard h3, m_of_one hA h1', m_of_one hA h2', ite_eq_iota_true,
    ite_eq_iota_true] at eftt
  have etff := N3_flip3 hA true false a b c
  rw [sum_m_m hA hcard h1, m_of_one hA h2, m_of_one hA h3, ite_eq_iota_true,
    ite_eq_iota_false] at etff
  have eftf := N3_flip3 hA false true a b c
  rw [sum_m_m hA hcard h1, m_of_one hA h2, m_of_one hA h3, ite_eq_iota_false,
    ite_eq_iota_true] at eftf
  have efft := N3_flip2 hA false true a b c
  rw [sum_m_m hA hcard h2, m_of_one hA h1, m_of_one hA h3', ite_eq_iota_false,
    ite_eq_iota_true] at efft
  have efff := N3_flip3 hA false false a b c
  rw [sum_m_m hA hcard h1, m_of_one hA h2, m_of_one hA h3, ite_eq_iota_false,
    ite_eq_iota_false] at efff
  have hp12 : pv true false p1 = 12 := by cases p1 <;> rfl
  have hp21 : pv false true p1 = 12 := by cases p1 <;> rfl
  have hp12' : pv false true p2 = 12 := by cases p2 <;> rfl
  rw [hp12] at etff
  rw [hp21] at eftf
  rw [hp12'] at efft
  cases y1 <;> cases y2 <;> cases y3 <;> simp only [al, be] <;> linarith

/-- Three distinct vertices do not have two common neighbours. -/
theorem triple_mul_eq_zero (hA : IsTarget A) {a b c : V} (hab : a ≠ b) (hac : a ≠ c)
    (hbc : b ≠ c) {d e : V} (hde : d ≠ e) :
    A a d * A b d * A c d * (A a e * A b e * A c e) = 0 := by
  by_contra hne
  have hval : ∀ u v, A u v ≠ 0 → A u v = 1 := fun u v h => by
    rcases hA.entries u v with h' | h'
    · exact absurd h' h
    · exact h'
  have had : A a d = 1 := hval _ _ fun h => hne (by rw [h]; ring)
  have hbd : A b d = 1 := hval _ _ fun h => hne (by rw [h]; ring)
  have hcd : A c d = 1 := hval _ _ fun h => hne (by rw [h]; ring)
  have hae : A a e = 1 := hval _ _ fun h => hne (by rw [h]; ring)
  have hbe : A b e = 1 := hval _ _ fun h => hne (by rw [h]; ring)
  have hce : A c e = 1 := hval _ _ fun h => hne (by rw [h]; ring)
  have hsum : ∑ x, A d x * A e x = (if d = e then 12 else 0) - A d e + 2 := sum_AA hA d e
  rw [ite_eq_right hde] at hsum
  have hle : ∑ x ∈ ({a, b, c} : Finset V), A d x * A e x ≤ ∑ x, A d x * A e x :=
    Finset.sum_le_sum_of_subset_of_nonneg (Finset.subset_univ _)
      fun x _ _ => mul_nonneg (entry_nonneg hA d x) (entry_nonneg hA e x)
  rw [Finset.sum_insert (by simp [hab, hac]), Finset.sum_insert (by simp [hbc]),
    Finset.sum_singleton, apply_comm hA d a, apply_comm hA e a, apply_comm hA d b,
    apply_comm hA e b, apply_comm hA d c, apply_comm hA e c, had, hae, hbd, hbe, hcd, hce,
    hsum] at hle
  have := entry_nonneg hA d e
  linarith

/-- Three distinct vertices have at most one common neighbour. -/
theorem t3_mul_self (hA : IsTarget A) {a b c : V} (hab : a ≠ b) (hac : a ≠ c) (hbc : b ≠ c) :
    t3 A a b c * t3 A a b c = t3 A a b c := by
  unfold t3
  rw [Finset.sum_mul_sum]
  refine Finset.sum_congr rfl fun d _ => ?_
  rw [Finset.sum_eq_single d]
  · rw [mul_mul_mul_comm, mul_mul_mul_comm (A a d) (A b d), entry_mul_self hA, entry_mul_self hA,
      entry_mul_self hA]
  · intro e _ hed
    exact triple_mul_eq_zero hA hab hac hbc (Ne.symm hed)
  · intro h
    exact absurd (Finset.mem_univ d) h

/-- The indicator of the ordered triples of pattern `p1 p2 p3` (pairs `ab, ac, bc`). -/
def T3 (A : Matrix V V ℤ) (p1 p2 p3 : Bool) (a b c : V) : ℤ :=
  m A p1 a b * m A p2 a c * m A p3 b c

/-- The coefficient of `t3` in the product of two `N3`. -/
def cf (p1 p2 p3 y1 y2 y3 z1 z2 z3 : Bool) : ℤ :=
  al p1 p2 p3 y1 y2 y3 * be z1 z2 z3 + al p1 p2 p3 z1 z2 z3 * be y1 y2 y3 +
    be y1 y2 y3 * be z1 z2 z3

/-- The product of the two extension numbers on a triple of given pattern. -/
theorem T3_mul_N3_N3 (hA : IsTarget A) (hcard : Fintype.card V = 99)
    (p1 p2 p3 y1 y2 y3 z1 z2 z3 : Bool) (a b c : V) :
    T3 A p1 p2 p3 a b c * (N3 A y1 y2 y3 a b c * N3 A z1 z2 z3 a b c) =
      al p1 p2 p3 y1 y2 y3 * al p1 p2 p3 z1 z2 z3 * T3 A p1 p2 p3 a b c +
        cf p1 p2 p3 y1 y2 y3 z1 z2 z3 * (T3 A p1 p2 p3 a b c * t3 A a b c) := by
  unfold T3
  rcases m_cases hA p1 a b with h1 | ⟨h1, hab, -⟩
  · rw [h1]; ring
  rcases m_cases hA p2 a c with h2 | ⟨h2, hac, -⟩
  · rw [h2]; ring
  rcases m_cases hA p3 b c with h3 | ⟨h3, hbc, -⟩
  · rw [h3]; ring
  rw [N3_val hA hcard h1 h2 h3, N3_val hA hcard h1 h2 h3, h1, h2, h3]
  have ht := t3_mul_self hA hab hac hbc
  unfold cf
  linear_combination (be y1 y2 y3 * be z1 z2 z3) * ht

/-- The number of ordered triples of a given pattern. -/
theorem sum_T3 (hA : IsTarget A) (hcard : Fintype.card V = 99) (p1 p2 p3 : Bool) :
    ∑ a, ∑ b, ∑ c, T3 A p1 p2 p3 a b c = pv p2 p3 p1 * tot p1 := by
  unfold T3
  have h : ∀ a b, ∑ c, m A p1 a b * m A p2 a c * m A p3 b c = pv p2 p3 p1 * m A p1 a b := by
    intro a b
    rw [← m_mul_sum hA hcard, Finset.mul_sum]
    exact Finset.sum_congr rfl fun c _ => by ring
  rw [Finset.sum_congr rfl fun a _ => Finset.sum_congr rfl fun b _ => h a b]
  simp only [← Finset.mul_sum]
  rw [sum_m hA hcard]

/-- The number of ordered triples of a given pattern with a common neighbour. -/
theorem sum_T3_t3 (p1 p2 p3 : Bool) :
    ∑ a, ∑ b, ∑ c, T3 A p1 p2 p3 a b c * t3 A a b c = W A p1 p2 true p3 true true := by
  unfold T3 t3 W
  refine Finset.sum_congr rfl fun a _ => Finset.sum_congr rfl fun b _ =>
    Finset.sum_congr rfl fun c _ => ?_
  rw [Finset.mul_sum]
  exact Finset.sum_congr rfl fun d _ => by
    simp only [m_true]
    ring

/-! ## The pattern counts -/

/-- The number of ordered 5-tuples `(a, b, c, d, e)` of pairwise distinct vertices with adjacency
pattern `x1 … x10` on the pairs `ab, ac, ad, ae, bc, bd, be, cd, ce, de`. -/
def W5 (A : Matrix V V ℤ) (x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 : Bool) : ℤ :=
  ∑ a, ∑ b, ∑ c, ∑ d, ∑ e,
    m A x1 a b * m A x2 a c * m A x3 a d * m A x4 a e * m A x5 b c * m A x6 b d * m A x7 b e *
      m A x8 c d * m A x9 c e * m A x10 d e

theorem W5_nonneg (hA : IsTarget A) (x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 : Bool) :
    0 ≤ W5 A x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 := by
  refine Finset.sum_nonneg fun a _ => Finset.sum_nonneg fun b _ => Finset.sum_nonneg fun c _ =>
    Finset.sum_nonneg fun d _ => Finset.sum_nonneg fun e _ => ?_
  have h1 := m_nonneg hA x1 a b
  have h2 := m_nonneg hA x2 a c
  have h3 := m_nonneg hA x3 a d
  have h4 := m_nonneg hA x4 a e
  have h5 := m_nonneg hA x5 b c
  have h6 := m_nonneg hA x6 b d
  have h7 := m_nonneg hA x7 b e
  have h8 := m_nonneg hA x8 c d
  have h9 := m_nonneg hA x9 c e
  have h10 := m_nonneg hA x10 d e
  positivity

/-- Exchanging `d` and `e`. -/
theorem W5_swapDE (hA : IsTarget A) (x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 : Bool) :
    W5 A x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 = W5 A x1 x2 x4 x3 x5 x7 x6 x9 x8 x10 := by
  unfold W5
  refine Finset.sum_congr rfl fun a _ => Finset.sum_congr rfl fun b _ =>
    Finset.sum_congr rfl fun c _ => ?_
  rw [Finset.sum_comm]
  refine Finset.sum_congr rfl fun d _ => Finset.sum_congr rfl fun e _ => ?_
  rw [m_symm hA x10 e d]
  ring

/-- Exchanging `c` and `d`. -/
theorem W5_swapCD (hA : IsTarget A) (x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 : Bool) :
    W5 A x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 = W5 A x1 x3 x2 x4 x6 x5 x7 x8 x10 x9 := by
  unfold W5
  refine Finset.sum_congr rfl fun a _ => Finset.sum_congr rfl fun b _ => ?_
  rw [Finset.sum_comm]
  refine Finset.sum_congr rfl fun c _ => Finset.sum_congr rfl fun d _ =>
    Finset.sum_congr rfl fun e _ => ?_
  rw [m_symm hA x8 d c]
  ring

/-- Exchanging `b` and `c`. -/
theorem W5_swapBC (hA : IsTarget A) (x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 : Bool) :
    W5 A x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 = W5 A x2 x1 x3 x4 x5 x8 x9 x6 x7 x10 := by
  unfold W5
  refine Finset.sum_congr rfl fun a _ => ?_
  rw [Finset.sum_comm]
  refine Finset.sum_congr rfl fun b _ => Finset.sum_congr rfl fun c _ =>
    Finset.sum_congr rfl fun d _ => Finset.sum_congr rfl fun e _ => ?_
  rw [m_symm hA x5 c b]
  ring

/-- Exchanging `a` and `b`. -/
theorem W5_swapAB (hA : IsTarget A) (x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 : Bool) :
    W5 A x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 = W5 A x1 x5 x6 x7 x2 x3 x4 x8 x9 x10 := by
  unfold W5
  rw [Finset.sum_comm]
  refine Finset.sum_congr rfl fun a _ => Finset.sum_congr rfl fun b _ =>
    Finset.sum_congr rfl fun c _ => Finset.sum_congr rfl fun d _ =>
    Finset.sum_congr rfl fun e _ => ?_
  rw [m_symm hA x1 b a]
  ring

/-- The value of `W5 … true + W5 … false` (label of the pair `de` summed out). -/
def R5 (x1 x2 x3 x4 x5 x6 x7 x8 x9 : Bool) : ℤ :=
  al x1 x2 x5 x3 x6 x8 * al x1 x2 x5 x4 x7 x9 * (pv x2 x5 x1 * tot x1) +
    cf x1 x2 x5 x3 x6 x8 x4 x7 x9 * W4val x1 x2 true x5 true true -
    if x3 = x4 ∧ x6 = x7 ∧ x8 = x9 then W4val x1 x2 x3 x5 x6 x8 else 0

/-- The sum without any condition on the pair `de`. -/
theorem sum_free5 (hA : IsTarget A) (hcard : Fintype.card V = 99)
    (x1 x2 x3 x4 x5 x6 x7 x8 x9 : Bool) :
    ∑ a, ∑ b, ∑ c, ∑ d, ∑ e,
      m A x1 a b * m A x2 a c * m A x3 a d * m A x4 a e * m A x5 b c * m A x6 b d * m A x7 b e *
        m A x8 c d * m A x9 c e =
      al x1 x2 x5 x3 x6 x8 * al x1 x2 x5 x4 x7 x9 * (pv x2 x5 x1 * tot x1) +
        cf x1 x2 x5 x3 x6 x8 x4 x7 x9 * W4val x1 x2 true x5 true true := by
  have h : ∀ a b c, ∑ d, ∑ e,
      m A x1 a b * m A x2 a c * m A x3 a d * m A x4 a e * m A x5 b c * m A x6 b d * m A x7 b e *
        m A x8 c d * m A x9 c e =
      al x1 x2 x5 x3 x6 x8 * al x1 x2 x5 x4 x7 x9 * T3 A x1 x2 x5 a b c +
        cf x1 x2 x5 x3 x6 x8 x4 x7 x9 * (T3 A x1 x2 x5 a b c * t3 A a b c) := by
    intro a b c
    rw [← T3_mul_N3_N3 hA hcard]
    unfold N3 T3
    rw [Finset.sum_mul_sum, Finset.mul_sum]
    refine Finset.sum_congr rfl fun d _ => ?_
    rw [Finset.mul_sum]
    exact Finset.sum_congr rfl fun e _ => by ring
  rw [Finset.sum_congr rfl fun a _ => Finset.sum_congr rfl fun b _ =>
    Finset.sum_congr rfl fun c _ => h a b c]
  simp only [Finset.sum_add_distrib, ← Finset.mul_sum]
  rw [sum_T3 hA hcard, sum_T3_t3, W_eq_W4val hA hcard]

/-- The sum with `d = e`. -/
theorem sum_diag5 (hA : IsTarget A) (hcard : Fintype.card V = 99)
    (x1 x2 x3 x4 x5 x6 x7 x8 x9 : Bool) :
    ∑ a, ∑ b, ∑ c, ∑ d,
      m A x1 a b * m A x2 a c * m A x3 a d * m A x4 a d * m A x5 b c * m A x6 b d * m A x7 b d *
        m A x8 c d * m A x9 c d =
      if x3 = x4 ∧ x6 = x7 ∧ x8 = x9 then W4val x1 x2 x3 x5 x6 x8 else 0 := by
  have e : ∀ a b c d,
      m A x1 a b * m A x2 a c * m A x3 a d * m A x4 a d * m A x5 b c * m A x6 b d * m A x7 b d *
        m A x8 c d * m A x9 c d =
      m A x1 a b * m A x2 a c * (if x3 = x4 then m A x3 a d else 0) * m A x5 b c *
        (if x6 = x7 then m A x6 b d else 0) * (if x8 = x9 then m A x8 c d else 0) := by
    intro a b c d
    rw [← m_mul_m hA, ← m_mul_m hA, ← m_mul_m hA]
    ring
  rw [Finset.sum_congr rfl fun a _ => Finset.sum_congr rfl fun b _ =>
    Finset.sum_congr rfl fun c _ => Finset.sum_congr rfl fun d _ => e a b c d]
  by_cases h34 : x3 = x4
  · by_cases h67 : x6 = x7
    · by_cases h89 : x8 = x9
      · simp only [h34, h67, h89, and_self, ite_true]
        rw [← W_eq_W4val hA hcard]
        rfl
      · simp [h89]
    · simp [h67]
  · simp [h34]

/-- The basic identity: summing over the label of the pair `de`. -/
theorem flip10 (hA : IsTarget A) (hcard : Fintype.card V = 99)
    (x1 x2 x3 x4 x5 x6 x7 x8 x9 : Bool) :
    W5 A x1 x2 x3 x4 x5 x6 x7 x8 x9 true + W5 A x1 x2 x3 x4 x5 x6 x7 x8 x9 false =
      R5 x1 x2 x3 x4 x5 x6 x7 x8 x9 := by
  unfold W5 R5
  rw [← sum_free5 hA hcard, ← sum_diag5 hA hcard]
  simp only [← Finset.sum_add_distrib, ← Finset.sum_sub_distrib]
  refine Finset.sum_congr rfl fun a _ => Finset.sum_congr rfl fun b _ =>
    Finset.sum_congr rfl fun c _ => Finset.sum_congr rfl fun d _ => ?_
  have he : ∀ e,
      m A x1 a b * m A x2 a c * m A x3 a d * m A x4 a e * m A x5 b c * m A x6 b d * m A x7 b e *
          m A x8 c d * m A x9 c e * m A true d e +
        m A x1 a b * m A x2 a c * m A x3 a d * m A x4 a e * m A x5 b c * m A x6 b d * m A x7 b e *
          m A x8 c d * m A x9 c e * m A false d e =
      m A x1 a b * m A x2 a c * m A x3 a d * m A x4 a e * m A x5 b c * m A x6 b d * m A x7 b e *
          m A x8 c d * m A x9 c e -
        if d = e then
          m A x1 a b * m A x2 a c * m A x3 a d * m A x4 a e * m A x5 b c * m A x6 b d *
            m A x7 b e * m A x8 c d * m A x9 c e
        else 0 := by
    intro e
    rw [← mul_add, m_add hA]
    by_cases h : d = e <;> simp [h]
  rw [Finset.sum_congr rfl fun e _ => he e, Finset.sum_sub_distrib, Finset.sum_ite_eq,
    ite_eq_left (Finset.mem_univ d)]

/-! ## From tuples to patterns -/

/-- Decomposition of one pair according to its label, with a factor. -/
theorem sum_cast_mul_m (hA : IsTarget A) (c : ℤ) (K : Bool → ℝ) (u v : V) :
    ∑ x, ((c * m A x u v : ℤ) : ℝ) * K x = (c : ℝ) * (dd u v * K (decide (A u v = 1))) := by
  simp only [Int.cast_mul, mul_assoc, ← Finset.mul_sum, sum_m_mul hA]

/-- Decomposition of an ordered 5-tuple according to its pattern. -/
theorem pattern_pointwise5 (hA : IsTarget A)
    (K : Bool → Bool → Bool → Bool → Bool → Bool → Bool → Bool → Bool → Bool → ℝ)
    (a b c d e : V) :
    ∑ x1, ∑ x2, ∑ x3, ∑ x4, ∑ x5, ∑ x6, ∑ x7, ∑ x8, ∑ x9, ∑ x10,
      ((m A x1 a b * m A x2 a c * m A x3 a d * m A x4 a e * m A x5 b c * m A x6 b d *
          m A x7 b e * m A x8 c d * m A x9 c e * m A x10 d e : ℤ) : ℝ) *
        K x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 =
      ddp5 a b c d e * K (decide (A a b = 1)) (decide (A a c = 1)) (decide (A a d = 1))
        (decide (A a e = 1)) (decide (A b c = 1)) (decide (A b d = 1)) (decide (A b e = 1))
        (decide (A c d = 1)) (decide (A c e = 1)) (decide (A d e = 1)) := by
  simp only [sum_cast_mul_m hA, sum_m_mul hA]
  unfold ddp5
  ring

omit [DecidableEq V] in
/-- Commuting a five-fold sum with a single sum. -/
theorem comm5 {ι : Type*} [Fintype ι] (f : V → V → V → V → V → ι → ℝ) :
    ∑ a, ∑ b, ∑ c, ∑ d, ∑ e, ∑ x, f a b c d e x = ∑ x, ∑ a, ∑ b, ∑ c, ∑ d, ∑ e, f a b c d e x := by
  have h1 : ∀ a b c d, ∑ e, ∑ x, f a b c d e x = ∑ x, ∑ e, f a b c d e x :=
    fun a b c d => Finset.sum_comm
  have h2 : ∀ a b c, ∑ d, ∑ x, ∑ e, f a b c d e x = ∑ x, ∑ d, ∑ e, f a b c d e x :=
    fun a b c => Finset.sum_comm
  have h3 : ∀ a b, ∑ c, ∑ x, ∑ d, ∑ e, f a b c d e x = ∑ x, ∑ c, ∑ d, ∑ e, f a b c d e x :=
    fun a b => Finset.sum_comm
  have h4 : ∀ a, ∑ b, ∑ x, ∑ c, ∑ d, ∑ e, f a b c d e x = ∑ x, ∑ b, ∑ c, ∑ d, ∑ e, f a b c d e x :=
    fun a => Finset.sum_comm
  simp only [h1, h2, h3, h4]
  exact Finset.sum_comm

omit [DecidableEq V] in
theorem cast_sum_mul (f : V → ℤ) (r : ℝ) : ((∑ a, f a : ℤ) : ℝ) * r = ∑ a, (f a : ℝ) * r := by
  rw [Int.cast_sum, Finset.sum_mul]

/-- `W5` as a real number times a constant. -/
theorem W5_cast_mul (A : Matrix V V ℤ) (x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 : Bool) (r : ℝ) :
    (W5 A x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 : ℝ) * r =
      ∑ a, ∑ b, ∑ c, ∑ d, ∑ e,
        ((m A x1 a b * m A x2 a c * m A x3 a d * m A x4 a e * m A x5 b c * m A x6 b d *
            m A x7 b e * m A x8 c d * m A x9 c e * m A x10 d e : ℤ) : ℝ) * r := by
  unfold W5
  rw [cast_sum_mul]
  refine Finset.sum_congr rfl fun a _ => ?_
  rw [cast_sum_mul]
  refine Finset.sum_congr rfl fun b _ => ?_
  rw [cast_sum_mul]
  refine Finset.sum_congr rfl fun c _ => ?_
  rw [cast_sum_mul]
  refine Finset.sum_congr rfl fun d _ => ?_
  rw [cast_sum_mul]

/-- A sum over ordered 5-tuples of distinct vertices of a function of the adjacency bits is a
sum over the 1024 adjacency patterns. -/
theorem pattern_sum5 (hA : IsTarget A) (F : ℤ → ℤ → ℤ → ℤ → ℤ → ℤ → ℤ → ℤ → ℤ → ℤ → ℝ) :
    ∑ a, ∑ b, ∑ c, ∑ d, ∑ e, ddp5 a b c d e *
        F (A a b) (A a c) (A a d) (A a e) (A b c) (A b d) (A b e) (A c d) (A c e) (A d e) =
      ∑ x1, ∑ x2, ∑ x3, ∑ x4, ∑ x5, ∑ x6, ∑ x7, ∑ x8, ∑ x9, ∑ x10,
        (W5 A x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 : ℝ) *
          F (iota x1) (iota x2) (iota x3) (iota x4) (iota x5) (iota x6) (iota x7) (iota x8)
            (iota x9) (iota x10) := by
  have h : ∀ a b c d e, ddp5 a b c d e *
        F (A a b) (A a c) (A a d) (A a e) (A b c) (A b d) (A b e) (A c d) (A c e) (A d e) =
      ∑ x1, ∑ x2, ∑ x3, ∑ x4, ∑ x5, ∑ x6, ∑ x7, ∑ x8, ∑ x9, ∑ x10,
        ((m A x1 a b * m A x2 a c * m A x3 a d * m A x4 a e * m A x5 b c * m A x6 b d *
            m A x7 b e * m A x8 c d * m A x9 c e * m A x10 d e : ℤ) : ℝ) *
          F (iota x1) (iota x2) (iota x3) (iota x4) (iota x5) (iota x6) (iota x7) (iota x8)
            (iota x9) (iota x10) := by
    intro a b c d e
    rw [pattern_pointwise5 hA
      (fun x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 =>
        F (iota x1) (iota x2) (iota x3) (iota x4) (iota x5) (iota x6) (iota x7) (iota x8)
          (iota x9) (iota x10))]
    simp only [iota_decide hA]
  rw [Finset.sum_congr rfl fun a _ => Finset.sum_congr rfl fun b _ =>
    Finset.sum_congr rfl fun c _ => Finset.sum_congr rfl fun d _ =>
    Finset.sum_congr rfl fun e _ => h a b c d e]
  rw [comm5]
  refine Finset.sum_congr rfl fun x1 _ => ?_
  rw [comm5]
  refine Finset.sum_congr rfl fun x2 _ => ?_
  rw [comm5]
  refine Finset.sum_congr rfl fun x3 _ => ?_
  rw [comm5]
  refine Finset.sum_congr rfl fun x4 _ => ?_
  rw [comm5]
  refine Finset.sum_congr rfl fun x5 _ => ?_
  rw [comm5]
  refine Finset.sum_congr rfl fun x6 _ => ?_
  rw [comm5]
  refine Finset.sum_congr rfl fun x7 _ => ?_
  rw [comm5]
  refine Finset.sum_congr rfl fun x8 _ => ?_
  rw [comm5]
  refine Finset.sum_congr rfl fun x9 _ => ?_
  rw [comm5]
  exact Finset.sum_congr rfl fun x10 _ => (W5_cast_mul A _ _ _ _ _ _ _ _ _ _ _).symm

end Conway99LP.L5
