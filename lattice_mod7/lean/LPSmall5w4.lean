import Mathlib
import ShortVector
import LPDefs
import LPSmall4a
import LPSmall4b
import LPSmall5a
import LPSmall5b
import LPSmall5c
import LPSmall5w3

/-!
# Layer 5 of the signed vectors: the pattern counts with 6 non-adjacent pairs

`W5_x…x` (`x = t/f` for the pairs `ab, ac, ad, ae, bc, bd, be, cd, ce, de`; `t` = adjacent) is the
number of ordered 5-tuples of pairwise distinct vertices with the given adjacency pattern.  Each
is obtained from the pattern with its first non-adjacent pair made adjacent, by one of the
identities `flip1 … flip10`.  (Generated file.)
-/

namespace Conway99LP.L5

open Conway99 Conway99LP.L4

variable {V : Type*} [Fintype V] [DecidableEq V] {A : Matrix V V ℤ}

theorem W5_ttttffffff (hA : IsTarget A) (hcard : Fintype.card V = 99) :
    W5 A true true true true false false false false false false = 1330560 := by
  have h := flip5 hA hcard true true true true false false false false false
  have hR : R5 true true true true false false false false false = 1496880 := by decide
  rw [hR, W5_tttttfffff hA hcard] at h
  linarith

theorem W5_tttftfffff (hA : IsTarget A) (hcard : Fintype.card V = 99) :
    W5 A true true true false true false false false false false = 831600 := by
  have h := flip4 hA hcard true true true true false false false false false
  have hR : R5 true false true false false true false true false = 997920 := by decide
  rw [hR, W5_tttttfffff hA hcard] at h
  linarith

theorem W5_tttfftffff (hA : IsTarget A) (hcard : Fintype.card V = 99) :
    W5 A true true true false false true false false false false = 831600 := by
  have h := flip4 hA hcard true true true false true false false false false
  have hR : R5 false true true false false true false true false = 997920 := by decide
  rw [hR, W5_ttttftffff hA hcard] at h
  linarith

theorem W5_tttffftfff (hA : IsTarget A) (hcard : Fintype.card V = 99) :
    W5 A true true true false false false true false false false = 1663200 := by
  have h := flip4 hA hcard true true true false false true false false false
  have hR : R5 false false true true false true false true false = 1829520 := by decide
  rw [hR, W5_ttttfftfff hA hcard] at h
  linarith

theorem W5_tttfffftff (hA : IsTarget A) (hcard : Fintype.card V = 99) :
    W5 A true true true false false false false true false false = 831600 := by
  have h := flip4 hA hcard true true true false false false true false false
  have hR : R5 false false true false true true false true false = 997920 := by decide
  rw [hR, W5_ttttffftff hA hcard] at h
  linarith

theorem W5_tttffffftf (hA : IsTarget A) (hcard : Fintype.card V = 99) :
    W5 A true true true false false false false false true false = 1663200 := by
  have h := flip4 hA hcard true true true false false false false true false
  have hR : R5 false false true false false true true true false = 1829520 := by decide
  rw [hR, W5_ttttfffftf hA hcard] at h
  linarith

theorem W5_tttfffffft (hA : IsTarget A) (hcard : Fintype.card V = 99) :
    W5 A true true true false false false false false false true = 1663200 := by
  have h := flip4 hA hcard true true true false false false false false true
  have hR : R5 false false true false false true false true true = 1829520 := by decide
  rw [hR, W5_ttttffffft hA hcard] at h
  linarith

theorem W5_ttfttfffff (hA : IsTarget A) (hcard : Fintype.card V = 99) :
    W5 A true true false true true false false false false false = 831600 := by
  have h := flip3 hA hcard true true true true false false false false false
  have hR : R5 true false true false false true false true false = 997920 := by decide
  rw [hR, W5_tttttfffff hA hcard] at h
  linarith

theorem W5_ttftftffff (hA : IsTarget A) (hcard : Fintype.card V = 99) :
    W5 A true true false true false true false false false false = 1663200 := by
  have h := flip3 hA hcard true true true false true false false false false
  have hR : R5 false false true true false true false true false = 1829520 := by decide
  rw [hR, W5_ttttftffff hA hcard] at h
  linarith

theorem W5_ttftfftfff (hA : IsTarget A) (hcard : Fintype.card V = 99) :
    W5 A true true false true false false true false false false = 831600 := by
  have h := flip3 hA hcard true true true false false true false false false
  have hR : R5 false true true false false true false true false = 997920 := by decide
  rw [hR, W5_ttttfftfff hA hcard] at h
  linarith

theorem W5_ttftffftff (hA : IsTarget A) (hcard : Fintype.card V = 99) :
    W5 A true true false true false false false true false false = 1663200 := by
  have h := flip3 hA hcard true true true false false false true false false
  have hR : R5 false false true false false true true true false = 1829520 := by decide
  rw [hR, W5_ttttffftff hA hcard] at h
  linarith

theorem W5_ttftfffftf (hA : IsTarget A) (hcard : Fintype.card V = 99) :
    W5 A true true false true false false false false true false = 831600 := by
  have h := flip3 hA hcard true true true false false false false true false
  have hR : R5 false false true false true true false true false = 997920 := by decide
  rw [hR, W5_ttttfffftf hA hcard] at h
  linarith

theorem W5_ttftffffft (hA : IsTarget A) (hcard : Fintype.card V = 99) :
    W5 A true true false true false false false false false true = 1663200 := by
  have h := flip3 hA hcard true true true false false false false false true
  have hR : R5 false false true false false true false true true = 1829520 := by decide
  rw [hR, W5_ttttffffft hA hcard] at h
  linarith

theorem W5_ttffttffff (hA : IsTarget A) (hcard : Fintype.card V = 99) :
    W5 A true true false false true true false false false false = 831600 := by
  have h := flip3 hA hcard true true false true true false false false false
  have hR : R5 true false true true false true false false false = 831600 := by decide
  rw [hR, W5_tttfttffff hA hcard] at h
  linarith

theorem W5_ttfftftfff (hA : IsTarget A) (hcard : Fintype.card V = 99) :
    W5 A true true false false true false true false false false = 831600 := by
  have h := flip3 hA hcard true true false true false true false false false
  have hR : R5 true true true false false true false false false = 1014552 := by decide
  rw [hR, W5_tttftftfff hA hcard] at h
  linarith

theorem W5_ttfftfftff (hA : IsTarget A) (hcard : Fintype.card V = 99) :
    W5 A true true false false true false false true false false = 831600 := by
  have h := flip3 hA hcard true true false true false false true false false
  have hR : R5 true false true false false true true false false = 831600 := by decide
  rw [hR, W5_tttftfftff hA hcard] at h
  linarith

theorem W5_ttfftffftf (hA : IsTarget A) (hcard : Fintype.card V = 99) :
    W5 A true true false false true false false false true false = 831600 := by
  have h := flip3 hA hcard true true false true false false false true false
  have hR : R5 true false true false true true false false false = 1014552 := by decide
  rw [hR, W5_tttftffftf hA hcard] at h
  linarith

theorem W5_ttfftfffft (hA : IsTarget A) (hcard : Fintype.card V = 99) :
    W5 A true true false false true false false false false true = 665280 := by
  have h := flip3 hA hcard true true false true false false false false true
  have hR : R5 true false true false false true false false true = 831600 := by decide
  rw [hR, W5_tttftfffft hA hcard] at h
  linarith

theorem W5_ttfffttfff (hA : IsTarget A) (hcard : Fintype.card V = 99) :
    W5 A true true false false false true true false false false = 1663200 := by
  have h := flip3 hA hcard true true false false true true false false false
  have hR : R5 false true true true false true false false false = 1846152 := by decide
  rw [hR, W5_tttffttfff hA hcard] at h
  linarith

theorem W5_ttffftftff (hA : IsTarget A) (hcard : Fintype.card V = 99) :
    W5 A true true false false false true false true false false = 848232 := by
  have h := flip3 hA hcard true true false false true false true false false
  have hR : R5 false false true true false true true false false = 848232 := by decide
  rw [hR, W5_tttfftftff hA hcard] at h
  linarith

theorem W5_ttffftfftf (hA : IsTarget A) (hcard : Fintype.card V = 99) :
    W5 A true true false false false true false false true false = 1679832 := by
  have h := flip3 hA hcard true true false false true false false true false
  have hR : R5 false false true true true true false false false = 1846152 := by decide
  rw [hR, W5_tttfftfftf hA hcard] at h
  linarith

theorem W5_ttffftffft (hA : IsTarget A) (hcard : Fintype.card V = 99) :
    W5 A true true false false false true false false false true = 1679832 := by
  have h := flip3 hA hcard true true false false true false false false true
  have hR : R5 false false true true false true false false true = 1862784 := by decide
  rw [hR, W5_tttfftffft hA hcard] at h
  linarith

theorem W5_ttffffttff (hA : IsTarget A) (hcard : Fintype.card V = 99) :
    W5 A true true false false false false true true false false = 1679832 := by
  have h := flip3 hA hcard true true false false false true true false false
  have hR : R5 false true true false false true true false false = 1846152 := by decide
  rw [hR, W5_tttfffttff hA hcard] at h
  linarith

theorem W5_ttfffftftf (hA : IsTarget A) (hcard : Fintype.card V = 99) :
    W5 A true true false false false false true false true false = 848232 := by
  have h := flip3 hA hcard true true false false false true false true false
  have hR : R5 false true true false true true false false false = 1014552 := by decide
  rw [hR, W5_tttffftftf hA hcard] at h
  linarith

