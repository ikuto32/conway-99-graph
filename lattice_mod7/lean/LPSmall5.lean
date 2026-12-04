import Mathlib
import ShortVector
import LPDefs
import LPDefs5
import LPSmall4a
import LPSmall4b
import LPSmall5a
import LPSmall5b
import LPSmall5c
import LPSmall5s1
import LPSmall5s2
import LPSmall5s3
import LPSmall5s4

/-!
# Layer 5 of the signed vectors: the distribution of `qf A` (§19 of the note)

For the adjacency matrix `A` of an `srg(99,14,1,2)`, the values of `qf A` on the vectors with
exactly five nonzero entries `±1`, not all equal, are distributed as in `layerTable5`
(`Conway99LP.sum_layer5`).

Structure of the proof (all auxiliary declarations are in the namespace `Conway99LP.L5`):
* `LPSmall5a`: `120 * ∑ z ∈ mixedLayer5 V, g (qf A z)` is a sum over ordered 5-tuples of pairwise
  distinct vertices of `Phi5 g` evaluated at the ten adjacency bits (`layer5_qf`), where `Phi5 g`
  sums `g` over the 30 non-constant sign patterns.
* `LPSmall5b`: the number `W5 A x1 … x10` of ordered 5-tuples of distinct vertices with a given
  adjacency pattern; the identity `flip10`; the decomposition of a tuple sum according to the
  pattern (`pattern_sum5`).
* `LPSmall5c`: the identities `flip1 … flip9`, and `W5_K5`.
* `LPSmall5w1 … LPSmall5w5`: the 1024 values of `W5`.
* `LPSmall5p1 … LPSmall5p4`: the 1024 values of `Phi5 g`.
* `LPSmall5s1 … LPSmall5s4`: the sum of `W5 * Phi5 g` over the patterns, in 32 chunks.
* this file: the final bookkeeping.
-/

open Finset

namespace Conway99LP.L5

open Conway99 Conway99LP.L4

variable {V : Type*} [Fintype V] [DecidableEq V] {A : Matrix V V ℤ}

/-- The sum over the 1024 patterns. -/
theorem sum_patterns5 (hA : IsTarget A) (hcard : Fintype.card V = 99) (g : ℤ → ℝ) :
    ∑ x1, ∑ x2, ∑ x3, ∑ x4, ∑ x5, ∑ x6, ∑ x7, ∑ x8, ∑ x9, ∑ x10,
        (W5 A x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 : ℝ) *
          Phi5 g (iota x1) (iota x2) (iota x3) (iota x4) (iota x5) (iota x6) (iota x7) (iota x8)
            (iota x9) (iota x10) = 120 * tableSum layerTable5 g := by
  have h : ∑ x1, ∑ x2, ∑ x3, ∑ x4, ∑ x5, chunk A g x1 x2 x3 x4 x5 =
      120 * tableSum layerTable5 g := by
    simp only [Fintype.sum_bool,
      chunk_ttttt hA hcard g, chunk_ttttf hA hcard g, chunk_tttft hA hcard g, chunk_tttff hA hcard
      g, chunk_ttftt hA hcard g, chunk_ttftf hA hcard g, chunk_ttfft hA hcard g, chunk_ttfff hA
      hcard g, chunk_tfttt hA hcard g, chunk_tfttf hA hcard g, chunk_tftft hA hcard g, chunk_tftff
      hA hcard g, chunk_tfftt hA hcard g, chunk_tfftf hA hcard g, chunk_tffft hA hcard g,
      chunk_tffff hA hcard g, chunk_ftttt hA hcard g, chunk_ftttf hA hcard g, chunk_fttft hA hcard
      g, chunk_fttff hA hcard g, chunk_ftftt hA hcard g, chunk_ftftf hA hcard g, chunk_ftfft hA
      hcard g, chunk_ftfff hA hcard g, chunk_ffttt hA hcard g, chunk_ffttf hA hcard g, chunk_fftft
      hA hcard g, chunk_fftff hA hcard g, chunk_ffftt hA hcard g, chunk_ffftf hA hcard g,
      chunk_fffft hA hcard g, chunk_fffff hA hcard g]
    simp only [tableSum, layerTable5, List.map, List.sum_cons, List.sum_nil]
    push_cast
    ring
  exact h

end Conway99LP.L5

namespace Conway99LP

open L5

variable {V : Type*} [Fintype V] [DecidableEq V] {A : Matrix V V ℤ}

/-- **Layer 5.** The distribution of `qf A` on the vectors with exactly five nonzero entries
`±1`, not all equal. -/
theorem sum_layer5 (hA : Conway99.IsTarget A) (hcard : Fintype.card V = 99) (g : ℤ → ℝ) :
    ∑ z ∈ mixedLayer5 V, g (qf A z) = tableSum layerTable5 g := by
  have h1 := layer5_qf hA g
  rw [pattern_sum5 hA (Phi5 g), sum_patterns5 hA hcard g] at h1
  linarith

end Conway99LP

#print axioms Conway99LP.sum_layer5
