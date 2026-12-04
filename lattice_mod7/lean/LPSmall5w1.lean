import Mathlib
import ShortVector
import LPDefs
import LPSmall4a
import LPSmall4b
import LPSmall5a
import LPSmall5b
import LPSmall5c

/-!
# Layer 5 of the signed vectors: the pattern counts with 1, 2, 3 non-adjacent pairs

`W5_x…x` (`x = t/f` for the pairs `ab, ac, ad, ae, bc, bd, be, cd, ce, de`; `t` = adjacent) is the
number of ordered 5-tuples of pairwise distinct vertices with the given adjacency pattern.  Each
is obtained from the pattern with its first non-adjacent pair made adjacent, by one of the
identities `flip1 … flip10`.  (Generated file.)
-/

namespace Conway99LP.L5

open Conway99 Conway99LP.L4

variable {V : Type*} [Fintype V] [DecidableEq V] {A : Matrix V V ℤ}

theorem W5_tttttttttt (hA : IsTarget A) (hcard : Fintype.card V = 99) :
    W5 A true true true true true true true true true true = 0 := W5_K5 hA hcard

theorem W5_tttttttttf (hA : IsTarget A) (hcard : Fintype.card V = 99) :
    W5 A true true true true true true true true true false = 0 := by
  have h := flip10 hA hcard true true true true true true true true true
  have hR : R5 true true true true true true true true true = 0 := by decide
  rw [hR, W5_tttttttttt hA hcard] at h
  linarith

theorem W5_ttttttttft (hA : IsTarget A) (hcard : Fintype.card V = 99) :
    W5 A true true true true true true true true false true = 0 := by
  have h := flip9 hA hcard true true true true true true true true true
  have hR : R5 true true true true true true true true true = 0 := by decide
  rw [hR, W5_tttttttttt hA hcard] at h
  linarith

theorem W5_tttttttftt (hA : IsTarget A) (hcard : Fintype.card V = 99) :
    W5 A true true true true true true true false true true = 0 := by
  have h := flip8 hA hcard true true true true true true true true true
  have hR : R5 true true true true true true true true true = 0 := by decide
  rw [hR, W5_tttttttttt hA hcard] at h
  linarith

theorem W5_ttttttfttt (hA : IsTarget A) (hcard : Fintype.card V = 99) :
    W5 A true true true true true true false true true true = 0 := by
  have h := flip7 hA hcard true true true true true true true true true
  have hR : R5 true true true true true true true true true = 0 := by decide
  rw [hR, W5_tttttttttt hA hcard] at h
  linarith

theorem W5_tttttftttt (hA : IsTarget A) (hcard : Fintype.card V = 99) :
    W5 A true true true true true false true true true true = 0 := by
  have h := flip6 hA hcard true true true true true true true true true
  have hR : R5 true true true true true true true true true = 0 := by decide
  rw [hR, W5_tttttttttt hA hcard] at h
  linarith

theorem W5_ttttfttttt (hA : IsTarget A) (hcard : Fintype.card V = 99) :
    W5 A true true true true false true true true true true = 0 := by
  have h := flip5 hA hcard true true true true true true true true true
  have hR : R5 true true true true true true true true true = 0 := by decide
  rw [hR, W5_tttttttttt hA hcard] at h
  linarith

theorem W5_tttftttttt (hA : IsTarget A) (hcard : Fintype.card V = 99) :
    W5 A true true true false true true true true true true = 0 := by
  have h := flip4 hA hcard true true true true true true true true true
  have hR : R5 true true true true true true true true true = 0 := by decide
  rw [hR, W5_tttttttttt hA hcard] at h
  linarith

theorem W5_ttfttttttt (hA : IsTarget A) (hcard : Fintype.card V = 99) :
    W5 A true true false true true true true true true true = 0 := by
  have h := flip3 hA hcard true true true true true true true true true
  have hR : R5 true true true true true true true true true = 0 := by decide
  rw [hR, W5_tttttttttt hA hcard] at h
  linarith

theorem W5_tftttttttt (hA : IsTarget A) (hcard : Fintype.card V = 99) :
    W5 A true false true true true true true true true true = 0 := by
  have h := flip2 hA hcard true true true true true true true true true
  have hR : R5 true true true true true true true true true = 0 := by decide
  rw [hR, W5_tttttttttt hA hcard] at h
  linarith

theorem W5_fttttttttt (hA : IsTarget A) (hcard : Fintype.card V = 99) :
    W5 A false true true true true true true true true true = 0 := by
  have h := flip1 hA hcard true true true true true true true true true
  have hR : R5 true true true true true true true true true = 0 := by decide
  rw [hR, W5_tttttttttt hA hcard] at h
  linarith

theorem W5_ttttttttff (hA : IsTarget A) (hcard : Fintype.card V = 99) :
    W5 A true true true true true true true true false false = 0 := by
  have h := flip9 hA hcard true true true true true true true true false
  have hR : R5 true true true true true true true true false = 0 := by decide
  rw [hR, W5_tttttttttf hA hcard] at h
  linarith

theorem W5_tttttttftf (hA : IsTarget A) (hcard : Fintype.card V = 99) :
    W5 A true true true true true true true false true false = 0 := by
  have h := flip8 hA hcard true true true true true true true true false
  have hR : R5 true true true true true true true true false = 0 := by decide
  rw [hR, W5_tttttttttf hA hcard] at h
  linarith

theorem W5_tttttttfft (hA : IsTarget A) (hcard : Fintype.card V = 99) :
    W5 A true true true true true true true false false true = 0 := by
  have h := flip8 hA hcard true true true true true true true false true
  have hR : R5 true true true true true true true false true = 0 := by decide
  rw [hR, W5_ttttttttft hA hcard] at h
  linarith

theorem W5_ttttttfttf (hA : IsTarget A) (hcard : Fintype.card V = 99) :
    W5 A true true true true true true false true true false = 0 := by
  have h := flip7 hA hcard true true true true true true true true false
  have hR : R5 true true true true true true true true false = 0 := by decide
  rw [hR, W5_tttttttttf hA hcard] at h
  linarith

theorem W5_ttttttftft (hA : IsTarget A) (hcard : Fintype.card V = 99) :
    W5 A true true true true true true false true false true = 0 := by
  have h := flip7 hA hcard true true true true true true true false true
  have hR : R5 true true true true true true false true true = 0 := by decide
  rw [hR, W5_ttttttttft hA hcard] at h
  linarith

theorem W5_ttttttfftt (hA : IsTarget A) (hcard : Fintype.card V = 99) :
    W5 A true true true true true true false false true true = 0 := by
  have h := flip7 hA hcard true true true true true true false true true
  have hR : R5 true true true true false true true true true = 0 := by decide
  rw [hR, W5_tttttttftt hA hcard] at h
  linarith

theorem W5_tttttftttf (hA : IsTarget A) (hcard : Fintype.card V = 99) :
    W5 A true true true true true false true true true false = 0 := by
  have h := flip6 hA hcard true true true true true true true true false
  have hR : R5 true true true true true true true true false = 0 := by decide
  rw [hR, W5_tttttttttf hA hcard] at h
  linarith

theorem W5_tttttfttft (hA : IsTarget A) (hcard : Fintype.card V = 99) :
    W5 A true true true true true false true true false true = 0 := by
  have h := flip6 hA hcard true true true true true true true false true
  have hR : R5 true true true true false true true true true = 0 := by decide
  rw [hR, W5_ttttttttft hA hcard] at h
  linarith

theorem W5_tttttftftt (hA : IsTarget A) (hcard : Fintype.card V = 99) :
    W5 A true true true true true false true false true true = 0 := by
  have h := flip6 hA hcard true true true true true true false true true
  have hR : R5 true true true true true true false true true = 0 := by decide
  rw [hR, W5_tttttttftt hA hcard] at h
  linarith

