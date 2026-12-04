import TwoStep1

/-!
# The two-step identity for monomials times Gaussians

Let `L` be a full lattice in a Euclidean space of dimension `44` such that `7‖y‖² ∈ 2ℤ` for every
`y` in the dual lattice.  For `k : ℕ` and `α > 0`, with `X = π‖x‖²`,

`∑_{x ∈ L} e^{iX/7} X^k e^{-αX} = -7^(-22) ∑_{x ∈ L} e^{-iX/7} G_k(X/49, α)`,
`G_k(Y, α) = α^(-22-k) Λ_k(Y/α) e^{-Y/α}` (`LPBound.dualFn 22 k`)

(`Conway99LP.TwoStep.two_step_monomial`).  The case `k = 0` is the Gaussian two-step identity; the
induction step differentiates both lattice sums termwise in `α`.
-/

open Polynomial MeasureTheory Complex
open scoped FourierTransform SchwartzMap RealInnerProductSpace Real

namespace Conway99LP

namespace TwoStep

open LPBound

/-! ### Summability over the lattice -/

section Summable

variable {E : Type*} [NormedAddCommGroup E] [InnerProductSpace ℝ E] [FiniteDimensional ℝ E]

theorem summable_poly_exp (L : Submodule ℤ E) [DiscreteTopology L] (P : ℝ[X]) {β : ℝ}
    (hβ : 0 < β) :
    Summable fun x : L => P.eval (π * ‖(x : E)‖ ^ 2) * Real.exp (-(β * (π * ‖(x : E)‖ ^ 2))) := by
  have h := ZLattice.summable_poisson_left L (lpS (E := E) P hβ) 0
  simp only [zero_add, lpS_apply] at h
  exact Complex.summable_ofReal.1 h

theorem summable_gk (L : Submodule ℤ E) [DiscreteTopology L] (k : ℕ) {β : ℝ} (hβ : 0 < β) :
    Summable fun x : L => gk k β (x : E) := by
  have h := ZLattice.summable_poisson_left L (gkS (E := E) k hβ) 0
  simp only [zero_add, gkS_apply] at h
  exact Complex.summable_ofReal.1 h

end Summable

theorem norm_phase_mul (t r : ℝ) : ‖cexp ((t : ℂ) * I) * (r : ℂ)‖ = |r| := by
  rw [norm_mul, Complex.norm_exp_ofReal_mul_I, one_mul, Complex.norm_real, Real.norm_eq_abs]

theorem summable_phase_mul {ι : Type*} (t f : ι → ℝ) (hf : Summable f) :
    Summable fun i => cexp ((t i : ℂ) * I) * (f i : ℂ) :=
  Summable.of_norm (by simpa only [norm_phase_mul] using hf.abs)

/-! ### Bounding a polynomial by a polynomial with nonnegative coefficients -/

/-- `∑ |a_j| γ^j X^j` for `P = ∑ a_j X^j`. -/
noncomputable def absPoly (P : ℝ[X]) (γ : ℝ) : ℝ[X] :=
  ∑ j ∈ P.support, C (|P.coeff j| * γ ^ j) * X ^ j

theorem eval_absPoly (P : ℝ[X]) (γ t : ℝ) :
    (absPoly P γ).eval t = ∑ j ∈ P.support, |P.coeff j| * (γ * t) ^ j := by
  rw [absPoly, eval_finsetSum]
  refine Finset.sum_congr rfl fun j _ => ?_
  rw [eval_mul, eval_C, eval_pow, eval_X, mul_pow, mul_assoc]

theorem abs_eval_le (P : ℝ[X]) {γ t t' : ℝ} (h : |t| ≤ γ * t') :
    |P.eval t| ≤ (absPoly P γ).eval t' := by
  rw [eval_absPoly, eval_eq_sum, sum_def]
  refine (Finset.abs_sum_le_sum_abs _ _).trans (Finset.sum_le_sum fun j _ => ?_)
  rw [abs_mul, abs_pow]
  exact mul_le_mul_of_nonneg_left (pow_le_pow_left₀ (abs_nonneg t) h j) (abs_nonneg _)

/-! ### The dual function, locally uniformly in `α` -/

theorem dualFn_eq (k : ℕ) (Y : ℝ) {a : ℝ} (ha : 0 < a) :
    dualFn 22 k Y a = (a⁻¹) ^ (22 + k) * (lag 22 k).eval (Y / a) * Real.exp (-(Y / a)) := by
  have e : (-22 - (k : ℝ)) = -((22 + k : ℕ) : ℝ) := by
    push_cast
    ring
  rw [dualFn, e, Real.rpow_neg ha.le, Real.rpow_natCast, inv_pow]

