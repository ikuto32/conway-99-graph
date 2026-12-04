import Mathlib
import ShortVector
import LPDefs
import LPSmall4a
import LPSmall4b
import LPSmall5a
import LPSmall5b
import LPSmall5c
import LPSmall5w5
import LPSmall5p1
import LPSmall5p2
import LPSmall5p3
import LPSmall5p4

/-!
# Layer 5 of the signed vectors: the sum over the patterns, in chunks of 32 (1/4)

`chunk_xxxxx` evaluates the sum of `W5 * Phi5 g` over the 32 patterns whose first five labels
(pairs `ab, ac, ad, ae, bc`) are `xxxxx`.  (Generated file.)
-/

namespace Conway99LP.L5

open Conway99 Conway99LP.L4

variable {V : Type*} [Fintype V] [DecidableEq V] {A : Matrix V V ℤ}

theorem chunk_ttttt (hA : IsTarget A) (hcard : Fintype.card V = 99) (g : ℤ → ℝ) :
    chunk A g true true true true true =
      665280 * g 90 + 66528 * g 100 + 133056 * g 108 + 665280 * g 118 + 665280 * g 126 + 1995840 *
      g 154 + 266112 * g 172 + 33264 * g 180 + 665280 * g 190 + 332640 * g 198 := by
  simp only [chunk, Fintype.sum_bool, iota_true, iota_false,
    W5_tttttttttt hA hcard, W5_tttttttttf hA hcard, W5_ttttttttft hA hcard, W5_ttttttttff hA
    hcard, W5_tttttttftt hA hcard, W5_tttttttftf hA hcard, W5_tttttttfft hA hcard, W5_tttttttfff
    hA hcard, W5_ttttttfttt hA hcard, W5_ttttttfttf hA hcard, W5_ttttttftft hA hcard,
    W5_ttttttftff hA hcard, W5_ttttttfftt hA hcard, W5_ttttttfftf hA hcard, W5_ttttttffft hA
    hcard, W5_ttttttffff hA hcard, W5_tttttftttt hA hcard, W5_tttttftttf hA hcard, W5_tttttfttft
    hA hcard, W5_tttttfttff hA hcard, W5_tttttftftt hA hcard, W5_tttttftftf hA hcard,
    W5_tttttftfft hA hcard, W5_tttttftfff hA hcard, W5_tttttffttt hA hcard, W5_tttttffttf hA
    hcard, W5_tttttfftft hA hcard, W5_tttttfftff hA hcard, W5_tttttffftt hA hcard, W5_tttttffftf
    hA hcard, W5_tttttfffft hA hcard, W5_tttttfffff hA hcard,
    Phi5_tttttttttt g, Phi5_tttttttttf g, Phi5_ttttttttft g, Phi5_ttttttttff g, Phi5_tttttttftt g,
    Phi5_tttttttftf g, Phi5_tttttttfft g, Phi5_tttttttfff g, Phi5_ttttttfttt g, Phi5_ttttttfttf g,
    Phi5_ttttttftft g, Phi5_ttttttftff g, Phi5_ttttttfftt g, Phi5_ttttttfftf g, Phi5_ttttttffft g,
    Phi5_ttttttffff g, Phi5_tttttftttt g, Phi5_tttttftttf g, Phi5_tttttfttft g, Phi5_tttttfttff g,
    Phi5_tttttftftt g, Phi5_tttttftftf g, Phi5_tttttftfft g, Phi5_tttttftfff g, Phi5_tttttffttt g,
    Phi5_tttttffttf g, Phi5_tttttfftft g, Phi5_tttttfftff g, Phi5_tttttffftt g, Phi5_tttttffftf g,
    Phi5_tttttfffft g, Phi5_tttttfffff g]
  push_cast
  ring

