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
# Layer 5 of the signed vectors: the sum over the patterns, in chunks of 32 (2/4)

`chunk_xxxxx` evaluates the sum of `W5 * Phi5 g` over the 32 patterns whose first five labels
(pairs `ab, ac, ad, ae, bc`) are `xxxxx`.  (Generated file.)
-/

namespace Conway99LP.L5

open Conway99 Conway99LP.L4

variable {V : Type*} [Fintype V] [DecidableEq V] {A : Matrix V V ℤ}

theorem chunk_tfttt (hA : IsTarget A) (hcard : Fintype.card V = 99) (g : ℤ → ℝ) :
    chunk A g true false true true true =
      332640 * g 82 + 2461536 * g 90 + 3459456 * g 100 + 10378368 * g 108 + 4523904 * g 118 +
      3725568 * g 126 + 17164224 * g 136 + 3592512 * g 144 + 7916832 * g 154 + 2461536 * g 162 +
      10378368 * g 172 + 3326400 * g 180 + 3858624 * g 190 + 3592512 * g 208 + 665280 * g 226 := by
  simp only [chunk, Fintype.sum_bool, iota_true, iota_false,
    W5_tftttttttt hA hcard, W5_tftttttttf hA hcard, W5_tfttttttft hA hcard, W5_tfttttttff hA
    hcard, W5_tftttttftt hA hcard, W5_tftttttftf hA hcard, W5_tftttttfft hA hcard, W5_tftttttfff
    hA hcard, W5_tfttttfttt hA hcard, W5_tfttttfttf hA hcard, W5_tfttttftft hA hcard,
    W5_tfttttftff hA hcard, W5_tfttttfftt hA hcard, W5_tfttttfftf hA hcard, W5_tfttttffft hA
    hcard, W5_tfttttffff hA hcard, W5_tftttftttt hA hcard, W5_tftttftttf hA hcard, W5_tftttfttft
    hA hcard, W5_tftttfttff hA hcard, W5_tftttftftt hA hcard, W5_tftttftftf hA hcard,
    W5_tftttftfft hA hcard, W5_tftttftfff hA hcard, W5_tftttffttt hA hcard, W5_tftttffttf hA
    hcard, W5_tftttfftft hA hcard, W5_tftttfftff hA hcard, W5_tftttffftt hA hcard, W5_tftttffftf
    hA hcard, W5_tftttfffft hA hcard, W5_tftttfffff hA hcard,
    Phi5_tftttttttt g, Phi5_tftttttttf g, Phi5_tfttttttft g, Phi5_tfttttttff g, Phi5_tftttttftt g,
    Phi5_tftttttftf g, Phi5_tftttttfft g, Phi5_tftttttfff g, Phi5_tfttttfttt g, Phi5_tfttttfttf g,
    Phi5_tfttttftft g, Phi5_tfttttftff g, Phi5_tfttttfftt g, Phi5_tfttttfftf g, Phi5_tfttttffft g,
    Phi5_tfttttffff g, Phi5_tftttftttt g, Phi5_tftttftttf g, Phi5_tftttfttft g, Phi5_tftttfttff g,
    Phi5_tftttftftt g, Phi5_tftttftftf g, Phi5_tftttftfft g, Phi5_tftttftfff g, Phi5_tftttffttt g,
    Phi5_tftttffttf g, Phi5_tftttfftft g, Phi5_tftttfftff g, Phi5_tftttffftt g, Phi5_tftttffftf g,
    Phi5_tftttfffft g, Phi5_tftttfffff g]
  push_cast
  ring

