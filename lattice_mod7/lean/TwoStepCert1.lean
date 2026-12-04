import LPCert1
import TwoStep4

/-!
# Generic certificate checker lemmas for the two-step linear programming bound

No data.  Polynomials in `X` are given by integer coefficient lists in the variable `u = X/7` with a
common denominator `D` (`polyU a D = (∑ a_i (X/7)^i) / D`).

* `dualU a k = ∑_i a_i lagL (k+i)`: `dualPoly 22 (1/7) (polyU a D) (y) = evalL (dualU a 0) (7y) / D`
  (`eval_dualPoly_polyU`), `wPoly (polyU a D) = polyU (dualU a 0) D` (`wPoly_polyU`);
* `twoF_polyU`: the function `twoF` of three such polynomials in terms of `evalL`;
* `corner_le`: `A + c B + s C ≤ 0` on a rectangle of `(c, s)` from the four corners;
* `ray_nonpos`, `ray_nonneg`: Taylor shift certificates on a ray `[c/d, ∞)`;
* `pointLB`, `pointLB_le`, `point_nonpos`, `point_nonneg`: certificates at a point `u` known only up
  to `d u ∈ [c, c + h]`.
-/

open Polynomial

namespace Conway99LP

open TwoStep

/-! ## The dual polynomial of a polynomial in `X/7` -/

/-- `∑_i a_i lagL (k+i)`. -/
def dualU : List ℤ → ℕ → List ℤ
  | [], _ => []
  | a :: l, k => addL (smulL a (lagL k)) (dualU l (k + 1))

/-- The polynomial `X ↦ (∑ a_i (X/7)^i) / D`. -/
noncomputable def polyU (a : List ℤ) (D : ℝ) : ℝ[X] := C D⁻¹ * (polyL a).comp (C (1/7 : ℝ) * X)

theorem eval_polyU (a : List ℤ) (D x : ℝ) : (polyU a D).eval x = evalL a (x / 7) / D := by
  rw [polyU, eval_mul, eval_C, eval_comp, eval_mul, eval_C, eval_X, eval_polyL,
    show (1/7 : ℝ) * x = x / 7 by ring]
  ring

/-- The generalized statement: the polynomial `(X/7)^k (∑ l_i (X/7)^i) / D` and `dualU l k`. -/
theorem sum_dualU (D y : ℝ) (l : List ℤ) (k : ℕ) :
    (C D⁻¹ * (C (1/7 : ℝ) * X) ^ k * (polyL l).comp (C (1/7 : ℝ) * X)).sum
        (fun j a => a * ((1 : ℝ) / 7)⁻¹ ^ j * (lag 22 j).eval (((1 : ℝ) / 7)⁻¹ * y))
      = evalL (dualU l k) (7 * y) / D := by
  induction l generalizing k with
  | nil => simp [polyL, dualU]
  | cons a l ih =>
    have h : C D⁻¹ * (C (1/7 : ℝ) * X) ^ k * (polyL (a :: l)).comp (C (1/7 : ℝ) * X)
        = monomial k (D⁻¹ * (1/7 : ℝ) ^ k * a)
          + C D⁻¹ * (C (1/7 : ℝ) * X) ^ (k + 1) * (polyL l).comp (C (1/7 : ℝ) * X) := by
      rw [← C_mul_X_pow_eq_monomial]
      simp only [polyL, add_comp, mul_comp, C_comp, X_comp, C_mul, C_pow]
      ring
    rw [h, sum_add_index _ _ _ (fun i => by simp) (fun i b₁ b₂ => by ring), ih,
      sum_monomial_index _ _ (by simp)]
    simp only [dualU, evalL_addL, evalL_smulL, lag_eq, eval_polyL]
    have h7 : ((1 : ℝ) / 7)⁻¹ = 7 := by norm_num
    have h2 : ((1 : ℝ) / 7) ^ k * 7 ^ k = 1 := by
      rw [← mul_pow]
      norm_num
    rw [h7]
    have h3 : D⁻¹ * ((1 : ℝ) / 7) ^ k * (a : ℝ) * 7 ^ k * evalL (lagL k) (7 * y)
        = (a : ℝ) * evalL (lagL k) (7 * y) * D⁻¹ * (((1 : ℝ) / 7) ^ k * 7 ^ k) := by
      ring
    rw [h3, h2]
    ring