theorem abs_dualFn_le (k : ℕ) {α₀ : ℝ} (hα₀ : 0 < α₀) {T : ℝ} (hT : 0 ≤ T) {a : ℝ}
    (ha : a ∈ Set.Ioo (α₀ / 2) (2 * α₀)) :
    |dualFn 22 k (T / 49) a| ≤ ((α₀ / 2)⁻¹) ^ (22 + k) *
      ((absPoly (lag 22 k) (2 / (49 * α₀))).eval T * Real.exp (-(1 / (98 * α₀) * T))) := by
  obtain ⟨ha1, ha2⟩ := ha
  have ha0 : 0 < a := by linarith
  rw [dualFn_eq k _ ha0, abs_mul, abs_mul, abs_of_nonneg (by positivity),
    abs_of_nonneg (Real.exp_pos _).le, mul_assoc]
  have h1 : a⁻¹ ≤ (α₀ / 2)⁻¹ := inv_anti₀ (by positivity) ha1.le
  have h2 : |T / 49 / a| ≤ 2 / (49 * α₀) * T := by
    rw [abs_of_nonneg (by positivity), div_div, ← mul_div_right_comm,
      div_le_div_iff₀ (by positivity) (by positivity)]
    nlinarith [mul_nonneg hT (sub_nonneg.2 ha1.le)]
  have h3 : Real.exp (-(T / 49 / a)) ≤ Real.exp (-(1 / (98 * α₀) * T)) := by
    refine Real.exp_le_exp.2 (neg_le_neg ?_)
    rw [div_div, one_div_mul_eq_div, div_le_div_iff₀ (by positivity) (by positivity)]
    nlinarith [mul_nonneg hT (sub_nonneg.2 ha2.le)]
  have h4 := abs_eval_le (lag 22 k) h2
  exact mul_le_mul (pow_le_pow_left₀ (inv_nonneg.2 ha0.le) h1 _)
    (mul_le_mul h4 h3 (Real.exp_pos _).le ((abs_nonneg _).trans h4)) (by positivity) (by positivity)

/-! ### The two families of summands -/

section Terms

variable {E : Type*} [NormedAddCommGroup E]

/-- `e^{iX/7} X^k e^{-αX}`, `X = π‖x‖²`. -/
noncomputable def termA (k : ℕ) (a : ℝ) (x : E) : ℂ :=
  cexp (((π * ‖x‖ ^ 2 / 7 : ℝ) : ℂ) * I) * ((gk k a x : ℝ) : ℂ)

/-- `e^{-iX/7} G_k(X/49, α)`, `X = π‖x‖²`. -/
noncomputable def termB (k : ℕ) (a : ℝ) (x : E) : ℂ :=
  cexp (((-(π * ‖x‖ ^ 2 / 7) : ℝ) : ℂ) * I) * ((dualFn 22 k (π * ‖x‖ ^ 2 / 49) a : ℝ) : ℂ)

theorem norm_termA (k : ℕ) (a : ℝ) (x : E) : ‖termA k a x‖ = gk k a x := by
  rw [termA, norm_phase_mul, abs_of_nonneg (gk_nonneg k a x)]

theorem norm_termB (k : ℕ) (a : ℝ) (x : E) :
    ‖termB k a x‖ = |dualFn 22 k (π * ‖x‖ ^ 2 / 49) a| := by
  rw [termB, norm_phase_mul]

theorem hasDerivAt_termA (k : ℕ) (a : ℝ) (x : E) :
    HasDerivAt (fun a => termA k a x) (-(termA (k + 1) a x)) a := by
  have h := ((hasDerivAt_gk_aux k (π * ‖x‖ ^ 2) a).ofReal_comp).const_mul
    (cexp (((π * ‖x‖ ^ 2 / 7 : ℝ) : ℂ) * I))
  refine h.congr_deriv ?_
  rw [termA, gk]
  push_cast
  ring

theorem hasDerivAt_termB (k : ℕ) {a : ℝ} (ha : 0 < a) (x : E) :
    HasDerivAt (fun a => termB k a x) (-(termB (k + 1) a x)) a := by
  have h := ((hasDerivAt_dualFn 22 k (π * ‖x‖ ^ 2 / 49) ha).ofReal_comp).const_mul
    (cexp (((-(π * ‖x‖ ^ 2 / 7) : ℝ) : ℂ) * I))
  refine h.congr_deriv ?_
  rw [termB]
  push_cast
  ring

