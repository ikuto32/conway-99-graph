/-
Explicit numerical bounds for `cos (2 π k / 7)`, `sin (2 π k / 7)` and `exp (-2 π)`.

The cosines are roots of `8 x ^ 3 + 4 x ^ 2 - 4 x - 1` (from `cos (4 θ) = cos (3 θ)` for
`7 θ ∈ 2 π ℤ`), which is strictly monotone on each of the three intervals in which the roots are
localised by the monotonicity of `cos` on `[0, π]`.  The sines follow from `sin ^ 2 + cos ^ 2 = 1`,
and `exp (-2 π) = exp (-π / 4) ^ 8` is bounded with the Taylor series of `exp`.
-/
import Mathlib

namespace Conway99LP

open Real

/-! ## π -/

/-- π to nine decimals. -/
theorem pi_bounds9 : (3141592653 : ℝ) / 10 ^ 9 < π ∧ π < 3141592654 / 10 ^ 9 :=
  ⟨lt_of_le_of_lt (by norm_num) Real.pi_gt_d20, lt_of_lt_of_le Real.pi_lt_d20 (by norm_num)⟩

/-! ## The cubic equation of `cos (2 π k / 7)` -/

private theorem cubic_factor (x y : ℝ) :
    (8 * x ^ 3 + 4 * x ^ 2 - 4 * x - 1) - (8 * y ^ 3 + 4 * y ^ 2 - 4 * y - 1) =
      (x - y) * (8 * (x ^ 2 + x * y + y ^ 2) + 4 * (x + y) - 4) := by
  ring

/-- `cos (2 π k / 7)` is `1` or a root of `8 x ^ 3 + 4 x ^ 2 - 4 x - 1`. -/
theorem seven_cubic (k : ℕ) (hc : Real.cos (2 * π * k / 7) ≠ 1) :
    8 * Real.cos (2 * π * k / 7) ^ 3 + 4 * Real.cos (2 * π * k / 7) ^ 2
      - 4 * Real.cos (2 * π * k / 7) - 1 = 0 := by
  have h43 : Real.cos (4 * (2 * π * k / 7)) = Real.cos (3 * (2 * π * k / 7)) := by
    have : 4 * (2 * π * k / 7) = k * (2 * π) - 3 * (2 * π * k / 7) := by ring
    rw [this, Real.cos_nat_mul_two_pi_sub]
  have h4 : Real.cos (4 * (2 * π * k / 7)) =
      8 * Real.cos (2 * π * k / 7) ^ 4 - 8 * Real.cos (2 * π * k / 7) ^ 2 + 1 := by
    have : 4 * (2 * π * k / 7) = 2 * (2 * (2 * π * k / 7)) := by ring
    rw [this, Real.cos_two_mul, Real.cos_two_mul]
    ring
  rw [h4, Real.cos_three_mul] at h43
  have hprod : (Real.cos (2 * π * k / 7) - 1) *
      (8 * Real.cos (2 * π * k / 7) ^ 3 + 4 * Real.cos (2 * π * k / 7) ^ 2
        - 4 * Real.cos (2 * π * k / 7) - 1) = 0 := by
    linear_combination h43
  rcases mul_eq_zero.1 hprod with h | h
  · exact absurd (sub_eq_zero.1 h) hc
  · exact h

/-- Pinning a root of the cubic on an interval on which the cubic increases. -/
private theorem pin_inc {c lo hi : ℝ} (hc : 8 * c ^ 3 + 4 * c ^ 2 - 4 * c - 1 = 0)
    (glo : 0 < 8 * (lo ^ 2 + lo * c + c ^ 2) + 4 * (lo + c) - 4)
    (ghi : 0 < 8 * (hi ^ 2 + hi * c + c ^ 2) + 4 * (hi + c) - 4)
    (flo : 8 * lo ^ 3 + 4 * lo ^ 2 - 4 * lo - 1 ≤ 0)
    (fhi : 0 ≤ 8 * hi ^ 3 + 4 * hi ^ 2 - 4 * hi - 1) : lo ≤ c ∧ c ≤ hi := by
  constructor
  · by_contra h
    push Not at h
    have h1 := mul_pos (sub_pos.2 h) glo
    have e := cubic_factor lo c
    linarith
  · by_contra h
    push Not at h
    have h1 := mul_pos (sub_pos.2 h) ghi
    have e := cubic_factor hi c
    have e' : (hi - c) * (8 * (hi ^ 2 + hi * c + c ^ 2) + 4 * (hi + c) - 4) =
        -((c - hi) * (8 * (hi ^ 2 + hi * c + c ^ 2) + 4 * (hi + c) - 4)) := by ring
    linarith

