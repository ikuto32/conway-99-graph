import Mathlib
import ShortVector
import LPDefs
import LPSmall4a
import LPSmall4b
import LPSmall5a
import LPSmall5b
import LPSmall5c
import LPSmall5w2

/-!
# Layer 5 of the signed vectors: the pattern counts with 5 non-adjacent pairs

`W5_x…x` (`x = t/f` for the pairs `ab, ac, ad, ae, bc, bd, be, cd, ce, de`; `t` = adjacent) is the
number of ordered 5-tuples of pairwise distinct vertices with the given adjacency pattern.  Each
is obtained from the pattern with its first non-adjacent pair made adjacent, by one of the
identities `flip1 … flip10`.  (Generated file.)
-/

namespace Conway99LP.L5

open Conway99 Conway99LP.L4

variable {V : Type*} [Fintype V] [DecidableEq V] {A : Matrix V V ℤ}

theorem W5_tttttfffff (hA : IsTarget A) (hcard : Fintype.card V = 99) :
    W5 A true true true true true false false false false false = 166320 := by
  have h := flip6 hA hcard true true true true true false false false false
  have hR : R5 true true true true false true false false false = 166320 := by decide
  rw [hR, W5_ttttttffff hA hcard] at h
  linarith

theorem W5_ttttftffff (hA : IsTarget A) (hcard : Fintype.card V = 99) :
    W5 A true true true true false true false false false false = 166320 := by
  have h := flip5 hA hcard true true true true true false false false false
  have hR : R5 true true true true false true false false false = 166320 := by decide
  rw [hR, W5_ttttttffff hA hcard] at h
  linarith

theorem W5_ttttfftfff (hA : IsTarget A) (hcard : Fintype.card V = 99) :
    W5 A true true true true false false true false false false = 166320 := by
  have h := flip5 hA hcard true true true true false true false false false
  have hR : R5 true true true true false false false true false = 166320 := by decide
  rw [hR, W5_tttttftfff hA hcard] at h
  linarith

theorem W5_ttttffftff (hA : IsTarget A) (hcard : Fintype.card V = 99) :
    W5 A true true true true false false false true false false = 166320 := by
  have h := flip5 hA hcard true true true true false false true false false
  have hR : R5 true true true true false false true false false = 166320 := by decide
  rw [hR, W5_tttttfftff hA hcard] at h
  linarith

theorem W5_ttttfffftf (hA : IsTarget A) (hcard : Fintype.card V = 99) :
    W5 A true true true true false false false false true false = 166320 := by
  have h := flip5 hA hcard true true true true false false false true false
  have hR : R5 true true true true false false false false true = 166320 := by decide
  rw [hR, W5_tttttffftf hA hcard] at h
  linarith

theorem W5_ttttffffft (hA : IsTarget A) (hcard : Fintype.card V = 99) :
    W5 A true true true true false false false false false true = 166320 := by
  have h := flip5 hA hcard true true true true false false false false true
  have hR : R5 true true true true true false false false false = 182952 := by decide
  rw [hR, W5_tttttfffft hA hcard] at h
  linarith

theorem W5_tttfttffff (hA : IsTarget A) (hcard : Fintype.card V = 99) :
    W5 A true true true false true true false false false false = 0 := by
  have h := flip4 hA hcard true true true true true false false false false
  have hR : R5 true true true false false true false true false = 0 := by decide
  rw [hR, W5_ttttttffff hA hcard] at h
  linarith

theorem W5_tttftftfff (hA : IsTarget A) (hcard : Fintype.card V = 99) :
    W5 A true true true false true false true false false false = 182952 := by
  have h := flip4 hA hcard true true true true false true false false false
  have hR : R5 true false true true false true false true false = 182952 := by decide
  rw [hR, W5_tttttftfff hA hcard] at h
  linarith

theorem W5_tttftfftff (hA : IsTarget A) (hcard : Fintype.card V = 99) :
    W5 A true true true false true false false true false false = 0 := by
  have h := flip4 hA hcard true true true true false false true false false
  have hR : R5 true false true false true true false true false = 0 := by decide
  rw [hR, W5_tttttfftff hA hcard] at h
  linarith

theorem W5_tttftffftf (hA : IsTarget A) (hcard : Fintype.card V = 99) :
    W5 A true true true false true false false false true false = 182952 := by
  have h := flip4 hA hcard true true true true false false false true false
  have hR : R5 true false true false false true true true false = 182952 := by decide
  rw [hR, W5_tttttffftf hA hcard] at h
  linarith

theorem W5_tttftfffft (hA : IsTarget A) (hcard : Fintype.card V = 99) :
    W5 A true true true false true false false false false true = 166320 := by
  have h := flip4 hA hcard true true true true false false false false true
  have hR : R5 true false true false false true false true true = 182952 := by decide
  rw [hR, W5_tttttfffft hA hcard] at h
  linarith

theorem W5_tttffttfff (hA : IsTarget A) (hcard : Fintype.card V = 99) :
    W5 A true true true false false true true false false false = 182952 := by
  have h := flip4 hA hcard true true true false true true false false false
  have hR : R5 false true true true false true false true false = 182952 := by decide
  rw [hR, W5_ttttfttfff hA hcard] at h
  linarith

theorem W5_tttfftftff (hA : IsTarget A) (hcard : Fintype.card V = 99) :
    W5 A true true true false false true false true false false = 0 := by
  have h := flip4 hA hcard true true true false true false true false false
  have hR : R5 false true true false true true false true false = 0 := by decide
  rw [hR, W5_ttttftftff hA hcard] at h
  linarith

theorem W5_tttfftfftf (hA : IsTarget A) (hcard : Fintype.card V = 99) :
    W5 A true true true false false true false false true false = 166320 := by
  have h := flip4 hA hcard true true true false true false false true false
  have hR : R5 false true true false false true true true false = 182952 := by decide
  rw [hR, W5_ttttftfftf hA hcard] at h
  linarith

theorem W5_tttfftffft (hA : IsTarget A) (hcard : Fintype.card V = 99) :
    W5 A true true true false false true false false false true = 182952 := by
  have h := flip4 hA hcard true true true false true false false false true
  have hR : R5 false true true false false true false true true = 182952 := by decide
  rw [hR, W5_ttttftffft hA hcard] at h
  linarith

theorem W5_tttfffttff (hA : IsTarget A) (hcard : Fintype.card V = 99) :
    W5 A true true true false false false true true false false = 166320 := by
  have h := flip4 hA hcard true true true false false true true false false
  have hR : R5 false false true true true true false true false = 182952 := by decide
  rw [hR, W5_ttttffttff hA hcard] at h
  linarith

theorem W5_tttffftftf (hA : IsTarget A) (hcard : Fintype.card V = 99) :
    W5 A true true true false false false true false true false = 166320 := by
  have h := flip4 hA hcard true true true false false true false true false
  have hR : R5 false false true true false true true true false = 166320 := by decide
  rw [hR, W5_ttttfftftf hA hcard] at h
  linarith

theorem W5_tttffftfft (hA : IsTarget A) (hcard : Fintype.card V = 99) :
    W5 A true true true false false false true false false true = 166320 := by
  have h := flip4 hA hcard true true true false false true false false true
  have hR : R5 false false true true false true false true true = 166320 := by decide
  rw [hR, W5_ttttfftfft hA hcard] at h
  linarith

theorem W5_tttffffttf (hA : IsTarget A) (hcard : Fintype.card V = 99) :
    W5 A true true true false false false false true true false = 182952 := by
  have h := flip4 hA hcard true true true false false false true true false
  have hR : R5 false false true false true true true true false = 182952 := by decide
  rw [hR, W5_ttttfffttf hA hcard] at h
  linarith

theorem W5_tttfffftft (hA : IsTarget A) (hcard : Fintype.card V = 99) :
    W5 A true true true false false false false true false true = 182952 := by
  have h := flip4 hA hcard true true true false false false true false true
  have hR : R5 false false true false true true false true true = 182952 := by decide
  rw [hR, W5_ttttffftft hA hcard] at h
  linarith

theorem W5_tttffffftt (hA : IsTarget A) (hcard : Fintype.card V = 99) :
    W5 A true true true false false false false false true true = 166320 := by
  have h := flip4 hA hcard true true true false false false false true true
  have hR : R5 false false true false false true true true true = 166320 := by decide
  rw [hR, W5_ttttfffftt hA hcard] at h
  linarith

theorem W5_ttftttffff (hA : IsTarget A) (hcard : Fintype.card V = 99) :
    W5 A true true false true true true false false false false = 182952 := by
  have h := flip3 hA hcard true true true true true false false false false
  have hR : R5 true false true true false true false true false = 182952 := by decide
  rw [hR, W5_ttttttffff hA hcard] at h
  linarith

theorem W5_ttfttftfff (hA : IsTarget A) (hcard : Fintype.card V = 99) :
    W5 A true true false true true false true false false false = 0 := by
  have h := flip3 hA hcard true true true true false true false false false
  have hR : R5 true true true false false true false true false = 0 := by decide
  rw [hR, W5_tttttftfff hA hcard] at h
  linarith

theorem W5_ttfttfftff (hA : IsTarget A) (hcard : Fintype.card V = 99) :
    W5 A true true false true true false false true false false = 182952 := by
  have h := flip3 hA hcard true true true true false false true false false
  have hR : R5 true false true false false true true true false = 182952 := by decide
  rw [hR, W5_tttttfftff hA hcard] at h
  linarith

theorem W5_ttfttffftf (hA : IsTarget A) (hcard : Fintype.card V = 99) :
    W5 A true true false true true false false false true false = 0 := by
  have h := flip3 hA hcard true true true true false false false true false
  have hR : R5 true false true false true true false true false = 0 := by decide
  rw [hR, W5_tttttffftf hA hcard] at h
  linarith

theorem W5_ttfttfffft (hA : IsTarget A) (hcard : Fintype.card V = 99) :
    W5 A true true false true true false false false false true = 166320 := by
  have h := flip3 hA hcard true true true true false false false false true
  have hR : R5 true false true false false true false true true = 182952 := by decide
  rw [hR, W5_tttttfffft hA hcard] at h
  linarith

theorem W5_ttftfttfff (hA : IsTarget A) (hcard : Fintype.card V = 99) :
    W5 A true true false true false true true false false false = 182952 := by
  have h := flip3 hA hcard true true true false true true false false false
  have hR : R5 false true true true false true false true false = 182952 := by decide
  rw [hR, W5_ttttfttfff hA hcard] at h
  linarith

theorem W5_ttftftftff (hA : IsTarget A) (hcard : Fintype.card V = 99) :
    W5 A true true false true false true false true false false = 166320 := by
  have h := flip3 hA hcard true true true false true false true false false
  have hR : R5 false false true true false true true true false = 166320 := by decide
  rw [hR, W5_ttttftftff hA hcard] at h
  linarith

theorem W5_ttftftfftf (hA : IsTarget A) (hcard : Fintype.card V = 99) :
    W5 A true true false true false true false false true false = 166320 := by
  have h := flip3 hA hcard true true true false true false false true false
  have hR : R5 false false true true true true false true false = 182952 := by decide
  rw [hR, W5_ttttftfftf hA hcard] at h
  linarith