theorem W5_tttttffttt (hA : IsTarget A) (hcard : Fintype.card V = 99) :
    W5 A true true true true true false false true true true = 0 := by
  have h := flip6 hA hcard true true true true true false true true true
  have hR : R5 true true true true true true true false true = 0 := by decide
  rw [hR, W5_ttttttfttt hA hcard] at h
  linarith

theorem W5_ttttfttttf (hA : IsTarget A) (hcard : Fintype.card V = 99) :
    W5 A true true true true false true true true true false = 0 := by
  have h := flip5 hA hcard true true true true true true true true false
  have hR : R5 true true true true false true true true true = 0 := by decide
  rw [hR, W5_tttttttttf hA hcard] at h
  linarith

theorem W5_ttttftttft (hA : IsTarget A) (hcard : Fintype.card V = 99) :
    W5 A true true true true false true true true false true = 0 := by
  have h := flip5 hA hcard true true true true true true true false true
  have hR : R5 true true true true true true true true false = 0 := by decide
  rw [hR, W5_ttttttttft hA hcard] at h
  linarith

theorem W5_ttttfttftt (hA : IsTarget A) (hcard : Fintype.card V = 99) :
    W5 A true true true true false true true false true true = 0 := by
  have h := flip5 hA hcard true true true true true true false true true
  have hR : R5 true true true true true true false true true = 0 := by decide
  rw [hR, W5_tttttttftt hA hcard] at h
  linarith

theorem W5_ttttftfttt (hA : IsTarget A) (hcard : Fintype.card V = 99) :
    W5 A true true true true false true false true true true = 0 := by
  have h := flip5 hA hcard true true true true true false true true true
  have hR : R5 true true true true true true true false true = 0 := by decide
  rw [hR, W5_ttttttfttt hA hcard] at h
  linarith

theorem W5_ttttfftttt (hA : IsTarget A) (hcard : Fintype.card V = 99) :
    W5 A true true true true false false true true true true = 0 := by
  have h := flip5 hA hcard true true true true false true true true true
  have hR : R5 true true true true true false true true true = 0 := by decide
  rw [hR, W5_tttttftttt hA hcard] at h
  linarith

theorem W5_tttftttttf (hA : IsTarget A) (hcard : Fintype.card V = 99) :
    W5 A true true true false true true true true true false = 0 := by
  have h := flip4 hA hcard true true true true true true true true false
  have hR : R5 true true true true true true true true false = 0 := by decide
  rw [hR, W5_tttttttttf hA hcard] at h
  linarith

theorem W5_tttfttttft (hA : IsTarget A) (hcard : Fintype.card V = 99) :
    W5 A true true true false true true true true false true = 0 := by
  have h := flip4 hA hcard true true true true true true true false true
  have hR : R5 true true true true true true false true true = 0 := by decide
  rw [hR, W5_ttttttttft hA hcard] at h
  linarith

theorem W5_tttftttftt (hA : IsTarget A) (hcard : Fintype.card V = 99) :
    W5 A true true true false true true true false true true = 0 := by
  have h := flip4 hA hcard true true true true true true false true true
  have hR : R5 true true true true false true true true true = 0 := by decide
  rw [hR, W5_tttttttftt hA hcard] at h
  linarith

theorem W5_tttfttfttt (hA : IsTarget A) (hcard : Fintype.card V = 99) :
    W5 A true true true false true true false true true true = 0 := by
  have h := flip4 hA hcard true true true true true false true true true
  have hR : R5 true true true false true true true true true = 0 := by decide
  rw [hR, W5_ttttttfttt hA hcard] at h
  linarith

theorem W5_tttftftttt (hA : IsTarget A) (hcard : Fintype.card V = 99) :
    W5 A true true true false true false true true true true = 0 := by
  have h := flip4 hA hcard true true true true false true true true true
  have hR : R5 true false true true true true true true true = 0 := by decide
  rw [hR, W5_tttttftttt hA hcard] at h
  linarith

theorem W5_tttffttttt (hA : IsTarget A) (hcard : Fintype.card V = 99) :
    W5 A true true true false false true true true true true = 0 := by
  have h := flip4 hA hcard true true true false true true true true true
  have hR : R5 false true true true true true true true true = 0 := by decide
  rw [hR, W5_ttttfttttt hA hcard] at h
  linarith

theorem W5_ttfttttttf (hA : IsTarget A) (hcard : Fintype.card V = 99) :
    W5 A true true false true true true true true true false = 0 := by
  have h := flip3 hA hcard true true true true true true true true false
  have hR : R5 true true true true true true true true false = 0 := by decide
  rw [hR, W5_tttttttttf hA hcard] at h
  linarith

theorem W5_ttftttttft (hA : IsTarget A) (hcard : Fintype.card V = 99) :
    W5 A true true false true true true true true false true = 0 := by
  have h := flip3 hA hcard true true true true true true true false true
  have hR : R5 true true true true false true true true true = 0 := by decide
  rw [hR, W5_ttttttttft hA hcard] at h
  linarith

theorem W5_ttfttttftt (hA : IsTarget A) (hcard : Fintype.card V = 99) :
    W5 A true true false true true true true false true true = 0 := by
  have h := flip3 hA hcard true true true true true true false true true
  have hR : R5 true true true true true true false true true = 0 := by decide
  rw [hR, W5_tttttttftt hA hcard] at h
  linarith

theorem W5_ttftttfttt (hA : IsTarget A) (hcard : Fintype.card V = 99) :
    W5 A true true false true true true false true true true = 0 := by
  have h := flip3 hA hcard true true true true true false true true true
  have hR : R5 true false true true true true true true true = 0 := by decide
  rw [hR, W5_ttttttfttt hA hcard] at h
  linarith

theorem W5_ttfttftttt (hA : IsTarget A) (hcard : Fintype.card V = 99) :
    W5 A true true false true true false true true true true = 0 := by
  have h := flip3 hA hcard true true true true false true true true true
  have hR : R5 true true true false true true true true true = 0 := by decide
  rw [hR, W5_tttttftttt hA hcard] at h
  linarith

theorem W5_ttftfttttt (hA : IsTarget A) (hcard : Fintype.card V = 99) :
    W5 A true true false true false true true true true true = 0 := by
  have h := flip3 hA hcard true true true false true true true true true
  have hR : R5 false true true true true true true true true = 0 := by decide
  rw [hR, W5_ttttfttttt hA hcard] at h
  linarith

theorem W5_ttfftttttt (hA : IsTarget A) (hcard : Fintype.card V = 99) :
    W5 A true true false false true true true true true true = 0 := by
  have h := flip3 hA hcard true true false true true true true true true
  have hR : R5 true true true true true true true false true = 0 := by decide
  rw [hR, W5_tttftttttt hA hcard] at h
  linarith

theorem W5_tftttttttf (hA : IsTarget A) (hcard : Fintype.card V = 99) :
    W5 A true false true true true true true true true false = 0 := by
  have h := flip2 hA hcard true true true true true true true true false
  have hR : R5 true true true true false true true true true = 0 := by decide
  rw [hR, W5_tttttttttf hA hcard] at h
  linarith

theorem W5_tfttttttft (hA : IsTarget A) (hcard : Fintype.card V = 99) :
    W5 A true false true true true true true true false true = 0 := by
  have h := flip2 hA hcard true true true true true true true false true
  have hR : R5 true true true true true true true true false = 0 := by decide
  rw [hR, W5_ttttttttft hA hcard] at h
  linarith

theorem W5_tftttttftt (hA : IsTarget A) (hcard : Fintype.card V = 99) :
    W5 A true false true true true true true false true true = 0 := by
  have h := flip2 hA hcard true true true true true true false true true
  have hR : R5 true true true true true true false true true = 0 := by decide
  rw [hR, W5_tttttttftt hA hcard] at h
  linarith

