import Mathlib
import ShortVector
import LPDefs
import LPSmall4a
import LPSmall4b
import LPSmall5a
import LPSmall5b
import LPSmall5c
import LPSmall5w1

/-!
# Layer 5 of the signed vectors: the pattern counts with 4 non-adjacent pairs

`W5_x…x` (`x = t/f` for the pairs `ab, ac, ad, ae, bc, bd, be, cd, ce, de`; `t` = adjacent) is the
number of ordered 5-tuples of pairwise distinct vertices with the given adjacency pattern.  Each
is obtained from the pattern with its first non-adjacent pair made adjacent, by one of the
identities `flip1 … flip10`.  (Generated file.)
-/

namespace Conway99LP.L5

open Conway99 Conway99LP.L4

variable {V : Type*} [Fintype V] [DecidableEq V] {A : Matrix V V ℤ}

theorem W5_ttttttffff (hA : IsTarget A) (hcard : Fintype.card V = 99) :
    W5 A true true true true true true false false false false = 0 := by
  have h := flip7 hA hcard true true true true true true false false false
  have hR : R5 true true true true false true false true false = 0 := by decide
  rw [hR, W5_tttttttfff hA hcard] at h
  linarith

theorem W5_tttttftfff (hA : IsTarget A) (hcard : Fintype.card V = 99) :
    W5 A true true true true true false true false false false = 0 := by
  have h := flip6 hA hcard true true true true true true false false false
  have hR : R5 true true true true false true false true false = 0 := by decide
  rw [hR, W5_tttttttfff hA hcard] at h
  linarith

theorem W5_tttttfftff (hA : IsTarget A) (hcard : Fintype.card V = 99) :
    W5 A true true true true true false false true false false = 0 := by
  have h := flip6 hA hcard true true true true true false true false false
  have hR : R5 true true true true false true true false false = 0 := by decide
  rw [hR, W5_ttttttftff hA hcard] at h
  linarith

theorem W5_tttttffftf (hA : IsTarget A) (hcard : Fintype.card V = 99) :
    W5 A true true true true true false false false true false = 0 := by
  have h := flip6 hA hcard true true true true true false false true false
  have hR : R5 true true true true true true false false false = 0 := by decide
  rw [hR, W5_ttttttfftf hA hcard] at h
  linarith

theorem W5_tttttfffft (hA : IsTarget A) (hcard : Fintype.card V = 99) :
    W5 A true true true true true false false false false true = 16632 := by
  have h := flip6 hA hcard true true true true true false false false true
  have hR : R5 true true true true false true false false true = 16632 := by decide
  rw [hR, W5_ttttttffft hA hcard] at h
  linarith

theorem W5_ttttfttfff (hA : IsTarget A) (hcard : Fintype.card V = 99) :
    W5 A true true true true false true true false false false = 0 := by
  have h := flip5 hA hcard true true true true true true false false false
  have hR : R5 true true true true false true false true false = 0 := by decide
  rw [hR, W5_tttttttfff hA hcard] at h
  linarith

theorem W5_ttttftftff (hA : IsTarget A) (hcard : Fintype.card V = 99) :
    W5 A true true true true false true false true false false = 0 := by
  have h := flip5 hA hcard true true true true true false true false false
  have hR : R5 true true true true false true true false false = 0 := by decide
  rw [hR, W5_ttttttftff hA hcard] at h
  linarith

theorem W5_ttttftfftf (hA : IsTarget A) (hcard : Fintype.card V = 99) :
    W5 A true true true true false true false false true false = 16632 := by
  have h := flip5 hA hcard true true true true true false false true false
  have hR : R5 true true true true false true false false true = 16632 := by decide
  rw [hR, W5_ttttttfftf hA hcard] at h
  linarith

theorem W5_ttttftffft (hA : IsTarget A) (hcard : Fintype.card V = 99) :
    W5 A true true true true false true false false false true = 0 := by
  have h := flip5 hA hcard true true true true true false false false true
  have hR : R5 true true true true true true false false false = 0 := by decide
  rw [hR, W5_ttttttffft hA hcard] at h
  linarith

theorem W5_ttttffttff (hA : IsTarget A) (hcard : Fintype.card V = 99) :
    W5 A true true true true false false true true false false = 16632 := by
  have h := flip5 hA hcard true true true true false true true false false
  have hR : R5 true true true true false false true true false = 16632 := by decide
  rw [hR, W5_tttttfttff hA hcard] at h
  linarith

theorem W5_ttttfftftf (hA : IsTarget A) (hcard : Fintype.card V = 99) :
    W5 A true true true true false false true false true false = 0 := by
  have h := flip5 hA hcard true true true true false true false true false
  have hR : R5 true true true true false false false true true = 0 := by decide
  rw [hR, W5_tttttftftf hA hcard] at h
  linarith

theorem W5_ttttfftfft (hA : IsTarget A) (hcard : Fintype.card V = 99) :
    W5 A true true true true false false true false false true = 0 := by
  have h := flip5 hA hcard true true true true false true false false true
  have hR : R5 true true true true true false false true false = 0 := by decide
  rw [hR, W5_tttttftfft hA hcard] at h
  linarith

theorem W5_ttttfffttf (hA : IsTarget A) (hcard : Fintype.card V = 99) :
    W5 A true true true true false false false true true false = 0 := by
  have h := flip5 hA hcard true true true true false false true true false
  have hR : R5 true true true true false false true false true = 0 := by decide
  rw [hR, W5_tttttffttf hA hcard] at h
  linarith

theorem W5_ttttffftft (hA : IsTarget A) (hcard : Fintype.card V = 99) :
    W5 A true true true true false false false true false true = 0 := by
  have h := flip5 hA hcard true true true true false false true false true
  have hR : R5 true true true true true false true false false = 0 := by decide
  rw [hR, W5_tttttfftft hA hcard] at h
  linarith

theorem W5_ttttfffftt (hA : IsTarget A) (hcard : Fintype.card V = 99) :
    W5 A true true true true false false false false true true = 0 := by
  have h := flip5 hA hcard true true true true false false false true true
  have hR : R5 true true true true true false false false true = 0 := by decide
  rw [hR, W5_tttttffftt hA hcard] at h
  linarith

theorem W5_tttftttfff (hA : IsTarget A) (hcard : Fintype.card V = 99) :
    W5 A true true true false true true true false false false = 0 := by
  have h := flip4 hA hcard true true true true true true false false false
  have hR : R5 true true true true false true false true false = 0 := by decide
  rw [hR, W5_tttttttfff hA hcard] at h
  linarith

theorem W5_tttfttftff (hA : IsTarget A) (hcard : Fintype.card V = 99) :
    W5 A true true true false true true false true false false = 0 := by
  have h := flip4 hA hcard true true true true true false true false false
  have hR : R5 true true true false true true false true false = 0 := by decide
  rw [hR, W5_ttttttftff hA hcard] at h
  linarith

theorem W5_tttfttfftf (hA : IsTarget A) (hcard : Fintype.card V = 99) :
    W5 A true true true false true true false false true false = 0 := by
  have h := flip4 hA hcard true true true true true false false true false
  have hR : R5 true true true false false true true true false = 0 := by decide
  rw [hR, W5_ttttttfftf hA hcard] at h
  linarith

theorem W5_tttfttffft (hA : IsTarget A) (hcard : Fintype.card V = 99) :
    W5 A true true true false true true false false false true = 0 := by
  have h := flip4 hA hcard true true true true true false false false true
  have hR : R5 true true true false false true false true true = 0 := by decide
  rw [hR, W5_ttttttffft hA hcard] at h
  linarith

theorem W5_tttftfttff (hA : IsTarget A) (hcard : Fintype.card V = 99) :
    W5 A true true true false true false true true false false = 0 := by
  have h := flip4 hA hcard true true true true false true true false false
  have hR : R5 true false true true true true false true false = 0 := by decide
  rw [hR, W5_tttttfttff hA hcard] at h
  linarith

theorem W5_tttftftftf (hA : IsTarget A) (hcard : Fintype.card V = 99) :
    W5 A true true true false true false true false true false = 0 := by
  have h := flip4 hA hcard true true true true false true false true false
  have hR : R5 true false true true false true true true false = 0 := by decide
  rw [hR, W5_tttttftftf hA hcard] at h
  linarith

theorem W5_tttftftfft (hA : IsTarget A) (hcard : Fintype.card V = 99) :
    W5 A true true true false true false true false false true = 16632 := by
  have h := flip4 hA hcard true true true true false true false false true
  have hR : R5 true false true true false true false true true = 16632 := by decide
  rw [hR, W5_tttttftfft hA hcard] at h
  linarith

theorem W5_tttftffttf (hA : IsTarget A) (hcard : Fintype.card V = 99) :
    W5 A true true true false true false false true true false = 0 := by
  have h := flip4 hA hcard true true true true false false true true false
  have hR : R5 true false true false true true true true false = 0 := by decide
  rw [hR, W5_tttttffttf hA hcard] at h
  linarith

theorem W5_tttftfftft (hA : IsTarget A) (hcard : Fintype.card V = 99) :
    W5 A true true true false true false false true false true = 0 := by
  have h := flip4 hA hcard true true true true false false true false true
  have hR : R5 true false true false true true false true true = 0 := by decide
  rw [hR, W5_tttttfftft hA hcard] at h
  linarith

