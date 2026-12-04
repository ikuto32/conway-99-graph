import Mathlib
import TcLPFinal5
import TcLambda2
import Biplane4
import TwoStep4

/-!
# `a ≥ 32` from the two-step linear programming bound, given a certificate

Let `A` be the adjacency matrix of an `srg(99,14,1,2)`, `a = rankSeven A`, and `Λ` the even
overlattice of index `3` of the `(-4)`-eigenlattice (`Conway99T.exists_overlattice`): an even
lattice of level `7` in dimension `44` with minimum `≥ 14`, covolume `√(7^a)`, at most
`choose 99 3 = 156849` vectors of norm `14` (`Conway99.card_norm_fourteen_le`), whose dual contains
the vectors `w z = P z` with `3 ∣ ∑ z`, of norm `qf A z / 63`.

`thirtytwo_le_rankSeven_of_cert` applies `Conway99LP.twostep_lp_bound` to `Λ` and the dual vectors
`w z`, `z ∈ {-1,0,1}^V` with one to four nonzero entries or five nonzero entries of mixed signs,
`3 ∣ ∑ z`: a certificate `(p0, pc, ps, M)` whose value exceeds `7^15` excludes `a = 30`; as `a` is
even and `a ≥ 30`, this gives `a ≥ 32`.

* `three_dvd_sum_iff_eighteen_dvd_qf`: `3 ∣ ∑ z ↔ 18 ∣ qf A z`;
* `twoTerm p0 m`: the term of a dual vector with `qf = m`;
* `card_norm_fourteen_overlattice_le`, `sum_dual_layers_eq`: the two inputs, for any `L, w, φ` with
  the properties of `exists_overlattice`.
-/

open Matrix Polynomial Module
open scoped Real

namespace Conway99T

open Conway99LP

variable {V : Type*} [Fintype V] [DecidableEq V] {A : Matrix V V ℤ}

omit [DecidableEq V] in
/-- If `9 ∣ qf A z` then `3 ∣ ∑ z`. -/
theorem three_dvd_sum_of_nine_dvd_qf {z : V → ℤ} (h : (9 : ℤ) ∣ qf A z) :
    (3 : ℤ) ∣ ∑ u, z u := by
  obtain ⟨c, hc⟩ := h
  have h2 : (3 : ℤ) ∣ (∑ u, z u) ^ 2 := by
    refine ⟨3 * c - 9 * (z ⬝ᵥ z) + 3 * (z ⬝ᵥ A.mulVec z), ?_⟩
    unfold qf at hc
    linarith
  exact Int.prime_three.dvd_of_dvd_pow h2

/-- `3 ∣ ∑ z ↔ 18 ∣ qf A z`. -/
theorem three_dvd_sum_iff_eighteen_dvd_qf (hA : Conway99.IsTarget A) (z : V → ℤ) :
    (3 : ℤ) ∣ ∑ u, z u ↔ (18 : ℤ) ∣ qf A z :=
  ⟨fun h => eighteen_dvd_qf hA h,
    fun h => three_dvd_sum_of_nine_dvd_qf (Dvd.dvd.trans ⟨2, by norm_num⟩ h)⟩

/-- The term of the dual vectors of `Λ` with `qf = m` (only `18 ∣ m` occurs for `3 ∣ ∑ z`). -/
noncomputable def twoTerm (p0 : ℝ[X]) (m : ℤ) : ℝ :=
  if (18 : ℤ) ∣ m then
    (dualPoly 22 (1/7) p0).eval (π * ((m : ℝ) / 63)) * Real.exp (-(7 * (π * ((m : ℝ) / 63))))
  else 0

theorem twoTerm_of_dvd (p0 : ℝ[X]) {m : ℤ} (h : (18 : ℤ) ∣ m) :
    twoTerm p0 m =
      (dualPoly 22 (1/7) p0).eval (π * ((m : ℝ) / 63)) * Real.exp (-(7 * (π * ((m : ℝ) / 63)))) := by
  simp only [twoTerm, h, ↓reduceIte]

theorem twoTerm_of_not_dvd (p0 : ℝ[X]) {m : ℤ} (h : ¬ (18 : ℤ) ∣ m) : twoTerm p0 m = 0 := by
  simp only [twoTerm, h, ↓reduceIte]