theorem W5_ttftftffft (hA : IsTarget A) (hcard : Fintype.card V = 99) :
    W5 A true true false true false true false false false true = 166320 := by
  have h := flip3 hA hcard true true true false true false false false true
  have hR : R5 false false true true false true false true true = 166320 := by decide
  rw [hR, W5_ttttftffft hA hcard] at h
  linarith

theorem W5_ttftffttff (hA : IsTarget A) (hcard : Fintype.card V = 99) :
    W5 A true true false true false false true true false false = 166320 := by
  have h := flip3 hA hcard true true true false false true true false false
  have hR : R5 false true true false false true true true false = 182952 := by decide
  rw [hR, W5_ttttffttff hA hcard] at h
  linarith

theorem W5_ttftfftftf (hA : IsTarget A) (hcard : Fintype.card V = 99) :
    W5 A true true false true false false true false true false = 0 := by
  have h := flip3 hA hcard true true true false false true false true false
  have hR : R5 false true true false true true false true false = 0 := by decide
  rw [hR, W5_ttttfftftf hA hcard] at h
  linarith

theorem W5_ttftfftfft (hA : IsTarget A) (hcard : Fintype.card V = 99) :
    W5 A true true false true false false true false false true = 182952 := by
  have h := flip3 hA hcard true true true false false true false false true
  have hR : R5 false true true false false true false true true = 182952 := by decide
  rw [hR, W5_ttttfftfft hA hcard] at h
  linarith

theorem W5_ttftfffttf (hA : IsTarget A) (hcard : Fintype.card V = 99) :
    W5 A true true false true false false false true true false = 182952 := by
  have h := flip3 hA hcard true true true false false false true true false
  have hR : R5 false false true false true true true true false = 182952 := by decide
  rw [hR, W5_ttttfffttf hA hcard] at h
  linarith

theorem W5_ttftffftft (hA : IsTarget A) (hcard : Fintype.card V = 99) :
    W5 A true true false true false false false true false true = 166320 := by
  have h := flip3 hA hcard true true true false false false true false true
  have hR : R5 false false true false false true true true true = 166320 := by decide
  rw [hR, W5_ttttffftft hA hcard] at h
  linarith

theorem W5_ttftfffftt (hA : IsTarget A) (hcard : Fintype.card V = 99) :
    W5 A true true false true false false false false true true = 182952 := by
  have h := flip3 hA hcard true true true false false false false true true
  have hR : R5 false false true false true true false true true = 182952 := by decide
  rw [hR, W5_ttttfffftt hA hcard] at h
  linarith

theorem W5_ttfftttfff (hA : IsTarget A) (hcard : Fintype.card V = 99) :
    W5 A true true false false true true true false false false = 166320 := by
  have h := flip3 hA hcard true true false true true true false false false
  have hR : R5 true true true true false true false false false = 166320 := by decide
  rw [hR, W5_tttftttfff hA hcard] at h
  linarith

theorem W5_ttffttftff (hA : IsTarget A) (hcard : Fintype.card V = 99) :
    W5 A true true false false true true false true false false = 0 := by
  have h := flip3 hA hcard true true false true true false true false false
  have hR : R5 true false true true false true true false false = 0 := by decide
  rw [hR, W5_tttfttftff hA hcard] at h
  linarith

theorem W5_ttffttfftf (hA : IsTarget A) (hcard : Fintype.card V = 99) :
    W5 A true true false false true true false false true false = 182952 := by
  have h := flip3 hA hcard true true false true true false false true false
  have hR : R5 true false true true true true false false false = 182952 := by decide
  rw [hR, W5_tttfttfftf hA hcard] at h
  linarith

theorem W5_ttffttffft (hA : IsTarget A) (hcard : Fintype.card V = 99) :
    W5 A true true false false true true false false false true = 166320 := by
  have h := flip3 hA hcard true true false true true false false false true
  have hR : R5 true false true true false true false false true = 166320 := by decide
  rw [hR, W5_tttfttffft hA hcard] at h
  linarith

theorem W5_ttfftfttff (hA : IsTarget A) (hcard : Fintype.card V = 99) :
    W5 A true true false false true false true true false false = 182952 := by
  have h := flip3 hA hcard true true false true false true true false false
  have hR : R5 true true true false false true true false false = 182952 := by decide
  rw [hR, W5_tttftfttff hA hcard] at h
  linarith

theorem W5_ttfftftftf (hA : IsTarget A) (hcard : Fintype.card V = 99) :
    W5 A true true false false true false true false true false = 0 := by
  have h := flip3 hA hcard true true false true false true false true false
  have hR : R5 true true true false true true false false false = 0 := by decide
  rw [hR, W5_tttftftftf hA hcard] at h
  linarith

theorem W5_ttfftftfft (hA : IsTarget A) (hcard : Fintype.card V = 99) :
    W5 A true true false false true false true false false true = 166320 := by
  have h := flip3 hA hcard true true false true false true false false true
  have hR : R5 true true true false false true false false true = 182952 := by decide
  rw [hR, W5_tttftftfft hA hcard] at h
  linarith

theorem W5_ttfftffttf (hA : IsTarget A) (hcard : Fintype.card V = 99) :
    W5 A true true false false true false false true true false = 166320 := by
  have h := flip3 hA hcard true true false true false false true true false
  have hR : R5 true false true false true true true false false = 166320 := by decide
  rw [hR, W5_tttftffttf hA hcard] at h
  linarith

theorem W5_ttfftfftft (hA : IsTarget A) (hcard : Fintype.card V = 99) :
    W5 A true true false false true false false true false true = 166320 := by
  have h := flip3 hA hcard true true false true false false true false true
  have hR : R5 true false true false false true true false true = 166320 := by decide
  rw [hR, W5_tttftfftft hA hcard] at h
  linarith

theorem W5_ttfftffftt (hA : IsTarget A) (hcard : Fintype.card V = 99) :
    W5 A true true false false true false false false true true = 166320 := by
  have h := flip3 hA hcard true true false true false false false true true
  have hR : R5 true false true false true true false false true = 182952 := by decide
  rw [hR, W5_tttftffftt hA hcard] at h
  linarith

theorem W5_ttffftttff (hA : IsTarget A) (hcard : Fintype.card V = 99) :
    W5 A true true false false false true true true false false = 166320 := by
  have h := flip3 hA hcard true true false false true true true false false
  have hR : R5 false true true true false true true false false = 166320 := by decide
  rw [hR, W5_tttfftttff hA hcard] at h
  linarith

theorem W5_ttfffttftf (hA : IsTarget A) (hcard : Fintype.card V = 99) :
    W5 A true true false false false true true false true false = 166320 := by
  have h := flip3 hA hcard true true false false true true false true false
  have hR : R5 false true true true true true false false false = 182952 := by decide
  rw [hR, W5_tttffttftf hA hcard] at h
  linarith

theorem W5_ttfffttfft (hA : IsTarget A) (hcard : Fintype.card V = 99) :
    W5 A true true false false false true true false false true = 166320 := by
  have h := flip3 hA hcard true true false false true true false false true
  have hR : R5 false true true true false true false false true = 166320 := by decide
  rw [hR, W5_tttffttfft hA hcard] at h
  linarith

theorem W5_ttffftfttf (hA : IsTarget A) (hcard : Fintype.card V = 99) :
    W5 A true true false false false true false true true false = 166320 := by
  have h := flip3 hA hcard true true false false true false true true false
  have hR : R5 false false true true true true true false false = 166320 := by decide
  rw [hR, W5_tttfftfttf hA hcard] at h
  linarith

theorem W5_ttffftftft (hA : IsTarget A) (hcard : Fintype.card V = 99) :
    W5 A true true false false false true false true false true = 166320 := by
  have h := flip3 hA hcard true true false false true false true false true
  have hR : R5 false false true true false true true false true = 166320 := by decide
  rw [hR, W5_tttfftftft hA hcard] at h
  linarith

theorem W5_ttffftfftt (hA : IsTarget A) (hcard : Fintype.card V = 99) :
    W5 A true true false false false true false false true true = 332640 := by
  have h := flip3 hA hcard true true false false true false false true true
  have hR : R5 false false true true true true false false true = 349272 := by decide
  rw [hR, W5_tttfftfftt hA hcard] at h
  linarith

theorem W5_ttfffftttf (hA : IsTarget A) (hcard : Fintype.card V = 99) :
    W5 A true true false false false false true true true false = 166320 := by
  have h := flip3 hA hcard true true false false false true true true false
  have hR : R5 false true true false true true true false false = 182952 := by decide
  rw [hR, W5_tttffftttf hA hcard] at h
  linarith

theorem W5_ttffffttft (hA : IsTarget A) (hcard : Fintype.card V = 99) :
    W5 A true true false false false false true true false true = 332640 := by
  have h := flip3 hA hcard true true false false false true true false true
  have hR : R5 false true true false false true true false true = 349272 := by decide
  rw [hR, W5_tttfffttft hA hcard] at h
  linarith

theorem W5_ttfffftftt (hA : IsTarget A) (hcard : Fintype.card V = 99) :
    W5 A true true false false false false true false true true = 166320 := by
  have h := flip3 hA hcard true true false false false true false true true
  have hR : R5 false true true false true true false false true = 166320 := by decide
  rw [hR, W5_tttffftftt hA hcard] at h
  linarith

theorem W5_ttfffffttt (hA : IsTarget A) (hcard : Fintype.card V = 99) :
    W5 A true true false false false false false true true true = 166320 := by
  have h := flip3 hA hcard true true false false false false true true true
  have hR : R5 false false true false true true true false true = 166320 := by decide
  rw [hR, W5_tttffffttt hA hcard] at h
  linarith

theorem W5_tfttttffff (hA : IsTarget A) (hcard : Fintype.card V = 99) :
    W5 A true false true true true true false false false false = 182952 := by
  have h := flip2 hA hcard true true true true true false false false false
  have hR : R5 true false true true false true false true false = 182952 := by decide
  rw [hR, W5_ttttttffff hA hcard] at h
  linarith

theorem W5_tftttftfff (hA : IsTarget A) (hcard : Fintype.card V = 99) :
    W5 A true false true true true false true false false false = 182952 := by
  have h := flip2 hA hcard true true true true false true false false false
  have hR : R5 false true true true false true false true false = 182952 := by decide
  rw [hR, W5_tttttftfff hA hcard] at h
  linarith

theorem W5_tftttfftff (hA : IsTarget A) (hcard : Fintype.card V = 99) :
    W5 A true false true true true false false true false false = 166320 := by
  have h := flip2 hA hcard true true true true false false true false false
  have hR : R5 false false true true false true true true false = 166320 := by decide
  rw [hR, W5_tttttfftff hA hcard] at h
  linarith

theorem W5_tftttffftf (hA : IsTarget A) (hcard : Fintype.card V = 99) :
    W5 A true false true true true false false false true false = 166320 := by
  have h := flip2 hA hcard true true true true false false false true false
  have hR : R5 false false true true false true false true true = 166320 := by decide
  rw [hR, W5_tttttffftf hA hcard] at h
  linarith

theorem W5_tftttfffft (hA : IsTarget A) (hcard : Fintype.card V = 99) :
    W5 A true false true true true false false false false true = 166320 := by
  have h := flip2 hA hcard true true true true false false false false true
  have hR : R5 false false true true true true false true false = 182952 := by decide
  rw [hR, W5_tttttfffft hA hcard] at h
  linarith

