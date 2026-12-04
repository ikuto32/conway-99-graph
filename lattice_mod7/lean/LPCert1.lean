import LPDefs

/-!
# The linear programming certificate: a reflective checker on integer coefficient lists

General part (no data).  Polynomials are modelled by lists of integers (coefficients, lowest
degree first, a common denominator being kept outside):

* `evalL l x` : Horner evaluation at a real point; `polyL l` : the real polynomial;
* `addL`, `smulL`, `derivL`, `shiftL` (Taylor shift), `scaleL` (change of variable `x ↦ d x`);
* `lagL k` : the coefficient list of `lag 22 k` (`lag_eq`);
* `dualZ ns k` : the numerator of the dual polynomial (`dualZ_spec`, `dualPoly_polyM_eval`);
* `lowerL h b` : the lower bound `b₀ - ∑_{j ≥ 1} max(-b_j, 0) h^j` of `∑ b_j u^j` on `[0, h]`
  (`lowerL_le`);
* `checkRay l c hs` : the Taylor shift certificate of `l ≥ 0` on `[c, ∞)` with the nodes
  `c, c + h₁, c + h₁ + h₂, ...` (`checkRay_sound`).

All the facts about concrete data are then statements `f data = true` or `f data = data'` about
integers, proved by kernel evaluation in `LPCert2.lean` and `LPCert.lean`.
-/

open Polynomial

namespace Conway99LP

/-! ## Integer coefficient lists and their evaluation -/

/-- Horner evaluation of an integer coefficient list (lowest degree first) at a real point. -/
def evalL (l : List ℤ) (x : ℝ) : ℝ :=
  l.foldr (fun a acc => (a : ℝ) + x * acc) 0

@[simp] theorem evalL_nil (x : ℝ) : evalL [] x = 0 := rfl

@[simp] theorem evalL_cons (a : ℤ) (l : List ℤ) (x : ℝ) :
    evalL (a :: l) x = a + x * evalL l x := rfl

/-- Sum of two coefficient lists. -/
def addL : List ℤ → List ℤ → List ℤ
  | [], m => m
  | a :: l, [] => a :: l
  | a :: l, b :: m => (a + b) :: addL l m

theorem evalL_addL (l m : List ℤ) (x : ℝ) : evalL (addL l m) x = evalL l x + evalL m x := by
  induction l generalizing m with
  | nil => simp [addL]
  | cons a l ih =>
    cases m with
    | nil => simp [addL]
    | cons b m =>
      simp only [addL, evalL_cons, ih, Int.cast_add]
      ring

/-- Multiplication of a coefficient list by an integer. -/
def smulL (c : ℤ) : List ℤ → List ℤ
  | [] => []
  | a :: l => (c * a) :: smulL c l

theorem evalL_smulL (c : ℤ) (l : List ℤ) (x : ℝ) : evalL (smulL c l) x = c * evalL l x := by
  induction l with
  | nil => simp [smulL]
  | cons a l ih =>
    simp only [smulL, evalL_cons, ih, Int.cast_mul]
    ring

/-- `hornerStep c a s` is the coefficient list of `a + (c + u) s(u)`. -/
def hornerStep (c : ℤ) : ℤ → List ℤ → List ℤ
  | prev, [] => [prev]
  | prev, s :: ss => (prev + c * s) :: hornerStep c s ss

theorem evalL_hornerStep (c a : ℤ) (s : List ℤ) (u : ℝ) :
    evalL (hornerStep c a s) u = a + (c + u) * evalL s u := by
  induction s generalizing a with
  | nil => simp [hornerStep]
  | cons b s ih =>
    simp only [hornerStep, evalL_cons, ih, Int.cast_add, Int.cast_mul]
    ring

/-- Taylor shift: the coefficient list of `u ↦ l(c + u)`. -/
def shiftL (c : ℤ) : List ℤ → List ℤ
  | [] => []
  | a :: l => hornerStep c a (shiftL c l)

