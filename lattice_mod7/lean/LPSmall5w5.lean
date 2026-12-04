import Mathlib
import ShortVector
import LPDefs
import LPSmall4a
import LPSmall4b
import LPSmall5a
import LPSmall5b
import LPSmall5c
import LPSmall5w4

/-!
# Layer 5 of the signed vectors: the pattern counts with 7, 8, 9, 10 non-adjacent pairs

`W5_x…x` (`x = t/f` for the pairs `ab, ac, ad, ae, bc, bd, be, cd, ce, de`; `t` = adjacent) is the
number of ordered 5-tuples of pairwise distinct vertices with the given adjacency pattern.  Each
is obtained from the pattern with its first non-adjacent pair made adjacent, by one of the
identities `flip1 … flip10`.  (Generated file.)
-/

namespace Conway99LP.L5

open Conway99 Conway99LP.L4

variable {V : Type*} [Fintype V] [DecidableEq V] {A : Matrix V V ℤ}

theorem W5_tttfffffff (hA : IsTarget A) (hcard : Fintype.card V = 99) :
    W5 A true true true false false false false false false false = 8482320 := by
  have h := flip4 hA hcard true true true false false false false false false
  have hR : R5 false false true false false true false true false = 9812880 := by decide
  rw [hR, W5_ttttffffff hA hcard] at h
  linarith

theorem W5_ttftffffff (hA : IsTarget A) (hcard : Fintype.card V = 99) :
    W5 A true true false true false false false false false false = 8482320 := by
  have h := flip3 hA hcard true true true false false false false false false
  have hR : R5 false false true false false true false true false = 9812880 := by decide
  rw [hR, W5_ttttffffff hA hcard] at h
  linarith

theorem W5_ttfftfffff (hA : IsTarget A) (hcard : Fintype.card V = 99) :
    W5 A true true false false true false false false false false = 4241160 := by
  have h := flip3 hA hcard true true false true false false false false false
  have hR : R5 true false true false false true false false false = 5072760 := by decide
  rw [hR, W5_tttftfffff hA hcard] at h
  linarith

theorem W5_ttffftffff (hA : IsTarget A) (hcard : Fintype.card V = 99) :
    W5 A true true false false false true false false false false = 9480240 := by
  have h := flip3 hA hcard true true false false true false false false false
  have hR : R5 false false true true false true false false false = 10311840 := by decide
  rw [hR, W5_tttfftffff hA hcard] at h
  linarith

theorem W5_ttfffftfff (hA : IsTarget A) (hcard : Fintype.card V = 99) :
    W5 A true true false false false false true false false false = 9480240 := by
  have h := flip3 hA hcard true true false false false true false false false
  have hR : R5 false true true false false true false false false = 11143440 := by decide
  rw [hR, W5_tttffftfff hA hcard] at h
  linarith

theorem W5_ttffffftff (hA : IsTarget A) (hcard : Fintype.card V = 99) :
    W5 A true true false false false false false true false false = 9480240 := by
  have h := flip3 hA hcard true true false false false false true false false
  have hR : R5 false false true false false true true false false = 10311840 := by decide
  rw [hR, W5_tttfffftff hA hcard] at h
  linarith

theorem W5_ttfffffftf (hA : IsTarget A) (hcard : Fintype.card V = 99) :
    W5 A true true false false false false false false true false = 9480240 := by
  have h := flip3 hA hcard true true false false false false false true false
  have hR : R5 false false true false true true false false false = 11143440 := by decide
  rw [hR, W5_tttffffftf hA hcard] at h
  linarith

theorem W5_ttffffffft (hA : IsTarget A) (hcard : Fintype.card V = 99) :
    W5 A true true false false false false false false false true = 8648640 := by
  have h := flip3 hA hcard true true false false false false false false true
  have hR : R5 false false true false false true false false true = 10311840 := by decide
  rw [hR, W5_tttfffffft hA hcard] at h
  linarith

theorem W5_tfttffffff (hA : IsTarget A) (hcard : Fintype.card V = 99) :
    W5 A true false true true false false false false false false = 8482320 := by
  have h := flip2 hA hcard true true true false false false false false false
  have hR : R5 false false true false false true false true false = 9812880 := by decide
  rw [hR, W5_ttttffffff hA hcard] at h
  linarith

theorem W5_tftftfffff (hA : IsTarget A) (hcard : Fintype.card V = 99) :
    W5 A true false true false true false false false false false = 9480240 := by
  have h := flip2 hA hcard true true false true false false false false false
  have hR : R5 false false true true false true false false false = 10311840 := by decide
  rw [hR, W5_tttftfffff hA hcard] at h
  linarith

theorem W5_tftfftffff (hA : IsTarget A) (hcard : Fintype.card V = 99) :
    W5 A true false true false false true false false false false = 4241160 := by
  have h := flip2 hA hcard true true false false true false false false false
  have hR : R5 true false true false false true false false false = 5072760 := by decide
  rw [hR, W5_tttfftffff hA hcard] at h
  linarith

theorem W5_tftffftfff (hA : IsTarget A) (hcard : Fintype.card V = 99) :
    W5 A true false true false false false true false false false = 9480240 := by
  have h := flip2 hA hcard true true false false false true false false false
  have hR : R5 false true true false false true false false false = 11143440 := by decide
  rw [hR, W5_tttffftfff hA hcard] at h
  linarith

theorem W5_tftfffftff (hA : IsTarget A) (hcard : Fintype.card V = 99) :
    W5 A true false true false false false false true false false = 9480240 := by
  have h := flip2 hA hcard true true false false false false true false false
  have hR : R5 false false true false false true true false false = 10311840 := by decide
  rw [hR, W5_tttfffftff hA hcard] at h
  linarith

theorem W5_tftffffftf (hA : IsTarget A) (hcard : Fintype.card V = 99) :
    W5 A true false true false false false false false true false = 8648640 := by
  have h := flip2 hA hcard true true false false false false false true false
  have hR : R5 false false true false false true false false true = 10311840 := by decide
  rw [hR, W5_tttffffftf hA hcard] at h
  linarith

theorem W5_tftfffffft (hA : IsTarget A) (hcard : Fintype.card V = 99) :
    W5 A true false true false false false false false false true = 9480240 := by
  have h := flip2 hA hcard true true false false false false false false true
  have hR : R5 false false true false true true false false false = 11143440 := by decide
  rw [hR, W5_tttfffffft hA hcard] at h
  linarith

theorem W5_tffttfffff (hA : IsTarget A) (hcard : Fintype.card V = 99) :
    W5 A true false false true true false false false false false = 9480240 := by
  have h := flip2 hA hcard true false true true false false false false false
  have hR : R5 false false true true false false false true false = 10311840 := by decide
  rw [hR, W5_ttfttfffff hA hcard] at h
  linarith

theorem W5_tfftftffff (hA : IsTarget A) (hcard : Fintype.card V = 99) :
    W5 A true false false true false true false false false false = 9480240 := by
  have h := flip2 hA hcard true false true false true false false false false
  have hR : R5 true false true false false false false true false = 11143440 := by decide
  rw [hR, W5_ttftftffff hA hcard] at h
  linarith

theorem W5_tfftfftfff (hA : IsTarget A) (hcard : Fintype.card V = 99) :
    W5 A true false false true false false true false false false = 4241160 := by
  have h := flip2 hA hcard true false true false false true false false false
  have hR : R5 false true true false false false false true false = 5072760 := by decide
  rw [hR, W5_ttftfftfff hA hcard] at h
  linarith

theorem W5_tfftffftff (hA : IsTarget A) (hcard : Fintype.card V = 99) :
    W5 A true false false true false false false true false false = 8648640 := by
  have h := flip2 hA hcard true false true false false false true false false
  have hR : R5 false false true false false false true true false = 10311840 := by decide
  rw [hR, W5_ttftffftff hA hcard] at h
  linarith

theorem W5_tfftfffftf (hA : IsTarget A) (hcard : Fintype.card V = 99) :
    W5 A true false false true false false false false true false = 9480240 := by
  have h := flip2 hA hcard true false true false false false false true false
  have hR : R5 false false true false false false false true true = 10311840 := by decide
  rw [hR, W5_ttftfffftf hA hcard] at h
  linarith

