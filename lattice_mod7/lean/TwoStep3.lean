import TwoStep2

/-!
# The two-step identity for polynomials times a Gaussian, and the mixed Poisson identity

Let `L` be a full lattice in a Euclidean space of dimension `44` such that `7‖y‖² ∈ 2ℤ` for every
`y` in the dual lattice.  For a real polynomial `p` put `W p (X) = q(X/49)`, `q = dualPoly 22 (1/7) p`
(`wPoly`).  With `X = π‖x‖²`:

* `Conway99LP.TwoStep.two_step_poly`:
  `∑_{x ∈ L} e^{iX/7} p(X) e^{-X/7} = -∑_{x ∈ L} e^{-iX/7} (W p)(X) e^{-X/7}`;
* `Conway99LP.TwoStep.tsum_cos_eq_zero`: `∑_{x ∈ L} cos(X/7) (p + W p)(X) e^{-X/7} = 0`;
* `Conway99LP.TwoStep.tsum_sin_eq_zero`: `∑_{x ∈ L} sin(X/7) (p - W p)(X) e^{-X/7} = 0`;
* `Conway99LP.TwoStep.tsum_twoF`: for
  `F(X) = p0(X) + cos(X/7) (pc + W pc)(X) + sin(X/7) (ps - W ps)(X)` (`twoF`),
  `∑_{x ∈ L} F(X) e^{-X/7} = covol(L)⁻¹ 7^22 ∑_{y ∈ L*} q0(π‖y‖²) e^{-7π‖y‖²}`,
  `q0 = dualPoly 22 (1/7) p0`.
-/

open Polynomial MeasureTheory Complex
open scoped FourierTransform SchwartzMap RealInnerProductSpace Real

namespace Conway99LP

/-- `W p (X) = q(X/49)` with `q = dualPoly 22 (1/7) p`. -/
noncomputable def wPoly (p : ℝ[X]) : ℝ[X] := (dualPoly 22 (1/7) p).comp (C (1/49 : ℝ) * X)

/-- `F(X) = p0(X) + cos(X/7) (pc + W pc)(X) + sin(X/7) (ps - W ps)(X)`. -/
noncomputable def twoF (p0 pc ps : ℝ[X]) (X : ℝ) : ℝ :=
  p0.eval X + Real.cos (X / 7) * (pc + wPoly pc).eval X + Real.sin (X / 7) * (ps - wPoly ps).eval X

namespace TwoStep

open LPBound

theorem eval_wPoly (p : ℝ[X]) (T : ℝ) :
    (wPoly p).eval T = (dualPoly 22 (1/7) p).eval (T / 49) := by
  rw [wPoly, eval_comp, eval_mul, eval_C, eval_X]
  congr 1
  ring

theorem one_div_seven_rpow : ((1 : ℝ) / 7) ^ (-22 : ℝ) = 7 ^ 22 := by
  rw [show (-22 : ℝ) = -((22 : ℕ) : ℝ) by norm_num, Real.rpow_neg (by norm_num),
    Real.rpow_natCast]
  norm_num

/-- `∑ a_k G_k(T/49, 1/7) = 7^22 (W p)(T) e^{-T/7}`. -/
theorem sum_dualFn_eq (p : ℝ[X]) (T : ℝ) :
    ∑ k ∈ p.support, p.coeff k * dualFn 22 k (T / 49) (1/7) =
      7 ^ 22 * ((wPoly p).eval T * Real.exp (-(T / 7))) := by
  rw [← eval_dualPoly 22 (by norm_num : (0 : ℝ) < 1/7) p (T / 49), eval_wPoly, one_div_seven_rpow,
    show T / 49 / (1/7) = T / 7 by ring]
  ring

theorem phase_re (t r : ℝ) : (cexp ((t : ℂ) * I) * (r : ℂ)).re = Real.cos t * r := by
  rw [Complex.re_mul_ofReal, Complex.exp_ofReal_mul_I_re]