theorem chunk_ttttf (hA : IsTarget A) (hcard : Fintype.card V = 99) (g : ℤ → ℝ) :
    chunk A g true true true true false =
      3326400 * g 90 + 133056 * g 100 + 10910592 * g 108 + 3326400 * g 118 + 3326400 * g 126 +
      15966720 * g 136 + 9979200 * g 154 + 11176704 * g 172 + 66528 * g 180 + 3326400 * g 190 +
      1663200 * g 198 + 2661120 * g 216 := by
  simp only [chunk, Fintype.sum_bool, iota_true, iota_false,
    W5_ttttfttttt hA hcard, W5_ttttfttttf hA hcard, W5_ttttftttft hA hcard, W5_ttttftttff hA
    hcard, W5_ttttfttftt hA hcard, W5_ttttfttftf hA hcard, W5_ttttfttfft hA hcard, W5_ttttfttfff
    hA hcard, W5_ttttftfttt hA hcard, W5_ttttftfttf hA hcard, W5_ttttftftft hA hcard,
    W5_ttttftftff hA hcard, W5_ttttftfftt hA hcard, W5_ttttftfftf hA hcard, W5_ttttftffft hA
    hcard, W5_ttttftffff hA hcard, W5_ttttfftttt hA hcard, W5_ttttfftttf hA hcard, W5_ttttffttft
    hA hcard, W5_ttttffttff hA hcard, W5_ttttfftftt hA hcard, W5_ttttfftftf hA hcard,
    W5_ttttfftfft hA hcard, W5_ttttfftfff hA hcard, W5_ttttfffttt hA hcard, W5_ttttfffttf hA
    hcard, W5_ttttffftft hA hcard, W5_ttttffftff hA hcard, W5_ttttfffftt hA hcard, W5_ttttfffftf
    hA hcard, W5_ttttffffft hA hcard, W5_ttttffffff hA hcard,
    Phi5_ttttfttttt g, Phi5_ttttfttttf g, Phi5_ttttftttft g, Phi5_ttttftttff g, Phi5_ttttfttftt g,
    Phi5_ttttfttftf g, Phi5_ttttfttfft g, Phi5_ttttfttfff g, Phi5_ttttftfttt g, Phi5_ttttftfttf g,
    Phi5_ttttftftft g, Phi5_ttttftftff g, Phi5_ttttftfftt g, Phi5_ttttftfftf g, Phi5_ttttftffft g,
    Phi5_ttttftffff g, Phi5_ttttfftttt g, Phi5_ttttfftttf g, Phi5_ttttffttft g, Phi5_ttttffttff g,
    Phi5_ttttfftftt g, Phi5_ttttfftftf g, Phi5_ttttfftfft g, Phi5_ttttfftfff g, Phi5_ttttfffttt g,
    Phi5_ttttfffttf g, Phi5_ttttffftft g, Phi5_ttttffftff g, Phi5_ttttfffftt g, Phi5_ttttfffftf g,
    Phi5_ttttffffft g, Phi5_ttttffffff g]
  push_cast
  ring

theorem chunk_tttft (hA : IsTarget A) (hcard : Fintype.card V = 99) (g : ℤ → ℝ) :
    chunk A g true true true false true =
      1663200 * g 72 + 332640 * g 82 + 1796256 * g 90 + 1729728 * g 100 + 1862784 * g 108 +
      2528064 * g 118 + 1729728 * g 126 + 6918912 * g 136 + 3459456 * g 144 + 4590432 * g 154 +
      1796256 * g 162 + 8515584 * g 172 + 1663200 * g 180 + 3193344 * g 190 + 133056 * g 208 := by
  simp only [chunk, Fintype.sum_bool, iota_true, iota_false,
    W5_tttftttttt hA hcard, W5_tttftttttf hA hcard, W5_tttfttttft hA hcard, W5_tttfttttff hA
    hcard, W5_tttftttftt hA hcard, W5_tttftttftf hA hcard, W5_tttftttfft hA hcard, W5_tttftttfff
    hA hcard, W5_tttfttfttt hA hcard, W5_tttfttfttf hA hcard, W5_tttfttftft hA hcard,
    W5_tttfttftff hA hcard, W5_tttfttfftt hA hcard, W5_tttfttfftf hA hcard, W5_tttfttffft hA
    hcard, W5_tttfttffff hA hcard, W5_tttftftttt hA hcard, W5_tttftftttf hA hcard, W5_tttftfttft
    hA hcard, W5_tttftfttff hA hcard, W5_tttftftftt hA hcard, W5_tttftftftf hA hcard,
    W5_tttftftfft hA hcard, W5_tttftftfff hA hcard, W5_tttftffttt hA hcard, W5_tttftffttf hA
    hcard, W5_tttftfftft hA hcard, W5_tttftfftff hA hcard, W5_tttftffftt hA hcard, W5_tttftffftf
    hA hcard, W5_tttftfffft hA hcard, W5_tttftfffff hA hcard,
    Phi5_tttftttttt g, Phi5_tttftttttf g, Phi5_tttfttttft g, Phi5_tttfttttff g, Phi5_tttftttftt g,
    Phi5_tttftttftf g, Phi5_tttftttfft g, Phi5_tttftttfff g, Phi5_tttfttfttt g, Phi5_tttfttfttf g,
    Phi5_tttfttftft g, Phi5_tttfttftff g, Phi5_tttfttfftt g, Phi5_tttfttfftf g, Phi5_tttfttffft g,
    Phi5_tttfttffff g, Phi5_tttftftttt g, Phi5_tttftftttf g, Phi5_tttftfttft g, Phi5_tttftfttff g,
    Phi5_tttftftftt g, Phi5_tttftftftf g, Phi5_tttftftfft g, Phi5_tttftftfff g, Phi5_tttftffttt g,
    Phi5_tttftffttf g, Phi5_tttftfftft g, Phi5_tttftfftff g, Phi5_tttftffftt g, Phi5_tttftffftf g,
    Phi5_tttftfffft g, Phi5_tttftfffff g]
  push_cast
  ring