theorem W5_tfttfttfff (hA : IsTarget A) (hcard : Fintype.card V = 99) :
    W5 A true false true true false true true false false false = 0 := by
  have h := flip2 hA hcard true true true false true true false false false
  have hR : R5 true true true false false true false true false = 0 := by decide
  rw [hR, W5_ttttfttfff hA hcard] at h
  linarith

theorem W5_tfttftftff (hA : IsTarget A) (hcard : Fintype.card V = 99) :
    W5 A true false true true false true false true false false = 182952 := by
  have h := flip2 hA hcard true true true false true false true false false
  have hR : R5 true false true false false true true true false = 182952 := by decide
  rw [hR, W5_ttttftftff hA hcard] at h
  linarith

theorem W5_tfttftfftf (hA : IsTarget A) (hcard : Fintype.card V = 99) :
    W5 A true false true true false true false false true false = 166320 := by
  have h := flip2 hA hcard true true true false true false false true false
  have hR : R5 true false true false false true false true true = 182952 := by decide
  rw [hR, W5_ttttftfftf hA hcard] at h
  linarith

theorem W5_tfttftffft (hA : IsTarget A) (hcard : Fintype.card V = 99) :
    W5 A true false true true false true false false false true = 0 := by
  have h := flip2 hA hcard true true true false true false false false true
  have hR : R5 true false true false true true false true false = 0 := by decide
  rw [hR, W5_ttttftffft hA hcard] at h
  linarith

theorem W5_tfttffttff (hA : IsTarget A) (hcard : Fintype.card V = 99) :
    W5 A true false true true false false true true false false = 166320 := by
  have h := flip2 hA hcard true true true false false true true false false
  have hR : R5 false true true false false true true true false = 182952 := by decide
  rw [hR, W5_ttttffttff hA hcard] at h
  linarith

theorem W5_tfttfftftf (hA : IsTarget A) (hcard : Fintype.card V = 99) :
    W5 A true false true true false false true false true false = 182952 := by
  have h := flip2 hA hcard true true true false false true false true false
  have hR : R5 false true true false false true false true true = 182952 := by decide
  rw [hR, W5_ttttfftftf hA hcard] at h
  linarith

theorem W5_tfttfftfft (hA : IsTarget A) (hcard : Fintype.card V = 99) :
    W5 A true false true true false false true false false true = 0 := by
  have h := flip2 hA hcard true true true false false true false false true
  have hR : R5 false true true false true true false true false = 0 := by decide
  rw [hR, W5_ttttfftfft hA hcard] at h
  linarith

theorem W5_tfttfffttf (hA : IsTarget A) (hcard : Fintype.card V = 99) :
    W5 A true false true true false false false true true false = 166320 := by
  have h := flip2 hA hcard true true true false false false true true false
  have hR : R5 false false true false false true true true true = 166320 := by decide
  rw [hR, W5_ttttfffttf hA hcard] at h
  linarith

theorem W5_tfttffftft (hA : IsTarget A) (hcard : Fintype.card V = 99) :
    W5 A true false true true false false false true false true = 182952 := by
  have h := flip2 hA hcard true true true false false false true false true
  have hR : R5 false false true false true true true true false = 182952 := by decide
  rw [hR, W5_ttttffftft hA hcard] at h
  linarith

theorem W5_tfttfffftt (hA : IsTarget A) (hcard : Fintype.card V = 99) :
    W5 A true false true true false false false false true true = 182952 := by
  have h := flip2 hA hcard true true true false false false false true true
  have hR : R5 false false true false true true false true true = 182952 := by decide
  rw [hR, W5_ttttfffftt hA hcard] at h
  linarith

theorem W5_tftftttfff (hA : IsTarget A) (hcard : Fintype.card V = 99) :
    W5 A true false true false true true true false false false = 166320 := by
  have h := flip2 hA hcard true true false true true true false false false
  have hR : R5 true true true true false true false false false = 166320 := by decide
  rw [hR, W5_tttftttfff hA hcard] at h
  linarith

theorem W5_tftfttftff (hA : IsTarget A) (hcard : Fintype.card V = 99) :
    W5 A true false true false true true false true false false = 0 := by
  have h := flip2 hA hcard true true false true true false true false false
  have hR : R5 true false true true false true true false false = 0 := by decide
  rw [hR, W5_tttfttftff hA hcard] at h
  linarith

theorem W5_tftfttfftf (hA : IsTarget A) (hcard : Fintype.card V = 99) :
    W5 A true false true false true true false false true false = 166320 := by
  have h := flip2 hA hcard true true false true true false false true false
  have hR : R5 true false true true false true false false true = 166320 := by decide
  rw [hR, W5_tttfttfftf hA hcard] at h
  linarith

theorem W5_tftfttffft (hA : IsTarget A) (hcard : Fintype.card V = 99) :
    W5 A true false true false true true false false false true = 182952 := by
  have h := flip2 hA hcard true true false true true false false false true
  have hR : R5 true false true true true true false false false = 182952 := by decide
  rw [hR, W5_tttfttffft hA hcard] at h
  linarith

theorem W5_tftftfttff (hA : IsTarget A) (hcard : Fintype.card V = 99) :
    W5 A true false true false true false true true false false = 166320 := by
  have h := flip2 hA hcard true true false true false true true false false
  have hR : R5 false true true true false true true false false = 166320 := by decide
  rw [hR, W5_tttftfttff hA hcard] at h
  linarith

theorem W5_tftftftftf (hA : IsTarget A) (hcard : Fintype.card V = 99) :
    W5 A true false true false true false true false true false = 166320 := by
  have h := flip2 hA hcard true true false true false true false true false
  have hR : R5 false true true true false true false false true = 166320 := by decide
  rw [hR, W5_tttftftftf hA hcard] at h
  linarith

theorem W5_tftftftfft (hA : IsTarget A) (hcard : Fintype.card V = 99) :
    W5 A true false true false true false true false false true = 166320 := by
  have h := flip2 hA hcard true true false true false true false false true
  have hR : R5 false true true true true true false false false = 182952 := by decide
  rw [hR, W5_tttftftfft hA hcard] at h
  linarith

theorem W5_tftftffttf (hA : IsTarget A) (hcard : Fintype.card V = 99) :
    W5 A true false true false true false false true true false = 166320 := by
  have h := flip2 hA hcard true true false true false false true true false
  have hR : R5 false false true true false true true false true = 166320 := by decide
  rw [hR, W5_tttftffttf hA hcard] at h
  linarith

theorem W5_tftftfftft (hA : IsTarget A) (hcard : Fintype.card V = 99) :
    W5 A true false true false true false false true false true = 166320 := by
  have h := flip2 hA hcard true true false true false false true false true
  have hR : R5 false false true true true true true false false = 166320 := by decide
  rw [hR, W5_tttftfftft hA hcard] at h
  linarith

theorem W5_tftftffftt (hA : IsTarget A) (hcard : Fintype.card V = 99) :
    W5 A true false true false true false false false true true = 332640 := by
  have h := flip2 hA hcard true true false true false false false true true
  have hR : R5 false false true true true true false false true = 349272 := by decide
  rw [hR, W5_tttftffftt hA hcard] at h
  linarith

theorem W5_tftfftttff (hA : IsTarget A) (hcard : Fintype.card V = 99) :
    W5 A true false true false false true true true false false = 182952 := by
  have h := flip2 hA hcard true true false false true true true false false
  have hR : R5 true true true false false true true false false = 182952 := by decide
  rw [hR, W5_tttfftttff hA hcard] at h
  linarith

theorem W5_tftffttftf (hA : IsTarget A) (hcard : Fintype.card V = 99) :
    W5 A true false true false false true true false true false = 166320 := by
  have h := flip2 hA hcard true true false false true true false true false
  have hR : R5 true true true false false true false false true = 182952 := by decide
  rw [hR, W5_tttffttftf hA hcard] at h
  linarith

theorem W5_tftffttfft (hA : IsTarget A) (hcard : Fintype.card V = 99) :
    W5 A true false true false false true true false false true = 0 := by
  have h := flip2 hA hcard true true false false true true false false true
  have hR : R5 true true true false true true false false false = 0 := by decide
  rw [hR, W5_tttffttfft hA hcard] at h
  linarith

theorem W5_tftfftfttf (hA : IsTarget A) (hcard : Fintype.card V = 99) :
    W5 A true false true false false true false true true false = 166320 := by
  have h := flip2 hA hcard true true false false true false true true false
  have hR : R5 true false true false false true true false true = 166320 := by decide
  rw [hR, W5_tttfftfttf hA hcard] at h
  linarith

theorem W5_tftfftftft (hA : IsTarget A) (hcard : Fintype.card V = 99) :
    W5 A true false true false false true false true false true = 166320 := by
  have h := flip2 hA hcard true true false false true false true false true
  have hR : R5 true false true false true true true false false = 166320 := by decide
  rw [hR, W5_tttfftftft hA hcard] at h
  linarith

theorem W5_tftfftfftt (hA : IsTarget A) (hcard : Fintype.card V = 99) :
    W5 A true false true false false true false false true true = 166320 := by
  have h := flip2 hA hcard true true false false true false false true true
  have hR : R5 true false true false true true false false true = 182952 := by decide
  rw [hR, W5_tttfftfftt hA hcard] at h
  linarith

theorem W5_tftffftttf (hA : IsTarget A) (hcard : Fintype.card V = 99) :
    W5 A true false true false false false true true true false = 332640 := by
  have h := flip2 hA hcard true true false false false true true true false
  have hR : R5 false true true false false true true false true = 349272 := by decide
  rw [hR, W5_tttffftttf hA hcard] at h
  linarith

theorem W5_tftfffttft (hA : IsTarget A) (hcard : Fintype.card V = 99) :
    W5 A true false true false false false true true false true = 166320 := by
  have h := flip2 hA hcard true true false false false true true false true
  have hR : R5 false true true false true true true false false = 182952 := by decide
  rw [hR, W5_tttfffttft hA hcard] at h
  linarith

theorem W5_tftffftftt (hA : IsTarget A) (hcard : Fintype.card V = 99) :
    W5 A true false true false false false true false true true = 166320 := by
  have h := flip2 hA hcard true true false false false true false true true
  have hR : R5 false true true false true true false false true = 166320 := by decide
  rw [hR, W5_tttffftftt hA hcard] at h
  linarith

theorem W5_tftffffttt (hA : IsTarget A) (hcard : Fintype.card V = 99) :
    W5 A true false true false false false false true true true = 166320 := by
  have h := flip2 hA hcard true true false false false false true true true
  have hR : R5 false false true false true true true false true = 166320 := by decide
  rw [hR, W5_tttffffttt hA hcard] at h
  linarith

theorem W5_tffttttfff (hA : IsTarget A) (hcard : Fintype.card V = 99) :
    W5 A true false false true true true true false false false = 166320 := by
  have h := flip2 hA hcard true false true true true true false false false
  have hR : R5 true true true true false false false true false = 166320 := by decide
  rw [hR, W5_ttfttttfff hA hcard] at h
  linarith

theorem W5_tfftttftff (hA : IsTarget A) (hcard : Fintype.card V = 99) :
    W5 A true false false true true true false true false false = 166320 := by
  have h := flip2 hA hcard true false true true true false true false false
  have hR : R5 true false true true false false true true false = 166320 := by decide
  rw [hR, W5_ttftttftff hA hcard] at h
  linarith