theorem W5_tfttttfttt (hA : IsTarget A) (hcard : Fintype.card V = 99) :
    W5 A true false true true true true false true true true = 0 := by
  have h := flip2 hA hcard true true true true true false true true true
  have hR : R5 true false true true true true true true true = 0 := by decide
  rw [hR, W5_ttttttfttt hA hcard] at h
  linarith

theorem W5_tftttftttt (hA : IsTarget A) (hcard : Fintype.card V = 99) :
    W5 A true false true true true false true true true true = 0 := by
  have h := flip2 hA hcard true true true true false true true true true
  have hR : R5 false true true true true true true true true = 0 := by decide
  rw [hR, W5_tttttftttt hA hcard] at h
  linarith

theorem W5_tfttfttttt (hA : IsTarget A) (hcard : Fintype.card V = 99) :
    W5 A true false true true false true true true true true = 0 := by
  have h := flip2 hA hcard true true true false true true true true true
  have hR : R5 true true true false true true true true true = 0 := by decide
  rw [hR, W5_ttttfttttt hA hcard] at h
  linarith

theorem W5_tftftttttt (hA : IsTarget A) (hcard : Fintype.card V = 99) :
    W5 A true false true false true true true true true true = 0 := by
  have h := flip2 hA hcard true true false true true true true true true
  have hR : R5 true true true true true true true false true = 0 := by decide
  rw [hR, W5_tttftttttt hA hcard] at h
  linarith

theorem W5_tffttttttt (hA : IsTarget A) (hcard : Fintype.card V = 99) :
    W5 A true false false true true true true true true true = 0 := by
  have h := flip2 hA hcard true false true true true true true true true
  have hR : R5 true true true true true false true true true = 0 := by decide
  rw [hR, W5_ttfttttttt hA hcard] at h
  linarith

theorem W5_fttttttttf (hA : IsTarget A) (hcard : Fintype.card V = 99) :
    W5 A false true true true true true true true true false = 0 := by
  have h := flip1 hA hcard true true true true true true true true false
  have hR : R5 true true true true false true true true true = 0 := by decide
  rw [hR, W5_tttttttttf hA hcard] at h
  linarith

theorem W5_ftttttttft (hA : IsTarget A) (hcard : Fintype.card V = 99) :
    W5 A false true true true true true true true false true = 0 := by
  have h := flip1 hA hcard true true true true true true true false true
  have hR : R5 true false true true true true true true true = 0 := by decide
  rw [hR, W5_ttttttttft hA hcard] at h
  linarith

theorem W5_fttttttftt (hA : IsTarget A) (hcard : Fintype.card V = 99) :
    W5 A false true true true true true true false true true = 0 := by
  have h := flip1 hA hcard true true true true true true false true true
  have hR : R5 false true true true true true true true true = 0 := by decide
  rw [hR, W5_tttttttftt hA hcard] at h
  linarith

theorem W5_ftttttfttt (hA : IsTarget A) (hcard : Fintype.card V = 99) :
    W5 A false true true true true true false true true true = 0 := by
  have h := flip1 hA hcard true true true true true false true true true
  have hR : R5 true true true true true true true true false = 0 := by decide
  rw [hR, W5_ttttttfttt hA hcard] at h
  linarith

theorem W5_fttttftttt (hA : IsTarget A) (hcard : Fintype.card V = 99) :
    W5 A false true true true true false true true true true = 0 := by
  have h := flip1 hA hcard true true true true false true true true true
  have hR : R5 true true true true true true false true true = 0 := by decide
  rw [hR, W5_tttttftttt hA hcard] at h
  linarith

theorem W5_ftttfttttt (hA : IsTarget A) (hcard : Fintype.card V = 99) :
    W5 A false true true true false true true true true true = 0 := by
  have h := flip1 hA hcard true true true false true true true true true
  have hR : R5 true true true false true true true true true = 0 := by decide
  rw [hR, W5_ttttfttttt hA hcard] at h
  linarith

theorem W5_fttftttttt (hA : IsTarget A) (hcard : Fintype.card V = 99) :
    W5 A false true true false true true true true true true = 0 := by
  have h := flip1 hA hcard true true false true true true true true true
  have hR : R5 true true true true true true true false true = 0 := by decide
  rw [hR, W5_tttftttttt hA hcard] at h
  linarith

theorem W5_ftfttttttt (hA : IsTarget A) (hcard : Fintype.card V = 99) :
    W5 A false true false true true true true true true true = 0 := by
  have h := flip1 hA hcard true false true true true true true true true
  have hR : R5 true true true true true false true true true = 0 := by decide
  rw [hR, W5_ttfttttttt hA hcard] at h
  linarith

theorem W5_fftttttttt (hA : IsTarget A) (hcard : Fintype.card V = 99) :
    W5 A false false true true true true true true true true = 0 := by
  have h := flip1 hA hcard false true true true true true true true true
  have hR : R5 true true false true true true true true true = 0 := by decide
  rw [hR, W5_tftttttttt hA hcard] at h
  linarith

theorem W5_tttttttfff (hA : IsTarget A) (hcard : Fintype.card V = 99) :
    W5 A true true true true true true true false false false = 0 := by
  have h := flip8 hA hcard true true true true true true true false false
  have hR : R5 true true true true true true true false false = 0 := by decide
  rw [hR, W5_ttttttttff hA hcard] at h
  linarith

theorem W5_ttttttftff (hA : IsTarget A) (hcard : Fintype.card V = 99) :
    W5 A true true true true true true false true false false = 0 := by
  have h := flip7 hA hcard true true true true true true true false false
  have hR : R5 true true true true true true false true false = 0 := by decide
  rw [hR, W5_ttttttttff hA hcard] at h
  linarith

theorem W5_ttttttfftf (hA : IsTarget A) (hcard : Fintype.card V = 99) :
    W5 A true true true true true true false false true false = 0 := by
  have h := flip7 hA hcard true true true true true true false true false
  have hR : R5 true true true true false true true true false = 0 := by decide
  rw [hR, W5_tttttttftf hA hcard] at h
  linarith

theorem W5_ttttttffft (hA : IsTarget A) (hcard : Fintype.card V = 99) :
    W5 A true true true true true true false false false true = 0 := by
  have h := flip7 hA hcard true true true true true true false false true
  have hR : R5 true true true true false true false true true = 0 := by decide
  rw [hR, W5_tttttttfft hA hcard] at h
  linarith

theorem W5_tttttfttff (hA : IsTarget A) (hcard : Fintype.card V = 99) :
    W5 A true true true true true false true true false false = 0 := by
  have h := flip6 hA hcard true true true true true true true false false
  have hR : R5 true true true true false true true true false = 0 := by decide
  rw [hR, W5_ttttttttff hA hcard] at h
  linarith

theorem W5_tttttftftf (hA : IsTarget A) (hcard : Fintype.card V = 99) :
    W5 A true true true true true false true false true false = 0 := by
  have h := flip6 hA hcard true true true true true true false true false
  have hR : R5 true true true true true true false true false = 0 := by decide
  rw [hR, W5_tttttttftf hA hcard] at h
  linarith

theorem W5_tttttftfft (hA : IsTarget A) (hcard : Fintype.card V = 99) :
    W5 A true true true true true false true false false true = 0 := by
  have h := flip6 hA hcard true true true true true true false false true
  have hR : R5 true true true true false true false true true = 0 := by decide
  rw [hR, W5_tttttttfft hA hcard] at h
  linarith

theorem W5_tttttffttf (hA : IsTarget A) (hcard : Fintype.card V = 99) :
    W5 A true true true true true false false true true false = 0 := by
  have h := flip6 hA hcard true true true true true false true true false
  have hR : R5 true true true true true true true false false = 0 := by decide
  rw [hR, W5_ttttttfttf hA hcard] at h
  linarith

theorem W5_tttttfftft (hA : IsTarget A) (hcard : Fintype.card V = 99) :
    W5 A true true true true true false false true false true = 0 := by
  have h := flip6 hA hcard true true true true true false true false true
  have hR : R5 true true true true false true true false true = 0 := by decide
  rw [hR, W5_ttttttftft hA hcard] at h
  linarith