theorem chunk_tfttf (hA : IsTarget A) (hcard : Fintype.card V = 99) (g : ℤ → ℝ) :
    chunk A g true false true true false =
      4989600 * g 72 + 665280 * g 82 + 20889792 * g 90 + 11708928 * g 100 + 25147584 * g 108 +
      56947968 * g 118 + 55351296 * g 126 + 53488512 * g 136 + 16765056 * g 144 + 112631904 * g
      154 + 3925152 * g 162 + 45105984 * g 172 + 11642400 * g 180 + 23683968 * g 190 + 16964640 *
      g 198 + 6785856 * g 208 + 332640 * g 226 := by
  simp only [chunk, Fintype.sum_bool, iota_true, iota_false,
    W5_tfttfttttt hA hcard, W5_tfttfttttf hA hcard, W5_tfttftttft hA hcard, W5_tfttftttff hA
    hcard, W5_tfttfttftt hA hcard, W5_tfttfttftf hA hcard, W5_tfttfttfft hA hcard, W5_tfttfttfff
    hA hcard, W5_tfttftfttt hA hcard, W5_tfttftfttf hA hcard, W5_tfttftftft hA hcard,
    W5_tfttftftff hA hcard, W5_tfttftfftt hA hcard, W5_tfttftfftf hA hcard, W5_tfttftffft hA
    hcard, W5_tfttftffff hA hcard, W5_tfttfftttt hA hcard, W5_tfttfftttf hA hcard, W5_tfttffttft
    hA hcard, W5_tfttffttff hA hcard, W5_tfttfftftt hA hcard, W5_tfttfftftf hA hcard,
    W5_tfttfftfft hA hcard, W5_tfttfftfff hA hcard, W5_tfttfffttt hA hcard, W5_tfttfffttf hA
    hcard, W5_tfttffftft hA hcard, W5_tfttffftff hA hcard, W5_tfttfffftt hA hcard, W5_tfttfffftf
    hA hcard, W5_tfttffffft hA hcard, W5_tfttffffff hA hcard,
    Phi5_tfttfttttt g, Phi5_tfttfttttf g, Phi5_tfttftttft g, Phi5_tfttftttff g, Phi5_tfttfttftt g,
    Phi5_tfttfttftf g, Phi5_tfttfttfft g, Phi5_tfttfttfff g, Phi5_tfttftfttt g, Phi5_tfttftfttf g,
    Phi5_tfttftftft g, Phi5_tfttftftff g, Phi5_tfttftfftt g, Phi5_tfttftfftf g, Phi5_tfttftffft g,
    Phi5_tfttftffff g, Phi5_tfttfftttt g, Phi5_tfttfftttf g, Phi5_tfttffttft g, Phi5_tfttffttff g,
    Phi5_tfttfftftt g, Phi5_tfttfftftf g, Phi5_tfttfftfft g, Phi5_tfttfftfff g, Phi5_tfttfffttt g,
    Phi5_tfttfffttf g, Phi5_tfttffftft g, Phi5_tfttffftff g, Phi5_tfttfffftt g, Phi5_tfttfffftf g,
    Phi5_tfttffffft g, Phi5_tfttffffff g]
  push_cast
  ring

theorem chunk_tftft (hA : IsTarget A) (hcard : Fintype.card V = 99) (g : ℤ → ℝ) :
    chunk A g true false true false true =
      3359664 * g 72 + 665280 * g 82 + 22353408 * g 90 + 18627840 * g 100 + 25613280 * g 108 +
      85588272 * g 118 + 48266064 * g 126 + 57546720 * g 136 + 33862752 * g 144 + 89280576 * g 154
      + 40648608 * g 162 + 45837792 * g 172 + 5022864 * g 180 + 46336752 * g 190 + 332640 * g 198
      + 13704768 * g 208 + 1330560 * g 226 := by
  simp only [chunk, Fintype.sum_bool, iota_true, iota_false,
    W5_tftftttttt hA hcard, W5_tftftttttf hA hcard, W5_tftfttttft hA hcard, W5_tftfttttff hA
    hcard, W5_tftftttftt hA hcard, W5_tftftttftf hA hcard, W5_tftftttfft hA hcard, W5_tftftttfff
    hA hcard, W5_tftfttfttt hA hcard, W5_tftfttfttf hA hcard, W5_tftfttftft hA hcard,
    W5_tftfttftff hA hcard, W5_tftfttfftt hA hcard, W5_tftfttfftf hA hcard, W5_tftfttffft hA
    hcard, W5_tftfttffff hA hcard, W5_tftftftttt hA hcard, W5_tftftftttf hA hcard, W5_tftftfttft
    hA hcard, W5_tftftfttff hA hcard, W5_tftftftftt hA hcard, W5_tftftftftf hA hcard,
    W5_tftftftfft hA hcard, W5_tftftftfff hA hcard, W5_tftftffttt hA hcard, W5_tftftffttf hA
    hcard, W5_tftftfftft hA hcard, W5_tftftfftff hA hcard, W5_tftftffftt hA hcard, W5_tftftffftf
    hA hcard, W5_tftftfffft hA hcard, W5_tftftfffff hA hcard,
    Phi5_tftftttttt g, Phi5_tftftttttf g, Phi5_tftfttttft g, Phi5_tftfttttff g, Phi5_tftftttftt g,
    Phi5_tftftttftf g, Phi5_tftftttfft g, Phi5_tftftttfff g, Phi5_tftfttfttt g, Phi5_tftfttfttf g,
    Phi5_tftfttftft g, Phi5_tftfttftff g, Phi5_tftfttfftt g, Phi5_tftfttfftf g, Phi5_tftfttffft g,
    Phi5_tftfttffff g, Phi5_tftftftttt g, Phi5_tftftftttf g, Phi5_tftftfttft g, Phi5_tftftfttff g,
    Phi5_tftftftftt g, Phi5_tftftftftf g, Phi5_tftftftfft g, Phi5_tftftftfff g, Phi5_tftftffttt g,
    Phi5_tftftffttf g, Phi5_tftftfftft g, Phi5_tftftfftff g, Phi5_tftftffftt g, Phi5_tftftffftf g,
    Phi5_tftftfffft g, Phi5_tftftfffff g]
  push_cast
  ring