theorem W5_tfftttfftf (hA : IsTarget A) (hcard : Fintype.card V = 99) :
    W5 A true false false true true true false false true false = 166320 := by
  have h := flip2 hA hcard true false true true true false false true false
  have hR : R5 true false true true false false false true true = 166320 := by decide
  rw [hR, W5_ttftttfftf hA hcard] at h
  linarith

theorem W5_tfftttffft (hA : IsTarget A) (hcard : Fintype.card V = 99) :
    W5 A true false false true true true false false false true = 166320 := by
  have h := flip2 hA hcard true false true true true false false false true
  have hR : R5 true false true true true false false true false = 182952 := by decide
  rw [hR, W5_ttftttffft hA hcard] at h
  linarith

theorem W5_tffttfttff (hA : IsTarget A) (hcard : Fintype.card V = 99) :
    W5 A true false false true true false true true false false = 166320 := by
  have h := flip2 hA hcard true false true true false true true false false
  have hR : R5 false true true true false false true true false = 166320 := by decide
  rw [hR, W5_ttfttfttff hA hcard] at h
  linarith

theorem W5_tffttftftf (hA : IsTarget A) (hcard : Fintype.card V = 99) :
    W5 A true false false true true false true false true false = 0 := by
  have h := flip2 hA hcard true false true true false true false true false
  have hR : R5 false true true true false false false true true = 0 := by decide
  rw [hR, W5_ttfttftftf hA hcard] at h
  linarith

theorem W5_tffttftfft (hA : IsTarget A) (hcard : Fintype.card V = 99) :
    W5 A true false false true true false true false false true = 182952 := by
  have h := flip2 hA hcard true false true true false true false false true
  have hR : R5 false true true true true false false true false = 182952 := by decide
  rw [hR, W5_ttfttftfft hA hcard] at h
  linarith

theorem W5_tffttffttf (hA : IsTarget A) (hcard : Fintype.card V = 99) :
    W5 A true false false true true false false true true false = 166320 := by
  have h := flip2 hA hcard true false true true false false true true false
  have hR : R5 false false true true false false true true true = 166320 := by decide
  rw [hR, W5_ttfttffttf hA hcard] at h
  linarith

theorem W5_tffttfftft (hA : IsTarget A) (hcard : Fintype.card V = 99) :
    W5 A true false false true true false false true false true = 332640 := by
  have h := flip2 hA hcard true false true true false false true false true
  have hR : R5 false false true true true false true true false = 349272 := by decide
  rw [hR, W5_ttfttfftft hA hcard] at h
  linarith

theorem W5_tffttffftt (hA : IsTarget A) (hcard : Fintype.card V = 99) :
    W5 A true false false true true false false false true true = 166320 := by
  have h := flip2 hA hcard true false true true false false false true true
  have hR : R5 false false true true true false false true true = 166320 := by decide
  rw [hR, W5_ttfttffftt hA hcard] at h
  linarith

theorem W5_tfftftttff (hA : IsTarget A) (hcard : Fintype.card V = 99) :
    W5 A true false false true false true true true false false = 166320 := by
  have h := flip2 hA hcard true false true false true true true false false
  have hR : R5 true true true false false false true true false = 182952 := by decide
  rw [hR, W5_ttftftttff hA hcard] at h
  linarith

theorem W5_tfftfttftf (hA : IsTarget A) (hcard : Fintype.card V = 99) :
    W5 A true false false true false true true false true false = 182952 := by
  have h := flip2 hA hcard true false true false true true false true false
  have hR : R5 true true true false false false false true true = 182952 := by decide
  rw [hR, W5_ttftfttftf hA hcard] at h
  linarith

theorem W5_tfftfttfft (hA : IsTarget A) (hcard : Fintype.card V = 99) :
    W5 A true false false true false true true false false true = 0 := by
  have h := flip2 hA hcard true false true false true true false false true
  have hR : R5 true true true false true false false true false = 0 := by decide
  rw [hR, W5_ttftfttfft hA hcard] at h
  linarith

theorem W5_tfftftfttf (hA : IsTarget A) (hcard : Fintype.card V = 99) :
    W5 A true false false true false true false true true false = 332640 := by
  have h := flip2 hA hcard true false true false true false true true false
  have hR : R5 true false true false false false true true true = 349272 := by decide
  rw [hR, W5_ttftftfttf hA hcard] at h
  linarith

theorem W5_tfftftftft (hA : IsTarget A) (hcard : Fintype.card V = 99) :
    W5 A true false false true false true false true false true = 166320 := by
  have h := flip2 hA hcard true false true false true false true false true
  have hR : R5 true false true false true false true true false = 166320 := by decide
  rw [hR, W5_ttftftftft hA hcard] at h
  linarith

theorem W5_tfftftfftt (hA : IsTarget A) (hcard : Fintype.card V = 99) :
    W5 A true false false true false true false false true true = 166320 := by
  have h := flip2 hA hcard true false true false true false false true true
  have hR : R5 true false true false true false false true true = 182952 := by decide
  rw [hR, W5_ttftftfftt hA hcard] at h
  linarith

theorem W5_tfftfftttf (hA : IsTarget A) (hcard : Fintype.card V = 99) :
    W5 A true false false true false false true true true false = 166320 := by
  have h := flip2 hA hcard true false true false false true true true false
  have hR : R5 false true true false false false true true true = 166320 := by decide
  rw [hR, W5_ttftfftttf hA hcard] at h
  linarith

theorem W5_tfftffttft (hA : IsTarget A) (hcard : Fintype.card V = 99) :
    W5 A true false false true false false true true false true = 166320 := by
  have h := flip2 hA hcard true false true false false true true false true
  have hR : R5 false true true false true false true true false = 182952 := by decide
  rw [hR, W5_ttftffttft hA hcard] at h
  linarith

theorem W5_tfftfftftt (hA : IsTarget A) (hcard : Fintype.card V = 99) :
    W5 A true false false true false false true false true true = 166320 := by
  have h := flip2 hA hcard true false true false false true false true true
  have hR : R5 false true true false true false false true true = 166320 := by decide
  rw [hR, W5_ttftfftftt hA hcard] at h
  linarith

theorem W5_tfftfffttt (hA : IsTarget A) (hcard : Fintype.card V = 99) :
    W5 A true false false true false false false true true true = 166320 := by
  have h := flip2 hA hcard true false true false false false true true true
  have hR : R5 false false true false true false true true true = 166320 := by decide
  rw [hR, W5_ttftfffttt hA hcard] at h
  linarith

theorem W5_tfffttttff (hA : IsTarget A) (hcard : Fintype.card V = 99) :
    W5 A true false false false true true true true false false = 166320 := by
  have h := flip2 hA hcard true false false true true true true false false
  have hR : R5 true true true true false false true false false = 166320 := by decide
  rw [hR, W5_ttffttttff hA hcard] at h
  linarith

theorem W5_tffftttftf (hA : IsTarget A) (hcard : Fintype.card V = 99) :
    W5 A true false false false true true true false true false = 166320 := by
  have h := flip2 hA hcard true false false true true true false true false
  have hR : R5 true true true true false false false false true = 166320 := by decide
  rw [hR, W5_ttfftttftf hA hcard] at h
  linarith

theorem W5_tffftttfft (hA : IsTarget A) (hcard : Fintype.card V = 99) :
    W5 A true false false false true true true false false true = 166320 := by
  have h := flip2 hA hcard true false false true true true false false true
  have hR : R5 true true true true true false false false false = 182952 := by decide
  rw [hR, W5_ttfftttfft hA hcard] at h
  linarith

theorem W5_tfffttfttf (hA : IsTarget A) (hcard : Fintype.card V = 99) :
    W5 A true false false false true true false true true false = 182952 := by
  have h := flip2 hA hcard true false false true true false true true false
  have hR : R5 true false true true false false true false true = 182952 := by decide
  rw [hR, W5_ttffttfttf hA hcard] at h
  linarith

theorem W5_tfffttftft (hA : IsTarget A) (hcard : Fintype.card V = 99) :
    W5 A true false false false true true false true false true = 182952 := by
  have h := flip2 hA hcard true false false true true false true false true
  have hR : R5 true false true true true false true false false = 182952 := by decide
  rw [hR, W5_ttffttftft hA hcard] at h
  linarith

theorem W5_tfffttfftt (hA : IsTarget A) (hcard : Fintype.card V = 99) :
    W5 A true false false false true true false false true true = 166320 := by
  have h := flip2 hA hcard true false false true true false false true true
  have hR : R5 true false true true true false false false true = 182952 := by decide
  rw [hR, W5_ttffttfftt hA hcard] at h
  linarith

theorem W5_tffftftttf (hA : IsTarget A) (hcard : Fintype.card V = 99) :
    W5 A true false false false true false true true true false = 182952 := by
  have h := flip2 hA hcard true false false true false true true true false
  have hR : R5 false true true true false false true false true = 182952 := by decide
  rw [hR, W5_ttfftftttf hA hcard] at h
  linarith

theorem W5_tffftfttft (hA : IsTarget A) (hcard : Fintype.card V = 99) :
    W5 A true false false false true false true true false true = 166320 := by
  have h := flip2 hA hcard true false false true false true true false true
  have hR : R5 false true true true true false true false false = 182952 := by decide
  rw [hR, W5_ttfftfttft hA hcard] at h
  linarith

theorem W5_tffftftftt (hA : IsTarget A) (hcard : Fintype.card V = 99) :
    W5 A true false false false true false true false true true = 182952 := by
  have h := flip2 hA hcard true false false true false true false true true
  have hR : R5 false true true true true false false false true = 182952 := by decide
  rw [hR, W5_ttfftftftt hA hcard] at h
  linarith

theorem W5_tffftffttt (hA : IsTarget A) (hcard : Fintype.card V = 99) :
    W5 A true false false false true false false true true true = 166320 := by
  have h := flip2 hA hcard true false false true false false true true true
  have hR : R5 false false true true true false true false true = 182952 := by decide
  rw [hR, W5_ttfftffttt hA hcard] at h
  linarith

theorem W5_tffffttttf (hA : IsTarget A) (hcard : Fintype.card V = 99) :
    W5 A true false false false false true true true true false = 166320 := by
  have h := flip2 hA hcard true false false false true true true true false
  have hR : R5 true true true false false false true false true = 166320 := by decide
  rw [hR, W5_ttfffttttf hA hcard] at h
  linarith

theorem W5_tfffftttft (hA : IsTarget A) (hcard : Fintype.card V = 99) :
    W5 A true false false false false true true true false true = 182952 := by
  have h := flip2 hA hcard true false false false true true true false true
  have hR : R5 true true true false true false true false false = 199584 := by decide
  rw [hR, W5_ttffftttft hA hcard] at h
  linarith

theorem W5_tffffttftt (hA : IsTarget A) (hcard : Fintype.card V = 99) :
    W5 A true false false false false true true false true true = 182952 := by
  have h := flip2 hA hcard true false false false true true false true true
  have hR : R5 true true true false true false false false true = 199584 := by decide
  rw [hR, W5_ttfffttftt hA hcard] at h
  linarith

theorem W5_tfffftfttt (hA : IsTarget A) (hcard : Fintype.card V = 99) :
    W5 A true false false false false true false true true true = 166320 := by
  have h := flip2 hA hcard true false false false true false true true true
  have hR : R5 true false true false true false true false true = 182952 := by decide
  rw [hR, W5_ttffftfttt hA hcard] at h
  linarith