/-- Pinning a root of the cubic on an interval on which the cubic decreases. -/
private theorem pin_dec {c lo hi : ℝ} (hc : 8 * c ^ 3 + 4 * c ^ 2 - 4 * c - 1 = 0)
    (glo : 8 * (lo ^ 2 + lo * c + c ^ 2) + 4 * (lo + c) - 4 < 0)
    (ghi : 8 * (hi ^ 2 + hi * c + c ^ 2) + 4 * (hi + c) - 4 < 0)
    (flo : 0 ≤ 8 * lo ^ 3 + 4 * lo ^ 2 - 4 * lo - 1)
    (fhi : 8 * hi ^ 3 + 4 * hi ^ 2 - 4 * hi - 1 ≤ 0) : lo ≤ c ∧ c ≤ hi := by
  constructor
  · by_contra h
    push Not at h
    have h1 := mul_neg_of_pos_of_neg (sub_pos.2 h) glo
    have e := cubic_factor lo c
    linarith
  · by_contra h
    push Not at h
    have h1 := mul_neg_of_pos_of_neg (sub_pos.2 h) ghi
    have e := cubic_factor hi c
    have e' : (hi - c) * (8 * (hi ^ 2 + hi * c + c ^ 2) + 4 * (hi + c) - 4) =
        -((c - hi) * (8 * (hi ^ 2 + hi * c + c ^ 2) + 4 * (hi + c) - 4)) := by ring
    linarith

/-- Bounds for a positive `s` with `s ^ 2 + c ^ 2 = 1` from bounds for `c ^ 2`. -/
private theorem sin_pin {c s L U slo shi : ℝ} (hs : 0 < s) (h : s ^ 2 + c ^ 2 = 1)
    (hL : L ≤ c ^ 2) (hU : c ^ 2 ≤ U) (hshi0 : 0 ≤ shi)
    (h1 : slo ^ 2 ≤ 1 - U) (h2 : 1 - L ≤ shi ^ 2) : slo ≤ s ∧ s ≤ shi := by
  constructor
  · by_contra hh
    push Not at hh
    have := mul_self_lt_mul_self hs.le hh
    nlinarith
  · by_contra hh
    push Not at hh
    have := mul_self_lt_mul_self hshi0 hh
    nlinarith

/-! ## Bounds with fifteen decimals for the cosines -/

theorem cos_one_tight : (623489801858733 : ℝ) / 10 ^ 15 ≤ Real.cos (2 * π / 7) ∧
    Real.cos (2 * π / 7) ≤ 623489801858734 / 10 ^ 15 := by
  have hpi := Real.pi_pos
  have hlt1 : Real.cos (2 * π / 7) < 1 := by
    have := Real.cos_lt_cos_of_nonneg_of_le_pi (x := 0) (y := 2 * π / 7) le_rfl (by linarith)
      (by positivity)
    simpa using this
  have hhalf : 1 / 2 < Real.cos (2 * π / 7) := by
    have := Real.cos_lt_cos_of_nonneg_of_le_pi (x := 2 * π / 7) (y := π / 3) (by positivity)
      (by linarith) (by linarith)
    rwa [Real.cos_pi_div_three] at this
  have hcub := seven_cubic 1 (by
    rw [show 2 * π * ((1 : ℕ) : ℝ) / 7 = 2 * π / 7 by push_cast; ring]
    exact hlt1.ne)
  rw [show 2 * π * ((1 : ℕ) : ℝ) / 7 = 2 * π / 7 by push_cast; ring] at hcub
  generalize Real.cos (2 * π / 7) = c at *
  refine pin_inc hcub ?_ ?_ (by norm_num) (by norm_num)
  · nlinarith [sq_nonneg c]
  · nlinarith [sq_nonneg c]