/-- The set of the `z ∈ {-1,0,1}^V` with one to four nonzero entries, or five nonzero entries of
mixed signs. -/
theorem mem_layers5 {z : V → ℤ}
    (hz : z ∈ (Finset.Icc 1 4).biUnion (signedLayer V) ∪ mixedLayer5 V) :
    (∀ u, z u = -1 ∨ z u = 0 ∨ z u = 1) ∧
      (Finset.univ.filter fun u => z u ≠ 0).card ≤ 5 ∧ z ≠ 0 ∧ |∑ u, z u| ≤ 4 := by
  rcases Finset.mem_union.mp hz with hz | hz
  · obtain ⟨k, hk, hzk⟩ := Finset.mem_biUnion.mp hz
    obtain ⟨h1, h2⟩ := mem_signedLayer.mp hzk
    have hk' := Finset.mem_Icc.mp hk
    refine ⟨h1, by omega, ?_, ?_⟩
    · rintro rfl
      have hk0 : k = 0 := by
        rw [← h2]
        simp
      omega
    · have := abs_sum_le_card h1
      rw [h2] at this
      have hk4 : (k : ℤ) ≤ 4 := by exact_mod_cast hk'.2
      linarith
  · obtain ⟨hz5, hs⟩ := Finset.mem_filter.mp hz
    obtain ⟨h1, h2⟩ := mem_signedLayer.mp hz5
    refine ⟨h1, by omega, ?_, hs⟩
    rintro rfl
    have hk0 : 5 = 0 := by
      rw [← h2]
      simp
    omega

theorem disjoint_layers5 :
    Disjoint ((Finset.Icc 1 4).biUnion (signedLayer V)) (mixedLayer5 V) := by
  rw [Finset.disjoint_left]
  intro z hz hz5
  obtain ⟨k, hk, hzk⟩ := Finset.mem_biUnion.mp hz
  have hk' := Finset.mem_Icc.mp hk
  have h5 := (mem_signedLayer.mp (Finset.mem_filter.mp hz5).1).2
  have h2 := (mem_signedLayer.mp hzk).2
  omega

/-- The sum of `twoTerm p0 (qf A z)` over the layers, as table sums. -/
theorem sum_twoTerm_layers5 (hA : Conway99.IsTarget A) (hcard : Fintype.card V = 99)
    (p0 : ℝ[X]) :
    ∑ z ∈ (Finset.Icc 1 4).biUnion (signedLayer V) ∪ mixedLayer5 V, twoTerm p0 (qf A z) =
      tableSum layerTable1 (twoTerm p0) + tableSum layerTable2 (twoTerm p0)
        + tableSum layerTable3 (twoTerm p0) + tableSum layerTable4 (twoTerm p0)
        + tableSum layerTable5 (twoTerm p0) := by
  rw [Finset.sum_union disjoint_layers5,
    Finset.sum_biUnion (fun j _ k _ hjk => disjoint_signedLayer hjk), sum_Icc_one_four,
    sum_layer1 hA hcard, sum_layer2 hA hcard, sum_layer3 hA hcard, sum_layer4 hA hcard,
    sum_layer5 hA hcard]

section Abstract

variable {E : Type*} [NormedAddCommGroup E]

/-- A lattice whose vectors of squared norm `< 22` are images of integer `(-4)`-eigenvectors (under
a norm-preserving injective map) has at most `156849` vectors of squared norm `14`. -/
theorem card_norm_fourteen_overlattice_le (hA : Conway99.IsTarget A)
    (hcard : Fintype.card V = 99) (L : Submodule ℤ E) (φ : eigenModule A (-4) → E)
    (hsmall : ∀ x ∈ L, ‖x‖ ^ 2 < 22 → ∃ v : eigenModule A (-4), φ v = x)
    (hφnorm : ∀ v : eigenModule A (-4), ‖φ v‖ ^ 2 = (((v : V → ℤ) ⬝ᵥ (v : V → ℤ) : ℤ) : ℝ))
    (T : Finset E) (hT : ∀ x ∈ T, x ∈ L ∧ ‖x‖ ^ 2 = 14) : T.card ≤ 156849 := by
  classical
  have hex : ∀ x ∈ T, ∃ v : eigenModule A (-4), φ v = x := fun x hx =>
    hsmall x (hT x hx).1 (by rw [(hT x hx).2]; norm_num)
  choose! f hf using hex
  have hinj : Set.InjOn (fun x => ((f x : eigenModule A (-4)) : V → ℤ)) (T : Set E) := by
    intro x hx y hy hxy
    have h1 : f x = f y := Subtype.ext hxy
    rw [← hf x hx, ← hf y hy, h1]
  have hle := Conway99.card_norm_fourteen_le hA hcard
    (T.image fun x => ((f x : eigenModule A (-4)) : V → ℤ)) (by
      intro v hv
      obtain ⟨x, hx, rfl⟩ := Finset.mem_image.mp hv
      refine ⟨(f x).2, ?_⟩
      have h1 := hφnorm (f x)
      rw [hf x hx, (hT x hx).2] at h1
      exact_mod_cast h1.symm)
  rw [Finset.card_image_of_injOn hinj, Conway99.choose_99_3] at hle
  exact hle