theorem W5_tffffftttt (hA : IsTarget A) (hcard : Fintype.card V = 99) :
    W5 A true false false false false false true true true true = 166320 := by
  have h := flip2 hA hcard true false false false false true true true true
  have hR : R5 false true true false true false true false true = 182952 := by decide
  rw [hR, W5_ttfffftttt hA hcard] at h
  linarith

theorem W5_ftttttffff (hA : IsTarget A) (hcard : Fintype.card V = 99) :
    W5 A false true true true true true false false false false = 166320 := by
  have h := flip1 hA hcard true true true true true false false false false
  have hR : R5 false false true true false true true true false = 166320 := by decide
  rw [hR, W5_ttttttffff hA hcard] at h
  linarith

theorem W5_fttttftfff (hA : IsTarget A) (hcard : Fintype.card V = 99) :
    W5 A false true true true true false true false false false = 166320 := by
  have h := flip1 hA hcard true true true true false true false false false
  have hR : R5 false false true true false true false true true = 166320 := by decide
  rw [hR, W5_tttttftfff hA hcard] at h
  linarith

theorem W5_fttttfftff (hA : IsTarget A) (hcard : Fintype.card V = 99) :
    W5 A false true true true true false false true false false = 182952 := by
  have h := flip1 hA hcard true true true true false false true false false
  have hR : R5 true false true true false true false true false = 182952 := by decide
  rw [hR, W5_tttttfftff hA hcard] at h
  linarith

theorem W5_fttttffftf (hA : IsTarget A) (hcard : Fintype.card V = 99) :
    W5 A false true true true true false false false true false = 182952 := by
  have h := flip1 hA hcard true true true true false false false true false
  have hR : R5 false true true true false true false true false = 182952 := by decide
  rw [hR, W5_tttttffftf hA hcard] at h
  linarith

theorem W5_fttttfffft (hA : IsTarget A) (hcard : Fintype.card V = 99) :
    W5 A false true true true true false false false false true = 166320 := by
  have h := flip1 hA hcard true true true true false false false false true
  have hR : R5 false false true true true true false true false = 182952 := by decide
  rw [hR, W5_tttttfffft hA hcard] at h
  linarith

theorem W5_ftttfttfff (hA : IsTarget A) (hcard : Fintype.card V = 99) :
    W5 A false true true true false true true false false false = 166320 := by
  have h := flip1 hA hcard true true true false true true false false false
  have hR : R5 false false true false false true true true true = 166320 := by decide
  rw [hR, W5_ttttfttfff hA hcard] at h
  linarith

theorem W5_ftttftftff (hA : IsTarget A) (hcard : Fintype.card V = 99) :
    W5 A false true true true false true false true false false = 182952 := by
  have h := flip1 hA hcard true true true false true false true false false
  have hR : R5 true false true false false true true true false = 182952 := by decide
  rw [hR, W5_ttttftftff hA hcard] at h
  linarith

theorem W5_ftttftfftf (hA : IsTarget A) (hcard : Fintype.card V = 99) :
    W5 A false true true true false true false false true false = 166320 := by
  have h := flip1 hA hcard true true true false true false false true false
  have hR : R5 false true true false false true true true false = 182952 := by decide
  rw [hR, W5_ttttftfftf hA hcard] at h
  linarith

theorem W5_ftttftffft (hA : IsTarget A) (hcard : Fintype.card V = 99) :
    W5 A false true true true false true false false false true = 182952 := by
  have h := flip1 hA hcard true true true false true false false false true
  have hR : R5 false false true false true true true true false = 182952 := by decide
  rw [hR, W5_ttttftffft hA hcard] at h
  linarith

theorem W5_ftttffttff (hA : IsTarget A) (hcard : Fintype.card V = 99) :
    W5 A false true true true false false true true false false = 166320 := by
  have h := flip1 hA hcard true true true false false true true false false
  have hR : R5 true false true false false true false true true = 182952 := by decide
  rw [hR, W5_ttttffttff hA hcard] at h
  linarith

theorem W5_ftttfftftf (hA : IsTarget A) (hcard : Fintype.card V = 99) :
    W5 A false true true true false false true false true false = 182952 := by
  have h := flip1 hA hcard true true true false false true false true false
  have hR : R5 false true true false false true false true true = 182952 := by decide
  rw [hR, W5_ttttfftftf hA hcard] at h
  linarith

theorem W5_ftttfftfft (hA : IsTarget A) (hcard : Fintype.card V = 99) :
    W5 A false true true true false false true false false true = 182952 := by
  have h := flip1 hA hcard true true true false false true false false true
  have hR : R5 false false true false true true false true true = 182952 := by decide
  rw [hR, W5_ttttfftfft hA hcard] at h
  linarith

theorem W5_ftttfffttf (hA : IsTarget A) (hcard : Fintype.card V = 99) :
    W5 A false true true true false false false true true false = 0 := by
  have h := flip1 hA hcard true true true false false false true true false
  have hR : R5 true true true false false true false true false = 0 := by decide
  rw [hR, W5_ttttfffttf hA hcard] at h
  linarith

theorem W5_ftttffftft (hA : IsTarget A) (hcard : Fintype.card V = 99) :
    W5 A false true true true false false false true false true = 0 := by
  have h := flip1 hA hcard true true true false false false true false true
  have hR : R5 true false true false true true false true false = 0 := by decide
  rw [hR, W5_ttttffftft hA hcard] at h
  linarith

theorem W5_ftttfffftt (hA : IsTarget A) (hcard : Fintype.card V = 99) :
    W5 A false true true true false false false false true true = 0 := by
  have h := flip1 hA hcard true true true false false false false true true
  have hR : R5 false true true false true true false true false = 0 := by decide
  rw [hR, W5_ttttfffftt hA hcard] at h
  linarith

theorem W5_fttftttfff (hA : IsTarget A) (hcard : Fintype.card V = 99) :
    W5 A false true true false true true true false false false = 166320 := by
  have h := flip1 hA hcard true true false true true true false false false
  have hR : R5 false false true true false true true false true = 166320 := by decide
  rw [hR, W5_tttftttfff hA hcard] at h
  linarith

theorem W5_fttfttftff (hA : IsTarget A) (hcard : Fintype.card V = 99) :
    W5 A false true true false true true false true false false = 0 := by
  have h := flip1 hA hcard true true false true true false true false false
  have hR : R5 true false true true false true true false false = 0 := by decide
  rw [hR, W5_tttfttftff hA hcard] at h
  linarith

theorem W5_fttfttfftf (hA : IsTarget A) (hcard : Fintype.card V = 99) :
    W5 A false true true false true true false false true false = 166320 := by
  have h := flip1 hA hcard true true false true true false false true false
  have hR : R5 false true true true false true true false false = 166320 := by decide
  rw [hR, W5_tttfttfftf hA hcard] at h
  linarith

theorem W5_fttfttffft (hA : IsTarget A) (hcard : Fintype.card V = 99) :
    W5 A false true true false true true false false false true = 166320 := by
  have h := flip1 hA hcard true true false true true false false false true
  have hR : R5 false false true true true true true false false = 166320 := by decide
  rw [hR, W5_tttfttffft hA hcard] at h
  linarith

theorem W5_fttftfttff (hA : IsTarget A) (hcard : Fintype.card V = 99) :
    W5 A false true true false true false true true false false = 166320 := by
  have h := flip1 hA hcard true true false true false true true false false
  have hR : R5 true false true true false true false false true = 166320 := by decide
  rw [hR, W5_tttftfttff hA hcard] at h
  linarith

theorem W5_fttftftftf (hA : IsTarget A) (hcard : Fintype.card V = 99) :
    W5 A false true true false true false true false true false = 166320 := by
  have h := flip1 hA hcard true true false true false true false true false
  have hR : R5 false true true true false true false false true = 166320 := by decide
  rw [hR, W5_tttftftftf hA hcard] at h
  linarith

theorem W5_fttftftfft (hA : IsTarget A) (hcard : Fintype.card V = 99) :
    W5 A false true true false true false true false false true = 332640 := by
  have h := flip1 hA hcard true true false true false true false false true
  have hR : R5 false false true true true true false false true = 349272 := by decide
  rw [hR, W5_tttftftfft hA hcard] at h
  linarith

theorem W5_fttftffttf (hA : IsTarget A) (hcard : Fintype.card V = 99) :
    W5 A false true true false true false false true true false = 166320 := by
  have h := flip1 hA hcard true true false true false false true true false
  have hR : R5 true true true true false true false false false = 166320 := by decide
  rw [hR, W5_tttftffttf hA hcard] at h
  linarith

theorem W5_fttftfftft (hA : IsTarget A) (hcard : Fintype.card V = 99) :
    W5 A false true true false true false false true false true = 182952 := by
  have h := flip1 hA hcard true true false true false false true false true
  have hR : R5 true false true true true true false false false = 182952 := by decide
  rw [hR, W5_tttftfftft hA hcard] at h
  linarith

theorem W5_fttftffftt (hA : IsTarget A) (hcard : Fintype.card V = 99) :
    W5 A false true true false true false false false true true = 166320 := by
  have h := flip1 hA hcard true true false true false false false true true
  have hR : R5 false true true true true true false false false = 182952 := by decide
  rw [hR, W5_tttftffftt hA hcard] at h
  linarith

theorem W5_fttfftttff (hA : IsTarget A) (hcard : Fintype.card V = 99) :
    W5 A false true true false false true true true false false = 166320 := by
  have h := flip1 hA hcard true true false false true true true false false
  have hR : R5 true false true false false true true false true = 166320 := by decide
  rw [hR, W5_tttfftttff hA hcard] at h
  linarith

theorem W5_fttffttftf (hA : IsTarget A) (hcard : Fintype.card V = 99) :
    W5 A false true true false false true true false true false = 332640 := by
  have h := flip1 hA hcard true true false false true true false true false
  have hR : R5 false true true false false true true false true = 349272 := by decide
  rw [hR, W5_tttffttftf hA hcard] at h
  linarith

theorem W5_fttffttfft (hA : IsTarget A) (hcard : Fintype.card V = 99) :
    W5 A false true true false false true true false false true = 166320 := by
  have h := flip1 hA hcard true true false false true true false false true
  have hR : R5 false false true false true true true false true = 166320 := by decide
  rw [hR, W5_tttffttfft hA hcard] at h
  linarith

theorem W5_fttfftfttf (hA : IsTarget A) (hcard : Fintype.card V = 99) :
    W5 A false true true false false true false true true false = 182952 := by
  have h := flip1 hA hcard true true false false true false true true false
  have hR : R5 true true true false false true true false false = 182952 := by decide
  rw [hR, W5_tttfftfttf hA hcard] at h
  linarith

theorem W5_fttfftftft (hA : IsTarget A) (hcard : Fintype.card V = 99) :
    W5 A false true true false false true false true false true = 166320 := by
  have h := flip1 hA hcard true true false false true false true false true
  have hR : R5 true false true false true true true false false = 166320 := by decide
  rw [hR, W5_tttfftftft hA hcard] at h
  linarith

theorem W5_fttfftfftt (hA : IsTarget A) (hcard : Fintype.card V = 99) :
    W5 A false true true false false true false false true true = 166320 := by
  have h := flip1 hA hcard true true false false true false false true true
  have hR : R5 false true true false true true true false false = 182952 := by decide
  rw [hR, W5_tttfftfftt hA hcard] at h
  linarith