theorem eval_dualPoly_polyU (a : List ℤ) (D y : ℝ) :
    (dualPoly 22 (1/7) (polyU a D)).eval y = evalL (dualU a 0) (7 * y) / D := by
  rw [eval_dualPoly, ← sum_dualU D y a 0, polyU, pow_zero, mul_one]

theorem wPoly_polyU (a : List ℤ) (D : ℝ) : wPoly (polyU a D) = polyU (dualU a 0) D := by
  refine Polynomial.funext fun x => ?_
  rw [eval_wPoly, eval_dualPoly_polyU, eval_polyU, show 7 * (x / 49) = x / 7 by ring]

theorem twoF_polyU (a0 ac as : List ℤ) (D x : ℝ) :
    twoF (polyU a0 D) (polyU ac D) (polyU as D) x =
      (evalL a0 (x / 7) + Real.cos (x / 7) * evalL (addL ac (dualU ac 0)) (x / 7)
        + Real.sin (x / 7) * evalL (addL as (smulL (-1) (dualU as 0))) (x / 7)) / D := by
  rw [twoF, wPoly_polyU, wPoly_polyU, eval_add, eval_sub]
  simp only [eval_polyU, evalL_addL, evalL_smulL]
  push_cast
  ring

/-! ## The trigonometric factors: corners of a rectangle -/

/-- An affine function which is `≤ 0` at the ends of an interval is `≤ 0` on the interval. -/
theorem affine_le {α β t1 t2 t : ℝ} (h1 : t1 ≤ t) (h2 : t ≤ t2)
    (e1 : α + t1 * β ≤ 0) (e2 : α + t2 * β ≤ 0) : α + t * β ≤ 0 := by
  rcases le_total 0 β with hb | hb
  · have := mul_le_mul_of_nonneg_right h2 hb
    linarith
  · have := mul_le_mul_of_nonpos_right h1 hb
    linarith

/-- `K a0 + c bc + s bs`. -/
def cornerL (a0 bc bs : List ℤ) (K c s : ℤ) : List ℤ :=
  addL (addL (smulL K a0) (smulL c bc)) (smulL s bs)

theorem evalL_cornerL (a0 bc bs : List ℤ) (K c s : ℤ) (u : ℝ) :
    evalL (cornerL a0 bc bs K c s) u
      = (K : ℝ) * evalL a0 u + (c : ℝ) * evalL bc u + (s : ℝ) * evalL bs u := by
  rw [cornerL, evalL_addL, evalL_addL, evalL_smulL, evalL_smulL, evalL_smulL]

