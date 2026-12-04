import LPCert5a

/-!
# The degree 23 linear programming certificate (§19 of the note): the verified statements

With `certP = ∑ a_k X^k` the polynomial of degree 23 of `lp/certificate5_frozen.json`
(`LPCert5a.lean`), `α = 9/20`, `h = 22` (everything in the namespace `Conway99LP.C5`):

* `certP_eval_zero` : `certP(0) = 1`;
* `certP_nonpos` : `certP ≤ 0` on `[1099/25, ∞)`;
* `certQ_nonneg` : `dualPoly 22 (9/20) certP ≥ 0` on `[0, ∞)` (`certQ_eq` gives the dual
  polynomial explicitly);
* `cert_value5` : the lower bound of the sum over the known dual vectors (supports of size `≤ 4`
  and the mixed vectors of support 5).

The sign conditions are Taylor shift certificates checked by the reflective checker of
`LPCert1.lean`.  For the value: `3.141592 < π < 3.141593`, so that `π m / 63` lies in an interval
on which the Taylor shift gives a positive lower bound `qLow m / certKZ` of the dual polynomial,
and `exp(-(π m/63)/(9/20)) = exp(-40π/567)^(m/2) ≥ (8012124502/10^10)^(m/2)` (`m` even); what
remains is an inequality between integers (`key5`; the ratio of its two sides is `1.1002...`).
-/

open Polynomial

namespace Conway99LP.C5

/-! ## The sign conditions -/

theorem certP_eval (x : ℝ) : certP.eval x = evalL certPN x / 10 ^ 60 := by
  rw [certP, eval_polyM, certCoeffs_eq, evalQ_map_div]
  norm_num

theorem certP_eval_zero : certP.eval 0 = 1 := by
  have h : ∀ (a : ℚ) (l : List ℚ), evalQ (a :: l) 0 = a := fun a l => by
    simp [evalQ]
  rw [certP, eval_polyM, pow_zero, one_mul, certCoeffs, h]
  norm_num

theorem certP_nonpos {x : ℝ} (hx : (1099 : ℝ) / 25 ≤ x) : certP.eval x ≤ 0 := by
  have h1 : 0 ≤ evalL (scaleL 1600 (smulL (-1) certPN)) (((1600 : ℤ) : ℝ) * x) :=
    checkRay_sound _ _ _ checkP (by push_cast; linarith)
  have h2 := evalL_scaleL 1600 (smulL (-1) certPN) x
  rw [evalL_smulL] at h2
  have h3 : (0 : ℝ) < ((1600 : ℤ) : ℝ) ^ (smulL (-1) certPN).length := by positivity
  have h4 : 0 ≤ ((1600 : ℤ) : ℝ) ^ (smulL (-1) certPN).length
      * (((-1 : ℤ) : ℝ) * evalL certPN x) := by
    rw [← h2]
    exact mul_nonneg h1 (by norm_num)
  have h5 : 0 ≤ ((-1 : ℤ) : ℝ) * evalL certPN x := nonneg_of_mul_nonneg_right h4 h3
  rw [certP_eval]
  have h6 : evalL certPN x ≤ 0 := by
    push_cast at h5
    linarith
  exact div_nonpos_of_nonpos_of_nonneg h6 (by positivity)

/-- The dual polynomial in terms of the integer list `certQL`. -/
theorem certQ_eval (y : ℝ) :
    (dualPoly 22 (9 / 20) certP).eval y * (10 ^ 60 * 9 ^ 24)
      = evalL certQL ((20 : ℝ) / 9 * y) * 9 := by
  have h := dualPoly_polyM_eval (10 ^ 60) (by norm_num) certPN y
  rw [← certCoeffs_eq, certQL_eq] at h
  have hlen : certPN.length = 24 := by decide
  rw [hlen] at h
  rw [certP, ← h]
  norm_num