theorem W5_tttttffftt (hA : IsTarget A) (hcard : Fintype.card V = 99) :
    W5 A true true true true true false false false true true = 0 := by
  have h := flip6 hA hcard true true true true true false false true true
  have hR : R5 true true true true true true false false true = 0 := by decide
  rw [hR, W5_ttttttfftt hA hcard] at h
  linarith

theorem W5_ttttftttff (hA : IsTarget A) (hcard : Fintype.card V = 99) :
    W5 A true true true true false true true true false false = 0 := by
  have h := flip5 hA hcard true true true true true true true false false
  have hR : R5 true true true true false true true true false = 0 := by decide
  rw [hR, W5_ttttttttff hA hcard] at h
  linarith

theorem W5_ttttfttftf (hA : IsTarget A) (hcard : Fintype.card V = 99) :
    W5 A true true true true false true true false true false = 0 := by
  have h := flip5 hA hcard true true true true true true false true false
  have hR : R5 true true true true false true false true true = 0 := by decide
  rw [hR, W5_tttttttftf hA hcard] at h
  linarith

theorem W5_ttttfttfft (hA : IsTarget A) (hcard : Fintype.card V = 99) :
    W5 A true true true true false true true false false true = 0 := by
  have h := flip5 hA hcard true true true true true true false false true
  have hR : R5 true true true true true true false true false = 0 := by decide
  rw [hR, W5_tttttttfft hA hcard] at h
  linarith

theorem W5_ttttftfttf (hA : IsTarget A) (hcard : Fintype.card V = 99) :
    W5 A true true true true false true false true true false = 0 := by
  have h := flip5 hA hcard true true true true true false true true false
  have hR : R5 true true true true false true true false true = 0 := by decide
  rw [hR, W5_ttttttfttf hA hcard] at h
  linarith

theorem W5_ttttftftft (hA : IsTarget A) (hcard : Fintype.card V = 99) :
    W5 A true true true true false true false true false true = 0 := by
  have h := flip5 hA hcard true true true true true false true false true
  have hR : R5 true true true true true true true false false = 0 := by decide
  rw [hR, W5_ttttttftft hA hcard] at h
  linarith

theorem W5_ttttftfftt (hA : IsTarget A) (hcard : Fintype.card V = 99) :
    W5 A true true true true false true false false true true = 0 := by
  have h := flip5 hA hcard true true true true true false false true true
  have hR : R5 true true true true true true false false true = 0 := by decide
  rw [hR, W5_ttttttfftt hA hcard] at h
  linarith

theorem W5_ttttfftttf (hA : IsTarget A) (hcard : Fintype.card V = 99) :
    W5 A true true true true false false true true true false = 0 := by
  have h := flip5 hA hcard true true true true false true true true false
  have hR : R5 true true true true false false true true true = 0 := by decide
  rw [hR, W5_tttttftttf hA hcard] at h
  linarith

theorem W5_ttttffttft (hA : IsTarget A) (hcard : Fintype.card V = 99) :
    W5 A true true true true false false true true false true = 0 := by
  have h := flip5 hA hcard true true true true false true true false true
  have hR : R5 true true true true true false true true false = 0 := by decide
  rw [hR, W5_tttttfttft hA hcard] at h
  linarith

theorem W5_ttttfftftt (hA : IsTarget A) (hcard : Fintype.card V = 99) :
    W5 A true true true true false false true false true true = 0 := by
  have h := flip5 hA hcard true true true true false true false true true
  have hR : R5 true true true true true false false true true = 0 := by decide
  rw [hR, W5_tttttftftt hA hcard] at h
  linarith

theorem W5_ttttfffttt (hA : IsTarget A) (hcard : Fintype.card V = 99) :
    W5 A true true true true false false false true true true = 0 := by
  have h := flip5 hA hcard true true true true false false true true true
  have hR : R5 true true true true true false true false true = 0 := by decide
  rw [hR, W5_tttttffttt hA hcard] at h
  linarith

theorem W5_tttfttttff (hA : IsTarget A) (hcard : Fintype.card V = 99) :
    W5 A true true true false true true true true false false = 0 := by
  have h := flip4 hA hcard true true true true true true true false false
  have hR : R5 true true true true true true false true false = 0 := by decide
  rw [hR, W5_ttttttttff hA hcard] at h
  linarith

theorem W5_tttftttftf (hA : IsTarget A) (hcard : Fintype.card V = 99) :
    W5 A true true true false true true true false true false = 0 := by
  have h := flip4 hA hcard true true true true true true false true false
  have hR : R5 true true true true false true true true false = 0 := by decide
  rw [hR, W5_tttttttftf hA hcard] at h
  linarith

theorem W5_tttftttfft (hA : IsTarget A) (hcard : Fintype.card V = 99) :
    W5 A true true true false true true true false false true = 0 := by
  have h := flip4 hA hcard true true true true true true false false true
  have hR : R5 true true true true false true false true true = 0 := by decide
  rw [hR, W5_tttttttfft hA hcard] at h
  linarith

theorem W5_tttfttfttf (hA : IsTarget A) (hcard : Fintype.card V = 99) :
    W5 A true true true false true true false true true false = 0 := by
  have h := flip4 hA hcard true true true true true false true true false
  have hR : R5 true true true false true true true true false = 0 := by decide
  rw [hR, W5_ttttttfttf hA hcard] at h
  linarith

theorem W5_tttfttftft (hA : IsTarget A) (hcard : Fintype.card V = 99) :
    W5 A true true true false true true false true false true = 0 := by
  have h := flip4 hA hcard true true true true true false true false true
  have hR : R5 true true true false true true false true true = 0 := by decide
  rw [hR, W5_ttttttftft hA hcard] at h
  linarith

theorem W5_tttfttfftt (hA : IsTarget A) (hcard : Fintype.card V = 99) :
    W5 A true true true false true true false false true true = 0 := by
  have h := flip4 hA hcard true true true true true false false true true
  have hR : R5 true true true false false true true true true = 0 := by decide
  rw [hR, W5_ttttttfftt hA hcard] at h
  linarith

theorem W5_tttftftttf (hA : IsTarget A) (hcard : Fintype.card V = 99) :
    W5 A true true true false true false true true true false = 0 := by
  have h := flip4 hA hcard true true true true false true true true false
  have hR : R5 true false true true true true true true false = 0 := by decide
  rw [hR, W5_tttttftttf hA hcard] at h
  linarith

theorem W5_tttftfttft (hA : IsTarget A) (hcard : Fintype.card V = 99) :
    W5 A true true true false true false true true false true = 0 := by
  have h := flip4 hA hcard true true true true false true true false true
  have hR : R5 true false true true true true false true true = 0 := by decide
  rw [hR, W5_tttttfttft hA hcard] at h
  linarith

theorem W5_tttftftftt (hA : IsTarget A) (hcard : Fintype.card V = 99) :
    W5 A true true true false true false true false true true = 0 := by
  have h := flip4 hA hcard true true true true false true false true true
  have hR : R5 true false true true false true true true true = 0 := by decide
  rw [hR, W5_tttttftftt hA hcard] at h
  linarith

theorem W5_tttftffttt (hA : IsTarget A) (hcard : Fintype.card V = 99) :
    W5 A true true true false true false false true true true = 0 := by
  have h := flip4 hA hcard true true true true false false true true true
  have hR : R5 true false true false true true true true true = 0 := by decide
  rw [hR, W5_tttttffttt hA hcard] at h
  linarith

theorem W5_tttffttttf (hA : IsTarget A) (hcard : Fintype.card V = 99) :
    W5 A true true true false false true true true true false = 0 := by
  have h := flip4 hA hcard true true true false true true true true false
  have hR : R5 false true true true true true true true false = 0 := by decide
  rw [hR, W5_ttttfttttf hA hcard] at h
  linarith