theorem W5_ttfffftfft (hA : IsTarget A) (hcard : Fintype.card V = 99) :
    W5 A true true false false false false true false false true = 1679832 := by
  have h := flip3 hA hcard true true false false false true false false true
  have hR : R5 false true true false false true false false true = 1846152 := by decide
  rw [hR, W5_tttffftfft hA hcard] at h
  linarith

theorem W5_ttfffffttf (hA : IsTarget A) (hcard : Fintype.card V = 99) :
    W5 A true true false false false false false true true false = 1663200 := by
  have h := flip3 hA hcard true true false false false false true true false
  have hR : R5 false false true false true true true false false = 1846152 := by decide
  rw [hR, W5_tttffffttf hA hcard] at h
  linarith

theorem W5_ttffffftft (hA : IsTarget A) (hcard : Fintype.card V = 99) :
    W5 A true true false false false false false true false true = 1679832 := by
  have h := flip3 hA hcard true true false false false false true false true
  have hR : R5 false false true false false true true false true = 1862784 := by decide
  rw [hR, W5_tttfffftft hA hcard] at h
  linarith

theorem W5_ttfffffftt (hA : IsTarget A) (hcard : Fintype.card V = 99) :
    W5 A true true false false false false false false true true = 1679832 := by
  have h := flip3 hA hcard true true false false false false false true true
  have hR : R5 false false true false true true false false true = 1846152 := by decide
  rw [hR, W5_tttffffftt hA hcard] at h
  linarith

theorem W5_tftttfffff (hA : IsTarget A) (hcard : Fintype.card V = 99) :
    W5 A true false true true true false false false false false = 1663200 := by
  have h := flip2 hA hcard true true true true false false false false false
  have hR : R5 false false true true false true false true false = 1829520 := by decide
  rw [hR, W5_tttttfffff hA hcard] at h
  linarith

theorem W5_tfttftffff (hA : IsTarget A) (hcard : Fintype.card V = 99) :
    W5 A true false true true false true false false false false = 831600 := by
  have h := flip2 hA hcard true true true false true false false false false
  have hR : R5 true false true false false true false true false = 997920 := by decide
  rw [hR, W5_ttttftffff hA hcard] at h
  linarith

theorem W5_tfttfftfff (hA : IsTarget A) (hcard : Fintype.card V = 99) :
    W5 A true false true true false false true false false false = 831600 := by
  have h := flip2 hA hcard true true true false false true false false false
  have hR : R5 false true true false false true false true false = 997920 := by decide
  rw [hR, W5_ttttfftfff hA hcard] at h
  linarith

theorem W5_tfttffftff (hA : IsTarget A) (hcard : Fintype.card V = 99) :
    W5 A true false true true false false false true false false = 1663200 := by
  have h := flip2 hA hcard true true true false false false true false false
  have hR : R5 false false true false false true true true false = 1829520 := by decide
  rw [hR, W5_ttttffftff hA hcard] at h
  linarith

theorem W5_tfttfffftf (hA : IsTarget A) (hcard : Fintype.card V = 99) :
    W5 A true false true true false false false false true false = 1663200 := by
  have h := flip2 hA hcard true true true false false false false true false
  have hR : R5 false false true false false true false true true = 1829520 := by decide
  rw [hR, W5_ttttfffftf hA hcard] at h
  linarith

theorem W5_tfttffffft (hA : IsTarget A) (hcard : Fintype.card V = 99) :
    W5 A true false true true false false false false false true = 831600 := by
  have h := flip2 hA hcard true true true false false false false false true
  have hR : R5 false false true false true true false true false = 997920 := by decide
  rw [hR, W5_ttttffffft hA hcard] at h
  linarith

theorem W5_tftfttffff (hA : IsTarget A) (hcard : Fintype.card V = 99) :
    W5 A true false true false true true false false false false = 831600 := by
  have h := flip2 hA hcard true true false true true false false false false
  have hR : R5 true false true true false true false false false = 831600 := by decide
  rw [hR, W5_tttfttffff hA hcard] at h
  linarith

theorem W5_tftftftfff (hA : IsTarget A) (hcard : Fintype.card V = 99) :
    W5 A true false true false true false true false false false = 1663200 := by
  have h := flip2 hA hcard true true false true false true false false false
  have hR : R5 false true true true false true false false false = 1846152 := by decide
  rw [hR, W5_tttftftfff hA hcard] at h
  linarith

theorem W5_tftftfftff (hA : IsTarget A) (hcard : Fintype.card V = 99) :
    W5 A true false true false true false false true false false = 848232 := by
  have h := flip2 hA hcard true true false true false false true false false
  have hR : R5 false false true true false true true false false = 848232 := by decide
  rw [hR, W5_tttftfftff hA hcard] at h
  linarith

theorem W5_tftftffftf (hA : IsTarget A) (hcard : Fintype.card V = 99) :
    W5 A true false true false true false false false true false = 1679832 := by
  have h := flip2 hA hcard true true false true false false false true false
  have hR : R5 false false true true false true false false true = 1862784 := by decide
  rw [hR, W5_tttftffftf hA hcard] at h
  linarith

theorem W5_tftftfffft (hA : IsTarget A) (hcard : Fintype.card V = 99) :
    W5 A true false true false true false false false false true = 1679832 := by
  have h := flip2 hA hcard true true false true false false false false true
  have hR : R5 false false true true true true false false false = 1846152 := by decide
  rw [hR, W5_tttftfffft hA hcard] at h
  linarith

theorem W5_tftffttfff (hA : IsTarget A) (hcard : Fintype.card V = 99) :
    W5 A true false true false false true true false false false = 831600 := by
  have h := flip2 hA hcard true true false false true true false false false
  have hR : R5 true true true false false true false false false = 1014552 := by decide
  rw [hR, W5_tttffttfff hA hcard] at h
  linarith

theorem W5_tftfftftff (hA : IsTarget A) (hcard : Fintype.card V = 99) :
    W5 A true false true false false true false true false false = 831600 := by
  have h := flip2 hA hcard true true false false true false true false false
  have hR : R5 true false true false false true true false false = 831600 := by decide
  rw [hR, W5_tttfftftff hA hcard] at h
  linarith

theorem W5_tftfftfftf (hA : IsTarget A) (hcard : Fintype.card V = 99) :
    W5 A true false true false false true false false true false = 665280 := by
  have h := flip2 hA hcard true true false false true false false true false
  have hR : R5 true false true false false true false false true = 831600 := by decide
  rw [hR, W5_tttfftfftf hA hcard] at h
  linarith

theorem W5_tftfftffft (hA : IsTarget A) (hcard : Fintype.card V = 99) :
    W5 A true false true false false true false false false true = 831600 := by
  have h := flip2 hA hcard true true false false true false false false true
  have hR : R5 true false true false true true false false false = 1014552 := by decide
  rw [hR, W5_tttfftffft hA hcard] at h
  linarith

theorem W5_tftfffttff (hA : IsTarget A) (hcard : Fintype.card V = 99) :
    W5 A true false true false false false true true false false = 1679832 := by
  have h := flip2 hA hcard true true false false false true true false false
  have hR : R5 false true true false false true true false false = 1846152 := by decide
  rw [hR, W5_tttfffttff hA hcard] at h
  linarith

theorem W5_tftffftftf (hA : IsTarget A) (hcard : Fintype.card V = 99) :
    W5 A true false true false false false true false true false = 1679832 := by
  have h := flip2 hA hcard true true false false false true false true false
  have hR : R5 false true true false false true false false true = 1846152 := by decide
  rw [hR, W5_tttffftftf hA hcard] at h
  linarith

theorem W5_tftffftfft (hA : IsTarget A) (hcard : Fintype.card V = 99) :
    W5 A true false true false false false true false false true = 848232 := by
  have h := flip2 hA hcard true true false false false true false false true
  have hR : R5 false true true false true true false false false = 1014552 := by decide
  rw [hR, W5_tttffftfft hA hcard] at h
  linarith

theorem W5_tftffffttf (hA : IsTarget A) (hcard : Fintype.card V = 99) :
    W5 A true false true false false false false true true false = 1679832 := by
  have h := flip2 hA hcard true true false false false false true true false
  have hR : R5 false false true false false true true false true = 1862784 := by decide
  rw [hR, W5_tttffffttf hA hcard] at h
  linarith

theorem W5_tftfffftft (hA : IsTarget A) (hcard : Fintype.card V = 99) :
    W5 A true false true false false false false true false true = 1663200 := by
  have h := flip2 hA hcard true true false false false false true false true
  have hR : R5 false false true false true true true false false = 1846152 := by decide
  rw [hR, W5_tttfffftft hA hcard] at h
  linarith

theorem W5_tftffffftt (hA : IsTarget A) (hcard : Fintype.card V = 99) :
    W5 A true false true false false false false false true true = 1679832 := by
  have h := flip2 hA hcard true true false false false false false true true
  have hR : R5 false false true false true true false false true = 1846152 := by decide
  rw [hR, W5_tttffffftt hA hcard] at h
  linarith

theorem W5_tfftttffff (hA : IsTarget A) (hcard : Fintype.card V = 99) :
    W5 A true false false true true true false false false false = 1663200 := by
  have h := flip2 hA hcard true false true true true false false false false
  have hR : R5 true false true true false false false true false = 1846152 := by decide
  rw [hR, W5_ttftttffff hA hcard] at h
  linarith

theorem W5_tffttftfff (hA : IsTarget A) (hcard : Fintype.card V = 99) :
    W5 A true false false true true false true false false false = 831600 := by
  have h := flip2 hA hcard true false true true false true false false false
  have hR : R5 false true true true false false false true false = 831600 := by decide
  rw [hR, W5_ttfttftfff hA hcard] at h
  linarith