/-- The dual polynomial itself: `q(Y) = (∑_j certQL_j ((20/9) Y)^j) / (10^60 9^23)`. -/
theorem certQ_eq : dualPoly 22 (9 / 20) certP
    = C ((10 ^ 60 * 9 ^ 23 : ℝ)⁻¹) * (polyL certQL).comp (C ((20 : ℝ) / 9) * X) := by
  refine Polynomial.funext fun y => ?_
  have h := certQ_eval y
  rw [eval_mul, eval_C, eval_comp, eval_mul, eval_C, eval_X, eval_polyL]
  rw [inv_mul_eq_div, eq_div_iff (by positivity)]
  linarith

theorem certQ_nonneg {y : ℝ} (hy : 0 ≤ y) : 0 ≤ (dualPoly 22 (9 / 20) certP).eval y := by
  have hz : (0 : ℝ) ≤ 20 / 9 * y := by positivity
  have h1 : 0 ≤ evalL (scaleL 256 certQL) (((256 : ℤ) : ℝ) * ((20 : ℝ) / 9 * y)) :=
    checkRay_sound _ _ _ checkQ (by push_cast; positivity)
  have h2 := evalL_scaleL 256 certQL ((20 : ℝ) / 9 * y)
  have h3 : (0 : ℝ) < ((256 : ℤ) : ℝ) ^ certQL.length := by positivity
  have h4 : 0 ≤ ((256 : ℤ) : ℝ) ^ certQL.length * evalL certQL ((20 : ℝ) / 9 * y) := by
    rw [← h2]
    exact mul_nonneg h1 (by norm_num)
  have h5 : 0 ≤ evalL certQL ((20 : ℝ) / 9 * y) := nonneg_of_mul_nonneg_right h4 h3
  have h6 := certQ_eval y
  have h7 : 0 ≤ (dualPoly 22 (9 / 20) certP).eval y * (10 ^ 60 * 9 ^ 24) := by
    rw [h6]
    positivity
  exact nonneg_of_mul_nonneg_left h7 (by positivity)

/-! ## The values on the known dual vectors -/

open Real in
/-- The term of the dual vectors of norm `m / 63`. -/
noncomputable def certTerm (m : ℤ) : ℝ :=
  (dualPoly 22 (9 / 20) certP).eval (π * m / 63) * Real.exp (-(π * m / 63) / (9 / 20))

/-- `exp(-40π/567) = 0.801212469... ≥ 0.8012124502`. -/
theorem exp_rho : (8012124502 : ℝ) / 10000000000 ≤ Real.exp (-(40 * Real.pi / 567)) := by
  have hpi : Real.pi < 3141593 / 1000000 := by
    have := Real.pi_lt_d6
    norm_num at this ⊢
    linarith
  have h1 : -(40 * (3141593 / 1000000) / 567 : ℝ) ≤ -(40 * Real.pi / 567) := by linarith
  have h2 := Real.exp_le_exp.2 h1
  have habs : |(-(40 * (3141593 / 1000000) / 567) : ℝ)| = 40 * (3141593 / 1000000) / 567 := by
    rw [abs_neg, abs_of_nonneg (by norm_num)]
  have h3 := Real.exp_bound (x := -(40 * (3141593 / 1000000) / 567)) (by rw [habs]; norm_num)
    (n := 10) (by norm_num)
  rw [habs] at h3
  have h4 := (abs_le.1 h3).1
  have h5 : (8012124502 : ℝ) / 10000000000 ≤
      (∑ m ∈ Finset.range 10, (-(40 * (3141593 / 1000000) / 567) : ℝ) ^ m / (m.factorial : ℝ))
        - (40 * (3141593 / 1000000) / 567) ^ 10
          * (((10 : ℕ).succ : ℝ) / ((Nat.factorial 10 : ℝ) * (10 : ℕ))) := by
    simp only [Finset.sum_range_succ, Finset.sum_range_zero, Nat.factorial]
    norm_num
  linarith

/-- The common denominator of the lower bounds of the dual polynomial. -/
def certKZ : ℤ := 28350000 ^ 23 * 10 ^ 60 * 9 ^ 23

