import Mathlib
import ShortVector
import LPDefs
import LPSmall4a
import LPSmall4b

/-!
# Layer 4 of the signed vectors, part (c): the 64 pattern counts

`W_xxxxxx` (`x = t/f` for the pairs `ab, ac, ad, bc, bd, cd`; `t` = adjacent) is the number of
ordered 4-tuples of pairwise distinct vertices with the given adjacency pattern.  Each is obtained
from a pattern with one more adjacent pair by one of the identities `flip1 … flip6`, starting from
`W_K4`.  (Generated file: the values are `|Aut|` times the number of induced subgraphs of the
corresponding type: C4 `8 * 2079`, paw `2 * 8316`, triangle + vertex `6 * 13860`, claw `6 * 27720`,
P4 `2 * 91476`, P3 + vertex `2 * 507276`, 2K2 `8 * 126819`, K2 + 2 vertices `4 * 1517670`,
empty `24 * 1469160`; K4 and the diamond do not occur.)
-/

namespace Conway99LP.L4

open Conway99

variable {V : Type*} [Fintype V] [DecidableEq V] {A : Matrix V V ℤ}

theorem W_tttttt (hA : IsTarget A) (hcard : Fintype.card V = 99) :
    W A true true true true true true = 0 := W_K4 hA hcard

theorem W_tttttf (hA : IsTarget A) (hcard : Fintype.card V = 99) :
    W A true true true true true false = 0 := by
  have h := flip6 hA hcard true true true true true
  have hR : R true true true true true = 0 := by decide
  rw [hR, W_tttttt hA hcard] at h
  linarith

theorem W_ttttft (hA : IsTarget A) (hcard : Fintype.card V = 99) :
    W A true true true true false true = 0 := by
  have h := flip5 hA hcard true true true true true
  have hR : R true true true true true = 0 := by decide
  rw [hR, W_tttttt hA hcard] at h
  linarith

theorem W_tttftt (hA : IsTarget A) (hcard : Fintype.card V = 99) :
    W A true true true false true true = 0 := by
  have h := flip4 hA hcard true true true true true
  have hR : R true true true true true = 0 := by decide
  rw [hR, W_tttttt hA hcard] at h
  linarith

theorem W_ttfttt (hA : IsTarget A) (hcard : Fintype.card V = 99) :
    W A true true false true true true = 0 := by
  have h := flip3 hA hcard true true true true true
  have hR : R true true true true true = 0 := by decide
  rw [hR, W_tttttt hA hcard] at h
  linarith

theorem W_tftttt (hA : IsTarget A) (hcard : Fintype.card V = 99) :
    W A true false true true true true = 0 := by
  have h := flip2 hA hcard true true true true true
  have hR : R true true true true true = 0 := by decide
  rw [hR, W_tttttt hA hcard] at h
  linarith

theorem W_fttttt (hA : IsTarget A) (hcard : Fintype.card V = 99) :
    W A false true true true true true = 0 := by
  have h := flip1 hA hcard true true true true true
  have hR : R true true true true true = 0 := by decide
  rw [hR, W_tttttt hA hcard] at h
  linarith

theorem W_ttttff (hA : IsTarget A) (hcard : Fintype.card V = 99) :
    W A true true true true false false = 16632 := by
  have h := flip5 hA hcard true true true true false
  have hR : R true true true true false = 16632 := by decide
  rw [hR, W_tttttf hA hcard] at h
  linarith

theorem W_tttftf (hA : IsTarget A) (hcard : Fintype.card V = 99) :
    W A true true true false true false = 16632 := by
  have h := flip4 hA hcard true true true true false
  have hR : R true true true true false = 16632 := by decide
  rw [hR, W_tttttf hA hcard] at h
  linarith

theorem W_tttfft (hA : IsTarget A) (hcard : Fintype.card V = 99) :
    W A true true true false false true = 16632 := by
  have h := flip4 hA hcard true true true false true
  have hR : R true true true false true = 16632 := by decide
  rw [hR, W_ttttft hA hcard] at h
  linarith