theorem phase_im (t r : ℝ) : (cexp ((t : ℂ) * I) * (r : ℂ)).im = Real.sin t * r := by
  rw [Complex.im_mul_ofReal, Complex.exp_ofReal_mul_I_im]

theorem summable_cos_mul {ι : Type*} (t f : ι → ℝ) (hf : Summable f) :
    Summable fun i => Real.cos (t i) * f i := by
  have h := (Complex.hasSum_re (summable_phase_mul t f hf).hasSum).summable
  simpa only [phase_re] using h

theorem summable_sin_mul {ι : Type*} (t f : ι → ℝ) (hf : Summable f) :
    Summable fun i => Real.sin (t i) * f i := by
  have h := (Complex.hasSum_im (summable_phase_mul t f hf).hasSum).summable
  simpa only [phase_im] using h

section Terms

variable {E : Type*} [NormedAddCommGroup E]

theorem sum_termA_eq (p : ℝ[X]) (x : E) :
    ∑ k ∈ p.support, (p.coeff k : ℂ) * termA k (1/7) x =
      cexp (((π * ‖x‖ ^ 2 / 7 : ℝ) : ℂ) * I) *
        ((p.eval (π * ‖x‖ ^ 2) * Real.exp (-(π * ‖x‖ ^ 2 / 7)) : ℝ) : ℂ) := by
  rw [eval_eq_sum, sum_def, Finset.sum_mul, ofReal_sum, Finset.mul_sum]
  refine Finset.sum_congr rfl fun k _ => ?_
  rw [termA, gk, show (1/7 : ℝ) * (π * ‖x‖ ^ 2) = π * ‖x‖ ^ 2 / 7 by ring]
  push_cast
  ring

theorem sum_termB_eq (p : ℝ[X]) (x : E) :
    ∑ k ∈ p.support, (p.coeff k : ℂ) * termB k (1/7) x =
      7 ^ 22 * (cexp (((-(π * ‖x‖ ^ 2 / 7) : ℝ) : ℂ) * I) *
        (((wPoly p).eval (π * ‖x‖ ^ 2) * Real.exp (-(π * ‖x‖ ^ 2 / 7)) : ℝ) : ℂ)) := by
  calc ∑ k ∈ p.support, (p.coeff k : ℂ) * termB k (1/7) x
      = cexp (((-(π * ‖x‖ ^ 2 / 7) : ℝ) : ℂ) * I) *
          ((∑ k ∈ p.support, p.coeff k * dualFn 22 k (π * ‖x‖ ^ 2 / 49) (1/7) : ℝ) : ℂ) := by
        rw [ofReal_sum, Finset.mul_sum]
        refine Finset.sum_congr rfl fun k _ => ?_
        rw [termB]
        push_cast
        ring
    _ = _ := by
        rw [sum_dualFn_eq]
        push_cast
        ring

end Terms

section Lattice

variable {E : Type*} [NormedAddCommGroup E] [InnerProductSpace ℝ E] [FiniteDimensional ℝ E]

theorem summable_poly_exp7 (L : Submodule ℤ E) [DiscreteTopology L] (P : ℝ[X]) :
    Summable fun x : L => P.eval (π * ‖(x : E)‖ ^ 2) * Real.exp (-(π * ‖(x : E)‖ ^ 2 / 7)) := by
  have h := summable_poly_exp L P (β := 1/7) (by norm_num)
  refine h.congr fun x => ?_
  rw [show (1/7 : ℝ) * (π * ‖(x : E)‖ ^ 2) = π * ‖(x : E)‖ ^ 2 / 7 by ring]

variable [MeasurableSpace E] [BorelSpace E]