theorem cos_two_tight : (-222520933956315 : ℝ) / 10 ^ 15 ≤ Real.cos (4 * π / 7) ∧
    Real.cos (4 * π / 7) ≤ -222520933956314 / 10 ^ 15 := by
  have hpi := Real.pi_pos
  have hneg : Real.cos (4 * π / 7) < 0 := by
    have := Real.cos_lt_cos_of_nonneg_of_le_pi (x := π / 2) (y := 4 * π / 7) (by positivity)
      (by linarith) (by linarith)
    rwa [Real.cos_pi_div_two] at this
  have hhalf : -(1 / 2) < Real.cos (4 * π / 7) := by
    have := Real.cos_lt_cos_of_nonneg_of_le_pi (x := 4 * π / 7) (y := π - π / 3) (by positivity)
      (by linarith) (by linarith)
    rwa [Real.cos_pi_sub, Real.cos_pi_div_three] at this
  have hcub := seven_cubic 2 (by
    rw [show 2 * π * ((2 : ℕ) : ℝ) / 7 = 4 * π / 7 by push_cast; ring]
    linarith)
  rw [show 2 * π * ((2 : ℕ) : ℝ) / 7 = 4 * π / 7 by push_cast; ring] at hcub
  generalize Real.cos (4 * π / 7) = c at *
  refine pin_dec hcub ?_ ?_ (by norm_num) (by norm_num)
  · nlinarith [mul_nonneg (show (0 : ℝ) ≤ c + 1 / 2 by linarith) (show (0 : ℝ) ≤ -c by linarith)]
  · nlinarith [mul_nonneg (show (0 : ℝ) ≤ c + 1 / 2 by linarith) (show (0 : ℝ) ≤ -c by linarith)]

theorem cos_three_tight : (-900968867902420 : ℝ) / 10 ^ 15 ≤ Real.cos (6 * π / 7) ∧
    Real.cos (6 * π / 7) ≤ -900968867902419 / 10 ^ 15 := by
  have hpi := Real.pi_pos
  have hsqrt : (7 / 5 : ℝ) ≤ √2 := by
    by_contra h
    push Not at h
    nlinarith [Real.sq_sqrt (show (0 : ℝ) ≤ 2 by norm_num), Real.sqrt_nonneg 2]
  have hneg : Real.cos (6 * π / 7) < -(7 / 10) := by
    have := Real.cos_lt_cos_of_nonneg_of_le_pi (x := π - π / 4) (y := 6 * π / 7) (by linarith)
      (by linarith) (by linarith)
    rw [Real.cos_pi_sub, Real.cos_pi_div_four] at this
    linarith
  have hcub := seven_cubic 3 (by
    rw [show 2 * π * ((3 : ℕ) : ℝ) / 7 = 6 * π / 7 by push_cast; ring]
    linarith)
  rw [show 2 * π * ((3 : ℕ) : ℝ) / 7 = 6 * π / 7 by push_cast; ring] at hcub
  generalize Real.cos (6 * π / 7) = c at *
  have hc0 : (0 : ℝ) ≤ -c - 7 / 10 := by linarith
  refine pin_inc hcub ?_ ?_ (by norm_num) (by norm_num)
  · nlinarith [mul_nonneg hc0 hc0]
  · nlinarith [mul_nonneg hc0 hc0]

/-! ## The six constants -/

theorem cos_one_bounds : (6234898018 : ℝ) / 10 ^ 10 ≤ Real.cos (2 * π / 7) ∧
    Real.cos (2 * π / 7) ≤ 6234898019 / 10 ^ 10 :=
  ⟨le_trans (by norm_num) cos_one_tight.1, le_trans cos_one_tight.2 (by norm_num)⟩

theorem cos_two_bounds : (-2225209340 : ℝ) / 10 ^ 10 ≤ Real.cos (4 * π / 7) ∧
    Real.cos (4 * π / 7) ≤ -2225209339 / 10 ^ 10 :=
  ⟨le_trans (by norm_num) cos_two_tight.1, le_trans cos_two_tight.2 (by norm_num)⟩

theorem cos_three_bounds : (-9009688680 : ℝ) / 10 ^ 10 ≤ Real.cos (6 * π / 7) ∧
    Real.cos (6 * π / 7) ≤ -9009688679 / 10 ^ 10 :=
  ⟨le_trans (by norm_num) cos_three_tight.1, le_trans cos_three_tight.2 (by norm_num)⟩

