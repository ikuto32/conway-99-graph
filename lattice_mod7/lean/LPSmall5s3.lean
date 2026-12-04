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
# Layer 5 of the signed vectors: the sum over the patterns, in chunks of 32 (3/4)

`chunk_xxxxx` evaluates the sum of `W5 * Phi5 g` over the 32 patterns whose first five labels
(pairs `ab, ac, ad, ae, bc`) are `xxxxx`.  (Generated file.)
-/

namespace Conway99LP.L5

open Conway99 Conway99LP.L4

variable {V : Type*} [Fintype V] [DecidableEq V] {A : Matrix V V ℤ}

theorem chunk_ftttt (hA : IsTarget A) (hcard : Fintype.card V = 99) (g : ℤ → ℝ) :
    chunk A g false true true true true =
      332640 * g 82 + 2461536 * g 90 + 3459456 * g 100 + 10378368 * g 108 + 4523904 * g 118 +
      3725568 * g 126 + 17164224 * g 136 + 3592512 * g 144 + 7916832 * g 154 + 2461536 * g 162 +
      10378368 * g 172 + 3326400 * g 180 + 3858624 * g 190 + 3592512 * g 208 + 665280 * g 226 := by
  simp only [chunk, Fintype.sum_bool, iota_true, iota_false,
    W5_fttttttttt hA hcard, W5_fttttttttf hA hcard, W5_ftttttttft hA hcard, W5_ftttttttff hA
    hcard, W5_fttttttftt hA hcard, W5_fttttttftf hA hcard, W5_fttttttfft hA hcard, W5_fttttttfff
    hA hcard, W5_ftttttfttt hA hcard, W5_ftttttfttf hA hcard, W5_ftttttftft hA hcard,
    W5_ftttttftff hA hcard, W5_ftttttfftt hA hcard, W5_ftttttfftf hA hcard, W5_ftttttffft hA
    hcard, W5_ftttttffff hA hcard, W5_fttttftttt hA hcard, W5_fttttftttf hA hcard, W5_fttttfttft
    hA hcard, W5_fttttfttff hA hcard, W5_fttttftftt hA hcard, W5_fttttftftf hA hcard,
    W5_fttttftfft hA hcard, W5_fttttftfff hA hcard, W5_fttttffttt hA hcard, W5_fttttffttf hA
    hcard, W5_fttttfftft hA hcard, W5_fttttfftff hA hcard, W5_fttttffftt hA hcard, W5_fttttffftf
    hA hcard, W5_fttttfffft hA hcard, W5_fttttfffff hA hcard,
    Phi5_fttttttttt g, Phi5_fttttttttf g, Phi5_ftttttttft g, Phi5_ftttttttff g, Phi5_fttttttftt g,
    Phi5_fttttttftf g, Phi5_fttttttfft g, Phi5_fttttttfff g, Phi5_ftttttfttt g, Phi5_ftttttfttf g,
    Phi5_ftttttftft g, Phi5_ftttttftff g, Phi5_ftttttfftt g, Phi5_ftttttfftf g, Phi5_ftttttffft g,
    Phi5_ftttttffff g, Phi5_fttttftttt g, Phi5_fttttftttf g, Phi5_fttttfttft g, Phi5_fttttfttff g,
    Phi5_fttttftftt g, Phi5_fttttftftf g, Phi5_fttttftfft g, Phi5_fttttftfff g, Phi5_fttttffttt g,
    Phi5_fttttffttf g, Phi5_fttttfftft g, Phi5_fttttfftff g, Phi5_fttttffftt g, Phi5_fttttffftf g,
    Phi5_fttttfffft g, Phi5_fttttfffff g]
  push_cast
  ring