theorem W5_tfftffffft (hA : IsTarget A) (hcard : Fintype.card V = 99) :
    W5 A true false false true false false false false false true = 9480240 := by
  have h := flip2 hA hcard true false true false false false false false true
  have hR : R5 false false true false true false false true false = 11143440 := by decide
  rw [hR, W5_ttftffffft hA hcard] at h
  linarith

theorem W5_tfffttffff (hA : IsTarget A) (hcard : Fintype.card V = 99) :
    W5 A true false false false true true false false false false = 8482320 := by
  have h := flip2 hA hcard true false false true true false false false false
  have hR : R5 true false true true false false false false false = 9313920 := by decide
  rw [hR, W5_ttffttffff hA hcard] at h
  linarith

theorem W5_tffftftfff (hA : IsTarget A) (hcard : Fintype.card V = 99) :
    W5 A true false false false true false true false false false = 8482320 := by
  have h := flip2 hA hcard true false false true false true false false false
  have hR : R5 false true true true false false false false false = 9313920 := by decide
  rw [hR, W5_ttfftftfff hA hcard] at h
  linarith

theorem W5_tffftfftff (hA : IsTarget A) (hcard : Fintype.card V = 99) :
    W5 A true false false false true false false true false false = 9480240 := by
  have h := flip2 hA hcard true false false true false false true false false
  have hR : R5 false false true true false false true false false = 10311840 := by decide
  rw [hR, W5_ttfftfftff hA hcard] at h
  linarith

theorem W5_tffftffftf (hA : IsTarget A) (hcard : Fintype.card V = 99) :
    W5 A true false false false true false false false true false = 9480240 := by
  have h := flip2 hA hcard true false false true false false false true false
  have hR : R5 false false true true false false false false true = 10311840 := by decide
  rw [hR, W5_ttfftffftf hA hcard] at h
  linarith

theorem W5_tffftfffft (hA : IsTarget A) (hcard : Fintype.card V = 99) :
    W5 A true false false false true false false false false true = 8648640 := by
  have h := flip2 hA hcard true false false true false false false false true
  have hR : R5 false false true true true false false false false = 9313920 := by decide
  rw [hR, W5_ttfftfffft hA hcard] at h
  linarith

theorem W5_tffffttfff (hA : IsTarget A) (hcard : Fintype.card V = 99) :
    W5 A true false false false false true true false false false = 8482320 := by
  have h := flip2 hA hcard true false false false true true false false false
  have hR : R5 true true true false false false false false false = 10145520 := by decide
  rw [hR, W5_ttfffttfff hA hcard] at h
  linarith

theorem W5_tfffftftff (hA : IsTarget A) (hcard : Fintype.card V = 99) :
    W5 A true false false false false true false true false false = 9480240 := by
  have h := flip2 hA hcard true false false false true false true false false
  have hR : R5 true false true false false false true false false = 10328472 := by decide
  rw [hR, W5_ttffftftff hA hcard] at h
  linarith

theorem W5_tfffftfftf (hA : IsTarget A) (hcard : Fintype.card V = 99) :
    W5 A true false false false false true false false true false = 8648640 := by
  have h := flip2 hA hcard true false false false true false false true false
  have hR : R5 true false true false false false false false true = 10328472 := by decide
  rw [hR, W5_ttffftfftf hA hcard] at h
  linarith

theorem W5_tfffftffft (hA : IsTarget A) (hcard : Fintype.card V = 99) :
    W5 A true false false false false true false false false true = 9480240 := by
  have h := flip2 hA hcard true false false false true false false false true
  have hR : R5 true false true false true false false false false = 11160072 := by decide
  rw [hR, W5_ttffftffft hA hcard] at h
  linarith

theorem W5_tfffffttff (hA : IsTarget A) (hcard : Fintype.card V = 99) :
    W5 A true false false false false false true true false false = 8648640 := by
  have h := flip2 hA hcard true false false false false true true false false
  have hR : R5 false true true false false false true false false = 10328472 := by decide
  rw [hR, W5_ttffffttff hA hcard] at h
  linarith

theorem W5_tffffftftf (hA : IsTarget A) (hcard : Fintype.card V = 99) :
    W5 A true false false false false false true false true false = 9480240 := by
  have h := flip2 hA hcard true false false false false true false true false
  have hR : R5 false true true false false false false false true = 10328472 := by decide
  rw [hR, W5_ttfffftftf hA hcard] at h
  linarith

theorem W5_tffffftfft (hA : IsTarget A) (hcard : Fintype.card V = 99) :
    W5 A true false false false false false true false false true = 9480240 := by
  have h := flip2 hA hcard true false false false false true false false true
  have hR : R5 false true true false true false false false false = 11160072 := by decide
  rw [hR, W5_ttfffftfft hA hcard] at h
  linarith

theorem W5_tffffffttf (hA : IsTarget A) (hcard : Fintype.card V = 99) :
    W5 A true false false false false false false true true false = 8648640 := by
  have h := flip2 hA hcard true false false false false false true true false
  have hR : R5 false false true false false false true false true = 10311840 := by decide
  rw [hR, W5_ttfffffttf hA hcard] at h
  linarith

theorem W5_tfffffftft (hA : IsTarget A) (hcard : Fintype.card V = 99) :
    W5 A true false false false false false false true false true = 8648640 := by
  have h := flip2 hA hcard true false false false false false true false true
  have hR : R5 false false true false true false true false false = 10328472 := by decide
  rw [hR, W5_ttffffftft hA hcard] at h
  linarith

theorem W5_tffffffftt (hA : IsTarget A) (hcard : Fintype.card V = 99) :
    W5 A true false false false false false false false true true = 8648640 := by
  have h := flip2 hA hcard true false false false false false false true true
  have hR : R5 false false true false true false false false true = 10328472 := by decide
  rw [hR, W5_ttfffffftt hA hcard] at h
  linarith

theorem W5_ftttffffff (hA : IsTarget A) (hcard : Fintype.card V = 99) :
    W5 A false true true true false false false false false false = 8482320 := by
  have h := flip1 hA hcard true true true false false false false false false
  have hR : R5 false false true false false true false true false = 9812880 := by decide
  rw [hR, W5_ttttffffff hA hcard] at h
  linarith

theorem W5_fttftfffff (hA : IsTarget A) (hcard : Fintype.card V = 99) :
    W5 A false true true false true false false false false false = 9480240 := by
  have h := flip1 hA hcard true true false true false false false false false
  have hR : R5 false false true true false true false false false = 10311840 := by decide
  rw [hR, W5_tttftfffff hA hcard] at h
  linarith

theorem W5_fttfftffff (hA : IsTarget A) (hcard : Fintype.card V = 99) :
    W5 A false true true false false true false false false false = 9480240 := by
  have h := flip1 hA hcard true true false false true false false false false
  have hR : R5 false false true false false true true false false = 10311840 := by decide
  rw [hR, W5_tttfftffff hA hcard] at h
  linarith

theorem W5_fttffftfff (hA : IsTarget A) (hcard : Fintype.card V = 99) :
    W5 A false true true false false false true false false false = 8648640 := by
  have h := flip1 hA hcard true true false false false true false false false
  have hR : R5 false false true false false true false false true = 10311840 := by decide
  rw [hR, W5_tttffftfff hA hcard] at h
  linarith

theorem W5_fttfffftff (hA : IsTarget A) (hcard : Fintype.card V = 99) :
    W5 A false true true false false false false true false false = 4241160 := by
  have h := flip1 hA hcard true true false false false false true false false
  have hR : R5 true false true false false true false false false = 5072760 := by decide
  rw [hR, W5_tttfffftff hA hcard] at h
  linarith

theorem W5_fttffffftf (hA : IsTarget A) (hcard : Fintype.card V = 99) :
    W5 A false true true false false false false false true false = 9480240 := by
  have h := flip1 hA hcard true true false false false false false true false
  have hR : R5 false true true false false true false false false = 11143440 := by decide
  rw [hR, W5_tttffffftf hA hcard] at h
  linarith