theorem chunk_tftff (hA : IsTarget A) (hcard : Fintype.card V = 99) (g : ℤ → ℝ) :
    chunk A g true false true false false =
      1330560 * g 64 + 6686064 * g 72 + 27110160 * g 82 + 77239008 * g 90 + 139775328 * g 100 +
      253737792 * g 108 + 270536112 * g 118 + 193297104 * g 126 + 721429632 * g 136 + 273430080 *
      g 144 + 403791696 * g 154 + 159234768 * g 162 + 410477760 * g 172 + 112798224 * g 180 +
      158103792 * g 190 + 332640 * g 198 + 20291040 * g 208 + 665280 * g 226 := by
  simp only [chunk, Fintype.sum_bool, iota_true, iota_false,
    W5_tftffttttt hA hcard, W5_tftffttttf hA hcard, W5_tftfftttft hA hcard, W5_tftfftttff hA
    hcard, W5_tftffttftt hA hcard, W5_tftffttftf hA hcard, W5_tftffttfft hA hcard, W5_tftffttfff
    hA hcard, W5_tftfftfttt hA hcard, W5_tftfftfttf hA hcard, W5_tftfftftft hA hcard,
    W5_tftfftftff hA hcard, W5_tftfftfftt hA hcard, W5_tftfftfftf hA hcard, W5_tftfftffft hA
    hcard, W5_tftfftffff hA hcard, W5_tftffftttt hA hcard, W5_tftffftttf hA hcard, W5_tftfffttft
    hA hcard, W5_tftfffttff hA hcard, W5_tftffftftt hA hcard, W5_tftffftftf hA hcard,
    W5_tftffftfft hA hcard, W5_tftffftfff hA hcard, W5_tftffffttt hA hcard, W5_tftffffttf hA
    hcard, W5_tftfffftft hA hcard, W5_tftfffftff hA hcard, W5_tftffffftt hA hcard, W5_tftffffftf
    hA hcard, W5_tftfffffft hA hcard, W5_tftfffffff hA hcard,
    Phi5_tftffttttt g, Phi5_tftffttttf g, Phi5_tftfftttft g, Phi5_tftfftttff g, Phi5_tftffttftt g,
    Phi5_tftffttftf g, Phi5_tftffttfft g, Phi5_tftffttfff g, Phi5_tftfftfttt g, Phi5_tftfftfttf g,
    Phi5_tftfftftft g, Phi5_tftfftftff g, Phi5_tftfftfftt g, Phi5_tftfftfftf g, Phi5_tftfftffft g,
    Phi5_tftfftffff g, Phi5_tftffftttt g, Phi5_tftffftttf g, Phi5_tftfffttft g, Phi5_tftfffttff g,
    Phi5_tftffftftt g, Phi5_tftffftftf g, Phi5_tftffftfft g, Phi5_tftffftfff g, Phi5_tftffffttt g,
    Phi5_tftffffttf g, Phi5_tftfffftft g, Phi5_tftfffftff g, Phi5_tftffffftt g, Phi5_tftffffftf g,
    Phi5_tftfffffft g, Phi5_tftfffffff g]
  push_cast
  ring

