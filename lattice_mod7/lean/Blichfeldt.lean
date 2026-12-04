import Mathlib

/-!
# Blichfeldt's bound for the minimum of a lattice

Let `Λ` be a `ℤ`-lattice in a real inner product space `E` of dimension `n`, all of whose nonzero
vectors have norm at least `2r`.  Minkowski's convex body theorem (sphere packing with the balls
of radius `r`) gives `vol (ball 0 r) ≤ covol Λ`.  Blichfeldt's theorem improves this to

```text
(2 / (n + 2)) · vol (ball 0 (√2 · r)) ≤ covol Λ,
```

which is better by a factor `2 ^ (n/2) · 2 / (n + 2)`.

## Proof

Put `R = √2 · r` and `f x = max 0 (1 - ‖x‖² / R²)`.

1. For every `x`, `∑_{λ ∈ Λ} f (λ + x) ≤ 1`.  Indeed, if `u₁, …, u_k` are points at pairwise
   distance `≥ 2r`, then
   `k(k-1) · 4r² ≤ ∑_{i,j} ‖uᵢ - uⱼ‖² = 2k ∑ᵢ ‖uᵢ‖² - 2 ‖∑ᵢ uᵢ‖² ≤ 2k ∑ᵢ ‖uᵢ‖²`,
   so `∑ᵢ ‖uᵢ‖² ≥ (k-1) R²` and `∑ᵢ (1 - ‖uᵢ‖²/R²) ≤ 1`
   (`sum_one_sub_norm_sq_div_le_one`, `tsum_ofReal_one_sub_norm_sq_div_le_one`).
2. Unfolding over a fundamental domain `D` of `Λ`:
   `∫ f = ∫_D ∑_λ f (λ + x) dx ≤ vol D = covol Λ`.
3. By the layer cake formula,
   `∫ f = ∫₀¹ vol (ball 0 (√(1-t) · R)) dt = vol (ball 0 R) · ∫₀¹ (1-t)^(n/2) dt
        = (2 / (n + 2)) · vol (ball 0 R)`
   (`ofReal_two_div_mul_volume_ball_le_lintegral`; only `≤` is needed and proved).

## Main results

* `Conway99T.Blichfeldt.two_div_mul_volume_ball_le_covolume`: Blichfeldt's theorem in the form
  displayed above.
* `Conway99T.Blichfeldt.pow_mul_sqrt_pi_pow_le_gamma_mul_covolume`: the same with the volume of
  the ball made explicit, `(√2 · r)ⁿ · √πⁿ ≤ Γ(n/2 + 2) · covol Λ`.