theorem corner_le (a0 bc bs : List ℤ) {K c1 c2 s1 s2 : ℤ} (hK : 0 < K) {c s u : ℝ}
    (hc1 : (c1 : ℝ) / K ≤ c) (hc2 : c ≤ (c2 : ℝ) / K) (hs1 : (s1 : ℝ) / K ≤ s) (hs2 : s ≤ (s2 : ℝ) / K)
    (h11 : evalL (cornerL a0 bc bs K c1 s1) u ≤ 0) (h12 : evalL (cornerL a0 bc bs K c1 s2) u ≤ 0)
    (h21 : evalL (cornerL a0 bc bs K c2 s1) u ≤ 0) (h22 : evalL (cornerL a0 bc bs K c2 s2) u ≤ 0) :
    evalL a0 u + c * evalL bc u + s * evalL bs u ≤ 0 := by
  have hK' : (0 : ℝ) < K := by exact_mod_cast hK
  rw [evalL_cornerL] at h11 h12 h21 h22
  have hc1' : (c1 : ℝ) ≤ K * c := by
    have := (div_le_iff₀ hK').1 hc1
    linarith
  have hc2' : (K : ℝ) * c ≤ c2 := by
    have := (le_div_iff₀ hK').1 hc2
    linarith
  have hs1' : (s1 : ℝ) ≤ K * s := by
    have := (div_le_iff₀ hK').1 hs1
    linarith
  have hs2' : (K : ℝ) * s ≤ s2 := by
    have := (le_div_iff₀ hK').1 hs2
    linarith
  -- in `s`, at the two ends of the `c` interval
  have e1 : ((K : ℝ) * evalL a0 u + (c1 : ℝ) * evalL bc u) + (K * s) * evalL bs u ≤ 0 :=
    affine_le hs1' hs2' h11 h12
  have e2 : ((K : ℝ) * evalL a0 u + (c2 : ℝ) * evalL bc u) + (K * s) * evalL bs u ≤ 0 :=
    affine_le hs1' hs2' h21 h22
  -- in `c`
  have e3 : ((K : ℝ) * evalL a0 u + (K * s) * evalL bs u) + (K * c) * evalL bc u ≤ 0 :=
    affine_le hc1' hc2' (by linarith) (by linarith)
  have e4 : (K : ℝ) * (evalL a0 u + c * evalL bc u + s * evalL bs u) ≤ 0 := by
    linarith
  by_contra hcon
  rw [not_le] at hcon
  have := mul_pos hK' hcon
  linarith

/-! ## Certificates on a ray -/

/-- Ray certificate for `l ≥ 0` on `[c/d, ∞)`. -/
theorem ray_nonneg (l : List ℤ) (d c : ℤ) (hd : 0 < d) (hs : List ℤ)
    (h : checkRay (scaleL d l) c hs = true) {u : ℝ} (hu : (c : ℝ) / d ≤ u) : 0 ≤ evalL l u := by
  have hd' : (0 : ℝ) < d := by exact_mod_cast hd
  have hcu : (c : ℝ) ≤ d * u := by
    have := (div_le_iff₀ hd').1 hu
    linarith
  have h1 : 0 ≤ evalL (scaleL d l) ((d : ℝ) * u) := checkRay_sound _ _ _ h hcu
  have h2 := evalL_scaleL d l u
  have h3 : (0 : ℝ) < (d : ℝ) ^ l.length := pow_pos hd' _
  have h4 : 0 ≤ (d : ℝ) ^ l.length * evalL l u := by
    rw [← h2]
    exact mul_nonneg h1 hd'.le
  exact nonneg_of_mul_nonneg_right h4 h3

/-- Ray certificate for `l ≤ 0` on `[c/d, ∞)`. -/
theorem ray_nonpos (l : List ℤ) (d c : ℤ) (hd : 0 < d) (hs : List ℤ)
    (h : checkRay (scaleL d (smulL (-1) l)) c hs = true) {u : ℝ} (hu : (c : ℝ) / d ≤ u) :
    evalL l u ≤ 0 := by
  have h1 := ray_nonneg (smulL (-1) l) d c hd hs h hu
  rw [evalL_smulL] at h1
  push_cast at h1
  linarith

/-! ## Certificates at a point known up to an interval -/

/-- Lower bound of `d^(len-1) * evalL l u` when `d u ∈ [c, c + h]`. -/
def pointLB (l : List ℤ) (d c h : ℤ) : ℤ := lowerL h (shiftL c (scaleL d l))

/-- `pointLB l d c h ≤ evalL (scaleL d l) (d u)` when `d u ∈ [c, c + h]` (no sign condition on
`d`). -/
theorem pointLB_le_scaleL (l : List ℤ) (d c h : ℤ) (hh : 0 ≤ h) {u : ℝ}
    (h1 : (c : ℝ) ≤ d * u) (h2 : (d : ℝ) * u ≤ c + h) :
    (pointLB l d c h : ℝ) ≤ evalL (scaleL d l) ((d : ℝ) * u) := by
  have h3 := lowerL_le hh (shiftL c (scaleL d l)) (sub_nonneg.2 h1)
    (by linarith : (d : ℝ) * u - c ≤ h)
  rwa [evalL_shiftL, add_sub_cancel] at h3

theorem pointLB_le (l : List ℤ) (d c h : ℤ) (hd : 0 ≤ d) (hh : 0 ≤ h) {u : ℝ}
    (h1 : (c : ℝ) ≤ d * u) (h2 : (d : ℝ) * u ≤ c + h) :
    (pointLB l d c h : ℝ) * d ≤ (d : ℝ) ^ l.length * evalL l u := by
  have hd' : (0 : ℝ) ≤ d := by exact_mod_cast hd
  rw [← evalL_scaleL]
  exact mul_le_mul_of_nonneg_right (pointLB_le_scaleL l d c h hh h1 h2) hd'

/-- The same lower bound without the extra factor `d` (for `d > 0`). -/
theorem pointLB_le' (l : List ℤ) (d c h : ℤ) (hd : 0 < d) (hh : 0 ≤ h) {u : ℝ}
    (h1 : (c : ℝ) ≤ d * u) (h2 : (d : ℝ) * u ≤ c + h) :
    (pointLB l d c h : ℝ) ≤ (d : ℝ) ^ (l.length - 1) * evalL l u := by
  have hd' : (0 : ℝ) < d := by exact_mod_cast hd
  cases l with
  | nil => simp [pointLB, scaleL, shiftL, lowerL]
  | cons a l =>
    have h3 := pointLB_le (a :: l) d c h hd.le hh h1 h2
    rw [List.length_cons, pow_succ, mul_right_comm] at h3
    rw [List.length_cons, Nat.add_sub_cancel]
    exact le_of_mul_le_mul_right h3 hd'

theorem point_nonneg (l : List ℤ) (d c h : ℤ) (hd : 0 < d) (hh : 0 ≤ h)
    (hok : 0 ≤ pointLB l d c h) {u : ℝ}
    (h1 : (c : ℝ) ≤ d * u) (h2 : (d : ℝ) * u ≤ c + h) : 0 ≤ evalL l u := by
  have hd' : (0 : ℝ) < d := by exact_mod_cast hd
  have hok' : (0 : ℝ) ≤ pointLB l d c h := by exact_mod_cast hok
  have h3 := pointLB_le l d c h hd.le hh h1 h2
  have h4 : 0 ≤ (d : ℝ) ^ l.length * evalL l u := (mul_nonneg hok' hd'.le).trans h3
  exact nonneg_of_mul_nonneg_right h4 (pow_pos hd' _)

/-- Pointwise certificate for `l ≤ 0` at a point `u` with `d u ∈ [c, c + h]`. -/
theorem point_nonpos (l : List ℤ) (d c h : ℤ) (hd : 0 < d) (hh : 0 ≤ h)
    (hok : 0 ≤ pointLB (smulL (-1) l) d c h) {u : ℝ}
    (h1 : (c : ℝ) ≤ d * u) (h2 : (d : ℝ) * u ≤ c + h) : evalL l u ≤ 0 := by
  have h3 := point_nonneg (smulL (-1) l) d c h hd hh hok h1 h2
  rw [evalL_smulL] at h3
  push_cast at h3
  linarith

end Conway99LP

#print axioms Conway99LP.twoF_polyU
#print axioms Conway99LP.eval_dualPoly_polyU
#print axioms Conway99LP.wPoly_polyU
#print axioms Conway99LP.corner_le
#print axioms Conway99LP.ray_nonpos
#print axioms Conway99LP.ray_nonneg
#print axioms Conway99LP.point_nonpos
#print axioms Conway99LP.point_nonneg
#print axioms Conway99LP.pointLB_le
#print axioms Conway99LP.pointLB_le'