theorem W5_fttffftttf (hA : IsTarget A) (hcard : Fintype.card V = 99) :
    W5 A false true true false false false true true true false = 166320 := by
  have h := flip1 hA hcard true true false false false true true true false
  have hR : R5 true true true false false true false false true = 182952 := by decide
  rw [hR, W5_tttffftttf hA hcard] at h
  linarith

theorem W5_fttfffttft (hA : IsTarget A) (hcard : Fintype.card V = 99) :
    W5 A false true true false false false true true false true = 166320 := by
  have h := flip1 hA hcard true true false false false true true false true
  have hR : R5 true false true false true true false false true = 182952 := by decide
  rw [hR, W5_tttfffttft hA hcard] at h
  linarith

theorem W5_fttffftftt (hA : IsTarget A) (hcard : Fintype.card V = 99) :
    W5 A false true true false false false true false true true = 166320 := by
  have h := flip1 hA hcard true true false false false true false true true
  have hR : R5 false true true false true true false false true = 166320 := by decide
  rw [hR, W5_tttffftftt hA hcard] at h
  linarith

theorem W5_fttffffttt (hA : IsTarget A) (hcard : Fintype.card V = 99) :
    W5 A false true true false false false false true true true = 0 := by
  have h := flip1 hA hcard true true false false false false true true true
  have hR : R5 true true true false true true false false false = 0 := by decide
  rw [hR, W5_tttffffttt hA hcard] at h
  linarith

theorem W5_ftfttttfff (hA : IsTarget A) (hcard : Fintype.card V = 99) :
    W5 A false true false true true true true false false false = 166320 := by
  have h := flip1 hA hcard true false true true true true false false false
  have hR : R5 false false true true false false true true true = 166320 := by decide
  rw [hR, W5_ttfttttfff hA hcard] at h
  linarith

theorem W5_ftftttftff (hA : IsTarget A) (hcard : Fintype.card V = 99) :
    W5 A false true false true true true false true false false = 166320 := by
  have h := flip1 hA hcard true false true true true false true false false
  have hR : R5 true false true true false false true true false = 166320 := by decide
  rw [hR, W5_ttftttftff hA hcard] at h
  linarith

theorem W5_ftftttfftf (hA : IsTarget A) (hcard : Fintype.card V = 99) :
    W5 A false true false true true true false false true false = 166320 := by
  have h := flip1 hA hcard true false true true true false false true false
  have hR : R5 false true true true false false true true false = 166320 := by decide
  rw [hR, W5_ttftttfftf hA hcard] at h
  linarith

theorem W5_ftftttffft (hA : IsTarget A) (hcard : Fintype.card V = 99) :
    W5 A false true false true true true false false false true = 332640 := by
  have h := flip1 hA hcard true false true true true false false false true
  have hR : R5 false false true true true false true true false = 349272 := by decide
  rw [hR, W5_ttftttffft hA hcard] at h
  linarith

theorem W5_ftfttfttff (hA : IsTarget A) (hcard : Fintype.card V = 99) :
    W5 A false true false true true false true true false false = 166320 := by
  have h := flip1 hA hcard true false true true false true true false false
  have hR : R5 true false true true false false false true true = 166320 := by decide
  rw [hR, W5_ttfttfttff hA hcard] at h
  linarith

theorem W5_ftfttftftf (hA : IsTarget A) (hcard : Fintype.card V = 99) :
    W5 A false true false true true false true false true false = 0 := by
  have h := flip1 hA hcard true false true true false true false true false
  have hR : R5 false true true true false false false true true = 0 := by decide
  rw [hR, W5_ttfttftftf hA hcard] at h
  linarith

theorem W5_ftfttftfft (hA : IsTarget A) (hcard : Fintype.card V = 99) :
    W5 A false true false true true false true false false true = 166320 := by
  have h := flip1 hA hcard true false true true false true false false true
  have hR : R5 false false true true true false false true true = 166320 := by decide
  rw [hR, W5_ttfttftfft hA hcard] at h
  linarith

theorem W5_ftfttffttf (hA : IsTarget A) (hcard : Fintype.card V = 99) :
    W5 A false true false true true false false true true false = 166320 := by
  have h := flip1 hA hcard true false true true false false true true false
  have hR : R5 true true true true false false false true false = 166320 := by decide
  rw [hR, W5_ttfttffttf hA hcard] at h
  linarith

theorem W5_ftfttfftft (hA : IsTarget A) (hcard : Fintype.card V = 99) :
    W5 A false true false true true false false true false true = 166320 := by
  have h := flip1 hA hcard true false true true false false true false true
  have hR : R5 true false true true true false false true false = 182952 := by decide
  rw [hR, W5_ttfttfftft hA hcard] at h
  linarith

theorem W5_ftfttffftt (hA : IsTarget A) (hcard : Fintype.card V = 99) :
    W5 A false true false true true false false false true true = 182952 := by
  have h := flip1 hA hcard true false true true false false false true true
  have hR : R5 false true true true true false false true false = 182952 := by decide
  rw [hR, W5_ttfttffftt hA hcard] at h
  linarith

theorem W5_ftftftttff (hA : IsTarget A) (hcard : Fintype.card V = 99) :
    W5 A false true false true false true true true false false = 332640 := by
  have h := flip1 hA hcard true false true false true true true false false
  have hR : R5 true false true false false false true true true = 349272 := by decide
  rw [hR, W5_ttftftttff hA hcard] at h
  linarith

theorem W5_ftftfttftf (hA : IsTarget A) (hcard : Fintype.card V = 99) :
    W5 A false true false true false true true false true false = 166320 := by
  have h := flip1 hA hcard true false true false true true false true false
  have hR : R5 false true true false false false true true true = 166320 := by decide
  rw [hR, W5_ttftfttftf hA hcard] at h
  linarith

theorem W5_ftftfttfft (hA : IsTarget A) (hcard : Fintype.card V = 99) :
    W5 A false true false true false true true false false true = 166320 := by
  have h := flip1 hA hcard true false true false true true false false true
  have hR : R5 false false true false true false true true true = 166320 := by decide
  rw [hR, W5_ttftfttfft hA hcard] at h
  linarith

theorem W5_ftftftfttf (hA : IsTarget A) (hcard : Fintype.card V = 99) :
    W5 A false true false true false true false true true false = 166320 := by
  have h := flip1 hA hcard true false true false true false true true false
  have hR : R5 true true true false false false true true false = 182952 := by decide
  rw [hR, W5_ttftftfttf hA hcard] at h
  linarith

theorem W5_ftftftftft (hA : IsTarget A) (hcard : Fintype.card V = 99) :
    W5 A false true false true false true false true false true = 166320 := by
  have h := flip1 hA hcard true false true false true false true false true
  have hR : R5 true false true false true false true true false = 166320 := by decide
  rw [hR, W5_ttftftftft hA hcard] at h
  linarith

theorem W5_ftftftfftt (hA : IsTarget A) (hcard : Fintype.card V = 99) :
    W5 A false true false true false true false false true true = 166320 := by
  have h := flip1 hA hcard true false true false true false false true true
  have hR : R5 false true true false true false true true false = 182952 := by decide
  rw [hR, W5_ttftftfftt hA hcard] at h
  linarith

theorem W5_ftftfftttf (hA : IsTarget A) (hcard : Fintype.card V = 99) :
    W5 A false true false true false false true true true false = 182952 := by
  have h := flip1 hA hcard true false true false false true true true false
  have hR : R5 true true true false false false false true true = 182952 := by decide
  rw [hR, W5_ttftfftttf hA hcard] at h
  linarith

theorem W5_ftftffttft (hA : IsTarget A) (hcard : Fintype.card V = 99) :
    W5 A false true false true false false true true false true = 166320 := by
  have h := flip1 hA hcard true false true false false true true false true
  have hR : R5 true false true false true false false true true = 182952 := by decide
  rw [hR, W5_ttftffttft hA hcard] at h
  linarith

theorem W5_ftftfftftt (hA : IsTarget A) (hcard : Fintype.card V = 99) :
    W5 A false true false true false false true false true true = 166320 := by
  have h := flip1 hA hcard true false true false false true false true true
  have hR : R5 false true true false true false false true true = 166320 := by decide
  rw [hR, W5_ttftfftftt hA hcard] at h
  linarith

theorem W5_ftftfffttt (hA : IsTarget A) (hcard : Fintype.card V = 99) :
    W5 A false true false true false false false true true true = 0 := by
  have h := flip1 hA hcard true false true false false false true true true
  have hR : R5 true true true false true false false true false = 0 := by decide
  rw [hR, W5_ttftfffttt hA hcard] at h
  linarith

theorem W5_ftffttttff (hA : IsTarget A) (hcard : Fintype.card V = 99) :
    W5 A false true false false true true true true false false = 182952 := by
  have h := flip1 hA hcard true false false true true true true false false
  have hR : R5 true false true true false false true false true = 182952 := by decide
  rw [hR, W5_ttffttttff hA hcard] at h
  linarith

theorem W5_ftfftttftf (hA : IsTarget A) (hcard : Fintype.card V = 99) :
    W5 A false true false false true true true false true false = 182952 := by
  have h := flip1 hA hcard true false false true true true false true false
  have hR : R5 false true true true false false true false true = 182952 := by decide
  rw [hR, W5_ttfftttftf hA hcard] at h
  linarith

theorem W5_ftfftttfft (hA : IsTarget A) (hcard : Fintype.card V = 99) :
    W5 A false true false false true true true false false true = 166320 := by
  have h := flip1 hA hcard true false false true true true false false true
  have hR : R5 false false true true true false true false true = 182952 := by decide
  rw [hR, W5_ttfftttfft hA hcard] at h
  linarith

theorem W5_ftffttfttf (hA : IsTarget A) (hcard : Fintype.card V = 99) :
    W5 A false true false false true true false true true false = 166320 := by
  have h := flip1 hA hcard true false false true true false true true false
  have hR : R5 true true true true false false true false false = 166320 := by decide
  rw [hR, W5_ttffttfttf hA hcard] at h
  linarith

theorem W5_ftffttftft (hA : IsTarget A) (hcard : Fintype.card V = 99) :
    W5 A false true false false true true false true false true = 182952 := by
  have h := flip1 hA hcard true false false true true false true false true
  have hR : R5 true false true true true false true false false = 182952 := by decide
  rw [hR, W5_ttffttftft hA hcard] at h
  linarith

theorem W5_ftffttfftt (hA : IsTarget A) (hcard : Fintype.card V = 99) :
    W5 A false true false false true true false false true true = 166320 := by
  have h := flip1 hA hcard true false false true true false false true true
  have hR : R5 false true true true true false true false false = 182952 := by decide
  rw [hR, W5_ttffttfftt hA hcard] at h
  linarith

theorem W5_ftfftftttf (hA : IsTarget A) (hcard : Fintype.card V = 99) :
    W5 A false true false false true false true true true false = 166320 := by
  have h := flip1 hA hcard true false false true false true true true false
  have hR : R5 true true true true false false false false true = 166320 := by decide
  rw [hR, W5_ttfftftttf hA hcard] at h
  linarith