theorem chunk_ftttf (hA : IsTarget A) (hcard : Fintype.card V = 99) (g : ℤ → ℝ) :
    chunk A g false true true true false =
      4989600 * g 72 + 665280 * g 82 + 20889792 * g 90 + 11708928 * g 100 + 25147584 * g 108 +
      56947968 * g 118 + 55351296 * g 126 + 53488512 * g 136 + 16765056 * g 144 + 112631904 * g
      154 + 3925152 * g 162 + 45105984 * g 172 + 11642400 * g 180 + 23683968 * g 190 + 16964640 *
      g 198 + 6785856 * g 208 + 332640 * g 226 := by
  simp only [chunk, Fintype.sum_bool, iota_true, iota_false,
    W5_ftttfttttt hA hcard, W5_ftttfttttf hA hcard, W5_ftttftttft hA hcard, W5_ftttftttff hA
    hcard, W5_ftttfttftt hA hcard, W5_ftttfttftf hA hcard, W5_ftttfttfft hA hcard, W5_ftttfttfff
    hA hcard, W5_ftttftfttt hA hcard, W5_ftttftfttf hA hcard, W5_ftttftftft hA hcard,
    W5_ftttftftff hA hcard, W5_ftttftfftt hA hcard, W5_ftttftfftf hA hcard, W5_ftttftffft hA
    hcard, W5_ftttftffff hA hcard, W5_ftttfftttt hA hcard, W5_ftttfftttf hA hcard, W5_ftttffttft
    hA hcard, W5_ftttffttff hA hcard, W5_ftttfftftt hA hcard, W5_ftttfftftf hA hcard,
    W5_ftttfftfft hA hcard, W5_ftttfftfff hA hcard, W5_ftttfffttt hA hcard, W5_ftttfffttf hA
    hcard, W5_ftttffftft hA hcard, W5_ftttffftff hA hcard, W5_ftttfffftt hA hcard, W5_ftttfffftf
    hA hcard, W5_ftttffffft hA hcard, W5_ftttffffff hA hcard,
    Phi5_ftttfttttt g, Phi5_ftttfttttf g, Phi5_ftttftttft g, Phi5_ftttftttff g, Phi5_ftttfttftt g,
    Phi5_ftttfttftf g, Phi5_ftttfttfft g, Phi5_ftttfttfff g, Phi5_ftttftfttt g, Phi5_ftttftfttf g,
    Phi5_ftttftftft g, Phi5_ftttftftff g, Phi5_ftttftfftt g, Phi5_ftttftfftf g, Phi5_ftttftffft g,
    Phi5_ftttftffff g, Phi5_ftttfftttt g, Phi5_ftttfftttf g, Phi5_ftttffttft g, Phi5_ftttffttff g,
    Phi5_ftttfftftt g, Phi5_ftttfftftf g, Phi5_ftttfftfft g, Phi5_ftttfftfff g, Phi5_ftttfffttt g,
    Phi5_ftttfffttf g, Phi5_ftttffftft g, Phi5_ftttffftff g, Phi5_ftttfffftt g, Phi5_ftttfffftf g,
    Phi5_ftttffffft g, Phi5_ftttffffff g]
  push_cast
  ring

theorem chunk_fttft (hA : IsTarget A) (hcard : Fintype.card V = 99) (g : ℤ → ℝ) :
    chunk A g false true true false true =
      3359664 * g 72 + 665280 * g 82 + 22353408 * g 90 + 18627840 * g 100 + 25613280 * g 108 +
      85588272 * g 118 + 48266064 * g 126 + 57546720 * g 136 + 33862752 * g 144 + 89280576 * g 154
      + 40648608 * g 162 + 45837792 * g 172 + 5022864 * g 180 + 46336752 * g 190 + 332640 * g 198
      + 13704768 * g 208 + 1330560 * g 226 := by
  simp only [chunk, Fintype.sum_bool, iota_true, iota_false,
    W5_fttftttttt hA hcard, W5_fttftttttf hA hcard, W5_fttfttttft hA hcard, W5_fttfttttff hA
    hcard, W5_fttftttftt hA hcard, W5_fttftttftf hA hcard, W5_fttftttfft hA hcard, W5_fttftttfff
    hA hcard, W5_fttfttfttt hA hcard, W5_fttfttfttf hA hcard, W5_fttfttftft hA hcard,
    W5_fttfttftff hA hcard, W5_fttfttfftt hA hcard, W5_fttfttfftf hA hcard, W5_fttfttffft hA
    hcard, W5_fttfttffff hA hcard, W5_fttftftttt hA hcard, W5_fttftftttf hA hcard, W5_fttftfttft
    hA hcard, W5_fttftfttff hA hcard, W5_fttftftftt hA hcard, W5_fttftftftf hA hcard,
    W5_fttftftfft hA hcard, W5_fttftftfff hA hcard, W5_fttftffttt hA hcard, W5_fttftffttf hA
    hcard, W5_fttftfftft hA hcard, W5_fttftfftff hA hcard, W5_fttftffftt hA hcard, W5_fttftffftf
    hA hcard, W5_fttftfffft hA hcard, W5_fttftfffff hA hcard,
    Phi5_fttftttttt g, Phi5_fttftttttf g, Phi5_fttfttttft g, Phi5_fttfttttff g, Phi5_fttftttftt g,
    Phi5_fttftttftf g, Phi5_fttftttfft g, Phi5_fttftttfff g, Phi5_fttfttfttt g, Phi5_fttfttfttf g,
    Phi5_fttfttftft g, Phi5_fttfttftff g, Phi5_fttfttfftt g, Phi5_fttfttfftf g, Phi5_fttfttffft g,
    Phi5_fttfttffff g, Phi5_fttftftttt g, Phi5_fttftftttf g, Phi5_fttftfttft g, Phi5_fttftfttff g,
    Phi5_fttftftftt g, Phi5_fttftftftf g, Phi5_fttftftfft g, Phi5_fttftftfff g, Phi5_fttftffttt g,
    Phi5_fttftffttf g, Phi5_fttftfftft g, Phi5_fttftfftff g, Phi5_fttftffftt g, Phi5_fttftffftf g,
    Phi5_fttftfffft g, Phi5_fttftfffff g]
  push_cast
  ring

