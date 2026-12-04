import Mathlib
import LPDefs5
import TwoStepCert1
import TrigSeven
import TwoStepCert30a

/-!
# The two-step certificate excluding `a = 30`: the verified statements

With `P0 = a0 / D0`, `PC = ac / D0`, `PS = aS / D0` (polynomials in `u = X / 7`, data in
`TwoStepCert30a.lean`), everything in the namespace `Conway99LP.C30`:

* `cert_neg` : `twoF P0 PC PS (2 π n) ≤ 0` for all natural numbers `n ≥ 8`;
* `cert_q` : `dualPoly 22 (1/7) P0 ≥ 0` at the points `2 π l / 7`, `l ≥ 1`;
* `cert_M`, `M_nonneg` : `twoF P0 PC PS (14 π) ≤ M`, `0 ≤ M`;
* `cert_value` : the value inequality, with the known dual vectors of `Λ` (`certTerm`).

Sign conditions: for `8 ≤ n < 30` pointwise (Taylor shift on the interval given by
`3.141592653 < π < 3.141592654`, at the four corners of the box of `(cos, sin)(2 π n / 7)` of
`TrigSeven.lean`); for `n ≥ 30` on the ray `u ≥ 1723/64` for each residue of `n` mod `7` and each
corner; the dual polynomial on the ray `z ≥ 402/64`.  All checks are `decide +kernel` on integers.
-/

open Polynomial
open scoped Real

namespace Conway99LP.C30

/-! ## The polynomials -/

noncomputable def P0 : ℝ[X] := polyU a0 D0
noncomputable def PC : ℝ[X] := polyU ac D0
noncomputable def PS : ℝ[X] := polyU aS D0

theorem bc_eq : addL ac (dualU ac 0) = bcL := by decide +kernel
theorem bs_eq : addL aS (smulL (-1) (dualU aS 0)) = bsL := by decide +kernel
theorem bq_eq : dualU a0 0 = bqL := by decide +kernel

theorem D0_pos : (0 : ℝ) < D0 := by
  have h : (0 : ℤ) < D0 := by decide +kernel
  exact_mod_cast h

theorem twoF_eq (x : ℝ) : twoF P0 PC PS x =
    (evalL a0 (x / 7) + Real.cos (x / 7) * evalL bcL (x / 7)
      + Real.sin (x / 7) * evalL bsL (x / 7)) / D0 := by
  rw [P0, PC, PS, twoF_polyU, bc_eq, bs_eq]

theorem Q_eq (y : ℝ) : (dualPoly 22 (1/7) P0).eval y = evalL bqL (7 * y) / D0 := by
  rw [P0, eval_dualPoly_polyU, bq_eq]

/-! ## The sign condition `twoF ≤ 0` at `2 π n`, `n ≥ 8` -/

/-- The polynomial `K a0 + c bc + s bs` with `K = 10^10`. -/
def cor (c s : ℤ) : List ℤ := cornerL a0 bcL bsL 10000000000 c s

def pointCheck (n : ℕ) (c s : ℤ) : Bool :=
  decide (0 ≤ pointLB (smulL (-1) (cor c s)) 7000000000 (2 * (n : ℤ) * 3141592653) (2 * (n : ℤ)))

def pointOK (n : ℕ) : Bool :=
  pointCheck n (trigBox (n % 7)).1 (trigBox (n % 7)).2.2.1 &&
  pointCheck n (trigBox (n % 7)).1 (trigBox (n % 7)).2.2.2 &&
  pointCheck n (trigBox (n % 7)).2.1 (trigBox (n % 7)).2.2.1 &&
  pointCheck n (trigBox (n % 7)).2.1 (trigBox (n % 7)).2.2.2

theorem pointOK_all : (List.range 30).all (fun n => decide (n < 8) || pointOK n) = true := by
  decide +kernel

def rayCheck (c s : ℤ) (hs : List ℤ) : Bool :=
  checkRay (scaleL 64 (smulL (-1) (cor c s))) 1723 hs