theorem evalL_shiftL (c : ℤ) (l : List ℤ) (u : ℝ) : evalL (shiftL c l) u = evalL l (c + u) := by
  induction l with
  | nil => simp [shiftL]
  | cons a l ih => simp only [shiftL, evalL_hornerStep, ih, evalL_cons]

/-- Change of variable: `scaleL d l` has the coefficients `l_j d^(n-1-j)` (`n` the length). -/
def scaleL (d : ℤ) : List ℤ → List ℤ
  | [] => []
  | a :: l => (a * d ^ l.length) :: scaleL d l

theorem evalL_scaleL (d : ℤ) (l : List ℤ) (x : ℝ) :
    evalL (scaleL d l) (d * x) * d = (d : ℝ) ^ l.length * evalL l x := by
  induction l with
  | nil => simp [scaleL]
  | cons a l ih =>
    have h : evalL (scaleL d (a :: l)) (d * x) * d
        = a * (d : ℝ) ^ l.length * d + d * x * (evalL (scaleL d l) (d * x) * d) := by
      simp only [scaleL, evalL_cons, Int.cast_mul, Int.cast_pow]
      ring
    rw [h, ih]
    simp only [List.length_cons, evalL_cons]
    ring

/-! ## Lower bounds on an interval and on a ray -/

/-- `∑_j min(b_j, 0) h^j`. -/
def negPartL (h : ℤ) : List ℤ → ℤ
  | [] => 0
  | b :: l => min b 0 + h * negPartL h l

theorem negPartL_nonpos {h : ℤ} (hh : 0 ≤ h) (l : List ℤ) : negPartL h l ≤ 0 := by
  induction l with
  | nil => simp [negPartL]
  | cons b l ih =>
    simp only [negPartL]
    have h1 : min b 0 ≤ 0 := min_le_right _ _
    have h2 : h * negPartL h l ≤ 0 := mul_nonpos_of_nonneg_of_nonpos hh ih
    omega

theorem negPartL_le {h : ℤ} (hh : 0 ≤ h) (l : List ℤ) {u : ℝ} (hu : 0 ≤ u) (huh : u ≤ h) :
    (negPartL h l : ℝ) ≤ evalL l u := by
  induction l with
  | nil => simp [negPartL]
  | cons b l ih =>
    simp only [negPartL, evalL_cons, Int.cast_add, Int.cast_mul, Int.cast_min, Int.cast_zero]
    have h0 : (negPartL h l : ℝ) ≤ 0 := by exact_mod_cast negPartL_nonpos hh l
    have h1 : min (b : ℝ) 0 ≤ b := min_le_left _ _
    have h2 : (h : ℝ) * negPartL h l ≤ u * negPartL h l :=
      mul_le_mul_of_nonpos_right huh h0
    have h3 : u * (negPartL h l : ℝ) ≤ u * evalL l u := mul_le_mul_of_nonneg_left ih hu
    linarith

/-- The lower bound `b₀ + ∑_{j ≥ 1} min(b_j, 0) h^j` of `∑ b_j u^j` on `[0, h]`. -/
def lowerL (h : ℤ) : List ℤ → ℤ
  | [] => 0
  | b :: l => b + h * negPartL h l

theorem lowerL_le {h : ℤ} (hh : 0 ≤ h) (l : List ℤ) {u : ℝ} (hu : 0 ≤ u) (huh : u ≤ h) :
    (lowerL h l : ℝ) ≤ evalL l u := by
  cases l with
  | nil => simp [lowerL]
  | cons b l =>
    simp only [lowerL, evalL_cons, Int.cast_add, Int.cast_mul]
    have h0 : (negPartL h l : ℝ) ≤ 0 := by exact_mod_cast negPartL_nonpos hh l
    have h2 : (h : ℝ) * negPartL h l ≤ u * negPartL h l :=
      mul_le_mul_of_nonpos_right huh h0
    have h3 : u * (negPartL h l : ℝ) ≤ u * evalL l u :=
      mul_le_mul_of_nonneg_left (negPartL_le hh l hu huh) hu
    linarith