theorem chunk_fttff (hA : IsTarget A) (hcard : Fintype.card V = 99) (g : ℤ → ℝ) :
    chunk A g false true true false false =
      1330560 * g 64 + 6686064 * g 72 + 27110160 * g 82 + 77239008 * g 90 + 139775328 * g 100 +
      253737792 * g 108 + 270536112 * g 118 + 193297104 * g 126 + 721429632 * g 136 + 273430080 *
      g 144 + 403791696 * g 154 + 159234768 * g 162 + 410477760 * g 172 + 112798224 * g 180 +
      158103792 * g 190 + 332640 * g 198 + 20291040 * g 208 + 665280 * g 226 := by
  simp only [chunk, Fintype.sum_bool, iota_true, iota_false,
    W5_fttffttttt hA hcard, W5_fttffttttf hA hcard, W5_fttfftttft hA hcard, W5_fttfftttff hA
    hcard, W5_fttffttftt hA hcard, W5_fttffttftf hA hcard, W5_fttffttfft hA hcard, W5_fttffttfff
    hA hcard, W5_fttfftfttt hA hcard, W5_fttfftfttf hA hcard, W5_fttfftftft hA hcard,
    W5_fttfftftff hA hcard, W5_fttfftfftt hA hcard, W5_fttfftfftf hA hcard, W5_fttfftffft hA
    hcard, W5_fttfftffff hA hcard, W5_fttffftttt hA hcard, W5_fttffftttf hA hcard, W5_fttfffttft
    hA hcard, W5_fttfffttff hA hcard, W5_fttffftftt hA hcard, W5_fttffftftf hA hcard,
    W5_fttffftfft hA hcard, W5_fttffftfff hA hcard, W5_fttffffttt hA hcard, W5_fttffffttf hA
    hcard, W5_fttfffftft hA hcard, W5_fttfffftff hA hcard, W5_fttffffftt hA hcard, W5_fttffffftf
    hA hcard, W5_fttfffffft hA hcard, W5_fttfffffff hA hcard,
    Phi5_fttffttttt g, Phi5_fttffttttf g, Phi5_fttfftttft g, Phi5_fttfftttff g, Phi5_fttffttftt g,
    Phi5_fttffttftf g, Phi5_fttffttfft g, Phi5_fttffttfff g, Phi5_fttfftfttt g, Phi5_fttfftfttf g,
    Phi5_fttfftftft g, Phi5_fttfftftff g, Phi5_fttfftfftt g, Phi5_fttfftfftf g, Phi5_fttfftffft g,
    Phi5_fttfftffff g, Phi5_fttffftttt g, Phi5_fttffftttf g, Phi5_fttfffttft g, Phi5_fttfffttff g,
    Phi5_fttffftftt g, Phi5_fttffftftf g, Phi5_fttffftfft g, Phi5_fttffftfff g, Phi5_fttffffttt g,
    Phi5_fttffffttf g, Phi5_fttfffftft g, Phi5_fttfffftff g, Phi5_fttffffftt g, Phi5_fttffffftf g,
    Phi5_fttfffffft g, Phi5_fttfffffff g]
  push_cast
  ring

