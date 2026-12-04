import Mathlib
import TcLPFinal
import LPDefs5
import LPSmallInj5
import LPSmall5
import LPCert5

/-!
# `a ≥ 30` from the linear programming bound with the dual vectors of support at most five (§19)

For the adjacency matrix `A` of an `srg(99,14,1,2)` and `a = rankSeven A`:
`thirty_le_rankSeven : 30 ≤ a`.

The set of dual vectors is `P z` for `z ∈ {-1,0,1}^V` with one to four nonzero entries, together
with those with five nonzero entries that are not all equal (`mixedLayer5`).  The vectors with
five equal nonzero entries are left out, because their projections may coincide with projections
of vectors with four nonzero entries.

* distinctness: `LPSmallInj5.Qv_injOn_small5`, `Qv_ne_zero_of_small5`;
* norms with multiplicities: `sum_layer1`, …, `sum_layer4`, `LPSmall5.sum_layer5`;
* the certificate of degree `23` with `α = 9/20`: `LPCert5` (namespace `Conway99LP.C5`).
-/

open Matrix Polynomial
open scoped Real

namespace Conway99T

open Conway99LP

variable {V : Type*} [Fintype V] [DecidableEq V] {A : Matrix V V ℤ}

omit [DecidableEq V] in
theorem abs_sum_le_card {z : V → ℤ} (hz : ∀ u, z u = -1 ∨ z u = 0 ∨ z u = 1) :
    |∑ u, z u| ≤ ((Finset.univ.filter fun u => z u ≠ 0).card : ℤ) := by
  rw [← sum_abs_eq_card hz]
  exact Finset.abs_sum_le_sum_abs _ _