theorem chunk_tttff (hA : IsTarget A) (hcard : Fintype.card V = 99) (g : ℤ → ℝ) :
    chunk A g true true true false false =
      3326400 * g 72 + 665280 * g 82 + 21555072 * g 90 + 13438656 * g 100 + 33663168 * g 108 +
      58943808 * g 118 + 57347136 * g 126 + 63733824 * g 136 + 16898112 * g 144 + 115958304 * g
      154 + 4590432 * g 162 + 46968768 * g 172 + 13305600 * g 180 + 24349248 * g 190 + 16964640 *
      g 198 + 10245312 * g 208 + 997920 * g 226 := by
  simp only [chunk, Fintype.sum_bool, iota_true, iota_false,
    W5_tttffttttt hA hcard, W5_tttffttttf hA hcard, W5_tttfftttft hA hcard, W5_tttfftttff hA
    hcard, W5_tttffttftt hA hcard, W5_tttffttftf hA hcard, W5_tttffttfft hA hcard, W5_tttffttfff
    hA hcard, W5_tttfftfttt hA hcard, W5_tttfftfttf hA hcard, W5_tttfftftft hA hcard,
    W5_tttfftftff hA hcard, W5_tttfftfftt hA hcard, W5_tttfftfftf hA hcard, W5_tttfftffft hA
    hcard, W5_tttfftffff hA hcard, W5_tttffftttt hA hcard, W5_tttffftttf hA hcard, W5_tttfffttft
    hA hcard, W5_tttfffttff hA hcard, W5_tttffftftt hA hcard, W5_tttffftftf hA hcard,
    W5_tttffftfft hA hcard, W5_tttffftfff hA hcard, W5_tttffffttt hA hcard, W5_tttffffttf hA
    hcard, W5_tttfffftft hA hcard, W5_tttfffftff hA hcard, W5_tttffffftt hA hcard, W5_tttffffftf
    hA hcard, W5_tttfffffft hA hcard, W5_tttfffffff hA hcard,
    Phi5_tttffttttt g, Phi5_tttffttttf g, Phi5_tttfftttft g, Phi5_tttfftttff g, Phi5_tttffttftt g,
    Phi5_tttffttftf g, Phi5_tttffttfft g, Phi5_tttffttfff g, Phi5_tttfftfttt g, Phi5_tttfftfttf g,
    Phi5_tttfftftft g, Phi5_tttfftftff g, Phi5_tttfftfftt g, Phi5_tttfftfftf g, Phi5_tttfftffft g,
    Phi5_tttfftffff g, Phi5_tttffftttt g, Phi5_tttffftttf g, Phi5_tttfffttft g, Phi5_tttfffttff g,
    Phi5_tttffftftt g, Phi5_tttffftftf g, Phi5_tttffftfft g, Phi5_tttffftfff g, Phi5_tttffffttt g,
    Phi5_tttffffttf g, Phi5_tttfffftft g, Phi5_tttfffftff g, Phi5_tttffffftt g, Phi5_tttffffftf g,
    Phi5_tttfffffft g, Phi5_tttfffffff g]
  push_cast
  ring

