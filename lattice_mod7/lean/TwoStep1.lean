import LPBound

/-!
# The Gaussian two-step identity for an even lattice of level 7 in dimension 44

Let `L` be a full lattice in a Euclidean space of dimension `44` such that `7‖y‖² ∈ 2ℤ` for every
`y` in the dual lattice.  Then for real `α > 0`

`∑_{x ∈ L} exp(-π(α - i/7)‖x‖²) = -(7α)^(-22) ∑_{x ∈ L} exp(-π(1/(49α) + i/7)‖x‖²)`

(`Conway99LP.TwoStep.gaussian_two_step`).  This is Poisson summation applied twice: with
`s = α - i/7`, the dual side of the left-hand side is `∑_{y ∈ L*} exp(-π‖y‖²/s)`, and
`exp(-π‖y‖²/s) = exp(-π‖y‖²(1/s - 7i))` on `L*`; since `1/(1/s - 7i) = 1/(49α) + i/7` has positive
real part, this is again the dual side of a Gaussian sum over `L`.
-/

open Polynomial MeasureTheory Complex
open scoped FourierTransform SchwartzMap RealInnerProductSpace Real

namespace Conway99LP

namespace TwoStep

variable {E : Type*} [NormedAddCommGroup E] [InnerProductSpace ℝ E] [FiniteDimensional ℝ E]
  [MeasurableSpace E] [BorelSpace E]

/-- Poisson summation for the complex Gaussian `exp(-b‖x‖²)`, `Re b > 0`, in dimension `44`. -/
theorem tsum_gaussian (hdim : Module.finrank ℝ E = 44)
    (L : Submodule ℤ E) [DiscreteTopology L] [IsZLattice ℝ L] {b : ℂ} (hb : 0 < b.re) :
    ∑' x : L, cexp (-b * ‖(x : E)‖ ^ 2) =
      (ZLattice.covolume L : ℂ)⁻¹ * ((π / b) ^ 22 *
        ∑' y : ZLattice.dual L, cexp (-π ^ 2 * ‖(y : E)‖ ^ 2 / b)) := by
  have hP := SchwartzMap.tsum_eq_tsum_dual_fourier (SchwartzMap.gaussian hb) L 0
  simp only [zero_add, inner_zero_left, Complex.ofReal_zero, mul_zero, Complex.exp_zero, mul_one,
    SchwartzMap.gaussian_apply, SchwartzMap.coe_gaussian, fourier_gaussian_innerProductSpace hb,
    hdim] at hP
  have e : (((44 : ℕ) : ℂ) / 2) = ((22 : ℕ) : ℂ) := by norm_num
  rw [hP, e, Complex.cpow_natCast, tsum_mul_left]

theorem I_pow_22 : (I : ℂ) ^ 22 = -1 := by
  rw [show (22 : ℕ) = 2 * 11 from rfl, pow_mul, I_sq]
  norm_num

/-- **The Gaussian two-step identity.** -/
theorem gaussian_two_step (hdim : Module.finrank ℝ E = 44)
    (L : Submodule ℤ E) [DiscreteTopology L] [IsZLattice ℝ L]
    (hlev : ∀ y ∈ ZLattice.dual L, ∃ m : ℤ, 7 * ‖y‖ ^ 2 = 2 * m) {α : ℝ} (hα : 0 < α) :
    ∑' x : L, cexp (-(π * ((α : ℂ) - I / 7)) * ‖(x : E)‖ ^ 2) =
      -((7 * α : ℂ) ^ 22)⁻¹ *
        ∑' x : L, cexp (-(π * (1 / (49 * α) + I / 7)) * ‖(x : E)‖ ^ 2) := by
  have hαC : (α : ℂ) ≠ 0 := ofReal_ne_zero.2 hα.ne'
  have hπ : (π : ℂ) ≠ 0 := ofReal_ne_zero.2 Real.pi_ne_zero
  have hI2 : (I : ℂ) * I = -1 := I_mul_I
  -- `s = α - i/7`, `τ = 1/(49α) + i/7`, `w = -7iα`: `s = τ w`
  have hst : (α : ℂ) - I / 7 = (1 / (49 * α) + I / 7) * (-7 * I * α) := by
    field_simp
    linear_combination (343 * (α : ℂ)) * hI2
  have hτ' : (1 / (49 * α) + I / 7 : ℂ) = ((1 / (49 * α) : ℝ) : ℂ) + ((1 / 7 : ℝ) : ℂ) * I := by
    push_cast
    ring
  have hs_re : ((π : ℂ) * ((α : ℂ) - I / 7)).re = π * α := by
    simp
  have hτ_re : ((π : ℂ) * (1 / (49 * α) + I / 7)).re = π * (1 / (49 * α)) := by
    rw [hτ']
    simp
  have hw0 : (-7 * I * α : ℂ) ≠ 0 := by
    simp [hαC]
  have hb1 : 0 < ((π : ℂ) * ((α : ℂ) - I / 7)).re := by
    rw [hs_re]
    positivity
  have hb2 : 0 < ((π : ℂ) * (1 / (49 * α) + I / 7)).re := by
    rw [hτ_re]
    positivity
  have hτ0 : (1 / (49 * α) + I / 7 : ℂ) ≠ 0 := by
    intro h
    rw [h] at hb2
    simp at hb2
  have h1 := tsum_gaussian hdim L hb1
  have h2 := tsum_gaussian hdim L hb2
  have hD : ∀ y : ZLattice.dual L,
      cexp (-π ^ 2 * ‖(y : E)‖ ^ 2 / (π * ((α : ℂ) - I / 7))) =
        cexp (-π ^ 2 * ‖(y : E)‖ ^ 2 / (π * (1 / (49 * α) + I / 7))) := by
    intro y
    obtain ⟨m, hm⟩ := hlev y y.2
    rw [Complex.exp_eq_exp_iff_exists_int]
    refine ⟨-m, ?_⟩
    have hm' : (‖(y : E)‖ : ℂ) ^ 2 = 2 * m / 7 := by
      have : ((7 * ‖(y : E)‖ ^ 2 : ℝ) : ℂ) = ((2 * m : ℝ) : ℂ) := by rw [hm]
      push_cast at this
      linear_combination this / 7
    have hτ1 : (1 / (49 * α) + I / 7 : ℂ) = (1 + 7 * α * I) / (49 * α) := by
      field_simp
      ring
    have hτ2 : (1 + 7 * α * I : ℂ) ≠ 0 := by
      intro h
      rw [hτ1, h, zero_div] at hτ0
      exact hτ0 rfl
    rw [hm', hst, hτ1]
    field_simp
    push_cast
    linear_combination (49 * (m : ℂ) + 343 * m * α * I) * hI2
  have hw : (-7 * I * α : ℂ) ^ 22 = -(7 * α : ℂ) ^ 22 := by
    rw [show (-7 * I * α : ℂ) = I * (-(7 * α)) by ring, mul_pow, I_pow_22]
    ring
  rw [h1, h2, tsum_congr hD]
  have e1 : (π : ℂ) / (π * ((α : ℂ) - I / 7)) =
      (1 / (49 * α) + I / 7 : ℂ)⁻¹ * (-7 * I * α : ℂ)⁻¹ := by
    rw [hst]
    field_simp
  have e2 : (π : ℂ) / (π * (1 / (49 * α) + I / 7)) = (1 / (49 * α) + I / 7 : ℂ)⁻¹ := by
    field_simp
  rw [e1, e2, mul_pow, inv_pow (-7 * I * α : ℂ), hw]
  ring

end TwoStep

end Conway99LP

#print axioms Conway99LP.TwoStep.gaussian_two_step