theorem W5_ftfftfttft (hA : IsTarget A) (hcard : Fintype.card V = 99) :
    W5 A false true false false true false true true false true = 166320 := by
  have h := flip1 hA hcard true false false true false true true false true
  have hR : R5 true false true true true false false false true = 182952 := by decide
  rw [hR, W5_ttfftfttft hA hcard] at h
  linarith

theorem W5_ftfftftftt (hA : IsTarget A) (hcard : Fintype.card V = 99) :
    W5 A false true false false true false true false true true = 182952 := by
  have h := flip1 hA hcard true false false true false true false true true
  have hR : R5 false true true true true false false false true = 182952 := by decide
  rw [hR, W5_ttfftftftt hA hcard] at h
  linarith

theorem W5_ftfftffttt (hA : IsTarget A) (hcard : Fintype.card V = 99) :
    W5 A false true false false true false false true true true = 166320 := by
  have h := flip1 hA hcard true false false true false false true true true
  have hR : R5 true true true true true false false false false = 182952 := by decide
  rw [hR, W5_ttfftffttt hA hcard] at h
  linarith

theorem W5_ftfffttttf (hA : IsTarget A) (hcard : Fintype.card V = 99) :
    W5 A false true false false false true true true true false = 166320 := by
  have h := flip1 hA hcard true false false false true true true true false
  have hR : R5 true true true false false false true false true = 166320 := by decide
  rw [hR, W5_ttfffttttf hA hcard] at h
  linarith

theorem W5_ftffftttft (hA : IsTarget A) (hcard : Fintype.card V = 99) :
    W5 A false true false false false true true true false true = 166320 := by
  have h := flip1 hA hcard true false false false true true true false true
  have hR : R5 true false true false true false true false true = 182952 := by decide
  rw [hR, W5_ttffftttft hA hcard] at h
  linarith

theorem W5_ftfffttftt (hA : IsTarget A) (hcard : Fintype.card V = 99) :
    W5 A false true false false false true true false true true = 166320 := by
  have h := flip1 hA hcard true false false false true true false true true
  have hR : R5 false true true false true false true false true = 182952 := by decide
  rw [hR, W5_ttfffttftt hA hcard] at h
  linarith

theorem W5_ftffftfttt (hA : IsTarget A) (hcard : Fintype.card V = 99) :
    W5 A false true false false false true false true true true = 182952 := by
  have h := flip1 hA hcard true false false false true false true true true
  have hR : R5 true true true false true false true false false = 199584 := by decide
  rw [hR, W5_ttffftfttt hA hcard] at h
  linarith

theorem W5_ftfffftttt (hA : IsTarget A) (hcard : Fintype.card V = 99) :
    W5 A false true false false false false true true true true = 182952 := by
  have h := flip1 hA hcard true false false false false true true true true
  have hR : R5 true true true false true false false false true = 199584 := by decide
  rw [hR, W5_ttfffftttt hA hcard] at h
  linarith

theorem W5_fftttttfff (hA : IsTarget A) (hcard : Fintype.card V = 99) :
    W5 A false false true true true true true false false false = 166320 := by
  have h := flip1 hA hcard false true true true true true false false false
  have hR : R5 false false false true false true true true true = 166320 := by decide
  rw [hR, W5_tftttttfff hA hcard] at h
  linarith

theorem W5_ffttttftff (hA : IsTarget A) (hcard : Fintype.card V = 99) :
    W5 A false false true true true true false true false false = 166320 := by
  have h := flip1 hA hcard false true true true true false true false false
  have hR : R5 true false false true false true true true false = 166320 := by decide
  rw [hR, W5_tfttttftff hA hcard] at h
  linarith

theorem W5_ffttttfftf (hA : IsTarget A) (hcard : Fintype.card V = 99) :
    W5 A false false true true true true false false true false = 332640 := by
  have h := flip1 hA hcard false true true true true false false true false
  have hR : R5 false true false true false true true true false = 349272 := by decide
  rw [hR, W5_tfttttfftf hA hcard] at h
  linarith

theorem W5_ffttttffft (hA : IsTarget A) (hcard : Fintype.card V = 99) :
    W5 A false false true true true true false false false true = 166320 := by
  have h := flip1 hA hcard false true true true true false false false true
  have hR : R5 false false false true true true true true false = 166320 := by decide
  rw [hR, W5_tfttttffft hA hcard] at h
  linarith

theorem W5_fftttfttff (hA : IsTarget A) (hcard : Fintype.card V = 99) :
    W5 A false false true true true false true true false false = 332640 := by
  have h := flip1 hA hcard false true true true false true true false false
  have hR : R5 true false false true false true false true true = 349272 := by decide
  rw [hR, W5_tftttfttff hA hcard] at h
  linarith

theorem W5_fftttftftf (hA : IsTarget A) (hcard : Fintype.card V = 99) :
    W5 A false false true true true false true false true false = 166320 := by
  have h := flip1 hA hcard false true true true false true false true false
  have hR : R5 false true false true false true false true true = 166320 := by decide
  rw [hR, W5_tftttftftf hA hcard] at h
  linarith

theorem W5_fftttftfft (hA : IsTarget A) (hcard : Fintype.card V = 99) :
    W5 A false false true true true false true false false true = 166320 := by
  have h := flip1 hA hcard false true true true false true false false true
  have hR : R5 false false false true true true false true true = 166320 := by decide
  rw [hR, W5_tftttftfft hA hcard] at h
  linarith

theorem W5_fftttffttf (hA : IsTarget A) (hcard : Fintype.card V = 99) :
    W5 A false false true true true false false true true false = 166320 := by
  have h := flip1 hA hcard false true true true false false true true false
  have hR : R5 true true false true false true false true false = 166320 := by decide
  rw [hR, W5_tftttffttf hA hcard] at h
  linarith

theorem W5_fftttfftft (hA : IsTarget A) (hcard : Fintype.card V = 99) :
    W5 A false false true true true false false true false true = 166320 := by
  have h := flip1 hA hcard false true true true false false true false true
  have hR : R5 true false false true true true false true false = 182952 := by decide
  rw [hR, W5_tftttfftft hA hcard] at h
  linarith

theorem W5_fftttffftt (hA : IsTarget A) (hcard : Fintype.card V = 99) :
    W5 A false false true true true false false false true true = 166320 := by
  have h := flip1 hA hcard false true true true false false false true true
  have hR : R5 false true false true true true false true false = 182952 := by decide
  rw [hR, W5_tftttffftt hA hcard] at h
  linarith

theorem W5_ffttftttff (hA : IsTarget A) (hcard : Fintype.card V = 99) :
    W5 A false false true true false true true true false false = 166320 := by
  have h := flip1 hA hcard false true true false true true true false false
  have hR : R5 true false false false false true true true true = 166320 := by decide
  rw [hR, W5_tfttftttff hA hcard] at h
  linarith

theorem W5_ffttfttftf (hA : IsTarget A) (hcard : Fintype.card V = 99) :
    W5 A false false true true false true true false true false = 166320 := by
  have h := flip1 hA hcard false true true false true true false true false
  have hR : R5 false true false false false true true true true = 166320 := by decide
  rw [hR, W5_tfttfttftf hA hcard] at h
  linarith

theorem W5_ffttfttfft (hA : IsTarget A) (hcard : Fintype.card V = 99) :
    W5 A false false true true false true true false false true = 0 := by
  have h := flip1 hA hcard false true true false true true false false true
  have hR : R5 false false false false true true true true true = 0 := by decide
  rw [hR, W5_tfttfttfft hA hcard] at h
  linarith

theorem W5_ffttftfttf (hA : IsTarget A) (hcard : Fintype.card V = 99) :
    W5 A false false true true false true false true true false = 166320 := by
  have h := flip1 hA hcard false true true false true false true true false
  have hR : R5 true true false false false true true true false = 182952 := by decide
  rw [hR, W5_tfttftfttf hA hcard] at h
  linarith

theorem W5_ffttftftft (hA : IsTarget A) (hcard : Fintype.card V = 99) :
    W5 A false false true true false true false true false true = 166320 := by
  have h := flip1 hA hcard false true true false true false true false true
  have hR : R5 true false false false true true true true false = 166320 := by decide
  rw [hR, W5_tfttftftft hA hcard] at h
  linarith

theorem W5_ffttftfftt (hA : IsTarget A) (hcard : Fintype.card V = 99) :
    W5 A false false true true false true false false true true = 182952 := by
  have h := flip1 hA hcard false true true false true false false true true
  have hR : R5 false true false false true true true true false = 182952 := by decide
  rw [hR, W5_tfttftfftt hA hcard] at h
  linarith

theorem W5_ffttfftttf (hA : IsTarget A) (hcard : Fintype.card V = 99) :
    W5 A false false true true false false true true true false = 166320 := by
  have h := flip1 hA hcard false true true false false true true true false
  have hR : R5 true true false false false true false true true = 182952 := by decide
  rw [hR, W5_tfttfftttf hA hcard] at h
  linarith

theorem W5_ffttffttft (hA : IsTarget A) (hcard : Fintype.card V = 99) :
    W5 A false false true true false false true true false true = 182952 := by
  have h := flip1 hA hcard false true true false false true true false true
  have hR : R5 true false false false true true false true true = 182952 := by decide
  rw [hR, W5_tfttffttft hA hcard] at h
  linarith

theorem W5_ffttfftftt (hA : IsTarget A) (hcard : Fintype.card V = 99) :
    W5 A false false true true false false true false true true = 166320 := by
  have h := flip1 hA hcard false true true false false true false true true
  have hR : R5 false true false false true true false true true = 166320 := by decide
  rw [hR, W5_tfttfftftt hA hcard] at h
  linarith

theorem W5_ffttfffttt (hA : IsTarget A) (hcard : Fintype.card V = 99) :
    W5 A false false true true false false false true true true = 0 := by
  have h := flip1 hA hcard false true true false false false true true true
  have hR : R5 true true false false true true false true false = 0 := by decide
  rw [hR, W5_tfttfffttt hA hcard] at h
  linarith

theorem W5_fftfttttff (hA : IsTarget A) (hcard : Fintype.card V = 99) :
    W5 A false false true false true true true true false false = 182952 := by
  have h := flip1 hA hcard false true false true true true true false false
  have hR : R5 true false false true false true true false true = 182952 := by decide
  rw [hR, W5_tftfttttff hA hcard] at h
  linarith

theorem W5_fftftttftf (hA : IsTarget A) (hcard : Fintype.card V = 99) :
    W5 A false false true false true true true false true false = 166320 := by
  have h := flip1 hA hcard false true false true true true false true false
  have hR : R5 false true false true false true true false true = 182952 := by decide
  rw [hR, W5_tftftttftf hA hcard] at h
  linarith

theorem W5_fftftttfft (hA : IsTarget A) (hcard : Fintype.card V = 99) :
    W5 A false false true false true true true false false true = 182952 := by
  have h := flip1 hA hcard false true false true true true false false true
  have hR : R5 false false false true true true true false true = 182952 := by decide
  rw [hR, W5_tftftttfft hA hcard] at h
  linarith

theorem W5_fftfttfttf (hA : IsTarget A) (hcard : Fintype.card V = 99) :
    W5 A false false true false true true false true true false = 182952 := by
  have h := flip1 hA hcard false true false true true false true true false
  have hR : R5 true true false true false true true false false = 182952 := by decide
  rw [hR, W5_tftfttfttf hA hcard] at h
  linarith

