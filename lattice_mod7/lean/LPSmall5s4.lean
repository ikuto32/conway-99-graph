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
# Layer 5 of the signed vectors: the sum over the patterns, in chunks of 32 (4/4)

`chunk_xxxxx` evaluates the sum of `W5 * Phi5 g` over the 32 patterns whose first five labels
(pairs `ab, ac, ad, ae, bc`) are `xxxxx`.  (Generated file.)
-/

namespace Conway99LP.L5

open Conway99 Conway99LP.L4

variable {V : Type*} [Fintype V] [DecidableEq V] {A : Matrix V V ℤ}

theorem chunk_ffttt (hA : IsTarget A) (hcard : Fintype.card V = 99) (g : ℤ → ℝ) :
    chunk A g false false true true true =
      1330560 * g 64 + 19293120 * g 82 + 2661120 * g 90 + 27209952 * g 100 + 30403296 * g 108 +
      45239040 * g 118 + 83825280 * g 126 + 45105984 * g 136 + 44706816 * g 144 + 99792000 * g 154
      + 19958400 * g 162 + 62868960 * g 172 + 66528 * g 180 + 47900160 * g 190 + 13837824 * g 208
      + 665280 * g 226 := by
  simp only [chunk, Fintype.sum_bool, iota_true, iota_false,
    W5_fftttttttt hA hcard, W5_fftttttttf hA hcard, W5_ffttttttft hA hcard, W5_ffttttttff hA
    hcard, W5_fftttttftt hA hcard, W5_fftttttftf hA hcard, W5_fftttttfft hA hcard, W5_fftttttfff
    hA hcard, W5_ffttttfttt hA hcard, W5_ffttttfttf hA hcard, W5_ffttttftft hA hcard,
    W5_ffttttftff hA hcard, W5_ffttttfftt hA hcard, W5_ffttttfftf hA hcard, W5_ffttttffft hA
    hcard, W5_ffttttffff hA hcard, W5_fftttftttt hA hcard, W5_fftttftttf hA hcard, W5_fftttfttft
    hA hcard, W5_fftttfttff hA hcard, W5_fftttftftt hA hcard, W5_fftttftftf hA hcard,
    W5_fftttftfft hA hcard, W5_fftttftfff hA hcard, W5_fftttffttt hA hcard, W5_fftttffttf hA
    hcard, W5_fftttfftft hA hcard, W5_fftttfftff hA hcard, W5_fftttffftt hA hcard, W5_fftttffftf
    hA hcard, W5_fftttfffft hA hcard, W5_fftttfffff hA hcard,
    Phi5_fftttttttt g, Phi5_fftttttttf g, Phi5_ffttttttft g, Phi5_ffttttttff g, Phi5_fftttttftt g,
    Phi5_fftttttftf g, Phi5_fftttttfft g, Phi5_fftttttfff g, Phi5_ffttttfttt g, Phi5_ffttttfttf g,
    Phi5_ffttttftft g, Phi5_ffttttftff g, Phi5_ffttttfftt g, Phi5_ffttttfftf g, Phi5_ffttttffft g,
    Phi5_ffttttffff g, Phi5_fftttftttt g, Phi5_fftttftttf g, Phi5_fftttfttft g, Phi5_fftttfttff g,
    Phi5_fftttftftt g, Phi5_fftttftftf g, Phi5_fftttftfft g, Phi5_fftttftfff g, Phi5_fftttffttt g,
    Phi5_fftttffttf g, Phi5_fftttfftft g, Phi5_fftttfftff g, Phi5_fftttffftt g, Phi5_fftttffftf g,
    Phi5_fftttfffft g, Phi5_fftttfffff g]
  push_cast
  ring