theorem W_ttfttf (hA : IsTarget A) (hcard : Fintype.card V = 99) :
    W A true true false true true false = 16632 := by
  have h := flip3 hA hcard true true true true false
  have hR : R true true true true false = 16632 := by decide
  rw [hR, W_tttttf hA hcard] at h
  linarith

theorem W_ttftft (hA : IsTarget A) (hcard : Fintype.card V = 99) :
    W A true true false true false true = 16632 := by
  have h := flip3 hA hcard true true true false true
  have hR : R true true false true true = 16632 := by decide
  rw [hR, W_ttttft hA hcard] at h
  linarith

theorem W_ttfftt (hA : IsTarget A) (hcard : Fintype.card V = 99) :
    W A true true false false true true = 16632 := by
  have h := flip3 hA hcard true true false true true
  have hR : R false true true true true = 16632 := by decide
  rw [hR, W_tttftt hA hcard] at h
  linarith

theorem W_tftttf (hA : IsTarget A) (hcard : Fintype.card V = 99) :
    W A true false true true true false = 16632 := by
  have h := flip2 hA hcard true true true true false
  have hR : R true true true true false = 16632 := by decide
  rw [hR, W_tttttf hA hcard] at h
  linarith

theorem W_tfttft (hA : IsTarget A) (hcard : Fintype.card V = 99) :
    W A true false true true false true = 16632 := by
  have h := flip2 hA hcard true true true false true
  have hR : R false true true true true = 16632 := by decide
  rw [hR, W_ttttft hA hcard] at h
  linarith

theorem W_tftftt (hA : IsTarget A) (hcard : Fintype.card V = 99) :
    W A true false true false true true = 16632 := by
  have h := flip2 hA hcard true true false true true
  have hR : R true true false true true = 16632 := by decide
  rw [hR, W_tttftt hA hcard] at h
  linarith

theorem W_tffttt (hA : IsTarget A) (hcard : Fintype.card V = 99) :
    W A true false false true true true = 16632 := by
  have h := flip2 hA hcard true false true true true
  have hR : R true true true false true = 16632 := by decide
  rw [hR, W_ttfttt hA hcard] at h
  linarith

theorem W_fttttf (hA : IsTarget A) (hcard : Fintype.card V = 99) :
    W A false true true true true false = 16632 := by
  have h := flip1 hA hcard true true true true false
  have hR : R false true true true true = 16632 := by decide
  rw [hR, W_tttttf hA hcard] at h
  linarith

theorem W_ftttft (hA : IsTarget A) (hcard : Fintype.card V = 99) :
    W A false true true true false true = 16632 := by
  have h := flip1 hA hcard true true true false true
  have hR : R true true true true false = 16632 := by decide
  rw [hR, W_ttttft hA hcard] at h
  linarith

theorem W_fttftt (hA : IsTarget A) (hcard : Fintype.card V = 99) :
    W A false true true false true true = 16632 := by
  have h := flip1 hA hcard true true false true true
  have hR : R true true false true true = 16632 := by decide
  rw [hR, W_tttftt hA hcard] at h
  linarith

theorem W_ftfttt (hA : IsTarget A) (hcard : Fintype.card V = 99) :
    W A false true false true true true = 16632 := by
  have h := flip1 hA hcard true false true true true
  have hR : R true true true false true = 16632 := by decide
  rw [hR, W_ttfttt hA hcard] at h
  linarith

theorem W_fftttt (hA : IsTarget A) (hcard : Fintype.card V = 99) :
    W A false false true true true true = 16632 := by
  have h := flip1 hA hcard false true true true true
  have hR : R true false true true true = 16632 := by decide
  rw [hR, W_tftttt hA hcard] at h
  linarith

theorem W_tttfff (hA : IsTarget A) (hcard : Fintype.card V = 99) :
    W A true true true false false false = 166320 := by
  have h := flip4 hA hcard true true true false false
  have hR : R true true true false false = 182952 := by decide
  rw [hR, W_ttttff hA hcard] at h
  linarith

theorem W_ttftff (hA : IsTarget A) (hcard : Fintype.card V = 99) :
    W A true true false true false false = 83160 := by
  have h := flip3 hA hcard true true true false false
  have hR : R true true false true false = 99792 := by decide
  rw [hR, W_ttttff hA hcard] at h
  linarith