/-- The dual vectors `w z` (`z` in the layers, `3 ∣ ∑ z`) are distinct and nonzero, and the sum of
a radial function over them is the sum of `twoTerm` over the layers. -/
theorem sum_dual_layers_eq [DecidablePred fun z : V → ℤ => (3 : ℤ) ∣ ∑ u, z u] [DecidableEq E]
    (hA : Conway99.IsTarget A) (w : (V → ℤ) → E)
    (hwnorm : ∀ z, ‖w z‖ ^ 2 = (qf A z : ℝ) / 63)
    (hwinj : ∀ z z', w z = w z' → Q₁ A *ᵥ z = Q₁ A *ᵥ z') (p0 : ℝ[X]) :
    (0 : E) ∉ (((Finset.Icc 1 4).biUnion (signedLayer V) ∪ mixedLayer5 V).filter
        fun z => (3 : ℤ) ∣ ∑ u, z u).image w ∧
    ∑ y ∈ (((Finset.Icc 1 4).biUnion (signedLayer V) ∪ mixedLayer5 V).filter
        fun z => (3 : ℤ) ∣ ∑ u, z u).image w,
        (dualPoly 22 (1/7) p0).eval (π * ‖y‖ ^ 2) * Real.exp (-(7 * (π * ‖y‖ ^ 2))) =
      ∑ z ∈ (Finset.Icc 1 4).biUnion (signedLayer V) ∪ mixedLayer5 V, twoTerm p0 (qf A z) := by
  have hw0 : w 0 = 0 := by
    have h := hwnorm 0
    have hq0 : qf A (0 : V → ℤ) = 0 := by simp [qf]
    rw [hq0] at h
    have h2 : ‖w 0‖ ^ 2 = 0 := by
      rw [h]
      norm_num
    exact norm_eq_zero.mp (pow_eq_zero_iff (by norm_num) |>.mp h2)
  have hinj : Set.InjOn w
      ((((Finset.Icc 1 4).biUnion (signedLayer V) ∪ mixedLayer5 V).filter
        fun z => (3 : ℤ) ∣ ∑ u, z u : Finset (V → ℤ)) : Set (V → ℤ)) := by
    intro z hz z' hz' h
    have hz := (Finset.mem_filter.mp (Finset.mem_coe.mp hz)).1
    have hz' := (Finset.mem_filter.mp (Finset.mem_coe.mp hz')).1
    have h := hwinj z z' h
    rw [Q₁_mulVec_eq_Qv, Q₁_mulVec_eq_Qv] at h
    have h4 := (mem_layers5 hz).2.2.2
    have h4' := (mem_layers5 hz').2.2.2
    have hs : |∑ u, z u - ∑ u, z' u| ≤ 8 := by
      rw [abs_le] at h4 h4' ⊢
      constructor <;> linarith [h4.1, h4.2, h4'.1, h4'.2]
    exact Qv_injOn_small5 hA (mem_layers5 hz).1 (mem_layers5 hz').1 (mem_layers5 hz).2.1
      (mem_layers5 hz').2.1 hs h
  refine ⟨?_, ?_⟩
  · intro h0
    obtain ⟨z, hz, hwz⟩ := Finset.mem_image.mp h0
    have hz := (Finset.mem_filter.mp hz).1
    have h := hwinj z 0 (hwz.trans hw0.symm)
    rw [Q₁_mulVec_eq_Qv, Matrix.mulVec_zero] at h
    exact Qv_ne_zero_of_small5 hA (mem_layers5 hz).1 (mem_layers5 hz).2.1 (mem_layers5 hz).2.2.1 h
  · rw [Finset.sum_image hinj, Finset.sum_filter]
    refine Finset.sum_congr rfl fun z _ => ?_
    by_cases h : (3 : ℤ) ∣ ∑ u, z u
    · simp only [h, ↓reduceIte]
      rw [twoTerm_of_dvd p0 (eighteen_dvd_qf hA h), hwnorm]
    · simp only [h, ↓reduceIte]
      rw [twoTerm_of_not_dvd p0
        (fun h18 => h ((three_dvd_sum_iff_eighteen_dvd_qf hA z).mpr h18))]

end Abstract

/-- **`a ≥ 32` from a certificate for the two-step linear programming bound.**  If `F = twoF p0 pc
ps` satisfies `F(2πn) ≤ 0` for `n ≥ 8` and `F(14π) ≤ M`, `q0 = dualPoly 22 (1/7) p0` satisfies
`q0(2πl/7) ≥ 0` for `l ≥ 1`, and

`7^15 (F(0) + 156849 M e^{-2π}) < 7^22 (q0(0) + ∑ N_m q0(πm/63) e^{-πm/9})`

(sum over the entries `(m, N_m)`, `18 ∣ m`, of the tables of layers `1`, …, `5`), then
`rankSeven A ≥ 32`. -/
theorem thirtytwo_le_rankSeven_of_cert (hA : Conway99.IsTarget A) (hcard : Fintype.card V = 99)
    (p0 pc ps : ℝ[X]) (M : ℝ) (hM0 : 0 ≤ M) (hM : twoF p0 pc ps (14 * π) ≤ M)
    (hneg : ∀ n : ℕ, 8 ≤ n → twoF p0 pc ps (2 * π * n) ≤ 0)
    (hq : ∀ l : ℕ, 1 ≤ l → 0 ≤ (dualPoly 22 (1/7) p0).eval (2 * π * l / 7))
    (hval : 7 ^ 15 * (twoF p0 pc ps 0 + 156849 * (M * Real.exp (-(2 * π))))
      < 7 ^ 22 * ((dualPoly 22 (1/7) p0).eval 0 +
          (tableSum layerTable1 (twoTerm p0) + tableSum layerTable2 (twoTerm p0)
            + tableSum layerTable3 (twoTerm p0) + tableSum layerTable4 (twoTerm p0)
            + tableSum layerTable5 (twoTerm p0)))) :
    32 ≤ rankSeven A := by
  classical
  obtain ⟨L, hdisc, hlat, w, φ, heven, hlev, hmin, hsmall, -, hφnorm, hcov, hdual, hwnorm,
    hwinj⟩ := exists_overlattice hA hcard
  have := hdisc
  have := hlat
  have hdim := finrank_euclideanSpace_neg_four hA hcard
  obtain ⟨hS0, hsum⟩ := sum_dual_layers_eq hA w hwnorm hwinj p0
  have hU : ∀ T : Finset (EuclideanSpace ℝ (Fin (finrank ℤ (eigenLattice A (-4))))),
      (∀ x ∈ T, x ∈ L ∧ ‖x‖ ^ 2 = 14) → T.card ≤ 156849 :=
    fun T hT => card_norm_fourteen_overlattice_le hA hcard L φ hsmall hφnorm T hT
  have hS : ∀ y ∈ (((Finset.Icc 1 4).biUnion (signedLayer V) ∪ mixedLayer5 V).filter
        fun z => (3 : ℤ) ∣ ∑ u, z u).image w, y ∈ ZLattice.dual L := by
    intro y hy
    obtain ⟨z, hz, rfl⟩ := Finset.mem_image.mp hy
    exact hdual z (Finset.mem_filter.mp hz).2
  have hbound := twostep_lp_bound hdim L heven hlev hmin p0 pc ps 156849 hU
    M hM0 hM hneg hq _ hS hS0
  rw [hsum, sum_twoTerm_layers5 hA hcard, hcov] at hbound
  have h30 := thirty_le_rankSeven hA hcard
  obtain ⟨k, hk⟩ := even_rankSeven hA hcard
  by_contra hlt
  have ha : rankSeven A = 30 := by omega
  have hsqrt : Real.sqrt ((7 : ℝ) ^ 30) = 7 ^ 15 := by
    rw [show (7 : ℝ) ^ 30 = (7 ^ 15) ^ 2 by norm_num, Real.sqrt_sq (by positivity)]
  rw [ha, hsqrt] at hbound
  push_cast at hbound
  linarith

end Conway99T

#print axioms Conway99T.three_dvd_sum_iff_eighteen_dvd_qf
#print axioms Conway99T.card_norm_fourteen_overlattice_le
#print axioms Conway99T.sum_dual_layers_eq
#print axioms Conway99T.thirtytwo_le_rankSeven_of_cert