theorem W5_fftfttftft (hA : IsTarget A) (hcard : Fintype.card V = 99) :
    W5 A false false true false true true false true false true = 166320 := by
  have h := flip1 hA hcard false true false true true false true false true
  have hR : R5 true false false true true true true false false = 166320 := by decide
  rw [hR, W5_tftfttftft hA hcard] at h
  linarith

theorem W5_fftfttfftt (hA : IsTarget A) (hcard : Fintype.card V = 99) :
    W5 A false false true false true true false false true true = 166320 := by
  have h := flip1 hA hcard false true false true true false false true true
  have hR : R5 false true false true true true true false false = 182952 := by decide
  rw [hR, W5_tftfttfftt hA hcard] at h
  linarith

theorem W5_fftftftttf (hA : IsTarget A) (hcard : Fintype.card V = 99) :
    W5 A false false true false true false true true true false = 166320 := by
  have h := flip1 hA hcard false true false true false true true true false
  have hR : R5 true true false true false true false false true = 182952 := by decide
  rw [hR, W5_tftftftttf hA hcard] at h
  linarith

theorem W5_fftftfttft (hA : IsTarget A) (hcard : Fintype.card V = 99) :
    W5 A false false true false true false true true false true = 166320 := by
  have h := flip1 hA hcard false true false true false true true false true
  have hR : R5 true false false true true true false false true = 166320 := by decide
  rw [hR, W5_tftftfttft hA hcard] at h
  linarith

theorem W5_fftftftftt (hA : IsTarget A) (hcard : Fintype.card V = 99) :
    W5 A false false true false true false true false true true = 166320 := by
  have h := flip1 hA hcard false true false true false true false true true
  have hR : R5 false true false true true true false false true = 182952 := by decide
  rw [hR, W5_tftftftftt hA hcard] at h
  linarith

theorem W5_fftftffttt (hA : IsTarget A) (hcard : Fintype.card V = 99) :
    W5 A false false true false true false false true true true = 182952 := by
  have h := flip1 hA hcard false true false true false false true true true
  have hR : R5 true true false true true true false false false = 199584 := by decide
  rw [hR, W5_tftftffttt hA hcard] at h
  linarith

theorem W5_fftffttttf (hA : IsTarget A) (hcard : Fintype.card V = 99) :
    W5 A false false true false false true true true true false = 166320 := by
  have h := flip1 hA hcard false true false false true true true true false
  have hR : R5 true true false false false true true false true = 182952 := by decide
  rw [hR, W5_tftffttttf hA hcard] at h
  linarith

theorem W5_fftfftttft (hA : IsTarget A) (hcard : Fintype.card V = 99) :
    W5 A false false true false false true true true false true = 166320 := by
  have h := flip1 hA hcard false true false false true true true false true
  have hR : R5 true false false false true true true false true = 166320 := by decide
  rw [hR, W5_tftfftttft hA hcard] at h
  linarith

theorem W5_fftffttftt (hA : IsTarget A) (hcard : Fintype.card V = 99) :
    W5 A false false true false false true true false true true = 182952 := by
  have h := flip1 hA hcard false true false false true true false true true
  have hR : R5 false true false false true true true false true = 182952 := by decide
  rw [hR, W5_tftffttftt hA hcard] at h
  linarith

theorem W5_fftfftfttt (hA : IsTarget A) (hcard : Fintype.card V = 99) :
    W5 A false false true false false true false true true true = 166320 := by
  have h := flip1 hA hcard false true false false true false true true true
  have hR : R5 true true false false true true true false false = 182952 := by decide
  rw [hR, W5_tftfftfttt hA hcard] at h
  linarith

theorem W5_fftffftttt (hA : IsTarget A) (hcard : Fintype.card V = 99) :
    W5 A false false true false false false true true true true = 182952 := by
  have h := flip1 hA hcard false true false false false true true true true
  have hR : R5 true true false false true true false false true = 199584 := by decide
  rw [hR, W5_tftffftttt hA hcard] at h
  linarith

theorem W5_ffftttttff (hA : IsTarget A) (hcard : Fintype.card V = 99) :
    W5 A false false false true true true true true false false = 166320 := by
  have h := flip1 hA hcard false false true true true true true false false
  have hR : R5 true false false true false false true true true = 182952 := by decide
  rw [hR, W5_tfftttttff hA hcard] at h
  linarith

theorem W5_fffttttftf (hA : IsTarget A) (hcard : Fintype.card V = 99) :
    W5 A false false false true true true true false true false = 182952 := by
  have h := flip1 hA hcard false false true true true true false true false
  have hR : R5 false true false true false false true true true = 182952 := by decide
  rw [hR, W5_tffttttftf hA hcard] at h
  linarith

theorem W5_fffttttfft (hA : IsTarget A) (hcard : Fintype.card V = 99) :
    W5 A false false false true true true true false false true = 182952 := by
  have h := flip1 hA hcard false false true true true true false false true
  have hR : R5 false false false true true false true true true = 182952 := by decide
  rw [hR, W5_tffttttfft hA hcard] at h
  linarith

theorem W5_ffftttfttf (hA : IsTarget A) (hcard : Fintype.card V = 99) :
    W5 A false false false true true true false true true false = 166320 := by
  have h := flip1 hA hcard false false true true true false true true false
  have hR : R5 true true false true false false true true false = 182952 := by decide
  rw [hR, W5_tfftttfttf hA hcard] at h
  linarith

theorem W5_ffftttftft (hA : IsTarget A) (hcard : Fintype.card V = 99) :
    W5 A false false false true true true false true false true = 166320 := by
  have h := flip1 hA hcard false false true true true false true false true
  have hR : R5 true false false true true false true true false = 182952 := by decide
  rw [hR, W5_tfftttftft hA hcard] at h
  linarith

theorem W5_ffftttfftt (hA : IsTarget A) (hcard : Fintype.card V = 99) :
    W5 A false false false true true true false false true true = 166320 := by
  have h := flip1 hA hcard false false true true true false false true true
  have hR : R5 false true false true true false true true false = 166320 := by decide
  rw [hR, W5_tfftttfftt hA hcard] at h
  linarith

theorem W5_fffttftttf (hA : IsTarget A) (hcard : Fintype.card V = 99) :
    W5 A false false false true true false true true true false = 182952 := by
  have h := flip1 hA hcard false false true true false true true true false
  have hR : R5 true true false true false false false true true = 182952 := by decide
  rw [hR, W5_tffttftttf hA hcard] at h
  linarith

theorem W5_fffttfttft (hA : IsTarget A) (hcard : Fintype.card V = 99) :
    W5 A false false false true true false true true false true = 166320 := by
  have h := flip1 hA hcard false false true true false true true false true
  have hR : R5 true false false true true false false true true = 182952 := by decide
  rw [hR, W5_tffttfttft hA hcard] at h
  linarith

theorem W5_fffttftftt (hA : IsTarget A) (hcard : Fintype.card V = 99) :
    W5 A false false false true true false true false true true = 166320 := by
  have h := flip1 hA hcard false false true true false true false true true
  have hR : R5 false true false true true false false true true = 166320 := by decide
  rw [hR, W5_tffttftftt hA hcard] at h
  linarith

theorem W5_fffttffttt (hA : IsTarget A) (hcard : Fintype.card V = 99) :
    W5 A false false false true true false false true true true = 182952 := by
  have h := flip1 hA hcard false false true true false false true true true
  have hR : R5 true true false true true false false true false = 199584 := by decide
  rw [hR, W5_tffttffttt hA hcard] at h
  linarith

theorem W5_ffftfttttf (hA : IsTarget A) (hcard : Fintype.card V = 99) :
    W5 A false false false true false true true true true false = 166320 := by
  have h := flip1 hA hcard false false true false true true true true false
  have hR : R5 true true false false false false true true true = 182952 := by decide
  rw [hR, W5_tfftfttttf hA hcard] at h
  linarith

theorem W5_ffftftttft (hA : IsTarget A) (hcard : Fintype.card V = 99) :
    W5 A false false false true false true true true false true = 182952 := by
  have h := flip1 hA hcard false false true false true true true false true
  have hR : R5 true false false false true false true true true = 182952 := by decide
  rw [hR, W5_tfftftttft hA hcard] at h
  linarith

theorem W5_ffftfttftt (hA : IsTarget A) (hcard : Fintype.card V = 99) :
    W5 A false false false true false true true false true true = 166320 := by
  have h := flip1 hA hcard false false true false true true false true true
  have hR : R5 false true false false true false true true true = 166320 := by decide
  rw [hR, W5_tfftfttftt hA hcard] at h
  linarith

theorem W5_ffftftfttt (hA : IsTarget A) (hcard : Fintype.card V = 99) :
    W5 A false false false true false true false true true true = 182952 := by
  have h := flip1 hA hcard false false true false true false true true true
  have hR : R5 true true false false true false true true false = 199584 := by decide
  rw [hR, W5_tfftftfttt hA hcard] at h
  linarith

theorem W5_ffftfftttt (hA : IsTarget A) (hcard : Fintype.card V = 99) :
    W5 A false false false true false false true true true true = 166320 := by
  have h := flip1 hA hcard false false true false false true true true true
  have hR : R5 true true false false true false false true true = 182952 := by decide
  rw [hR, W5_tfftfftttt hA hcard] at h
  linarith

theorem W5_fffftttttf (hA : IsTarget A) (hcard : Fintype.card V = 99) :
    W5 A false false false false true true true true true false = 0 := by
  have h := flip1 hA hcard false false false true true true true true false
  have hR : R5 true true false true false false true false true = 0 := by decide
  rw [hR, W5_tffftttttf hA hcard] at h
  linarith

theorem W5_ffffttttft (hA : IsTarget A) (hcard : Fintype.card V = 99) :
    W5 A false false false false true true true true false true = 0 := by
  have h := flip1 hA hcard false false false true true true true false true
  have hR : R5 true false false true true false true false true = 0 := by decide
  rw [hR, W5_tfffttttft hA hcard] at h
  linarith

theorem W5_fffftttftt (hA : IsTarget A) (hcard : Fintype.card V = 99) :
    W5 A false false false false true true true false true true = 0 := by
  have h := flip1 hA hcard false false false true true true false true true
  have hR : R5 false true false true true false true false true = 0 := by decide
  rw [hR, W5_tffftttftt hA hcard] at h
  linarith

theorem W5_ffffttfttt (hA : IsTarget A) (hcard : Fintype.card V = 99) :
    W5 A false false false false true true false true true true = 0 := by
  have h := flip1 hA hcard false false false true true false true true true
  have hR : R5 true true false true true false true false false = 0 := by decide
  rw [hR, W5_tfffttfttt hA hcard] at h
  linarith

theorem W5_fffftftttt (hA : IsTarget A) (hcard : Fintype.card V = 99) :
    W5 A false false false false true false true true true true = 0 := by
  have h := flip1 hA hcard false false false true false true true true true
  have hR : R5 true true false true true false false false true = 0 := by decide
  rw [hR, W5_tffftftttt hA hcard] at h
  linarith

theorem W5_fffffttttt (hA : IsTarget A) (hcard : Fintype.card V = 99) :
    W5 A false false false false false true true true true true = 0 := by
  have h := flip1 hA hcard false false false false true true true true true
  have hR : R5 true true false false true false true false true = 0 := by decide
  rw [hR, W5_tffffttttt hA hcard] at h
  linarith

end Conway99LP.L5