theorem W5_tttftffftt (hA : IsTarget A) (hcard : Fintype.card V = 99) :
    W5 A true true true false true false false false true true = 16632 := by
  have h := flip4 hA hcard true true true true false false false true true
  have hR : R5 true false true false false true true true true = 16632 := by decide
  rw [hR, W5_tttttffftt hA hcard] at h
  linarith

theorem W5_tttfftttff (hA : IsTarget A) (hcard : Fintype.card V = 99) :
    W5 A true true true false false true true true false false = 0 := by
  have h := flip4 hA hcard true true true false true true true false false
  have hR : R5 false true true true true true false true false = 0 := by decide
  rw [hR, W5_ttttftttff hA hcard] at h
  linarith

theorem W5_tttffttftf (hA : IsTarget A) (hcard : Fintype.card V = 99) :
    W5 A true true true false false true true false true false = 16632 := by
  have h := flip4 hA hcard true true true false true true false true false
  have hR : R5 false true true true false true true true false = 16632 := by decide
  rw [hR, W5_ttttfttftf hA hcard] at h
  linarith

theorem W5_tttffttfft (hA : IsTarget A) (hcard : Fintype.card V = 99) :
    W5 A true true true false false true true false false true = 0 := by
  have h := flip4 hA hcard true true true false true true false false true
  have hR : R5 false true true true false true false true true = 0 := by decide
  rw [hR, W5_ttttfttfft hA hcard] at h
  linarith

theorem W5_tttfftfttf (hA : IsTarget A) (hcard : Fintype.card V = 99) :
    W5 A true true true false false true false true true false = 0 := by
  have h := flip4 hA hcard true true true false true false true true false
  have hR : R5 false true true false true true true true false = 0 := by decide
  rw [hR, W5_ttttftfttf hA hcard] at h
  linarith

theorem W5_tttfftftft (hA : IsTarget A) (hcard : Fintype.card V = 99) :
    W5 A true true true false false true false true false true = 0 := by
  have h := flip4 hA hcard true true true false true false true false true
  have hR : R5 false true true false true true false true true = 0 := by decide
  rw [hR, W5_ttttftftft hA hcard] at h
  linarith

theorem W5_tttfftfftt (hA : IsTarget A) (hcard : Fintype.card V = 99) :
    W5 A true true true false false true false false true true = 16632 := by
  have h := flip4 hA hcard true true true false true false false true true
  have hR : R5 false true true false false true true true true = 16632 := by decide
  rw [hR, W5_ttttftfftt hA hcard] at h
  linarith

theorem W5_tttffftttf (hA : IsTarget A) (hcard : Fintype.card V = 99) :
    W5 A true true true false false false true true true false = 16632 := by
  have h := flip4 hA hcard true true true false false true true true false
  have hR : R5 false false true true true true true true false = 16632 := by decide
  rw [hR, W5_ttttfftttf hA hcard] at h
  linarith

theorem W5_tttfffttft (hA : IsTarget A) (hcard : Fintype.card V = 99) :
    W5 A true true true false false false true true false true = 16632 := by
  have h := flip4 hA hcard true true true false false true true false true
  have hR : R5 false false true true true true false true true = 16632 := by decide
  rw [hR, W5_ttttffttft hA hcard] at h
  linarith

theorem W5_tttffftftt (hA : IsTarget A) (hcard : Fintype.card V = 99) :
    W5 A true true true false false false true false true true = 0 := by
  have h := flip4 hA hcard true true true false false true false true true
  have hR : R5 false false true true false true true true true = 0 := by decide
  rw [hR, W5_ttttfftftt hA hcard] at h
  linarith

theorem W5_tttffffttt (hA : IsTarget A) (hcard : Fintype.card V = 99) :
    W5 A true true true false false false false true true true = 0 := by
  have h := flip4 hA hcard true true true false false false true true true
  have hR : R5 false false true false true true true true true = 0 := by decide
  rw [hR, W5_ttttfffttt hA hcard] at h
  linarith

theorem W5_ttfttttfff (hA : IsTarget A) (hcard : Fintype.card V = 99) :
    W5 A true true false true true true true false false false = 0 := by
  have h := flip3 hA hcard true true true true true true false false false
  have hR : R5 true true true true false true false true false = 0 := by decide
  rw [hR, W5_tttttttfff hA hcard] at h
  linarith

theorem W5_ttftttftff (hA : IsTarget A) (hcard : Fintype.card V = 99) :
    W5 A true true false true true true false true false false = 0 := by
  have h := flip3 hA hcard true true true true true false true false false
  have hR : R5 true false true true false true true true false = 0 := by decide
  rw [hR, W5_ttttttftff hA hcard] at h
  linarith

theorem W5_ttftttfftf (hA : IsTarget A) (hcard : Fintype.card V = 99) :
    W5 A true true false true true true false false true false = 0 := by
  have h := flip3 hA hcard true true true true true false false true false
  have hR : R5 true false true true true true false true false = 0 := by decide
  rw [hR, W5_ttttttfftf hA hcard] at h
  linarith

theorem W5_ttftttffft (hA : IsTarget A) (hcard : Fintype.card V = 99) :
    W5 A true true false true true true false false false true = 16632 := by
  have h := flip3 hA hcard true true true true true false false false true
  have hR : R5 true false true true false true false true true = 16632 := by decide
  rw [hR, W5_ttttttffft hA hcard] at h
  linarith

theorem W5_ttfttfttff (hA : IsTarget A) (hcard : Fintype.card V = 99) :
    W5 A true true false true true false true true false false = 0 := by
  have h := flip3 hA hcard true true true true false true true false false
  have hR : R5 true true true false false true true true false = 0 := by decide
  rw [hR, W5_tttttfttff hA hcard] at h
  linarith

theorem W5_ttfttftftf (hA : IsTarget A) (hcard : Fintype.card V = 99) :
    W5 A true true false true true false true false true false = 0 := by
  have h := flip3 hA hcard true true true true false true false true false
  have hR : R5 true true true false true true false true false = 0 := by decide
  rw [hR, W5_tttttftftf hA hcard] at h
  linarith

theorem W5_ttfttftfft (hA : IsTarget A) (hcard : Fintype.card V = 99) :
    W5 A true true false true true false true false false true = 0 := by
  have h := flip3 hA hcard true true true true false true false false true
  have hR : R5 true true true false false true false true true = 0 := by decide
  rw [hR, W5_tttttftfft hA hcard] at h
  linarith

theorem W5_ttfttffttf (hA : IsTarget A) (hcard : Fintype.card V = 99) :
    W5 A true true false true true false false true true false = 0 := by
  have h := flip3 hA hcard true true true true false false true true false
  have hR : R5 true false true false true true true true false = 0 := by decide
  rw [hR, W5_tttttffttf hA hcard] at h
  linarith

theorem W5_ttfttfftft (hA : IsTarget A) (hcard : Fintype.card V = 99) :
    W5 A true true false true true false false true false true = 16632 := by
  have h := flip3 hA hcard true true true true false false true false true
  have hR : R5 true false true false false true true true true = 16632 := by decide
  rw [hR, W5_tttttfftft hA hcard] at h
  linarith

theorem W5_ttfttffftt (hA : IsTarget A) (hcard : Fintype.card V = 99) :
    W5 A true true false true true false false false true true = 0 := by
  have h := flip3 hA hcard true true true true false false false true true
  have hR : R5 true false true false true true false true true = 0 := by decide
  rw [hR, W5_tttttffftt hA hcard] at h
  linarith

theorem W5_ttftftttff (hA : IsTarget A) (hcard : Fintype.card V = 99) :
    W5 A true true false true false true true true false false = 16632 := by
  have h := flip3 hA hcard true true true false true true true false false
  have hR : R5 false true true true false true true true false = 16632 := by decide
  rw [hR, W5_ttttftttff hA hcard] at h
  linarith

theorem W5_ttftfttftf (hA : IsTarget A) (hcard : Fintype.card V = 99) :
    W5 A true true false true false true true false true false = 0 := by
  have h := flip3 hA hcard true true true false true true false true false
  have hR : R5 false true true true true true false true false = 0 := by decide
  rw [hR, W5_ttttfttftf hA hcard] at h
  linarith

theorem W5_ttftfttfft (hA : IsTarget A) (hcard : Fintype.card V = 99) :
    W5 A true true false true false true true false false true = 0 := by
  have h := flip3 hA hcard true true true false true true false false true
  have hR : R5 false true true true false true false true true = 0 := by decide
  rw [hR, W5_ttttfttfft hA hcard] at h
  linarith

theorem W5_ttftftfttf (hA : IsTarget A) (hcard : Fintype.card V = 99) :
    W5 A true true false true false true false true true false = 16632 := by
  have h := flip3 hA hcard true true true false true false true true false
  have hR : R5 false false true true true true true true false = 16632 := by decide
  rw [hR, W5_ttttftfttf hA hcard] at h
  linarith

theorem W5_ttftftftft (hA : IsTarget A) (hcard : Fintype.card V = 99) :
    W5 A true true false true false true false true false true = 0 := by
  have h := flip3 hA hcard true true true false true false true false true
  have hR : R5 false false true true false true true true true = 0 := by decide
  rw [hR, W5_ttttftftft hA hcard] at h
  linarith

theorem W5_ttftftfftt (hA : IsTarget A) (hcard : Fintype.card V = 99) :
    W5 A true true false true false true false false true true = 16632 := by
  have h := flip3 hA hcard true true true false true false false true true
  have hR : R5 false false true true true true false true true = 16632 := by decide
  rw [hR, W5_ttttftfftt hA hcard] at h
  linarith