theorem W5_tffttfftff (hA : IsTarget A) (hcard : Fintype.card V = 99) :
    W5 A true false false true true false false true false false = 1679832 := by
  have h := flip2 hA hcard true false true true false false true false false
  have hR : R5 false false true true false false true true false = 1862784 := by decide
  rw [hR, W5_ttfttfftff hA hcard] at h
  linarith

theorem W5_tffttffftf (hA : IsTarget A) (hcard : Fintype.card V = 99) :
    W5 A true false false true true false false false true false = 848232 := by
  have h := flip2 hA hcard true false true true false false false true false
  have hR : R5 false false true true false false false true true = 848232 := by decide
  rw [hR, W5_ttfttffftf hA hcard] at h
  linarith

theorem W5_tffttfffft (hA : IsTarget A) (hcard : Fintype.card V = 99) :
    W5 A true false false true true false false false false true = 1679832 := by
  have h := flip2 hA hcard true false true true false false false false true
  have hR : R5 false false true true true false false true false = 1846152 := by decide
  rw [hR, W5_ttfttfffft hA hcard] at h
  linarith

theorem W5_tfftfttfff (hA : IsTarget A) (hcard : Fintype.card V = 99) :
    W5 A true false false true false true true false false false = 831600 := by
  have h := flip2 hA hcard true false true false true true false false false
  have hR : R5 true true true false false false false true false = 1014552 := by decide
  rw [hR, W5_ttftfttfff hA hcard] at h
  linarith

theorem W5_tfftftftff (hA : IsTarget A) (hcard : Fintype.card V = 99) :
    W5 A true false false true false true false true false false = 1679832 := by
  have h := flip2 hA hcard true false true false true false true false false
  have hR : R5 true false true false false false true true false = 1846152 := by decide
  rw [hR, W5_ttftftftff hA hcard] at h
  linarith

theorem W5_tfftftfftf (hA : IsTarget A) (hcard : Fintype.card V = 99) :
    W5 A true false false true false true false false true false = 1679832 := by
  have h := flip2 hA hcard true false true false true false false true false
  have hR : R5 true false true false false false false true true = 1846152 := by decide
  rw [hR, W5_ttftftfftf hA hcard] at h
  linarith

theorem W5_tfftftffft (hA : IsTarget A) (hcard : Fintype.card V = 99) :
    W5 A true false false true false true false false false true = 848232 := by
  have h := flip2 hA hcard true false true false true false false false true
  have hR : R5 true false true false true false false true false = 1014552 := by decide
  rw [hR, W5_ttftftffft hA hcard] at h
  linarith

theorem W5_tfftffttff (hA : IsTarget A) (hcard : Fintype.card V = 99) :
    W5 A true false false true false false true true false false = 665280 := by
  have h := flip2 hA hcard true false true false false true true false false
  have hR : R5 false true true false false false true true false = 831600 := by decide
  rw [hR, W5_ttftffttff hA hcard] at h
  linarith

theorem W5_tfftfftftf (hA : IsTarget A) (hcard : Fintype.card V = 99) :
    W5 A true false false true false false true false true false = 831600 := by
  have h := flip2 hA hcard true false true false false true false true false
  have hR : R5 false true true false false false false true true = 831600 := by decide
  rw [hR, W5_ttftfftftf hA hcard] at h
  linarith

theorem W5_tfftfftfft (hA : IsTarget A) (hcard : Fintype.card V = 99) :
    W5 A true false false true false false true false false true = 831600 := by
  have h := flip2 hA hcard true false true false false true false false true
  have hR : R5 false true true false true false false true false = 1014552 := by decide
  rw [hR, W5_ttftfftfft hA hcard] at h
  linarith

theorem W5_tfftfffttf (hA : IsTarget A) (hcard : Fintype.card V = 99) :
    W5 A true false false true false false false true true false = 1679832 := by
  have h := flip2 hA hcard true false true false false false true true false
  have hR : R5 false false true false false false true true true = 1862784 := by decide
  rw [hR, W5_ttftfffttf hA hcard] at h
  linarith

theorem W5_tfftffftft (hA : IsTarget A) (hcard : Fintype.card V = 99) :
    W5 A true false false true false false false true false true = 1679832 := by
  have h := flip2 hA hcard true false true false false false true false true
  have hR : R5 false false true false true false true true false = 1846152 := by decide
  rw [hR, W5_ttftffftft hA hcard] at h
  linarith

theorem W5_tfftfffftt (hA : IsTarget A) (hcard : Fintype.card V = 99) :
    W5 A true false false true false false false false true true = 1663200 := by
  have h := flip2 hA hcard true false true false false false false true true
  have hR : R5 false false true false true false false true true = 1846152 := by decide
  rw [hR, W5_ttftfffftt hA hcard] at h
  linarith

theorem W5_tffftttfff (hA : IsTarget A) (hcard : Fintype.card V = 99) :
    W5 A true false false false true true true false false false = 1330560 := by
  have h := flip2 hA hcard true false false true true true false false false
  have hR : R5 true true true true false false false false false = 1496880 := by decide
  rw [hR, W5_ttfftttfff hA hcard] at h
  linarith

theorem W5_tfffttftff (hA : IsTarget A) (hcard : Fintype.card V = 99) :
    W5 A true false false false true true false true false false = 831600 := by
  have h := flip2 hA hcard true false false true true false true false false
  have hR : R5 true false true true false false true false false = 831600 := by decide
  rw [hR, W5_ttffttftff hA hcard] at h
  linarith

theorem W5_tfffttfftf (hA : IsTarget A) (hcard : Fintype.card V = 99) :
    W5 A true false false false true true false false true false = 1663200 := by
  have h := flip2 hA hcard true false false true true false false true false
  have hR : R5 true false true true false false false false true = 1846152 := by decide
  rw [hR, W5_ttffttfftf hA hcard] at h
  linarith

theorem W5_tfffttffft (hA : IsTarget A) (hcard : Fintype.card V = 99) :
    W5 A true false false false true true false false false true = 1663200 := by
  have h := flip2 hA hcard true false false true true false false false true
  have hR : R5 true false true true true false false false false = 1829520 := by decide
  rw [hR, W5_ttffttffft hA hcard] at h
  linarith

theorem W5_tffftfttff (hA : IsTarget A) (hcard : Fintype.card V = 99) :
    W5 A true false false false true false true true false false = 1663200 := by
  have h := flip2 hA hcard true false false true false true true false false
  have hR : R5 false true true true false false true false false = 1846152 := by decide
  rw [hR, W5_ttfftfttff hA hcard] at h
  linarith

theorem W5_tffftftftf (hA : IsTarget A) (hcard : Fintype.card V = 99) :
    W5 A true false false false true false true false true false = 831600 := by
  have h := flip2 hA hcard true false false true false true false true false
  have hR : R5 false true true true false false false false true = 831600 := by decide
  rw [hR, W5_ttfftftftf hA hcard] at h
  linarith

theorem W5_tffftftfft (hA : IsTarget A) (hcard : Fintype.card V = 99) :
    W5 A true false false false true false true false false true = 1663200 := by
  have h := flip2 hA hcard true false false true false true false false true
  have hR : R5 false true true true true false false false false = 1829520 := by decide
  rw [hR, W5_ttfftftfft hA hcard] at h
  linarith

theorem W5_tffftffttf (hA : IsTarget A) (hcard : Fintype.card V = 99) :
    W5 A true false false false true false false true true false = 1663200 := by
  have h := flip2 hA hcard true false false true false false true true false
  have hR : R5 false false true true false false true false true = 1829520 := by decide
  rw [hR, W5_ttfftffttf hA hcard] at h
  linarith

theorem W5_tffftfftft (hA : IsTarget A) (hcard : Fintype.card V = 99) :
    W5 A true false false false true false false true false true = 1679832 := by
  have h := flip2 hA hcard true false false true false false true false true
  have hR : R5 false false true true true false true false false = 1846152 := by decide
  rw [hR, W5_ttfftfftft hA hcard] at h
  linarith

theorem W5_tffftffftt (hA : IsTarget A) (hcard : Fintype.card V = 99) :
    W5 A true false false false true false false false true true = 1679832 := by
  have h := flip2 hA hcard true false false true false false false true true
  have hR : R5 false false true true true false false false true = 1846152 := by decide
  rw [hR, W5_ttfftffftt hA hcard] at h
  linarith

theorem W5_tfffftttff (hA : IsTarget A) (hcard : Fintype.card V = 99) :
    W5 A true false false false false true true true false false = 1663200 := by
  have h := flip2 hA hcard true false false false true true true false false
  have hR : R5 true true true false false false true false false = 1829520 := by decide
  rw [hR, W5_ttffftttff hA hcard] at h
  linarith

theorem W5_tffffttftf (hA : IsTarget A) (hcard : Fintype.card V = 99) :
    W5 A true false false false false true true false true false = 1663200 := by
  have h := flip2 hA hcard true false false false true true false true false
  have hR : R5 true true true false false false false false true = 1829520 := by decide
  rw [hR, W5_ttfffttftf hA hcard] at h
  linarith

theorem W5_tffffttfft (hA : IsTarget A) (hcard : Fintype.card V = 99) :
    W5 A true false false false false true true false false true = 831600 := by
  have h := flip2 hA hcard true false false false true true false false true
  have hR : R5 true true true false true false false false false = 997920 := by decide
  rw [hR, W5_ttfffttfft hA hcard] at h
  linarith