theorem W5_tttfftttft (hA : IsTarget A) (hcard : Fintype.card V = 99) :
    W5 A true true true false false true true true false true = 0 := by
  have h := flip4 hA hcard true true true false true true true false true
  have hR : R5 false true true true true true false true true = 0 := by decide
  rw [hR, W5_ttttftttft hA hcard] at h
  linarith

theorem W5_tttffttftt (hA : IsTarget A) (hcard : Fintype.card V = 99) :
    W5 A true true true false false true true false true true = 0 := by
  have h := flip4 hA hcard true true true false true true false true true
  have hR : R5 false true true true false true true true true = 0 := by decide
  rw [hR, W5_ttttfttftt hA hcard] at h
  linarith

theorem W5_tttfftfttt (hA : IsTarget A) (hcard : Fintype.card V = 99) :
    W5 A true true true false false true false true true true = 0 := by
  have h := flip4 hA hcard true true true false true false true true true
  have hR : R5 false true true false true true true true true = 0 := by decide
  rw [hR, W5_ttttftfttt hA hcard] at h
  linarith

theorem W5_tttffftttt (hA : IsTarget A) (hcard : Fintype.card V = 99) :
    W5 A true true true false false false true true true true = 0 := by
  have h := flip4 hA hcard true true true false false true true true true
  have hR : R5 false false true true true true true true true = 0 := by decide
  rw [hR, W5_ttttfftttt hA hcard] at h
  linarith

theorem W5_ttftttttff (hA : IsTarget A) (hcard : Fintype.card V = 99) :
    W5 A true true false true true true true true false false = 0 := by
  have h := flip3 hA hcard true true true true true true true false false
  have hR : R5 true true true true false true true true false = 0 := by decide
  rw [hR, W5_ttttttttff hA hcard] at h
  linarith

theorem W5_ttfttttftf (hA : IsTarget A) (hcard : Fintype.card V = 99) :
    W5 A true true false true true true true false true false = 0 := by
  have h := flip3 hA hcard true true true true true true false true false
  have hR : R5 true true true true true true false true false = 0 := by decide
  rw [hR, W5_tttttttftf hA hcard] at h
  linarith

theorem W5_ttfttttfft (hA : IsTarget A) (hcard : Fintype.card V = 99) :
    W5 A true true false true true true true false false true = 0 := by
  have h := flip3 hA hcard true true true true true true false false true
  have hR : R5 true true true true false true false true true = 0 := by decide
  rw [hR, W5_tttttttfft hA hcard] at h
  linarith

theorem W5_ttftttfttf (hA : IsTarget A) (hcard : Fintype.card V = 99) :
    W5 A true true false true true true false true true false = 0 := by
  have h := flip3 hA hcard true true true true true false true true false
  have hR : R5 true false true true true true true true false = 0 := by decide
  rw [hR, W5_ttttttfttf hA hcard] at h
  linarith

theorem W5_ttftttftft (hA : IsTarget A) (hcard : Fintype.card V = 99) :
    W5 A true true false true true true false true false true = 0 := by
  have h := flip3 hA hcard true true true true true false true false true
  have hR : R5 true false true true false true true true true = 0 := by decide
  rw [hR, W5_ttttttftft hA hcard] at h
  linarith

theorem W5_ttftttfftt (hA : IsTarget A) (hcard : Fintype.card V = 99) :
    W5 A true true false true true true false false true true = 0 := by
  have h := flip3 hA hcard true true true true true false false true true
  have hR : R5 true false true true true true false true true = 0 := by decide
  rw [hR, W5_ttttttfftt hA hcard] at h
  linarith

theorem W5_ttfttftttf (hA : IsTarget A) (hcard : Fintype.card V = 99) :
    W5 A true true false true true false true true true false = 0 := by
  have h := flip3 hA hcard true true true true false true true true false
  have hR : R5 true true true false true true true true false = 0 := by decide
  rw [hR, W5_tttttftttf hA hcard] at h
  linarith

theorem W5_ttfttfttft (hA : IsTarget A) (hcard : Fintype.card V = 99) :
    W5 A true true false true true false true true false true = 0 := by
  have h := flip3 hA hcard true true true true false true true false true
  have hR : R5 true true true false false true true true true = 0 := by decide
  rw [hR, W5_tttttfttft hA hcard] at h
  linarith

theorem W5_ttfttftftt (hA : IsTarget A) (hcard : Fintype.card V = 99) :
    W5 A true true false true true false true false true true = 0 := by
  have h := flip3 hA hcard true true true true false true false true true
  have hR : R5 true true true false true true false true true = 0 := by decide
  rw [hR, W5_tttttftftt hA hcard] at h
  linarith

theorem W5_ttfttffttt (hA : IsTarget A) (hcard : Fintype.card V = 99) :
    W5 A true true false true true false false true true true = 0 := by
  have h := flip3 hA hcard true true true true false false true true true
  have hR : R5 true false true false true true true true true = 0 := by decide
  rw [hR, W5_tttttffttt hA hcard] at h
  linarith

theorem W5_ttftfttttf (hA : IsTarget A) (hcard : Fintype.card V = 99) :
    W5 A true true false true false true true true true false = 0 := by
  have h := flip3 hA hcard true true true false true true true true false
  have hR : R5 false true true true true true true true false = 0 := by decide
  rw [hR, W5_ttttfttttf hA hcard] at h
  linarith

theorem W5_ttftftttft (hA : IsTarget A) (hcard : Fintype.card V = 99) :
    W5 A true true false true false true true true false true = 0 := by
  have h := flip3 hA hcard true true true false true true true false true
  have hR : R5 false true true true false true true true true = 0 := by decide
  rw [hR, W5_ttttftttft hA hcard] at h
  linarith

theorem W5_ttftfttftt (hA : IsTarget A) (hcard : Fintype.card V = 99) :
    W5 A true true false true false true true false true true = 0 := by
  have h := flip3 hA hcard true true true false true true false true true
  have hR : R5 false true true true true true false true true = 0 := by decide
  rw [hR, W5_ttttfttftt hA hcard] at h
  linarith

theorem W5_ttftftfttt (hA : IsTarget A) (hcard : Fintype.card V = 99) :
    W5 A true true false true false true false true true true = 0 := by
  have h := flip3 hA hcard true true true false true false true true true
  have hR : R5 false false true true true true true true true = 0 := by decide
  rw [hR, W5_ttttftfttt hA hcard] at h
  linarith

theorem W5_ttftfftttt (hA : IsTarget A) (hcard : Fintype.card V = 99) :
    W5 A true true false true false false true true true true = 0 := by
  have h := flip3 hA hcard true true true false false true true true true
  have hR : R5 false true true false true true true true true = 0 := by decide
  rw [hR, W5_ttttfftttt hA hcard] at h
  linarith

theorem W5_ttfftttttf (hA : IsTarget A) (hcard : Fintype.card V = 99) :
    W5 A true true false false true true true true true false = 0 := by
  have h := flip3 hA hcard true true false true true true true true false
  have hR : R5 true true true true true true true false false = 0 := by decide
  rw [hR, W5_tttftttttf hA hcard] at h
  linarith

theorem W5_ttffttttft (hA : IsTarget A) (hcard : Fintype.card V = 99) :
    W5 A true true false false true true true true false true = 0 := by
  have h := flip3 hA hcard true true false true true true true false true
  have hR : R5 true true true true false true true false true = 0 := by decide
  rw [hR, W5_tttfttttft hA hcard] at h
  linarith

theorem W5_ttfftttftt (hA : IsTarget A) (hcard : Fintype.card V = 99) :
    W5 A true true false false true true true false true true = 0 := by
  have h := flip3 hA hcard true true false true true true false true true
  have hR : R5 true true true true true true false false true = 0 := by decide
  rw [hR, W5_tttftttftt hA hcard] at h
  linarith