theorem W5_fttfffffft (hA : IsTarget A) (hcard : Fintype.card V = 99) :
    W5 A false true true false false false false false false true = 9480240 := by
  have h := flip1 hA hcard true true false false false false false false true
  have hR : R5 false false true false true true false false false = 11143440 := by decide
  rw [hR, W5_tttfffffft hA hcard] at h
  linarith

theorem W5_ftfttfffff (hA : IsTarget A) (hcard : Fintype.card V = 99) :
    W5 A false true false true true false false false false false = 9480240 := by
  have h := flip1 hA hcard true false true true false false false false false
  have hR : R5 false false true true false false false true false = 10311840 := by decide
  rw [hR, W5_ttfttfffff hA hcard] at h
  linarith

theorem W5_ftftftffff (hA : IsTarget A) (hcard : Fintype.card V = 99) :
    W5 A false true false true false true false false false false = 8648640 := by
  have h := flip1 hA hcard true false true false true false false false false
  have hR : R5 false false true false false false true true false = 10311840 := by decide
  rw [hR, W5_ttftftffff hA hcard] at h
  linarith

theorem W5_ftftfftfff (hA : IsTarget A) (hcard : Fintype.card V = 99) :
    W5 A false true false true false false true false false false = 9480240 := by
  have h := flip1 hA hcard true false true false false true false false false
  have hR : R5 false false true false false false false true true = 10311840 := by decide
  rw [hR, W5_ttftfftfff hA hcard] at h
  linarith

theorem W5_ftftffftff (hA : IsTarget A) (hcard : Fintype.card V = 99) :
    W5 A false true false true false false false true false false = 9480240 := by
  have h := flip1 hA hcard true false true false false false true false false
  have hR : R5 true false true false false false false true false = 11143440 := by decide
  rw [hR, W5_ttftffftff hA hcard] at h
  linarith

theorem W5_ftftfffftf (hA : IsTarget A) (hcard : Fintype.card V = 99) :
    W5 A false true false true false false false false true false = 4241160 := by
  have h := flip1 hA hcard true false true false false false false true false
  have hR : R5 false true true false false false false true false = 5072760 := by decide
  rw [hR, W5_ttftfffftf hA hcard] at h
  linarith

theorem W5_ftftffffft (hA : IsTarget A) (hcard : Fintype.card V = 99) :
    W5 A false true false true false false false false false true = 9480240 := by
  have h := flip1 hA hcard true false true false false false false false true
  have hR : R5 false false true false true false false true false = 11143440 := by decide
  rw [hR, W5_ttftffffft hA hcard] at h
  linarith

theorem W5_ftffttffff (hA : IsTarget A) (hcard : Fintype.card V = 99) :
    W5 A false true false false true true false false false false = 9480240 := by
  have h := flip1 hA hcard true false false true true false false false false
  have hR : R5 false false true true false false true false false = 10311840 := by decide
  rw [hR, W5_ttffttffff hA hcard] at h
  linarith

theorem W5_ftfftftfff (hA : IsTarget A) (hcard : Fintype.card V = 99) :
    W5 A false true false false true false true false false false = 9480240 := by
  have h := flip1 hA hcard true false false true false true false false false
  have hR : R5 false false true true false false false false true = 10311840 := by decide
  rw [hR, W5_ttfftftfff hA hcard] at h
  linarith

theorem W5_ftfftfftff (hA : IsTarget A) (hcard : Fintype.card V = 99) :
    W5 A false true false false true false false true false false = 8482320 := by
  have h := flip1 hA hcard true false false true false false true false false
  have hR : R5 true false true true false false false false false = 9313920 := by decide
  rw [hR, W5_ttfftfftff hA hcard] at h
  linarith

theorem W5_ftfftffftf (hA : IsTarget A) (hcard : Fintype.card V = 99) :
    W5 A false true false false true false false false true false = 8482320 := by
  have h := flip1 hA hcard true false false true false false false true false
  have hR : R5 false true true true false false false false false = 9313920 := by decide
  rw [hR, W5_ttfftffftf hA hcard] at h
  linarith

theorem W5_ftfftfffft (hA : IsTarget A) (hcard : Fintype.card V = 99) :
    W5 A false true false false true false false false false true = 8648640 := by
  have h := flip1 hA hcard true false false true false false false false true
  have hR : R5 false false true true true false false false false = 9313920 := by decide
  rw [hR, W5_ttfftfffft hA hcard] at h
  linarith

theorem W5_ftfffttfff (hA : IsTarget A) (hcard : Fintype.card V = 99) :
    W5 A false true false false false true true false false false = 8648640 := by
  have h := flip1 hA hcard true false false false true true false false false
  have hR : R5 false false true false false false true false true = 10311840 := by decide
  rw [hR, W5_ttfffttfff hA hcard] at h
  linarith

theorem W5_ftffftftff (hA : IsTarget A) (hcard : Fintype.card V = 99) :
    W5 A false true false false false true false true false false = 9480240 := by
  have h := flip1 hA hcard true false false false true false true false false
  have hR : R5 true false true false false false true false false = 10328472 := by decide
  rw [hR, W5_ttffftftff hA hcard] at h
  linarith

theorem W5_ftffftfftf (hA : IsTarget A) (hcard : Fintype.card V = 99) :
    W5 A false true false false false true false false true false = 8648640 := by
  have h := flip1 hA hcard true false false false true false false true false
  have hR : R5 false true true false false false true false false = 10328472 := by decide
  rw [hR, W5_ttffftfftf hA hcard] at h
  linarith

theorem W5_ftffftffft (hA : IsTarget A) (hcard : Fintype.card V = 99) :
    W5 A false true false false false true false false false true = 8648640 := by
  have h := flip1 hA hcard true false false false true false false false true
  have hR : R5 false false true false true false true false false = 10328472 := by decide
  rw [hR, W5_ttffftffft hA hcard] at h
  linarith

theorem W5_ftffffttff (hA : IsTarget A) (hcard : Fintype.card V = 99) :
    W5 A false true false false false false true true false false = 8648640 := by
  have h := flip1 hA hcard true false false false false true true false false
  have hR : R5 true false true false false false false false true = 10328472 := by decide
  rw [hR, W5_ttffffttff hA hcard] at h
  linarith

theorem W5_ftfffftftf (hA : IsTarget A) (hcard : Fintype.card V = 99) :
    W5 A false true false false false false true false true false = 9480240 := by
  have h := flip1 hA hcard true false false false false true false true false
  have hR : R5 false true true false false false false false true = 10328472 := by decide
  rw [hR, W5_ttfffftftf hA hcard] at h
  linarith

theorem W5_ftfffftfft (hA : IsTarget A) (hcard : Fintype.card V = 99) :
    W5 A false true false false false false true false false true = 8648640 := by
  have h := flip1 hA hcard true false false false false true false false true
  have hR : R5 false false true false true false false false true = 10328472 := by decide
  rw [hR, W5_ttfffftfft hA hcard] at h
  linarith

theorem W5_ftfffffttf (hA : IsTarget A) (hcard : Fintype.card V = 99) :
    W5 A false true false false false false false true true false = 8482320 := by
  have h := flip1 hA hcard true false false false false false true true false
  have hR : R5 true true true false false false false false false = 10145520 := by decide
  rw [hR, W5_ttfffffttf hA hcard] at h
  linarith

theorem W5_ftffffftft (hA : IsTarget A) (hcard : Fintype.card V = 99) :
    W5 A false true false false false false false true false true = 9480240 := by
  have h := flip1 hA hcard true false false false false false true false true
  have hR : R5 true false true false true false false false false = 11160072 := by decide
  rw [hR, W5_ttffffftft hA hcard] at h
  linarith

theorem W5_ftfffffftt (hA : IsTarget A) (hcard : Fintype.card V = 99) :
    W5 A false true false false false false false false true true = 9480240 := by
  have h := flip1 hA hcard true false false false false false false true true
  have hR : R5 false true true false true false false false false = 11160072 := by decide
  rw [hR, W5_ttfffffftt hA hcard] at h
  linarith