theorem W5_tfffftfttf (hA : IsTarget A) (hcard : Fintype.card V = 99) :
    W5 A true false false false false true false true true false = 1679832 := by
  have h := flip2 hA hcard true false false false true false true true false
  have hR : R5 true false true false false false true false true = 1846152 := by decide
  rw [hR, W5_ttffftfttf hA hcard] at h
  linarith

theorem W5_tfffftftft (hA : IsTarget A) (hcard : Fintype.card V = 99) :
    W5 A true false false false false true false true false true = 1663200 := by
  have h := flip2 hA hcard true false false false true false true false true
  have hR : R5 true false true false true false true false false = 1829520 := by decide
  rw [hR, W5_ttffftftft hA hcard] at h
  linarith

theorem W5_tfffftfftt (hA : IsTarget A) (hcard : Fintype.card V = 99) :
    W5 A true false false false false true false false true true = 1679832 := by
  have h := flip2 hA hcard true false false false true false false true true
  have hR : R5 true false true false true false false false true = 2012472 := by decide
  rw [hR, W5_ttffftfftt hA hcard] at h
  linarith

theorem W5_tffffftttf (hA : IsTarget A) (hcard : Fintype.card V = 99) :
    W5 A true false false false false false true true true false = 1679832 := by
  have h := flip2 hA hcard true false false false false true true true false
  have hR : R5 false true true false false false true false true = 1846152 := by decide
  rw [hR, W5_ttfffftttf hA hcard] at h
  linarith

theorem W5_tfffffttft (hA : IsTarget A) (hcard : Fintype.card V = 99) :
    W5 A true false false false false false true true false true = 1679832 := by
  have h := flip2 hA hcard true false false false false true true false true
  have hR : R5 false true true false true false true false false = 2012472 := by decide
  rw [hR, W5_ttffffttft hA hcard] at h
  linarith

theorem W5_tffffftftt (hA : IsTarget A) (hcard : Fintype.card V = 99) :
    W5 A true false false false false false true false true true = 1663200 := by
  have h := flip2 hA hcard true false false false false true false true true
  have hR : R5 false true true false true false false false true = 1829520 := by decide
  rw [hR, W5_ttfffftftt hA hcard] at h
  linarith

theorem W5_tffffffttt (hA : IsTarget A) (hcard : Fintype.card V = 99) :
    W5 A true false false false false false false true true true = 665280 := by
  have h := flip2 hA hcard true false false false false false true true true
  have hR : R5 false false true false true false true false true = 831600 := by decide
  rw [hR, W5_ttfffffttt hA hcard] at h
  linarith

theorem W5_fttttfffff (hA : IsTarget A) (hcard : Fintype.card V = 99) :
    W5 A false true true true true false false false false false = 1663200 := by
  have h := flip1 hA hcard true true true true false false false false false
  have hR : R5 false false true true false true false true false = 1829520 := by decide
  rw [hR, W5_tttttfffff hA hcard] at h
  linarith

theorem W5_ftttftffff (hA : IsTarget A) (hcard : Fintype.card V = 99) :
    W5 A false true true true false true false false false false = 1663200 := by
  have h := flip1 hA hcard true true true false true false false false false
  have hR : R5 false false true false false true true true false = 1829520 := by decide
  rw [hR, W5_ttttftffff hA hcard] at h
  linarith

theorem W5_ftttfftfff (hA : IsTarget A) (hcard : Fintype.card V = 99) :
    W5 A false true true true false false true false false false = 1663200 := by
  have h := flip1 hA hcard true true true false false true false false false
  have hR : R5 false false true false false true false true true = 1829520 := by decide
  rw [hR, W5_ttttfftfff hA hcard] at h
  linarith

theorem W5_ftttffftff (hA : IsTarget A) (hcard : Fintype.card V = 99) :
    W5 A false true true true false false false true false false = 831600 := by
  have h := flip1 hA hcard true true true false false false true false false
  have hR : R5 true false true false false true false true false = 997920 := by decide
  rw [hR, W5_ttttffftff hA hcard] at h
  linarith

theorem W5_ftttfffftf (hA : IsTarget A) (hcard : Fintype.card V = 99) :
    W5 A false true true true false false false false true false = 831600 := by
  have h := flip1 hA hcard true true true false false false false true false
  have hR : R5 false true true false false true false true false = 997920 := by decide
  rw [hR, W5_ttttfffftf hA hcard] at h
  linarith

theorem W5_ftttffffft (hA : IsTarget A) (hcard : Fintype.card V = 99) :
    W5 A false true true true false false false false false true = 831600 := by
  have h := flip1 hA hcard true true true false false false false false true
  have hR : R5 false false true false true true false true false = 997920 := by decide
  rw [hR, W5_ttttffffft hA hcard] at h
  linarith

theorem W5_fttfttffff (hA : IsTarget A) (hcard : Fintype.card V = 99) :
    W5 A false true true false true true false false false false = 848232 := by
  have h := flip1 hA hcard true true false true true false false false false
  have hR : R5 false false true true false true true false false = 848232 := by decide
  rw [hR, W5_tttfttffff hA hcard] at h
  linarith

theorem W5_fttftftfff (hA : IsTarget A) (hcard : Fintype.card V = 99) :
    W5 A false true true false true false true false false false = 1679832 := by
  have h := flip1 hA hcard true true false true false true false false false
  have hR : R5 false false true true false true false false true = 1862784 := by decide
  rw [hR, W5_tttftftfff hA hcard] at h
  linarith

theorem W5_fttftfftff (hA : IsTarget A) (hcard : Fintype.card V = 99) :
    W5 A false true true false true false false true false false = 831600 := by
  have h := flip1 hA hcard true true false true false false true false false
  have hR : R5 true false true true false true false false false = 831600 := by decide
  rw [hR, W5_tttftfftff hA hcard] at h
  linarith

theorem W5_fttftffftf (hA : IsTarget A) (hcard : Fintype.card V = 99) :
    W5 A false true true false true false false false true false = 1663200 := by
  have h := flip1 hA hcard true true false true false false false true false
  have hR : R5 false true true true false true false false false = 1846152 := by decide
  rw [hR, W5_tttftffftf hA hcard] at h
  linarith

theorem W5_fttftfffft (hA : IsTarget A) (hcard : Fintype.card V = 99) :
    W5 A false true true false true false false false false true = 1679832 := by
  have h := flip1 hA hcard true true false true false false false false true
  have hR : R5 false false true true true true false false false = 1846152 := by decide
  rw [hR, W5_tttftfffft hA hcard] at h
  linarith

theorem W5_fttffttfff (hA : IsTarget A) (hcard : Fintype.card V = 99) :
    W5 A false true true false false true true false false false = 1679832 := by
  have h := flip1 hA hcard true true false false true true false false false
  have hR : R5 false false true false false true true false true = 1862784 := by decide
  rw [hR, W5_tttffttfff hA hcard] at h
  linarith

theorem W5_fttfftftff (hA : IsTarget A) (hcard : Fintype.card V = 99) :
    W5 A false true true false false true false true false false = 831600 := by
  have h := flip1 hA hcard true true false false true false true false false
  have hR : R5 true false true false false true true false false = 831600 := by decide
  rw [hR, W5_tttfftftff hA hcard] at h
  linarith

theorem W5_fttfftfftf (hA : IsTarget A) (hcard : Fintype.card V = 99) :
    W5 A false true true false false true false false true false = 1679832 := by
  have h := flip1 hA hcard true true false false true false false true false
  have hR : R5 false true true false false true true false false = 1846152 := by decide
  rw [hR, W5_tttfftfftf hA hcard] at h
  linarith

theorem W5_fttfftffft (hA : IsTarget A) (hcard : Fintype.card V = 99) :
    W5 A false true true false false true false false false true = 1663200 := by
  have h := flip1 hA hcard true true false false true false false false true
  have hR : R5 false false true false true true true false false = 1846152 := by decide
  rw [hR, W5_tttfftffft hA hcard] at h
  linarith

theorem W5_fttfffttff (hA : IsTarget A) (hcard : Fintype.card V = 99) :
    W5 A false true true false false false true true false false = 665280 := by
  have h := flip1 hA hcard true true false false false true true false false
  have hR : R5 true false true false false true false false true = 831600 := by decide
  rw [hR, W5_tttfffttff hA hcard] at h
  linarith

theorem W5_fttffftftf (hA : IsTarget A) (hcard : Fintype.card V = 99) :
    W5 A false true true false false false true false true false = 1679832 := by
  have h := flip1 hA hcard true true false false false true false true false
  have hR : R5 false true true false false true false false true = 1846152 := by decide
  rw [hR, W5_tttffftftf hA hcard] at h
  linarith

theorem W5_fttffftfft (hA : IsTarget A) (hcard : Fintype.card V = 99) :
    W5 A false true true false false false true false false true = 1679832 := by
  have h := flip1 hA hcard true true false false false true false false true
  have hR : R5 false false true false true true false false true = 1846152 := by decide
  rw [hR, W5_tttffftfft hA hcard] at h
  linarith

theorem W5_fttffffttf (hA : IsTarget A) (hcard : Fintype.card V = 99) :
    W5 A false true true false false false false true true false = 831600 := by
  have h := flip1 hA hcard true true false false false false true true false
  have hR : R5 true true true false false true false false false = 1014552 := by decide
  rw [hR, W5_tttffffttf hA hcard] at h
  linarith

theorem W5_fttfffftft (hA : IsTarget A) (hcard : Fintype.card V = 99) :
    W5 A false true true false false false false true false true = 831600 := by
  have h := flip1 hA hcard true true false false false false true false true
  have hR : R5 true false true false true true false false false = 1014552 := by decide
  rw [hR, W5_tttfffftft hA hcard] at h
  linarith