theorem W5_ttftfftttf (hA : IsTarget A) (hcard : Fintype.card V = 99) :
    W5 A true true false true false false true true true false = 0 := by
  have h := flip3 hA hcard true true true false false true true true false
  have hR : R5 false true true false true true true true false = 0 := by decide
  rw [hR, W5_ttttfftttf hA hcard] at h
  linarith

theorem W5_ttftffttft (hA : IsTarget A) (hcard : Fintype.card V = 99) :
    W5 A true true false true false false true true false true = 16632 := by
  have h := flip3 hA hcard true true true false false true true false true
  have hR : R5 false true true false false true true true true = 16632 := by decide
  rw [hR, W5_ttttffttft hA hcard] at h
  linarith

theorem W5_ttftfftftt (hA : IsTarget A) (hcard : Fintype.card V = 99) :
    W5 A true true false true false false true false true true = 0 := by
  have h := flip3 hA hcard true true true false false true false true true
  have hR : R5 false true true false true true false true true = 0 := by decide
  rw [hR, W5_ttttfftftt hA hcard] at h
  linarith

theorem W5_ttftfffttt (hA : IsTarget A) (hcard : Fintype.card V = 99) :
    W5 A true true false true false false false true true true = 0 := by
  have h := flip3 hA hcard true true true false false false true true true
  have hR : R5 false false true false true true true true true = 0 := by decide
  rw [hR, W5_ttttfffttt hA hcard] at h
  linarith

theorem W5_ttffttttff (hA : IsTarget A) (hcard : Fintype.card V = 99) :
    W5 A true true false false true true true true false false = 0 := by
  have h := flip3 hA hcard true true false true true true true false false
  have hR : R5 true true true true false true true false false = 0 := by decide
  rw [hR, W5_tttfttttff hA hcard] at h
  linarith

theorem W5_ttfftttftf (hA : IsTarget A) (hcard : Fintype.card V = 99) :
    W5 A true true false false true true true false true false = 0 := by
  have h := flip3 hA hcard true true false true true true false true false
  have hR : R5 true true true true true true false false false = 0 := by decide
  rw [hR, W5_tttftttftf hA hcard] at h
  linarith

theorem W5_ttfftttfft (hA : IsTarget A) (hcard : Fintype.card V = 99) :
    W5 A true true false false true true true false false true = 16632 := by
  have h := flip3 hA hcard true true false true true true false false true
  have hR : R5 true true true true false true false false true = 16632 := by decide
  rw [hR, W5_tttftttfft hA hcard] at h
  linarith

theorem W5_ttffttfttf (hA : IsTarget A) (hcard : Fintype.card V = 99) :
    W5 A true true false false true true false true true false = 0 := by
  have h := flip3 hA hcard true true false true true false true true false
  have hR : R5 true false true true true true true false false = 0 := by decide
  rw [hR, W5_tttfttfttf hA hcard] at h
  linarith

theorem W5_ttffttftft (hA : IsTarget A) (hcard : Fintype.card V = 99) :
    W5 A true true false false true true false true false true = 0 := by
  have h := flip3 hA hcard true true false true true false true false true
  have hR : R5 true false true true false true true false true = 0 := by decide
  rw [hR, W5_tttfttftft hA hcard] at h
  linarith

theorem W5_ttffttfftt (hA : IsTarget A) (hcard : Fintype.card V = 99) :
    W5 A true true false false true true false false true true = 16632 := by
  have h := flip3 hA hcard true true false true true false false true true
  have hR : R5 true false true true true true false false true = 16632 := by decide
  rw [hR, W5_tttfttfftt hA hcard] at h
  linarith

theorem W5_ttfftftttf (hA : IsTarget A) (hcard : Fintype.card V = 99) :
    W5 A true true false false true false true true true false = 0 := by
  have h := flip3 hA hcard true true false true false true true true false
  have hR : R5 true true true false true true true false false = 0 := by decide
  rw [hR, W5_tttftftttf hA hcard] at h
  linarith

theorem W5_ttfftfttft (hA : IsTarget A) (hcard : Fintype.card V = 99) :
    W5 A true true false false true false true true false true = 16632 := by
  have h := flip3 hA hcard true true false true false true true false true
  have hR : R5 true true true false false true true false true = 16632 := by decide
  rw [hR, W5_tttftfttft hA hcard] at h
  linarith

theorem W5_ttfftftftt (hA : IsTarget A) (hcard : Fintype.card V = 99) :
    W5 A true true false false true false true false true true = 0 := by
  have h := flip3 hA hcard true true false true false true false true true
  have hR : R5 true true true false true true false false true = 0 := by decide
  rw [hR, W5_tttftftftt hA hcard] at h
  linarith

theorem W5_ttfftffttt (hA : IsTarget A) (hcard : Fintype.card V = 99) :
    W5 A true true false false true false false true true true = 16632 := by
  have h := flip3 hA hcard true true false true false false true true true
  have hR : R5 true false true false true true true false true = 16632 := by decide
  rw [hR, W5_tttftffttt hA hcard] at h
  linarith

theorem W5_ttfffttttf (hA : IsTarget A) (hcard : Fintype.card V = 99) :
    W5 A true true false false false true true true true false = 0 := by
  have h := flip3 hA hcard true true false false true true true true false
  have hR : R5 false true true true true true true false false = 0 := by decide
  rw [hR, W5_tttffttttf hA hcard] at h
  linarith

theorem W5_ttffftttft (hA : IsTarget A) (hcard : Fintype.card V = 99) :
    W5 A true true false false false true true true false true = 16632 := by
  have h := flip3 hA hcard true true false false true true true false true
  have hR : R5 false true true true false true true false true = 16632 := by decide
  rw [hR, W5_tttfftttft hA hcard] at h
  linarith

theorem W5_ttfffttftt (hA : IsTarget A) (hcard : Fintype.card V = 99) :
    W5 A true true false false false true true false true true = 16632 := by
  have h := flip3 hA hcard true true false false true true false true true
  have hR : R5 false true true true true true false false true = 16632 := by decide
  rw [hR, W5_tttffttftt hA hcard] at h
  linarith

theorem W5_ttffftfttt (hA : IsTarget A) (hcard : Fintype.card V = 99) :
    W5 A true true false false false true false true true true = 16632 := by
  have h := flip3 hA hcard true true false false true false true true true
  have hR : R5 false false true true true true true false true = 16632 := by decide
  rw [hR, W5_tttfftfttt hA hcard] at h
  linarith

theorem W5_ttfffftttt (hA : IsTarget A) (hcard : Fintype.card V = 99) :
    W5 A true true false false false false true true true true = 16632 := by
  have h := flip3 hA hcard true true false false false true true true true
  have hR : R5 false true true false true true true false true = 16632 := by decide
  rw [hR, W5_tttffftttt hA hcard] at h
  linarith

theorem W5_tftttttfff (hA : IsTarget A) (hcard : Fintype.card V = 99) :
    W5 A true false true true true true true false false false = 0 := by
  have h := flip2 hA hcard true true true true true true false false false
  have hR : R5 true true true true false true false true false = 0 := by decide
  rw [hR, W5_tttttttfff hA hcard] at h
  linarith

theorem W5_tfttttftff (hA : IsTarget A) (hcard : Fintype.card V = 99) :
    W5 A true false true true true true false true false false = 0 := by
  have h := flip2 hA hcard true true true true true false true false false
  have hR : R5 true false true true false true true true false = 0 := by decide
  rw [hR, W5_ttttttftff hA hcard] at h
  linarith

theorem W5_tfttttfftf (hA : IsTarget A) (hcard : Fintype.card V = 99) :
    W5 A true false true true true true false false true false = 16632 := by
  have h := flip2 hA hcard true true true true true false false true false
  have hR : R5 true false true true false true false true true = 16632 := by decide
  rw [hR, W5_ttttttfftf hA hcard] at h
  linarith

theorem W5_tfttttffft (hA : IsTarget A) (hcard : Fintype.card V = 99) :
    W5 A true false true true true true false false false true = 0 := by
  have h := flip2 hA hcard true true true true true false false false true
  have hR : R5 true false true true true true false true false = 0 := by decide
  rw [hR, W5_ttttttffft hA hcard] at h
  linarith

theorem W5_tftttfttff (hA : IsTarget A) (hcard : Fintype.card V = 99) :
    W5 A true false true true true false true true false false = 16632 := by
  have h := flip2 hA hcard true true true true false true true false false
  have hR : R5 false true true true false true true true false = 16632 := by decide
  rw [hR, W5_tttttfttff hA hcard] at h
  linarith

theorem W5_tftttftftf (hA : IsTarget A) (hcard : Fintype.card V = 99) :
    W5 A true false true true true false true false true false = 0 := by
  have h := flip2 hA hcard true true true true false true false true false
  have hR : R5 false true true true false true false true true = 0 := by decide
  rw [hR, W5_tttttftftf hA hcard] at h
  linarith

theorem W5_tftttftfft (hA : IsTarget A) (hcard : Fintype.card V = 99) :
    W5 A true false true true true false true false false true = 0 := by
  have h := flip2 hA hcard true true true true false true false false true
  have hR : R5 false true true true true true false true false = 0 := by decide
  rw [hR, W5_tttttftfft hA hcard] at h
  linarith

