import TwoStep3

/-!
# The two-step linear programming bound for an even lattice of level 7 in dimension 44

Let `L` be an even full lattice in a Euclidean space of dimension `44` with `7‖y‖² ∈ 2ℤ` for all
`y` in the dual lattice and minimum `‖x‖² ≥ 14`.  For real polynomials `p0, pc, ps` put
`F = twoF p0 pc ps` and `q0 = dualPoly 22 (1/7) p0`.  The mixed Poisson identity
(`Conway99LP.TwoStep.tsum_twoF`)

`∑_{x ∈ L} F(π‖x‖²) e^{-π‖x‖²/7} = covol(L)⁻¹ 7^22 ∑_{y ∈ L*} q0(π‖y‖²) e^{-7π‖y‖²}`

gives `Conway99LP.twostep_lp_bound`: if `F(2πn) ≤ 0` for `n ≥ 8`, `F(14π) ≤ M`, there are at most
`U` vectors of norm `14`, and `q0(2πl/7) ≥ 0` for `l ≥ 1`, then for every finite set `S` of nonzero
dual vectors

`7^22 (q0(0) + ∑_{y ∈ S} q0(π‖y‖²) e^{-7π‖y‖²}) ≤ covol(L) (F(0) + U M e^{-2π})`.
-/

open Polynomial MeasureTheory
open scoped Real

namespace Conway99LP

open TwoStep