theorem W5_fttffffftt (hA : IsTarget A) (hcard : Fintype.card V = 99) :
    W5 A false true true false false false false false true true = 848232 := by
  have h := flip1 hA hcard true true false false false false false true true
  have hR : R5 false true true false true true false false false = 1014552 := by decide
  rw [hR, W5_tttffffftt hA hcard] at h
  linarith

theorem W5_ftftttffff (hA : IsTarget A) (hcard : Fintype.card V = 99) :
    W5 A false true false true true true false false false false = 1679832 := by
  have h := flip1 hA hcard true false true true true false false false false
  have hR : R5 false false true true false false true true false = 1862784 := by decide
  rw [hR, W5_ttftttffff hA hcard] at h
  linarith

theorem W5_ftfttftfff (hA : IsTarget A) (hcard : Fintype.card V = 99) :
    W5 A false true false true true false true false false false = 848232 := by
  have h := flip1 hA hcard true false true true false true false false false
  have hR : R5 false false true true false false false true true = 848232 := by decide
  rw [hR, W5_ttfttftfff hA hcard] at h
  linarith

theorem W5_ftfttfftff (hA : IsTarget A) (hcard : Fintype.card V = 99) :
    W5 A false true false true true false false true false false = 1663200 := by
  have h := flip1 hA hcard true false true true false false true false false
  have hR : R5 true false true true false false false true false = 1846152 := by decide
  rw [hR, W5_ttfttfftff hA hcard] at h
  linarith

theorem W5_ftfttffftf (hA : IsTarget A) (hcard : Fintype.card V = 99) :
    W5 A false true false true true false false false true false = 831600 := by
  have h := flip1 hA hcard true false true true false false false true false
  have hR : R5 false true true true false false false true false = 831600 := by decide
  rw [hR, W5_ttfttffftf hA hcard] at h
  linarith

theorem W5_ftfttfffft (hA : IsTarget A) (hcard : Fintype.card V = 99) :
    W5 A false true false true true false false false false true = 1679832 := by
  have h := flip1 hA hcard true false true true false false false false true
  have hR : R5 false false true true true false false true false = 1846152 := by decide
  rw [hR, W5_ttfttfffft hA hcard] at h
  linarith

theorem W5_ftftfttfff (hA : IsTarget A) (hcard : Fintype.card V = 99) :
    W5 A false true false true false true true false false false = 1679832 := by
  have h := flip1 hA hcard true false true false true true false false false
  have hR : R5 false false true false false false true true true = 1862784 := by decide
  rw [hR, W5_ttftfttfff hA hcard] at h
  linarith

theorem W5_ftftftftff (hA : IsTarget A) (hcard : Fintype.card V = 99) :
    W5 A false true false true false true false true false false = 1679832 := by
  have h := flip1 hA hcard true false true false true false true false false
  have hR : R5 true false true false false false true true false = 1846152 := by decide
  rw [hR, W5_ttftftftff hA hcard] at h
  linarith

theorem W5_ftftftfftf (hA : IsTarget A) (hcard : Fintype.card V = 99) :
    W5 A false true false true false true false false true false = 665280 := by
  have h := flip1 hA hcard true false true false true false false true false
  have hR : R5 false true true false false false true true false = 831600 := by decide
  rw [hR, W5_ttftftfftf hA hcard] at h
  linarith

theorem W5_ftftftffft (hA : IsTarget A) (hcard : Fintype.card V = 99) :
    W5 A false true false true false true false false false true = 1679832 := by
  have h := flip1 hA hcard true false true false true false false false true
  have hR : R5 false false true false true false true true false = 1846152 := by decide
  rw [hR, W5_ttftftffft hA hcard] at h
  linarith

theorem W5_ftftffttff (hA : IsTarget A) (hcard : Fintype.card V = 99) :
    W5 A false true false true false false true true false false = 1679832 := by
  have h := flip1 hA hcard true false true false false true true false false
  have hR : R5 true false true false false false false true true = 1846152 := by decide
  rw [hR, W5_ttftffttff hA hcard] at h
  linarith

theorem W5_ftftfftftf (hA : IsTarget A) (hcard : Fintype.card V = 99) :
    W5 A false true false true false false true false true false = 831600 := by
  have h := flip1 hA hcard true false true false false true false true false
  have hR : R5 false true true false false false false true true = 831600 := by decide
  rw [hR, W5_ttftfftftf hA hcard] at h
  linarith

theorem W5_ftftfftfft (hA : IsTarget A) (hcard : Fintype.card V = 99) :
    W5 A false true false true false false true false false true = 1663200 := by
  have h := flip1 hA hcard true false true false false true false false true
  have hR : R5 false false true false true false false true true = 1846152 := by decide
  rw [hR, W5_ttftfftfft hA hcard] at h
  linarith

theorem W5_ftftfffttf (hA : IsTarget A) (hcard : Fintype.card V = 99) :
    W5 A false true false true false false false true true false = 831600 := by
  have h := flip1 hA hcard true false true false false false true true false
  have hR : R5 true true true false false false false true false = 1014552 := by decide
  rw [hR, W5_ttftfffttf hA hcard] at h
  linarith

theorem W5_ftftffftft (hA : IsTarget A) (hcard : Fintype.card V = 99) :
    W5 A false true false true false false false true false true = 848232 := by
  have h := flip1 hA hcard true false true false false false true false true
  have hR : R5 true false true false true false false true false = 1014552 := by decide
  rw [hR, W5_ttftffftft hA hcard] at h
  linarith

theorem W5_ftftfffftt (hA : IsTarget A) (hcard : Fintype.card V = 99) :
    W5 A false true false true false false false false true true = 831600 := by
  have h := flip1 hA hcard true false true false false false false true true
  have hR : R5 false true true false true false false true false = 1014552 := by decide
  rw [hR, W5_ttftfffftt hA hcard] at h
  linarith

theorem W5_ftfftttfff (hA : IsTarget A) (hcard : Fintype.card V = 99) :
    W5 A false true false false true true true false false false = 1663200 := by
  have h := flip1 hA hcard true false false true true true false false false
  have hR : R5 false false true true false false true false true = 1829520 := by decide
  rw [hR, W5_ttfftttfff hA hcard] at h
  linarith

theorem W5_ftffttftff (hA : IsTarget A) (hcard : Fintype.card V = 99) :
    W5 A false true false false true true false true false false = 831600 := by
  have h := flip1 hA hcard true false false true true false true false false
  have hR : R5 true false true true false false true false false = 831600 := by decide
  rw [hR, W5_ttffttftff hA hcard] at h
  linarith

theorem W5_ftffttfftf (hA : IsTarget A) (hcard : Fintype.card V = 99) :
    W5 A false true false false true true false false true false = 1663200 := by
  have h := flip1 hA hcard true false false true true false false true false
  have hR : R5 false true true true false false true false false = 1846152 := by decide
  rw [hR, W5_ttffttfftf hA hcard] at h
  linarith

theorem W5_ftffttffft (hA : IsTarget A) (hcard : Fintype.card V = 99) :
    W5 A false true false false true true false false false true = 1679832 := by
  have h := flip1 hA hcard true false false true true false false false true
  have hR : R5 false false true true true false true false false = 1846152 := by decide
  rw [hR, W5_ttffttffft hA hcard] at h
  linarith

theorem W5_ftfftfttff (hA : IsTarget A) (hcard : Fintype.card V = 99) :
    W5 A false true false false true false true true false false = 1663200 := by
  have h := flip1 hA hcard true false false true false true true false false
  have hR : R5 true false true true false false false false true = 1846152 := by decide
  rw [hR, W5_ttfftfttff hA hcard] at h
  linarith

theorem W5_ftfftftftf (hA : IsTarget A) (hcard : Fintype.card V = 99) :
    W5 A false true false false true false true false true false = 831600 := by
  have h := flip1 hA hcard true false false true false true false true false
  have hR : R5 false true true true false false false false true = 831600 := by decide
  rw [hR, W5_ttfftftftf hA hcard] at h
  linarith

theorem W5_ftfftftfft (hA : IsTarget A) (hcard : Fintype.card V = 99) :
    W5 A false true false false true false true false false true = 1679832 := by
  have h := flip1 hA hcard true false false true false true false false true
  have hR : R5 false false true true true false false false true = 1846152 := by decide
  rw [hR, W5_ttfftftfft hA hcard] at h
  linarith

theorem W5_ftfftffttf (hA : IsTarget A) (hcard : Fintype.card V = 99) :
    W5 A false true false false true false false true true false = 1330560 := by
  have h := flip1 hA hcard true false false true false false true true false
  have hR : R5 true true true true false false false false false = 1496880 := by decide
  rw [hR, W5_ttfftffttf hA hcard] at h
  linarith

theorem W5_ftfftfftft (hA : IsTarget A) (hcard : Fintype.card V = 99) :
    W5 A false true false false true false false true false true = 1663200 := by
  have h := flip1 hA hcard true false false true false false true false true
  have hR : R5 true false true true true false false false false = 1829520 := by decide
  rw [hR, W5_ttfftfftft hA hcard] at h
  linarith

theorem W5_ftfftffftt (hA : IsTarget A) (hcard : Fintype.card V = 99) :
    W5 A false true false false true false false false true true = 1663200 := by
  have h := flip1 hA hcard true false false true false false false true true
  have hR : R5 false true true true true false false false false = 1829520 := by decide
  rw [hR, W5_ttfftffftt hA hcard] at h
  linarith