end Terms

section Sums

variable {E : Type*} [NormedAddCommGroup E] [InnerProductSpace ℝ E] [FiniteDimensional ℝ E]
  (L : Submodule ℤ E) [DiscreteTopology L]

theorem summable_termA (k : ℕ) {a : ℝ} (ha : 0 < a) : Summable fun x : L => termA k a (x : E) :=
  Summable.of_norm (by simpa only [norm_termA] using summable_gk L k ha)

theorem summable_dualFn_bound (k : ℕ) {α₀ : ℝ} (hα₀ : 0 < α₀) :
    Summable fun x : L => ((α₀ / 2)⁻¹) ^ (22 + k) *
      ((absPoly (lag 22 k) (2 / (49 * α₀))).eval (π * ‖(x : E)‖ ^ 2) *
        Real.exp (-(1 / (98 * α₀) * (π * ‖(x : E)‖ ^ 2)))) :=
  (summable_poly_exp L (absPoly (lag 22 k) (2 / (49 * α₀)))
    (β := 1 / (98 * α₀)) (by positivity)).mul_left _

theorem summable_termB (k : ℕ) {a : ℝ} (ha : 0 < a) :
    Summable fun x : L => termB k a (x : E) := by
  refine Summable.of_norm_bounded (summable_dualFn_bound L k ha) fun x => ?_
  rw [norm_termB]
  have hmem : a ∈ Set.Ioo (a / 2) (2 * a) := ⟨by linarith, by linarith⟩
  have hT : 0 ≤ π * ‖(x : E)‖ ^ 2 := by positivity
  exact abs_dualFn_le k ha hT hmem