def rayOK (r : ℕ) : Bool :=
  rayCheck (trigBox r).1 (trigBox r).2.2.1 (rayNodes r 0) &&
  rayCheck (trigBox r).1 (trigBox r).2.2.2 (rayNodes r 1) &&
  rayCheck (trigBox r).2.1 (trigBox r).2.2.1 (rayNodes r 2) &&
  rayCheck (trigBox r).2.1 (trigBox r).2.2.2 (rayNodes r 3)

theorem rayOK_all : (List.range 7).all rayOK = true := by decide +kernel

theorem pi_lo : (3141592653 : ℝ) < 1000000000 * π := by
  have h := pi_bounds9.1
  rw [div_lt_iff₀ (by norm_num)] at h
  linarith

theorem pi_hi : 1000000000 * π < (3141592654 : ℝ) := by
  have h := pi_bounds9.2
  rw [lt_div_iff₀ (by norm_num)] at h
  linarith

theorem point_corner (n : ℕ) (c s : ℤ) (h : pointCheck n c s = true) :
    evalL (cor c s) (2 * π * n / 7) ≤ 0 := by
  have hn : (0 : ℝ) ≤ n := Nat.cast_nonneg n
  have h1 := pi_lo
  have h2 := pi_hi
  have e : ((7000000000 : ℤ) : ℝ) * (2 * π * n / 7) = 2 * (n : ℝ) * (1000000000 * π) := by
    push_cast
    ring
  simp only [pointCheck, decide_eq_true_eq] at h
  have hn2 : (0 : ℤ) ≤ 2 * (n : ℤ) := by positivity
  refine point_nonpos (cor c s) 7000000000 (2 * (n : ℤ) * 3141592653) (2 * (n : ℤ))
    (by norm_num) hn2 h ?_ ?_
  · clear h
    rw [e]
    push_cast
    nlinarith [mul_nonneg hn (sub_nonneg.2 h1.le)]
  · clear h
    rw [e]
    push_cast
    nlinarith [mul_nonneg hn (sub_nonneg.2 h2.le)]

theorem ray_corner (c s : ℤ) (hs : List ℤ) (h : rayCheck c s hs = true) {u : ℝ}
    (hu : (1723 : ℝ) / 64 ≤ u) : evalL (cor c s) u ≤ 0 :=
  ray_nonpos (cor c s) 64 1723 (by norm_num) hs h (by push_cast; exact hu)