theorem W_ttfftf (hA : IsTarget A) (hcard : Fintype.card V = 99) :
    W A true true false false true false = 182952 := by
  have h := flip3 hA hcard true true false true false
  have hR : R false true true true false = 199584 := by decide
  rw [hR, W_tttftf hA hcard] at h
  linarith

theorem W_ttffft (hA : IsTarget A) (hcard : Fintype.card V = 99) :
    W A true true false false false true = 182952 := by
  have h := flip3 hA hcard true true false false true
  have hR : R false true false true true = 199584 := by decide
  rw [hR, W_tttfft hA hcard] at h
  linarith

theorem W_tfttff (hA : IsTarget A) (hcard : Fintype.card V = 99) :
    W A true false true true false false = 182952 := by
  have h := flip2 hA hcard true true true false false
  have hR : R false true true true false = 199584 := by decide
  rw [hR, W_ttttff hA hcard] at h
  linarith

theorem W_tftftf (hA : IsTarget A) (hcard : Fintype.card V = 99) :
    W A true false true false true false = 83160 := by
  have h := flip2 hA hcard true true false true false
  have hR : R true true false true false = 99792 := by decide
  rw [hR, W_tttftf hA hcard] at h
  linarith

theorem W_tftfft (hA : IsTarget A) (hcard : Fintype.card V = 99) :
    W A true false true false false true = 182952 := by
  have h := flip2 hA hcard true true false false true
  have hR : R false true false true true = 199584 := by decide
  rw [hR, W_tttfft hA hcard] at h
  linarith

theorem W_tffttf (hA : IsTarget A) (hcard : Fintype.card V = 99) :
    W A true false false true true false = 166320 := by
  have h := flip2 hA hcard true false true true false
  have hR : R true true true false false = 182952 := by decide
  rw [hR, W_ttfttf hA hcard] at h
  linarith

theorem W_tfftft (hA : IsTarget A) (hcard : Fintype.card V = 99) :
    W A true false false true false true = 182952 := by
  have h := flip2 hA hcard true false true false true
  have hR : R false true true false true = 199584 := by decide
  rw [hR, W_ttftft hA hcard] at h
  linarith

theorem W_tffftt (hA : IsTarget A) (hcard : Fintype.card V = 99) :
    W A true false false false true true = 182952 := by
  have h := flip2 hA hcard true false false true true
  have hR : R true true false false true = 199584 := by decide
  rw [hR, W_ttfftt hA hcard] at h
  linarith

theorem W_ftttff (hA : IsTarget A) (hcard : Fintype.card V = 99) :
    W A false true true true false false = 182952 := by
  have h := flip1 hA hcard true true true false false
  have hR : R false true true true false = 199584 := by decide
  rw [hR, W_ttttff hA hcard] at h
  linarith

theorem W_fttftf (hA : IsTarget A) (hcard : Fintype.card V = 99) :
    W A false true true false true false = 182952 := by
  have h := flip1 hA hcard true true false true false
  have hR : R false true false true true = 199584 := by decide
  rw [hR, W_tttftf hA hcard] at h
  linarith

theorem W_fttfft (hA : IsTarget A) (hcard : Fintype.card V = 99) :
    W A false true true false false true = 83160 := by
  have h := flip1 hA hcard true true false false true
  have hR : R true true false true false = 99792 := by decide
  rw [hR, W_tttfft hA hcard] at h
  linarith

theorem W_ftfttf (hA : IsTarget A) (hcard : Fintype.card V = 99) :
    W A false true false true true false = 182952 := by
  have h := flip1 hA hcard true false true true false
  have hR : R false true true false true = 199584 := by decide
  rw [hR, W_ttfttf hA hcard] at h
  linarith

theorem W_ftftft (hA : IsTarget A) (hcard : Fintype.card V = 99) :
    W A false true false true false true = 166320 := by
  have h := flip1 hA hcard true false true false true
  have hR : R true true true false false = 182952 := by decide
  rw [hR, W_ttftft hA hcard] at h
  linarith