theorem chunk_ftftt (hA : IsTarget A) (hcard : Fintype.card V = 99) (g : ℤ → ℝ) :
    chunk A g false true false true true =
      3359664 * g 72 + 665280 * g 82 + 22353408 * g 90 + 18627840 * g 100 + 25613280 * g 108 +
      85588272 * g 118 + 48266064 * g 126 + 57546720 * g 136 + 33862752 * g 144 + 89280576 * g 154
      + 40648608 * g 162 + 45837792 * g 172 + 5022864 * g 180 + 46336752 * g 190 + 332640 * g 198
      + 13704768 * g 208 + 1330560 * g 226 := by
  simp only [chunk, Fintype.sum_bool, iota_true, iota_false,
    W5_ftfttttttt hA hcard, W5_ftfttttttf hA hcard, W5_ftftttttft hA hcard, W5_ftftttttff hA
    hcard, W5_ftfttttftt hA hcard, W5_ftfttttftf hA hcard, W5_ftfttttfft hA hcard, W5_ftfttttfff
    hA hcard, W5_ftftttfttt hA hcard, W5_ftftttfttf hA hcard, W5_ftftttftft hA hcard,
    W5_ftftttftff hA hcard, W5_ftftttfftt hA hcard, W5_ftftttfftf hA hcard, W5_ftftttffft hA
    hcard, W5_ftftttffff hA hcard, W5_ftfttftttt hA hcard, W5_ftfttftttf hA hcard, W5_ftfttfttft
    hA hcard, W5_ftfttfttff hA hcard, W5_ftfttftftt hA hcard, W5_ftfttftftf hA hcard,
    W5_ftfttftfft hA hcard, W5_ftfttftfff hA hcard, W5_ftfttffttt hA hcard, W5_ftfttffttf hA
    hcard, W5_ftfttfftft hA hcard, W5_ftfttfftff hA hcard, W5_ftfttffftt hA hcard, W5_ftfttffftf
    hA hcard, W5_ftfttfffft hA hcard, W5_ftfttfffff hA hcard,
    Phi5_ftfttttttt g, Phi5_ftfttttttf g, Phi5_ftftttttft g, Phi5_ftftttttff g, Phi5_ftfttttftt g,
    Phi5_ftfttttftf g, Phi5_ftfttttfft g, Phi5_ftfttttfff g, Phi5_ftftttfttt g, Phi5_ftftttfttf g,
    Phi5_ftftttftft g, Phi5_ftftttftff g, Phi5_ftftttfftt g, Phi5_ftftttfftf g, Phi5_ftftttffft g,
    Phi5_ftftttffff g, Phi5_ftfttftttt g, Phi5_ftfttftttf g, Phi5_ftfttfttft g, Phi5_ftfttfttff g,
    Phi5_ftfttftftt g, Phi5_ftfttftftf g, Phi5_ftfttftfft g, Phi5_ftfttftfff g, Phi5_ftfttffttt g,
    Phi5_ftfttffttf g, Phi5_ftfttfftft g, Phi5_ftfttfftff g, Phi5_ftfttffftt g, Phi5_ftfttffftf g,
    Phi5_ftfttfffft g, Phi5_ftfttfffff g]
  push_cast
  ring