theorem W5_ftffftttff (hA : IsTarget A) (hcard : Fintype.card V = 99) :
    W5 A false true false false false true true true false false = 1679832 := by
  have h := flip1 hA hcard true false false false true true true false false
  have hR : R5 true false true false false false true false true = 1846152 := by decide
  rw [hR, W5_ttffftttff hA hcard] at h
  linarith

theorem W5_ftfffttftf (hA : IsTarget A) (hcard : Fintype.card V = 99) :
    W5 A false true false false false true true false true false = 1679832 := by
  have h := flip1 hA hcard true false false false true true false true false
  have hR : R5 false true true false false false true false true = 1846152 := by decide
  rw [hR, W5_ttfffttftf hA hcard] at h
  linarith

theorem W5_ftfffttfft (hA : IsTarget A) (hcard : Fintype.card V = 99) :
    W5 A false true false false false true true false false true = 665280 := by
  have h := flip1 hA hcard true false false false true true false false true
  have hR : R5 false false true false true false true false true = 831600 := by decide
  rw [hR, W5_ttfffttfft hA hcard] at h
  linarith

theorem W5_ftffftfttf (hA : IsTarget A) (hcard : Fintype.card V = 99) :
    W5 A false true false false false true false true true false = 1663200 := by
  have h := flip1 hA hcard true false false false true false true true false
  have hR : R5 true true true false false false true false false = 1829520 := by decide
  rw [hR, W5_ttffftfttf hA hcard] at h
  linarith

theorem W5_ftffftftft (hA : IsTarget A) (hcard : Fintype.card V = 99) :
    W5 A false true false false false true false true false true = 1663200 := by
  have h := flip1 hA hcard true false false false true false true false true
  have hR : R5 true false true false true false true false false = 1829520 := by decide
  rw [hR, W5_ttffftftft hA hcard] at h
  linarith

theorem W5_ftffftfftt (hA : IsTarget A) (hcard : Fintype.card V = 99) :
    W5 A false true false false false true false false true true = 1679832 := by
  have h := flip1 hA hcard true false false false true false false true true
  have hR : R5 false true true false true false true false false = 2012472 := by decide
  rw [hR, W5_ttffftfftt hA hcard] at h
  linarith

theorem W5_ftfffftttf (hA : IsTarget A) (hcard : Fintype.card V = 99) :
    W5 A false true false false false false true true true false = 1663200 := by
  have h := flip1 hA hcard true false false false false true true true false
  have hR : R5 true true true false false false false false true = 1829520 := by decide
  rw [hR, W5_ttfffftttf hA hcard] at h
  linarith

theorem W5_ftffffttft (hA : IsTarget A) (hcard : Fintype.card V = 99) :
    W5 A false true false false false false true true false true = 1679832 := by
  have h := flip1 hA hcard true false false false false true true false true
  have hR : R5 true false true false true false false false true = 2012472 := by decide
  rw [hR, W5_ttffffttft hA hcard] at h
  linarith

theorem W5_ftfffftftt (hA : IsTarget A) (hcard : Fintype.card V = 99) :
    W5 A false true false false false false true false true true = 1663200 := by
  have h := flip1 hA hcard true false false false false true false true true
  have hR : R5 false true true false true false false false true = 1829520 := by decide
  rw [hR, W5_ttfffftftt hA hcard] at h
  linarith

theorem W5_ftfffffttt (hA : IsTarget A) (hcard : Fintype.card V = 99) :
    W5 A false true false false false false false true true true = 831600 := by
  have h := flip1 hA hcard true false false false false false true true true
  have hR : R5 true true true false true false false false false = 997920 := by decide
  rw [hR, W5_ttfffffttt hA hcard] at h
  linarith

theorem W5_ffttttffff (hA : IsTarget A) (hcard : Fintype.card V = 99) :
    W5 A false false true true true true false false false false = 1679832 := by
  have h := flip1 hA hcard false true true true true false false false false
  have hR : R5 false false false true false true true true false = 1862784 := by decide
  rw [hR, W5_tfttttffff hA hcard] at h
  linarith

theorem W5_fftttftfff (hA : IsTarget A) (hcard : Fintype.card V = 99) :
    W5 A false false true true true false true false false false = 1679832 := by
  have h := flip1 hA hcard false true true true false true false false false
  have hR : R5 false false false true false true false true true = 1862784 := by decide
  rw [hR, W5_tftttftfff hA hcard] at h
  linarith

theorem W5_fftttfftff (hA : IsTarget A) (hcard : Fintype.card V = 99) :
    W5 A false false true true true false false true false false = 1679832 := by
  have h := flip1 hA hcard false true true true false false true false false
  have hR : R5 true false false true false true false true false = 1846152 := by decide
  rw [hR, W5_tftttfftff hA hcard] at h
  linarith

theorem W5_fftttffftf (hA : IsTarget A) (hcard : Fintype.card V = 99) :
    W5 A false false true true true false false false true false = 1679832 := by
  have h := flip1 hA hcard false true true true false false false true false
  have hR : R5 false true false true false true false true false = 1846152 := by decide
  rw [hR, W5_tftttffftf hA hcard] at h
  linarith

theorem W5_fftttfffft (hA : IsTarget A) (hcard : Fintype.card V = 99) :
    W5 A false false true true true false false false false true = 665280 := by
  have h := flip1 hA hcard false true true true false false false false true
  have hR : R5 false false false true true true false true false = 831600 := by decide
  rw [hR, W5_tftttfffft hA hcard] at h
  linarith

theorem W5_ffttfttfff (hA : IsTarget A) (hcard : Fintype.card V = 99) :
    W5 A false false true true false true true false false false = 848232 := by
  have h := flip1 hA hcard false true true false true true false false false
  have hR : R5 false false false false false true true true true = 848232 := by decide
  rw [hR, W5_tfttfttfff hA hcard] at h
  linarith

theorem W5_ffttftftff (hA : IsTarget A) (hcard : Fintype.card V = 99) :
    W5 A false false true true false true false true false false = 1663200 := by
  have h := flip1 hA hcard false true true false true false true false false
  have hR : R5 true false false false false true true true false = 1846152 := by decide
  rw [hR, W5_tfttftftff hA hcard] at h
  linarith

theorem W5_ffttftfftf (hA : IsTarget A) (hcard : Fintype.card V = 99) :
    W5 A false false true true false true false false true false = 1679832 := by
  have h := flip1 hA hcard false true true false true false false true false
  have hR : R5 false true false false false true true true false = 1846152 := by decide
  rw [hR, W5_tfttftfftf hA hcard] at h
  linarith

theorem W5_ffttftffft (hA : IsTarget A) (hcard : Fintype.card V = 99) :
    W5 A false false true true false true false false false true = 831600 := by
  have h := flip1 hA hcard false true true false true false false false true
  have hR : R5 false false false false true true true true false = 831600 := by decide
  rw [hR, W5_tfttftffft hA hcard] at h
  linarith

theorem W5_ffttffttff (hA : IsTarget A) (hcard : Fintype.card V = 99) :
    W5 A false false true true false false true true false false = 1679832 := by
  have h := flip1 hA hcard false true true false false true true false false
  have hR : R5 true false false false false true false true true = 1846152 := by decide
  rw [hR, W5_tfttffttff hA hcard] at h
  linarith

theorem W5_ffttfftftf (hA : IsTarget A) (hcard : Fintype.card V = 99) :
    W5 A false false true true false false true false true false = 1663200 := by
  have h := flip1 hA hcard false true true false false true false true false
  have hR : R5 false true false false false true false true true = 1846152 := by decide
  rw [hR, W5_tfttfftftf hA hcard] at h
  linarith

theorem W5_ffttfftfft (hA : IsTarget A) (hcard : Fintype.card V = 99) :
    W5 A false false true true false false true false false true = 831600 := by
  have h := flip1 hA hcard false true true false false true false false true
  have hR : R5 false false false false true true false true true = 831600 := by decide
  rw [hR, W5_tfttfftfft hA hcard] at h
  linarith

theorem W5_ffttfffttf (hA : IsTarget A) (hcard : Fintype.card V = 99) :
    W5 A false false true true false false false true true false = 848232 := by
  have h := flip1 hA hcard false true true false false false true true false
  have hR : R5 true true false false false true false true false = 1014552 := by decide
  rw [hR, W5_tfttfffttf hA hcard] at h
  linarith

theorem W5_ffttffftft (hA : IsTarget A) (hcard : Fintype.card V = 99) :
    W5 A false false true true false false false true false true = 831600 := by
  have h := flip1 hA hcard false true true false false false true false true
  have hR : R5 true false false false true true false true false = 1014552 := by decide
  rw [hR, W5_tfttffftft hA hcard] at h
  linarith

theorem W5_ffttfffftt (hA : IsTarget A) (hcard : Fintype.card V = 99) :
    W5 A false false true true false false false false true true = 831600 := by
  have h := flip1 hA hcard false true true false false false false true true
  have hR : R5 false true false false true true false true false = 1014552 := by decide
  rw [hR, W5_tfttfffftt hA hcard] at h
  linarith

theorem W5_fftftttfff (hA : IsTarget A) (hcard : Fintype.card V = 99) :
    W5 A false false true false true true true false false false = 1663200 := by
  have h := flip1 hA hcard false true false true true true false false false
  have hR : R5 false false false true false true true false true = 1829520 := by decide
  rw [hR, W5_tftftttfff hA hcard] at h
  linarith

theorem W5_fftfttftff (hA : IsTarget A) (hcard : Fintype.card V = 99) :
    W5 A false false true false true true false true false false = 831600 := by
  have h := flip1 hA hcard false true false true true false true false false
  have hR : R5 true false false true false true true false false = 831600 := by decide
  rw [hR, W5_tftfttftff hA hcard] at h
  linarith

