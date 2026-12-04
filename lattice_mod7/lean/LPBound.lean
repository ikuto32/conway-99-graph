import LPDefs
import TauCeti.Analysis.Fourier.Poisson.Lattice
import TauCeti.Analysis.Distribution.SchwartzSpace.Gaussian

/-!
# The linear programming bound with known dual vectors (§19 of the note)

Let `L` be a full lattice in a Euclidean space `E` of dimension `n`, `p` a real polynomial and
`α > 0`.  Put `f(x) = p(π‖x‖²) exp(-π α ‖x‖²)` and `q = dualPoly (n/2) α p`.

* `Conway99LP.LPBound.fourier_monomial_mul_gaussian`: the Fourier transform of
  `x ↦ (π‖x‖²)^k exp(-α π‖x‖²)` is
  `ξ ↦ α^(-n/2-k) Λ_k(π‖ξ‖²/α) exp(-π‖ξ‖²/α)`, `Λ_k = lag (n/2) k`.
  The proof is by induction on `k`: the case `k = 0` is Mathlib's
  `fourier_gaussian_innerProductSpace`, and the step differentiates both sides in `α`
  (differentiation under the integral sign on the left, the recursion defining `lag` on the right).
* `Conway99LP.LPBound.fourier_lpS`: hence `𝓕 f (ξ) = α^(-n/2) q(π‖ξ‖²) exp(-π‖ξ‖²/α)`.
* `Conway99LP.lp_bound`: if `p(π‖x‖²) ≤ 0` for all nonzero `x ∈ L` and `q(π‖y‖²) ≥ 0` for all
  `y` in the dual lattice, then for every finite set `S` of nonzero dual vectors

  `α^(-n/2) (q(0) + ∑_{y ∈ S} q(π‖y‖²) exp(-π‖y‖²/α)) ≤ covol(L) p(0)`.

  This is Poisson summation (Tau Ceti's `SchwartzMap.tsum_eq_tsum_dual_fourier`) for `f` at `0`.
-/

open Polynomial MeasureTheory
open scoped FourierTransform SchwartzMap RealInnerProductSpace Real

namespace Conway99LP

namespace LPBound

/-! ### The dual side as a function of `α` -/

/-- `G_k(Y, α) = α^(-h-k) Λ_k(Y/α) exp(-Y/α)`. -/
noncomputable def dualFn (h : ℝ) (k : ℕ) (Y α : ℝ) : ℝ :=
  α ^ (-h - k) * (lag h k).eval (Y / α) * Real.exp (-(Y / α))

/-- `-∂/∂α G_k = G_{k+1}`: this is the recursion defining `lag`. -/
theorem hasDerivAt_dualFn (h : ℝ) (k : ℕ) (Y : ℝ) {α : ℝ} (hα : 0 < α) :
    HasDerivAt (dualFn h k Y) (-(dualFn h (k + 1) Y α)) α := by
  have h1 : HasDerivAt (fun a : ℝ => a ^ (-h - k)) ((-h - k) * α ^ (-h - k - 1)) α :=
    Real.hasDerivAt_rpow_const (Or.inl hα.ne')
  have h2 : HasDerivAt (fun a : ℝ => Y / a) (-Y / α ^ 2) α := by
    have := (hasDerivAt_inv hα.ne').const_mul Y
    convert this using 1
    · funext a
      rw [div_eq_mul_inv]
    · field_simp
  have h3 : HasDerivAt (fun a : ℝ => (lag h k).eval (Y / a))
      ((derivative (lag h k)).eval (Y / α) * (-Y / α ^ 2)) α :=
    ((lag h k).hasDerivAt (Y / α)).comp α h2
  have h4 : HasDerivAt (fun a : ℝ => Real.exp (-(Y / a)))
      (Real.exp (-(Y / α)) * (-(-Y / α ^ 2))) α := h2.neg.exp
  have h5 := (h1.mul h3).mul h4
  refine h5.congr_deriv ?_
  have e1 : α ^ (-h - k - 1) = α ^ (-h - k) / α := Real.rpow_sub_one hα.ne' _
  have e2 : α ^ (-h - ((k + 1 : ℕ) : ℝ)) = α ^ (-h - k) / α := by
    rw [← Real.rpow_sub_one hα.ne']
    push_cast
    ring_nf
  simp only [Pi.mul_apply, dualFn, lag, e1, e2, eval_add, eval_mul, eval_sub, eval_C, eval_X]
  field_simp
  ring

/-- `α^(-h) q(Y) exp(-Y/α) = ∑ a_k G_k(Y, α)` for `q = dualPoly h α p`, `p = ∑ a_k X^k`. -/
theorem eval_dualPoly (h : ℝ) {α : ℝ} (hα : 0 < α) (p : ℝ[X]) (Y : ℝ) :
    α ^ (-h) * (dualPoly h α p).eval Y * Real.exp (-(Y / α)) =
      ∑ k ∈ p.support, p.coeff k * dualFn h k Y α := by
  rw [dualPoly, sum_def, eval_finsetSum, Finset.mul_sum, Finset.sum_mul]
  refine Finset.sum_congr rfl fun k _ => ?_
  simp only [eval_mul, eval_C, eval_comp, eval_X, dualFn]
  rw [Real.rpow_sub hα, Real.rpow_natCast, inv_pow, inv_mul_eq_div]
  ring

/-! ### The functions `x ↦ (π‖x‖²)^k exp(-α π‖x‖²)` -/

section Norm

variable {E : Type*} [NormedAddCommGroup E]

/-- `g_k(α, x) = (π‖x‖²)^k exp(-α π‖x‖²)`. -/
noncomputable def gk (k : ℕ) (α : ℝ) (x : E) : ℝ :=
  (π * ‖x‖ ^ 2) ^ k * Real.exp (-(α * (π * ‖x‖ ^ 2)))

theorem gk_nonneg (k : ℕ) (α : ℝ) (x : E) : 0 ≤ gk k α x := by
  unfold gk
  positivity

theorem continuous_gk (k : ℕ) (α : ℝ) : Continuous (gk k α : E → ℝ) := by
  unfold gk
  fun_prop

theorem gk_anti (k : ℕ) {a b : ℝ} (hab : b ≤ a) (x : E) : gk k a x ≤ gk k b x := by
  unfold gk
  refine mul_le_mul_of_nonneg_left (Real.exp_le_exp.2 (neg_le_neg ?_)) (by positivity)
  exact mul_le_mul_of_nonneg_right hab (by positivity)

theorem hasDerivAt_gk_aux (k : ℕ) (t α : ℝ) :
    HasDerivAt (fun a : ℝ => t ^ k * Real.exp (-(a * t)))
      (-(t ^ (k + 1) * Real.exp (-(α * t)))) α := by
  have h1 : HasDerivAt (fun a : ℝ => -(a * t)) (-t) α := by
    have h0 := ((hasDerivAt_id α).mul_const t).neg
    simp only [id, one_mul] at h0
    exact h0
  have := (h1.exp).const_mul (t ^ k)
  convert this using 1
  ring

end Norm

section Inner

variable {E : Type*} [NormedAddCommGroup E] [InnerProductSpace ℝ E]

theorem hasTemperateGrowth_powfn (k : ℕ) :
    (fun x : E => (((π * ‖x‖ ^ 2) ^ k : ℝ) : ℂ)).HasTemperateGrowth := by
  have h1 : (fun x : E => π * ‖x‖ ^ 2).HasTemperateGrowth :=
    (Function.HasTemperateGrowth.const π).mul (Function.hasTemperateGrowth_norm_sq E)
  exact Complex.hasTemperateGrowth_ofReal.comp (h1.pow k)

/-- The Schwartz function `x ↦ (π‖x‖²)^k exp(-α π‖x‖²)`. -/
noncomputable def gkS (k : ℕ) {α : ℝ} (hα : 0 < α) : 𝓢(E, ℂ) :=
  SchwartzMap.smulLeftCLM ℂ (fun x : E => (((π * ‖x‖ ^ 2) ^ k : ℝ) : ℂ))
    (SchwartzMap.gaussian (b := ((π * α : ℝ) : ℂ))
      (by rw [Complex.ofReal_re]; exact mul_pos Real.pi_pos hα))

theorem gkS_apply (k : ℕ) {α : ℝ} (hα : 0 < α) (x : E) :
    gkS k hα x = ((gk k α x : ℝ) : ℂ) := by
  rw [gkS, SchwartzMap.smulLeftCLM_apply_apply (hasTemperateGrowth_powfn k),
    SchwartzMap.gaussian_apply, gk]
  push_cast
  rw [smul_eq_mul]
  congr 2
  ring

/-- The integrand of the Fourier transform of `gk`. -/
noncomputable def fInt (ξ : E) (k : ℕ) (α : ℝ) (x : E) : ℂ :=
  Complex.exp (((-2 * π * ⟪x, ξ⟫ : ℝ) : ℂ) * Complex.I) * ((gk k α x : ℝ) : ℂ)

theorem norm_fInt (ξ : E) (k : ℕ) (α : ℝ) (x : E) : ‖fInt ξ k α x‖ = gk k α x := by
  rw [fInt, norm_mul, Complex.norm_exp_ofReal_mul_I, one_mul, Complex.norm_real,
    Real.norm_of_nonneg (gk_nonneg k α x)]

theorem continuous_fInt (ξ : E) (k : ℕ) (α : ℝ) : Continuous (fInt ξ k α) := by
  unfold fInt
  have := continuous_gk (E := E) k α
  fun_prop

theorem hasDerivAt_fInt (ξ : E) (k : ℕ) (α : ℝ) (x : E) :
    HasDerivAt (fun a => fInt ξ k a x) (-(fInt ξ (k + 1) α x)) α := by
  have h := (hasDerivAt_gk_aux k (π * ‖x‖ ^ 2) α).ofReal_comp
  have := h.const_mul (Complex.exp (((-2 * π * ⟪x, ξ⟫ : ℝ) : ℂ) * Complex.I))
  convert this using 1
  · simp [fInt, gk]
  · simp [fInt, gk]

/-- The Schwartz function `x ↦ p(π‖x‖²) exp(-α π‖x‖²)`. -/
noncomputable def lpS (p : ℝ[X]) {α : ℝ} (hα : 0 < α) : 𝓢(E, ℂ) :=
  ∑ k ∈ p.support, (p.coeff k : ℂ) • gkS k hα

theorem lpS_apply (p : ℝ[X]) {α : ℝ} (hα : 0 < α) (x : E) :
    lpS p hα x =
      ((p.eval (π * ‖x‖ ^ 2) * Real.exp (-(α * (π * ‖x‖ ^ 2))) : ℝ) : ℂ) := by
  rw [lpS, _root_.sum_apply, eval_eq_sum, sum_def, Finset.sum_mul]
  push_cast
  refine Finset.sum_congr rfl fun k _ => ?_
  rw [Pi.smul_apply, gkS_apply, gk, smul_eq_mul]
  push_cast
  ring

end Inner

/-! ### The Fourier transform -/

section Fourier

variable {E : Type*} [NormedAddCommGroup E] [InnerProductSpace ℝ E] [FiniteDimensional ℝ E]
  [MeasurableSpace E] [BorelSpace E]

theorem integrable_gk (k : ℕ) {α : ℝ} (hα : 0 < α) : Integrable (gk k α : E → ℝ) := by
  have h := ((gkS (E := E) k hα).integrable (μ := volume)).re
  refine h.congr (Filter.Eventually.of_forall fun x => ?_)
  simp [gkS_apply]

theorem fourier_gk (ξ : E) (k : ℕ) (α : ℝ) :
    𝓕 (fun x : E => ((gk k α x : ℝ) : ℂ)) ξ = ∫ x, fInt ξ k α x := by
  rw [Real.fourier_eq']
  rfl

/-- Differentiation under the integral sign: `∂/∂α ∫ e(-⟪x,ξ⟫) g_k(α, x) dx
= -∫ e(-⟪x,ξ⟫) g_{k+1}(α, x) dx`. -/
theorem hasDerivAt_integral_fInt (ξ : E) (k : ℕ) {α₀ : ℝ} (hα₀ : 0 < α₀) :
    HasDerivAt (fun a => ∫ x, fInt ξ k a x) (-(∫ x, fInt ξ (k + 1) α₀ x)) α₀ := by
  have hs : Set.Ioi (α₀ / 2) ∈ nhds α₀ := Ioi_mem_nhds (by linarith)
  have := (hasDerivAt_integral_of_dominated_loc_of_deriv_le (μ := volume)
    (F := fun a x => fInt ξ k a x) (F' := fun a x => -(fInt ξ (k + 1) a x))
    (bound := gk (k + 1) (α₀ / 2)) hs
    (Filter.Eventually.of_forall fun a => (continuous_fInt ξ k a).aestronglyMeasurable)
    ((integrable_gk k hα₀).mono' (continuous_fInt ξ k α₀).aestronglyMeasurable
      (Filter.Eventually.of_forall fun x => (norm_fInt ξ k α₀ x).le))
    (continuous_fInt ξ (k + 1) α₀).neg.aestronglyMeasurable
    (Filter.Eventually.of_forall fun x a ha => ?_)
    (integrable_gk (k + 1) (by linarith))
    (Filter.Eventually.of_forall fun x a _ => hasDerivAt_fInt ξ k a x)).2
  · rwa [integral_neg] at this
  · rw [norm_neg, norm_fInt]
    exact gk_anti (k + 1) (le_of_lt ha) x

theorem integral_fInt_eq (k : ℕ) : ∀ {α : ℝ}, 0 < α → ∀ ξ : E,
    ∫ x, fInt ξ k α x =
      ((dualFn ((Module.finrank ℝ E : ℝ) / 2) k (π * ‖ξ‖ ^ 2) α : ℝ) : ℂ) := by
  induction k with
  | zero =>
    intro α hα ξ
    have hb : 0 < ((π * α : ℝ) : ℂ).re := by
      rw [Complex.ofReal_re]
      positivity
    rw [← fourier_gk]
    have e : (fun x : E => ((gk 0 α x : ℝ) : ℂ)) =
        fun v : E => Complex.exp (-((π * α : ℝ) : ℂ) * ‖v‖ ^ 2) := by
      funext v
      simp only [gk, pow_zero, one_mul, Complex.ofReal_exp, Complex.ofReal_neg,
        Complex.ofReal_mul, Complex.ofReal_pow]
      ring_nf
    rw [e, fourier_gaussian_innerProductSpace hb]
    have hπ : (π : ℂ) ≠ 0 := Complex.ofReal_ne_zero.2 Real.pi_ne_zero
    have hα' : (α : ℂ) ≠ 0 := Complex.ofReal_ne_zero.2 hα.ne'
    have e1 : ((π : ℂ) / ((π * α : ℝ) : ℂ)) = ((α⁻¹ : ℝ) : ℂ) := by
      push_cast
      field_simp
    have e2 : -(π : ℂ) ^ 2 * (‖ξ‖ : ℂ) ^ 2 / ((π * α : ℝ) : ℂ) =
        ((-(π * ‖ξ‖ ^ 2 / α) : ℝ) : ℂ) := by
      push_cast
      field_simp
    have e3 : ((Module.finrank ℝ E : ℂ) / 2) = (((Module.finrank ℝ E : ℝ) / 2 : ℝ) : ℂ) := by
      push_cast
      rfl
    rw [e1, e2, e3, ← Complex.ofReal_cpow (inv_pos.2 hα).le, ← Complex.ofReal_exp,
      ← Complex.ofReal_mul]
    congr 1
    simp [dualFn, lag, Real.inv_rpow hα.le, Real.rpow_neg hα.le]
  | succ k ih =>
    intro α hα ξ
    have h1 := hasDerivAt_integral_fInt ξ k hα
    have h2 := (hasDerivAt_dualFn ((Module.finrank ℝ E : ℝ) / 2) k (π * ‖ξ‖ ^ 2) hα).ofReal_comp
    have h3 : (fun a => ∫ x, fInt ξ k a x) =ᶠ[nhds α]
        fun a => ((dualFn ((Module.finrank ℝ E : ℝ) / 2) k (π * ‖ξ‖ ^ 2) a : ℝ) : ℂ) := by
      filter_upwards [Ioi_mem_nhds hα] with a ha using ih ha ξ
    have h4 := (h3.hasDerivAt_iff.1 h1).unique h2
    rw [Complex.ofReal_neg] at h4
    exact neg_injective h4

/-- **Fourier transform of a monomial in `π‖x‖²` times a Gaussian.**  For `α > 0` and `n = dim E`,
`𝓕 (x ↦ (π‖x‖²)^k exp(-α π‖x‖²)) (ξ) = α^(-n/2-k) Λ_k(π‖ξ‖²/α) exp(-π‖ξ‖²/α)` with
`Λ_k = lag (n/2) k` (`= k! L_k^{(n/2-1)}`). -/
theorem fourier_monomial_mul_gaussian (k : ℕ) {α : ℝ} (hα : 0 < α) (ξ : E) :
    𝓕 (fun x : E => (((π * ‖x‖ ^ 2) ^ k * Real.exp (-(α * (π * ‖x‖ ^ 2))) : ℝ) : ℂ)) ξ =
      ((α ^ (-((Module.finrank ℝ E : ℝ) / 2) - k) *
          (lag ((Module.finrank ℝ E : ℝ) / 2) k).eval (π * ‖ξ‖ ^ 2 / α) *
        Real.exp (-(π * ‖ξ‖ ^ 2 / α)) : ℝ) : ℂ) :=
  (fourier_gk ξ k α).trans (integral_fInt_eq k hα ξ)

theorem fourier_gkS (k : ℕ) {α : ℝ} (hα : 0 < α) (ξ : E) :
    𝓕 (gkS k hα : E → ℂ) ξ =
      ((dualFn ((Module.finrank ℝ E : ℝ) / 2) k (π * ‖ξ‖ ^ 2) α : ℝ) : ℂ) := by
  have e : (gkS k hα : E → ℂ) = fun x => ((gk k α x : ℝ) : ℂ) := funext (gkS_apply k hα)
  rw [e, fourier_gk, integral_fInt_eq k hα]

/-- **Fourier transform of `f(x) = p(π‖x‖²) exp(-α π‖x‖²)`**:
`𝓕 f (ξ) = α^(-n/2) q(π‖ξ‖²) exp(-π‖ξ‖²/α)` with `q = dualPoly (n/2) α p`. -/
theorem fourier_lpS (p : ℝ[X]) {α : ℝ} (hα : 0 < α) (ξ : E) :
    𝓕 (lpS p hα : E → ℂ) ξ =
      ((α ^ (-((Module.finrank ℝ E : ℝ) / 2)) *
        (dualPoly ((Module.finrank ℝ E : ℝ) / 2) α p).eval (π * ‖ξ‖ ^ 2) *
          Real.exp (-(π * ‖ξ‖ ^ 2 / α)) : ℝ) : ℂ) := by
  rw [eval_dualPoly _ hα, ← SchwartzMap.fourier_coe, lpS, FourierTransform.fourier_sum,
    _root_.sum_apply]
  push_cast
  refine Finset.sum_congr rfl fun k _ => ?_
  rw [FourierTransform.fourier_smul, _root_.smul_apply, SchwartzMap.fourier_coe, fourier_gkS,
    smul_eq_mul]

end Fourier

end LPBound

open LPBound

/-- **The linear programming bound with known dual vectors.**  Let `L` be a full lattice in a
Euclidean space of dimension `n`, `p` a real polynomial, `α > 0` and `q = dualPoly (n/2) α p`.
If `p(π‖x‖²) ≤ 0` for all nonzero `x ∈ L` and `q(π‖y‖²) ≥ 0` for all `y` in the dual lattice, then
for every finite set `S` of nonzero vectors of the dual lattice

`α^(-n/2) (q(0) + ∑_{y ∈ S} q(π‖y‖²) exp(-π‖y‖²/α)) ≤ covol(L) p(0)`. -/
theorem lp_bound
    {E : Type*} [NormedAddCommGroup E] [InnerProductSpace ℝ E] [FiniteDimensional ℝ E]
    [MeasurableSpace E] [BorelSpace E]
    (L : Submodule ℤ E) [DiscreteTopology L] [IsZLattice ℝ L]
    (p : ℝ[X]) {α : ℝ} (hα : 0 < α)
    (hp : ∀ x ∈ L, x ≠ 0 → p.eval (π * ‖x‖ ^ 2) ≤ 0)
    (hq : ∀ y ∈ ZLattice.dual L, 0 ≤ (dualPoly (Module.finrank ℝ E / 2) α p).eval (π * ‖y‖ ^ 2))
    (S : Finset E) (hS : ∀ y ∈ S, y ∈ ZLattice.dual L) (hS0 : (0 : E) ∉ S) :
    α ^ (-(Module.finrank ℝ E : ℝ) / 2) *
        ((dualPoly (Module.finrank ℝ E / 2) α p).eval 0 +
          ∑ y ∈ S, (dualPoly (Module.finrank ℝ E / 2) α p).eval (π * ‖y‖ ^ 2) *
            Real.exp (-(π * ‖y‖ ^ 2) / α))
      ≤ ZLattice.covolume L * p.eval 0 := by
  classical
  -- Poisson summation for `f = lpS p hα` at `0`, and summability of both sides
  have hP := SchwartzMap.tsum_eq_tsum_dual_fourier (lpS p hα) L 0
  have hsumL := ZLattice.summable_poisson_left L (lpS p hα) 0
  have hsumD := ZLattice.summable_poisson_right L (lpS p hα) 0
  simp only [zero_add, inner_zero_left, Complex.ofReal_zero, mul_zero, Complex.exp_zero, mul_one,
    lpS_apply, fourier_lpS] at hP hsumL hsumD
  rw [← Complex.ofReal_tsum, ← Complex.ofReal_tsum, ← Complex.ofReal_inv, ← Complex.ofReal_mul,
    Complex.ofReal_inj] at hP
  rw [Complex.summable_ofReal] at hsumL hsumD
  have hcov : 0 < ZLattice.covolume L := ZLattice.covolume_pos L volume
  -- the lattice side: every term with `ℓ ≠ 0` is nonpositive
  have hleft : ∑' ℓ : L, p.eval (π * ‖(ℓ : E)‖ ^ 2) * Real.exp (-(α * (π * ‖(ℓ : E)‖ ^ 2)))
      ≤ p.eval 0 := by
    rw [hsumL.tsum_eq_add_tsum_ite (0 : L)]
    have h0 : ∑' ℓ : L, (if ℓ = 0 then 0 else
        p.eval (π * ‖(ℓ : E)‖ ^ 2) * Real.exp (-(α * (π * ‖(ℓ : E)‖ ^ 2)))) ≤ 0 :=
      tsum_nonpos fun ℓ => by
        split_ifs with hl
        · exact le_rfl
        · exact mul_nonpos_of_nonpos_of_nonneg (hp ℓ ℓ.2 (by simpa using hl)) (Real.exp_pos _).le
    simpa using h0
  -- the dual side: every term is nonnegative, so a finite partial sum is a lower bound
  have hright : ∑ y ∈ insert 0 S, α ^ (-((Module.finrank ℝ E : ℝ) / 2)) *
        (dualPoly ((Module.finrank ℝ E : ℝ) / 2) α p).eval (π * ‖y‖ ^ 2) *
          Real.exp (-(π * ‖y‖ ^ 2 / α)) ≤
      ∑' m : ZLattice.dual L, α ^ (-((Module.finrank ℝ E : ℝ) / 2)) *
        (dualPoly ((Module.finrank ℝ E : ℝ) / 2) α p).eval (π * ‖(m : E)‖ ^ 2) *
          Real.exp (-(π * ‖(m : E)‖ ^ 2 / α)) := by
    have hmem : ∀ y ∈ insert 0 S, y ∈ ZLattice.dual L := by
      intro y hy
      rcases Finset.mem_insert.1 hy with rfl | hy
      · exact zero_mem _
      · exact hS y hy
    rw [← Finset.sum_subtype_of_mem _ hmem]
    exact hsumD.sum_le_tsum _ fun m _ =>
      mul_nonneg (mul_nonneg (Real.rpow_nonneg hα.le _) (hq m m.2)) (Real.exp_pos _).le
  rw [Finset.sum_insert hS0] at hright
  have e : -(Module.finrank ℝ E : ℝ) / 2 = -((Module.finrank ℝ E : ℝ) / 2) := by ring
  have hlhs : α ^ (-(Module.finrank ℝ E : ℝ) / 2) *
        ((dualPoly (Module.finrank ℝ E / 2) α p).eval 0 +
          ∑ y ∈ S, (dualPoly (Module.finrank ℝ E / 2) α p).eval (π * ‖y‖ ^ 2) *
            Real.exp (-(π * ‖y‖ ^ 2) / α)) ≤
      ∑' m : ZLattice.dual L, α ^ (-((Module.finrank ℝ E : ℝ) / 2)) *
        (dualPoly ((Module.finrank ℝ E : ℝ) / 2) α p).eval (π * ‖(m : E)‖ ^ 2) *
          Real.exp (-(π * ‖(m : E)‖ ^ 2 / α)) := by
    refine le_of_eq_of_le ?_ hright
    rw [e, mul_add, Finset.mul_sum]
    simp [neg_div, mul_assoc]
  have hP' : ∑' m : ZLattice.dual L, α ^ (-((Module.finrank ℝ E : ℝ) / 2)) *
        (dualPoly ((Module.finrank ℝ E : ℝ) / 2) α p).eval (π * ‖(m : E)‖ ^ 2) *
          Real.exp (-(π * ‖(m : E)‖ ^ 2 / α)) =
      ZLattice.covolume L *
        ∑' ℓ : L, p.eval (π * ‖(ℓ : E)‖ ^ 2) * Real.exp (-(α * (π * ‖(ℓ : E)‖ ^ 2))) := by
    rw [hP]
    field_simp
  exact hlhs.trans (hP'.le.trans (mul_le_mul_of_nonneg_left hleft hcov.le))

end Conway99LP

#print axioms Conway99LP.LPBound.fourier_monomial_mul_gaussian
#print axioms Conway99LP.LPBound.fourier_lpS
#print axioms Conway99LP.lp_bound