theorem chunk_ffttf (hA : IsTarget A) (hcard : Fintype.card V = 99) (g : ℤ → ℝ) :
    chunk A g false false true true false =
      10045728 * g 72 + 8482320 * g 82 + 96931296 * g 90 + 131193216 * g 100 + 248947776 * g 108 +
      310885344 * g 118 + 157737888 * g 126 + 733870368 * g 136 + 262586016 * g 144 + 393280272 *
      g 154 + 179924976 * g 162 + 393446592 * g 172 + 117754560 * g 180 + 156540384 * g 190 +
      665280 * g 198 + 20157984 * g 208 + 1330560 * g 226 := by
  simp only [chunk, Fintype.sum_bool, iota_true, iota_false,
    W5_ffttfttttt hA hcard, W5_ffttfttttf hA hcard, W5_ffttftttft hA hcard, W5_ffttftttff hA
    hcard, W5_ffttfttftt hA hcard, W5_ffttfttftf hA hcard, W5_ffttfttfft hA hcard, W5_ffttfttfff
    hA hcard, W5_ffttftfttt hA hcard, W5_ffttftfttf hA hcard, W5_ffttftftft hA hcard,
    W5_ffttftftff hA hcard, W5_ffttftfftt hA hcard, W5_ffttftfftf hA hcard, W5_ffttftffft hA
    hcard, W5_ffttftffff hA hcard, W5_ffttfftttt hA hcard, W5_ffttfftttf hA hcard, W5_ffttffttft
    hA hcard, W5_ffttffttff hA hcard, W5_ffttfftftt hA hcard, W5_ffttfftftf hA hcard,
    W5_ffttfftfft hA hcard, W5_ffttfftfff hA hcard, W5_ffttfffttt hA hcard, W5_ffttfffttf hA
    hcard, W5_ffttffftft hA hcard, W5_ffttffftff hA hcard, W5_ffttfffftt hA hcard, W5_ffttfffftf
    hA hcard, W5_ffttffffft hA hcard, W5_ffttffffff hA hcard,
    Phi5_ffttfttttt g, Phi5_ffttfttttf g, Phi5_ffttftttft g, Phi5_ffttftttff g, Phi5_ffttfttftt g,
    Phi5_ffttfttftf g, Phi5_ffttfttfft g, Phi5_ffttfttfff g, Phi5_ffttftfttt g, Phi5_ffttftfttf g,
    Phi5_ffttftftft g, Phi5_ffttftftff g, Phi5_ffttftfftt g, Phi5_ffttftfftf g, Phi5_ffttftffft g,
    Phi5_ffttftffff g, Phi5_ffttfftttt g, Phi5_ffttfftttf g, Phi5_ffttffttft g, Phi5_ffttffttff g,
    Phi5_ffttfftftt g, Phi5_ffttfftftf g, Phi5_ffttfftfft g, Phi5_ffttfftfff g, Phi5_ffttfffttt g,
    Phi5_ffttfffttf g, Phi5_ffttffftft g, Phi5_ffttffftff g, Phi5_ffttfffftt g, Phi5_ffttfffftf g,
    Phi5_ffttffffft g, Phi5_ffttffffff g]
  push_cast
  ring

theorem chunk_fftft (hA : IsTarget A) (hcard : Fintype.card V = 99) (g : ℤ → ℝ) :
    chunk A g false false true false true =
      1330560 * g 64 + 1663200 * g 72 + 52889760 * g 82 + 43176672 * g 90 + 254070432 * g 100 +
      177230592 * g 108 + 263517408 * g 118 + 290527776 * g 126 + 541937088 * g 136 + 485388288 *
      g 144 + 427309344 * g 154 + 132324192 * g 162 + 534419424 * g 172 + 14968800 * g 180 +
      188340768 * g 190 + 332640 * g 198 + 26744256 * g 208 + 665280 * g 226 := by
  simp only [chunk, Fintype.sum_bool, iota_true, iota_false,
    W5_fftftttttt hA hcard, W5_fftftttttf hA hcard, W5_fftfttttft hA hcard, W5_fftfttttff hA
    hcard, W5_fftftttftt hA hcard, W5_fftftttftf hA hcard, W5_fftftttfft hA hcard, W5_fftftttfff
    hA hcard, W5_fftfttfttt hA hcard, W5_fftfttfttf hA hcard, W5_fftfttftft hA hcard,
    W5_fftfttftff hA hcard, W5_fftfttfftt hA hcard, W5_fftfttfftf hA hcard, W5_fftfttffft hA
    hcard, W5_fftfttffff hA hcard, W5_fftftftttt hA hcard, W5_fftftftttf hA hcard, W5_fftftfttft
    hA hcard, W5_fftftfttff hA hcard, W5_fftftftftt hA hcard, W5_fftftftftf hA hcard,
    W5_fftftftfft hA hcard, W5_fftftftfff hA hcard, W5_fftftffttt hA hcard, W5_fftftffttf hA
    hcard, W5_fftftfftft hA hcard, W5_fftftfftff hA hcard, W5_fftftffftt hA hcard, W5_fftftffftf
    hA hcard, W5_fftftfffft hA hcard, W5_fftftfffff hA hcard,
    Phi5_fftftttttt g, Phi5_fftftttttf g, Phi5_fftfttttft g, Phi5_fftfttttff g, Phi5_fftftttftt g,
    Phi5_fftftttftf g, Phi5_fftftttfft g, Phi5_fftftttfff g, Phi5_fftfttfttt g, Phi5_fftfttfttf g,
    Phi5_fftfttftft g, Phi5_fftfttftff g, Phi5_fftfttfftt g, Phi5_fftfttfftf g, Phi5_fftfttffft g,
    Phi5_fftfttffff g, Phi5_fftftftttt g, Phi5_fftftftttf g, Phi5_fftftfttft g, Phi5_fftftfttff g,
    Phi5_fftftftftt g, Phi5_fftftftftf g, Phi5_fftftftfft g, Phi5_fftftftfff g, Phi5_fftftffttt g,
    Phi5_fftftffttf g, Phi5_fftftfftft g, Phi5_fftftfftff g, Phi5_fftftffftt g, Phi5_fftftffftf g,
    Phi5_fftftfffft g, Phi5_fftftfffff g]
  push_cast
  ring