theorem W5_fftttfffff (hA : IsTarget A) (hcard : Fintype.card V = 99) :
    W5 A false false true true true false false false false false = 8648640 := by
  have h := flip1 hA hcard false true true true false false false false false
  have hR : R5 false false false true false true false true false = 10311840 := by decide
  rw [hR, W5_tftttfffff hA hcard] at h
  linarith

theorem W5_ffttftffff (hA : IsTarget A) (hcard : Fintype.card V = 99) :
    W5 A false false true true false true false false false false = 9480240 := by
  have h := flip1 hA hcard false true true false true false false false false
  have hR : R5 false false false false false true true true false = 10311840 := by decide
  rw [hR, W5_tfttftffff hA hcard] at h
  linarith

theorem W5_ffttfftfff (hA : IsTarget A) (hcard : Fintype.card V = 99) :
    W5 A false false true true false false true false false false = 9480240 := by
  have h := flip1 hA hcard false true true false false true false false false
  have hR : R5 false false false false false true false true true = 10311840 := by decide
  rw [hR, W5_tfttfftfff hA hcard] at h
  linarith

theorem W5_ffttffftff (hA : IsTarget A) (hcard : Fintype.card V = 99) :
    W5 A false false true true false false false true false false = 9480240 := by
  have h := flip1 hA hcard false true true false false false true false false
  have hR : R5 true false false false false true false true false = 11143440 := by decide
  rw [hR, W5_tfttffftff hA hcard] at h
  linarith

theorem W5_ffttfffftf (hA : IsTarget A) (hcard : Fintype.card V = 99) :
    W5 A false false true true false false false false true false = 9480240 := by
  have h := flip1 hA hcard false true true false false false false true false
  have hR : R5 false true false false false true false true false = 11143440 := by decide
  rw [hR, W5_tfttfffftf hA hcard] at h
  linarith

theorem W5_ffttffffft (hA : IsTarget A) (hcard : Fintype.card V = 99) :
    W5 A false false true true false false false false false true = 4241160 := by
  have h := flip1 hA hcard false true true false false false false false true
  have hR : R5 false false false false true true false true false = 5072760 := by decide
  rw [hR, W5_tfttffffft hA hcard] at h
  linarith

theorem W5_fftfttffff (hA : IsTarget A) (hcard : Fintype.card V = 99) :
    W5 A false false true false true true false false false false = 9480240 := by
  have h := flip1 hA hcard false true false true true false false false false
  have hR : R5 false false false true false true true false false = 10311840 := by decide
  rw [hR, W5_tftfttffff hA hcard] at h
  linarith

theorem W5_fftftftfff (hA : IsTarget A) (hcard : Fintype.card V = 99) :
    W5 A false false true false true false true false false false = 8648640 := by
  have h := flip1 hA hcard false true false true false true false false false
  have hR : R5 false false false true false true false false true = 10311840 := by decide
  rw [hR, W5_tftftftfff hA hcard] at h
  linarith

theorem W5_fftftfftff (hA : IsTarget A) (hcard : Fintype.card V = 99) :
    W5 A false false true false true false false true false false = 9480240 := by
  have h := flip1 hA hcard false true false true false false true false false
  have hR : R5 true false false true false true false false false = 10328472 := by decide
  rw [hR, W5_tftftfftff hA hcard] at h
  linarith

theorem W5_fftftffftf (hA : IsTarget A) (hcard : Fintype.card V = 99) :
    W5 A false false true false true false false false true false = 8648640 := by
  have h := flip1 hA hcard false true false true false false false true false
  have hR : R5 false true false true false true false false false = 10328472 := by decide
  rw [hR, W5_tftftffftf hA hcard] at h
  linarith

theorem W5_fftftfffft (hA : IsTarget A) (hcard : Fintype.card V = 99) :
    W5 A false false true false true false false false false true = 8648640 := by
  have h := flip1 hA hcard false true false true false false false false true
  have hR : R5 false false false true true true false false false = 10328472 := by decide
  rw [hR, W5_tftftfffft hA hcard] at h
  linarith

theorem W5_fftffttfff (hA : IsTarget A) (hcard : Fintype.card V = 99) :
    W5 A false false true false false true true false false false = 9480240 := by
  have h := flip1 hA hcard false true false false true true false false false
  have hR : R5 false false false false false true true false true = 10311840 := by decide
  rw [hR, W5_tftffttfff hA hcard] at h
  linarith

theorem W5_fftfftftff (hA : IsTarget A) (hcard : Fintype.card V = 99) :
    W5 A false false true false false true false true false false = 8482320 := by
  have h := flip1 hA hcard false true false false true false true false false
  have hR : R5 true false false false false true true false false = 9313920 := by decide
  rw [hR, W5_tftfftftff hA hcard] at h
  linarith

theorem W5_fftfftfftf (hA : IsTarget A) (hcard : Fintype.card V = 99) :
    W5 A false false true false false true false false true false = 8648640 := by
  have h := flip1 hA hcard false true false false true false false true false
  have hR : R5 false true false false false true true false false = 9313920 := by decide
  rw [hR, W5_tftfftfftf hA hcard] at h
  linarith

theorem W5_fftfftffft (hA : IsTarget A) (hcard : Fintype.card V = 99) :
    W5 A false false true false false true false false false true = 8482320 := by
  have h := flip1 hA hcard false true false false true false false false true
  have hR : R5 false false false false true true true false false = 9313920 := by decide
  rw [hR, W5_tftfftffft hA hcard] at h
  linarith

theorem W5_fftfffttff (hA : IsTarget A) (hcard : Fintype.card V = 99) :
    W5 A false false true false false false true true false false = 8648640 := by
  have h := flip1 hA hcard false true false false false true true false false
  have hR : R5 true false false false false true false false true = 10328472 := by decide
  rw [hR, W5_tftfffttff hA hcard] at h
  linarith

theorem W5_fftffftftf (hA : IsTarget A) (hcard : Fintype.card V = 99) :
    W5 A false false true false false false true false true false = 8648640 := by
  have h := flip1 hA hcard false true false false false true false true false
  have hR : R5 false true false false false true false false true = 10328472 := by decide
  rw [hR, W5_tftffftftf hA hcard] at h
  linarith

theorem W5_fftffftfft (hA : IsTarget A) (hcard : Fintype.card V = 99) :
    W5 A false false true false false false true false false true = 9480240 := by
  have h := flip1 hA hcard false true false false false true false false true
  have hR : R5 false false false false true true false false true = 10328472 := by decide
  rw [hR, W5_tftffftfft hA hcard] at h
  linarith

theorem W5_fftffffttf (hA : IsTarget A) (hcard : Fintype.card V = 99) :
    W5 A false false true false false false false true true false = 9480240 := by
  have h := flip1 hA hcard false true false false false false true true false
  have hR : R5 true true false false false true false false false = 11160072 := by decide
  rw [hR, W5_tftffffttf hA hcard] at h
  linarith

theorem W5_fftfffftft (hA : IsTarget A) (hcard : Fintype.card V = 99) :
    W5 A false false true false false false false true false true = 8482320 := by
  have h := flip1 hA hcard false true false false false false true false true
  have hR : R5 true false false false true true false false false = 10145520 := by decide
  rw [hR, W5_tftfffftft hA hcard] at h
  linarith

theorem W5_fftffffftt (hA : IsTarget A) (hcard : Fintype.card V = 99) :
    W5 A false false true false false false false false true true = 9480240 := by
  have h := flip1 hA hcard false true false false false false false true true
  have hR : R5 false true false false true true false false false = 11160072 := by decide
  rw [hR, W5_tftffffftt hA hcard] at h
  linarith

theorem W5_ffftttffff (hA : IsTarget A) (hcard : Fintype.card V = 99) :
    W5 A false false false true true true false false false false = 8648640 := by
  have h := flip1 hA hcard false false true true true false false false false
  have hR : R5 false false false true false false true true false = 10311840 := by decide
  rw [hR, W5_tfftttffff hA hcard] at h
  linarith

theorem W5_fffttftfff (hA : IsTarget A) (hcard : Fintype.card V = 99) :
    W5 A false false false true true false true false false false = 9480240 := by
  have h := flip1 hA hcard false false true true false true false false false
  have hR : R5 false false false true false false false true true = 10311840 := by decide
  rw [hR, W5_tffttftfff hA hcard] at h
  linarith