theorem W_ftfftt (hA : IsTarget A) (hcard : Fintype.card V = 99) :
    W A false true false false true true = 182952 := by
  have h := flip1 hA hcard true false false true true
  have hR : R true true false false true = 199584 := by decide
  rw [hR, W_ttfftt hA hcard] at h
  linarith

theorem W_fftttf (hA : IsTarget A) (hcard : Fintype.card V = 99) :
    W A false false true true true false = 182952 := by
  have h := flip1 hA hcard false true true true false
  have hR : R false false true true true = 199584 := by decide
  rw [hR, W_tftttf hA hcard] at h
  linarith

theorem W_ffttft (hA : IsTarget A) (hcard : Fintype.card V = 99) :
    W A false false true true false true = 182952 := by
  have h := flip1 hA hcard false true true false true
  have hR : R true false true true false = 199584 := by decide
  rw [hR, W_tfttft hA hcard] at h
  linarith

theorem W_fftftt (hA : IsTarget A) (hcard : Fintype.card V = 99) :
    W A false false true false true true = 166320 := by
  have h := flip1 hA hcard false true false true true
  have hR : R true false false true true = 182952 := by decide
  rw [hR, W_tftftt hA hcard] at h
  linarith

theorem W_fffttt (hA : IsTarget A) (hcard : Fintype.card V = 99) :
    W A false false false true true true = 83160 := by
  have h := flip1 hA hcard false false true true true
  have hR : R true false true false true = 99792 := by decide
  rw [hR, W_tffttt hA hcard] at h
  linarith

theorem W_ttffff (hA : IsTarget A) (hcard : Fintype.card V = 99) :
    W A true true false false false false = 1014552 := by
  have h := flip3 hA hcard true true false false false
  have hR : R false true false true false = 1180872 := by decide
  rw [hR, W_tttfff hA hcard] at h
  linarith

theorem W_tftfff (hA : IsTarget A) (hcard : Fintype.card V = 99) :
    W A true false true false false false = 1014552 := by
  have h := flip2 hA hcard true true false false false
  have hR : R false true false true false = 1180872 := by decide
  rw [hR, W_tttfff hA hcard] at h
  linarith

theorem W_tfftff (hA : IsTarget A) (hcard : Fintype.card V = 99) :
    W A true false false true false false = 1014552 := by
  have h := flip2 hA hcard true false true false false
  have hR : R false true true false false = 1097712 := by decide
  rw [hR, W_ttftff hA hcard] at h
  linarith

theorem W_tffftf (hA : IsTarget A) (hcard : Fintype.card V = 99) :
    W A true false false false true false = 1014552 := by
  have h := flip2 hA hcard true false false true false
  have hR : R true true false false false = 1197504 := by decide
  rw [hR, W_ttfftf hA hcard] at h
  linarith

theorem W_tfffft (hA : IsTarget A) (hcard : Fintype.card V = 99) :
    W A true false false false false true = 1014552 := by
  have h := flip2 hA hcard true false false false true
  have hR : R false true false false true = 1197504 := by decide
  rw [hR, W_ttffft hA hcard] at h
  linarith

theorem W_fttfff (hA : IsTarget A) (hcard : Fintype.card V = 99) :
    W A false true true false false false = 1014552 := by
  have h := flip1 hA hcard true true false false false
  have hR : R false true false true false = 1180872 := by decide
  rw [hR, W_tttfff hA hcard] at h
  linarith

theorem W_ftftff (hA : IsTarget A) (hcard : Fintype.card V = 99) :
    W A false true false true false false = 1014552 := by
  have h := flip1 hA hcard true false true false false
  have hR : R false true true false false = 1097712 := by decide
  rw [hR, W_ttftff hA hcard] at h
  linarith

theorem W_ftfftf (hA : IsTarget A) (hcard : Fintype.card V = 99) :
    W A false true false false true false = 1014552 := by
  have h := flip1 hA hcard true false false true false
  have hR : R false true false false true = 1197504 := by decide
  rw [hR, W_ttfftf hA hcard] at h
  linarith

theorem W_ftffft (hA : IsTarget A) (hcard : Fintype.card V = 99) :
    W A false true false false false true = 1014552 := by
  have h := flip1 hA hcard true false false false true
  have hR : R true true false false false = 1197504 := by decide
  rw [hR, W_ttffft hA hcard] at h
  linarith