theorem W5_ttffttfttt (hA : IsTarget A) (hcard : Fintype.card V = 99) :
    W5 A true true false false true true false true true true = 0 := by
  have h := flip3 hA hcard true true false true true false true true true
  have hR : R5 true false true true true true true false true = 0 := by decide
  rw [hR, W5_tttfttfttt hA hcard] at h
  linarith

theorem W5_ttfftftttt (hA : IsTarget A) (hcard : Fintype.card V = 99) :
    W5 A true true false false true false true true true true = 0 := by
  have h := flip3 hA hcard true true false true false true true true true
  have hR : R5 true true true false true true true false true = 0 := by decide
  rw [hR, W5_tttftftttt hA hcard] at h
  linarith

theorem W5_ttfffttttt (hA : IsTarget A) (hcard : Fintype.card V = 99) :
    W5 A true true false false false true true true true true = 0 := by
  have h := flip3 hA hcard true true false false true true true true true
  have hR : R5 false true true true true true true false true = 0 := by decide
  rw [hR, W5_tttffttttt hA hcard] at h
  linarith

theorem W5_tfttttttff (hA : IsTarget A) (hcard : Fintype.card V = 99) :
    W5 A true false true true true true true true false false = 0 := by
  have h := flip2 hA hcard true true true true true true true false false
  have hR : R5 true true true true false true true true false = 0 := by decide
  rw [hR, W5_ttttttttff hA hcard] at h
  linarith

theorem W5_tftttttftf (hA : IsTarget A) (hcard : Fintype.card V = 99) :
    W5 A true false true true true true true false true false = 0 := by
  have h := flip2 hA hcard true true true true true true false true false
  have hR : R5 true true true true false true false true true = 0 := by decide
  rw [hR, W5_tttttttftf hA hcard] at h
  linarith

theorem W5_tftttttfft (hA : IsTarget A) (hcard : Fintype.card V = 99) :
    W5 A true false true true true true true false false true = 0 := by
  have h := flip2 hA hcard true true true true true true false false true
  have hR : R5 true true true true true true false true false = 0 := by decide
  rw [hR, W5_tttttttfft hA hcard] at h
  linarith

theorem W5_tfttttfttf (hA : IsTarget A) (hcard : Fintype.card V = 99) :
    W5 A true false true true true true false true true false = 0 := by
  have h := flip2 hA hcard true true true true true false true true false
  have hR : R5 true false true true false true true true true = 0 := by decide
  rw [hR, W5_ttttttfttf hA hcard] at h
  linarith

theorem W5_tfttttftft (hA : IsTarget A) (hcard : Fintype.card V = 99) :
    W5 A true false true true true true false true false true = 0 := by
  have h := flip2 hA hcard true true true true true false true false true
  have hR : R5 true false true true true true true true false = 0 := by decide
  rw [hR, W5_ttttttftft hA hcard] at h
  linarith

theorem W5_tfttttfftt (hA : IsTarget A) (hcard : Fintype.card V = 99) :
    W5 A true false true true true true false false true true = 0 := by
  have h := flip2 hA hcard true true true true true false false true true
  have hR : R5 true false true true true true false true true = 0 := by decide
  rw [hR, W5_ttttttfftt hA hcard] at h
  linarith

theorem W5_tftttftttf (hA : IsTarget A) (hcard : Fintype.card V = 99) :
    W5 A true false true true true false true true true false = 0 := by
  have h := flip2 hA hcard true true true true false true true true false
  have hR : R5 false true true true false true true true true = 0 := by decide
  rw [hR, W5_tttttftttf hA hcard] at h
  linarith

theorem W5_tftttfttft (hA : IsTarget A) (hcard : Fintype.card V = 99) :
    W5 A true false true true true false true true false true = 0 := by
  have h := flip2 hA hcard true true true true false true true false true
  have hR : R5 false true true true true true true true false = 0 := by decide
  rw [hR, W5_tttttfttft hA hcard] at h
  linarith

theorem W5_tftttftftt (hA : IsTarget A) (hcard : Fintype.card V = 99) :
    W5 A true false true true true false true false true true = 0 := by
  have h := flip2 hA hcard true true true true false true false true true
  have hR : R5 false true true true true true false true true = 0 := by decide
  rw [hR, W5_tttttftftt hA hcard] at h
  linarith

theorem W5_tftttffttt (hA : IsTarget A) (hcard : Fintype.card V = 99) :
    W5 A true false true true true false false true true true = 0 := by
  have h := flip2 hA hcard true true true true false false true true true
  have hR : R5 false false true true true true true true true = 0 := by decide
  rw [hR, W5_tttttffttt hA hcard] at h
  linarith

theorem W5_tfttfttttf (hA : IsTarget A) (hcard : Fintype.card V = 99) :
    W5 A true false true true false true true true true false = 0 := by
  have h := flip2 hA hcard true true true false true true true true false
  have hR : R5 true true true false false true true true true = 0 := by decide
  rw [hR, W5_ttttfttttf hA hcard] at h
  linarith

theorem W5_tfttftttft (hA : IsTarget A) (hcard : Fintype.card V = 99) :
    W5 A true false true true false true true true false true = 0 := by
  have h := flip2 hA hcard true true true false true true true false true
  have hR : R5 true true true false true true true true false = 0 := by decide
  rw [hR, W5_ttttftttft hA hcard] at h
  linarith

theorem W5_tfttfttftt (hA : IsTarget A) (hcard : Fintype.card V = 99) :
    W5 A true false true true false true true false true true = 0 := by
  have h := flip2 hA hcard true true true false true true false true true
  have hR : R5 true true true false true true false true true = 0 := by decide
  rw [hR, W5_ttttfttftt hA hcard] at h
  linarith

theorem W5_tfttftfttt (hA : IsTarget A) (hcard : Fintype.card V = 99) :
    W5 A true false true true false true false true true true = 0 := by
  have h := flip2 hA hcard true true true false true false true true true
  have hR : R5 true false true false true true true true true = 0 := by decide
  rw [hR, W5_ttttftfttt hA hcard] at h
  linarith

theorem W5_tfttfftttt (hA : IsTarget A) (hcard : Fintype.card V = 99) :
    W5 A true false true true false false true true true true = 0 := by
  have h := flip2 hA hcard true true true false false true true true true
  have hR : R5 false true true false true true true true true = 0 := by decide
  rw [hR, W5_ttttfftttt hA hcard] at h
  linarith

theorem W5_tftftttttf (hA : IsTarget A) (hcard : Fintype.card V = 99) :
    W5 A true false true false true true true true true false = 0 := by
  have h := flip2 hA hcard true true false true true true true true false
  have hR : R5 true true true true false true true false true = 0 := by decide
  rw [hR, W5_tttftttttf hA hcard] at h
  linarith

theorem W5_tftfttttft (hA : IsTarget A) (hcard : Fintype.card V = 99) :
    W5 A true false true false true true true true false true = 0 := by
  have h := flip2 hA hcard true true false true true true true false true
  have hR : R5 true true true true true true true false false = 0 := by decide
  rw [hR, W5_tttfttttft hA hcard] at h
  linarith

theorem W5_tftftttftt (hA : IsTarget A) (hcard : Fintype.card V = 99) :
    W5 A true false true false true true true false true true = 0 := by
  have h := flip2 hA hcard true true false true true true false true true
  have hR : R5 true true true true true true false false true = 0 := by decide
  rw [hR, W5_tttftttftt hA hcard] at h
  linarith

theorem W5_tftfttfttt (hA : IsTarget A) (hcard : Fintype.card V = 99) :
    W5 A true false true false true true false true true true = 0 := by
  have h := flip2 hA hcard true true false true true false true true true
  have hR : R5 true false true true true true true false true = 0 := by decide
  rw [hR, W5_tttfttfttt hA hcard] at h
  linarith

theorem W5_tftftftttt (hA : IsTarget A) (hcard : Fintype.card V = 99) :
    W5 A true false true false true false true true true true = 0 := by
  have h := flip2 hA hcard true true false true false true true true true
  have hR : R5 false true true true true true true false true = 0 := by decide
  rw [hR, W5_tttftftttt hA hcard] at h
  linarith