theorem chunk_tfftt (hA : IsTarget A) (hcard : Fintype.card V = 99) (g : ℤ → ℝ) :
    chunk A g true false false true true =
      3359664 * g 72 + 665280 * g 82 + 22353408 * g 90 + 18627840 * g 100 + 25613280 * g 108 +
      85588272 * g 118 + 48266064 * g 126 + 57546720 * g 136 + 33862752 * g 144 + 89280576 * g 154
      + 40648608 * g 162 + 45837792 * g 172 + 5022864 * g 180 + 46336752 * g 190 + 332640 * g 198
      + 13704768 * g 208 + 1330560 * g 226 := by
  simp only [chunk, Fintype.sum_bool, iota_true, iota_false,
    W5_tffttttttt hA hcard, W5_tffttttttf hA hcard, W5_tfftttttft hA hcard, W5_tfftttttff hA
    hcard, W5_tffttttftt hA hcard, W5_tffttttftf hA hcard, W5_tffttttfft hA hcard, W5_tffttttfff
    hA hcard, W5_tfftttfttt hA hcard, W5_tfftttfttf hA hcard, W5_tfftttftft hA hcard,
    W5_tfftttftff hA hcard, W5_tfftttfftt hA hcard, W5_tfftttfftf hA hcard, W5_tfftttffft hA
    hcard, W5_tfftttffff hA hcard, W5_tffttftttt hA hcard, W5_tffttftttf hA hcard, W5_tffttfttft
    hA hcard, W5_tffttfttff hA hcard, W5_tffttftftt hA hcard, W5_tffttftftf hA hcard,
    W5_tffttftfft hA hcard, W5_tffttftfff hA hcard, W5_tffttffttt hA hcard, W5_tffttffttf hA
    hcard, W5_tffttfftft hA hcard, W5_tffttfftff hA hcard, W5_tffttffftt hA hcard, W5_tffttffftf
    hA hcard, W5_tffttfffft hA hcard, W5_tffttfffff hA hcard,
    Phi5_tffttttttt g, Phi5_tffttttttf g, Phi5_tfftttttft g, Phi5_tfftttttff g, Phi5_tffttttftt g,
    Phi5_tffttttftf g, Phi5_tffttttfft g, Phi5_tffttttfff g, Phi5_tfftttfttt g, Phi5_tfftttfttf g,
    Phi5_tfftttftft g, Phi5_tfftttftff g, Phi5_tfftttfftt g, Phi5_tfftttfftf g, Phi5_tfftttffft g,
    Phi5_tfftttffff g, Phi5_tffttftttt g, Phi5_tffttftttf g, Phi5_tffttfttft g, Phi5_tffttfttff g,
    Phi5_tffttftftt g, Phi5_tffttftftf g, Phi5_tffttftfft g, Phi5_tffttftfff g, Phi5_tffttffttt g,
    Phi5_tffttffttf g, Phi5_tffttfftft g, Phi5_tffttfftff g, Phi5_tffttffftt g, Phi5_tffttffftf g,
    Phi5_tffttfffft g, Phi5_tffttfffff g]
  push_cast
  ring