theorem W_ffttff (hA : IsTarget A) (hcard : Fintype.card V = 99) :
    W A false false true true false false = 1014552 := by
  have h := flip1 hA hcard false true true false false
  have hR : R false false true true false = 1197504 := by decide
  rw [hR, W_tfttff hA hcard] at h
  linarith

theorem W_fftftf (hA : IsTarget A) (hcard : Fintype.card V = 99) :
    W A false false true false true false = 1014552 := by
  have h := flip1 hA hcard false true false true false
  have hR : R false false false true true = 1097712 := by decide
  rw [hR, W_tftftf hA hcard] at h
  linarith

theorem W_fftfft (hA : IsTarget A) (hcard : Fintype.card V = 99) :
    W A false false true false false true = 1014552 := by
  have h := flip1 hA hcard false true false false true
  have hR : R true false false true false = 1197504 := by decide
  rw [hR, W_tftfft hA hcard] at h
  linarith

theorem W_fffttf (hA : IsTarget A) (hcard : Fintype.card V = 99) :
    W A false false false true true false = 1014552 := by
  have h := flip1 hA hcard false false true true false
  have hR : R false false true false true = 1180872 := by decide
  rw [hR, W_tffttf hA hcard] at h
  linarith

theorem W_ffftft (hA : IsTarget A) (hcard : Fintype.card V = 99) :
    W A false false false true false true = 1014552 := by
  have h := flip1 hA hcard false false true false true
  have hR : R true false true false false = 1197504 := by decide
  rw [hR, W_tfftft hA hcard] at h
  linarith

theorem W_fffftt (hA : IsTarget A) (hcard : Fintype.card V = 99) :
    W A false false false false true true = 1014552 := by
  have h := flip1 hA hcard false false false true true
  have hR : R true false false false true = 1197504 := by decide
  rw [hR, W_tffftt hA hcard] at h
  linarith

theorem W_tfffff (hA : IsTarget A) (hcard : Fintype.card V = 99) :
    W A true false false false false false = 6070680 := by
  have h := flip2 hA hcard true false false false false
  have hR : R false true false false false = 7085232 := by decide
  rw [hR, W_ttffff hA hcard] at h
  linarith

theorem W_ftffff (hA : IsTarget A) (hcard : Fintype.card V = 99) :
    W A false true false false false false = 6070680 := by
  have h := flip1 hA hcard true false false false false
  have hR : R false true false false false = 7085232 := by decide
  rw [hR, W_ttffff hA hcard] at h
  linarith

theorem W_fftfff (hA : IsTarget A) (hcard : Fintype.card V = 99) :
    W A false false true false false false = 6070680 := by
  have h := flip1 hA hcard false true false false false
  have hR : R false false false true false = 7085232 := by decide
  rw [hR, W_tftfff hA hcard] at h
  linarith

theorem W_ffftff (hA : IsTarget A) (hcard : Fintype.card V = 99) :
    W A false false false true false false = 6070680 := by
  have h := flip1 hA hcard false false true false false
  have hR : R false false true false false = 7085232 := by decide
  rw [hR, W_tfftff hA hcard] at h
  linarith

theorem W_fffftf (hA : IsTarget A) (hcard : Fintype.card V = 99) :
    W A false false false false true false = 6070680 := by
  have h := flip1 hA hcard false false false true false
  have hR : R false false false false true = 7085232 := by decide
  rw [hR, W_tffftf hA hcard] at h
  linarith

theorem W_ffffft (hA : IsTarget A) (hcard : Fintype.card V = 99) :
    W A false false false false false true = 6070680 := by
  have h := flip1 hA hcard false false false false true
  have hR : R true false false false false = 7085232 := by decide
  rw [hR, W_tfffft hA hcard] at h
  linarith

theorem W_ffffff (hA : IsTarget A) (hcard : Fintype.card V = 99) :
    W A false false false false false false = 35259840 := by
  have h := flip1 hA hcard false false false false false
  have hR : R false false false false false = 41330520 := by decide
  rw [hR, W_tfffff hA hcard] at h
  linarith

end Conway99LP.L4