/-- The contribution of the vectors `P z` with at most four nonzero entries `±1`, and with five
nonzero entries `±1` of mixed signs, is at most `√(det K)` (certificate of degree `23`). -/
theorem layers5_le_sqrt (hA : Conway99.IsTarget A) (hcard : Fintype.card V = 99) :
    ((9 : ℝ) / 20) ^ (-22 : ℤ) *
        (∑ k ∈ Finset.Icc 1 4, ∑ z ∈ signedLayer V k, C5.certTerm (qf A z) +
          ∑ z ∈ mixedLayer5 V, C5.certTerm (qf A z))
      ≤ Real.sqrt (9 * 7 ^ rankSeven A) := by
  have hmem : ∀ z ∈ (Finset.Icc 1 4).biUnion (signedLayer V) ∪ mixedLayer5 V,
      (∀ u, z u = -1 ∨ z u = 0 ∨ z u = 1) ∧
        (Finset.univ.filter fun u => z u ≠ 0).card ≤ 5 ∧ z ≠ 0 ∧ |∑ u, z u| ≤ 4 := by
    intro z hz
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
  have hdisj : Disjoint ((Finset.Icc 1 4).biUnion (signedLayer V)) (mixedLayer5 V) := by
    rw [Finset.disjoint_left]
    intro z hz hz5
    obtain ⟨k, hk, hzk⟩ := Finset.mem_biUnion.mp hz
    have hk' := Finset.mem_Icc.mp hk
    have h5 := (mem_signedLayer.mp (Finset.mem_filter.mp hz5).1).2
    have h2 := (mem_signedLayer.mp hzk).2
    omega
  have hp : ∀ m : ℕ, 14 ≤ m → C5.certP.eval (π * m) ≤ 0 := by
    intro m hm
    apply C5.certP_nonpos
    have hm' : (14 : ℝ) ≤ m := by exact_mod_cast hm
    have hpi := Real.pi_gt_d4
    nlinarith [mul_nonneg (sub_nonneg.2 hpi.le) (sub_nonneg.2 hm')]
  have hmain := lp_bound_neg_four hA hcard C5.certP (by norm_num : (0 : ℝ) < 9 / 20) hp
    (fun y hy => C5.certQ_nonneg hy)
    ((Finset.Icc 1 4).biUnion (signedLayer V) ∪ mixedLayer5 V)
    (by
      intro z hz z' hz' h
      rw [Q₁_mulVec_eq_Qv, Q₁_mulVec_eq_Qv] at h
      have h4 := (hmem z hz).2.2.2
      have h4' := (hmem z' hz').2.2.2
      have hs : |∑ u, z u - ∑ u, z' u| ≤ 8 := by
        rw [abs_le] at h4 h4' ⊢
        constructor <;> linarith [h4.1, h4.2, h4'.1, h4'.2]
      exact Qv_injOn_small5 hA (hmem z hz).1 (hmem z' hz').1 (hmem z hz).2.1 (hmem z' hz').2.1
        hs h)
    (by
      intro z hz
      rw [Q₁_mulVec_eq_Qv]
      exact Qv_ne_zero_of_small5 hA (hmem z hz).1 (hmem z hz).2.1 (hmem z hz).2.2.1)
  rw [C5.certP_eval_zero, mul_one, Finset.sum_union hdisj,
    Finset.sum_biUnion (fun j _ k _ hjk => disjoint_signedLayer hjk)] at hmain
  have hq0 : 0 ≤ (dualPoly 22 (9 / 20) C5.certP).eval 0 := C5.certQ_nonneg le_rfl
  have hα : (0 : ℝ) < ((9 : ℝ) / 20) ^ (-22 : ℝ) := Real.rpow_pos_of_pos (by norm_num) _
  have hconv : ((9 : ℝ) / 20) ^ (-22 : ℝ) = ((9 : ℝ) / 20) ^ (-22 : ℤ) := by
    rw [← Real.rpow_intCast]
    norm_num
  rw [← hconv]
  refine le_trans (mul_le_mul_of_nonneg_left ?_ hα.le) hmain
  simp only [C5.certTerm]
  exact le_add_of_nonneg_left hq0

/-- **`a ≥ 30`**, from the dual vectors with at most five nonzero entries. -/
theorem thirty_le_rankSeven (hA : Conway99.IsTarget A) (hcard : Fintype.card V = 99) :
    30 ≤ rankSeven A := by
  have h := layers5_le_sqrt hA hcard
  simp only [sum_Icc_one_four] at h
  rw [sum_layer1 hA hcard, sum_layer2 hA hcard, sum_layer3 hA hcard, sum_layer4 hA hcard,
    sum_layer5 hA hcard] at h
  have h2 := lt_of_mul_pow_lt_sqrt (lt_of_lt_of_le C5.cert_value5 h)
  obtain ⟨k, hk⟩ := even_rankSeven hA hcard
  omega

section Graph

variable (G : SimpleGraph V) [DecidableRel G.Adj]

/-- **Summary for a graph.**  For an `srg(99,14,1,2)` with adjacency matrix `A`, the number
`a = rank_{F_7}(A - 3I + 3J)` (for which `det K = 9 · 7^a`) is even and `30 ≤ a ≤ 42`. -/
theorem rankSeven_mem_range' (h : G.IsSRGWith 99 14 1 2) :
    Even (rankSeven (G.adjMatrix ℤ)) ∧
    30 ≤ rankSeven (G.adjMatrix ℤ) ∧ rankSeven (G.adjMatrix ℤ) ≤ 42 ∧
    (eigenLattice (G.adjMatrix ℤ) (-4)).determinant = 9 * 7 ^ rankSeven (G.adjMatrix ℤ) := by
  have hA := isTarget G h
  exact ⟨even_rankSeven hA h.card, thirty_le_rankSeven hA h.card,
    rankSeven_le_fortytwo hA h.card, determinant_neg_four_eq hA h.card⟩

end Graph

end Conway99T

#print axioms Conway99T.layers5_le_sqrt
#print axioms Conway99T.thirty_le_rankSeven
#print axioms Conway99T.rankSeven_mem_range'