/-- All coefficients are nonnegative. -/
def allNonneg : List ℤ → Bool
  | [] => true
  | b :: l => decide (0 ≤ b) && allNonneg l

theorem evalL_nonneg_of_allNonneg {l : List ℤ} (hl : allNonneg l = true) {u : ℝ} (hu : 0 ≤ u) :
    0 ≤ evalL l u := by
  induction l with
  | nil => simp
  | cons b l ih =>
    simp only [allNonneg, Bool.and_eq_true, decide_eq_true_eq] at hl
    have h1 : (0 : ℝ) ≤ b := by exact_mod_cast hl.1
    have h2 := mul_nonneg hu (ih hl.2)
    simp only [evalL_cons]
    linarith

/-- The Taylor shift certificate of `l ≥ 0` on `[c, ∞)`: on `[c, c + h₁]`, `[c + h₁, c + h₁ + h₂]`,
... the lower bound `lowerL` of the shifted polynomial is nonnegative, and the polynomial shifted
to the last node has nonnegative coefficients. -/
def checkRay (l : List ℤ) : ℤ → List ℤ → Bool
  | c, [] => allNonneg (shiftL c l)
  | c, h :: hs => decide (0 ≤ h) && decide (0 ≤ lowerL h (shiftL c l)) && checkRay l (c + h) hs

theorem checkRay_sound (l : List ℤ) (c : ℤ) (hs : List ℤ) (hc : checkRay l c hs = true)
    {x : ℝ} (hx : (c : ℝ) ≤ x) : 0 ≤ evalL l x := by
  induction hs generalizing c with
  | nil =>
    simp only [checkRay] at hc
    have := evalL_nonneg_of_allNonneg hc (sub_nonneg.2 hx)
    rwa [evalL_shiftL, add_sub_cancel] at this
  | cons h hs ih =>
    simp only [checkRay, Bool.and_eq_true, decide_eq_true_eq] at hc
    obtain ⟨⟨hh, hlow⟩, hrest⟩ := hc
    by_cases hxh : x ≤ c + h
    · have h1 := lowerL_le hh (shiftL c l) (sub_nonneg.2 hx) (by linarith : x - c ≤ h)
      rw [evalL_shiftL, add_sub_cancel] at h1
      have h2 : (0 : ℝ) ≤ lowerL h (shiftL c l) := by exact_mod_cast hlow
      linarith
    · refine ih (c + h) hrest ?_
      push_cast
      linarith

/-! ## The polynomial of a list, derivatives, and the polynomials `lag 22 k` -/

/-- The real polynomial with the given integer coefficient list (Horner form). -/
noncomputable def polyL : List ℤ → ℝ[X]
  | [] => 0
  | a :: l => C (a : ℝ) + X * polyL l

theorem eval_polyL (l : List ℤ) (x : ℝ) : (polyL l).eval x = evalL l x := by
  induction l with
  | nil => simp [polyL]
  | cons a l ih => simp [polyL, ih]

theorem polyL_addL (l m : List ℤ) : polyL (addL l m) = polyL l + polyL m := by
  induction l generalizing m with
  | nil => simp [addL, polyL]
  | cons a l ih =>
    cases m with
    | nil => simp [addL, polyL]
    | cons b m =>
      simp only [addL, polyL, ih, Int.cast_add, C_add]
      ring

theorem polyL_smulL (c : ℤ) (l : List ℤ) : polyL (smulL c l) = C (c : ℝ) * polyL l := by
  induction l with
  | nil => simp [smulL, polyL]
  | cons a l ih =>
    simp only [smulL, polyL, ih, Int.cast_mul, C_mul]
    ring

/-- The coefficient list of the derivative. -/
def derivL : List ℤ → List ℤ
  | [] => []
  | _ :: l => addL l (0 :: derivL l)