/-- **The two-step identity for polynomials** (at `α = 1/7`).  With `X = π‖x‖²`,
`∑_{x ∈ L} e^{iX/7} p(X) e^{-X/7} = -∑_{x ∈ L} e^{-iX/7} (W p)(X) e^{-X/7}`. -/
theorem two_step_poly (hdim : Module.finrank ℝ E = 44)
    (L : Submodule ℤ E) [DiscreteTopology L] [IsZLattice ℝ L]
    (hlev : ∀ y ∈ ZLattice.dual L, ∃ m : ℤ, 7 * ‖y‖ ^ 2 = 2 * m) (p : ℝ[X]) :
    ∑' x : L, cexp (((π * ‖(x : E)‖ ^ 2 / 7 : ℝ) : ℂ) * I) *
        ((p.eval (π * ‖(x : E)‖ ^ 2) * Real.exp (-(π * ‖(x : E)‖ ^ 2 / 7)) : ℝ) : ℂ) =
      -∑' x : L, cexp (((-(π * ‖(x : E)‖ ^ 2 / 7) : ℝ) : ℂ) * I) *
        (((wPoly p).eval (π * ‖(x : E)‖ ^ 2) * Real.exp (-(π * ‖(x : E)‖ ^ 2 / 7)) : ℝ) : ℂ) := by
  have h7 : (0 : ℝ) < 1/7 := by norm_num
  have hA : ∑' x : L, ∑ k ∈ p.support, (p.coeff k : ℂ) * termA k (1/7) (x : E) =
      ∑ k ∈ p.support, (p.coeff k : ℂ) * ∑' x : L, termA k (1/7) (x : E) := by
    rw [Summable.tsum_finsetSum fun k _ => (summable_termA L k h7).mul_left _]
    exact Finset.sum_congr rfl fun k _ => tsum_mul_left
  have hB : ∑' x : L, ∑ k ∈ p.support, (p.coeff k : ℂ) * termB k (1/7) (x : E) =
      ∑ k ∈ p.support, (p.coeff k : ℂ) * ∑' x : L, termB k (1/7) (x : E) := by
    rw [Summable.tsum_finsetSum fun k _ => (summable_termB L k h7).mul_left _]
    exact Finset.sum_congr rfl fun k _ => tsum_mul_left
  calc ∑' x : L, cexp (((π * ‖(x : E)‖ ^ 2 / 7 : ℝ) : ℂ) * I) *
        ((p.eval (π * ‖(x : E)‖ ^ 2) * Real.exp (-(π * ‖(x : E)‖ ^ 2 / 7)) : ℝ) : ℂ)
      = ∑' x : L, ∑ k ∈ p.support, (p.coeff k : ℂ) * termA k (1/7) (x : E) :=
        tsum_congr fun x => (sum_termA_eq p (x : E)).symm
    _ = ∑ k ∈ p.support, (p.coeff k : ℂ) * ∑' x : L, termA k (1/7) (x : E) := hA
    _ = ∑ k ∈ p.support, (p.coeff k : ℂ) *
          (-((7 : ℂ) ^ 22)⁻¹ * ∑' x : L, termB k (1/7) (x : E)) :=
        Finset.sum_congr rfl fun k _ => by rw [tsum_termA_eq hdim L hlev k h7]
    _ = -((7 : ℂ) ^ 22)⁻¹ * ∑ k ∈ p.support, (p.coeff k : ℂ) * ∑' x : L, termB k (1/7) (x : E) := by
        rw [Finset.mul_sum]
        exact Finset.sum_congr rfl fun k _ => by ring
    _ = -((7 : ℂ) ^ 22)⁻¹ * ∑' x : L, ∑ k ∈ p.support, (p.coeff k : ℂ) * termB k (1/7) (x : E) := by
        rw [hB]
    _ = -((7 : ℂ) ^ 22)⁻¹ * ∑' x : L, 7 ^ 22 *
          (cexp (((-(π * ‖(x : E)‖ ^ 2 / 7) : ℝ) : ℂ) * I) *
            (((wPoly p).eval (π * ‖(x : E)‖ ^ 2) *
              Real.exp (-(π * ‖(x : E)‖ ^ 2 / 7)) : ℝ) : ℂ)) := by
        simp only [sum_termB_eq]
    _ = _ := by
        have h70 : ((7 : ℂ) ^ 22) ≠ 0 := pow_ne_zero 22 (by norm_num)
        rw [tsum_mul_left, ← mul_assoc, neg_mul, inv_mul_cancel₀ h70, neg_one_mul]

/-- `∑_{x ∈ L} cos(X/7) (p + W p)(X) e^{-X/7} = 0`, `X = π‖x‖²`. -/
theorem tsum_cos_eq_zero (hdim : Module.finrank ℝ E = 44)
    (L : Submodule ℤ E) [DiscreteTopology L] [IsZLattice ℝ L]
    (hlev : ∀ y ∈ ZLattice.dual L, ∃ m : ℤ, 7 * ‖y‖ ^ 2 = 2 * m) (p : ℝ[X]) :
    ∑' x : L, Real.cos (π * ‖(x : E)‖ ^ 2 / 7) * (p + wPoly p).eval (π * ‖(x : E)‖ ^ 2) *
      Real.exp (-(π * ‖(x : E)‖ ^ 2 / 7)) = 0 := by
  have hsA := summable_phase_mul (fun x : L => π * ‖(x : E)‖ ^ 2 / 7) _ (summable_poly_exp7 L p)
  have hsB := summable_phase_mul (fun x : L => -(π * ‖(x : E)‖ ^ 2 / 7)) _
    (summable_poly_exp7 L (wPoly p))
  have h := congrArg Complex.re (two_step_poly hdim L hlev p)
  rw [Complex.neg_re, Complex.re_tsum hsA, Complex.re_tsum hsB] at h
  simp only [phase_re, Real.cos_neg] at h
  have hs1 := summable_cos_mul (fun x : L => π * ‖(x : E)‖ ^ 2 / 7) _ (summable_poly_exp7 L p)
  have hs2 := summable_cos_mul (fun x : L => π * ‖(x : E)‖ ^ 2 / 7) _
    (summable_poly_exp7 L (wPoly p))
  rw [← add_eq_zero_iff_eq_neg, ← Summable.tsum_add hs1 hs2] at h
  rw [← h]
  refine tsum_congr fun x => ?_
  rw [eval_add]
  ring

/-- `∑_{x ∈ L} sin(X/7) (p - W p)(X) e^{-X/7} = 0`, `X = π‖x‖²`. -/
theorem tsum_sin_eq_zero (hdim : Module.finrank ℝ E = 44)
    (L : Submodule ℤ E) [DiscreteTopology L] [IsZLattice ℝ L]
    (hlev : ∀ y ∈ ZLattice.dual L, ∃ m : ℤ, 7 * ‖y‖ ^ 2 = 2 * m) (p : ℝ[X]) :
    ∑' x : L, Real.sin (π * ‖(x : E)‖ ^ 2 / 7) * (p - wPoly p).eval (π * ‖(x : E)‖ ^ 2) *
      Real.exp (-(π * ‖(x : E)‖ ^ 2 / 7)) = 0 := by
  have hsA := summable_phase_mul (fun x : L => π * ‖(x : E)‖ ^ 2 / 7) _ (summable_poly_exp7 L p)
  have hsB := summable_phase_mul (fun x : L => -(π * ‖(x : E)‖ ^ 2 / 7)) _
    (summable_poly_exp7 L (wPoly p))
  have h := congrArg Complex.im (two_step_poly hdim L hlev p)
  rw [Complex.neg_im, Complex.im_tsum hsA, Complex.im_tsum hsB] at h
  simp only [phase_im, Real.sin_neg, neg_mul, tsum_neg, neg_neg] at h
  have hs1 := summable_sin_mul (fun x : L => π * ‖(x : E)‖ ^ 2 / 7) _ (summable_poly_exp7 L p)
  have hs2 := summable_sin_mul (fun x : L => π * ‖(x : E)‖ ^ 2 / 7) _
    (summable_poly_exp7 L (wPoly p))
  rw [← sub_eq_zero, ← Summable.tsum_sub hs1 hs2] at h
  rw [← h]
  refine tsum_congr fun x => ?_
  rw [eval_sub]
  ring

/-- Poisson summation for `p0(π‖x‖²) e^{-π‖x‖²/7}` in dimension `44`. -/
theorem tsum_poly_exp7 (hdim : Module.finrank ℝ E = 44)
    (L : Submodule ℤ E) [DiscreteTopology L] [IsZLattice ℝ L] (p0 : ℝ[X]) :
    Summable (fun y : ZLattice.dual L => (dualPoly 22 (1/7) p0).eval (π * ‖(y : E)‖ ^ 2) *
        Real.exp (-(7 * (π * ‖(y : E)‖ ^ 2)))) ∧
      ∑' x : L, p0.eval (π * ‖(x : E)‖ ^ 2) * Real.exp (-(π * ‖(x : E)‖ ^ 2 / 7)) =
        (ZLattice.covolume L)⁻¹ * (7 ^ 22 * ∑' y : ZLattice.dual L,
          (dualPoly 22 (1/7) p0).eval (π * ‖(y : E)‖ ^ 2) *
            Real.exp (-(7 * (π * ‖(y : E)‖ ^ 2)))) := by
  have h7 : (0 : ℝ) < 1/7 := by norm_num
  have e44 : ((44 : ℕ) : ℝ) / 2 = 22 := by norm_num
  have hP := SchwartzMap.tsum_eq_tsum_dual_fourier (lpS p0 h7) L 0
  have hsumD := ZLattice.summable_poisson_right L (lpS p0 h7) 0
  simp only [zero_add, inner_zero_left, Complex.ofReal_zero, mul_zero, Complex.exp_zero, mul_one,
    lpS_apply, fourier_lpS, hdim, e44] at hP hsumD
  rw [← Complex.ofReal_tsum, ← Complex.ofReal_tsum, ← Complex.ofReal_inv, ← Complex.ofReal_mul,
    Complex.ofReal_inj] at hP
  rw [Complex.summable_ofReal] at hsumD
  have conv : ∀ y : ZLattice.dual L,
      ((1 : ℝ) / 7) ^ (-22 : ℝ) * (dualPoly 22 (1/7) p0).eval (π * ‖(y : E)‖ ^ 2) *
          Real.exp (-(π * ‖(y : E)‖ ^ 2 / (1/7))) =
        7 ^ 22 * ((dualPoly 22 (1/7) p0).eval (π * ‖(y : E)‖ ^ 2) *
          Real.exp (-(7 * (π * ‖(y : E)‖ ^ 2)))) := by
    intro y
    rw [one_div_seven_rpow, show π * ‖(y : E)‖ ^ 2 / (1/7) = 7 * (π * ‖(y : E)‖ ^ 2) by ring]
    ring
  simp only [conv] at hP hsumD
  rw [tsum_mul_left] at hP
  refine ⟨(summable_mul_left_iff (by positivity)).1 hsumD, ?_⟩
  rw [← hP]
  refine tsum_congr fun x => ?_
  rw [show (1/7 : ℝ) * (π * ‖(x : E)‖ ^ 2) = π * ‖(x : E)‖ ^ 2 / 7 by ring]

theorem twoF_mul_exp (p0 pc ps : ℝ[X]) (T : ℝ) :
    twoF p0 pc ps T * Real.exp (-(T / 7)) =
      p0.eval T * Real.exp (-(T / 7)) +
        Real.cos (T / 7) * (pc + wPoly pc).eval T * Real.exp (-(T / 7)) +
          Real.sin (T / 7) * (ps - wPoly ps).eval T * Real.exp (-(T / 7)) := by
  rw [twoF]
  ring

omit [MeasurableSpace E] [BorelSpace E] in
theorem summable_cos_term (L : Submodule ℤ E) [DiscreteTopology L] (P : ℝ[X]) :
    Summable fun x : L => Real.cos (π * ‖(x : E)‖ ^ 2 / 7) * P.eval (π * ‖(x : E)‖ ^ 2) *
      Real.exp (-(π * ‖(x : E)‖ ^ 2 / 7)) :=
  (summable_cos_mul (fun x : L => π * ‖(x : E)‖ ^ 2 / 7) _ (summable_poly_exp7 L P)).congr
    fun x => by ring

omit [MeasurableSpace E] [BorelSpace E] in
theorem summable_sin_term (L : Submodule ℤ E) [DiscreteTopology L] (P : ℝ[X]) :
    Summable fun x : L => Real.sin (π * ‖(x : E)‖ ^ 2 / 7) * P.eval (π * ‖(x : E)‖ ^ 2) *
      Real.exp (-(π * ‖(x : E)‖ ^ 2 / 7)) :=
  (summable_sin_mul (fun x : L => π * ‖(x : E)‖ ^ 2 / 7) _ (summable_poly_exp7 L P)).congr
    fun x => by ring

omit [MeasurableSpace E] [BorelSpace E] in
/-- The lattice side of the mixed Poisson identity is summable. -/
theorem summable_twoF (L : Submodule ℤ E) [DiscreteTopology L] (p0 pc ps : ℝ[X]) :
    Summable fun x : L => twoF p0 pc ps (π * ‖(x : E)‖ ^ 2) *
      Real.exp (-(π * ‖(x : E)‖ ^ 2 / 7)) := by
  simp only [twoF_mul_exp]
  exact ((summable_poly_exp7 L p0).add (summable_cos_term L _)).add (summable_sin_term L _)

/-- The dual side of the mixed Poisson identity is summable. -/
theorem summable_dual_side (hdim : Module.finrank ℝ E = 44)
    (L : Submodule ℤ E) [DiscreteTopology L] [IsZLattice ℝ L] (p0 : ℝ[X]) :
    Summable (fun y : ZLattice.dual L => (dualPoly 22 (1/7) p0).eval (π * ‖(y : E)‖ ^ 2) *
        Real.exp (-(7 * (π * ‖(y : E)‖ ^ 2)))) :=
  (tsum_poly_exp7 hdim L p0).1

/-- **The mixed Poisson identity.**  With `F = twoF p0 pc ps` and `q0 = dualPoly 22 (1/7) p0`,
`∑_{x ∈ L} F(π‖x‖²) e^{-π‖x‖²/7} = covol(L)⁻¹ 7^22 ∑_{y ∈ L*} q0(π‖y‖²) e^{-7π‖y‖²}`. -/
theorem tsum_twoF (hdim : Module.finrank ℝ E = 44)
    (L : Submodule ℤ E) [DiscreteTopology L] [IsZLattice ℝ L]
    (hlev : ∀ y ∈ ZLattice.dual L, ∃ m : ℤ, 7 * ‖y‖ ^ 2 = 2 * m) (p0 pc ps : ℝ[X]) :
    ∑' x : L, twoF p0 pc ps (π * ‖(x : E)‖ ^ 2) * Real.exp (-(π * ‖(x : E)‖ ^ 2 / 7)) =
      (ZLattice.covolume L)⁻¹ * (7 ^ 22 * ∑' y : ZLattice.dual L,
        (dualPoly 22 (1/7) p0).eval (π * ‖(y : E)‖ ^ 2) *
          Real.exp (-(7 * (π * ‖(y : E)‖ ^ 2)))) := by
  simp only [twoF_mul_exp]
  rw [Summable.tsum_add ((summable_poly_exp7 L p0).add (summable_cos_term L _))
      (summable_sin_term L _),
    Summable.tsum_add (summable_poly_exp7 L p0) (summable_cos_term L _),
    tsum_cos_eq_zero hdim L hlev pc, tsum_sin_eq_zero hdim L hlev ps, add_zero, add_zero]
  exact (tsum_poly_exp7 hdim L p0).2

end Lattice

end TwoStep

end Conway99LP

#print axioms Conway99LP.TwoStep.two_step_poly
#print axioms Conway99LP.TwoStep.tsum_cos_eq_zero
#print axioms Conway99LP.TwoStep.tsum_sin_eq_zero
#print axioms Conway99LP.TwoStep.tsum_twoF