theorem chunk_ttftt (hA : IsTarget A) (hcard : Fintype.card V = 99) (g : ℤ → ℝ) :
    chunk A g true true false true true =
      1663200 * g 72 + 332640 * g 82 + 1796256 * g 90 + 1729728 * g 100 + 1862784 * g 108 +
      2528064 * g 118 + 1729728 * g 126 + 6918912 * g 136 + 3459456 * g 144 + 4590432 * g 154 +
      1796256 * g 162 + 8515584 * g 172 + 1663200 * g 180 + 3193344 * g 190 + 133056 * g 208 := by
  simp only [chunk, Fintype.sum_bool, iota_true, iota_false,
    W5_ttfttttttt hA hcard, W5_ttfttttttf hA hcard, W5_ttftttttft hA hcard, W5_ttftttttff hA
    hcard, W5_ttfttttftt hA hcard, W5_ttfttttftf hA hcard, W5_ttfttttfft hA hcard, W5_ttfttttfff
    hA hcard, W5_ttftttfttt hA hcard, W5_ttftttfttf hA hcard, W5_ttftttftft hA hcard,
    W5_ttftttftff hA hcard, W5_ttftttfftt hA hcard, W5_ttftttfftf hA hcard, W5_ttftttffft hA
    hcard, W5_ttftttffff hA hcard, W5_ttfttftttt hA hcard, W5_ttfttftttf hA hcard, W5_ttfttfttft
    hA hcard, W5_ttfttfttff hA hcard, W5_ttfttftftt hA hcard, W5_ttfttftftf hA hcard,
    W5_ttfttftfft hA hcard, W5_ttfttftfff hA hcard, W5_ttfttffttt hA hcard, W5_ttfttffttf hA
    hcard, W5_ttfttfftft hA hcard, W5_ttfttfftff hA hcard, W5_ttfttffftt hA hcard, W5_ttfttffftf
    hA hcard, W5_ttfttfffft hA hcard, W5_ttfttfffff hA hcard,
    Phi5_ttfttttttt g, Phi5_ttfttttttf g, Phi5_ttftttttft g, Phi5_ttftttttff g, Phi5_ttfttttftt g,
    Phi5_ttfttttftf g, Phi5_ttfttttfft g, Phi5_ttfttttfff g, Phi5_ttftttfttt g, Phi5_ttftttfttf g,
    Phi5_ttftttftft g, Phi5_ttftttftff g, Phi5_ttftttfftt g, Phi5_ttftttfftf g, Phi5_ttftttffft g,
    Phi5_ttftttffff g, Phi5_ttfttftttt g, Phi5_ttfttftttf g, Phi5_ttfttfttft g, Phi5_ttfttfttff g,
    Phi5_ttfttftftt g, Phi5_ttfttftftf g, Phi5_ttfttftfft g, Phi5_ttfttftfff g, Phi5_ttfttffttt g,
    Phi5_ttfttffttf g, Phi5_ttfttfftft g, Phi5_ttfttfftff g, Phi5_ttfttffftt g, Phi5_ttfttffftf g,
    Phi5_ttfttfffft g, Phi5_ttfttfffff g]
  push_cast
  ring