theorem chunk_ftftf (hA : IsTarget A) (hcard : Fintype.card V = 99) (g : ℤ → ℝ) :
    chunk A g false true false true false =
      1330560 * g 64 + 6686064 * g 72 + 27110160 * g 82 + 77239008 * g 90 + 139775328 * g 100 +
      253737792 * g 108 + 270536112 * g 118 + 193297104 * g 126 + 721429632 * g 136 + 273430080 *
      g 144 + 403791696 * g 154 + 159234768 * g 162 + 410477760 * g 172 + 112798224 * g 180 +
      158103792 * g 190 + 332640 * g 198 + 20291040 * g 208 + 665280 * g 226 := by
  simp only [chunk, Fintype.sum_bool, iota_true, iota_false,
    W5_ftftfttttt hA hcard, W5_ftftfttttf hA hcard, W5_ftftftttft hA hcard, W5_ftftftttff hA
    hcard, W5_ftftfttftt hA hcard, W5_ftftfttftf hA hcard, W5_ftftfttfft hA hcard, W5_ftftfttfff
    hA hcard, W5_ftftftfttt hA hcard, W5_ftftftfttf hA hcard, W5_ftftftftft hA hcard,
    W5_ftftftftff hA hcard, W5_ftftftfftt hA hcard, W5_ftftftfftf hA hcard, W5_ftftftffft hA
    hcard, W5_ftftftffff hA hcard, W5_ftftfftttt hA hcard, W5_ftftfftttf hA hcard, W5_ftftffttft
    hA hcard, W5_ftftffttff hA hcard, W5_ftftfftftt hA hcard, W5_ftftfftftf hA hcard,
    W5_ftftfftfft hA hcard, W5_ftftfftfff hA hcard, W5_ftftfffttt hA hcard, W5_ftftfffttf hA
    hcard, W5_ftftffftft hA hcard, W5_ftftffftff hA hcard, W5_ftftfffftt hA hcard, W5_ftftfffftf
    hA hcard, W5_ftftffffft hA hcard, W5_ftftffffff hA hcard,
    Phi5_ftftfttttt g, Phi5_ftftfttttf g, Phi5_ftftftttft g, Phi5_ftftftttff g, Phi5_ftftfttftt g,
    Phi5_ftftfttftf g, Phi5_ftftfttfft g, Phi5_ftftfttfff g, Phi5_ftftftfttt g, Phi5_ftftftfttf g,
    Phi5_ftftftftft g, Phi5_ftftftftff g, Phi5_ftftftfftt g, Phi5_ftftftfftf g, Phi5_ftftftffft g,
    Phi5_ftftftffff g, Phi5_ftftfftttt g, Phi5_ftftfftttf g, Phi5_ftftffttft g, Phi5_ftftffttff g,
    Phi5_ftftfftftt g, Phi5_ftftfftftf g, Phi5_ftftfftfft g, Phi5_ftftfftfff g, Phi5_ftftfffttt g,
    Phi5_ftftfffttf g, Phi5_ftftffftft g, Phi5_ftftffftff g, Phi5_ftftfffftt g, Phi5_ftftfffftf g,
    Phi5_ftftffffft g, Phi5_ftftffffff g]
  push_cast
  ring

theorem chunk_ftfft (hA : IsTarget A) (hcard : Fintype.card V = 99) (g : ℤ → ℝ) :
    chunk A g false true false false true =
      3326400 * g 72 + 17629920 * g 82 + 77771232 * g 90 + 137846016 * g 100 + 286203456 * g 108 +
      296781408 * g 118 + 253272096 * g 126 + 759284064 * g 136 + 252340704 * g 144 + 458577504 *
      g 154 + 97064352 * g 162 + 417396672 * g 172 + 124407360 * g 180 + 152415648 * g 190 +
      34927200 * g 198 + 23351328 * g 208 + 2661120 * g 216 + 665280 * g 226 := by
  simp only [chunk, Fintype.sum_bool, iota_true, iota_false,
    W5_ftfftttttt hA hcard, W5_ftfftttttf hA hcard, W5_ftffttttft hA hcard, W5_ftffttttff hA
    hcard, W5_ftfftttftt hA hcard, W5_ftfftttftf hA hcard, W5_ftfftttfft hA hcard, W5_ftfftttfff
    hA hcard, W5_ftffttfttt hA hcard, W5_ftffttfttf hA hcard, W5_ftffttftft hA hcard,
    W5_ftffttftff hA hcard, W5_ftffttfftt hA hcard, W5_ftffttfftf hA hcard, W5_ftffttffft hA
    hcard, W5_ftffttffff hA hcard, W5_ftfftftttt hA hcard, W5_ftfftftttf hA hcard, W5_ftfftfttft
    hA hcard, W5_ftfftfttff hA hcard, W5_ftfftftftt hA hcard, W5_ftfftftftf hA hcard,
    W5_ftfftftfft hA hcard, W5_ftfftftfff hA hcard, W5_ftfftffttt hA hcard, W5_ftfftffttf hA
    hcard, W5_ftfftfftft hA hcard, W5_ftfftfftff hA hcard, W5_ftfftffftt hA hcard, W5_ftfftffftf
    hA hcard, W5_ftfftfffft hA hcard, W5_ftfftfffff hA hcard,
    Phi5_ftfftttttt g, Phi5_ftfftttttf g, Phi5_ftffttttft g, Phi5_ftffttttff g, Phi5_ftfftttftt g,
    Phi5_ftfftttftf g, Phi5_ftfftttfft g, Phi5_ftfftttfff g, Phi5_ftffttfttt g, Phi5_ftffttfttf g,
    Phi5_ftffttftft g, Phi5_ftffttftff g, Phi5_ftffttfftt g, Phi5_ftffttfftf g, Phi5_ftffttffft g,
    Phi5_ftffttffff g, Phi5_ftfftftttt g, Phi5_ftfftftttf g, Phi5_ftfftfttft g, Phi5_ftfftfttff g,
    Phi5_ftfftftftt g, Phi5_ftfftftftf g, Phi5_ftfftftfft g, Phi5_ftfftftfff g, Phi5_ftfftffttt g,
    Phi5_ftfftffttf g, Phi5_ftfftfftft g, Phi5_ftfftfftff g, Phi5_ftfftffftt g, Phi5_ftfftffftf g,
    Phi5_ftfftfffft g, Phi5_ftfftfffff g]
  push_cast
  ring

