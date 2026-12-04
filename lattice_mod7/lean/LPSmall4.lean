import Mathlib
import ShortVector
import LPDefs
import LPSmall4a
import LPSmall4b
import LPSmall4c
import LPSmall4d

/-!
# Layer 4 of the signed vectors: the distribution of `qf A` (§19 of the note)

For the adjacency matrix `A` of an `srg(99,14,1,2)`, the values of `qf A` on the vectors with
exactly four nonzero entries `±1` are distributed as in `layerTable4`
(`Conway99LP.sum_layer4`).

Structure of the proof:
* `LPSmall4a`: `24 * ∑ z ∈ signedLayer V 4, g (qf A z)` is a sum over ordered 4-tuples
  `(a, b, c, d)` of pairwise distinct vertices of `Phi g` evaluated at the six adjacency bits
  (`layer4_qf`), where `Phi g` sums `g` over the 16 sign patterns.
* `LPSmall4b`: the number `W A x1 … x6` of ordered 4-tuples of distinct vertices with a given
  adjacency pattern; the identities `flip1 … flip6`, `W_K4`, and the decomposition of a tuple
  according to its pattern (`pattern_pointwise`).
* `LPSmall4c`: the 64 values of `W`.
* `LPSmall4d`: the 64 values of `Phi g`.
* this file: the sum over patterns (`pattern_sum`) and the final bookkeeping.

All auxiliary declarations of `LPSmall4a … LPSmall4d` and of this file are in the namespace
`Conway99LP.L4`; only the main theorem `Conway99LP.sum_layer4` is in `Conway99LP`.
-/

open Finset

namespace Conway99LP.L4

open Conway99

variable {V : Type*} [Fintype V] [DecidableEq V] {A : Matrix V V ℤ}

theorem iota_true : iota true = 1 := rfl

theorem iota_false : iota false = 0 := rfl

omit [DecidableEq V] in
/-- Commuting a four-fold sum with a single sum. -/
theorem comm4 {ι : Type*} [Fintype ι] (f : V → V → V → V → ι → ℝ) :
    ∑ a, ∑ b, ∑ c, ∑ d, ∑ x, f a b c d x = ∑ x, ∑ a, ∑ b, ∑ c, ∑ d, f a b c d x := by
  have h1 : ∀ a b c, ∑ d, ∑ x, f a b c d x = ∑ x, ∑ d, f a b c d x := fun a b c => Finset.sum_comm
  have h2 : ∀ a b, ∑ c, ∑ x, ∑ d, f a b c d x = ∑ x, ∑ c, ∑ d, f a b c d x :=
    fun a b => Finset.sum_comm
  have h3 : ∀ a, ∑ b, ∑ x, ∑ c, ∑ d, f a b c d x = ∑ x, ∑ b, ∑ c, ∑ d, f a b c d x :=
    fun a => Finset.sum_comm
  simp only [h1, h2, h3]
  exact Finset.sum_comm

/-- A sum over ordered 4-tuples of distinct vertices of a function of the adjacency bits is a
sum over the 64 adjacency patterns. -/
theorem pattern_sum (hA : IsTarget A) (F : ℤ → ℤ → ℤ → ℤ → ℤ → ℤ → ℝ) :
    ∑ a, ∑ b, ∑ c, ∑ d, ddp a b c d * F (A a b) (A a c) (A a d) (A b c) (A b d) (A c d) =
      ∑ x1, ∑ x2, ∑ x3, ∑ x4, ∑ x5, ∑ x6,
        (W A x1 x2 x3 x4 x5 x6 : ℝ) * F (iota x1) (iota x2) (iota x3) (iota x4) (iota x5)
          (iota x6) := by
  have h : ∀ a b c d, ddp a b c d * F (A a b) (A a c) (A a d) (A b c) (A b d) (A c d) =
      ∑ x1, ∑ x2, ∑ x3, ∑ x4, ∑ x5, ∑ x6,
        ((m A x1 a b * m A x2 a c * m A x3 a d * m A x4 b c * m A x5 b d * m A x6 c d : ℤ) : ℝ) *
          F (iota x1) (iota x2) (iota x3) (iota x4) (iota x5) (iota x6) := by
    intro a b c d
    rw [pattern_pointwise hA
      (fun x1 x2 x3 x4 x5 x6 => F (iota x1) (iota x2) (iota x3) (iota x4) (iota x5) (iota x6))]
    simp only [iota_decide hA]
  rw [Finset.sum_congr rfl fun a _ => Finset.sum_congr rfl fun b _ =>
    Finset.sum_congr rfl fun c _ => Finset.sum_congr rfl fun d _ => h a b c d]
  simp only [W, Int.cast_sum, Finset.sum_mul]
  rw [comm4]
  refine Finset.sum_congr rfl fun x1 _ => ?_
  rw [comm4]
  refine Finset.sum_congr rfl fun x2 _ => ?_
  rw [comm4]
  refine Finset.sum_congr rfl fun x3 _ => ?_
  rw [comm4]
  refine Finset.sum_congr rfl fun x4 _ => ?_
  rw [comm4]
  refine Finset.sum_congr rfl fun x5 _ => ?_
  rw [comm4]