theorem chunk_ttftf (hA : IsTarget A) (hcard : Fintype.card V = 99) (g : ℤ → ℝ) :
    chunk A g true true false true false =
      3326400 * g 72 + 665280 * g 82 + 21555072 * g 90 + 13438656 * g 100 + 33663168 * g 108 +
      58943808 * g 118 + 57347136 * g 126 + 63733824 * g 136 + 16898112 * g 144 + 115958304 * g
      154 + 4590432 * g 162 + 46968768 * g 172 + 13305600 * g 180 + 24349248 * g 190 + 16964640 *
      g 198 + 10245312 * g 208 + 997920 * g 226 := by
  simp only [chunk, Fintype.sum_bool, iota_true, iota_false,
    W5_ttftfttttt hA hcard, W5_ttftfttttf hA hcard, W5_ttftftttft hA hcard, W5_ttftftttff hA
    hcard, W5_ttftfttftt hA hcard, W5_ttftfttftf hA hcard, W5_ttftfttfft hA hcard, W5_ttftfttfff
    hA hcard, W5_ttftftfttt hA hcard, W5_ttftftfttf hA hcard, W5_ttftftftft hA hcard,
    W5_ttftftftff hA hcard, W5_ttftftfftt hA hcard, W5_ttftftfftf hA hcard, W5_ttftftffft hA
    hcard, W5_ttftftffff hA hcard, W5_ttftfftttt hA hcard, W5_ttftfftttf hA hcard, W5_ttftffttft
    hA hcard, W5_ttftffttff hA hcard, W5_ttftfftftt hA hcard, W5_ttftfftftf hA hcard,
    W5_ttftfftfft hA hcard, W5_ttftfftfff hA hcard, W5_ttftfffttt hA hcard, W5_ttftfffttf hA
    hcard, W5_ttftffftft hA hcard, W5_ttftffftff hA hcard, W5_ttftfffftt hA hcard, W5_ttftfffftf
    hA hcard, W5_ttftffffft hA hcard, W5_ttftffffff hA hcard,
    Phi5_ttftfttttt g, Phi5_ttftfttttf g, Phi5_ttftftttft g, Phi5_ttftftttff g, Phi5_ttftfttftt g,
    Phi5_ttftfttftf g, Phi5_ttftfttfft g, Phi5_ttftfttfff g, Phi5_ttftftfttt g, Phi5_ttftftfttf g,
    Phi5_ttftftftft g, Phi5_ttftftftff g, Phi5_ttftftfftt g, Phi5_ttftftfftf g, Phi5_ttftftffft g,
    Phi5_ttftftffff g, Phi5_ttftfftttt g, Phi5_ttftfftttf g, Phi5_ttftffttft g, Phi5_ttftffttff g,
    Phi5_ttftfftftt g, Phi5_ttftfftftf g, Phi5_ttftfftfft g, Phi5_ttftfftfff g, Phi5_ttftfffttt g,
    Phi5_ttftfffttf g, Phi5_ttftffftft g, Phi5_ttftffftff g, Phi5_ttftfffftt g, Phi5_ttftfffftf g,
    Phi5_ttftffffft g, Phi5_ttftffffff g]
  push_cast
  ring

theorem chunk_ttfft (hA : IsTarget A) (hcard : Fintype.card V = 99) (g : ℤ → ℝ) :
    chunk A g true true false false true =
      1330560 * g 64 + 6652800 * g 72 + 9812880 * g 82 + 21089376 * g 90 + 6852384 * g 100 +
      9779616 * g 108 + 4856544 * g 118 + 6054048 * g 126 + 30868992 * g 136 + 17430336 * g 144 +
      89912592 * g 154 + 28241136 * g 162 + 41979168 * g 172 + 6719328 * g 180 + 7517664 * g 190 +
      665280 * g 198 + 133056 * g 208 := by
  simp only [chunk, Fintype.sum_bool, iota_true, iota_false,
    W5_ttfftttttt hA hcard, W5_ttfftttttf hA hcard, W5_ttffttttft hA hcard, W5_ttffttttff hA
    hcard, W5_ttfftttftt hA hcard, W5_ttfftttftf hA hcard, W5_ttfftttfft hA hcard, W5_ttfftttfff
    hA hcard, W5_ttffttfttt hA hcard, W5_ttffttfttf hA hcard, W5_ttffttftft hA hcard,
    W5_ttffttftff hA hcard, W5_ttffttfftt hA hcard, W5_ttffttfftf hA hcard, W5_ttffttffft hA
    hcard, W5_ttffttffff hA hcard, W5_ttfftftttt hA hcard, W5_ttfftftttf hA hcard, W5_ttfftfttft
    hA hcard, W5_ttfftfttff hA hcard, W5_ttfftftftt hA hcard, W5_ttfftftftf hA hcard,
    W5_ttfftftfft hA hcard, W5_ttfftftfff hA hcard, W5_ttfftffttt hA hcard, W5_ttfftffttf hA
    hcard, W5_ttfftfftft hA hcard, W5_ttfftfftff hA hcard, W5_ttfftffftt hA hcard, W5_ttfftffftf
    hA hcard, W5_ttfftfffft hA hcard, W5_ttfftfffff hA hcard,
    Phi5_ttfftttttt g, Phi5_ttfftttttf g, Phi5_ttffttttft g, Phi5_ttffttttff g, Phi5_ttfftttftt g,
    Phi5_ttfftttftf g, Phi5_ttfftttfft g, Phi5_ttfftttfff g, Phi5_ttffttfttt g, Phi5_ttffttfttf g,
    Phi5_ttffttftft g, Phi5_ttffttftff g, Phi5_ttffttfftt g, Phi5_ttffttfftf g, Phi5_ttffttffft g,
    Phi5_ttffttffff g, Phi5_ttfftftttt g, Phi5_ttfftftttf g, Phi5_ttfftfttft g, Phi5_ttfftfttff g,
    Phi5_ttfftftftt g, Phi5_ttfftftftf g, Phi5_ttfftftfft g, Phi5_ttfftftfff g, Phi5_ttfftffttt g,
    Phi5_ttfftffttf g, Phi5_ttfftfftft g, Phi5_ttfftfftff g, Phi5_ttfftffftt g, Phi5_ttfftffftf g,
    Phi5_ttfftfffft g, Phi5_ttfftfffff g]
  push_cast
  ring