theorem chunk_fftff (hA : IsTarget A) (hcard : Fintype.card V = 99) (g : ℤ → ℝ) :
    chunk A g false false true false false =
      3326400 * g 72 + 51891840 * g 82 + 129862656 * g 90 + 771192576 * g 100 + 916223616 * g 108
      + 3045851424 * g 118 + 2376114048 * g 126 + 2861568864 * g 136 + 1519033824 * g 144 +
      4599014112 * g 154 + 1446119136 * g 162 + 1892987712 * g 172 + 333305280 * g 180 + 310220064
      * g 190 + 51559200 * g 198 + 23351328 * g 208 + 2661120 * g 216 + 332640 * g 226 := by
  simp only [chunk, Fintype.sum_bool, iota_true, iota_false,
    W5_fftffttttt hA hcard, W5_fftffttttf hA hcard, W5_fftfftttft hA hcard, W5_fftfftttff hA
    hcard, W5_fftffttftt hA hcard, W5_fftffttftf hA hcard, W5_fftffttfft hA hcard, W5_fftffttfff
    hA hcard, W5_fftfftfttt hA hcard, W5_fftfftfttf hA hcard, W5_fftfftftft hA hcard,
    W5_fftfftftff hA hcard, W5_fftfftfftt hA hcard, W5_fftfftfftf hA hcard, W5_fftfftffft hA
    hcard, W5_fftfftffff hA hcard, W5_fftffftttt hA hcard, W5_fftffftttf hA hcard, W5_fftfffttft
    hA hcard, W5_fftfffttff hA hcard, W5_fftffftftt hA hcard, W5_fftffftftf hA hcard,
    W5_fftffftfft hA hcard, W5_fftffftfff hA hcard, W5_fftffffttt hA hcard, W5_fftffffttf hA
    hcard, W5_fftfffftft hA hcard, W5_fftfffftff hA hcard, W5_fftffffftt hA hcard, W5_fftffffftf
    hA hcard, W5_fftfffffft hA hcard, W5_fftfffffff hA hcard,
    Phi5_fftffttttt g, Phi5_fftffttttf g, Phi5_fftfftttft g, Phi5_fftfftttff g, Phi5_fftffttftt g,
    Phi5_fftffttftf g, Phi5_fftffttfft g, Phi5_fftffttfff g, Phi5_fftfftfttt g, Phi5_fftfftfttf g,
    Phi5_fftfftftft g, Phi5_fftfftftff g, Phi5_fftfftfftt g, Phi5_fftfftfftf g, Phi5_fftfftffft g,
    Phi5_fftfftffff g, Phi5_fftffftttt g, Phi5_fftffftttf g, Phi5_fftfffttft g, Phi5_fftfffttff g,
    Phi5_fftffftftt g, Phi5_fftffftftf g, Phi5_fftffftfft g, Phi5_fftffftfff g, Phi5_fftffffttt g,
    Phi5_fftffffttf g, Phi5_fftfffftft g, Phi5_fftfffftff g, Phi5_fftffffftt g, Phi5_fftffffftf g,
    Phi5_fftfffffft g, Phi5_fftfffffff g]
  push_cast
  ring