theorem polyL_derivL (l : List ℤ) : polyL (derivL l) = derivative (polyL l) := by
  induction l with
  | nil => simp [derivL, polyL]
  | cons a l ih =>
    simp only [derivL, polyL_addL, polyL, ih, Int.cast_zero, C_0, zero_add, derivative_add,
      derivative_C, derivative_mul, derivative_X, one_mul]

/-- One step of the recursion of `lag 22`: `(k + 22 - X) L + X L'`. -/
def lagStep (k : ℕ) (L : List ℤ) : List ℤ :=
  addL (addL (smulL ((k : ℤ) + 22) L) (0 :: smulL (-1) L)) (0 :: derivL L)

/-- The coefficient list of `lag 22 k`. -/
def lagL : ℕ → List ℤ
  | 0 => [1]
  | k + 1 => lagStep k (lagL k)

theorem lag_eq (k : ℕ) : lag 22 k = polyL (lagL k) := by
  induction k with
  | zero => simp [lag, lagL, polyL]
  | succ k ih =>
    simp only [lag, lagL, lagStep, polyL_addL, polyL, polyL_smulL, polyL_derivL, ← ih,
      Int.cast_add, Int.cast_natCast, Int.cast_ofNat, Int.cast_neg, Int.cast_one, Int.cast_zero,
      C_0, zero_add, C_neg, C_1]
    ring

/-! ## Polynomials with rational coefficients and the dual polynomial -/

/-- `polyM l k = ∑_i l_i X^(k+i)`; `polyM l 0` is the polynomial with coefficient list `l`. -/
noncomputable def polyM : List ℚ → ℕ → ℝ[X]
  | [], _ => 0
  | a :: l, k => C (a : ℝ) * X ^ k + polyM l (k + 1)

/-- `sumM g l k = ∑_i g (k + i) l_i`. -/
def sumM (g : ℕ → ℝ → ℝ) : List ℚ → ℕ → ℝ
  | [], _ => 0
  | a :: l, k => g k a + sumM g l (k + 1)

theorem polyM_sum (g : ℕ → ℝ → ℝ) (h0 : ∀ k, g k 0 = 0)
    (hadd : ∀ k a b, g k (a + b) = g k a + g k b) (l : List ℚ) (k : ℕ) :
    (polyM l k).sum g = sumM g l k := by
  induction l generalizing k with
  | nil => simp [polyM, sumM]
  | cons a l ih =>
    rw [polyM, sumM, sum_add_index _ _ _ h0 hadd, ih, C_mul_X_pow_eq_monomial,
      sum_monomial_index _ _ (h0 k)]

theorem eval_dualPoly (h α : ℝ) (p : ℝ[X]) (y : ℝ) :
    (dualPoly h α p).eval y = p.sum fun k a => a * α⁻¹ ^ k * (lag h k).eval (α⁻¹ * y) := by
  rw [dualPoly, eval_sum]
  simp only [eval_mul, eval_C, eval_comp, eval_X]

theorem eval_dualPoly_polyM (h α : ℝ) (l : List ℚ) (y : ℝ) :
    (dualPoly h α (polyM l 0)).eval y
      = sumM (fun k a => a * α⁻¹ ^ k * (lag h k).eval (α⁻¹ * y)) l 0 := by
  rw [eval_dualPoly]
  exact polyM_sum _ (fun k => by simp) (fun k a b => by ring) l 0

/-- Horner evaluation of a rational coefficient list. -/
def evalQ (l : List ℚ) (x : ℝ) : ℝ :=
  l.foldr (fun a acc => (a : ℝ) + x * acc) 0

theorem eval_polyM (l : List ℚ) (k : ℕ) (x : ℝ) : (polyM l k).eval x = x ^ k * evalQ l x := by
  induction l generalizing k with
  | nil => simp [polyM, evalQ]
  | cons a l ih =>
    have h : evalQ (a :: l) x = a + x * evalQ l x := rfl
    simp only [polyM, eval_add, eval_mul, eval_C, eval_pow, eval_X, ih, h]
    ring