theorem W5_fffttfftff (hA : IsTarget A) (hcard : Fintype.card V = 99) :
    W5 A false false false true true false false true false false = 8648640 := by
  have h := flip1 hA hcard false false true true false false true false false
  have hR : R5 true false false true false false false true false = 10328472 := by decide
  rw [hR, W5_tffttfftff hA hcard] at h
  linarith

theorem W5_fffttffftf (hA : IsTarget A) (hcard : Fintype.card V = 99) :
    W5 A false false false true true false false false true false = 9480240 := by
  have h := flip1 hA hcard false false true true false false false true false
  have hR : R5 false true false true false false false true false = 10328472 := by decide
  rw [hR, W5_tffttffftf hA hcard] at h
  linarith

theorem W5_fffttfffft (hA : IsTarget A) (hcard : Fintype.card V = 99) :
    W5 A false false false true true false false false false true = 8648640 := by
  have h := flip1 hA hcard false false true true false false false false true
  have hR : R5 false false false true true false false true false = 10328472 := by decide
  rw [hR, W5_tffttfffft hA hcard] at h
  linarith

theorem W5_ffftfttfff (hA : IsTarget A) (hcard : Fintype.card V = 99) :
    W5 A false false false true false true true false false false = 9480240 := by
  have h := flip1 hA hcard false false true false true true false false false
  have hR : R5 false false false false false false true true true = 10311840 := by decide
  rw [hR, W5_tfftfttfff hA hcard] at h
  linarith

theorem W5_ffftftftff (hA : IsTarget A) (hcard : Fintype.card V = 99) :
    W5 A false false false true false true false true false false = 8648640 := by
  have h := flip1 hA hcard false false true false true false true false false
  have hR : R5 true false false false false false true true false = 10328472 := by decide
  rw [hR, W5_tfftftftff hA hcard] at h
  linarith

theorem W5_ffftftfftf (hA : IsTarget A) (hcard : Fintype.card V = 99) :
    W5 A false false false true false true false false true false = 8648640 := by
  have h := flip1 hA hcard false false true false true false false true false
  have hR : R5 false true false false false false true true false = 10328472 := by decide
  rw [hR, W5_tfftftfftf hA hcard] at h
  linarith

theorem W5_ffftftffft (hA : IsTarget A) (hcard : Fintype.card V = 99) :
    W5 A false false false true false true false false false true = 9480240 := by
  have h := flip1 hA hcard false false true false true false false false true
  have hR : R5 false false false false true false true true false = 10328472 := by decide
  rw [hR, W5_tfftftffft hA hcard] at h
  linarith

theorem W5_ffftffttff (hA : IsTarget A) (hcard : Fintype.card V = 99) :
    W5 A false false false true false false true true false false = 8648640 := by
  have h := flip1 hA hcard false false true false false true true false false
  have hR : R5 true false false false false false false true true = 9313920 := by decide
  rw [hR, W5_tfftffttff hA hcard] at h
  linarith

theorem W5_ffftfftftf (hA : IsTarget A) (hcard : Fintype.card V = 99) :
    W5 A false false false true false false true false true false = 8482320 := by
  have h := flip1 hA hcard false false true false false true false true false
  have hR : R5 false true false false false false false true true = 9313920 := by decide
  rw [hR, W5_tfftfftftf hA hcard] at h
  linarith

theorem W5_ffftfftfft (hA : IsTarget A) (hcard : Fintype.card V = 99) :
    W5 A false false false true false false true false false true = 8482320 := by
  have h := flip1 hA hcard false false true false false true false false true
  have hR : R5 false false false false true false false true true = 9313920 := by decide
  rw [hR, W5_tfftfftfft hA hcard] at h
  linarith

theorem W5_ffftfffttf (hA : IsTarget A) (hcard : Fintype.card V = 99) :
    W5 A false false false true false false false true true false = 9480240 := by
  have h := flip1 hA hcard false false true false false false true true false
  have hR : R5 true true false false false false false true false = 11160072 := by decide
  rw [hR, W5_tfftfffttf hA hcard] at h
  linarith

theorem W5_ffftffftft (hA : IsTarget A) (hcard : Fintype.card V = 99) :
    W5 A false false false true false false false true false true = 9480240 := by
  have h := flip1 hA hcard false false true false false false true false true
  have hR : R5 true false false false true false false true false = 11160072 := by decide
  rw [hR, W5_tfftffftft hA hcard] at h
  linarith

theorem W5_ffftfffftt (hA : IsTarget A) (hcard : Fintype.card V = 99) :
    W5 A false false false true false false false false true true = 8482320 := by
  have h := flip1 hA hcard false false true false false false false true true
  have hR : R5 false true false false true false false true false = 10145520 := by decide
  rw [hR, W5_tfftfffftt hA hcard] at h
  linarith

theorem W5_fffftttfff (hA : IsTarget A) (hcard : Fintype.card V = 99) :
    W5 A false false false false true true true false false false = 8482320 := by
  have h := flip1 hA hcard false false false true true true false false false
  have hR : R5 false false false true false false true false true = 9812880 := by decide
  rw [hR, W5_tffftttfff hA hcard] at h
  linarith

theorem W5_ffffttftff (hA : IsTarget A) (hcard : Fintype.card V = 99) :
    W5 A false false false false true true false true false false = 4241160 := by
  have h := flip1 hA hcard false false false true true false true false false
  have hR : R5 true false false true false false true false false = 5072760 := by decide
  rw [hR, W5_tfffttftff hA hcard] at h
  linarith

theorem W5_ffffttfftf (hA : IsTarget A) (hcard : Fintype.card V = 99) :
    W5 A false false false false true true false false true false = 9480240 := by
  have h := flip1 hA hcard false false false true true false false true false
  have hR : R5 false true false true false false true false false = 11143440 := by decide
  rw [hR, W5_tfffttfftf hA hcard] at h
  linarith

theorem W5_ffffttffft (hA : IsTarget A) (hcard : Fintype.card V = 99) :
    W5 A false false false false true true false false false true = 9480240 := by
  have h := flip1 hA hcard false false false true true false false false true
  have hR : R5 false false false true true false true false false = 11143440 := by decide
  rw [hR, W5_tfffttffft hA hcard] at h
  linarith

theorem W5_fffftfttff (hA : IsTarget A) (hcard : Fintype.card V = 99) :
    W5 A false false false false true false true true false false = 9480240 := by
  have h := flip1 hA hcard false false false true false true true false false
  have hR : R5 true false false true false false false false true = 11143440 := by decide
  rw [hR, W5_tffftfttff hA hcard] at h
  linarith

theorem W5_fffftftftf (hA : IsTarget A) (hcard : Fintype.card V = 99) :
    W5 A false false false false true false true false true false = 4241160 := by
  have h := flip1 hA hcard false false false true false true false true false
  have hR : R5 false true false true false false false false true = 5072760 := by decide
  rw [hR, W5_tffftftftf hA hcard] at h
  linarith

theorem W5_fffftftfft (hA : IsTarget A) (hcard : Fintype.card V = 99) :
    W5 A false false false false true false true false false true = 9480240 := by
  have h := flip1 hA hcard false false false true false true false false true
  have hR : R5 false false false true true false false false true = 11143440 := by decide
  rw [hR, W5_tffftftfft hA hcard] at h
  linarith

theorem W5_fffftffttf (hA : IsTarget A) (hcard : Fintype.card V = 99) :
    W5 A false false false false true false false true true false = 8482320 := by
  have h := flip1 hA hcard false false false true false false true true false
  have hR : R5 true true false true false false false false false = 10145520 := by decide
  rw [hR, W5_tffftffttf hA hcard] at h
  linarith

theorem W5_fffftfftft (hA : IsTarget A) (hcard : Fintype.card V = 99) :
    W5 A false false false false true false false true false true = 9480240 := by
  have h := flip1 hA hcard false false false true false false true false true
  have hR : R5 true false false true true false false false false = 11160072 := by decide
  rw [hR, W5_tffftfftft hA hcard] at h
  linarith