theorem certKZ_pos : (0 : ℝ) < certKZ := by
  unfold certKZ
  positivity

/-- The common denominator `(10^10)^113` of the lower bounds `(8012124502/10^10)^(m/2)`,
`m ≤ 226`. -/
def certRZ : ℤ := 10000000000 ^ 113

theorem certRZ_pos : (0 : ℝ) < certRZ := by
  have h : (0 : ℤ) < certRZ := by decide +kernel
  exact_mod_cast h

theorem certRZ_eq {j : ℕ} (hj : j ≤ 113) :
    (certRZ : ℝ) = 10000000000 ^ j * 10000000000 ^ (113 - j) := by
  have h : certRZ = 10000000000 ^ j * 10000000000 ^ (113 - j) := by
    rw [certRZ, ← pow_add]
    congr 1
    omega
  rw [h]
  push_cast
  rfl

/-- `qLow m / certKZ` is the Taylor shift lower bound of the dual polynomial on
`[3.141592 m / 63, 3.141593 m / 63]` (in the variable `w = 28350000 (20/9) y`: on
`[3141592 m, 3141593 m]`). -/
def qLow (m : ℤ) : ℤ := lowerL m (shiftL (3141592 * m) (scaleL 28350000 certQL))

theorem certQ_pi_ge (m : ℤ) (hm : 0 ≤ m) :
    (qLow m : ℝ) ≤ certKZ * (dualPoly 22 (9 / 20) certP).eval (Real.pi * m / 63) := by
  have hmR : (0 : ℝ) ≤ m := by exact_mod_cast hm
  have hlo : (3141592 : ℝ) / 1000000 < Real.pi := by
    have := Real.pi_gt_d6
    norm_num at this ⊢
    linarith
  have hhi : Real.pi < 3141593 / 1000000 := by
    have := Real.pi_lt_d6
    norm_num at this ⊢
    linarith
  have A := evalL_scaleL 28350000 certQL ((20 : ℝ) / 9 * (Real.pi * m / 63))
  have B := certQ_eval (Real.pi * m / 63)
  have hw : ((28350000 : ℤ) : ℝ) * ((20 : ℝ) / 9 * (Real.pi * m / 63))
      = ((3141592 * m : ℤ) : ℝ) + (1000000 * Real.pi * m - 3141592 * m) := by
    push_cast
    ring
  have hu0 : (0 : ℝ) ≤ 1000000 * Real.pi * m - 3141592 * m := by
    have : 0 ≤ (m : ℝ) * (1000000 * Real.pi - 3141592) := mul_nonneg hmR (by linarith)
    linarith
  have hu1 : 1000000 * Real.pi * m - 3141592 * m ≤ (m : ℝ) := by
    have : 0 ≤ (m : ℝ) * (3141593 - 1000000 * Real.pi) := mul_nonneg hmR (by linarith)
    linarith
  have C := lowerL_le hm (shiftL (3141592 * m) (scaleL 28350000 certQL)) hu0 hu1
  rw [evalL_shiftL, ← hw] at C
  have hlen : certQL.length = 24 := by decide
  rw [hlen] at A
  generalize evalL (scaleL 28350000 certQL)
    (((28350000 : ℤ) : ℝ) * ((20 : ℝ) / 9 * (Real.pi * m / 63))) = E3 at A C
  generalize evalL certQL ((20 : ℝ) / 9 * (Real.pi * m / 63)) = EQ at A B
  generalize (dualPoly 22 (9 / 20) certP).eval (Real.pi * m / 63) = q at B ⊢
  simp only [Int.cast_ofNat] at A
  have hE : E3 = certKZ * q := by
    unfold certKZ
    push_cast
    linear_combination (1 / 28350000 : ℝ) * A - ((28350000 : ℝ) ^ 23 / 9) * B
  rw [← hE]
  exact C