theorem evalQ_map_div (D : ℚ) (ns : List ℤ) (x : ℝ) :
    evalQ (ns.map fun n : ℤ => (n : ℚ) / D) x = evalL ns x / D := by
  induction ns with
  | nil => simp [evalQ]
  | cons n ns ih =>
    have h : evalQ ((n : ℚ) / D :: ns.map fun n : ℤ => (n : ℚ) / D) x
        = ((n : ℚ) / D : ℚ) + x * evalQ (ns.map fun n : ℤ => (n : ℚ) / D) x := rfl
    simp only [List.map_cons, h, ih, evalL_cons]
    push_cast
    ring

/-- The numerator of the dual polynomial in the variable `z = (20/9) y`:
`dualZ ns k = ∑_i ns_i 20^(k+i) 9^(n-1-i) lagL (k+i)` (`n` the length of `ns`). -/
def dualZ : List ℤ → ℕ → List ℤ
  | [], _ => []
  | n :: ns, k => addL (smulL (n * 20 ^ k * 9 ^ ns.length) (lagL k)) (dualZ ns (k + 1))

theorem dualZ_spec (D : ℚ) (hD : D ≠ 0) (z : ℝ) (ns : List ℤ) (k : ℕ) :
    sumM (fun j a => a * ((9 : ℝ) / 20)⁻¹ ^ j * (lag 22 j).eval z)
        (ns.map fun n : ℤ => (n : ℚ) / D) k * (D * 9 ^ (k + ns.length))
      = evalL (dualZ ns k) z * 9 := by
  have hD' : (D : ℝ) ≠ 0 := by exact_mod_cast hD
  induction ns generalizing k with
  | nil => simp [sumM, dualZ]
  | cons n ns ih =>
    have h1 := ih (k + 1)
    simp only [List.map_cons, sumM, dualZ, evalL_addL, evalL_smulL, List.length_cons, lag_eq,
      eval_polyL] at h1 ⊢
    rw [add_mul, add_mul, ← h1]
    have h2 : ((9 : ℝ) / 20)⁻¹ ^ k * 9 ^ k = 20 ^ k := by
      rw [← mul_pow]
      norm_num
    have h3 : (((n : ℚ) / D : ℚ) : ℝ) * D = n := by
      push_cast
      field_simp
    have h4 : (((n : ℚ) / D : ℚ) : ℝ) * ((9 : ℝ) / 20)⁻¹ ^ k * evalL (lagL k) z
          * (D * 9 ^ (k + (ns.length + 1)))
        = ((((n : ℚ) / D : ℚ) : ℝ) * D) * (((9 : ℝ) / 20)⁻¹ ^ k * 9 ^ k) * 9 ^ ns.length
          * evalL (lagL k) z * 9 := by
      ring
    rw [h4, h2, h3]
    push_cast
    ring

/-- The dual polynomial of the polynomial with the coefficients `ns_i / D`, in terms of the
integer list `dualZ ns 0`. -/
theorem dualPoly_polyM_eval (D : ℚ) (hD : D ≠ 0) (ns : List ℤ) (y : ℝ) :
    (dualPoly 22 (9 / 20) (polyM (ns.map fun n : ℤ => (n : ℚ) / D) 0)).eval y
        * (D * 9 ^ ns.length)
      = evalL (dualZ ns 0) ((20 : ℝ) / 9 * y) * 9 := by
  rw [eval_dualPoly_polyM]
  have h := dualZ_spec D hD (((9 : ℝ) / 20)⁻¹ * y) ns 0
  rw [zero_add] at h
  rw [h]
  norm_num

end Conway99LP

#print axioms Conway99LP.checkRay_sound
#print axioms Conway99LP.lowerL_le
#print axioms Conway99LP.lag_eq
#print axioms Conway99LP.dualPoly_polyM_eval