theorem W5_tftttffttf (hA : IsTarget A) (hcard : Fintype.card V = 99) :
    W5 A true false true true true false false true true false = 0 := by
  have h := flip2 hA hcard true true true true false false true true false
  have hR : R5 false false true true false true true true true = 0 := by decide
  rw [hR, W5_tttttffttf hA hcard] at h
  linarith

theorem W5_tftttfftft (hA : IsTarget A) (hcard : Fintype.card V = 99) :
    W5 A true false true true true false false true false true = 16632 := by
  have h := flip2 hA hcard true true true true false false true false true
  have hR : R5 false false true true true true true true false = 16632 := by decide
  rw [hR, W5_tttttfftft hA hcard] at h
  linarith

theorem W5_tftttffftt (hA : IsTarget A) (hcard : Fintype.card V = 99) :
    W5 A true false true true true false false false true true = 16632 := by
  have h := flip2 hA hcard true true true true false false false true true
  have hR : R5 false false true true true true false true true = 16632 := by decide
  rw [hR, W5_tttttffftt hA hcard] at h
  linarith

theorem W5_tfttftttff (hA : IsTarget A) (hcard : Fintype.card V = 99) :
    W5 A true false true true false true true true false false = 0 := by
  have h := flip2 hA hcard true true true false true true true false false
  have hR : R5 true true true false false true true true false = 0 := by decide
  rw [hR, W5_ttttftttff hA hcard] at h
  linarith

theorem W5_tfttfttftf (hA : IsTarget A) (hcard : Fintype.card V = 99) :
    W5 A true false true true false true true false true false = 0 := by
  have h := flip2 hA hcard true true true false true true false true false
  have hR : R5 true true true false false true false true true = 0 := by decide
  rw [hR, W5_ttttfttftf hA hcard] at h
  linarith

theorem W5_tfttfttfft (hA : IsTarget A) (hcard : Fintype.card V = 99) :
    W5 A true false true true false true true false false true = 0 := by
  have h := flip2 hA hcard true true true false true true false false true
  have hR : R5 true true true false true true false true false = 0 := by decide
  rw [hR, W5_ttttfttfft hA hcard] at h
  linarith

theorem W5_tfttftfttf (hA : IsTarget A) (hcard : Fintype.card V = 99) :
    W5 A true false true true false true false true true false = 16632 := by
  have h := flip2 hA hcard true true true false true false true true false
  have hR : R5 true false true false false true true true true = 16632 := by decide
  rw [hR, W5_ttttftfttf hA hcard] at h
  linarith

theorem W5_tfttftftft (hA : IsTarget A) (hcard : Fintype.card V = 99) :
    W5 A true false true true false true false true false true = 0 := by
  have h := flip2 hA hcard true true true false true false true false true
  have hR : R5 true false true false true true true true false = 0 := by decide
  rw [hR, W5_ttttftftft hA hcard] at h
  linarith

theorem W5_tfttftfftt (hA : IsTarget A) (hcard : Fintype.card V = 99) :
    W5 A true false true true false true false false true true = 0 := by
  have h := flip2 hA hcard true true true false true false false true true
  have hR : R5 true false true false true true false true true = 0 := by decide
  rw [hR, W5_ttttftfftt hA hcard] at h
  linarith

theorem W5_tfttfftttf (hA : IsTarget A) (hcard : Fintype.card V = 99) :
    W5 A true false true true false false true true true false = 16632 := by
  have h := flip2 hA hcard true true true false false true true true false
  have hR : R5 false true true false false true true true true = 16632 := by decide
  rw [hR, W5_ttttfftttf hA hcard] at h
  linarith

theorem W5_tfttffttft (hA : IsTarget A) (hcard : Fintype.card V = 99) :
    W5 A true false true true false false true true false true = 0 := by
  have h := flip2 hA hcard true true true false false true true false true
  have hR : R5 false true true false true true true true false = 0 := by decide
  rw [hR, W5_ttttffttft hA hcard] at h
  linarith

theorem W5_tfttfftftt (hA : IsTarget A) (hcard : Fintype.card V = 99) :
    W5 A true false true true false false true false true true = 0 := by
  have h := flip2 hA hcard true true true false false true false true true
  have hR : R5 false true true false true true false true true = 0 := by decide
  rw [hR, W5_ttttfftftt hA hcard] at h
  linarith

theorem W5_tfttfffttt (hA : IsTarget A) (hcard : Fintype.card V = 99) :
    W5 A true false true true false false false true true true = 0 := by
  have h := flip2 hA hcard true true true false false false true true true
  have hR : R5 false false true false true true true true true = 0 := by decide
  rw [hR, W5_ttttfffttt hA hcard] at h
  linarith

theorem W5_tftfttttff (hA : IsTarget A) (hcard : Fintype.card V = 99) :
    W5 A true false true false true true true true false false = 0 := by
  have h := flip2 hA hcard true true false true true true true false false
  have hR : R5 true true true true false true true false false = 0 := by decide
  rw [hR, W5_tttfttttff hA hcard] at h
  linarith

theorem W5_tftftttftf (hA : IsTarget A) (hcard : Fintype.card V = 99) :
    W5 A true false true false true true true false true false = 16632 := by
  have h := flip2 hA hcard true true false true true true false true false
  have hR : R5 true true true true false true false false true = 16632 := by decide
  rw [hR, W5_tttftttftf hA hcard] at h
  linarith

theorem W5_tftftttfft (hA : IsTarget A) (hcard : Fintype.card V = 99) :
    W5 A true false true false true true true false false true = 0 := by
  have h := flip2 hA hcard true true false true true true false false true
  have hR : R5 true true true true true true false false false = 0 := by decide
  rw [hR, W5_tttftttfft hA hcard] at h
  linarith

theorem W5_tftfttfttf (hA : IsTarget A) (hcard : Fintype.card V = 99) :
    W5 A true false true false true true false true true false = 0 := by
  have h := flip2 hA hcard true true false true true false true true false
  have hR : R5 true false true true false true true false true = 0 := by decide
  rw [hR, W5_tttfttfttf hA hcard] at h
  linarith

theorem W5_tftfttftft (hA : IsTarget A) (hcard : Fintype.card V = 99) :
    W5 A true false true false true true false true false true = 0 := by
  have h := flip2 hA hcard true true false true true false true false true
  have hR : R5 true false true true true true true false false = 0 := by decide
  rw [hR, W5_tttfttftft hA hcard] at h
  linarith

theorem W5_tftfttfftt (hA : IsTarget A) (hcard : Fintype.card V = 99) :
    W5 A true false true false true true false false true true = 16632 := by
  have h := flip2 hA hcard true true false true true false false true true
  have hR : R5 true false true true true true false false true = 16632 := by decide
  rw [hR, W5_tttfttfftt hA hcard] at h
  linarith

theorem W5_tftftftttf (hA : IsTarget A) (hcard : Fintype.card V = 99) :
    W5 A true false true false true false true true true false = 16632 := by
  have h := flip2 hA hcard true true false true false true true true false
  have hR : R5 false true true true false true true false true = 16632 := by decide
  rw [hR, W5_tttftftttf hA hcard] at h
  linarith

theorem W5_tftftfttft (hA : IsTarget A) (hcard : Fintype.card V = 99) :
    W5 A true false true false true false true true false true = 0 := by
  have h := flip2 hA hcard true true false true false true true false true
  have hR : R5 false true true true true true true false false = 0 := by decide
  rw [hR, W5_tttftfttft hA hcard] at h
  linarith

theorem W5_tftftftftt (hA : IsTarget A) (hcard : Fintype.card V = 99) :
    W5 A true false true false true false true false true true = 16632 := by
  have h := flip2 hA hcard true true false true false true false true true
  have hR : R5 false true true true true true false false true = 16632 := by decide
  rw [hR, W5_tttftftftt hA hcard] at h
  linarith

theorem W5_tftftffttt (hA : IsTarget A) (hcard : Fintype.card V = 99) :
    W5 A true false true false true false false true true true = 16632 := by
  have h := flip2 hA hcard true true false true false false true true true
  have hR : R5 false false true true true true true false true = 16632 := by decide
  rw [hR, W5_tttftffttt hA hcard] at h
  linarith

theorem W5_tftffttttf (hA : IsTarget A) (hcard : Fintype.card V = 99) :
    W5 A true false true false false true true true true false = 16632 := by
  have h := flip2 hA hcard true true false false true true true true false
  have hR : R5 true true true false false true true false true = 16632 := by decide
  rw [hR, W5_tttffttttf hA hcard] at h
  linarith

theorem W5_tftfftttft (hA : IsTarget A) (hcard : Fintype.card V = 99) :
    W5 A true false true false false true true true false true = 0 := by
  have h := flip2 hA hcard true true false false true true true false true
  have hR : R5 true true true false true true true false false = 0 := by decide
  rw [hR, W5_tttfftttft hA hcard] at h
  linarith

theorem W5_tftffttftt (hA : IsTarget A) (hcard : Fintype.card V = 99) :
    W5 A true false true false false true true false true true = 0 := by
  have h := flip2 hA hcard true true false false true true false true true
  have hR : R5 true true true false true true false false true = 0 := by decide
  rw [hR, W5_tttffttftt hA hcard] at h
  linarith

theorem W5_tftfftfttt (hA : IsTarget A) (hcard : Fintype.card V = 99) :
    W5 A true false true false false true false true true true = 16632 := by
  have h := flip2 hA hcard true true false false true false true true true
  have hR : R5 true false true false true true true false true = 16632 := by decide
  rw [hR, W5_tttfftfttt hA hcard] at h
  linarith