theorem chunk_ffftt (hA : IsTarget A) (hcard : Fintype.card V = 99) (g : ℤ → ℝ) :
    chunk A g false false false true true =
      1330560 * g 64 + 1663200 * g 72 + 52889760 * g 82 + 43176672 * g 90 + 254070432 * g 100 +
      177230592 * g 108 + 263517408 * g 118 + 290527776 * g 126 + 541937088 * g 136 + 485388288 *
      g 144 + 427309344 * g 154 + 132324192 * g 162 + 534419424 * g 172 + 14968800 * g 180 +
      188340768 * g 190 + 332640 * g 198 + 26744256 * g 208 + 665280 * g 226 := by
  simp only [chunk, Fintype.sum_bool, iota_true, iota_false,
    W5_fffttttttt hA hcard, W5_fffttttttf hA hcard, W5_ffftttttft hA hcard, W5_ffftttttff hA
    hcard, W5_fffttttftt hA hcard, W5_fffttttftf hA hcard, W5_fffttttfft hA hcard, W5_fffttttfff
    hA hcard, W5_ffftttfttt hA hcard, W5_ffftttfttf hA hcard, W5_ffftttftft hA hcard,
    W5_ffftttftff hA hcard, W5_ffftttfftt hA hcard, W5_ffftttfftf hA hcard, W5_ffftttffft hA
    hcard, W5_ffftttffff hA hcard, W5_fffttftttt hA hcard, W5_fffttftttf hA hcard, W5_fffttfttft
    hA hcard, W5_fffttfttff hA hcard, W5_fffttftftt hA hcard, W5_fffttftftf hA hcard,
    W5_fffttftfft hA hcard, W5_fffttftfff hA hcard, W5_fffttffttt hA hcard, W5_fffttffttf hA
    hcard, W5_fffttfftft hA hcard, W5_fffttfftff hA hcard, W5_fffttffftt hA hcard, W5_fffttffftf
    hA hcard, W5_fffttfffft hA hcard, W5_fffttfffff hA hcard,
    Phi5_fffttttttt g, Phi5_fffttttttf g, Phi5_ffftttttft g, Phi5_ffftttttff g, Phi5_fffttttftt g,
    Phi5_fffttttftf g, Phi5_fffttttfft g, Phi5_fffttttfff g, Phi5_ffftttfttt g, Phi5_ffftttfttf g,
    Phi5_ffftttftft g, Phi5_ffftttftff g, Phi5_ffftttfftt g, Phi5_ffftttfftf g, Phi5_ffftttffft g,
    Phi5_ffftttffff g, Phi5_fffttftttt g, Phi5_fffttftttf g, Phi5_fffttfttft g, Phi5_fffttfttff g,
    Phi5_fffttftftt g, Phi5_fffttftftf g, Phi5_fffttftfft g, Phi5_fffttftfff g, Phi5_fffttffttt g,
    Phi5_fffttffttf g, Phi5_fffttfftft g, Phi5_fffttfftff g, Phi5_fffttffftt g, Phi5_fffttffftf g,
    Phi5_fffttfffft g, Phi5_fffttfffff g]
  push_cast
  ring