theorem W5_fffftffftt (hA : IsTarget A) (hcard : Fintype.card V = 99) :
    W5 A false false false false true false false false true true = 9480240 := by
  have h := flip1 hA hcard false false false true false false false true true
  have hR : R5 false true false true true false false false false = 11160072 := by decide
  rw [hR, W5_tffftffftt hA hcard] at h
  linarith

theorem W5_ffffftttff (hA : IsTarget A) (hcard : Fintype.card V = 99) :
    W5 A false false false false false true true true false false = 9480240 := by
  have h := flip1 hA hcard false false false false true true true false false
  have hR : R5 true false false false false false true false true = 11143440 := by decide
  rw [hR, W5_tfffftttff hA hcard] at h
  linarith

theorem W5_fffffttftf (hA : IsTarget A) (hcard : Fintype.card V = 99) :
    W5 A false false false false false true true false true false = 9480240 := by
  have h := flip1 hA hcard false false false false true true false true false
  have hR : R5 false true false false false false true false true = 11143440 := by decide
  rw [hR, W5_tffffttftf hA hcard] at h
  linarith

theorem W5_fffffttfft (hA : IsTarget A) (hcard : Fintype.card V = 99) :
    W5 A false false false false false true true false false true = 4241160 := by
  have h := flip1 hA hcard false false false false true true false false true
  have hR : R5 false false false false true false true false true = 5072760 := by decide
  rw [hR, W5_tffffttfft hA hcard] at h
  linarith

theorem W5_ffffftfttf (hA : IsTarget A) (hcard : Fintype.card V = 99) :
    W5 A false false false false false true false true true false = 9480240 := by
  have h := flip1 hA hcard false false false false true false true true false
  have hR : R5 true true false false false false true false false = 11160072 := by decide
  rw [hR, W5_tfffftfttf hA hcard] at h
  linarith

theorem W5_ffffftftft (hA : IsTarget A) (hcard : Fintype.card V = 99) :
    W5 A false false false false false true false true false true = 8482320 := by
  have h := flip1 hA hcard false false false false true false true false true
  have hR : R5 true false false false true false true false false = 10145520 := by decide
  rw [hR, W5_tfffftftft hA hcard] at h
  linarith

theorem W5_ffffftfftt (hA : IsTarget A) (hcard : Fintype.card V = 99) :
    W5 A false false false false false true false false true true = 9480240 := by
  have h := flip1 hA hcard false false false false true false false true true
  have hR : R5 false true false false true false true false false = 11160072 := by decide
  rw [hR, W5_tfffftfftt hA hcard] at h
  linarith

theorem W5_fffffftttf (hA : IsTarget A) (hcard : Fintype.card V = 99) :
    W5 A false false false false false false true true true false = 9480240 := by
  have h := flip1 hA hcard false false false false false true true true false
  have hR : R5 true true false false false false false false true = 11160072 := by decide
  rw [hR, W5_tffffftttf hA hcard] at h
  linarith

theorem W5_ffffffttft (hA : IsTarget A) (hcard : Fintype.card V = 99) :
    W5 A false false false false false false true true false true = 9480240 := by
  have h := flip1 hA hcard false false false false false true true false true
  have hR : R5 true false false false true false false false true = 11160072 := by decide
  rw [hR, W5_tfffffttft hA hcard] at h
  linarith

theorem W5_fffffftftt (hA : IsTarget A) (hcard : Fintype.card V = 99) :
    W5 A false false false false false false true false true true = 8482320 := by
  have h := flip1 hA hcard false false false false false true false true true
  have hR : R5 false true false false true false false false true = 10145520 := by decide
  rw [hR, W5_tffffftftt hA hcard] at h
  linarith

theorem W5_fffffffttt (hA : IsTarget A) (hcard : Fintype.card V = 99) :
    W5 A false false false false false false false true true true = 4241160 := by
  have h := flip1 hA hcard false false false false false false true true true
  have hR : R5 true true false false true false false false false = 4906440 := by decide
  rw [hR, W5_tffffffttt hA hcard] at h
  linarith

theorem W5_ttffffffff (hA : IsTarget A) (hcard : Fintype.card V = 99) :
    W5 A true true false false false false false false false false = 52224480 := by
  have h := flip3 hA hcard true true false false false false false false false
  have hR : R5 false false true false false true false false false = 60706800 := by decide
  rw [hR, W5_tttfffffff hA hcard] at h
  linarith

theorem W5_tftfffffff (hA : IsTarget A) (hcard : Fintype.card V = 99) :
    W5 A true false true false false false false false false false = 52224480 := by
  have h := flip2 hA hcard true true false false false false false false false
  have hR : R5 false false true false false true false false false = 60706800 := by decide
  rw [hR, W5_tttfffffff hA hcard] at h
  linarith

theorem W5_tfftffffff (hA : IsTarget A) (hcard : Fintype.card V = 99) :
    W5 A true false false true false false false false false false = 52224480 := by
  have h := flip2 hA hcard true false true false false false false false false
  have hR : R5 false false true false false false false true false = 60706800 := by decide
  rw [hR, W5_ttftffffff hA hcard] at h
  linarith

theorem W5_tffftfffff (hA : IsTarget A) (hcard : Fintype.card V = 99) :
    W5 A true false false false true false false false false false = 52224480 := by
  have h := flip2 hA hcard true false false true false false false false false
  have hR : R5 false false true true false false false false false = 56465640 := by decide
  rw [hR, W5_ttfftfffff hA hcard] at h
  linarith

theorem W5_tfffftffff (hA : IsTarget A) (hcard : Fintype.card V = 99) :
    W5 A true false false false false true false false false false = 52224480 := by
  have h := flip2 hA hcard true false false false true false false false false
  have hR : R5 true false true false false false false false false = 61704720 := by decide
  rw [hR, W5_ttffftffff hA hcard] at h
  linarith

theorem W5_tffffftfff (hA : IsTarget A) (hcard : Fintype.card V = 99) :
    W5 A true false false false false false true false false false = 52224480 := by
  have h := flip2 hA hcard true false false false false true false false false
  have hR : R5 false true true false false false false false false = 61704720 := by decide
  rw [hR, W5_ttfffftfff hA hcard] at h
  linarith

theorem W5_tfffffftff (hA : IsTarget A) (hcard : Fintype.card V = 99) :
    W5 A true false false false false false false true false false = 53056080 := by
  have h := flip2 hA hcard true false false false false false true false false
  have hR : R5 false false true false false false true false false = 62536320 := by decide
  rw [hR, W5_ttffffftff hA hcard] at h
  linarith

theorem W5_tffffffftf (hA : IsTarget A) (hcard : Fintype.card V = 99) :
    W5 A true false false false false false false false true false = 53056080 := by
  have h := flip2 hA hcard true false false false false false false true false
  have hR : R5 false false true false false false false false true = 62536320 := by decide
  rw [hR, W5_ttfffffftf hA hcard] at h
  linarith

theorem W5_tfffffffft (hA : IsTarget A) (hcard : Fintype.card V = 99) :
    W5 A true false false false false false false false false true = 53056080 := by
  have h := flip2 hA hcard true false false false false false false false true
  have hR : R5 false false true false true false false false false = 61704720 := by decide
  rw [hR, W5_ttffffffft hA hcard] at h
  linarith

theorem W5_fttfffffff (hA : IsTarget A) (hcard : Fintype.card V = 99) :
    W5 A false true true false false false false false false false = 52224480 := by
  have h := flip1 hA hcard true true false false false false false false false
  have hR : R5 false false true false false true false false false = 60706800 := by decide
  rw [hR, W5_tttfffffff hA hcard] at h
  linarith

theorem W5_ftftffffff (hA : IsTarget A) (hcard : Fintype.card V = 99) :
    W5 A false true false true false false false false false false = 52224480 := by
  have h := flip1 hA hcard true false true false false false false false false
  have hR : R5 false false true false false false false true false = 60706800 := by decide
  rw [hR, W5_ttftffffff hA hcard] at h
  linarith