theorem chunk_ttfff (hA : IsTarget A) (hcard : Fintype.card V = 99) (g : ℤ → ℝ) :
    chunk A g true true false false false =
      3392928 * g 72 + 17962560 * g 82 + 78503040 * g 90 + 151550784 * g 100 + 269571456 * g 108 +
      351267840 * g 118 + 235509120 * g 126 + 748107360 * g 136 + 289862496 * g 144 + 403159680 *
      g 154 + 171642240 * g 162 + 414336384 * g 172 + 111101760 * g 180 + 196922880 * g 190 +
      33862752 * g 208 + 1995840 * g 226 := by
  simp only [chunk, Fintype.sum_bool, iota_true, iota_false,
    W5_ttfffttttt hA hcard, W5_ttfffttttf hA hcard, W5_ttffftttft hA hcard, W5_ttffftttff hA
    hcard, W5_ttfffttftt hA hcard, W5_ttfffttftf hA hcard, W5_ttfffttfft hA hcard, W5_ttfffttfff
    hA hcard, W5_ttffftfttt hA hcard, W5_ttffftfttf hA hcard, W5_ttffftftft hA hcard,
    W5_ttffftftff hA hcard, W5_ttffftfftt hA hcard, W5_ttffftfftf hA hcard, W5_ttffftffft hA
    hcard, W5_ttffftffff hA hcard, W5_ttfffftttt hA hcard, W5_ttfffftttf hA hcard, W5_ttffffttft
    hA hcard, W5_ttffffttff hA hcard, W5_ttfffftftt hA hcard, W5_ttfffftftf hA hcard,
    W5_ttfffftfft hA hcard, W5_ttfffftfff hA hcard, W5_ttfffffttt hA hcard, W5_ttfffffttf hA
    hcard, W5_ttffffftft hA hcard, W5_ttffffftff hA hcard, W5_ttfffffftt hA hcard, W5_ttfffffftf
    hA hcard, W5_ttffffffft hA hcard, W5_ttffffffff hA hcard,
    Phi5_ttfffttttt g, Phi5_ttfffttttf g, Phi5_ttffftttft g, Phi5_ttffftttff g, Phi5_ttfffttftt g,
    Phi5_ttfffttftf g, Phi5_ttfffttfft g, Phi5_ttfffttfff g, Phi5_ttffftfttt g, Phi5_ttffftfttf g,
    Phi5_ttffftftft g, Phi5_ttffftftff g, Phi5_ttffftfftt g, Phi5_ttffftfftf g, Phi5_ttffftffft g,
    Phi5_ttffftffff g, Phi5_ttfffftttt g, Phi5_ttfffftttf g, Phi5_ttffffttft g, Phi5_ttffffttff g,
    Phi5_ttfffftftt g, Phi5_ttfffftftf g, Phi5_ttfffftfft g, Phi5_ttfffftfff g, Phi5_ttfffffttt g,
    Phi5_ttfffffttf g, Phi5_ttffffftft g, Phi5_ttffffftff g, Phi5_ttfffffftt g, Phi5_ttfffffftf g,
    Phi5_ttffffffft g, Phi5_ttffffffff g]
  push_cast
  ring

end Conway99LP.L5