* `Conway99T.Blichfeldt.pow_mul_pi_pow_le_two_pow_mul_gamma_sq_mul_covolume_sq`: if all nonzero
  vectors of `Λ` have squared norm `≥ m`, then `mⁿ · πⁿ ≤ 2ⁿ · Γ(n/2 + 2)² · (covol Λ)²`.
  (Minkowski's bound is `mⁿ · πⁿ ≤ 4ⁿ · Γ(n/2 + 1)² · (covol Λ)²`.)
-/

open MeasureTheory Metric Module
open scoped InnerProductSpace ENNReal

namespace Conway99T.Blichfeldt

variable {E : Type*} [NormedAddCommGroup E] [InnerProductSpace ℝ E]

/-! ### The pointwise bound -/

/-- The sum of the squared pairwise distances of a finite family of vectors. -/
theorem sum_sum_norm_sub_sq {ι : Type*} (s : Finset ι) (u : ι → E) :
    ∑ i ∈ s, ∑ j ∈ s, ‖u i - u j‖ ^ 2 =
      2 * (s.card * ∑ i ∈ s, ‖u i‖ ^ 2) - 2 * ‖∑ i ∈ s, u i‖ ^ 2 := by
  have h : ∀ i j, ‖u i - u j‖ ^ 2 = ‖u i‖ ^ 2 - 2 * ⟪u i, u j⟫_ℝ + ‖u j‖ ^ 2 :=
    fun i j => norm_sub_sq_real _ _
  have h2 : ‖∑ i ∈ s, u i‖ ^ 2 = ∑ i ∈ s, ∑ j ∈ s, ⟪u i, u j⟫_ℝ := by
    rw [← real_inner_self_eq_norm_sq, sum_inner]
    simp only [inner_sum]
  simp only [h, h2, Finset.sum_add_distrib, Finset.sum_sub_distrib, Finset.sum_const, nsmul_eq_mul,
    ← Finset.mul_sum]
  ring

/-- **Blichfeldt's inequality.** If the vectors `u i`, `i ∈ s`, are at pairwise distance at least
`2ρ`, then `∑ i ∈ s, (1 - ‖u i‖² / (2ρ²)) ≤ 1`. -/
theorem sum_one_sub_norm_sq_div_le_one {ι : Type*} (s : Finset ι) (u : ι → E) {ρ : ℝ}
    (hρ : 0 < ρ) (hu : ∀ i ∈ s, ∀ j ∈ s, i ≠ j → 2 * ρ ≤ ‖u i - u j‖) :
    ∑ i ∈ s, (1 - ‖u i‖ ^ 2 / (2 * ρ ^ 2)) ≤ 1 := by
  classical
  rcases s.eq_empty_or_nonempty with rfl | hs
  · simp
  have hk : (0 : ℝ) < s.card := by exact_mod_cast hs.card_pos
  have h1 := sum_sum_norm_sub_sq s u
  have h2 : ∑ i ∈ s, ∑ j ∈ s, (if i = j then (0 : ℝ) else 4 * ρ ^ 2) ≤
      ∑ i ∈ s, ∑ j ∈ s, ‖u i - u j‖ ^ 2 := by
    refine Finset.sum_le_sum fun i hi => Finset.sum_le_sum fun j hj => ?_
    split_ifs with h
    · positivity
    · have := hu i hi j hj h
      nlinarith
  have h3 : ∑ i ∈ s, ∑ j ∈ s, (if i = j then (0 : ℝ) else 4 * ρ ^ 2) =
      s.card * ((s.card - 1) * (4 * ρ ^ 2)) := by
    have h : ∀ i ∈ s, ∑ j ∈ s, (if i = j then (0 : ℝ) else 4 * ρ ^ 2) =
        (s.card - 1) * (4 * ρ ^ 2) := by
      intro i hi
      have h' : ∀ j, (if i = j then (0 : ℝ) else 4 * ρ ^ 2) =
          4 * ρ ^ 2 - (if i = j then 4 * ρ ^ 2 else 0) := by
        intro j
        split_ifs <;> simp
      simp only [h', Finset.sum_sub_distrib, Finset.sum_ite_eq, hi, ite_true, Finset.sum_const,
        nsmul_eq_mul]
      ring
    rw [Finset.sum_congr rfl h, Finset.sum_const, nsmul_eq_mul]
  have h4 : 2 * ρ ^ 2 * (s.card - 1) ≤ ∑ i ∈ s, ‖u i‖ ^ 2 := by
    have h0 : 0 ≤ ‖∑ i ∈ s, u i‖ ^ 2 := by positivity
    have h5 : (s.card : ℝ) * (2 * ρ ^ 2 * (s.card - 1)) ≤ s.card * ∑ i ∈ s, ‖u i‖ ^ 2 := by
      linarith
    exact le_of_mul_le_mul_left h5 hk
  rw [Finset.sum_sub_distrib, Finset.sum_const, nsmul_eq_mul, mul_one, ← Finset.sum_div,
    sub_le_iff_le_add, ← sub_le_iff_le_add', le_div_iff₀ (by positivity)]
  linarith

/-- If all nonzero vectors of the additive subgroup `L` have norm at least `2ρ`, then the
translates by `L` of the function `x ↦ max 0 (1 - ‖x‖² / (2ρ²))` have sum at most `1` at every
point. -/
theorem tsum_ofReal_one_sub_norm_sq_div_le_one (L : Submodule ℤ E) {ρ : ℝ} (hρ : 0 < ρ)
    (hmin : ∀ x ∈ L, x ≠ 0 → 2 * ρ ≤ ‖x‖) (x : E) :
    ∑' g : L, ENNReal.ofReal (1 - ‖(g : E) + x‖ ^ 2 / (2 * ρ ^ 2)) ≤ 1 := by
  classical
  rw [tsum_eq_iSup_sum]
  refine iSup_le fun s => ?_
  set t := s.filter fun g : L => 0 ≤ 1 - ‖(g : E) + x‖ ^ 2 / (2 * ρ ^ 2) with ht
  have h1 : ∑ g ∈ s, ENNReal.ofReal (1 - ‖(g : E) + x‖ ^ 2 / (2 * ρ ^ 2)) =
      ∑ g ∈ t, ENNReal.ofReal (1 - ‖(g : E) + x‖ ^ 2 / (2 * ρ ^ 2)) := by
    rw [ht, Finset.sum_filter]
    refine Finset.sum_congr rfl fun g _ => ?_
    split_ifs with h
    · rfl
    · exact ENNReal.ofReal_of_nonpos (le_of_not_ge h)
  rw [h1, ← ENNReal.ofReal_sum_of_nonneg (fun g hg => (Finset.mem_filter.mp hg).2)]
  refine le_trans (ENNReal.ofReal_le_ofReal
    (sum_one_sub_norm_sq_div_le_one t (fun g : L => (g : E) + x) hρ ?_)) ENNReal.ofReal_one.le
  intro g _ g' _ hne
  have h2 : (g : E) + x - ((g' : E) + x) = ((g - g' : L) : E) := by
    push_cast
    abel
  rw [h2]
  exact hmin _ (g - g').2 (by simpa [sub_eq_zero] using hne)

/-! ### The integral -/

variable [FiniteDimensional ℝ E] [MeasurableSpace E] [BorelSpace E]

/-- `∫₀¹ (1 - t)^(n/2) dt = 2 / (n + 2)`. -/
theorem integral_sqrt_one_sub_pow (n : ℕ) :
    ∫ t in (0 : ℝ)..1, √(1 - t) ^ n = 2 / (n + 2) := by
  have h1 : ∫ t in (0 : ℝ)..1, √(1 - t) ^ n = ∫ t in (0 : ℝ)..1, √t ^ n := by
    have := intervalIntegral.integral_comp_sub_left (a := (0 : ℝ)) (b := 1)
      (fun t : ℝ => √t ^ n) 1
    simpa using this
  have h2 : ∫ t in (0 : ℝ)..1, √t ^ n = ∫ t in (0 : ℝ)..1, t ^ ((n : ℝ) / 2) := by
    refine intervalIntegral.integral_congr fun t ht => ?_
    rw [Set.uIcc_of_le zero_le_one] at ht
    rw [Real.sqrt_eq_rpow, ← Real.rpow_natCast, ← Real.rpow_mul ht.1]
    congr 1
    ring
  rw [h1, h2, integral_rpow (Or.inl (by linarith [(Nat.cast_nonneg n : (0 : ℝ) ≤ n)])),
    Real.one_rpow, Real.zero_rpow (by positivity), sub_zero]
  field_simp

/-- The layer cake computation: the integral of `x ↦ max 0 (1 - ‖x‖² / R²)` over an
`n`-dimensional inner product space is (at least) `2 / (n + 2)` times the volume of the ball of
radius `R`. -/
theorem ofReal_two_div_mul_volume_ball_le_lintegral {R : ℝ} (hR : 0 < R) :
    ENNReal.ofReal (2 / (finrank ℝ E + 2)) * volume (ball (0 : E) R) ≤
      ∫⁻ x : E, ENNReal.ofReal (1 - ‖x‖ ^ 2 / R ^ 2) := by
  set n := finrank ℝ E with hn
  have hf : ∀ x : E, ENNReal.ofReal (1 - ‖x‖ ^ 2 / R ^ 2) =
      ENNReal.ofReal (max (1 - ‖x‖ ^ 2 / R ^ 2) 0) := by
    intro x
    rw [ENNReal.ofReal_max, ENNReal.ofReal_zero]
    simp
  have hmeas : Measurable fun x : E => max (1 - ‖x‖ ^ 2 / R ^ 2) 0 := by fun_prop
  simp_rw [hf]
  rw [lintegral_eq_lintegral_meas_lt (f := fun x : E => max (1 - ‖x‖ ^ 2 / R ^ 2) 0) volume
    (Filter.Eventually.of_forall fun x => le_max_right _ _) hmeas.aemeasurable]
  have hcont : Continuous fun t : ℝ => √(1 - t) ^ n := by fun_prop
  have hI : ∫⁻ t in Set.Ioo (0 : ℝ) 1, ENNReal.ofReal (√(1 - t) ^ n) =
      ENNReal.ofReal (2 / (n + 2)) := by
    rw [← ofReal_integral_eq_lintegral_ofReal
      ((hcont.integrableOn_Icc (a := 0) (b := 1)).mono_set Set.Ioo_subset_Icc_self)
      (Filter.Eventually.of_forall fun t => by positivity),
      ← integral_Ioc_eq_integral_Ioo, ← intervalIntegral.integral_of_le zero_le_one,
      integral_sqrt_one_sub_pow]
  calc ENNReal.ofReal (2 / (n + 2)) * volume (ball (0 : E) R)
      = ∫⁻ t in Set.Ioo (0 : ℝ) 1, ENNReal.ofReal (√(1 - t) ^ n) * volume (ball (0 : E) R) := by
        rw [lintegral_mul_const _ (by fun_prop), hI]
    _ = ∫⁻ t in Set.Ioo (0 : ℝ) 1, volume {a : E | t < max (1 - ‖a‖ ^ 2 / R ^ 2) 0} := by
        refine setLIntegral_congr_fun measurableSet_Ioo fun t ht => ?_
        have h1t : 0 < 1 - t := by linarith [ht.2]
        have hs : 0 < √(1 - t) := Real.sqrt_pos.mpr h1t
        have hset : {a : E | t < max (1 - ‖a‖ ^ 2 / R ^ 2) 0} = ball (0 : E) (√(1 - t) * R) := by
          ext a
          simp only [Set.mem_ofPred_eq, mem_ball_zero_iff, lt_max_iff, not_lt.mpr ht.1.le,
            or_false]
          rw [lt_sub_comm, div_lt_iff₀ (by positivity),
            ← pow_lt_pow_iff_left₀ (norm_nonneg a) (by positivity) two_ne_zero, mul_pow,
            Real.sq_sqrt h1t.le]
        change _ = volume {a : E | t < max (1 - ‖a‖ ^ 2 / R ^ 2) 0}
        rw [hset, Measure.addHaar_ball_mul_of_pos volume 0 hs R]
    _ ≤ ∫⁻ t in Set.Ioi (0 : ℝ), volume {a : E | t < max (1 - ‖a‖ ^ 2 / R ^ 2) 0} :=
        lintegral_mono_set Set.Ioo_subset_Ioi_self

/-! ### Blichfeldt's theorem -/

/-- **Blichfeldt's theorem.** Let `L` be a `ℤ`-lattice in a real inner product space `E` of
dimension `n`, all of whose nonzero vectors have norm at least `2r`. Then
`(2 / (n + 2)) · vol (ball 0 (√2 · r)) ≤ covol L`. -/
theorem two_div_mul_volume_ball_le_covolume
    (L : Submodule ℤ E) [DiscreteTopology L] [IsZLattice ℝ L] {r : ℝ} (hr : 0 < r)
    (hmin : ∀ x ∈ L, x ≠ 0 → 2 * r ≤ ‖x‖) :
    2 / (finrank ℝ E + 2) * (volume (ball (0 : E) (√2 * r))).toReal ≤ ZLattice.covolume L := by
  classical
  let b := Free.chooseBasis ℤ L
  have hfund := ZLattice.isAddFundamentalDomain b (volume : Measure E)
  have : MeasurableVAdd L E := (inferInstance : MeasurableVAdd L.toAddSubgroup E)
  have : VAddInvariantMeasure L E volume :=
    (inferInstance : VAddInvariantMeasure L.toAddSubgroup E volume)
  set D := ZSpan.fundamentalDomain (b.ofZLatticeBasis ℝ) with hD
  have hR : 0 < √2 * r := by positivity
  have hR2 : (√2 * r) ^ 2 = 2 * r ^ 2 := by rw [mul_pow, Real.sq_sqrt (by norm_num)]
  have key : ENNReal.ofReal (2 / (finrank ℝ E + 2)) * volume (ball (0 : E) (√2 * r)) ≤
      volume D := by
    calc ENNReal.ofReal (2 / (finrank ℝ E + 2)) * volume (ball (0 : E) (√2 * r))
        ≤ ∫⁻ x : E, ENNReal.ofReal (1 - ‖x‖ ^ 2 / (√2 * r) ^ 2) :=
          ofReal_two_div_mul_volume_ball_le_lintegral hR
      _ = ∑' g : L, ∫⁻ x in D, ENNReal.ofReal (1 - ‖g +ᵥ x‖ ^ 2 / (√2 * r) ^ 2) :=
          hfund.lintegral_eq_tsum'' _
      _ = ∫⁻ x in D, ∑' g : L, ENNReal.ofReal (1 - ‖(g : E) + x‖ ^ 2 / (2 * r ^ 2)) := by
          rw [lintegral_tsum]
          · simp only [hR2, Submodule.vadd_def, vadd_eq_add]
          · intro g
            have : Measurable fun x : E =>
                ENNReal.ofReal (1 - ‖(g : E) + x‖ ^ 2 / (2 * r ^ 2)) := by fun_prop
            exact this.aemeasurable
      _ ≤ ∫⁻ _ in D, 1 :=
          lintegral_mono fun x => tsum_ofReal_one_sub_norm_sq_div_le_one L hr hmin x
      _ = volume D := by simp
  rw [ZLattice.covolume_eq_measure_fundamentalDomain L volume hfund, measureReal_def]
  have hfin : volume D ≠ ⊤ := (ZSpan.fundamentalDomain_isBounded _).measure_lt_top.ne
  have h := ENNReal.toReal_mono hfin key
  rwa [ENNReal.toReal_mul, ENNReal.toReal_ofReal (by positivity)] at h

/-- **Blichfeldt's theorem**, with the volume of the ball made explicit: if all nonzero vectors of
the `ℤ`-lattice `L` in the `n`-dimensional space `E` have norm at least `2r`, then
`(√2 · r)ⁿ · √πⁿ ≤ Γ(n/2 + 2) · covol L`. -/
theorem pow_mul_sqrt_pi_pow_le_gamma_mul_covolume
    (L : Submodule ℤ E) [DiscreteTopology L] [IsZLattice ℝ L] {r : ℝ} (hr : 0 < r)
    (hmin : ∀ x ∈ L, x ≠ 0 → 2 * r ≤ ‖x‖) :
    (√2 * r) ^ finrank ℝ E * √Real.pi ^ finrank ℝ E ≤
      Real.Gamma (finrank ℝ E / 2 + 2) * ZLattice.covolume L := by
  have h := two_div_mul_volume_ball_le_covolume L hr hmin
  have hR : 0 < √2 * r := by positivity
  rcases subsingleton_or_nontrivial E with hE | hE
  · -- In dimension `0` the volume of the whole space is `1`.
    have hn0 : finrank ℝ E = 0 := finrank_zero_of_subsingleton
    have hvol : volume (ball (0 : E) (√2 * r)) = 1 := by
      have hb := (stdOrthonormalBasis ℝ E).volume_parallelepiped
      have hne : (parallelepiped (stdOrthonormalBasis ℝ E) : Set E).Nonempty := by
        refine Set.ne_empty_iff_nonempty.mp fun he => ?_
        rw [he, measure_empty] at hb
        exact zero_ne_one hb
      rw [Subsingleton.eq_univ_of_nonempty (nonempty_ball.mpr hR)]
      rwa [Subsingleton.eq_univ_of_nonempty hne] at hb
    rw [hvol, hn0] at h
    rw [hn0]
    simpa [Real.Gamma_two] using h
  set n := finrank ℝ E with hn
  have hΓ : 0 < Real.Gamma ((n : ℝ) / 2 + 1) := Real.Gamma_pos_of_pos (by positivity)
  have hΓ2 : Real.Gamma ((n : ℝ) / 2 + 2) = ((n : ℝ) / 2 + 1) * Real.Gamma ((n : ℝ) / 2 + 1) := by
    rw [← Real.Gamma_add_one (by positivity)]
    congr 1
    ring
  rw [InnerProductSpace.volume_ball, ← hn, ← ENNReal.ofReal_pow hR.le,
    ← ENNReal.ofReal_mul (by positivity), ENNReal.toReal_ofReal (by positivity)] at h
  rw [hΓ2]
  have h3 : (√2 * r) ^ n * √Real.pi ^ n =
      ((n : ℝ) / 2 + 1) * Real.Gamma ((n : ℝ) / 2 + 1) *
        (2 / (n + 2) * ((√2 * r) ^ n * (√Real.pi ^ n / Real.Gamma ((n : ℝ) / 2 + 1)))) := by
    field_simp
  rw [h3]
  exact mul_le_mul_of_nonneg_left h (by positivity)

omit [NormedAddCommGroup E] [InnerProductSpace ℝ E] [FiniteDimensional ℝ E] [MeasurableSpace E]
  [BorelSpace E] in
/-- Squaring the inequality `(√2 · √m / 2)ⁿ · √πⁿ ≤ G · c`. -/
theorem pow_mul_pi_pow_le_of_sqrt_le {m G c : ℝ} (n : ℕ) (hm : 0 ≤ m)
    (h : (√2 * (√m / 2)) ^ n * √Real.pi ^ n ≤ G * c) :
    m ^ n * Real.pi ^ n ≤ 2 ^ n * G ^ 2 * c ^ 2 := by
  have hsq : ((√2 * (√m / 2)) ^ n * √Real.pi ^ n) ^ 2 ≤ (G * c) ^ 2 :=
    pow_le_pow_left₀ (by positivity) h 2
  have h1 : (√2 * (√m / 2)) ^ 2 * 2 = m := by
    rw [mul_pow, div_pow, Real.sq_sqrt (by norm_num), Real.sq_sqrt hm]
    ring
  have h2 : ∀ a s : ℝ, (a ^ n * s ^ n) ^ 2 * 2 ^ n = (a ^ 2 * 2) ^ n * (s ^ 2) ^ n := by
    intro a s
    ring
  have hl : ((√2 * (√m / 2)) ^ n * √Real.pi ^ n) ^ 2 * 2 ^ n = m ^ n * Real.pi ^ n := by
    rw [h2, h1, Real.sq_sqrt Real.pi_pos.le]
  have hr : (G * c) ^ 2 * 2 ^ n = 2 ^ n * G ^ 2 * c ^ 2 := by ring
  rw [← hl, ← hr]
  exact mul_le_mul_of_nonneg_right hsq (by positivity)

/-- **Blichfeldt's bound for the minimum of a lattice.** If all nonzero vectors of the
`ℤ`-lattice `L` in the `n`-dimensional space `E` have squared norm at least `m > 0`, then
`mⁿ · πⁿ ≤ 2ⁿ · Γ(n/2 + 2)² · (covol L)²`. -/
theorem pow_mul_pi_pow_le_two_pow_mul_gamma_sq_mul_covolume_sq
    (L : Submodule ℤ E) [DiscreteTopology L] [IsZLattice ℝ L] {m : ℝ} (hm : 0 < m)
    (hmin : ∀ x ∈ L, x ≠ 0 → m ≤ ‖x‖ ^ 2) :
    m ^ finrank ℝ E * Real.pi ^ finrank ℝ E ≤
      2 ^ finrank ℝ E * Real.Gamma (finrank ℝ E / 2 + 2) ^ 2 * ZLattice.covolume L ^ 2 := by
  have hsm : 0 < √m := Real.sqrt_pos.mpr hm
  have hmin' : ∀ x ∈ L, x ≠ 0 → 2 * (√m / 2) ≤ ‖x‖ := by
    intro x hx hx0
    rw [mul_div_cancel₀ _ two_ne_zero]
    exact Real.sqrt_le_iff.mpr ⟨norm_nonneg x, hmin x hx hx0⟩
  exact pow_mul_pi_pow_le_of_sqrt_le _ hm.le
    (pow_mul_sqrt_pi_pow_le_gamma_mul_covolume L (by positivity : 0 < √m / 2) hmin')

end Conway99T.Blichfeldt

#print axioms Conway99T.Blichfeldt.two_div_mul_volume_ball_le_covolume
#print axioms Conway99T.Blichfeldt.pow_mul_sqrt_pi_pow_le_gamma_mul_covolume
#print axioms Conway99T.Blichfeldt.pow_mul_pi_pow_le_two_pow_mul_gamma_sq_mul_covolume_sq