theorem chunk_ffftf (hA : IsTarget A) (hcard : Fintype.card V = 99) (g : ℤ → ℝ) :
    chunk A g false false false true false =
      3326400 * g 72 + 51891840 * g 82 + 129862656 * g 90 + 771192576 * g 100 + 916223616 * g 108
      + 3045851424 * g 118 + 2376114048 * g 126 + 2861568864 * g 136 + 1519033824 * g 144 +
      4599014112 * g 154 + 1446119136 * g 162 + 1892987712 * g 172 + 333305280 * g 180 + 310220064
      * g 190 + 51559200 * g 198 + 23351328 * g 208 + 2661120 * g 216 + 332640 * g 226 := by
  simp only [chunk, Fintype.sum_bool, iota_true, iota_false,
    W5_ffftfttttt hA hcard, W5_ffftfttttf hA hcard, W5_ffftftttft hA hcard, W5_ffftftttff hA
    hcard, W5_ffftfttftt hA hcard, W5_ffftfttftf hA hcard, W5_ffftfttfft hA hcard, W5_ffftfttfff
    hA hcard, W5_ffftftfttt hA hcard, W5_ffftftfttf hA hcard, W5_ffftftftft hA hcard,
    W5_ffftftftff hA hcard, W5_ffftftfftt hA hcard, W5_ffftftfftf hA hcard, W5_ffftftffft hA
    hcard, W5_ffftftffff hA hcard, W5_ffftfftttt hA hcard, W5_ffftfftttf hA hcard, W5_ffftffttft
    hA hcard, W5_ffftffttff hA hcard, W5_ffftfftftt hA hcard, W5_ffftfftftf hA hcard,
    W5_ffftfftfft hA hcard, W5_ffftfftfff hA hcard, W5_ffftfffttt hA hcard, W5_ffftfffttf hA
    hcard, W5_ffftffftft hA hcard, W5_ffftffftff hA hcard, W5_ffftfffftt hA hcard, W5_ffftfffftf
    hA hcard, W5_ffftffffft hA hcard, W5_ffftffffff hA hcard,
    Phi5_ffftfttttt g, Phi5_ffftfttttf g, Phi5_ffftftttft g, Phi5_ffftftttff g, Phi5_ffftfttftt g,
    Phi5_ffftfttftf g, Phi5_ffftfttfft g, Phi5_ffftfttfff g, Phi5_ffftftfttt g, Phi5_ffftftfttf g,
    Phi5_ffftftftft g, Phi5_ffftftftff g, Phi5_ffftftfftt g, Phi5_ffftftfftf g, Phi5_ffftftffft g,
    Phi5_ffftftffff g, Phi5_ffftfftttt g, Phi5_ffftfftttf g, Phi5_ffftffttft g, Phi5_ffftffttff g,
    Phi5_ffftfftftt g, Phi5_ffftfftftf g, Phi5_ffftfftfft g, Phi5_ffftfftfff g, Phi5_ffftfffttt g,
    Phi5_ffftfffttf g, Phi5_ffftffftft g, Phi5_ffftffftff g, Phi5_ffftfffftt g, Phi5_ffftfffftf g,
    Phi5_ffftffffft g, Phi5_ffftffffff g]
  push_cast
  ring

theorem chunk_fffft (hA : IsTarget A) (hcard : Fintype.card V = 99) (g : ℤ → ℝ) :
    chunk A g false false false false true =
      16698528 * g 72 + 16964640 * g 82 + 181621440 * g 90 + 643325760 * g 100 + 955009440 * g 108
      + 3038333760 * g 118 + 2190434400 * g 126 + 3011589504 * g 136 + 1300223232 * g 144 +
      4533550560 * g 154 + 1519166880 * g 162 + 1744364160 * g 172 + 431101440 * g 180 + 261455040
      * g 190 + 33929280 * g 198 + 6785856 * g 208 := by
  simp only [chunk, Fintype.sum_bool, iota_true, iota_false,
    W5_fffftttttt hA hcard, W5_fffftttttf hA hcard, W5_ffffttttft hA hcard, W5_ffffttttff hA
    hcard, W5_fffftttftt hA hcard, W5_fffftttftf hA hcard, W5_fffftttfft hA hcard, W5_fffftttfff
    hA hcard, W5_ffffttfttt hA hcard, W5_ffffttfttf hA hcard, W5_ffffttftft hA hcard,
    W5_ffffttftff hA hcard, W5_ffffttfftt hA hcard, W5_ffffttfftf hA hcard, W5_ffffttffft hA
    hcard, W5_ffffttffff hA hcard, W5_fffftftttt hA hcard, W5_fffftftttf hA hcard, W5_fffftfttft
    hA hcard, W5_fffftfttff hA hcard, W5_fffftftftt hA hcard, W5_fffftftftf hA hcard,
    W5_fffftftfft hA hcard, W5_fffftftfff hA hcard, W5_fffftffttt hA hcard, W5_fffftffttf hA
    hcard, W5_fffftfftft hA hcard, W5_fffftfftff hA hcard, W5_fffftffftt hA hcard, W5_fffftffftf
    hA hcard, W5_fffftfffft hA hcard, W5_fffftfffff hA hcard,
    Phi5_fffftttttt g, Phi5_fffftttttf g, Phi5_ffffttttft g, Phi5_ffffttttff g, Phi5_fffftttftt g,
    Phi5_fffftttftf g, Phi5_fffftttfft g, Phi5_fffftttfff g, Phi5_ffffttfttt g, Phi5_ffffttfttf g,
    Phi5_ffffttftft g, Phi5_ffffttftff g, Phi5_ffffttfftt g, Phi5_ffffttfftf g, Phi5_ffffttffft g,
    Phi5_ffffttffff g, Phi5_fffftftttt g, Phi5_fffftftttf g, Phi5_fffftfttft g, Phi5_fffftfttff g,
    Phi5_fffftftftt g, Phi5_fffftftftf g, Phi5_fffftftfft g, Phi5_fffftftfff g, Phi5_fffftffttt g,
    Phi5_fffftffttf g, Phi5_fffftfftft g, Phi5_fffftfftff g, Phi5_fffftffftt g, Phi5_fffftffftf g,
    Phi5_fffftfffft g, Phi5_fffftfffff g]
  push_cast
  ring

