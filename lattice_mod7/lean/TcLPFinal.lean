import Mathlib
import TcBridge
import TcDet
import TcBounds
import TcLPBound
import LPSmall
import LPSmall4
import LPCert

/-!
# `a ≥ 28` from the linear programming bound with dual vectors (§19 of the note)

For the adjacency matrix `A` of an `srg(99,14,1,2)` and `a = rankSeven A = rank_{F_7}(A - 3I + 3J)`
(so that `det K = 9 * 7 ^ a` for the `(-4)`-eigenlattice `K`):

* `twentysix_le_rankSeven : 26 ≤ a`, using the dual vectors `P z`, `z ∈ {-1,0,1}^V`, with at most
  three nonzero entries;
* `twentyeight_le_rankSeven : 28 ≤ a`, using those with at most four nonzero entries.

Ingredients:

* `TcLPBound.lp_bound_neg_four`: Poisson summation for `p(π‖x‖²) exp(-π α ‖x‖²)` on a realization
  of `K` (via `LPBound.lean`);
* `LPSmall.Qv_injOn_small`, `Qv_ne_zero_of_small`: the vectors `P z` with at most four nonzero
  entries `±1` are distinct and nonzero;
* `LPSmall.sum_layer1/2/3`, `LPSmall4.sum_layer4`: their norms, with multiplicities;
* `LPCert`: the polynomial certificate (`α = 9/20`, degree `15`).
-/

open Matrix Polynomial
open scoped Real

namespace Conway99T

open Conway99LP

variable {V : Type*} [Fintype V] [DecidableEq V] {A : Matrix V V ℤ}

theorem Q₁_mulVec_eq_Qv (A : Matrix V V ℤ) (z : V → ℤ) : Q₁ A *ᵥ z = Qv A z := by
  rw [Q₁_mulVec_eq]
  rfl

theorem disjoint_signedLayer {j k : ℕ} (h : j ≠ k) :
    Disjoint (signedLayer V j) (signedLayer V k) := by
  rw [Finset.disjoint_left]
  intro z hj hk
  exact h ((mem_signedLayer.mp hj).2.symm.trans (mem_signedLayer.mp hk).2)