theorem sin_one_bounds : (7818314824 : ℝ) / 10 ^ 10 ≤ Real.sin (2 * π / 7) ∧
    Real.sin (2 * π / 7) ≤ 7818314825 / 10 ^ 10 := by
  have hpi := Real.pi_pos
  have hs : 0 < Real.sin (2 * π / 7) :=
    Real.sin_pos_of_pos_of_lt_pi (by positivity) (by linarith)
  obtain ⟨h1, h2⟩ := cos_one_tight
  have hsq := Real.sin_sq_add_cos_sq (2 * π / 7)
  generalize Real.cos (2 * π / 7) = c at *
  generalize Real.sin (2 * π / 7) = s at *
  refine sin_pin (L := (623489801858733 / 10 ^ 15) ^ 2) (U := (623489801858734 / 10 ^ 15) ^ 2)
    hs hsq ?_ ?_ (by norm_num) (by norm_num) (by norm_num)
  · nlinarith [mul_nonneg (sub_nonneg.2 h1)
      (show (0 : ℝ) ≤ c + 623489801858733 / 10 ^ 15 by linarith)]
  · nlinarith [mul_nonneg (sub_nonneg.2 h2)
      (show (0 : ℝ) ≤ c + 623489801858734 / 10 ^ 15 by linarith)]

theorem sin_two_bounds : (9749279121 : ℝ) / 10 ^ 10 ≤ Real.sin (4 * π / 7) ∧
    Real.sin (4 * π / 7) ≤ 9749279122 / 10 ^ 10 := by
  have hpi := Real.pi_pos
  have hs : 0 < Real.sin (4 * π / 7) :=
    Real.sin_pos_of_pos_of_lt_pi (by positivity) (by linarith)
  obtain ⟨h1, h2⟩ := cos_two_tight
  have hsq := Real.sin_sq_add_cos_sq (4 * π / 7)
  generalize Real.cos (4 * π / 7) = c at *
  generalize Real.sin (4 * π / 7) = s at *
  refine sin_pin (L := (222520933956314 / 10 ^ 15) ^ 2) (U := (222520933956315 / 10 ^ 15) ^ 2)
    hs hsq ?_ ?_ (by norm_num) (by norm_num) (by norm_num)
  · nlinarith [mul_nonneg (show (0 : ℝ) ≤ -c - 222520933956314 / 10 ^ 15 by linarith)
      (show (0 : ℝ) ≤ -c + 222520933956314 / 10 ^ 15 by linarith)]
  · nlinarith [mul_nonneg (show (0 : ℝ) ≤ c + 222520933956315 / 10 ^ 15 by linarith)
      (show (0 : ℝ) ≤ -c + 222520933956315 / 10 ^ 15 by linarith)]

theorem sin_three_bounds : (4338837391 : ℝ) / 10 ^ 10 ≤ Real.sin (6 * π / 7) ∧
    Real.sin (6 * π / 7) ≤ 4338837392 / 10 ^ 10 := by
  have hpi := Real.pi_pos
  have hs : 0 < Real.sin (6 * π / 7) :=
    Real.sin_pos_of_pos_of_lt_pi (by positivity) (by linarith)
  obtain ⟨h1, h2⟩ := cos_three_tight
  have hsq := Real.sin_sq_add_cos_sq (6 * π / 7)
  generalize Real.cos (6 * π / 7) = c at *
  generalize Real.sin (6 * π / 7) = s at *
  refine sin_pin (L := (900968867902419 / 10 ^ 15) ^ 2) (U := (900968867902420 / 10 ^ 15) ^ 2)
    hs hsq ?_ ?_ (by norm_num) (by norm_num) (by norm_num)
  · nlinarith [mul_nonneg (show (0 : ℝ) ≤ -c - 900968867902419 / 10 ^ 15 by linarith)
      (show (0 : ℝ) ≤ -c + 900968867902419 / 10 ^ 15 by linarith)]
  · nlinarith [mul_nonneg (show (0 : ℝ) ≤ c + 900968867902420 / 10 ^ 15 by linarith)
      (show (0 : ℝ) ≤ -c + 900968867902420 / 10 ^ 15 by linarith)]

/-! ## Reduction modulo 7 -/