theorem W5_tftffftttt (hA : IsTarget A) (hcard : Fintype.card V = 99) :
    W5 A true false true false false false true true true true = 16632 := by
  have h := flip2 hA hcard true true false false false true true true true
  have hR : R5 false true true false true true true false true = 16632 := by decide
  rw [hR, W5_tttffftttt hA hcard] at h
  linarith

theorem W5_tfftttttff (hA : IsTarget A) (hcard : Fintype.card V = 99) :
    W5 A true false false true true true true true false false = 16632 := by
  have h := flip2 hA hcard true false true true true true true false false
  have hR : R5 true true true true false false true true false = 16632 := by decide
  rw [hR, W5_ttftttttff hA hcard] at h
  linarith

theorem W5_tffttttftf (hA : IsTarget A) (hcard : Fintype.card V = 99) :
    W5 A true false false true true true true false true false = 0 := by
  have h := flip2 hA hcard true false true true true true false true false
  have hR : R5 true true true true false false false true true = 0 := by decide
  rw [hR, W5_ttfttttftf hA hcard] at h
  linarith

theorem W5_tffttttfft (hA : IsTarget A) (hcard : Fintype.card V = 99) :
    W5 A true false false true true true true false false true = 0 := by
  have h := flip2 hA hcard true false true true true true false false true
  have hR : R5 true true true true true false false true false = 0 := by decide
  rw [hR, W5_ttfttttfft hA hcard] at h
  linarith

theorem W5_tfftttfttf (hA : IsTarget A) (hcard : Fintype.card V = 99) :
    W5 A true false false true true true false true true false = 16632 := by
  have h := flip2 hA hcard true false true true true false true true false
  have hR : R5 true false true true false false true true true = 16632 := by decide
  rw [hR, W5_ttftttfttf hA hcard] at h
  linarith

theorem W5_tfftttftft (hA : IsTarget A) (hcard : Fintype.card V = 99) :
    W5 A true false false true true true false true false true = 16632 := by
  have h := flip2 hA hcard true false true true true false true false true
  have hR : R5 true false true true true false true true false = 16632 := by decide
  rw [hR, W5_ttftttftft hA hcard] at h
  linarith

theorem W5_tfftttfftt (hA : IsTarget A) (hcard : Fintype.card V = 99) :
    W5 A true false false true true true false false true true = 0 := by
  have h := flip2 hA hcard true false true true true false false true true
  have hR : R5 true false true true true false false true true = 0 := by decide
  rw [hR, W5_ttftttfftt hA hcard] at h
  linarith

theorem W5_tffttftttf (hA : IsTarget A) (hcard : Fintype.card V = 99) :
    W5 A true false false true true false true true true false = 0 := by
  have h := flip2 hA hcard true false true true false true true true false
  have hR : R5 false true true true false false true true true = 0 := by decide
  rw [hR, W5_ttfttftttf hA hcard] at h
  linarith

theorem W5_tffttfttft (hA : IsTarget A) (hcard : Fintype.card V = 99) :
    W5 A true false false true true false true true false true = 16632 := by
  have h := flip2 hA hcard true false true true false true true false true
  have hR : R5 false true true true true false true true false = 16632 := by decide
  rw [hR, W5_ttfttfttft hA hcard] at h
  linarith

theorem W5_tffttftftt (hA : IsTarget A) (hcard : Fintype.card V = 99) :
    W5 A true false false true true false true false true true = 0 := by
  have h := flip2 hA hcard true false true true false true false true true
  have hR : R5 false true true true true false false true true = 0 := by decide
  rw [hR, W5_ttfttftftt hA hcard] at h
  linarith

theorem W5_tffttffttt (hA : IsTarget A) (hcard : Fintype.card V = 99) :
    W5 A true false false true true false false true true true = 16632 := by
  have h := flip2 hA hcard true false true true false false true true true
  have hR : R5 false false true true true false true true true = 16632 := by decide
  rw [hR, W5_ttfttffttt hA hcard] at h
  linarith

theorem W5_tfftfttttf (hA : IsTarget A) (hcard : Fintype.card V = 99) :
    W5 A true false false true false true true true true false = 16632 := by
  have h := flip2 hA hcard true false true false true true true true false
  have hR : R5 true true true false false false true true true = 16632 := by decide
  rw [hR, W5_ttftfttttf hA hcard] at h
  linarith

theorem W5_tfftftttft (hA : IsTarget A) (hcard : Fintype.card V = 99) :
    W5 A true false false true false true true true false true = 0 := by
  have h := flip2 hA hcard true false true false true true true false true
  have hR : R5 true true true false true false true true false = 0 := by decide
  rw [hR, W5_ttftftttft hA hcard] at h
  linarith

theorem W5_tfftfttftt (hA : IsTarget A) (hcard : Fintype.card V = 99) :
    W5 A true false false true false true true false true true = 0 := by
  have h := flip2 hA hcard true false true false true true false true true
  have hR : R5 true true true false true false false true true = 0 := by decide
  rw [hR, W5_ttftfttftt hA hcard] at h
  linarith

theorem W5_tfftftfttt (hA : IsTarget A) (hcard : Fintype.card V = 99) :
    W5 A true false false true false true false true true true = 16632 := by
  have h := flip2 hA hcard true false true false true false true true true
  have hR : R5 true false true false true false true true true = 16632 := by decide
  rw [hR, W5_ttftftfttt hA hcard] at h
  linarith

theorem W5_tfftfftttt (hA : IsTarget A) (hcard : Fintype.card V = 99) :
    W5 A true false false true false false true true true true = 16632 := by
  have h := flip2 hA hcard true false true false false true true true true
  have hR : R5 false true true false true false true true true = 16632 := by decide
  rw [hR, W5_ttftfftttt hA hcard] at h
  linarith

theorem W5_tffftttttf (hA : IsTarget A) (hcard : Fintype.card V = 99) :
    W5 A true false false false true true true true true false = 0 := by
  have h := flip2 hA hcard true false false true true true true true false
  have hR : R5 true true true true false false true false true = 0 := by decide
  rw [hR, W5_ttfftttttf hA hcard] at h
  linarith

theorem W5_tfffttttft (hA : IsTarget A) (hcard : Fintype.card V = 99) :
    W5 A true false false false true true true true false true = 0 := by
  have h := flip2 hA hcard true false false true true true true false true
  have hR : R5 true true true true true false true false false = 0 := by decide
  rw [hR, W5_ttffttttft hA hcard] at h
  linarith

theorem W5_tffftttftt (hA : IsTarget A) (hcard : Fintype.card V = 99) :
    W5 A true false false false true true true false true true = 0 := by
  have h := flip2 hA hcard true false false true true true false true true
  have hR : R5 true true true true true false false false true = 0 := by decide
  rw [hR, W5_ttfftttftt hA hcard] at h
  linarith

theorem W5_tfffttfttt (hA : IsTarget A) (hcard : Fintype.card V = 99) :
    W5 A true false false false true true false true true true = 0 := by
  have h := flip2 hA hcard true false false true true false true true true
  have hR : R5 true false true true true false true false true = 0 := by decide
  rw [hR, W5_ttffttfttt hA hcard] at h
  linarith

theorem W5_tffftftttt (hA : IsTarget A) (hcard : Fintype.card V = 99) :
    W5 A true false false false true false true true true true = 0 := by
  have h := flip2 hA hcard true false false true false true true true true
  have hR : R5 false true true true true false true false true = 0 := by decide
  rw [hR, W5_ttfftftttt hA hcard] at h
  linarith

theorem W5_tffffttttt (hA : IsTarget A) (hcard : Fintype.card V = 99) :
    W5 A true false false false false true true true true true = 0 := by
  have h := flip2 hA hcard true false false false true true true true true
  have hR : R5 true true true false true false true false true = 0 := by decide
  rw [hR, W5_ttfffttttt hA hcard] at h
  linarith

theorem W5_fttttttfff (hA : IsTarget A) (hcard : Fintype.card V = 99) :
    W5 A false true true true true true true false false false = 0 := by
  have h := flip1 hA hcard true true true true true true false false false
  have hR : R5 false false true true false true true true true = 0 := by decide
  rw [hR, W5_tttttttfff hA hcard] at h
  linarith

theorem W5_ftttttftff (hA : IsTarget A) (hcard : Fintype.card V = 99) :
    W5 A false true true true true true false true false false = 0 := by
  have h := flip1 hA hcard true true true true true false true false false
  have hR : R5 true false true true false true true true false = 0 := by decide
  rw [hR, W5_ttttttftff hA hcard] at h
  linarith

theorem W5_ftttttfftf (hA : IsTarget A) (hcard : Fintype.card V = 99) :
    W5 A false true true true true true false false true false = 16632 := by
  have h := flip1 hA hcard true true true true true false false true false
  have hR : R5 false true true true false true true true false = 16632 := by decide
  rw [hR, W5_ttttttfftf hA hcard] at h
  linarith

theorem W5_ftttttffft (hA : IsTarget A) (hcard : Fintype.card V = 99) :
    W5 A false true true true true true false false false true = 16632 := by
  have h := flip1 hA hcard true true true true true false false false true
  have hR : R5 false false true true true true true true false = 16632 := by decide
  rw [hR, W5_ttttttffft hA hcard] at h
  linarith