/-- **The two-step linear programming bound.** -/
theorem twostep_lp_bound
    {E : Type*} [NormedAddCommGroup E] [InnerProductSpace ℝ E] [FiniteDimensional ℝ E]
    [MeasurableSpace E] [BorelSpace E] (hdim : Module.finrank ℝ E = 44)
    (L : Submodule ℤ E) [DiscreteTopology L] [IsZLattice ℝ L]
    (heven : ∀ x ∈ L, ∃ m : ℤ, ‖x‖ ^ 2 = 2 * m)
    (hlev : ∀ y ∈ ZLattice.dual L, ∃ m : ℤ, 7 * ‖y‖ ^ 2 = 2 * m)
    (hmin : ∀ x ∈ L, x ≠ 0 → 14 ≤ ‖x‖ ^ 2)
    (p0 pc ps : ℝ[X])
    (U : ℕ) (hU : ∀ T : Finset E, (∀ x ∈ T, x ∈ L ∧ ‖x‖ ^ 2 = 14) → T.card ≤ U)
    (M : ℝ) (hM0 : 0 ≤ M) (hM : twoF p0 pc ps (14 * π) ≤ M)
    (hneg : ∀ n : ℕ, 8 ≤ n → twoF p0 pc ps (2 * π * n) ≤ 0)
    (hq : ∀ l : ℕ, 1 ≤ l → 0 ≤ (dualPoly 22 (1/7) p0).eval (2 * π * l / 7))
    (S : Finset E) (hS : ∀ y ∈ S, y ∈ ZLattice.dual L) (hS0 : (0 : E) ∉ S) :
    7 ^ 22 * ((dualPoly 22 (1/7) p0).eval 0 +
        ∑ y ∈ S, (dualPoly 22 (1/7) p0).eval (π * ‖y‖ ^ 2) * Real.exp (-(7 * (π * ‖y‖ ^ 2))))
      ≤ ZLattice.covolume L * (twoF p0 pc ps 0 + U * (M * Real.exp (-(2 * π)))) := by
  classical
  obtain ⟨f, hf⟩ : ∃ f : L → ℝ, ∀ x : L, f x =
      twoF p0 pc ps (π * ‖(x : E)‖ ^ 2) * Real.exp (-(π * ‖(x : E)‖ ^ 2 / 7)) :=
    ⟨_, fun _ => rfl⟩
  obtain ⟨g, hg⟩ : ∃ g : E → ℝ, ∀ y : E, g y =
      (dualPoly 22 (1/7) p0).eval (π * ‖y‖ ^ 2) * Real.exp (-(7 * (π * ‖y‖ ^ 2))) :=
    ⟨_, fun _ => rfl⟩
  have hsumL : Summable f := (summable_twoF L p0 pc ps).congr fun x => (hf x).symm
  have hsumD : Summable fun y : ZLattice.dual L => g y :=
    (summable_dual_side hdim L p0).congr fun y => (hg y).symm
  have hP : ∑' x : L, f x =
      (ZLattice.covolume L)⁻¹ * (7 ^ 22 * ∑' y : ZLattice.dual L, g y) := by
    rw [tsum_congr hf, tsum_congr fun y : ZLattice.dual L => hg y]
    exact tsum_twoF hdim L hlev p0 pc ps
  have hcov : 0 < ZLattice.covolume L := ZLattice.covolume_pos L volume
  have hexp : 0 ≤ M * Real.exp (-(2 * π)) := mul_nonneg hM0 (Real.exp_pos _).le
  -- the lattice side: a nonzero `x` has `‖x‖² = 2n`, `n ≥ 7`
  have hterm : ∀ x : L, x ≠ 0 →
      f x ≤ if ‖(x : E)‖ ^ 2 = 14 then M * Real.exp (-(2 * π)) else 0 := by
    intro x hx
    have hx' : (x : E) ≠ 0 := by simpa using hx
    obtain ⟨m, hm⟩ := heven x x.2
    have h14 := hmin x x.2 hx'
    have hm7 : 7 ≤ m := by
      have h1 : (14 : ℝ) ≤ 2 * m := hm ▸ h14
      have h2 : ((7 : ℤ) : ℝ) ≤ m := by
        push_cast
        linarith
      exact_mod_cast h2
    split_ifs with h
    · rw [hf, h, show π * 14 = 14 * π by ring, show -(14 * π / 7) = -(2 * π) by ring]
      exact mul_le_mul_of_nonneg_right hM (Real.exp_pos _).le
    · have hm8 : 8 ≤ m := by
        rcases hm7.lt_or_eq with h' | h'
        · omega
        · exfalso
          apply h
          rw [hm, ← h']
          norm_num
      obtain ⟨n, rfl⟩ : ∃ n : ℕ, m = n := ⟨m.toNat, (Int.toNat_of_nonneg (by omega)).symm⟩
      have hn : 8 ≤ n := by exact_mod_cast hm8
      have h1 := hneg n hn
      rw [hf, hm, show π * (2 * (((n : ℕ) : ℤ) : ℝ)) = 2 * π * n by push_cast; ring]
      exact mul_nonpos_of_nonpos_of_nonneg h1 (Real.exp_pos _).le
  have hleft : ∑' x : L, f x ≤ twoF p0 pc ps 0 + U * (M * Real.exp (-(2 * π))) := by
    rw [hsumL.tsum_eq_add_tsum_ite (0 : L)]
    have hf0 : f 0 = twoF p0 pc ps 0 := by
      rw [hf]
      simp
    rw [hf0]
    refine add_le_add le_rfl ?_
    refine tsum_le_of_sum_le' (mul_nonneg (Nat.cast_nonneg _) hexp) fun s => ?_
    have hcard : (s.filter fun x : L => ‖(x : E)‖ ^ 2 = 14).card ≤ U := by
      have h1 := hU ((s.filter fun x : L => ‖(x : E)‖ ^ 2 = 14).image fun x : L => (x : E)) (by
        intro y hy
        obtain ⟨x, hx, rfl⟩ := Finset.mem_image.1 hy
        exact ⟨x.2, (Finset.mem_filter.1 hx).2⟩)
      rwa [Finset.card_image_of_injective _ Subtype.val_injective] at h1
    calc ∑ x ∈ s, (if x = 0 then 0 else f x)
        ≤ ∑ x ∈ s, (if ‖(x : E)‖ ^ 2 = 14 then M * Real.exp (-(2 * π)) else 0) := by
          refine Finset.sum_le_sum fun x _ => ?_
          by_cases h0 : x = 0
          · simp only [h0, ↓reduceIte]
            split_ifs
            · exact hexp
            · exact le_rfl
          · simp only [h0, ↓reduceIte]
            exact hterm x h0
      _ = (s.filter fun x : L => ‖(x : E)‖ ^ 2 = 14).card * (M * Real.exp (-(2 * π))) := by
          rw [← Finset.sum_filter, Finset.sum_const, nsmul_eq_mul]
      _ ≤ U * (M * Real.exp (-(2 * π))) :=
          mul_le_mul_of_nonneg_right (Nat.cast_le.2 hcard) hexp
  -- the dual side: a nonzero `y` has `π‖y‖² = 2πl/7`, `l ≥ 1`
  have hq' : ∀ y ∈ ZLattice.dual L, y ≠ 0 → 0 ≤ g y := by
    intro y hy hy0
    obtain ⟨m, hm⟩ := hlev y hy
    have hpos : 0 < ‖y‖ ^ 2 := by positivity
    have hm1 : 1 ≤ m := by
      have h1 : (0 : ℝ) < 2 * m := hm ▸ (by positivity)
      have h2 : ((0 : ℤ) : ℝ) < m := by
        push_cast
        linarith
      have h3 : (0 : ℤ) < m := by exact_mod_cast h2
      omega
    obtain ⟨l, rfl⟩ : ∃ l : ℕ, m = l := ⟨m.toNat, (Int.toNat_of_nonneg (by omega)).symm⟩
    have hl : 1 ≤ l := by exact_mod_cast hm1
    have e : π * ‖y‖ ^ 2 = 2 * π * l / 7 := by
      have h1 : ‖y‖ ^ 2 = 2 * (l : ℝ) / 7 := by
        push_cast at hm
        linarith
      rw [h1]
      ring
    rw [hg, e]
    exact mul_nonneg (hq l hl) (Real.exp_pos _).le
  have hright : ∑ y ∈ insert 0 S, g y ≤ ∑' y : ZLattice.dual L, g y := by
    have hmem : ∀ y ∈ insert 0 S, y ∈ ZLattice.dual L := by
      intro y hy
      rcases Finset.mem_insert.1 hy with rfl | hy
      · exact zero_mem _
      · exact hS y hy
    rw [← Finset.sum_subtype_of_mem _ hmem]
    refine Summable.sum_le_tsum _ (fun m hm => ?_) hsumD
    refine hq' m m.2 fun h0 => hm ?_
    rw [Finset.mem_subtype, h0]
    exact Finset.mem_insert_self _ _
  rw [Finset.sum_insert hS0] at hright
  have hg0 : g 0 = (dualPoly 22 (1/7) p0).eval 0 := by
    rw [hg]
    simp
  rw [hg0] at hright
  have hP' : 7 ^ 22 * ∑' y : ZLattice.dual L, g y = ZLattice.covolume L * ∑' x : L, f x := by
    rw [hP]
    field_simp
  have hsumS : ∑ y ∈ S, (dualPoly 22 (1/7) p0).eval (π * ‖y‖ ^ 2) *
      Real.exp (-(7 * (π * ‖y‖ ^ 2))) = ∑ y ∈ S, g y :=
    Finset.sum_congr rfl fun y _ => (hg y).symm
  rw [hsumS]
  have h1 : 7 ^ 22 * ((dualPoly 22 (1/7) p0).eval 0 + ∑ y ∈ S, g y) ≤
      7 ^ 22 * ∑' y : ZLattice.dual L, g y :=
    mul_le_mul_of_nonneg_left hright (by positivity)
  exact h1.trans (hP'.le.trans (mul_le_mul_of_nonneg_left hleft hcov.le))

end Conway99LP

#print axioms Conway99LP.TwoStep.gaussian_two_step
#print axioms Conway99LP.TwoStep.two_step_monomial
#print axioms Conway99LP.TwoStep.two_step_poly
#print axioms Conway99LP.TwoStep.tsum_cos_eq_zero
#print axioms Conway99LP.TwoStep.tsum_sin_eq_zero
#print axioms Conway99LP.TwoStep.tsum_twoF
#print axioms Conway99LP.twostep_lp_bound