/-- The sum over the 64 patterns. -/
theorem sum_patterns (hA : IsTarget A) (hcard : Fintype.card V = 99) (g : ℤ → ℝ) :
    ∑ x1, ∑ x2, ∑ x3, ∑ x4, ∑ x5, ∑ x6,
        (W A x1 x2 x3 x4 x5 x6 : ℝ) * Phi g (iota x1) (iota x2) (iota x3) (iota x4) (iota x5)
          (iota x6) = 24 * tableSum layerTable4 g := by
  simp only [Fintype.sum_bool, iota_true, iota_false,
    W_tttttt hA hcard, W_tttttf hA hcard, W_ttttft hA hcard, W_ttttff hA hcard, W_tttftt hA
    hcard, W_tttftf hA hcard, W_tttfft hA hcard, W_tttfff hA hcard, W_ttfttt hA hcard, W_ttfttf
    hA hcard, W_ttftft hA hcard, W_ttftff hA hcard, W_ttfftt hA hcard, W_ttfftf hA hcard,
    W_ttffft hA hcard, W_ttffff hA hcard, W_tftttt hA hcard, W_tftttf hA hcard, W_tfttft hA
    hcard, W_tfttff hA hcard, W_tftftt hA hcard, W_tftftf hA hcard, W_tftfft hA hcard, W_tftfff
    hA hcard, W_tffttt hA hcard, W_tffttf hA hcard, W_tfftft hA hcard, W_tfftff hA hcard,
    W_tffftt hA hcard, W_tffftf hA hcard, W_tfffft hA hcard, W_tfffff hA hcard, W_fttttt hA
    hcard, W_fttttf hA hcard, W_ftttft hA hcard, W_ftttff hA hcard, W_fttftt hA hcard, W_fttftf
    hA hcard, W_fttfft hA hcard, W_fttfff hA hcard, W_ftfttt hA hcard, W_ftfttf hA hcard,
    W_ftftft hA hcard, W_ftftff hA hcard, W_ftfftt hA hcard, W_ftfftf hA hcard, W_ftffft hA
    hcard, W_ftffff hA hcard, W_fftttt hA hcard, W_fftttf hA hcard, W_ffttft hA hcard, W_ffttff
    hA hcard, W_fftftt hA hcard, W_fftftf hA hcard, W_fftfft hA hcard, W_fftfff hA hcard,
    W_fffttt hA hcard, W_fffttf hA hcard, W_ffftft hA hcard, W_ffftff hA hcard, W_fffftt hA
    hcard, W_fffftf hA hcard, W_ffffft hA hcard, W_ffffff hA hcard,
    Phi_tttttt g, Phi_tttttf g, Phi_ttttft g, Phi_ttttff g, Phi_tttftt g, Phi_tttftf g,
    Phi_tttfft g, Phi_tttfff g, Phi_ttfttt g, Phi_ttfttf g, Phi_ttftft g, Phi_ttftff g,
    Phi_ttfftt g, Phi_ttfftf g, Phi_ttffft g, Phi_ttffff g, Phi_tftttt g, Phi_tftttf g,
    Phi_tfttft g, Phi_tfttff g, Phi_tftftt g, Phi_tftftf g, Phi_tftfft g, Phi_tftfff g,
    Phi_tffttt g, Phi_tffttf g, Phi_tfftft g, Phi_tfftff g, Phi_tffftt g, Phi_tffftf g,
    Phi_tfffft g, Phi_tfffff g, Phi_fttttt g, Phi_fttttf g, Phi_ftttft g, Phi_ftttff g,
    Phi_fttftt g, Phi_fttftf g, Phi_fttfft g, Phi_fttfff g, Phi_ftfttt g, Phi_ftfttf g,
    Phi_ftftft g, Phi_ftftff g, Phi_ftfftt g, Phi_ftfftf g, Phi_ftffft g, Phi_ftffff g,
    Phi_fftttt g, Phi_fftttf g, Phi_ffttft g, Phi_ffttff g, Phi_fftftt g, Phi_fftftf g,
    Phi_fftfft g, Phi_fftfff g, Phi_fffttt g, Phi_fffttf g, Phi_ffftft g, Phi_ffftff g,
    Phi_fffftt g, Phi_fffftf g, Phi_ffffft g, Phi_ffffff g]
  simp only [tableSum, layerTable4, List.map, List.sum_cons, List.sum_nil]
  push_cast
  ring

end Conway99LP.L4

namespace Conway99LP

open L4

variable {V : Type*} [Fintype V] [DecidableEq V] {A : Matrix V V ℤ}

/-- **Layer 4.** The distribution of `qf A` on the vectors with exactly four nonzero entries
`±1`. -/
theorem sum_layer4 (hA : Conway99.IsTarget A) (hcard : Fintype.card V = 99) (g : ℤ → ℝ) :
    ∑ z ∈ signedLayer V 4, g (qf A z) = tableSum layerTable4 g := by
  have h1 := layer4_qf hA g
  rw [pattern_sum hA (Phi g), sum_patterns hA hcard g] at h1
  linarith

end Conway99LP

#print axioms Conway99LP.sum_layer4