theorem W5_tftffttttt (hA : IsTarget A) (hcard : Fintype.card V = 99) :
    W5 A true false true false false true true true true true = 0 := by
  have h := flip2 hA hcard true true false false true true true true true
  have hR : R5 true true true false true true true false true = 0 := by decide
  rw [hR, W5_tttffttttt hA hcard] at h
  linarith

theorem W5_tffttttttf (hA : IsTarget A) (hcard : Fintype.card V = 99) :
    W5 A true false false true true true true true true false = 0 := by
  have h := flip2 hA hcard true false true true true true true true false
  have hR : R5 true true true true false false true true true = 0 := by decide
  rw [hR, W5_ttfttttttf hA hcard] at h
  linarith

theorem W5_tfftttttft (hA : IsTarget A) (hcard : Fintype.card V = 99) :
    W5 A true false false true true true true true false true = 0 := by
  have h := flip2 hA hcard true false true true true true true false true
  have hR : R5 true true true true true false true true false = 0 := by decide
  rw [hR, W5_ttftttttft hA hcard] at h
  linarith

theorem W5_tffttttftt (hA : IsTarget A) (hcard : Fintype.card V = 99) :
    W5 A true false false true true true true false true true = 0 := by
  have h := flip2 hA hcard true false true true true true false true true
  have hR : R5 true true true true true false false true true = 0 := by decide
  rw [hR, W5_ttfttttftt hA hcard] at h
  linarith

theorem W5_tfftttfttt (hA : IsTarget A) (hcard : Fintype.card V = 99) :
    W5 A true false false true true true false true true true = 0 := by
  have h := flip2 hA hcard true false true true true false true true true
  have hR : R5 true false true true true false true true true = 0 := by decide
  rw [hR, W5_ttftttfttt hA hcard] at h
  linarith

theorem W5_tffttftttt (hA : IsTarget A) (hcard : Fintype.card V = 99) :
    W5 A true false false true true false true true true true = 0 := by
  have h := flip2 hA hcard true false true true false true true true true
  have hR : R5 false true true true true false true true true = 0 := by decide
  rw [hR, W5_ttfttftttt hA hcard] at h
  linarith

theorem W5_tfftfttttt (hA : IsTarget A) (hcard : Fintype.card V = 99) :
    W5 A true false false true false true true true true true = 0 := by
  have h := flip2 hA hcard true false true false true true true true true
  have hR : R5 true true true false true false true true true = 0 := by decide
  rw [hR, W5_ttftfttttt hA hcard] at h
  linarith

theorem W5_tffftttttt (hA : IsTarget A) (hcard : Fintype.card V = 99) :
    W5 A true false false false true true true true true true = 0 := by
  have h := flip2 hA hcard true false false true true true true true true
  have hR : R5 true true true true true false true false true = 0 := by decide
  rw [hR, W5_ttfftttttt hA hcard] at h
  linarith

theorem W5_ftttttttff (hA : IsTarget A) (hcard : Fintype.card V = 99) :
    W5 A false true true true true true true true false false = 0 := by
  have h := flip1 hA hcard true true true true true true true false false
  have hR : R5 true false true true false true true true true = 0 := by decide
  rw [hR, W5_ttttttttff hA hcard] at h
  linarith

theorem W5_fttttttftf (hA : IsTarget A) (hcard : Fintype.card V = 99) :
    W5 A false true true true true true true false true false = 0 := by
  have h := flip1 hA hcard true true true true true true false true false
  have hR : R5 false true true true false true true true true = 0 := by decide
  rw [hR, W5_tttttttftf hA hcard] at h
  linarith

theorem W5_fttttttfft (hA : IsTarget A) (hcard : Fintype.card V = 99) :
    W5 A false true true true true true true false false true = 0 := by
  have h := flip1 hA hcard true true true true true true false false true
  have hR : R5 false false true true true true true true true = 0 := by decide
  rw [hR, W5_tttttttfft hA hcard] at h
  linarith

theorem W5_ftttttfttf (hA : IsTarget A) (hcard : Fintype.card V = 99) :
    W5 A false true true true true true false true true false = 0 := by
  have h := flip1 hA hcard true true true true true false true true false
  have hR : R5 true true true true false true true true false = 0 := by decide
  rw [hR, W5_ttttttfttf hA hcard] at h
  linarith

theorem W5_ftttttftft (hA : IsTarget A) (hcard : Fintype.card V = 99) :
    W5 A false true true true true true false true false true = 0 := by
  have h := flip1 hA hcard true true true true true false true false true
  have hR : R5 true false true true true true true true false = 0 := by decide
  rw [hR, W5_ttttttftft hA hcard] at h
  linarith

theorem W5_ftttttfftt (hA : IsTarget A) (hcard : Fintype.card V = 99) :
    W5 A false true true true true true false false true true = 0 := by
  have h := flip1 hA hcard true true true true true false false true true
  have hR : R5 false true true true true true true true false = 0 := by decide
  rw [hR, W5_ttttttfftt hA hcard] at h
  linarith

theorem W5_fttttftttf (hA : IsTarget A) (hcard : Fintype.card V = 99) :
    W5 A false true true true true false true true true false = 0 := by
  have h := flip1 hA hcard true true true true false true true true false
  have hR : R5 true true true true false true false true true = 0 := by decide
  rw [hR, W5_tttttftttf hA hcard] at h
  linarith

theorem W5_fttttfttft (hA : IsTarget A) (hcard : Fintype.card V = 99) :
    W5 A false true true true true false true true false true = 0 := by
  have h := flip1 hA hcard true true true true false true true false true
  have hR : R5 true false true true true true false true true = 0 := by decide
  rw [hR, W5_tttttfttft hA hcard] at h
  linarith

theorem W5_fttttftftt (hA : IsTarget A) (hcard : Fintype.card V = 99) :
    W5 A false true true true true false true false true true = 0 := by
  have h := flip1 hA hcard true true true true false true false true true
  have hR : R5 false true true true true true false true true = 0 := by decide
  rw [hR, W5_tttttftftt hA hcard] at h
  linarith

theorem W5_fttttffttt (hA : IsTarget A) (hcard : Fintype.card V = 99) :
    W5 A false true true true true false false true true true = 0 := by
  have h := flip1 hA hcard true true true true false false true true true
  have hR : R5 true true true true true true false true false = 0 := by decide
  rw [hR, W5_tttttffttt hA hcard] at h
  linarith

theorem W5_ftttfttttf (hA : IsTarget A) (hcard : Fintype.card V = 99) :
    W5 A false true true true false true true true true false = 0 := by
  have h := flip1 hA hcard true true true false true true true true false
  have hR : R5 true true true false false true true true true = 0 := by decide
  rw [hR, W5_ttttfttttf hA hcard] at h
  linarith

theorem W5_ftttftttft (hA : IsTarget A) (hcard : Fintype.card V = 99) :
    W5 A false true true true false true true true false true = 0 := by
  have h := flip1 hA hcard true true true false true true true false true
  have hR : R5 true false true false true true true true true = 0 := by decide
  rw [hR, W5_ttttftttft hA hcard] at h
  linarith

theorem W5_ftttfttftt (hA : IsTarget A) (hcard : Fintype.card V = 99) :
    W5 A false true true true false true true false true true = 0 := by
  have h := flip1 hA hcard true true true false true true false true true
  have hR : R5 false true true false true true true true true = 0 := by decide
  rw [hR, W5_ttttfttftt hA hcard] at h
  linarith

theorem W5_ftttftfttt (hA : IsTarget A) (hcard : Fintype.card V = 99) :
    W5 A false true true true false true false true true true = 0 := by
  have h := flip1 hA hcard true true true false true false true true true
  have hR : R5 true true true false true true true true false = 0 := by decide
  rw [hR, W5_ttttftfttt hA hcard] at h
  linarith