theorem W5_fttttfttff (hA : IsTarget A) (hcard : Fintype.card V = 99) :
    W5 A false true true true true false true true false false = 16632 := by
  have h := flip1 hA hcard true true true true false true true false false
  have hR : R5 true false true true false true false true true = 16632 := by decide
  rw [hR, W5_tttttfttff hA hcard] at h
  linarith

theorem W5_fttttftftf (hA : IsTarget A) (hcard : Fintype.card V = 99) :
    W5 A false true true true true false true false true false = 0 := by
  have h := flip1 hA hcard true true true true false true false true false
  have hR : R5 false true true true false true false true true = 0 := by decide
  rw [hR, W5_tttttftftf hA hcard] at h
  linarith

theorem W5_fttttftfft (hA : IsTarget A) (hcard : Fintype.card V = 99) :
    W5 A false true true true true false true false false true = 16632 := by
  have h := flip1 hA hcard true true true true false true false false true
  have hR : R5 false false true true true true false true true = 16632 := by decide
  rw [hR, W5_tttttftfft hA hcard] at h
  linarith

theorem W5_fttttffttf (hA : IsTarget A) (hcard : Fintype.card V = 99) :
    W5 A false true true true true false false true true false = 0 := by
  have h := flip1 hA hcard true true true true false false true true false
  have hR : R5 true true true true false true false true false = 0 := by decide
  rw [hR, W5_tttttffttf hA hcard] at h
  linarith

theorem W5_fttttfftft (hA : IsTarget A) (hcard : Fintype.card V = 99) :
    W5 A false true true true true false false true false true = 0 := by
  have h := flip1 hA hcard true true true true false false true false true
  have hR : R5 true false true true true true false true false = 0 := by decide
  rw [hR, W5_tttttfftft hA hcard] at h
  linarith

theorem W5_fttttffftt (hA : IsTarget A) (hcard : Fintype.card V = 99) :
    W5 A false true true true true false false false true true = 0 := by
  have h := flip1 hA hcard true true true true false false false true true
  have hR : R5 false true true true true true false true false = 0 := by decide
  rw [hR, W5_tttttffftt hA hcard] at h
  linarith

theorem W5_ftttftttff (hA : IsTarget A) (hcard : Fintype.card V = 99) :
    W5 A false true true true false true true true false false = 16632 := by
  have h := flip1 hA hcard true true true false true true true false false
  have hR : R5 true false true false false true true true true = 16632 := by decide
  rw [hR, W5_ttttftttff hA hcard] at h
  linarith

theorem W5_ftttfttftf (hA : IsTarget A) (hcard : Fintype.card V = 99) :
    W5 A false true true true false true true false true false = 16632 := by
  have h := flip1 hA hcard true true true false true true false true false
  have hR : R5 false true true false false true true true true = 16632 := by decide
  rw [hR, W5_ttttfttftf hA hcard] at h
  linarith

theorem W5_ftttfttfft (hA : IsTarget A) (hcard : Fintype.card V = 99) :
    W5 A false true true true false true true false false true = 0 := by
  have h := flip1 hA hcard true true true false true true false false true
  have hR : R5 false false true false true true true true true = 0 := by decide
  rw [hR, W5_ttttfttfft hA hcard] at h
  linarith

theorem W5_ftttftfttf (hA : IsTarget A) (hcard : Fintype.card V = 99) :
    W5 A false true true true false true false true true false = 0 := by
  have h := flip1 hA hcard true true true false true false true true false
  have hR : R5 true true true false false true true true false = 0 := by decide
  rw [hR, W5_ttttftfttf hA hcard] at h
  linarith

theorem W5_ftttftftft (hA : IsTarget A) (hcard : Fintype.card V = 99) :
    W5 A false true true true false true false true false true = 0 := by
  have h := flip1 hA hcard true true true false true false true false true
  have hR : R5 true false true false true true true true false = 0 := by decide
  rw [hR, W5_ttttftftft hA hcard] at h
  linarith

theorem W5_ftttftfftt (hA : IsTarget A) (hcard : Fintype.card V = 99) :
    W5 A false true true true false true false false true true = 0 := by
  have h := flip1 hA hcard true true true false true false false true true
  have hR : R5 false true true false true true true true false = 0 := by decide
  rw [hR, W5_ttttftfftt hA hcard] at h
  linarith

theorem W5_ftttfftttf (hA : IsTarget A) (hcard : Fintype.card V = 99) :
    W5 A false true true true false false true true true false = 0 := by
  have h := flip1 hA hcard true true true false false true true true false
  have hR : R5 true true true false false true false true true = 0 := by decide
  rw [hR, W5_ttttfftttf hA hcard] at h
  linarith

theorem W5_ftttffttft (hA : IsTarget A) (hcard : Fintype.card V = 99) :
    W5 A false true true true false false true true false true = 0 := by
  have h := flip1 hA hcard true true true false false true true false true
  have hR : R5 true false true false true true false true true = 0 := by decide
  rw [hR, W5_ttttffttft hA hcard] at h
  linarith

theorem W5_ftttfftftt (hA : IsTarget A) (hcard : Fintype.card V = 99) :
    W5 A false true true true false false true false true true = 0 := by
  have h := flip1 hA hcard true true true false false true false true true
  have hR : R5 false true true false true true false true true = 0 := by decide
  rw [hR, W5_ttttfftftt hA hcard] at h
  linarith

theorem W5_ftttfffttt (hA : IsTarget A) (hcard : Fintype.card V = 99) :
    W5 A false true true true false false false true true true = 0 := by
  have h := flip1 hA hcard true true true false false false true true true
  have hR : R5 true true true false true true false true false = 0 := by decide
  rw [hR, W5_ttttfffttt hA hcard] at h
  linarith

theorem W5_fttfttttff (hA : IsTarget A) (hcard : Fintype.card V = 99) :
    W5 A false true true false true true true true false false = 0 := by
  have h := flip1 hA hcard true true false true true true true false false
  have hR : R5 true false true true false true true false true = 0 := by decide
  rw [hR, W5_tttfttttff hA hcard] at h
  linarith

theorem W5_fttftttftf (hA : IsTarget A) (hcard : Fintype.card V = 99) :
    W5 A false true true false true true true false true false = 16632 := by
  have h := flip1 hA hcard true true false true true true false true false
  have hR : R5 false true true true false true true false true = 16632 := by decide
  rw [hR, W5_tttftttftf hA hcard] at h
  linarith

theorem W5_fttftttfft (hA : IsTarget A) (hcard : Fintype.card V = 99) :
    W5 A false true true false true true true false false true = 16632 := by
  have h := flip1 hA hcard true true false true true true false false true
  have hR : R5 false false true true true true true false true = 16632 := by decide
  rw [hR, W5_tttftttfft hA hcard] at h
  linarith

theorem W5_fttfttfttf (hA : IsTarget A) (hcard : Fintype.card V = 99) :
    W5 A false true true false true true false true true false = 0 := by
  have h := flip1 hA hcard true true false true true false true true false
  have hR : R5 true true true true false true true false false = 0 := by decide
  rw [hR, W5_tttfttfttf hA hcard] at h
  linarith

theorem W5_fttfttftft (hA : IsTarget A) (hcard : Fintype.card V = 99) :
    W5 A false true true false true true false true false true = 0 := by
  have h := flip1 hA hcard true true false true true false true false true
  have hR : R5 true false true true true true true false false = 0 := by decide
  rw [hR, W5_tttfttftft hA hcard] at h
  linarith

theorem W5_fttfttfftt (hA : IsTarget A) (hcard : Fintype.card V = 99) :
    W5 A false true true false true true false false true true = 0 := by
  have h := flip1 hA hcard true true false true true false false true true
  have hR : R5 false true true true true true true false false = 0 := by decide
  rw [hR, W5_tttfttfftt hA hcard] at h
  linarith

theorem W5_fttftftttf (hA : IsTarget A) (hcard : Fintype.card V = 99) :
    W5 A false true true false true false true true true false = 16632 := by
  have h := flip1 hA hcard true true false true false true true true false
  have hR : R5 true true true true false true false false true = 16632 := by decide
  rw [hR, W5_tttftftttf hA hcard] at h
  linarith

theorem W5_fttftfttft (hA : IsTarget A) (hcard : Fintype.card V = 99) :
    W5 A false true true false true false true true false true = 16632 := by
  have h := flip1 hA hcard true true false true false true true false true
  have hR : R5 true false true true true true false false true = 16632 := by decide
  rw [hR, W5_tttftfttft hA hcard] at h
  linarith

theorem W5_fttftftftt (hA : IsTarget A) (hcard : Fintype.card V = 99) :
    W5 A false true true false true false true false true true = 16632 := by
  have h := flip1 hA hcard true true false true false true false true true
  have hR : R5 false true true true true true false false true = 16632 := by decide
  rw [hR, W5_tttftftftt hA hcard] at h
  linarith

theorem W5_fttftffttt (hA : IsTarget A) (hcard : Fintype.card V = 99) :
    W5 A false true true false true false false true true true = 0 := by
  have h := flip1 hA hcard true true false true false false true true true
  have hR : R5 true true true true true true false false false = 0 := by decide
  rw [hR, W5_tttftffttt hA hcard] at h
  linarith

theorem W5_fttffttttf (hA : IsTarget A) (hcard : Fintype.card V = 99) :
    W5 A false true true false false true true true true false = 16632 := by
  have h := flip1 hA hcard true true false false true true true true false
  have hR : R5 true true true false false true true false true = 16632 := by decide
  rw [hR, W5_tttffttttf hA hcard] at h
  linarith