theorem hasDerivAt_tsum_termA (k : ℕ) {α₀ : ℝ} (hα₀ : 0 < α₀) :
    HasDerivAt (fun a => ∑' x : L, termA k a (x : E))
      (-(∑' x : L, termA (k + 1) α₀ (x : E))) α₀ := by
  have hu : Summable fun x : L => gk (k + 1) (α₀ / 2) (x : E) :=
    summable_gk L (k + 1) (half_pos hα₀)
  have hg : ∀ (x : L) (a : ℝ), a ∈ Set.Ioi (α₀ / 2) →
      HasDerivAt (fun a => termA k a (x : E)) (-termA (k + 1) a (x : E)) a :=
    fun x a _ => hasDerivAt_termA k a (x : E)
  have hg' : ∀ (x : L) (a : ℝ), a ∈ Set.Ioi (α₀ / 2) →
      ‖-termA (k + 1) a (x : E)‖ ≤ gk (k + 1) (α₀ / 2) (x : E) := by
    intro x a ha
    rw [norm_neg, norm_termA]
    exact gk_anti (k + 1) (le_of_lt ha) (x : E)
  have hmem : α₀ ∈ Set.Ioi (α₀ / 2) := Set.mem_Ioi.2 (by linarith)
  have h := hasDerivAt_tsum_of_isPreconnected hu isOpen_Ioi isPreconnected_Ioi hg hg' hmem
    (summable_termA L k hα₀) hmem
  rwa [tsum_neg] at h

theorem hasDerivAt_tsum_termB (k : ℕ) {α₀ : ℝ} (hα₀ : 0 < α₀) :
    HasDerivAt (fun a => ∑' x : L, termB k a (x : E))
      (-(∑' x : L, termB (k + 1) α₀ (x : E))) α₀ := by
  have h := hasDerivAt_tsum_of_isPreconnected (g := fun (x : L) a => termB k a (x : E))
    (g' := fun (x : L) a => -termB (k + 1) a (x : E))
    (u := fun x : L => ((α₀ / 2)⁻¹) ^ (22 + (k + 1)) *
      ((absPoly (lag 22 (k + 1)) (2 / (49 * α₀))).eval (π * ‖(x : E)‖ ^ 2) *
        Real.exp (-(1 / (98 * α₀) * (π * ‖(x : E)‖ ^ 2)))))
    (t := Set.Ioo (α₀ / 2) (2 * α₀)) (y₀ := α₀) (y := α₀)
    ((summable_poly_exp L _ (by positivity)).mul_left _) isOpen_Ioo isPreconnected_Ioo
    (fun x a ha => hasDerivAt_termB k (by linarith [ha.1]) (x : E))
    (fun x a ha => by
      rw [norm_neg, norm_termB]
      exact abs_dualFn_le (k + 1) hα₀ (by positivity) ha)
    ⟨by linarith, by linarith⟩ (summable_termB L k hα₀) ⟨by linarith, by linarith⟩
  rwa [tsum_neg] at h

end Sums

section Main

variable {E : Type*} [NormedAddCommGroup E] [InnerProductSpace ℝ E] [FiniteDimensional ℝ E]
  [MeasurableSpace E] [BorelSpace E]

theorem tsum_termA_eq (hdim : Module.finrank ℝ E = 44)
    (L : Submodule ℤ E) [DiscreteTopology L] [IsZLattice ℝ L]
    (hlev : ∀ y ∈ ZLattice.dual L, ∃ m : ℤ, 7 * ‖y‖ ^ 2 = 2 * m) (k : ℕ) :
    ∀ {α : ℝ}, 0 < α →
      ∑' x : L, termA k α (x : E) = -((7 : ℂ) ^ 22)⁻¹ * ∑' x : L, termB k α (x : E) := by
  induction k with
  | zero =>
    intro α hα
    have hαC : (α : ℂ) ≠ 0 := ofReal_ne_zero.2 hα.ne'
    have h := gaussian_two_step hdim L hlev hα
    have eA : ∀ x : L, termA 0 α (x : E) =
        cexp (-(π * ((α : ℂ) - I / 7)) * ‖(x : E)‖ ^ 2) := by
      intro x
      rw [termA, gk, pow_zero, one_mul, Complex.ofReal_exp, ← Complex.exp_add]
      congr 1
      push_cast
      ring
    have eB : ∀ x : L, termB 0 α (x : E) =
        ((α : ℂ) ^ 22)⁻¹ * cexp (-(π * (1 / (49 * α) + I / 7)) * ‖(x : E)‖ ^ 2) := by
      intro x
      have e : cexp (-(π * (1 / (49 * α) + I / 7)) * ‖(x : E)‖ ^ 2) =
          cexp (((-(π * ‖(x : E)‖ ^ 2 / 7) : ℝ) : ℂ) * I) *
            cexp (((-(π * ‖(x : E)‖ ^ 2 / 49 / α) : ℝ) : ℂ)) := by
        rw [← Complex.exp_add]
        congr 1
        push_cast
        field_simp
        ring
      rw [termB, dualFn_eq 0 _ hα, e]
      simp only [lag, eval_one]
      push_cast
      ring
    rw [tsum_congr eA, tsum_congr eB, tsum_mul_left, h, mul_pow]
    ring
  | succ k ih =>
    intro α hα
    have h1 := hasDerivAt_tsum_termA L k hα
    have h2 := (hasDerivAt_tsum_termB L k hα).const_mul (-((7 : ℂ) ^ 22)⁻¹)
    have h3 : (fun a => ∑' x : L, termA k a (x : E)) =ᶠ[nhds α]
        fun a => -((7 : ℂ) ^ 22)⁻¹ * ∑' x : L, termB k a (x : E) := by
      filter_upwards [Ioi_mem_nhds hα] with a ha using ih ha
    have h4 := (h3.hasDerivAt_iff.1 h1).unique h2
    rw [mul_neg] at h4
    exact neg_injective h4

/-- **The two-step identity for monomials.**  With `X = π‖x‖²`,
`∑_{x ∈ L} e^{iX/7} X^k e^{-αX} = -7^(-22) ∑_{x ∈ L} e^{-iX/7} G_k(X/49, α)`. -/
theorem two_step_monomial (hdim : Module.finrank ℝ E = 44)
    (L : Submodule ℤ E) [DiscreteTopology L] [IsZLattice ℝ L]
    (hlev : ∀ y ∈ ZLattice.dual L, ∃ m : ℤ, 7 * ‖y‖ ^ 2 = 2 * m) (k : ℕ) {α : ℝ} (hα : 0 < α) :
    ∑' x : L, cexp (((π * ‖(x : E)‖ ^ 2 / 7 : ℝ) : ℂ) * I) *
        (((π * ‖(x : E)‖ ^ 2) ^ k * Real.exp (-(α * (π * ‖(x : E)‖ ^ 2))) : ℝ) : ℂ) =
      -((7 : ℂ) ^ 22)⁻¹ * ∑' x : L, cexp (((-(π * ‖(x : E)‖ ^ 2 / 7) : ℝ) : ℂ) * I) *
        ((dualFn 22 k (π * ‖(x : E)‖ ^ 2 / 49) α : ℝ) : ℂ) :=
  tsum_termA_eq hdim L hlev k hα

end Main

end TwoStep

end Conway99LP

#print axioms Conway99LP.TwoStep.two_step_monomial