theorem chunk_tfftf (hA : IsTarget A) (hcard : Fintype.card V = 99) (g : ℤ → ℝ) :
    chunk A g true false false true false =
      1330560 * g 64 + 6686064 * g 72 + 27110160 * g 82 + 77239008 * g 90 + 139775328 * g 100 +
      253737792 * g 108 + 270536112 * g 118 + 193297104 * g 126 + 721429632 * g 136 + 273430080 *
      g 144 + 403791696 * g 154 + 159234768 * g 162 + 410477760 * g 172 + 112798224 * g 180 +
      158103792 * g 190 + 332640 * g 198 + 20291040 * g 208 + 665280 * g 226 := by
  simp only [chunk, Fintype.sum_bool, iota_true, iota_false,
    W5_tfftfttttt hA hcard, W5_tfftfttttf hA hcard, W5_tfftftttft hA hcard, W5_tfftftttff hA
    hcard, W5_tfftfttftt hA hcard, W5_tfftfttftf hA hcard, W5_tfftfttfft hA hcard, W5_tfftfttfff
    hA hcard, W5_tfftftfttt hA hcard, W5_tfftftfttf hA hcard, W5_tfftftftft hA hcard,
    W5_tfftftftff hA hcard, W5_tfftftfftt hA hcard, W5_tfftftfftf hA hcard, W5_tfftftffft hA
    hcard, W5_tfftftffff hA hcard, W5_tfftfftttt hA hcard, W5_tfftfftttf hA hcard, W5_tfftffttft
    hA hcard, W5_tfftffttff hA hcard, W5_tfftfftftt hA hcard, W5_tfftfftftf hA hcard,
    W5_tfftfftfft hA hcard, W5_tfftfftfff hA hcard, W5_tfftfffttt hA hcard, W5_tfftfffttf hA
    hcard, W5_tfftffftft hA hcard, W5_tfftffftff hA hcard, W5_tfftfffftt hA hcard, W5_tfftfffftf
    hA hcard, W5_tfftffffft hA hcard, W5_tfftffffff hA hcard,
    Phi5_tfftfttttt g, Phi5_tfftfttttf g, Phi5_tfftftttft g, Phi5_tfftftttff g, Phi5_tfftfttftt g,
    Phi5_tfftfttftf g, Phi5_tfftfttfft g, Phi5_tfftfttfff g, Phi5_tfftftfttt g, Phi5_tfftftfttf g,
    Phi5_tfftftftft g, Phi5_tfftftftff g, Phi5_tfftftfftt g, Phi5_tfftftfftf g, Phi5_tfftftffft g,
    Phi5_tfftftffff g, Phi5_tfftfftttt g, Phi5_tfftfftttf g, Phi5_tfftffttft g, Phi5_tfftffttff g,
    Phi5_tfftfftftt g, Phi5_tfftfftftf g, Phi5_tfftfftfft g, Phi5_tfftfftfff g, Phi5_tfftfffttt g,
    Phi5_tfftfffttf g, Phi5_tfftffftft g, Phi5_tfftffftff g, Phi5_tfftfffftt g, Phi5_tfftfffftf g,
    Phi5_tfftffffft g, Phi5_tfftffffff g]
  push_cast
  ring

theorem chunk_tffft (hA : IsTarget A) (hcard : Fintype.card V = 99) (g : ℤ → ℝ) :
    chunk A g true false false false true =
      3326400 * g 72 + 17629920 * g 82 + 77771232 * g 90 + 137846016 * g 100 + 286203456 * g 108 +
      296781408 * g 118 + 253272096 * g 126 + 759284064 * g 136 + 252340704 * g 144 + 458577504 *
      g 154 + 97064352 * g 162 + 417396672 * g 172 + 124407360 * g 180 + 152415648 * g 190 +
      34927200 * g 198 + 23351328 * g 208 + 2661120 * g 216 + 665280 * g 226 := by
  simp only [chunk, Fintype.sum_bool, iota_true, iota_false,
    W5_tffftttttt hA hcard, W5_tffftttttf hA hcard, W5_tfffttttft hA hcard, W5_tfffttttff hA
    hcard, W5_tffftttftt hA hcard, W5_tffftttftf hA hcard, W5_tffftttfft hA hcard, W5_tffftttfff
    hA hcard, W5_tfffttfttt hA hcard, W5_tfffttfttf hA hcard, W5_tfffttftft hA hcard,
    W5_tfffttftff hA hcard, W5_tfffttfftt hA hcard, W5_tfffttfftf hA hcard, W5_tfffttffft hA
    hcard, W5_tfffttffff hA hcard, W5_tffftftttt hA hcard, W5_tffftftttf hA hcard, W5_tffftfttft
    hA hcard, W5_tffftfttff hA hcard, W5_tffftftftt hA hcard, W5_tffftftftf hA hcard,
    W5_tffftftfft hA hcard, W5_tffftftfff hA hcard, W5_tffftffttt hA hcard, W5_tffftffttf hA
    hcard, W5_tffftfftft hA hcard, W5_tffftfftff hA hcard, W5_tffftffftt hA hcard, W5_tffftffftf
    hA hcard, W5_tffftfffft hA hcard, W5_tffftfffff hA hcard,
    Phi5_tffftttttt g, Phi5_tffftttttf g, Phi5_tfffttttft g, Phi5_tfffttttff g, Phi5_tffftttftt g,
    Phi5_tffftttftf g, Phi5_tffftttfft g, Phi5_tffftttfff g, Phi5_tfffttfttt g, Phi5_tfffttfttf g,
    Phi5_tfffttftft g, Phi5_tfffttftff g, Phi5_tfffttfftt g, Phi5_tfffttfftf g, Phi5_tfffttffft g,
    Phi5_tfffttffff g, Phi5_tffftftttt g, Phi5_tffftftttf g, Phi5_tffftfttft g, Phi5_tffftfttff g,
    Phi5_tffftftftt g, Phi5_tffftftftf g, Phi5_tffftftfft g, Phi5_tffftftfff g, Phi5_tffftffttt g,
    Phi5_tffftffttf g, Phi5_tffftfftft g, Phi5_tffftfftff g, Phi5_tffftffftt g, Phi5_tffftffftf g,
    Phi5_tffftfffft g, Phi5_tffftfffff g]
  push_cast
  ring