theorem W5_fttfftttft (hA : IsTarget A) (hcard : Fintype.card V = 99) :
    W5 A false true true false false true true true false true = 16632 := by
  have h := flip1 hA hcard true true false false true true true false true
  have hR : R5 true false true false true true true false true = 16632 := by decide
  rw [hR, W5_tttfftttft hA hcard] at h
  linarith

theorem W5_fttffttftt (hA : IsTarget A) (hcard : Fintype.card V = 99) :
    W5 A false true true false false true true false true true = 16632 := by
  have h := flip1 hA hcard true true false false true true false true true
  have hR : R5 false true true false true true true false true = 16632 := by decide
  rw [hR, W5_tttffttftt hA hcard] at h
  linarith

theorem W5_fttfftfttt (hA : IsTarget A) (hcard : Fintype.card V = 99) :
    W5 A false true true false false true false true true true = 0 := by
  have h := flip1 hA hcard true true false false true false true true true
  have hR : R5 true true true false true true true false false = 0 := by decide
  rw [hR, W5_tttfftfttt hA hcard] at h
  linarith

theorem W5_fttffftttt (hA : IsTarget A) (hcard : Fintype.card V = 99) :
    W5 A false true true false false false true true true true = 0 := by
  have h := flip1 hA hcard true true false false false true true true true
  have hR : R5 true true true false true true false false true = 0 := by decide
  rw [hR, W5_tttffftttt hA hcard] at h
  linarith

theorem W5_ftftttttff (hA : IsTarget A) (hcard : Fintype.card V = 99) :
    W5 A false true false true true true true true false false = 16632 := by
  have h := flip1 hA hcard true false true true true true true false false
  have hR : R5 true false true true false false true true true = 16632 := by decide
  rw [hR, W5_ttftttttff hA hcard] at h
  linarith

theorem W5_ftfttttftf (hA : IsTarget A) (hcard : Fintype.card V = 99) :
    W5 A false true false true true true true false true false = 0 := by
  have h := flip1 hA hcard true false true true true true false true false
  have hR : R5 false true true true false false true true true = 0 := by decide
  rw [hR, W5_ttfttttftf hA hcard] at h
  linarith

theorem W5_ftfttttfft (hA : IsTarget A) (hcard : Fintype.card V = 99) :
    W5 A false true false true true true true false false true = 16632 := by
  have h := flip1 hA hcard true false true true true true false false true
  have hR : R5 false false true true true false true true true = 16632 := by decide
  rw [hR, W5_ttfttttfft hA hcard] at h
  linarith

theorem W5_ftftttfttf (hA : IsTarget A) (hcard : Fintype.card V = 99) :
    W5 A false true false true true true false true true false = 16632 := by
  have h := flip1 hA hcard true false true true true false true true false
  have hR : R5 true true true true false false true true false = 16632 := by decide
  rw [hR, W5_ttftttfttf hA hcard] at h
  linarith

theorem W5_ftftttftft (hA : IsTarget A) (hcard : Fintype.card V = 99) :
    W5 A false true false true true true false true false true = 16632 := by
  have h := flip1 hA hcard true false true true true false true false true
  have hR : R5 true false true true true false true true false = 16632 := by decide
  rw [hR, W5_ttftttftft hA hcard] at h
  linarith

theorem W5_ftftttfftt (hA : IsTarget A) (hcard : Fintype.card V = 99) :
    W5 A false true false true true true false false true true = 16632 := by
  have h := flip1 hA hcard true false true true true false false true true
  have hR : R5 false true true true true false true true false = 16632 := by decide
  rw [hR, W5_ttftttfftt hA hcard] at h
  linarith

theorem W5_ftfttftttf (hA : IsTarget A) (hcard : Fintype.card V = 99) :
    W5 A false true false true true false true true true false = 0 := by
  have h := flip1 hA hcard true false true true false true true true false
  have hR : R5 true true true true false false false true true = 0 := by decide
  rw [hR, W5_ttfttftttf hA hcard] at h
  linarith

theorem W5_ftfttfttft (hA : IsTarget A) (hcard : Fintype.card V = 99) :
    W5 A false true false true true false true true false true = 0 := by
  have h := flip1 hA hcard true false true true false true true false true
  have hR : R5 true false true true true false false true true = 0 := by decide
  rw [hR, W5_ttfttfttft hA hcard] at h
  linarith

theorem W5_ftfttftftt (hA : IsTarget A) (hcard : Fintype.card V = 99) :
    W5 A false true false true true false true false true true = 0 := by
  have h := flip1 hA hcard true false true true false true false true true
  have hR : R5 false true true true true false false true true = 0 := by decide
  rw [hR, W5_ttfttftftt hA hcard] at h
  linarith

theorem W5_ftfttffttt (hA : IsTarget A) (hcard : Fintype.card V = 99) :
    W5 A false true false true true false false true true true = 0 := by
  have h := flip1 hA hcard true false true true false false true true true
  have hR : R5 true true true true true false false true false = 0 := by decide
  rw [hR, W5_ttfttffttt hA hcard] at h
  linarith

theorem W5_ftftfttttf (hA : IsTarget A) (hcard : Fintype.card V = 99) :
    W5 A false true false true false true true true true false = 16632 := by
  have h := flip1 hA hcard true false true false true true true true false
  have hR : R5 true true true false false false true true true = 16632 := by decide
  rw [hR, W5_ttftfttttf hA hcard] at h
  linarith

theorem W5_ftftftttft (hA : IsTarget A) (hcard : Fintype.card V = 99) :
    W5 A false true false true false true true true false true = 16632 := by
  have h := flip1 hA hcard true false true false true true true false true
  have hR : R5 true false true false true false true true true = 16632 := by decide
  rw [hR, W5_ttftftttft hA hcard] at h
  linarith

theorem W5_ftftfttftt (hA : IsTarget A) (hcard : Fintype.card V = 99) :
    W5 A false true false true false true true false true true = 16632 := by
  have h := flip1 hA hcard true false true false true true false true true
  have hR : R5 false true true false true false true true true = 16632 := by decide
  rw [hR, W5_ttftfttftt hA hcard] at h
  linarith

theorem W5_ftftftfttt (hA : IsTarget A) (hcard : Fintype.card V = 99) :
    W5 A false true false true false true false true true true = 0 := by
  have h := flip1 hA hcard true false true false true false true true true
  have hR : R5 true true true false true false true true false = 0 := by decide
  rw [hR, W5_ttftftfttt hA hcard] at h
  linarith

theorem W5_ftftfftttt (hA : IsTarget A) (hcard : Fintype.card V = 99) :
    W5 A false true false true false false true true true true = 0 := by
  have h := flip1 hA hcard true false true false false true true true true
  have hR : R5 true true true false true false false true true = 0 := by decide
  rw [hR, W5_ttftfftttt hA hcard] at h
  linarith

theorem W5_ftfftttttf (hA : IsTarget A) (hcard : Fintype.card V = 99) :
    W5 A false true false false true true true true true false = 0 := by
  have h := flip1 hA hcard true false false true true true true true false
  have hR : R5 true true true true false false true false true = 0 := by decide
  rw [hR, W5_ttfftttttf hA hcard] at h
  linarith

theorem W5_ftffttttft (hA : IsTarget A) (hcard : Fintype.card V = 99) :
    W5 A false true false false true true true true false true = 0 := by
  have h := flip1 hA hcard true false false true true true true false true
  have hR : R5 true false true true true false true false true = 0 := by decide
  rw [hR, W5_ttffttttft hA hcard] at h
  linarith

theorem W5_ftfftttftt (hA : IsTarget A) (hcard : Fintype.card V = 99) :
    W5 A false true false false true true true false true true = 0 := by
  have h := flip1 hA hcard true false false true true true false true true
  have hR : R5 false true true true true false true false true = 0 := by decide
  rw [hR, W5_ttfftttftt hA hcard] at h
  linarith

theorem W5_ftffttfttt (hA : IsTarget A) (hcard : Fintype.card V = 99) :
    W5 A false true false false true true false true true true = 0 := by
  have h := flip1 hA hcard true false false true true false true true true
  have hR : R5 true true true true true false true false false = 0 := by decide
  rw [hR, W5_ttffttfttt hA hcard] at h
  linarith

theorem W5_ftfftftttt (hA : IsTarget A) (hcard : Fintype.card V = 99) :
    W5 A false true false false true false true true true true = 0 := by
  have h := flip1 hA hcard true false false true false true true true true
  have hR : R5 true true true true true false false false true = 0 := by decide
  rw [hR, W5_ttfftftttt hA hcard] at h
  linarith

theorem W5_ftfffttttt (hA : IsTarget A) (hcard : Fintype.card V = 99) :
    W5 A false true false false false true true true true true = 0 := by
  have h := flip1 hA hcard true false false false true true true true true
  have hR : R5 true true true false true false true false true = 0 := by decide
  rw [hR, W5_ttfffttttt hA hcard] at h
  linarith

theorem W5_ffttttttff (hA : IsTarget A) (hcard : Fintype.card V = 99) :
    W5 A false false true true true true true true false false = 16632 := by
  have h := flip1 hA hcard false true true true true true true false false
  have hR : R5 true false false true false true true true true = 16632 := by decide
  rw [hR, W5_tfttttttff hA hcard] at h
  linarith