/-- Reduction mod 7: for a natural number `n = 7 m + r`. -/
theorem cos_two_pi_mul_div_seven (m r : ℕ) :
    Real.cos (2 * π * ((7 * m + r : ℕ) : ℝ) / 7) = Real.cos (2 * π * r / 7) := by
  have : 2 * π * ((7 * m + r : ℕ) : ℝ) / 7 = 2 * π * r / 7 + m * (2 * π) := by
    push_cast
    ring
  rw [this, Real.cos_add_nat_mul_two_pi]

theorem sin_two_pi_mul_div_seven (m r : ℕ) :
    Real.sin (2 * π * ((7 * m + r : ℕ) : ℝ) / 7) = Real.sin (2 * π * r / 7) := by
  have : 2 * π * ((7 * m + r : ℕ) : ℝ) / 7 = 2 * π * r / 7 + m * (2 * π) := by
    push_cast
    ring
  rw [this, Real.sin_add_nat_mul_two_pi]

/-- The seven residue classes, in the form used later: bounds with the common denominator
`10 ^ 10`.  `trigBox r = (clo, chi, slo, shi)` (integers). -/
def trigBox : ℕ → ℤ × ℤ × ℤ × ℤ
  | 0 => (10000000000, 10000000000, 0, 0)
  | 1 => (6234898018, 6234898019, 7818314824, 7818314825)
  | 2 => (-2225209340, -2225209339, 9749279121, 9749279122)
  | 3 => (-9009688680, -9009688679, 4338837391, 4338837392)
  | 4 => (-9009688680, -9009688679, -4338837392, -4338837391)
  | 5 => (-2225209340, -2225209339, -9749279122, -9749279121)
  | 6 => (6234898018, 6234898019, -7818314825, -7818314824)
  | _ => (0, 0, 0, 0)

theorem trig_seven (n : ℕ) :
    ((trigBox (n % 7)).1 : ℝ) / 10 ^ 10 ≤ Real.cos (2 * π * n / 7) ∧
    Real.cos (2 * π * n / 7) ≤ ((trigBox (n % 7)).2.1 : ℝ) / 10 ^ 10 ∧
    ((trigBox (n % 7)).2.2.1 : ℝ) / 10 ^ 10 ≤ Real.sin (2 * π * n / 7) ∧
    Real.sin (2 * π * n / 7) ≤ ((trigBox (n % 7)).2.2.2 : ℝ) / 10 ^ 10 := by
  have hc := cos_two_pi_mul_div_seven (n / 7) (n % 7)
  have hs := sin_two_pi_mul_div_seven (n / 7) (n % 7)
  rw [Nat.div_add_mod] at hc hs
  rw [hc, hs]
  have hr : n % 7 < 7 := Nat.mod_lt _ (by norm_num)
  generalize n % 7 = r at hr ⊢
  obtain ⟨c1l, c1u⟩ := cos_one_bounds
  obtain ⟨c2l, c2u⟩ := cos_two_bounds
  obtain ⟨c3l, c3u⟩ := cos_three_bounds
  obtain ⟨s1l, s1u⟩ := sin_one_bounds
  obtain ⟨s2l, s2u⟩ := sin_two_bounds
  obtain ⟨s3l, s3u⟩ := sin_three_bounds
  interval_cases r
  · simp [trigBox]
    norm_num
  · rw [show 2 * π * ((1 : ℕ) : ℝ) / 7 = 2 * π / 7 by push_cast; ring]
    simp only [trigBox]
    refine ⟨?_, ?_, ?_, ?_⟩ <;> push_cast <;> linarith
  · rw [show 2 * π * ((2 : ℕ) : ℝ) / 7 = 4 * π / 7 by push_cast; ring]
    simp only [trigBox]
    refine ⟨?_, ?_, ?_, ?_⟩ <;> push_cast <;> linarith
  · rw [show 2 * π * ((3 : ℕ) : ℝ) / 7 = 6 * π / 7 by push_cast; ring]
    simp only [trigBox]
    refine ⟨?_, ?_, ?_, ?_⟩ <;> push_cast <;> linarith
  · rw [show 2 * π * ((4 : ℕ) : ℝ) / 7 = 2 * π - 6 * π / 7 by push_cast; ring,
      Real.cos_two_pi_sub, Real.sin_two_pi_sub]
    simp only [trigBox]
    refine ⟨?_, ?_, ?_, ?_⟩ <;> push_cast <;> linarith
  · rw [show 2 * π * ((5 : ℕ) : ℝ) / 7 = 2 * π - 4 * π / 7 by push_cast; ring,
      Real.cos_two_pi_sub, Real.sin_two_pi_sub]
    simp only [trigBox]
    refine ⟨?_, ?_, ?_, ?_⟩ <;> push_cast <;> linarith
  · rw [show 2 * π * ((6 : ℕ) : ℝ) / 7 = 2 * π - 2 * π / 7 by push_cast; ring,
      Real.cos_two_pi_sub, Real.sin_two_pi_sub]
    simp only [trigBox]
    refine ⟨?_, ?_, ?_, ?_⟩ <;> push_cast <;> linarith