/-- The conditions on `m` used in the lower bound of `certTerm m`. -/
def termOK (m : ℤ) : Bool :=
  decide (0 ≤ m) && decide (m % 2 = 0) && decide (m ≤ 226) && decide (0 ≤ qLow m)

/-- `termLB m / (certKZ * certRZ)` is a lower bound of `certTerm m`. -/
def termLB (m : ℤ) : ℤ :=
  qLow m * 8012124502 ^ (m / 2).toNat * 10000000000 ^ (113 - (m / 2).toNat)

theorem certTerm_ge (m : ℤ) (h : termOK m = true) :
    (termLB m : ℝ) / (certKZ * certRZ) ≤ certTerm m := by
  simp only [termOK, Bool.and_eq_true, decide_eq_true_eq] at h
  obtain ⟨⟨⟨hm0, hpar⟩, hmax⟩, hq0⟩ := h
  obtain ⟨j, hj⟩ : ∃ j : ℕ, j = (m / 2).toNat := ⟨_, rfl⟩
  have hjm : m = 2 * (j : ℤ) := by omega
  have hj90 : j ≤ 113 := by omega
  have hmR : (m : ℝ) = 2 * (j : ℝ) := by exact_mod_cast hjm
  have hK := certKZ_pos
  have hq := certQ_pi_ge m hm0
  have hexp : Real.exp (-(Real.pi * m / 63) / (9 / 20))
      = Real.exp (-(40 * Real.pi / 567)) ^ j := by
    rw [← Real.exp_natCast_mul, hmR]
    congr 1
    ring
  have hpow : ((8012124502 : ℝ) / 10000000000) ^ j ≤ Real.exp (-(40 * Real.pi / 567)) ^ j :=
    pow_le_pow_left₀ (by norm_num) exp_rho j
  have hq0R : (0 : ℝ) ≤ qLow m := by exact_mod_cast hq0
  have hT : (termLB m : ℝ) / (certKZ * certRZ)
      = (qLow m : ℝ) / certKZ * ((8012124502 : ℝ) / 10000000000) ^ j := by
    rw [termLB, ← hj, certRZ_eq hj90, div_pow]
    push_cast
    field_simp
  have hq' : (qLow m : ℝ) / certKZ ≤ (dualPoly 22 (9 / 20) certP).eval (Real.pi * m / 63) := by
    rw [div_le_iff₀' hK]
    exact hq
  have hq'0 : (0 : ℝ) ≤ (qLow m : ℝ) / certKZ := div_nonneg hq0R hK.le
  rw [hT, certTerm, hexp]
  exact mul_le_mul hq' hpow (by positivity) (hq'0.trans hq')

/-- The numerator of the lower bound of `tableSum t certTerm`. -/
def tableLB (t : List (ℤ × ℕ)) : ℤ := (t.map fun r => (r.2 : ℤ) * termLB r.1).sum

/-- All the `m` of the table satisfy `termOK`. -/
def tableOK (t : List (ℤ × ℕ)) : Bool := t.all fun r => termOK r.1

theorem tableSum_ge (t : List (ℤ × ℕ)) (h : tableOK t = true) :
    (tableLB t : ℝ) / (certKZ * certRZ) ≤ tableSum t certTerm := by
  induction t with
  | nil => simp [tableLB, tableSum]
  | cons r t ih =>
    simp only [tableOK, List.all_cons, Bool.and_eq_true] at h
    have h1 := certTerm_ge r.1 h.1
    have h2 := ih h.2
    have h3 : (0 : ℝ) ≤ (r.2 : ℝ) := Nat.cast_nonneg _
    have h4 := mul_le_mul_of_nonneg_left h1 h3
    have e1 : tableLB (r :: t) = (r.2 : ℤ) * termLB r.1 + tableLB t := by
      simp [tableLB]
    have e2 : tableSum (r :: t) certTerm = (r.2 : ℝ) * certTerm r.1 + tableSum t certTerm := by
      simp [tableSum]
    rw [e1, e2, Int.cast_add, Int.cast_mul, Int.cast_natCast, add_div, mul_div_assoc]
    exact add_le_add h4 h2

theorem value_aux {a K R L : ℤ} {S : ℝ} (hK : (0 : ℝ) < K) (hR : (0 : ℝ) < R)
    (hkey : a * 9 ^ 22 * (K * R) < 20 ^ 22 * L)
    (hS : (L : ℝ) / (K * R) ≤ S) : (a : ℝ) < ((9 : ℝ) / 20) ^ (-22 : ℤ) * S := by
  have e : ((9 : ℝ) / 20) ^ (-22 : ℤ) = 20 ^ 22 / 9 ^ 22 := by
    rw [zpow_neg, ← inv_zpow, inv_div, div_zpow]
    simp only [zpow_ofNat]
  have h9 : (0 : ℝ) < 9 ^ 22 := by positivity
  have hD : (0 : ℝ) < K * R := mul_pos hK hR
  have hk : (a : ℝ) * 9 ^ 22 * (K * R) < 20 ^ 22 * L := by
    have := (Int.cast_lt (R := ℝ)).2 hkey
    simpa only [Int.cast_mul, Int.cast_pow, Int.cast_ofNat] using this
  have h1 : (a : ℝ) < 20 ^ 22 / 9 ^ 22 * ((L : ℝ) / (K * R)) := by
    rw [div_mul_div_comm, lt_div_iff₀ (mul_pos h9 hD)]
    linarith
  have h2 : (20 : ℝ) ^ 22 / 9 ^ 22 * ((L : ℝ) / (K * R)) ≤ 20 ^ 22 / 9 ^ 22 * S :=
    mul_le_mul_of_nonneg_left hS (by positivity)
  rw [e]
  linarith

theorem tableOK1 : tableOK layerTable1 = true := by decide +kernel
theorem tableOK2 : tableOK layerTable2 = true := by decide +kernel
theorem tableOK3 : tableOK layerTable3 = true := by decide +kernel
theorem tableOK4 : tableOK layerTable4 = true := by decide +kernel

theorem tableOK5 : tableOK layerTable5 = true := by decide +kernel

theorem key5 : 3 * 7 ^ 14 * 9 ^ 22 * (certKZ * certRZ)
    < 20 ^ 22 * (tableLB layerTable1 + tableLB layerTable2 + tableLB layerTable3
      + tableLB layerTable4 + tableLB layerTable5) := by
  decide +kernel

theorem cert_value5 :
    3 * 7 ^ 14 < ((9 : ℝ) / 20) ^ (-22 : ℤ) *
      (tableSum layerTable1 certTerm + tableSum layerTable2 certTerm
        + tableSum layerTable3 certTerm + tableSum layerTable4 certTerm
        + tableSum layerTable5 certTerm) := by
  have h1 := tableSum_ge _ tableOK1
  have h2 := tableSum_ge _ tableOK2
  have h3 := tableSum_ge _ tableOK3
  have h4 := tableSum_ge _ tableOK4
  have h5 := tableSum_ge _ tableOK5
  have h := value_aux certKZ_pos certRZ_pos key5 (S := tableSum layerTable1 certTerm
      + tableSum layerTable2 certTerm + tableSum layerTable3 certTerm
      + tableSum layerTable4 certTerm + tableSum layerTable5 certTerm) (by
    rw [Int.cast_add, Int.cast_add, Int.cast_add, Int.cast_add, add_div, add_div, add_div,
      add_div]
    exact add_le_add (add_le_add (add_le_add (add_le_add h1 h2) h3) h4) h5)
  simpa only [Int.cast_mul, Int.cast_pow, Int.cast_ofNat] using h

end Conway99LP.C5

#print axioms Conway99LP.C5.certP_eval_zero
#print axioms Conway99LP.C5.certP_nonpos
#print axioms Conway99LP.C5.certQ_eq
#print axioms Conway99LP.C5.certQ_nonneg
#print axioms Conway99LP.C5.cert_value5