theorem W5_ftfftfffff (hA : IsTarget A) (hcard : Fintype.card V = 99) :
    W5 A false true false false true false false false false false = 52224480 := by
  have h := flip1 hA hcard true false false true false false false false false
  have hR : R5 false false true true false false false false false = 56465640 := by decide
  rw [hR, W5_ttfftfffff hA hcard] at h
  linarith

theorem W5_ftffftffff (hA : IsTarget A) (hcard : Fintype.card V = 99) :
    W5 A false true false false false true false false false false = 53056080 := by
  have h := flip1 hA hcard true false false false true false false false false
  have hR : R5 false false true false false false true false false = 62536320 := by decide
  rw [hR, W5_ttffftffff hA hcard] at h
  linarith

theorem W5_ftfffftfff (hA : IsTarget A) (hcard : Fintype.card V = 99) :
    W5 A false true false false false false true false false false = 53056080 := by
  have h := flip1 hA hcard true false false false false true false false false
  have hR : R5 false false true false false false false false true = 62536320 := by decide
  rw [hR, W5_ttfffftfff hA hcard] at h
  linarith

theorem W5_ftffffftff (hA : IsTarget A) (hcard : Fintype.card V = 99) :
    W5 A false true false false false false false true false false = 52224480 := by
  have h := flip1 hA hcard true false false false false false true false false
  have hR : R5 true false true false false false false false false = 61704720 := by decide
  rw [hR, W5_ttffffftff hA hcard] at h
  linarith

theorem W5_ftfffffftf (hA : IsTarget A) (hcard : Fintype.card V = 99) :
    W5 A false true false false false false false false true false = 52224480 := by
  have h := flip1 hA hcard true false false false false false false true false
  have hR : R5 false true true false false false false false false = 61704720 := by decide
  rw [hR, W5_ttfffffftf hA hcard] at h
  linarith

theorem W5_ftffffffft (hA : IsTarget A) (hcard : Fintype.card V = 99) :
    W5 A false true false false false false false false false true = 53056080 := by
  have h := flip1 hA hcard true false false false false false false false true
  have hR : R5 false false true false true false false false false = 61704720 := by decide
  rw [hR, W5_ttffffffft hA hcard] at h
  linarith

theorem W5_ffttffffff (hA : IsTarget A) (hcard : Fintype.card V = 99) :
    W5 A false false true true false false false false false false = 52224480 := by
  have h := flip1 hA hcard false true true false false false false false false
  have hR : R5 false false false false false true false true false = 60706800 := by decide
  rw [hR, W5_tfttffffff hA hcard] at h
  linarith

theorem W5_fftftfffff (hA : IsTarget A) (hcard : Fintype.card V = 99) :
    W5 A false false true false true false false false false false = 53056080 := by
  have h := flip1 hA hcard false true false true false false false false false
  have hR : R5 false false false true false true false false false = 62536320 := by decide
  rw [hR, W5_tftftfffff hA hcard] at h
  linarith

theorem W5_fftfftffff (hA : IsTarget A) (hcard : Fintype.card V = 99) :
    W5 A false false true false false true false false false false = 52224480 := by
  have h := flip1 hA hcard false true false false true false false false false
  have hR : R5 false false false false false true true false false = 56465640 := by decide
  rw [hR, W5_tftfftffff hA hcard] at h
  linarith

theorem W5_fftffftfff (hA : IsTarget A) (hcard : Fintype.card V = 99) :
    W5 A false false true false false false true false false false = 53056080 := by
  have h := flip1 hA hcard false true false false false true false false false
  have hR : R5 false false false false false true false false true = 62536320 := by decide
  rw [hR, W5_tftffftfff hA hcard] at h
  linarith

theorem W5_fftfffftff (hA : IsTarget A) (hcard : Fintype.card V = 99) :
    W5 A false false true false false false false true false false = 52224480 := by
  have h := flip1 hA hcard false true false false false false true false false
  have hR : R5 true false false false false true false false false = 61704720 := by decide
  rw [hR, W5_tftfffftff hA hcard] at h
  linarith

theorem W5_fftffffftf (hA : IsTarget A) (hcard : Fintype.card V = 99) :
    W5 A false false true false false false false false true false = 53056080 := by
  have h := flip1 hA hcard false true false false false false false true false
  have hR : R5 false true false false false true false false false = 61704720 := by decide
  rw [hR, W5_tftffffftf hA hcard] at h
  linarith

theorem W5_fftfffffft (hA : IsTarget A) (hcard : Fintype.card V = 99) :
    W5 A false false true false false false false false false true = 52224480 := by
  have h := flip1 hA hcard false true false false false false false false true
  have hR : R5 false false false false true true false false false = 61704720 := by decide
  rw [hR, W5_tftfffffft hA hcard] at h
  linarith

theorem W5_fffttfffff (hA : IsTarget A) (hcard : Fintype.card V = 99) :
    W5 A false false false true true false false false false false = 53056080 := by
  have h := flip1 hA hcard false false true true false false false false false
  have hR : R5 false false false true false false false true false = 62536320 := by decide
  rw [hR, W5_tffttfffff hA hcard] at h
  linarith

theorem W5_ffftftffff (hA : IsTarget A) (hcard : Fintype.card V = 99) :
    W5 A false false false true false true false false false false = 53056080 := by
  have h := flip1 hA hcard false false true false true false false false false
  have hR : R5 false false false false false false true true false = 62536320 := by decide
  rw [hR, W5_tfftftffff hA hcard] at h
  linarith

theorem W5_ffftfftfff (hA : IsTarget A) (hcard : Fintype.card V = 99) :
    W5 A false false false true false false true false false false = 52224480 := by
  have h := flip1 hA hcard false false true false false true false false false
  have hR : R5 false false false false false false false true true = 56465640 := by decide
  rw [hR, W5_tfftfftfff hA hcard] at h
  linarith

theorem W5_ffftffftff (hA : IsTarget A) (hcard : Fintype.card V = 99) :
    W5 A false false false true false false false true false false = 53056080 := by
  have h := flip1 hA hcard false false true false false false true false false
  have hR : R5 true false false false false false false true false = 61704720 := by decide
  rw [hR, W5_tfftffftff hA hcard] at h
  linarith

theorem W5_ffftfffftf (hA : IsTarget A) (hcard : Fintype.card V = 99) :
    W5 A false false false true false false false false true false = 52224480 := by
  have h := flip1 hA hcard false false true false false false false true false
  have hR : R5 false true false false false false false true false = 61704720 := by decide
  rw [hR, W5_tfftfffftf hA hcard] at h
  linarith

theorem W5_ffftffffft (hA : IsTarget A) (hcard : Fintype.card V = 99) :
    W5 A false false false true false false false false false true = 52224480 := by
  have h := flip1 hA hcard false false true false false false false false true
  have hR : R5 false false false false true false false true false = 61704720 := by decide
  rw [hR, W5_tfftffffft hA hcard] at h
  linarith

theorem W5_ffffttffff (hA : IsTarget A) (hcard : Fintype.card V = 99) :
    W5 A false false false false true true false false false false = 52224480 := by
  have h := flip1 hA hcard false false false true true false false false false
  have hR : R5 false false false true false false true false false = 60706800 := by decide
  rw [hR, W5_tfffttffff hA hcard] at h
  linarith

theorem W5_fffftftfff (hA : IsTarget A) (hcard : Fintype.card V = 99) :
    W5 A false false false false true false true false false false = 52224480 := by
  have h := flip1 hA hcard false false false true false true false false false
  have hR : R5 false false false true false false false false true = 60706800 := by decide
  rw [hR, W5_tffftftfff hA hcard] at h
  linarith

theorem W5_fffftfftff (hA : IsTarget A) (hcard : Fintype.card V = 99) :
    W5 A false false false false true false false true false false = 52224480 := by
  have h := flip1 hA hcard false false false true false false true false false
  have hR : R5 true false false true false false false false false = 61704720 := by decide
  rw [hR, W5_tffftfftff hA hcard] at h
  linarith

theorem W5_fffftffftf (hA : IsTarget A) (hcard : Fintype.card V = 99) :
    W5 A false false false false true false false false true false = 52224480 := by
  have h := flip1 hA hcard false false false true false false false true false
  have hR : R5 false true false true false false false false false = 61704720 := by decide
  rw [hR, W5_tffftffftf hA hcard] at h
  linarith