theorem chunk_fffff (hA : IsTarget A) (hcard : Fintype.card V = 99) (g : ℤ → ℝ) :
    chunk A g false false false false false =
      8349264 * g 72 + 16964640 * g 82 + 181621440 * g 90 + 1266693120 * g 100 + 1890060480 * g
      108 + 12964311360 * g 118 + 9634917600 * g 126 + 41109247872 * g 136 + 20143480896 * g 144 +
      19422516960 * g 154 + 6482155680 * g 162 + 3388936320 * g 172 + 842244480 * g 180 +
      261455040 * g 190 + 33929280 * g 198 + 3392928 * g 208 := by
  simp only [chunk, Fintype.sum_bool, iota_true, iota_false,
    W5_fffffttttt hA hcard, W5_fffffttttf hA hcard, W5_ffffftttft hA hcard, W5_ffffftttff hA
    hcard, W5_fffffttftt hA hcard, W5_fffffttftf hA hcard, W5_fffffttfft hA hcard, W5_fffffttfff
    hA hcard, W5_ffffftfttt hA hcard, W5_ffffftfttf hA hcard, W5_ffffftftft hA hcard,
    W5_ffffftftff hA hcard, W5_ffffftfftt hA hcard, W5_ffffftfftf hA hcard, W5_ffffftffft hA
    hcard, W5_ffffftffff hA hcard, W5_fffffftttt hA hcard, W5_fffffftttf hA hcard, W5_ffffffttft
    hA hcard, W5_ffffffttff hA hcard, W5_fffffftftt hA hcard, W5_fffffftftf hA hcard,
    W5_fffffftfft hA hcard, W5_fffffftfff hA hcard, W5_fffffffttt hA hcard, W5_fffffffttf hA
    hcard, W5_ffffffftft hA hcard, W5_ffffffftff hA hcard, W5_fffffffftt hA hcard, W5_fffffffftf
    hA hcard, W5_ffffffffft hA hcard, W5_ffffffffff hA hcard,
    Phi5_fffffttttt g, Phi5_fffffttttf g, Phi5_ffffftttft g, Phi5_ffffftttff g, Phi5_fffffttftt g,
    Phi5_fffffttftf g, Phi5_fffffttfft g, Phi5_fffffttfff g, Phi5_ffffftfttt g, Phi5_ffffftfttf g,
    Phi5_ffffftftft g, Phi5_ffffftftff g, Phi5_ffffftfftt g, Phi5_ffffftfftf g, Phi5_ffffftffft g,
    Phi5_ffffftffff g, Phi5_fffffftttt g, Phi5_fffffftttf g, Phi5_ffffffttft g, Phi5_ffffffttff g,
    Phi5_fffffftftt g, Phi5_fffffftftf g, Phi5_fffffftfft g, Phi5_fffffftfff g, Phi5_fffffffttt g,
    Phi5_fffffffttf g, Phi5_ffffffftft g, Phi5_ffffffftff g, Phi5_fffffffftt g, Phi5_fffffffftf g,
    Phi5_ffffffffft g, Phi5_ffffffffff g]
  push_cast
  ring

end Conway99LP.L5