theorem chunk_ftfff (hA : IsTarget A) (hcard : Fintype.card V = 99) (g : ℤ → ℝ) :
    chunk A g false true false false false =
      1330560 * g 64 + 1663200 * g 72 + 87151680 * g 82 + 95268096 * g 90 + 887416992 * g 100 +
      807250752 * g 108 + 3012587424 * g 118 + 2413369728 * g 126 + 2644221888 * g 136 +
      1752081408 * g 144 + 4567745952 * g 154 + 1481378976 * g 162 + 2010010464 * g 172 +
      223866720 * g 180 + 346145184 * g 190 + 16964640 * g 198 + 26744256 * g 208 + 332640 * g 226 := by
  simp only [chunk, Fintype.sum_bool, iota_true, iota_false,
    W5_ftfffttttt hA hcard, W5_ftfffttttf hA hcard, W5_ftffftttft hA hcard, W5_ftffftttff hA
    hcard, W5_ftfffttftt hA hcard, W5_ftfffttftf hA hcard, W5_ftfffttfft hA hcard, W5_ftfffttfff
    hA hcard, W5_ftffftfttt hA hcard, W5_ftffftfttf hA hcard, W5_ftffftftft hA hcard,
    W5_ftffftftff hA hcard, W5_ftffftfftt hA hcard, W5_ftffftfftf hA hcard, W5_ftffftffft hA
    hcard, W5_ftffftffff hA hcard, W5_ftfffftttt hA hcard, W5_ftfffftttf hA hcard, W5_ftffffttft
    hA hcard, W5_ftffffttff hA hcard, W5_ftfffftftt hA hcard, W5_ftfffftftf hA hcard,
    W5_ftfffftfft hA hcard, W5_ftfffftfff hA hcard, W5_ftfffffttt hA hcard, W5_ftfffffttf hA
    hcard, W5_ftffffftft hA hcard, W5_ftffffftff hA hcard, W5_ftfffffftt hA hcard, W5_ftfffffftf
    hA hcard, W5_ftffffffft hA hcard, W5_ftffffffff hA hcard,
    Phi5_ftfffttttt g, Phi5_ftfffttttf g, Phi5_ftffftttft g, Phi5_ftffftttff g, Phi5_ftfffttftt g,
    Phi5_ftfffttftf g, Phi5_ftfffttfft g, Phi5_ftfffttfff g, Phi5_ftffftfttt g, Phi5_ftffftfttf g,
    Phi5_ftffftftft g, Phi5_ftffftftff g, Phi5_ftffftfftt g, Phi5_ftffftfftf g, Phi5_ftffftffft g,
    Phi5_ftffftffff g, Phi5_ftfffftttt g, Phi5_ftfffftttf g, Phi5_ftffffttft g, Phi5_ftffffttff g,
    Phi5_ftfffftftt g, Phi5_ftfffftftf g, Phi5_ftfffftfft g, Phi5_ftfffftfff g, Phi5_ftfffffttt g,
    Phi5_ftfffffttf g, Phi5_ftffffftft g, Phi5_ftffffftff g, Phi5_ftfffffftt g, Phi5_ftfffffftf g,
    Phi5_ftffffffft g, Phi5_ftffffffff g]
  push_cast
  ring

end Conway99LP.L5