theorem W5_fftfttfftf (hA : IsTarget A) (hcard : Fintype.card V = 99) :
    W5 A false false true false true true false false true false = 1679832 := by
  have h := flip1 hA hcard false true false true true false false true false
  have hR : R5 false true false true false true true false false = 1846152 := by decide
  rw [hR, W5_tftfttfftf hA hcard] at h
  linarith

theorem W5_fftfttffft (hA : IsTarget A) (hcard : Fintype.card V = 99) :
    W5 A false false true false true true false false false true = 1663200 := by
  have h := flip1 hA hcard false true false true true false false false true
  have hR : R5 false false false true true true true false false = 1846152 := by decide
  rw [hR, W5_tftfttffft hA hcard] at h
  linarith

theorem W5_fftftfttff (hA : IsTarget A) (hcard : Fintype.card V = 99) :
    W5 A false false true false true false true true false false = 1679832 := by
  have h := flip1 hA hcard false true false true false true true false false
  have hR : R5 true false false true false true false false true = 1846152 := by decide
  rw [hR, W5_tftftfttff hA hcard] at h
  linarith

theorem W5_fftftftftf (hA : IsTarget A) (hcard : Fintype.card V = 99) :
    W5 A false false true false true false true false true false = 665280 := by
  have h := flip1 hA hcard false true false true false true false true false
  have hR : R5 false true false true false true false false true = 831600 := by decide
  rw [hR, W5_tftftftftf hA hcard] at h
  linarith

theorem W5_fftftftfft (hA : IsTarget A) (hcard : Fintype.card V = 99) :
    W5 A false false true false true false true false false true = 1679832 := by
  have h := flip1 hA hcard false true false true false true false false true
  have hR : R5 false false false true true true false false true = 1846152 := by decide
  rw [hR, W5_tftftftfft hA hcard] at h
  linarith

theorem W5_fftftffttf (hA : IsTarget A) (hcard : Fintype.card V = 99) :
    W5 A false false true false true false false true true false = 1663200 := by
  have h := flip1 hA hcard false true false true false false true true false
  have hR : R5 true true false true false true false false false = 1829520 := by decide
  rw [hR, W5_tftftffttf hA hcard] at h
  linarith

theorem W5_fftftfftft (hA : IsTarget A) (hcard : Fintype.card V = 99) :
    W5 A false false true false true false false true false true = 1663200 := by
  have h := flip1 hA hcard false true false true false false true false true
  have hR : R5 true false false true true true false false false = 1829520 := by decide
  rw [hR, W5_tftftfftft hA hcard] at h
  linarith

theorem W5_fftftffftt (hA : IsTarget A) (hcard : Fintype.card V = 99) :
    W5 A false false true false true false false false true true = 1679832 := by
  have h := flip1 hA hcard false true false true false false false true true
  have hR : R5 false true false true true true false false false = 2012472 := by decide
  rw [hR, W5_tftftffftt hA hcard] at h
  linarith

theorem W5_fftfftttff (hA : IsTarget A) (hcard : Fintype.card V = 99) :
    W5 A false false true false false true true true false false = 1663200 := by
  have h := flip1 hA hcard false true false false true true true false false
  have hR : R5 true false false false false true true false true = 1846152 := by decide
  rw [hR, W5_tftfftttff hA hcard] at h
  linarith

theorem W5_fftffttftf (hA : IsTarget A) (hcard : Fintype.card V = 99) :
    W5 A false false true false false true true false true false = 1679832 := by
  have h := flip1 hA hcard false true false false true true false true false
  have hR : R5 false true false false false true true false true = 1846152 := by decide
  rw [hR, W5_tftffttftf hA hcard] at h
  linarith

theorem W5_fftffttfft (hA : IsTarget A) (hcard : Fintype.card V = 99) :
    W5 A false false true false false true true false false true = 831600 := by
  have h := flip1 hA hcard false true false false true true false false true
  have hR : R5 false false false false true true true false true = 831600 := by decide
  rw [hR, W5_tftffttfft hA hcard] at h
  linarith

theorem W5_fftfftfttf (hA : IsTarget A) (hcard : Fintype.card V = 99) :
    W5 A false false true false false true false true true false = 1663200 := by
  have h := flip1 hA hcard false true false false true false true true false
  have hR : R5 true true false false false true true false false = 1829520 := by decide
  rw [hR, W5_tftfftfttf hA hcard] at h
  linarith

theorem W5_fftfftftft (hA : IsTarget A) (hcard : Fintype.card V = 99) :
    W5 A false false true false false true false true false true = 1330560 := by
  have h := flip1 hA hcard false true false false true false true false true
  have hR : R5 true false false false true true true false false = 1496880 := by decide
  rw [hR, W5_tftfftftft hA hcard] at h
  linarith

theorem W5_fftfftfftt (hA : IsTarget A) (hcard : Fintype.card V = 99) :
    W5 A false false true false false true false false true true = 1663200 := by
  have h := flip1 hA hcard false true false false true false false true true
  have hR : R5 false true false false true true true false false = 1829520 := by decide
  rw [hR, W5_tftfftfftt hA hcard] at h
  linarith

theorem W5_fftffftttf (hA : IsTarget A) (hcard : Fintype.card V = 99) :
    W5 A false false true false false false true true true false = 1679832 := by
  have h := flip1 hA hcard false true false false false true true true false
  have hR : R5 true true false false false true false false true = 2012472 := by decide
  rw [hR, W5_tftffftttf hA hcard] at h
  linarith

theorem W5_fftfffttft (hA : IsTarget A) (hcard : Fintype.card V = 99) :
    W5 A false false true false false false true true false true = 1663200 := by
  have h := flip1 hA hcard false true false false false true true false true
  have hR : R5 true false false false true true false false true = 1829520 := by decide
  rw [hR, W5_tftfffttft hA hcard] at h
  linarith

theorem W5_fftffftftt (hA : IsTarget A) (hcard : Fintype.card V = 99) :
    W5 A false false true false false false true false true true = 1663200 := by
  have h := flip1 hA hcard false true false false false true false true true
  have hR : R5 false true false false true true false false true = 1829520 := by decide
  rw [hR, W5_tftffftftt hA hcard] at h
  linarith

theorem W5_fftffffttt (hA : IsTarget A) (hcard : Fintype.card V = 99) :
    W5 A false false true false false false false true true true = 831600 := by
  have h := flip1 hA hcard false true false false false false true true true
  have hR : R5 true true false false true true false false false = 997920 := by decide
  rw [hR, W5_tftffffttt hA hcard] at h
  linarith

theorem W5_fffttttfff (hA : IsTarget A) (hcard : Fintype.card V = 99) :
    W5 A false false false true true true true false false false = 1663200 := by
  have h := flip1 hA hcard false false true true true true false false false
  have hR : R5 false false false true false false true true true = 1829520 := by decide
  rw [hR, W5_tffttttfff hA hcard] at h
  linarith

theorem W5_ffftttftff (hA : IsTarget A) (hcard : Fintype.card V = 99) :
    W5 A false false false true true true false true false false = 665280 := by
  have h := flip1 hA hcard false false true true true false true false false
  have hR : R5 true false false true false false true true false = 831600 := by decide
  rw [hR, W5_tfftttftff hA hcard] at h
  linarith

theorem W5_ffftttfftf (hA : IsTarget A) (hcard : Fintype.card V = 99) :
    W5 A false false false true true true false false true false = 1679832 := by
  have h := flip1 hA hcard false false true true true false false true false
  have hR : R5 false true false true false false true true false = 1846152 := by decide
  rw [hR, W5_tfftttfftf hA hcard] at h
  linarith

theorem W5_ffftttffft (hA : IsTarget A) (hcard : Fintype.card V = 99) :
    W5 A false false false true true true false false false true = 1679832 := by
  have h := flip1 hA hcard false false true true true false false false true
  have hR : R5 false false false true true false true true false = 1846152 := by decide
  rw [hR, W5_tfftttffft hA hcard] at h
  linarith

theorem W5_fffttfttff (hA : IsTarget A) (hcard : Fintype.card V = 99) :
    W5 A false false false true true false true true false false = 1679832 := by
  have h := flip1 hA hcard false false true true false true true false false
  have hR : R5 true false false true false false false true true = 1846152 := by decide
  rw [hR, W5_tffttfttff hA hcard] at h
  linarith

theorem W5_fffttftftf (hA : IsTarget A) (hcard : Fintype.card V = 99) :
    W5 A false false false true true false true false true false = 831600 := by
  have h := flip1 hA hcard false false true true false true false true false
  have hR : R5 false true false true false false false true true = 831600 := by decide
  rw [hR, W5_tffttftftf hA hcard] at h
  linarith

theorem W5_fffttftfft (hA : IsTarget A) (hcard : Fintype.card V = 99) :
    W5 A false false false true true false true false false true = 1663200 := by
  have h := flip1 hA hcard false false true true false true false false true
  have hR : R5 false false false true true false false true true = 1846152 := by decide
  rw [hR, W5_tffttftfft hA hcard] at h
  linarith

theorem W5_fffttffttf (hA : IsTarget A) (hcard : Fintype.card V = 99) :
    W5 A false false false true true false false true true false = 1663200 := by
  have h := flip1 hA hcard false false true true false false true true false
  have hR : R5 true true false true false false false true false = 1829520 := by decide
  rw [hR, W5_tffttffttf hA hcard] at h
  linarith