/-! ## `exp (-2 π)` -/

/-- `exp (-π / 4) = 0.4559381277659…`. -/
theorem exp_neg_pi_div_four_bounds :
    (4559381274862 : ℝ) / 10 ^ 13 ≤ Real.exp (-(π / 4)) ∧
      Real.exp (-(π / 4)) ≤ 4559381278494 / 10 ^ 13 := by
  obtain ⟨hpl, hpu⟩ := pi_bounds9
  constructor
  · have h1 : (-(3141592654 / 4000000000) : ℝ) ≤ -(π / 4) := by linarith
    have h2 := Real.exp_le_exp.2 h1
    have habs : |(-(3141592654 / 4000000000) : ℝ)| = 3141592654 / 4000000000 := by
      rw [abs_neg, abs_of_nonneg (by norm_num)]
    have h3 := Real.exp_bound (x := -(3141592654 / 4000000000)) (by rw [habs]; norm_num)
      (n := 12) (by norm_num)
    rw [habs] at h3
    have h4 := (abs_le.1 h3).1
    have h5 : (4559381274862 : ℝ) / 10 ^ 13 ≤
        (∑ m ∈ Finset.range 12, (-(3141592654 / 4000000000) : ℝ) ^ m / (m.factorial : ℝ))
          - (3141592654 / 4000000000) ^ 12
            * (((12 : ℕ).succ : ℝ) / ((Nat.factorial 12 : ℝ) * (12 : ℕ))) := by
      simp only [Finset.sum_range_succ, Finset.sum_range_zero, Nat.factorial]
      norm_num
    linarith
  · have h1 : -(π / 4) ≤ (-(3141592653 / 4000000000) : ℝ) := by linarith
    have h2 := Real.exp_le_exp.2 h1
    have habs : |(-(3141592653 / 4000000000) : ℝ)| = 3141592653 / 4000000000 := by
      rw [abs_neg, abs_of_nonneg (by norm_num)]
    have h3 := Real.exp_bound (x := -(3141592653 / 4000000000)) (by rw [habs]; norm_num)
      (n := 12) (by norm_num)
    rw [habs] at h3
    have h4 := (abs_le.1 h3).2
    have h5 : (∑ m ∈ Finset.range 12, (-(3141592653 / 4000000000) : ℝ) ^ m / (m.factorial : ℝ))
          + (3141592653 / 4000000000) ^ 12
            * (((12 : ℕ).succ : ℝ) / ((Nat.factorial 12 : ℝ) * (12 : ℕ))) ≤
        (4559381278494 : ℝ) / 10 ^ 13 := by
      simp only [Finset.sum_range_succ, Finset.sum_range_zero, Nat.factorial]
      norm_num
    linarith

theorem exp_neg_two_pi_bounds :
    (18674427 : ℝ) / 10 ^ 10 ≤ Real.exp (-(2 * π)) ∧
      Real.exp (-(2 * π)) ≤ 18674428 / 10 ^ 10 := by
  obtain ⟨hl, hu⟩ := exp_neg_pi_div_four_bounds
  have e8 : Real.exp (-(2 * π)) = Real.exp (-(π / 4)) ^ 8 := by
    rw [← Real.exp_natCast_mul]
    congr 1
    push_cast
    ring
  rw [e8]
  constructor
  · exact le_trans (by norm_num) (pow_le_pow_left₀ (by norm_num) hl 8)
  · exact le_trans (pow_le_pow_left₀ (Real.exp_pos _).le hu 8) (by norm_num)

end Conway99LP

#print axioms Conway99LP.trig_seven
#print axioms Conway99LP.exp_neg_two_pi_bounds
#print axioms Conway99LP.pi_bounds9