theorem W5_fftttttftf (hA : IsTarget A) (hcard : Fintype.card V = 99) :
    W5 A false false true true true true true false true false = 16632 := by
  have h := flip1 hA hcard false true true true true true false true false
  have hR : R5 false true false true false true true true true = 16632 := by decide
  rw [hR, W5_tftttttftf hA hcard] at h
  linarith

theorem W5_fftttttfft (hA : IsTarget A) (hcard : Fintype.card V = 99) :
    W5 A false false true true true true true false false true = 0 := by
  have h := flip1 hA hcard false true true true true true false false true
  have hR : R5 false false false true true true true true true = 0 := by decide
  rw [hR, W5_tftttttfft hA hcard] at h
  linarith

theorem W5_ffttttfttf (hA : IsTarget A) (hcard : Fintype.card V = 99) :
    W5 A false false true true true true false true true false = 16632 := by
  have h := flip1 hA hcard false true true true true false true true false
  have hR : R5 true true false true false true true true false = 16632 := by decide
  rw [hR, W5_tfttttfttf hA hcard] at h
  linarith

theorem W5_ffttttftft (hA : IsTarget A) (hcard : Fintype.card V = 99) :
    W5 A false false true true true true false true false true = 16632 := by
  have h := flip1 hA hcard false true true true true false true false true
  have hR : R5 true false false true true true true true false = 16632 := by decide
  rw [hR, W5_tfttttftft hA hcard] at h
  linarith

theorem W5_ffttttfftt (hA : IsTarget A) (hcard : Fintype.card V = 99) :
    W5 A false false true true true true false false true true = 16632 := by
  have h := flip1 hA hcard false true true true true false false true true
  have hR : R5 false true false true true true true true false = 16632 := by decide
  rw [hR, W5_tfttttfftt hA hcard] at h
  linarith

theorem W5_fftttftttf (hA : IsTarget A) (hcard : Fintype.card V = 99) :
    W5 A false false true true true false true true true false = 16632 := by
  have h := flip1 hA hcard false true true true false true true true false
  have hR : R5 true true false true false true false true true = 16632 := by decide
  rw [hR, W5_tftttftttf hA hcard] at h
  linarith

theorem W5_fftttfttft (hA : IsTarget A) (hcard : Fintype.card V = 99) :
    W5 A false false true true true false true true false true = 16632 := by
  have h := flip1 hA hcard false true true true false true true false true
  have hR : R5 true false false true true true false true true = 16632 := by decide
  rw [hR, W5_tftttfttft hA hcard] at h
  linarith

theorem W5_fftttftftt (hA : IsTarget A) (hcard : Fintype.card V = 99) :
    W5 A false false true true true false true false true true = 16632 := by
  have h := flip1 hA hcard false true true true false true false true true
  have hR : R5 false true false true true true false true true = 16632 := by decide
  rw [hR, W5_tftttftftt hA hcard] at h
  linarith

theorem W5_fftttffttt (hA : IsTarget A) (hcard : Fintype.card V = 99) :
    W5 A false false true true true false false true true true = 0 := by
  have h := flip1 hA hcard false true true true false false true true true
  have hR : R5 true true false true true true false true false = 0 := by decide
  rw [hR, W5_tftttffttt hA hcard] at h
  linarith

theorem W5_ffttfttttf (hA : IsTarget A) (hcard : Fintype.card V = 99) :
    W5 A false false true true false true true true true false = 0 := by
  have h := flip1 hA hcard false true true false true true true true false
  have hR : R5 true true false false false true true true true = 0 := by decide
  rw [hR, W5_tfttfttttf hA hcard] at h
  linarith

theorem W5_ffttftttft (hA : IsTarget A) (hcard : Fintype.card V = 99) :
    W5 A false false true true false true true true false true = 0 := by
  have h := flip1 hA hcard false true true false true true true false true
  have hR : R5 true false false false true true true true true = 0 := by decide
  rw [hR, W5_tfttftttft hA hcard] at h
  linarith

theorem W5_ffttfttftt (hA : IsTarget A) (hcard : Fintype.card V = 99) :
    W5 A false false true true false true true false true true = 0 := by
  have h := flip1 hA hcard false true true false true true false true true
  have hR : R5 false true false false true true true true true = 0 := by decide
  rw [hR, W5_tfttfttftt hA hcard] at h
  linarith

theorem W5_ffttftfttt (hA : IsTarget A) (hcard : Fintype.card V = 99) :
    W5 A false false true true false true false true true true = 0 := by
  have h := flip1 hA hcard false true true false true false true true true
  have hR : R5 true true false false true true true true false = 0 := by decide
  rw [hR, W5_tfttftfttt hA hcard] at h
  linarith

theorem W5_ffttfftttt (hA : IsTarget A) (hcard : Fintype.card V = 99) :
    W5 A false false true true false false true true true true = 0 := by
  have h := flip1 hA hcard false true true false false true true true true
  have hR : R5 true true false false true true false true true = 0 := by decide
  rw [hR, W5_tfttfftttt hA hcard] at h
  linarith

theorem W5_fftftttttf (hA : IsTarget A) (hcard : Fintype.card V = 99) :
    W5 A false false true false true true true true true false = 0 := by
  have h := flip1 hA hcard false true false true true true true true false
  have hR : R5 true true false true false true true false true = 0 := by decide
  rw [hR, W5_tftftttttf hA hcard] at h
  linarith

theorem W5_fftfttttft (hA : IsTarget A) (hcard : Fintype.card V = 99) :
    W5 A false false true false true true true true false true = 0 := by
  have h := flip1 hA hcard false true false true true true true false true
  have hR : R5 true false false true true true true false true = 0 := by decide
  rw [hR, W5_tftfttttft hA hcard] at h
  linarith

theorem W5_fftftttftt (hA : IsTarget A) (hcard : Fintype.card V = 99) :
    W5 A false false true false true true true false true true = 0 := by
  have h := flip1 hA hcard false true false true true true false true true
  have hR : R5 false true false true true true true false true = 0 := by decide
  rw [hR, W5_tftftttftt hA hcard] at h
  linarith

theorem W5_fftfttfttt (hA : IsTarget A) (hcard : Fintype.card V = 99) :
    W5 A false false true false true true false true true true = 0 := by
  have h := flip1 hA hcard false true false true true false true true true
  have hR : R5 true true false true true true true false false = 0 := by decide
  rw [hR, W5_tftfttfttt hA hcard] at h
  linarith

theorem W5_fftftftttt (hA : IsTarget A) (hcard : Fintype.card V = 99) :
    W5 A false false true false true false true true true true = 0 := by
  have h := flip1 hA hcard false true false true false true true true true
  have hR : R5 true true false true true true false false true = 0 := by decide
  rw [hR, W5_tftftftttt hA hcard] at h
  linarith

theorem W5_fftffttttt (hA : IsTarget A) (hcard : Fintype.card V = 99) :
    W5 A false false true false false true true true true true = 0 := by
  have h := flip1 hA hcard false true false false true true true true true
  have hR : R5 true true false false true true true false true = 0 := by decide
  rw [hR, W5_tftffttttt hA hcard] at h
  linarith

theorem W5_fffttttttf (hA : IsTarget A) (hcard : Fintype.card V = 99) :
    W5 A false false false true true true true true true false = 0 := by
  have h := flip1 hA hcard false false true true true true true true false
  have hR : R5 true true false true false false true true true = 0 := by decide
  rw [hR, W5_tffttttttf hA hcard] at h
  linarith

theorem W5_ffftttttft (hA : IsTarget A) (hcard : Fintype.card V = 99) :
    W5 A false false false true true true true true false true = 0 := by
  have h := flip1 hA hcard false false true true true true true false true
  have hR : R5 true false false true true false true true true = 0 := by decide
  rw [hR, W5_tfftttttft hA hcard] at h
  linarith

theorem W5_fffttttftt (hA : IsTarget A) (hcard : Fintype.card V = 99) :
    W5 A false false false true true true true false true true = 0 := by
  have h := flip1 hA hcard false false true true true true false true true
  have hR : R5 false true false true true false true true true = 0 := by decide
  rw [hR, W5_tffttttftt hA hcard] at h
  linarith

theorem W5_ffftttfttt (hA : IsTarget A) (hcard : Fintype.card V = 99) :
    W5 A false false false true true true false true true true = 0 := by
  have h := flip1 hA hcard false false true true true false true true true
  have hR : R5 true true false true true false true true false = 0 := by decide
  rw [hR, W5_tfftttfttt hA hcard] at h
  linarith

theorem W5_fffttftttt (hA : IsTarget A) (hcard : Fintype.card V = 99) :
    W5 A false false false true true false true true true true = 0 := by
  have h := flip1 hA hcard false false true true false true true true true
  have hR : R5 true true false true true false false true true = 0 := by decide
  rw [hR, W5_tffttftttt hA hcard] at h
  linarith

theorem W5_ffftfttttt (hA : IsTarget A) (hcard : Fintype.card V = 99) :
    W5 A false false false true false true true true true true = 0 := by
  have h := flip1 hA hcard false false true false true true true true true
  have hR : R5 true true false false true false true true true = 0 := by decide
  rw [hR, W5_tfftfttttt hA hcard] at h
  linarith

theorem W5_fffftttttt (hA : IsTarget A) (hcard : Fintype.card V = 99) :
    W5 A false false false false true true true true true true = 0 := by
  have h := flip1 hA hcard false false false true true true true true true
  have hR : R5 true true false true true false true false true = 0 := by decide
  rw [hR, W5_tffftttttt hA hcard] at h
  linarith

end Conway99LP.L5