theorem chunk_tffff (hA : IsTarget A) (hcard : Fintype.card V = 99) (g : ℤ → ℝ) :
    chunk A g true false false false false =
      1330560 * g 64 + 1663200 * g 72 + 87151680 * g 82 + 95268096 * g 90 + 887416992 * g 100 +
      807250752 * g 108 + 3012587424 * g 118 + 2413369728 * g 126 + 2644221888 * g 136 +
      1752081408 * g 144 + 4567745952 * g 154 + 1481378976 * g 162 + 2010010464 * g 172 +
      223866720 * g 180 + 346145184 * g 190 + 16964640 * g 198 + 26744256 * g 208 + 332640 * g 226 := by
  simp only [chunk, Fintype.sum_bool, iota_true, iota_false,
    W5_tffffttttt hA hcard, W5_tffffttttf hA hcard, W5_tfffftttft hA hcard, W5_tfffftttff hA
    hcard, W5_tffffttftt hA hcard, W5_tffffttftf hA hcard, W5_tffffttfft hA hcard, W5_tffffttfff
    hA hcard, W5_tfffftfttt hA hcard, W5_tfffftfttf hA hcard, W5_tfffftftft hA hcard,
    W5_tfffftftff hA hcard, W5_tfffftfftt hA hcard, W5_tfffftfftf hA hcard, W5_tfffftffft hA
    hcard, W5_tfffftffff hA hcard, W5_tffffftttt hA hcard, W5_tffffftttf hA hcard, W5_tfffffttft
    hA hcard, W5_tfffffttff hA hcard, W5_tffffftftt hA hcard, W5_tffffftftf hA hcard,
    W5_tffffftfft hA hcard, W5_tffffftfff hA hcard, W5_tffffffttt hA hcard, W5_tffffffttf hA
    hcard, W5_tfffffftft hA hcard, W5_tfffffftff hA hcard, W5_tffffffftt hA hcard, W5_tffffffftf
    hA hcard, W5_tfffffffft hA hcard, W5_tfffffffff hA hcard,
    Phi5_tffffttttt g, Phi5_tffffttttf g, Phi5_tfffftttft g, Phi5_tfffftttff g, Phi5_tffffttftt g,
    Phi5_tffffttftf g, Phi5_tffffttfft g, Phi5_tffffttfff g, Phi5_tfffftfttt g, Phi5_tfffftfttf g,
    Phi5_tfffftftft g, Phi5_tfffftftff g, Phi5_tfffftfftt g, Phi5_tfffftfftf g, Phi5_tfffftffft g,
    Phi5_tfffftffff g, Phi5_tffffftttt g, Phi5_tffffftttf g, Phi5_tfffffttft g, Phi5_tfffffttff g,
    Phi5_tffffftftt g, Phi5_tffffftftf g, Phi5_tffffftfft g, Phi5_tffffftfff g, Phi5_tffffffttt g,
    Phi5_tffffffttf g, Phi5_tfffffftft g, Phi5_tfffffftff g, Phi5_tffffffftt g, Phi5_tffffffftf g,
    Phi5_tfffffffft g, Phi5_tfffffffff g]
  push_cast
  ring

end Conway99LP.L5