theorem W5_fffttfftft (hA : IsTarget A) (hcard : Fintype.card V = 99) :
    W5 A false false false true true false false true false true = 1679832 := by
  have h := flip1 hA hcard false false true true false false true false true
  have hR : R5 true false false true true false false true false = 2012472 := by decide
  rw [hR, W5_tffttfftft hA hcard] at h
  linarith

theorem W5_fffttffftt (hA : IsTarget A) (hcard : Fintype.card V = 99) :
    W5 A false false false true true false false false true true = 1663200 := by
  have h := flip1 hA hcard false false true true false false false true true
  have hR : R5 false true false true true false false true false = 1829520 := by decide
  rw [hR, W5_tffttffftt hA hcard] at h
  linarith

theorem W5_ffftftttff (hA : IsTarget A) (hcard : Fintype.card V = 99) :
    W5 A false false false true false true true true false false = 1679832 := by
  have h := flip1 hA hcard false false true false true true true false false
  have hR : R5 true false false false false false true true true = 1846152 := by decide
  rw [hR, W5_tfftftttff hA hcard] at h
  linarith

theorem W5_ffftfttftf (hA : IsTarget A) (hcard : Fintype.card V = 99) :
    W5 A false false false true false true true false true false = 1663200 := by
  have h := flip1 hA hcard false false true false true true false true false
  have hR : R5 false true false false false false true true true = 1846152 := by decide
  rw [hR, W5_tfftfttftf hA hcard] at h
  linarith

theorem W5_ffftfttfft (hA : IsTarget A) (hcard : Fintype.card V = 99) :
    W5 A false false false true false true true false false true = 831600 := by
  have h := flip1 hA hcard false false true false true true false false true
  have hR : R5 false false false false true false true true true = 831600 := by decide
  rw [hR, W5_tfftfttfft hA hcard] at h
  linarith

theorem W5_ffftftfttf (hA : IsTarget A) (hcard : Fintype.card V = 99) :
    W5 A false false false true false true false true true false = 1679832 := by
  have h := flip1 hA hcard false false true false true false true true false
  have hR : R5 true true false false false false true true false = 2012472 := by decide
  rw [hR, W5_tfftftfttf hA hcard] at h
  linarith

theorem W5_ffftftftft (hA : IsTarget A) (hcard : Fintype.card V = 99) :
    W5 A false false false true false true false true false true = 1663200 := by
  have h := flip1 hA hcard false false true false true false true false true
  have hR : R5 true false false false true false true true false = 1829520 := by decide
  rw [hR, W5_tfftftftft hA hcard] at h
  linarith

theorem W5_ffftftfftt (hA : IsTarget A) (hcard : Fintype.card V = 99) :
    W5 A false false false true false true false false true true = 1663200 := by
  have h := flip1 hA hcard false false true false true false false true true
  have hR : R5 false true false false true false true true false = 1829520 := by decide
  rw [hR, W5_tfftftfftt hA hcard] at h
  linarith

theorem W5_ffftfftttf (hA : IsTarget A) (hcard : Fintype.card V = 99) :
    W5 A false false false true false false true true true false = 1663200 := by
  have h := flip1 hA hcard false false true false false true true true false
  have hR : R5 true true false false false false false true true = 1829520 := by decide
  rw [hR, W5_tfftfftttf hA hcard] at h
  linarith

theorem W5_ffftffttft (hA : IsTarget A) (hcard : Fintype.card V = 99) :
    W5 A false false false true false false true true false true = 1663200 := by
  have h := flip1 hA hcard false false true false false true true false true
  have hR : R5 true false false false true false false true true = 1829520 := by decide
  rw [hR, W5_tfftffttft hA hcard] at h
  linarith

theorem W5_ffftfftftt (hA : IsTarget A) (hcard : Fintype.card V = 99) :
    W5 A false false false true false false true false true true = 1330560 := by
  have h := flip1 hA hcard false false true false false true false true true
  have hR : R5 false true false false true false false true true = 1496880 := by decide
  rw [hR, W5_tfftfftftt hA hcard] at h
  linarith

theorem W5_ffftfffttt (hA : IsTarget A) (hcard : Fintype.card V = 99) :
    W5 A false false false true false false false true true true = 831600 := by
  have h := flip1 hA hcard false false true false false false true true true
  have hR : R5 true true false false true false false true false = 997920 := by decide
  rw [hR, W5_tfftfffttt hA hcard] at h
  linarith

theorem W5_ffffttttff (hA : IsTarget A) (hcard : Fintype.card V = 99) :
    W5 A false false false false true true true true false false = 831600 := by
  have h := flip1 hA hcard false false false true true true true false false
  have hR : R5 true false false true false false true false true = 997920 := by decide
  rw [hR, W5_tfffttttff hA hcard] at h
  linarith

theorem W5_fffftttftf (hA : IsTarget A) (hcard : Fintype.card V = 99) :
    W5 A false false false false true true true false true false = 831600 := by
  have h := flip1 hA hcard false false false true true true false true false
  have hR : R5 false true false true false false true false true = 997920 := by decide
  rw [hR, W5_tffftttftf hA hcard] at h
  linarith

theorem W5_fffftttfft (hA : IsTarget A) (hcard : Fintype.card V = 99) :
    W5 A false false false false true true true false false true = 831600 := by
  have h := flip1 hA hcard false false false true true true false false true
  have hR : R5 false false false true true false true false true = 997920 := by decide
  rw [hR, W5_tffftttfft hA hcard] at h
  linarith

theorem W5_ffffttfttf (hA : IsTarget A) (hcard : Fintype.card V = 99) :
    W5 A false false false false true true false true true false = 831600 := by
  have h := flip1 hA hcard false false false true true false true true false
  have hR : R5 true true false true false false true false false = 1014552 := by decide
  rw [hR, W5_tfffttfttf hA hcard] at h
  linarith

theorem W5_ffffttftft (hA : IsTarget A) (hcard : Fintype.card V = 99) :
    W5 A false false false false true true false true false true = 831600 := by
  have h := flip1 hA hcard false false false true true false true false true
  have hR : R5 true false false true true false true false false = 1014552 := by decide
  rw [hR, W5_tfffttftft hA hcard] at h
  linarith

theorem W5_ffffttfftt (hA : IsTarget A) (hcard : Fintype.card V = 99) :
    W5 A false false false false true true false false true true = 848232 := by
  have h := flip1 hA hcard false false false true true false false true true
  have hR : R5 false true false true true false true false false = 1014552 := by decide
  rw [hR, W5_tfffttfftt hA hcard] at h
  linarith

theorem W5_fffftftttf (hA : IsTarget A) (hcard : Fintype.card V = 99) :
    W5 A false false false false true false true true true false = 831600 := by
  have h := flip1 hA hcard false false false true false true true true false
  have hR : R5 true true false true false false false false true = 1014552 := by decide
  rw [hR, W5_tffftftttf hA hcard] at h
  linarith

theorem W5_fffftfttft (hA : IsTarget A) (hcard : Fintype.card V = 99) :
    W5 A false false false false true false true true false true = 848232 := by
  have h := flip1 hA hcard false false false true false true true false true
  have hR : R5 true false false true true false false false true = 1014552 := by decide
  rw [hR, W5_tffftfttft hA hcard] at h
  linarith

theorem W5_fffftftftt (hA : IsTarget A) (hcard : Fintype.card V = 99) :
    W5 A false false false false true false true false true true = 831600 := by
  have h := flip1 hA hcard false false false true false true false true true
  have hR : R5 false true false true true false false false true = 1014552 := by decide
  rw [hR, W5_tffftftftt hA hcard] at h
  linarith

theorem W5_fffftffttt (hA : IsTarget A) (hcard : Fintype.card V = 99) :
    W5 A false false false false true false false true true true = 831600 := by
  have h := flip1 hA hcard false false false true false false true true true
  have hR : R5 true true false true true false false false false = 997920 := by decide
  rw [hR, W5_tffftffttt hA hcard] at h
  linarith

theorem W5_fffffttttf (hA : IsTarget A) (hcard : Fintype.card V = 99) :
    W5 A false false false false false true true true true false = 848232 := by
  have h := flip1 hA hcard false false false false true true true true false
  have hR : R5 true true false false false false true false true = 1014552 := by decide
  rw [hR, W5_tffffttttf hA hcard] at h
  linarith

theorem W5_ffffftttft (hA : IsTarget A) (hcard : Fintype.card V = 99) :
    W5 A false false false false false true true true false true = 831600 := by
  have h := flip1 hA hcard false false false false true true true false true
  have hR : R5 true false false false true false true false true = 1014552 := by decide
  rw [hR, W5_tfffftttft hA hcard] at h
  linarith

theorem W5_fffffttftt (hA : IsTarget A) (hcard : Fintype.card V = 99) :
    W5 A false false false false false true true false true true = 831600 := by
  have h := flip1 hA hcard false false false false true true false true true
  have hR : R5 false true false false true false true false true = 1014552 := by decide
  rw [hR, W5_tffffttftt hA hcard] at h
  linarith

theorem W5_ffffftfttt (hA : IsTarget A) (hcard : Fintype.card V = 99) :
    W5 A false false false false false true false true true true = 831600 := by
  have h := flip1 hA hcard false false false false true false true true true
  have hR : R5 true true false false true false true false false = 997920 := by decide
  rw [hR, W5_tfffftfttt hA hcard] at h
  linarith

theorem W5_fffffftttt (hA : IsTarget A) (hcard : Fintype.card V = 99) :
    W5 A false false false false false false true true true true = 831600 := by
  have h := flip1 hA hcard false false false false false true true true true
  have hR : R5 true true false false true false false false true = 997920 := by decide
  rw [hR, W5_tffffftttt hA hcard] at h
  linarith

end Conway99LP.L5