/-- The contribution of the vectors `P z` with `1 ≤ |supp z| ≤ n ≤ 4` is at most `√(det K)`. -/
theorem layers_le_sqrt (hA : Conway99.IsTarget A) (hcard : Fintype.card V = 99) {n : ℕ}
    (hn : n ≤ 4) :
    ((9 : ℝ) / 20) ^ (-22 : ℤ) *
        ∑ k ∈ Finset.Icc 1 n, ∑ z ∈ signedLayer V k, certTerm (qf A z)
      ≤ Real.sqrt (9 * 7 ^ rankSeven A) := by
  have hmem : ∀ z ∈ (Finset.Icc 1 n).biUnion (signedLayer V),
      (∀ u, z u = -1 ∨ z u = 0 ∨ z u = 1) ∧
        (Finset.univ.filter fun u => z u ≠ 0).card ≤ 4 ∧ z ≠ 0 := by
    intro z hz
    obtain ⟨k, hk, hzk⟩ := Finset.mem_biUnion.mp hz
    obtain ⟨h1, h2⟩ := mem_signedLayer.mp hzk
    have hk' := Finset.mem_Icc.mp hk
    refine ⟨h1, by omega, ?_⟩
    rintro rfl
    have hk0 : k = 0 := by
      rw [← h2]
      simp
    omega
  have hp : ∀ m : ℕ, 14 ≤ m → certP.eval (π * m) ≤ 0 := by
    intro m hm
    apply certP_nonpos
    have hm' : (14 : ℝ) ≤ m := by exact_mod_cast hm
    have hpi := Real.pi_gt_d4
    nlinarith [mul_nonneg (sub_nonneg.2 hpi.le) (sub_nonneg.2 hm')]
  have hmain := lp_bound_neg_four hA hcard certP (by norm_num : (0 : ℝ) < 9 / 20) hp
    (fun y hy => certQ_nonneg hy) ((Finset.Icc 1 n).biUnion (signedLayer V))
    (by
      intro z hz z' hz' h
      rw [Q₁_mulVec_eq_Qv, Q₁_mulVec_eq_Qv] at h
      exact Qv_injOn_small hA (hmem z hz).1 (hmem z' hz').1 (hmem z hz).2.1 (hmem z' hz').2.1 h)
    (by
      intro z hz
      rw [Q₁_mulVec_eq_Qv]
      exact Qv_ne_zero_of_small hA (hmem z hz).1 (hmem z hz).2.1 (hmem z hz).2.2)
  rw [certP_eval_zero, mul_one,
    Finset.sum_biUnion (fun j _ k _ hjk => disjoint_signedLayer hjk)] at hmain
  have hq0 : 0 ≤ (dualPoly 22 (9 / 20) certP).eval 0 := certQ_nonneg le_rfl
  have hα : (0 : ℝ) < ((9 : ℝ) / 20) ^ (-22 : ℝ) := Real.rpow_pos_of_pos (by norm_num) _
  have hconv : ((9 : ℝ) / 20) ^ (-22 : ℝ) = ((9 : ℝ) / 20) ^ (-22 : ℤ) := by
    rw [← Real.rpow_intCast]
    norm_num
  rw [← hconv]
  refine le_trans (mul_le_mul_of_nonneg_left ?_ hα.le) hmain
  simp only [certTerm]
  exact le_add_of_nonneg_left hq0

theorem lt_of_mul_pow_lt_sqrt {a b : ℕ} (h : (3 : ℝ) * 7 ^ b < Real.sqrt (9 * 7 ^ a)) :
    2 * b < a := by
  have h0 : (0 : ℝ) ≤ 3 * 7 ^ b := by positivity
  have h1 : ((3 : ℝ) * 7 ^ b) ^ 2 < 9 * 7 ^ a := (Real.lt_sqrt h0).mp h
  have h2 : ((3 : ℝ) * 7 ^ b) ^ 2 = 9 * 7 ^ (2 * b) := by
    rw [mul_pow, ← pow_mul, mul_comm b 2]
    norm_num
  rw [h2] at h1
  have h3 : (7 : ℝ) ^ (2 * b) < 7 ^ a := by linarith
  exact (pow_lt_pow_iff_right₀ (by norm_num : (1 : ℝ) < 7)).mp h3

theorem sum_Icc_one_three (F : ℕ → ℝ) : ∑ k ∈ Finset.Icc 1 3, F k = F 1 + F 2 + F 3 := by
  have e : (Finset.Icc 1 3 : Finset ℕ) = {1, 2, 3} := by decide
  rw [e, Finset.sum_insert (by decide), Finset.sum_insert (by decide), Finset.sum_singleton]
  ring

theorem sum_Icc_one_four (F : ℕ → ℝ) :
    ∑ k ∈ Finset.Icc 1 4, F k = F 1 + F 2 + F 3 + F 4 := by
  have e : (Finset.Icc 1 4 : Finset ℕ) = {1, 2, 3, 4} := by decide
  rw [e, Finset.sum_insert (by decide), Finset.sum_insert (by decide),
    Finset.sum_insert (by decide), Finset.sum_singleton]
  ring

/-- **`a ≥ 26`**, from the dual vectors with at most three nonzero entries. -/
theorem twentysix_le_rankSeven (hA : Conway99.IsTarget A) (hcard : Fintype.card V = 99) :
    26 ≤ rankSeven A := by
  have h := layers_le_sqrt hA hcard (n := 3) (by norm_num)
  simp only [sum_Icc_one_three] at h
  rw [sum_layer1 hA hcard, sum_layer2 hA hcard, sum_layer3 hA hcard] at h
  have h2 := lt_of_mul_pow_lt_sqrt (lt_of_lt_of_le cert_value3 h)
  obtain ⟨k, hk⟩ := even_rankSeven hA hcard
  omega

/-- **`a ≥ 28`**, from the dual vectors with at most four nonzero entries. -/
theorem twentyeight_le_rankSeven (hA : Conway99.IsTarget A) (hcard : Fintype.card V = 99) :
    28 ≤ rankSeven A := by
  have h := layers_le_sqrt hA hcard (n := 4) le_rfl
  simp only [sum_Icc_one_four] at h
  rw [sum_layer1 hA hcard, sum_layer2 hA hcard, sum_layer3 hA hcard, sum_layer4 hA hcard] at h
  have h2 := lt_of_mul_pow_lt_sqrt (lt_of_lt_of_le cert_value4 h)
  obtain ⟨k, hk⟩ := even_rankSeven hA hcard
  omega

section Graph

variable (G : SimpleGraph V) [DecidableRel G.Adj]

/-- **Summary for a graph.**  For an `srg(99,14,1,2)` with adjacency matrix `A`, the number
`a = rank_{F_7}(A - 3I + 3J)` (for which `det K = 9 · 7^a` and `det K'' = 11 · 7^a`) is even and
satisfies `28 ≤ a ≤ 42`. -/
theorem rankSeven_mem_range (h : G.IsSRGWith 99 14 1 2) :
    Even (rankSeven (G.adjMatrix ℤ)) ∧
    28 ≤ rankSeven (G.adjMatrix ℤ) ∧ rankSeven (G.adjMatrix ℤ) ≤ 42 ∧
    (eigenLattice (G.adjMatrix ℤ) (-4)).determinant = 9 * 7 ^ rankSeven (G.adjMatrix ℤ) := by
  have hA := isTarget G h
  exact ⟨even_rankSeven hA h.card, twentyeight_le_rankSeven hA h.card,
    rankSeven_le_fortytwo hA h.card, determinant_neg_four_eq hA h.card⟩

end Graph

end Conway99T

#print axioms Conway99T.layers_le_sqrt
#print axioms Conway99T.twentysix_le_rankSeven
#print axioms Conway99T.twentyeight_le_rankSeven
#print axioms Conway99T.rankSeven_mem_range