theorem cert_neg (n : ℕ) (hn : 8 ≤ n) : twoF P0 PC PS (2 * π * n) ≤ 0 := by
  rw [twoF_eq]
  refine div_nonpos_of_nonpos_of_nonneg ?_ D0_pos.le
  obtain ⟨hc1, hc2, hs1, hs2⟩ := trig_seven n
  have hK : (((10000000000 : ℤ) : ℝ)) = 10 ^ 10 := by norm_num
  rw [← hK] at hc1 hc2 hs1 hs2
  have key : ∀ c s : ℤ,
      (c = (trigBox (n % 7)).1 ∧ s = (trigBox (n % 7)).2.2.1 ∧
        (pointCheck n c s = true ∨ rayCheck c s (rayNodes (n % 7) 0) = true)) ∨
      (c = (trigBox (n % 7)).1 ∧ s = (trigBox (n % 7)).2.2.2 ∧
        (pointCheck n c s = true ∨ rayCheck c s (rayNodes (n % 7) 1) = true)) ∨
      (c = (trigBox (n % 7)).2.1 ∧ s = (trigBox (n % 7)).2.2.1 ∧
        (pointCheck n c s = true ∨ rayCheck c s (rayNodes (n % 7) 2) = true)) ∨
      (c = (trigBox (n % 7)).2.1 ∧ s = (trigBox (n % 7)).2.2.2 ∧
        (pointCheck n c s = true ∨ rayCheck c s (rayNodes (n % 7) 3) = true)) →
      (n < 30 → pointCheck n c s = true) → (30 ≤ n → ∃ hs, rayCheck c s hs = true) →
      evalL (cor c s) (2 * π * n / 7) ≤ 0 := by
    intro c s _ hp hr
    by_cases h30 : n < 30
    · exact point_corner n c s (hp h30)
    · obtain ⟨hs, hh⟩ := hr (by omega)
      refine ray_corner c s hs hh ?_
      have h30' : (30 : ℝ) ≤ n := by exact_mod_cast (by omega : 30 ≤ n)
      have h1 := pi_lo
      nlinarith
  have hpt : n < 30 → pointOK n = true := by
    intro h30
    have h := List.all_eq_true.mp pointOK_all n (List.mem_range.mpr h30)
    have h8 : ¬ n < 8 := by omega
    simpa [h8] using h
  have hry : rayOK (n % 7) = true :=
    List.all_eq_true.mp rayOK_all (n % 7) (List.mem_range.mpr (Nat.mod_lt _ (by norm_num)))
  simp only [rayOK, Bool.and_eq_true] at hry
  obtain ⟨⟨⟨r1, r2⟩, r3⟩, r4⟩ := hry
  have hpt' : n < 30 → (pointCheck n (trigBox (n % 7)).1 (trigBox (n % 7)).2.2.1 = true ∧
      pointCheck n (trigBox (n % 7)).1 (trigBox (n % 7)).2.2.2 = true) ∧
      pointCheck n (trigBox (n % 7)).2.1 (trigBox (n % 7)).2.2.1 = true ∧
      pointCheck n (trigBox (n % 7)).2.1 (trigBox (n % 7)).2.2.2 = true := by
    intro h30
    have h := hpt h30
    simp only [pointOK, Bool.and_eq_true] at h
    exact ⟨⟨h.1.1.1, h.1.1.2⟩, h.1.2, h.2⟩
  have e : 2 * π * (n : ℝ) / 7 = 2 * π * n / 7 := rfl
  have hx : (2 * π * (n : ℝ)) / 7 = 2 * π * n / 7 := rfl
  exact corner_le a0 bcL bsL (K := 10000000000) (by norm_num) hc1 hc2 hs1 hs2
    (key _ _ (Or.inl ⟨rfl, rfl, Or.inr r1⟩) (fun h => (hpt' h).1.1) (fun _ => ⟨_, r1⟩))
    (key _ _ (Or.inr (Or.inl ⟨rfl, rfl, Or.inr r2⟩)) (fun h => (hpt' h).1.2) (fun _ => ⟨_, r2⟩))
    (key _ _ (Or.inr (Or.inr (Or.inl ⟨rfl, rfl, Or.inr r3⟩))) (fun h => (hpt' h).2.1)
      (fun _ => ⟨_, r3⟩))
    (key _ _ (Or.inr (Or.inr (Or.inr ⟨rfl, rfl, Or.inr r4⟩))) (fun h => (hpt' h).2.2)
      (fun _ => ⟨_, r4⟩))

/-! ## The sign condition of the dual polynomial -/

theorem checkQ : checkRay (scaleL 64 bqL) 402 nodesQ = true := by decide +kernel

theorem cert_q (l : ℕ) (hl : 1 ≤ l) : 0 ≤ (dualPoly 22 (1/7) P0).eval (2 * π * l / 7) := by
  rw [Q_eq]
  refine div_nonneg ?_ D0_pos.le
  refine ray_nonneg bqL 64 402 (by norm_num) nodesQ checkQ ?_
  have h1 : (1 : ℝ) ≤ l := by exact_mod_cast hl
  have h2 := pi_lo
  push_cast
  nlinarith

/-! ## The bound `M` of `twoF` at `14 π` -/

theorem Mub_ok : -Mub ≤ pointLB (smulL (-1) (addL a0 bcL)) 1000000000 (2 * 3141592653) 2
    ∧ 0 ≤ Mub := by decide +kernel

noncomputable def M : ℝ := (Mub : ℝ) / (1000000000 ^ 23 * D0)

theorem M_nonneg : 0 ≤ M := by
  have h : (0 : ℝ) ≤ Mub := by exact_mod_cast Mub_ok.2
  exact div_nonneg h (mul_nonneg (by positivity) D0_pos.le)

theorem cert_M : twoF P0 PC PS (14 * π) ≤ M := by
  rw [twoF_eq]
  have e : 14 * π / 7 = 2 * π := by ring
  rw [e, Real.cos_two_pi, Real.sin_two_pi, one_mul, zero_mul, add_zero, M, ← div_div]
  refine div_le_div_of_nonneg_right ?_ D0_pos.le
  have h1 := pi_lo
  have h2 := pi_hi
  have h := pointLB_le' (smulL (-1) (addL a0 bcL)) 1000000000 (2 * 3141592653) 2 (by norm_num)
    (by norm_num) (u := 2 * π) (by push_cast; linarith) (by push_cast; linarith)
  have hlen : (smulL (-1) (addL a0 bcL)).length - 1 = 23 := by decide +kernel
  rw [hlen, evalL_smulL, evalL_addL] at h
  have hM : ((-Mub : ℤ) : ℝ) ≤ pointLB (smulL (-1) (addL a0 bcL)) 1000000000 (2 * 3141592653) 2 := by
    exact_mod_cast Mub_ok.1
  generalize evalL a0 (2 * π) + evalL bcL (2 * π) = E at h ⊢
  rw [le_div_iff₀ (by positivity)]
  push_cast at h hM
  linarith

/-! ## The values on the known dual vectors -/

/-- The term of the dual vectors with `qf = m` (`18 ∣ m`), of squared norm `m / 63`. -/
noncomputable def certTerm (m : ℤ) : ℝ :=
  if (18 : ℤ) ∣ m then
    (dualPoly 22 (1/7) P0).eval (π * ((m : ℝ) / 63)) * Real.exp (-(7 * (π * ((m : ℝ) / 63))))
  else 0

/-- Lower bound of `(9 · 10^9)^23 · bq(π m / 9)`. -/
def qLow (m : ℤ) : ℤ := pointLB bqL 9000000000 (3141592653 * m) m

theorem Q_pi_ge (m : ℤ) (hm : 0 ≤ m) :
    (qLow m : ℝ) ≤ 9000000000 ^ 23 * evalL bqL (π * m / 9) := by
  have hmR : (0 : ℝ) ≤ m := by exact_mod_cast hm
  have h1 := pi_lo
  have h2 := pi_hi
  have e : ((9000000000 : ℤ) : ℝ) * (π * m / 9) = (m : ℝ) * (1000000000 * π) := by
    push_cast
    ring
  have h := pointLB_le' bqL 9000000000 (3141592653 * m) m (by norm_num) hm (u := π * m / 9)
    (by rw [e]; push_cast; nlinarith [mul_nonneg hmR (sub_nonneg.2 h1.le)])
    (by rw [e]; push_cast; nlinarith [mul_nonneg hmR (sub_nonneg.2 h2.le)])
  have hlen : bqL.length - 1 = 23 := by decide
  rw [hlen] at h
  simpa [qLow] using h

def KZ : ℤ := 9000000000 ^ 23 * D0

def RZ : ℤ := 10000000000 ^ 12

theorem KZ_pos : (0 : ℝ) < KZ := by
  have h := D0_pos
  unfold KZ
  push_cast
  positivity

theorem RZ_pos : (0 : ℝ) < RZ := by
  unfold RZ
  push_cast
  positivity

theorem RZ_eq {j : ℕ} (hj : j ≤ 12) : (RZ : ℝ) = 10000000000 ^ j * 10000000000 ^ (12 - j) := by
  have h : RZ = 10000000000 ^ j * 10000000000 ^ (12 - j) := by
    rw [RZ, ← pow_add]
    congr 1
    omega
  rw [h]
  push_cast
  rfl

def termOK (m : ℤ) : Bool :=
  decide (0 ≤ m) && decide (m ≤ 226) && (!decide ((18 : ℤ) ∣ m) || decide (0 ≤ qLow m))

def termLB (m : ℤ) : ℤ :=
  if (18 : ℤ) ∣ m then qLow m * 18674427 ^ (m / 18).toNat * 10000000000 ^ (12 - (m / 18).toNat)
  else 0

theorem certTerm_ge (m : ℤ) (h : termOK m = true) :
    (termLB m : ℝ) / (KZ * RZ) ≤ certTerm m := by
  simp only [termOK, Bool.and_eq_true, Bool.or_eq_true, Bool.not_eq_true', decide_eq_true_eq,
    decide_eq_false_iff_not] at h
  obtain ⟨⟨hm0, hmax⟩, hq0⟩ := h
  by_cases h18 : (18 : ℤ) ∣ m
  · have hq0 : 0 ≤ qLow m := hq0.resolve_left (fun h => h h18)
    obtain ⟨j, hj⟩ : ∃ j : ℕ, j = (m / 18).toNat := ⟨_, rfl⟩
    have hjm : m = 18 * (j : ℤ) := by omega
    have hj12 : j ≤ 12 := by omega
    have hmR : (m : ℝ) = 18 * (j : ℝ) := by exact_mod_cast hjm
    have hK := KZ_pos
    have hD := D0_pos
    have hq := Q_pi_ge m hm0
    have hexp : Real.exp (-(7 * (π * ((m : ℝ) / 63)))) = Real.exp (-(2 * π)) ^ j := by
      rw [← Real.exp_natCast_mul, hmR]
      congr 1
      ring
    have hpow : ((18674427 : ℝ) / 10 ^ 10) ^ j ≤ Real.exp (-(2 * π)) ^ j :=
      pow_le_pow_left₀ (by norm_num) exp_neg_two_pi_bounds.1 j
    have hq0R : (0 : ℝ) ≤ qLow m := by exact_mod_cast hq0
    have hT : (termLB m : ℝ) / (KZ * RZ)
        = (qLow m : ℝ) / KZ * ((18674427 : ℝ) / 10 ^ 10) ^ j := by
      have hKne : (KZ : ℝ) ≠ 0 := hK.ne'
      simp only [termLB, h18, ↓reduceIte]
      rw [← hj, RZ_eq hj12, div_pow]
      push_cast
      generalize (KZ : ℝ) = K at hKne ⊢
      generalize (qLow m : ℝ) = q
      have e10 : ((10 : ℝ) ^ 10) = 10000000000 := by norm_num
      rw [e10]
      field_simp
    have hQ : (dualPoly 22 (1/7) P0).eval (π * ((m : ℝ) / 63)) = evalL bqL (π * m / 9) / D0 := by
      rw [Q_eq]
      congr 2
      ring
    have hq' : (qLow m : ℝ) / KZ ≤ (dualPoly 22 (1/7) P0).eval (π * ((m : ℝ) / 63)) := by
      have hKZ : (KZ : ℝ) = 9000000000 ^ 23 * D0 := by
        unfold KZ
        push_cast
        norm_num
      rw [hQ, hKZ, ← div_div]
      refine div_le_div_of_nonneg_right ?_ hD.le
      rw [div_le_iff₀ (by positivity), mul_comm]
      exact hq
    have hq'0 : (0 : ℝ) ≤ (qLow m : ℝ) / KZ := div_nonneg hq0R hK.le
    have hC : certTerm m = (dualPoly 22 (1/7) P0).eval (π * ((m : ℝ) / 63))
        * Real.exp (-(7 * (π * ((m : ℝ) / 63)))) := by
      simp only [certTerm, h18, ↓reduceIte]
    rw [hT, hC, hexp]
    exact mul_le_mul hq' hpow (by positivity) (hq'0.trans hq')
  · simp [termLB, certTerm, h18]

/-- The numerator of the lower bound of `tableSum t certTerm`. -/
def tableLB (t : List (ℤ × ℕ)) : ℤ := (t.map fun r => (r.2 : ℤ) * termLB r.1).sum

/-- All the `m` of the table satisfy `termOK`. -/
def tableOK (t : List (ℤ × ℕ)) : Bool := t.all fun r => termOK r.1

theorem tableSum_ge (t : List (ℤ × ℕ)) (h : tableOK t = true) :
    (tableLB t : ℝ) / (KZ * RZ) ≤ tableSum t certTerm := by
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

theorem tableOK1 : tableOK layerTable1 = true := by decide +kernel
theorem tableOK2 : tableOK layerTable2 = true := by decide +kernel
theorem tableOK3 : tableOK layerTable3 = true := by decide +kernel
theorem tableOK4 : tableOK layerTable4 = true := by decide +kernel
theorem tableOK5 : tableOK layerTable5 = true := by decide +kernel

/-- The sum of the numerators of the lower bounds. -/
def TLB : ℤ := tableLB layerTable1 + tableLB layerTable2 + tableLB layerTable3
  + tableLB layerTable4 + tableLB layerTable5

theorem heads : a0.headI + bcL.headI = h0 ∧ bqL.headI = q0 := by decide +kernel

theorem key30 :
    7 ^ 15 * (h0 * 1000000000 ^ 23 * 9 ^ 23 * 10000000000 ^ 12
        + 156849 * Mub * 18674428 * 9 ^ 23 * 10000000000 ^ 11)
      < 7 ^ 22 * (q0 * 1000000000 ^ 23 * 9 ^ 23 * 10000000000 ^ 12 + TLB) := by
  decide +kernel

theorem value_aux (h0 U Mub hi q0 T D dz n9 RD : ℝ) (hD : 0 < D) (hdz : 0 < dz) (hn9 : 0 < n9)
    (hRD : 0 < RD)
    (key : 7 ^ 15 * (h0 * dz * n9 * RD ^ 12 + U * Mub * hi * n9 * RD ^ 11)
      < 7 ^ 22 * (q0 * dz * n9 * RD ^ 12 + T)) :
    7 ^ 15 * (h0 / D + U * (Mub / (dz * D) * (hi / RD)))
      < 7 ^ 22 * (q0 / D + T / (n9 * dz * D * RD ^ 12)) := by
  rw [← sub_pos] at key ⊢
  have e : 7 ^ 22 * (q0 / D + T / (n9 * dz * D * RD ^ 12))
      - 7 ^ 15 * (h0 / D + U * (Mub / (dz * D) * (hi / RD)))
      = (7 ^ 22 * (q0 * dz * n9 * RD ^ 12 + T)
        - 7 ^ 15 * (h0 * dz * n9 * RD ^ 12 + U * Mub * hi * n9 * RD ^ 11))
        / (n9 * dz * D * RD ^ 12) := by
    field_simp
  rw [e]
  exact div_pos key (by positivity)

theorem evalL_zero (l : List ℤ) : evalL l 0 = (l.headI : ℝ) := by
  cases l <;> simp

theorem cert_value :
    7 ^ 15 * (twoF P0 PC PS 0 + 156849 * (M * Real.exp (-(2 * π))))
      < 7 ^ 22 * ((dualPoly 22 (1/7) P0).eval 0 +
          (tableSum layerTable1 certTerm + tableSum layerTable2 certTerm
            + tableSum layerTable3 certTerm + tableSum layerTable4 certTerm
            + tableSum layerTable5 certTerm)) := by
  have hD := D0_pos
  have hM := M_nonneg
  have hMub : (0 : ℝ) ≤ Mub := by exact_mod_cast Mub_ok.2
  -- the left side
  have e0 : twoF P0 PC PS 0 = (h0 : ℝ) / D0 := by
    rw [twoF_eq, zero_div, Real.cos_zero, Real.sin_zero, one_mul, zero_mul, add_zero,
      evalL_zero, evalL_zero, ← heads.1]
    push_cast
    rfl
  have eq0 : (dualPoly 22 (1/7) P0).eval 0 = (q0 : ℝ) / D0 := by
    rw [Q_eq, mul_zero, evalL_zero, heads.2]
  have hR : twoF P0 PC PS 0 + 156849 * (M * Real.exp (-(2 * π)))
      ≤ (h0 : ℝ) / D0 + 156849 * (M * (18674428 / 10000000000)) := by
    rw [e0]
    have h1 : M * Real.exp (-(2 * π)) ≤ M * (18674428 / 10000000000) :=
      mul_le_mul_of_nonneg_left (by have := exp_neg_two_pi_bounds.2; norm_num at this ⊢; linarith) hM
    linarith
  -- the right side
  have h1 := tableSum_ge _ tableOK1
  have h2 := tableSum_ge _ tableOK2
  have h3 := tableSum_ge _ tableOK3
  have h4 := tableSum_ge _ tableOK4
  have h5 := tableSum_ge _ tableOK5
  have hS : (TLB : ℝ) / (KZ * RZ) ≤ tableSum layerTable1 certTerm + tableSum layerTable2 certTerm
      + tableSum layerTable3 certTerm + tableSum layerTable4 certTerm
      + tableSum layerTable5 certTerm := by
    unfold TLB
    rw [Int.cast_add, Int.cast_add, Int.cast_add, Int.cast_add, add_div, add_div, add_div,
      add_div]
    exact add_le_add (add_le_add (add_le_add (add_le_add h1 h2) h3) h4) h5
  have hKR : ((KZ : ℝ) * RZ) = 9 ^ 23 * 1000000000 ^ 23 * D0 * 10000000000 ^ 12 := by
    unfold KZ RZ
    push_cast
    norm_num
  rw [hKR] at hS
  have hkey : (7 : ℝ) ^ 15 * ((h0 : ℝ) * 1000000000 ^ 23 * 9 ^ 23 * 10000000000 ^ 12
        + 156849 * (Mub : ℝ) * 18674428 * 9 ^ 23 * 10000000000 ^ 11)
      < 7 ^ 22 * ((q0 : ℝ) * 1000000000 ^ 23 * 9 ^ 23 * 10000000000 ^ 12 + (TLB : ℝ)) := by
    have := (Int.cast_lt (R := ℝ)).2 key30
    simpa only [Int.cast_mul, Int.cast_add, Int.cast_pow, Int.cast_ofNat] using this
  have hv := value_aux (h0 : ℝ) 156849 (Mub : ℝ) 18674428 (q0 : ℝ) (TLB : ℝ) (D0 : ℝ)
    (1000000000 ^ 23) (9 ^ 23) 10000000000 hD (by positivity) (by positivity) (by positivity) hkey
  rw [eq0]
  have hL : (7 : ℝ) ^ 22 * ((q0 : ℝ) / D0 + (TLB : ℝ) / (9 ^ 23 * 1000000000 ^ 23 * D0 * 10000000000 ^ 12))
      ≤ 7 ^ 22 * ((q0 : ℝ) / D0 + (tableSum layerTable1 certTerm + tableSum layerTable2 certTerm
      + tableSum layerTable3 certTerm + tableSum layerTable4 certTerm
      + tableSum layerTable5 certTerm)) :=
    mul_le_mul_of_nonneg_left (by linarith) (by positivity)
  have hR' : (7 : ℝ) ^ 15 * (twoF P0 PC PS 0 + 156849 * (M * Real.exp (-(2 * π))))
      ≤ 7 ^ 15 * ((h0 : ℝ) / D0 + 156849 * (M * (18674428 / 10000000000))) :=
    mul_le_mul_of_nonneg_left hR (by positivity)
  have hMdef : M = (Mub : ℝ) / (1000000000 ^ 23 * D0) := rfl
  rw [hMdef] at hR' ⊢
  linarith

end Conway99LP.C30

#print axioms Conway99LP.C30.cert_neg
#print axioms Conway99LP.C30.cert_q
#print axioms Conway99LP.C30.cert_M
#print axioms Conway99LP.C30.cert_value