theorem W5_ftttfftttt (hA : IsTarget A) (hcard : Fintype.card V = 99) :
    W5 A false true true true false false true true true true = 0 := by
  have h := flip1 hA hcard true true true false false true true true true
  have hR : R5 true true true false true true false true true = 0 := by decide
  rw [hR, W5_ttttfftttt hA hcard] at h
  linarith

theorem W5_fttftttttf (hA : IsTarget A) (hcard : Fintype.card V = 99) :
    W5 A false true true false true true true true true false = 0 := by
  have h := flip1 hA hcard true true false true true true true true false
  have hR : R5 true true true true false true true false true = 0 := by decide
  rw [hR, W5_tttftttttf hA hcard] at h
  linarith

theorem W5_fttfttttft (hA : IsTarget A) (hcard : Fintype.card V = 99) :
    W5 A false true true false true true true true false true = 0 := by
  have h := flip1 hA hcard true true false true true true true false true
  have hR : R5 true false true true true true true false true = 0 := by decide
  rw [hR, W5_tttfttttft hA hcard] at h
  linarith

theorem W5_fttftttftt (hA : IsTarget A) (hcard : Fintype.card V = 99) :
    W5 A false true true false true true true false true true = 0 := by
  have h := flip1 hA hcard true true false true true true false true true
  have hR : R5 false true true true true true true false true = 0 := by decide
  rw [hR, W5_tttftttftt hA hcard] at h
  linarith

theorem W5_fttfttfttt (hA : IsTarget A) (hcard : Fintype.card V = 99) :
    W5 A false true true false true true false true true true = 0 := by
  have h := flip1 hA hcard true true false true true false true true true
  have hR : R5 true true true true true true true false false = 0 := by decide
  rw [hR, W5_tttfttfttt hA hcard] at h
  linarith

theorem W5_fttftftttt (hA : IsTarget A) (hcard : Fintype.card V = 99) :
    W5 A false true true false true false true true true true = 0 := by
  have h := flip1 hA hcard true true false true false true true true true
  have hR : R5 true true true true true true false false true = 0 := by decide
  rw [hR, W5_tttftftttt hA hcard] at h
  linarith

theorem W5_fttffttttt (hA : IsTarget A) (hcard : Fintype.card V = 99) :
    W5 A false true true false false true true true true true = 0 := by
  have h := flip1 hA hcard true true false false true true true true true
  have hR : R5 true true true false true true true false true = 0 := by decide
  rw [hR, W5_tttffttttt hA hcard] at h
  linarith

theorem W5_ftfttttttf (hA : IsTarget A) (hcard : Fintype.card V = 99) :
    W5 A false true false true true true true true true false = 0 := by
  have h := flip1 hA hcard true false true true true true true true false
  have hR : R5 true true true true false false true true true = 0 := by decide
  rw [hR, W5_ttfttttttf hA hcard] at h
  linarith

theorem W5_ftftttttft (hA : IsTarget A) (hcard : Fintype.card V = 99) :
    W5 A false true false true true true true true false true = 0 := by
  have h := flip1 hA hcard true false true true true true true false true
  have hR : R5 true false true true true false true true true = 0 := by decide
  rw [hR, W5_ttftttttft hA hcard] at h
  linarith

theorem W5_ftfttttftt (hA : IsTarget A) (hcard : Fintype.card V = 99) :
    W5 A false true false true true true true false true true = 0 := by
  have h := flip1 hA hcard true false true true true true false true true
  have hR : R5 false true true true true false true true true = 0 := by decide
  rw [hR, W5_ttfttttftt hA hcard] at h
  linarith

theorem W5_ftftttfttt (hA : IsTarget A) (hcard : Fintype.card V = 99) :
    W5 A false true false true true true false true true true = 0 := by
  have h := flip1 hA hcard true false true true true false true true true
  have hR : R5 true true true true true false true true false = 0 := by decide
  rw [hR, W5_ttftttfttt hA hcard] at h
  linarith

theorem W5_ftfttftttt (hA : IsTarget A) (hcard : Fintype.card V = 99) :
    W5 A false true false true true false true true true true = 0 := by
  have h := flip1 hA hcard true false true true false true true true true
  have hR : R5 true true true true true false false true true = 0 := by decide
  rw [hR, W5_ttfttftttt hA hcard] at h
  linarith

theorem W5_ftftfttttt (hA : IsTarget A) (hcard : Fintype.card V = 99) :
    W5 A false true false true false true true true true true = 0 := by
  have h := flip1 hA hcard true false true false true true true true true
  have hR : R5 true true true false true false true true true = 0 := by decide
  rw [hR, W5_ttftfttttt hA hcard] at h
  linarith

theorem W5_ftfftttttt (hA : IsTarget A) (hcard : Fintype.card V = 99) :
    W5 A false true false false true true true true true true = 0 := by
  have h := flip1 hA hcard true false false true true true true true true
  have hR : R5 true true true true true false true false true = 0 := by decide
  rw [hR, W5_ttfftttttt hA hcard] at h
  linarith

theorem W5_fftttttttf (hA : IsTarget A) (hcard : Fintype.card V = 99) :
    W5 A false false true true true true true true true false = 0 := by
  have h := flip1 hA hcard false true true true true true true true false
  have hR : R5 true true false true false true true true true = 0 := by decide
  rw [hR, W5_tftttttttf hA hcard] at h
  linarith

theorem W5_ffttttttft (hA : IsTarget A) (hcard : Fintype.card V = 99) :
    W5 A false false true true true true true true false true = 0 := by
  have h := flip1 hA hcard false true true true true true true false true
  have hR : R5 true false false true true true true true true = 0 := by decide
  rw [hR, W5_tfttttttft hA hcard] at h
  linarith

theorem W5_fftttttftt (hA : IsTarget A) (hcard : Fintype.card V = 99) :
    W5 A false false true true true true true false true true = 0 := by
  have h := flip1 hA hcard false true true true true true false true true
  have hR : R5 false true false true true true true true true = 0 := by decide
  rw [hR, W5_tftttttftt hA hcard] at h
  linarith

theorem W5_ffttttfttt (hA : IsTarget A) (hcard : Fintype.card V = 99) :
    W5 A false false true true true true false true true true = 0 := by
  have h := flip1 hA hcard false true true true true false true true true
  have hR : R5 true true false true true true true true false = 0 := by decide
  rw [hR, W5_tfttttfttt hA hcard] at h
  linarith

theorem W5_fftttftttt (hA : IsTarget A) (hcard : Fintype.card V = 99) :
    W5 A false false true true true false true true true true = 0 := by
  have h := flip1 hA hcard false true true true false true true true true
  have hR : R5 true true false true true true false true true = 0 := by decide
  rw [hR, W5_tftttftttt hA hcard] at h
  linarith

theorem W5_ffttfttttt (hA : IsTarget A) (hcard : Fintype.card V = 99) :
    W5 A false false true true false true true true true true = 0 := by
  have h := flip1 hA hcard false true true false true true true true true
  have hR : R5 true true false false true true true true true = 0 := by decide
  rw [hR, W5_tfttfttttt hA hcard] at h
  linarith

theorem W5_fftftttttt (hA : IsTarget A) (hcard : Fintype.card V = 99) :
    W5 A false false true false true true true true true true = 0 := by
  have h := flip1 hA hcard false true false true true true true true true
  have hR : R5 true true false true true true true false true = 0 := by decide
  rw [hR, W5_tftftttttt hA hcard] at h
  linarith

theorem W5_fffttttttt (hA : IsTarget A) (hcard : Fintype.card V = 99) :
    W5 A false false false true true true true true true true = 0 := by
  have h := flip1 hA hcard false false true true true true true true true
  have hR : R5 true true false true true false true true true = 0 := by decide
  rw [hR, W5_tffttttttt hA hcard] at h
  linarith

end Conway99LP.L5