theorem W5_fffftfffft (hA : IsTarget A) (hcard : Fintype.card V = 99) :
    W5 A false false false false true false false false false true = 53056080 := by
  have h := flip1 hA hcard false false false true false false false false true
  have hR : R5 false false false true true false false false false = 61704720 := by decide
  rw [hR, W5_tffftfffft hA hcard] at h
  linarith

theorem W5_fffffttfff (hA : IsTarget A) (hcard : Fintype.card V = 99) :
    W5 A false false false false false true true false false false = 52224480 := by
  have h := flip1 hA hcard false false false false true true false false false
  have hR : R5 false false false false false false true false true = 60706800 := by decide
  rw [hR, W5_tffffttfff hA hcard] at h
  linarith

theorem W5_ffffftftff (hA : IsTarget A) (hcard : Fintype.card V = 99) :
    W5 A false false false false false true false true false false = 52224480 := by
  have h := flip1 hA hcard false false false false true false true false false
  have hR : R5 true false false false false false true false false = 61704720 := by decide
  rw [hR, W5_tfffftftff hA hcard] at h
  linarith

theorem W5_ffffftfftf (hA : IsTarget A) (hcard : Fintype.card V = 99) :
    W5 A false false false false false true false false true false = 53056080 := by
  have h := flip1 hA hcard false false false false true false false true false
  have hR : R5 false true false false false false true false false = 61704720 := by decide
  rw [hR, W5_tfffftfftf hA hcard] at h
  linarith

theorem W5_ffffftffft (hA : IsTarget A) (hcard : Fintype.card V = 99) :
    W5 A false false false false false true false false false true = 52224480 := by
  have h := flip1 hA hcard false false false false true false false false true
  have hR : R5 false false false false true false true false false = 61704720 := by decide
  rw [hR, W5_tfffftffft hA hcard] at h
  linarith

theorem W5_ffffffttff (hA : IsTarget A) (hcard : Fintype.card V = 99) :
    W5 A false false false false false false true true false false = 53056080 := by
  have h := flip1 hA hcard false false false false false true true false false
  have hR : R5 true false false false false false false false true = 61704720 := by decide
  rw [hR, W5_tfffffttff hA hcard] at h
  linarith

theorem W5_fffffftftf (hA : IsTarget A) (hcard : Fintype.card V = 99) :
    W5 A false false false false false false true false true false = 52224480 := by
  have h := flip1 hA hcard false false false false false true false true false
  have hR : R5 false true false false false false false false true = 61704720 := by decide
  rw [hR, W5_tffffftftf hA hcard] at h
  linarith

theorem W5_fffffftfft (hA : IsTarget A) (hcard : Fintype.card V = 99) :
    W5 A false false false false false false true false false true = 52224480 := by
  have h := flip1 hA hcard false false false false false true false false true
  have hR : R5 false false false false true false false false true = 61704720 := by decide
  rw [hR, W5_tffffftfft hA hcard] at h
  linarith

theorem W5_fffffffttf (hA : IsTarget A) (hcard : Fintype.card V = 99) :
    W5 A false false false false false false false true true false = 52224480 := by
  have h := flip1 hA hcard false false false false false false true true false
  have hR : R5 true true false false false false false false false = 60873120 := by decide
  rw [hR, W5_tffffffttf hA hcard] at h
  linarith

theorem W5_ffffffftft (hA : IsTarget A) (hcard : Fintype.card V = 99) :
    W5 A false false false false false false false true false true = 52224480 := by
  have h := flip1 hA hcard false false false false false false true false true
  have hR : R5 true false false false true false false false false = 60873120 := by decide
  rw [hR, W5_tfffffftft hA hcard] at h
  linarith

theorem W5_fffffffftt (hA : IsTarget A) (hcard : Fintype.card V = 99) :
    W5 A false false false false false false false false true true = 52224480 := by
  have h := flip1 hA hcard false false false false false false false true true
  have hR : R5 false true false false true false false false false = 60873120 := by decide
  rw [hR, W5_tffffffftt hA hcard] at h
  linarith

theorem W5_tfffffffff (hA : IsTarget A) (hcard : Fintype.card V = 99) :
    W5 A true false false false false false false false false false = 310186800 := by
  have h := flip2 hA hcard true false false false false false false false false
  have hR : R5 false false true false false false false false false = 362411280 := by decide
  rw [hR, W5_ttffffffff hA hcard] at h
  linarith

theorem W5_ftffffffff (hA : IsTarget A) (hcard : Fintype.card V = 99) :
    W5 A false true false false false false false false false false = 310186800 := by
  have h := flip1 hA hcard true false false false false false false false false
  have hR : R5 false false true false false false false false false = 362411280 := by decide
  rw [hR, W5_ttffffffff hA hcard] at h
  linarith

theorem W5_fftfffffff (hA : IsTarget A) (hcard : Fintype.card V = 99) :
    W5 A false false true false false false false false false false = 310186800 := by
  have h := flip1 hA hcard false true false false false false false false false
  have hR : R5 false false false false false true false false false = 362411280 := by decide
  rw [hR, W5_tftfffffff hA hcard] at h
  linarith

theorem W5_ffftffffff (hA : IsTarget A) (hcard : Fintype.card V = 99) :
    W5 A false false false true false false false false false false = 310186800 := by
  have h := flip1 hA hcard false false true false false false false false false
  have hR : R5 false false false false false false false true false = 362411280 := by decide
  rw [hR, W5_tfftffffff hA hcard] at h
  linarith

theorem W5_fffftfffff (hA : IsTarget A) (hcard : Fintype.card V = 99) :
    W5 A false false false false true false false false false false = 310186800 := by
  have h := flip1 hA hcard false false false true false false false false false
  have hR : R5 false false false true false false false false false = 362411280 := by decide
  rw [hR, W5_tffftfffff hA hcard] at h
  linarith

theorem W5_ffffftffff (hA : IsTarget A) (hcard : Fintype.card V = 99) :
    W5 A false false false false false true false false false false = 310186800 := by
  have h := flip1 hA hcard false false false false true false false false false
  have hR : R5 false false false false false false true false false = 362411280 := by decide
  rw [hR, W5_tfffftffff hA hcard] at h
  linarith

theorem W5_fffffftfff (hA : IsTarget A) (hcard : Fintype.card V = 99) :
    W5 A false false false false false false true false false false = 310186800 := by
  have h := flip1 hA hcard false false false false false true false false false
  have hR : R5 false false false false false false false false true = 362411280 := by decide
  rw [hR, W5_tffffftfff hA hcard] at h
  linarith

theorem W5_ffffffftff (hA : IsTarget A) (hcard : Fintype.card V = 99) :
    W5 A false false false false false false false true false false = 310186800 := by
  have h := flip1 hA hcard false false false false false false true false false
  have hR : R5 true false false false false false false false false = 363242880 := by decide
  rw [hR, W5_tfffffftff hA hcard] at h
  linarith

theorem W5_fffffffftf (hA : IsTarget A) (hcard : Fintype.card V = 99) :
    W5 A false false false false false false false false true false = 310186800 := by
  have h := flip1 hA hcard false false false false false false false true false
  have hR : R5 false true false false false false false false false = 363242880 := by decide
  rw [hR, W5_tffffffftf hA hcard] at h
  linarith

theorem W5_ffffffffft (hA : IsTarget A) (hcard : Fintype.card V = 99) :
    W5 A false false false false false false false false false true = 310186800 := by
  have h := flip1 hA hcard false false false false false false false false true
  have hR : R5 false false false false true false false false false = 363242880 := by decide
  rw [hR, W5_tfffffffft hA hcard] at h
  linarith

theorem W5_ffffffffff (hA : IsTarget A) (hcard : Fintype.card V = 99) :
    W5 A false false false false false false false false false false = 1760330880 := by
  have h := flip1 hA hcard false false false false false false false false false
  have hR : R5 false false false false false false false false false = 2070517680 := by decide
  rw [hR, W5_tfffffffff hA hcard] at h
  linarith

end Conway99LP.L5
