import Mathlib
import ShortVector
import LPDefs
import LPSmall4a
import LPSmall5a

/-!
# Layer 5 of the signed vectors: the 30 sign patterns on each adjacency pattern (2/4)

`Phi5_x…x` (`x = t/f` for the pairs `ab, ac, ad, ae, bc, bd, be, cd, ce, de`; `t` = adjacent)
evaluates `Phi5 g x1 … x10`, the sum of `g (135 - 18 * ∑ ε_u ε_v + (∑ ε)²)` over the 30
non-constant sign vectors `ε`, at an adjacency pattern.  (Generated file.)
-/

namespace Conway99LP.L5

open Conway99LP.L4

theorem Phi5_tftttttttt (g : ℤ → ℝ) :
    Phi5 g 1 0 1 1 1 1 1 1 1 1 =
      4 * g 90 + 6 * g 126 + 12 * g 154 + 8 * g 190 := by
  simp only [Phi5, sum_pm, val5]
  norm_num
  ring

theorem Phi5_tftttttttf (g : ℤ → ℝ) :
    Phi5 g 1 0 1 1 1 1 1 1 1 0 =
      8 * g 108 + 8 * g 136 + 2 * g 144 + 8 * g 172 + 4 * g 208 := by
  simp only [Phi5, sum_pm, val5]
  norm_num
  ring

theorem Phi5_tfttttttft (g : ℤ → ℝ) :
    Phi5 g 1 0 1 1 1 1 1 1 0 1 =
      2 * g 72 + 4 * g 108 + 6 * g 136 + 4 * g 144 + 12 * g 172 + 2 * g 208 := by
  simp only [Phi5, sum_pm, val5]
  norm_num
  ring

theorem Phi5_tfttttttff (g : ℤ → ℝ) :
    Phi5 g 1 0 1 1 1 1 1 1 0 0 =
      4 * g 90 + 4 * g 118 + 4 * g 126 + 8 * g 154 + 2 * g 162 + 8 * g 190 := by
  simp only [Phi5, sum_pm, val5]
  norm_num
  ring

theorem Phi5_tftttttftt (g : ℤ → ℝ) :
    Phi5 g 1 0 1 1 1 1 1 0 1 1 =
      2 * g 72 + 4 * g 108 + 6 * g 136 + 4 * g 144 + 12 * g 172 + 2 * g 208 := by
  simp only [Phi5, sum_pm, val5]
  norm_num
  ring

theorem Phi5_tftttttftf (g : ℤ → ℝ) :
    Phi5 g 1 0 1 1 1 1 1 0 1 0 =
      4 * g 90 + 4 * g 118 + 4 * g 126 + 8 * g 154 + 2 * g 162 + 8 * g 190 := by
  simp only [Phi5, sum_pm, val5]
  norm_num
  ring

theorem Phi5_tftttttfft (g : ℤ → ℝ) :
    Phi5 g 1 0 1 1 1 1 1 0 0 1 =
      2 * g 54 + 2 * g 118 + 6 * g 126 + 12 * g 154 + 2 * g 162 + 6 * g 190 := by
  simp only [Phi5, sum_pm, val5]
  norm_num
  ring

theorem Phi5_tftttttfff (g : ℤ → ℝ) :
    Phi5 g 1 0 1 1 1 1 1 0 0 0 =
      2 * g 72 + 4 * g 108 + 10 * g 136 + 2 * g 144 + 8 * g 172 + 2 * g 180 + 2 * g 208 := by
  simp only [Phi5, sum_pm, val5]
  norm_num
  ring

theorem Phi5_tfttttfttt (g : ℤ → ℝ) :
    Phi5 g 1 0 1 1 1 1 0 1 1 1 =
      8 * g 108 + 8 * g 136 + 2 * g 144 + 8 * g 172 + 4 * g 208 := by
  simp only [Phi5, sum_pm, val5]
  norm_num
  ring

theorem Phi5_tfttttfttf (g : ℤ → ℝ) :
    Phi5 g 1 0 1 1 1 1 0 1 1 0 =
      2 * g 90 + 4 * g 118 + 8 * g 126 + 10 * g 154 + 4 * g 190 + 2 * g 226 := by
  simp only [Phi5, sum_pm, val5]
  norm_num
  ring

theorem Phi5_tfttttftft (g : ℤ → ℝ) :
    Phi5 g 1 0 1 1 1 1 0 1 0 1 =
      4 * g 90 + 4 * g 118 + 4 * g 126 + 8 * g 154 + 2 * g 162 + 8 * g 190 := by
  simp only [Phi5, sum_pm, val5]
  norm_num
  ring

theorem Phi5_tfttttftff (g : ℤ → ℝ) :
    Phi5 g 1 0 1 1 1 1 0 1 0 0 =
      2 * g 72 + 2 * g 100 + 2 * g 108 + 6 * g 136 + 6 * g 144 + 10 * g 172 + 2 * g 208 := by
  simp only [Phi5, sum_pm, val5]
  norm_num
  ring

theorem Phi5_tfttttfftt (g : ℤ → ℝ) :
    Phi5 g 1 0 1 1 1 1 0 0 1 1 =
      2 * g 90 + 4 * g 118 + 8 * g 126 + 10 * g 154 + 4 * g 190 + 2 * g 226 := by
  simp only [Phi5, sum_pm, val5]
  norm_num
  ring

theorem Phi5_tfttttfftf (g : ℤ → ℝ) :
    Phi5 g 1 0 1 1 1 1 0 0 1 0 =
      2 * g 100 + 6 * g 108 + 8 * g 136 + 4 * g 144 + 6 * g 172 + 4 * g 208 := by
  simp only [Phi5, sum_pm, val5]
  norm_num
  ring

theorem Phi5_tfttttffft (g : ℤ → ℝ) :
    Phi5 g 1 0 1 1 1 1 0 0 0 1 =
      2 * g 72 + 2 * g 100 + 2 * g 108 + 6 * g 136 + 6 * g 144 + 10 * g 172 + 2 * g 208 := by
  simp only [Phi5, sum_pm, val5]
  norm_num
  ring

theorem Phi5_tfttttffff (g : ℤ → ℝ) :
    Phi5 g 1 0 1 1 1 1 0 0 0 0 =
      4 * g 90 + 6 * g 118 + 2 * g 126 + 8 * g 154 + 4 * g 162 + 6 * g 190 := by
  simp only [Phi5, sum_pm, val5]
  norm_num
  ring

theorem Phi5_tftttftttt (g : ℤ → ℝ) :
    Phi5 g 1 0 1 1 1 0 1 1 1 1 =
      8 * g 108 + 8 * g 136 + 2 * g 144 + 8 * g 172 + 4 * g 208 := by
  simp only [Phi5, sum_pm, val5]
  norm_num
  ring

theorem Phi5_tftttftttf (g : ℤ → ℝ) :
    Phi5 g 1 0 1 1 1 0 1 1 1 0 =
      2 * g 90 + 4 * g 118 + 8 * g 126 + 10 * g 154 + 4 * g 190 + 2 * g 226 := by
  simp only [Phi5, sum_pm, val5]
  norm_num
  ring

theorem Phi5_tftttfttft (g : ℤ → ℝ) :
    Phi5 g 1 0 1 1 1 0 1 1 0 1 =
      2 * g 90 + 4 * g 118 + 8 * g 126 + 10 * g 154 + 4 * g 190 + 2 * g 226 := by
  simp only [Phi5, sum_pm, val5]
  norm_num
  ring

theorem Phi5_tftttfttff (g : ℤ → ℝ) :
    Phi5 g 1 0 1 1 1 0 1 1 0 0 =
      2 * g 100 + 6 * g 108 + 8 * g 136 + 4 * g 144 + 6 * g 172 + 4 * g 208 := by
  simp only [Phi5, sum_pm, val5]
  norm_num
  ring

theorem Phi5_tftttftftt (g : ℤ → ℝ) :
    Phi5 g 1 0 1 1 1 0 1 0 1 1 =
      4 * g 90 + 4 * g 118 + 4 * g 126 + 8 * g 154 + 2 * g 162 + 8 * g 190 := by
  simp only [Phi5, sum_pm, val5]
  norm_num
  ring

theorem Phi5_tftttftftf (g : ℤ → ℝ) :
    Phi5 g 1 0 1 1 1 0 1 0 1 0 =
      2 * g 72 + 2 * g 100 + 2 * g 108 + 6 * g 136 + 6 * g 144 + 10 * g 172 + 2 * g 208 := by
  simp only [Phi5, sum_pm, val5]
  norm_num
  ring

theorem Phi5_tftttftfft (g : ℤ → ℝ) :
    Phi5 g 1 0 1 1 1 0 1 0 0 1 =
      2 * g 72 + 2 * g 100 + 2 * g 108 + 6 * g 136 + 6 * g 144 + 10 * g 172 + 2 * g 208 := by
  simp only [Phi5, sum_pm, val5]
  norm_num
  ring

theorem Phi5_tftttftfff (g : ℤ → ℝ) :
    Phi5 g 1 0 1 1 1 0 1 0 0 0 =
      4 * g 90 + 6 * g 118 + 2 * g 126 + 8 * g 154 + 4 * g 162 + 6 * g 190 := by
  simp only [Phi5, sum_pm, val5]
  norm_num
  ring

theorem Phi5_tftttffttt (g : ℤ → ℝ) :
    Phi5 g 1 0 1 1 1 0 0 1 1 1 =
      2 * g 90 + 4 * g 118 + 8 * g 126 + 10 * g 154 + 4 * g 190 + 2 * g 226 := by
  simp only [Phi5, sum_pm, val5]
  norm_num
  ring

theorem Phi5_tftttffttf (g : ℤ → ℝ) :
    Phi5 g 1 0 1 1 1 0 0 1 1 0 =
      6 * g 108 + 12 * g 136 + 4 * g 144 + 6 * g 172 + 2 * g 244 := by
  simp only [Phi5, sum_pm, val5]
  norm_num
  ring

theorem Phi5_tftttfftft (g : ℤ → ℝ) :
    Phi5 g 1 0 1 1 1 0 0 1 0 1 =
      2 * g 100 + 6 * g 108 + 8 * g 136 + 4 * g 144 + 6 * g 172 + 4 * g 208 := by
  simp only [Phi5, sum_pm, val5]
  norm_num
  ring

theorem Phi5_tftttfftff (g : ℤ → ℝ) :
    Phi5 g 1 0 1 1 1 0 0 1 0 0 =
      2 * g 90 + 6 * g 118 + 6 * g 126 + 10 * g 154 + 2 * g 162 + 2 * g 190 + 2 * g 226 := by
  simp only [Phi5, sum_pm, val5]
  norm_num
  ring

theorem Phi5_tftttffftt (g : ℤ → ℝ) :
    Phi5 g 1 0 1 1 1 0 0 0 1 1 =
      2 * g 100 + 6 * g 108 + 8 * g 136 + 4 * g 144 + 6 * g 172 + 4 * g 208 := by
  simp only [Phi5, sum_pm, val5]
  norm_num
  ring

theorem Phi5_tftttffftf (g : ℤ → ℝ) :
    Phi5 g 1 0 1 1 1 0 0 0 1 0 =
      2 * g 90 + 6 * g 118 + 6 * g 126 + 10 * g 154 + 2 * g 162 + 2 * g 190 + 2 * g 226 := by
  simp only [Phi5, sum_pm, val5]
  norm_num
  ring

theorem Phi5_tftttfffft (g : ℤ → ℝ) :
    Phi5 g 1 0 1 1 1 0 0 0 0 1 =
      2 * g 82 + 2 * g 90 + 2 * g 118 + 6 * g 126 + 10 * g 154 + 2 * g 162 + 6 * g 190 := by
  simp only [Phi5, sum_pm, val5]
  norm_num
  ring

theorem Phi5_tftttfffff (g : ℤ → ℝ) :
    Phi5 g 1 0 1 1 1 0 0 0 0 0 =
      2 * g 100 + 6 * g 108 + 10 * g 136 + 2 * g 144 + 6 * g 172 + 2 * g 180 + 2 * g 208 := by
  simp only [Phi5, sum_pm, val5]
  norm_num
  ring

theorem Phi5_tfttfttttt (g : ℤ → ℝ) :
    Phi5 g 1 0 1 1 0 1 1 1 1 1 =
      2 * g 72 + 4 * g 108 + 6 * g 136 + 4 * g 144 + 12 * g 172 + 2 * g 208 := by
  simp only [Phi5, sum_pm, val5]
  norm_num
  ring

theorem Phi5_tfttfttttf (g : ℤ → ℝ) :
    Phi5 g 1 0 1 1 0 1 1 1 1 0 =
      2 * g 90 + 4 * g 118 + 8 * g 126 + 10 * g 154 + 4 * g 190 + 2 * g 226 := by
  simp only [Phi5, sum_pm, val5]
  norm_num
  ring

theorem Phi5_tfttftttft (g : ℤ → ℝ) :
    Phi5 g 1 0 1 1 0 1 1 1 0 1 =
      2 * g 54 + 2 * g 118 + 6 * g 126 + 12 * g 154 + 2 * g 162 + 6 * g 190 := by
  simp only [Phi5, sum_pm, val5]
  norm_num
  ring

theorem Phi5_tfttftttff (g : ℤ → ℝ) :
    Phi5 g 1 0 1 1 0 1 1 1 0 0 =
      2 * g 72 + 2 * g 100 + 2 * g 108 + 6 * g 136 + 6 * g 144 + 10 * g 172 + 2 * g 208 := by
  simp only [Phi5, sum_pm, val5]
  norm_num
  ring

theorem Phi5_tfttfttftt (g : ℤ → ℝ) :
    Phi5 g 1 0 1 1 0 1 1 0 1 1 =
      2 * g 54 + 2 * g 118 + 6 * g 126 + 12 * g 154 + 2 * g 162 + 6 * g 190 := by
  simp only [Phi5, sum_pm, val5]
  norm_num
  ring

theorem Phi5_tfttfttftf (g : ℤ → ℝ) :
    Phi5 g 1 0 1 1 0 1 1 0 1 0 =
      2 * g 72 + 2 * g 100 + 2 * g 108 + 6 * g 136 + 6 * g 144 + 10 * g 172 + 2 * g 208 := by
  simp only [Phi5, sum_pm, val5]
  norm_num
  ring

theorem Phi5_tfttfttfft (g : ℤ → ℝ) :
    Phi5 g 1 0 1 1 0 1 1 0 0 1 =
      2 * g 36 + 8 * g 136 + 8 * g 144 + 12 * g 172 := by
  simp only [Phi5, sum_pm, val5]
  norm_num
  ring

theorem Phi5_tfttfttfff (g : ℤ → ℝ) :
    Phi5 g 1 0 1 1 0 1 1 0 0 0 =
      2 * g 54 + 4 * g 118 + 4 * g 126 + 12 * g 154 + 4 * g 162 + 4 * g 190 := by
  simp only [Phi5, sum_pm, val5]
  norm_num
  ring

theorem Phi5_tfttftfttt (g : ℤ → ℝ) :
    Phi5 g 1 0 1 1 0 1 0 1 1 1 =
      4 * g 90 + 4 * g 118 + 4 * g 126 + 8 * g 154 + 2 * g 162 + 8 * g 190 := by
  simp only [Phi5, sum_pm, val5]
  norm_num
  ring

theorem Phi5_tfttftfttf (g : ℤ → ℝ) :
    Phi5 g 1 0 1 1 0 1 0 1 1 0 =
      2 * g 100 + 6 * g 108 + 8 * g 136 + 4 * g 144 + 6 * g 172 + 4 * g 208 := by
  simp only [Phi5, sum_pm, val5]
  norm_num
  ring

theorem Phi5_tfttftftft (g : ℤ → ℝ) :
    Phi5 g 1 0 1 1 0 1 0 1 0 1 =
      2 * g 72 + 4 * g 108 + 10 * g 136 + 2 * g 144 + 8 * g 172 + 2 * g 180 + 2 * g 208 := by
  simp only [Phi5, sum_pm, val5]
  norm_num
  ring

theorem Phi5_tfttftftff (g : ℤ → ℝ) :
    Phi5 g 1 0 1 1 0 1 0 1 0 0 =
      4 * g 90 + 6 * g 118 + 2 * g 126 + 8 * g 154 + 4 * g 162 + 6 * g 190 := by
  simp only [Phi5, sum_pm, val5]
  norm_num
  ring

theorem Phi5_tfttftfftt (g : ℤ → ℝ) :
    Phi5 g 1 0 1 1 0 1 0 0 1 1 =
      2 * g 72 + 2 * g 100 + 2 * g 108 + 6 * g 136 + 6 * g 144 + 10 * g 172 + 2 * g 208 := by
  simp only [Phi5, sum_pm, val5]
  norm_num
  ring

theorem Phi5_tfttftfftf (g : ℤ → ℝ) :
    Phi5 g 1 0 1 1 0 1 0 0 1 0 =
      2 * g 82 + 2 * g 90 + 2 * g 118 + 6 * g 126 + 10 * g 154 + 2 * g 162 + 6 * g 190 := by
  simp only [Phi5, sum_pm, val5]
  norm_num
  ring

theorem Phi5_tfttftffft (g : ℤ → ℝ) :
    Phi5 g 1 0 1 1 0 1 0 0 0 1 =
      2 * g 54 + 4 * g 118 + 4 * g 126 + 12 * g 154 + 4 * g 162 + 4 * g 190 := by
  simp only [Phi5, sum_pm, val5]
  norm_num
  ring

theorem Phi5_tfttftffff (g : ℤ → ℝ) :
    Phi5 g 1 0 1 1 0 1 0 0 0 0 =
      2 * g 72 + 2 * g 100 + 2 * g 108 + 8 * g 136 + 4 * g 144 + 10 * g 172 + 2 * g 180 := by
  simp only [Phi5, sum_pm, val5]
  norm_num
  ring

theorem Phi5_tfttfftttt (g : ℤ → ℝ) :
    Phi5 g 1 0 1 1 0 0 1 1 1 1 =
      4 * g 90 + 4 * g 118 + 4 * g 126 + 8 * g 154 + 2 * g 162 + 8 * g 190 := by
  simp only [Phi5, sum_pm, val5]
  norm_num
  ring

theorem Phi5_tfttfftttf (g : ℤ → ℝ) :
    Phi5 g 1 0 1 1 0 0 1 1 1 0 =
      2 * g 100 + 6 * g 108 + 8 * g 136 + 4 * g 144 + 6 * g 172 + 4 * g 208 := by
  simp only [Phi5, sum_pm, val5]
  norm_num
  ring

theorem Phi5_tfttffttft (g : ℤ → ℝ) :
    Phi5 g 1 0 1 1 0 0 1 1 0 1 =
      2 * g 72 + 2 * g 100 + 2 * g 108 + 6 * g 136 + 6 * g 144 + 10 * g 172 + 2 * g 208 := by
  simp only [Phi5, sum_pm, val5]
  norm_num
  ring

theorem Phi5_tfttffttff (g : ℤ → ℝ) :
    Phi5 g 1 0 1 1 0 0 1 1 0 0 =
      2 * g 82 + 2 * g 90 + 2 * g 118 + 6 * g 126 + 10 * g 154 + 2 * g 162 + 6 * g 190 := by
  simp only [Phi5, sum_pm, val5]
  norm_num
  ring

theorem Phi5_tfttfftftt (g : ℤ → ℝ) :
    Phi5 g 1 0 1 1 0 0 1 0 1 1 =
      2 * g 72 + 4 * g 108 + 10 * g 136 + 2 * g 144 + 8 * g 172 + 2 * g 180 + 2 * g 208 := by
  simp only [Phi5, sum_pm, val5]
  norm_num
  ring

theorem Phi5_tfttfftftf (g : ℤ → ℝ) :
    Phi5 g 1 0 1 1 0 0 1 0 1 0 =
      4 * g 90 + 6 * g 118 + 2 * g 126 + 8 * g 154 + 4 * g 162 + 6 * g 190 := by
  simp only [Phi5, sum_pm, val5]
  norm_num
  ring

theorem Phi5_tfttfftfft (g : ℤ → ℝ) :
    Phi5 g 1 0 1 1 0 0 1 0 0 1 =
      2 * g 54 + 4 * g 118 + 4 * g 126 + 12 * g 154 + 4 * g 162 + 4 * g 190 := by
  simp only [Phi5, sum_pm, val5]
  norm_num
  ring

theorem Phi5_tfttfftfff (g : ℤ → ℝ) :
    Phi5 g 1 0 1 1 0 0 1 0 0 0 =
      2 * g 72 + 2 * g 100 + 2 * g 108 + 8 * g 136 + 4 * g 144 + 10 * g 172 + 2 * g 180 := by
  simp only [Phi5, sum_pm, val5]
  norm_num
  ring

theorem Phi5_tfttfffttt (g : ℤ → ℝ) :
    Phi5 g 1 0 1 1 0 0 0 1 1 1 =
      2 * g 72 + 2 * g 100 + 2 * g 108 + 6 * g 136 + 6 * g 144 + 10 * g 172 + 2 * g 208 := by
  simp only [Phi5, sum_pm, val5]
  norm_num
  ring

theorem Phi5_tfttfffttf (g : ℤ → ℝ) :
    Phi5 g 1 0 1 1 0 0 0 1 1 0 =
      2 * g 90 + 6 * g 118 + 6 * g 126 + 10 * g 154 + 2 * g 162 + 2 * g 190 + 2 * g 226 := by
  simp only [Phi5, sum_pm, val5]
  norm_num
  ring

theorem Phi5_tfttffftft (g : ℤ → ℝ) :
    Phi5 g 1 0 1 1 0 0 0 1 0 1 =
      4 * g 90 + 6 * g 118 + 2 * g 126 + 8 * g 154 + 4 * g 162 + 6 * g 190 := by
  simp only [Phi5, sum_pm, val5]
  norm_num
  ring

theorem Phi5_tfttffftff (g : ℤ → ℝ) :
    Phi5 g 1 0 1 1 0 0 0 1 0 0 =
      2 * g 100 + 6 * g 108 + 10 * g 136 + 2 * g 144 + 6 * g 172 + 2 * g 180 + 2 * g 208 := by
  simp only [Phi5, sum_pm, val5]
  norm_num
  ring

theorem Phi5_tfttfffftt (g : ℤ → ℝ) :
    Phi5 g 1 0 1 1 0 0 0 0 1 1 =
      4 * g 90 + 6 * g 118 + 2 * g 126 + 8 * g 154 + 4 * g 162 + 6 * g 190 := by
  simp only [Phi5, sum_pm, val5]
  norm_num
  ring

theorem Phi5_tfttfffftf (g : ℤ → ℝ) :
    Phi5 g 1 0 1 1 0 0 0 0 1 0 =
      2 * g 100 + 6 * g 108 + 10 * g 136 + 2 * g 144 + 6 * g 172 + 2 * g 180 + 2 * g 208 := by
  simp only [Phi5, sum_pm, val5]
  norm_num
  ring

theorem Phi5_tfttffffft (g : ℤ → ℝ) :
    Phi5 g 1 0 1 1 0 0 0 0 0 1 =
      2 * g 72 + 2 * g 100 + 2 * g 108 + 8 * g 136 + 4 * g 144 + 10 * g 172 + 2 * g 180 := by
  simp only [Phi5, sum_pm, val5]
  norm_num
  ring

theorem Phi5_tfttffffff (g : ℤ → ℝ) :
    Phi5 g 1 0 1 1 0 0 0 0 0 0 =
      2 * g 90 + 6 * g 118 + 6 * g 126 + 12 * g 154 + 2 * g 190 + 2 * g 198 := by
  simp only [Phi5, sum_pm, val5]
  norm_num
  ring

theorem Phi5_tftftttttt (g : ℤ → ℝ) :
    Phi5 g 1 0 1 0 1 1 1 1 1 1 =
      2 * g 72 + 4 * g 108 + 6 * g 136 + 4 * g 144 + 12 * g 172 + 2 * g 208 := by
  simp only [Phi5, sum_pm, val5]
  norm_num
  ring

theorem Phi5_tftftttttf (g : ℤ → ℝ) :
    Phi5 g 1 0 1 0 1 1 1 1 1 0 =
      4 * g 90 + 4 * g 118 + 4 * g 126 + 8 * g 154 + 2 * g 162 + 8 * g 190 := by
  simp only [Phi5, sum_pm, val5]
  norm_num
  ring

theorem Phi5_tftfttttft (g : ℤ → ℝ) :
    Phi5 g 1 0 1 0 1 1 1 1 0 1 =
      6 * g 90 + 18 * g 154 + 4 * g 162 + 2 * g 226 := by
  simp only [Phi5, sum_pm, val5]
  norm_num
  ring

theorem Phi5_tftfttttff (g : ℤ → ℝ) :
    Phi5 g 1 0 1 0 1 1 1 1 0 0 =
      2 * g 72 + 4 * g 108 + 10 * g 136 + 2 * g 144 + 8 * g 172 + 2 * g 180 + 2 * g 208 := by
  simp only [Phi5, sum_pm, val5]
  norm_num
  ring

theorem Phi5_tftftttftt (g : ℤ → ℝ) :
    Phi5 g 1 0 1 0 1 1 1 0 1 1 =
      4 * g 90 + 4 * g 118 + 4 * g 126 + 8 * g 154 + 2 * g 162 + 8 * g 190 := by
  simp only [Phi5, sum_pm, val5]
  norm_num
  ring

theorem Phi5_tftftttftf (g : ℤ → ℝ) :
    Phi5 g 1 0 1 0 1 1 1 0 1 0 =
      4 * g 100 + 8 * g 108 + 16 * g 172 + 2 * g 180 := by
  simp only [Phi5, sum_pm, val5]
  norm_num
  ring

theorem Phi5_tftftttfft (g : ℤ → ℝ) :
    Phi5 g 1 0 1 0 1 1 1 0 0 1 =
      2 * g 72 + 4 * g 108 + 10 * g 136 + 2 * g 144 + 8 * g 172 + 2 * g 180 + 2 * g 208 := by
  simp only [Phi5, sum_pm, val5]
  norm_num
  ring

theorem Phi5_tftftttfff (g : ℤ → ℝ) :
    Phi5 g 1 0 1 0 1 1 1 0 0 0 =
      4 * g 90 + 4 * g 118 + 4 * g 126 + 12 * g 154 + 4 * g 190 + 2 * g 198 := by
  simp only [Phi5, sum_pm, val5]
  norm_num
  ring

theorem Phi5_tftfttfttt (g : ℤ → ℝ) :
    Phi5 g 1 0 1 0 1 1 0 1 1 1 =
      4 * g 90 + 4 * g 118 + 4 * g 126 + 8 * g 154 + 2 * g 162 + 8 * g 190 := by
  simp only [Phi5, sum_pm, val5]
  norm_num
  ring

theorem Phi5_tftfttfttf (g : ℤ → ℝ) :
    Phi5 g 1 0 1 0 1 1 0 1 1 0 =
      2 * g 72 + 2 * g 100 + 2 * g 108 + 6 * g 136 + 6 * g 144 + 10 * g 172 + 2 * g 208 := by
  simp only [Phi5, sum_pm, val5]
  norm_num
  ring

theorem Phi5_tftfttftft (g : ℤ → ℝ) :
    Phi5 g 1 0 1 0 1 1 0 1 0 1 =
      2 * g 72 + 4 * g 108 + 10 * g 136 + 2 * g 144 + 8 * g 172 + 2 * g 180 + 2 * g 208 := by
  simp only [Phi5, sum_pm, val5]
  norm_num
  ring

theorem Phi5_tftfttftff (g : ℤ → ℝ) :
    Phi5 g 1 0 1 0 1 1 0 1 0 0 =
      2 * g 54 + 4 * g 118 + 4 * g 126 + 12 * g 154 + 4 * g 162 + 4 * g 190 := by
  simp only [Phi5, sum_pm, val5]
  norm_num
  ring

theorem Phi5_tftfttfftt (g : ℤ → ℝ) :
    Phi5 g 1 0 1 0 1 1 0 0 1 1 =
      2 * g 100 + 6 * g 108 + 8 * g 136 + 4 * g 144 + 6 * g 172 + 4 * g 208 := by
  simp only [Phi5, sum_pm, val5]
  norm_num
  ring

theorem Phi5_tftfttfftf (g : ℤ → ℝ) :
    Phi5 g 1 0 1 0 1 1 0 0 1 0 =
      2 * g 82 + 2 * g 90 + 2 * g 118 + 6 * g 126 + 10 * g 154 + 2 * g 162 + 6 * g 190 := by
  simp only [Phi5, sum_pm, val5]
  norm_num
  ring

theorem Phi5_tftfttffft (g : ℤ → ℝ) :
    Phi5 g 1 0 1 0 1 1 0 0 0 1 =
      4 * g 90 + 6 * g 118 + 2 * g 126 + 8 * g 154 + 4 * g 162 + 6 * g 190 := by
  simp only [Phi5, sum_pm, val5]
  norm_num
  ring

theorem Phi5_tftfttffff (g : ℤ → ℝ) :
    Phi5 g 1 0 1 0 1 1 0 0 0 0 =
      2 * g 72 + 2 * g 100 + 2 * g 108 + 8 * g 136 + 4 * g 144 + 10 * g 172 + 2 * g 180 := by
  simp only [Phi5, sum_pm, val5]
  norm_num
  ring

theorem Phi5_tftftftttt (g : ℤ → ℝ) :
    Phi5 g 1 0 1 0 1 0 1 1 1 1 =
      2 * g 90 + 4 * g 118 + 8 * g 126 + 10 * g 154 + 4 * g 190 + 2 * g 226 := by
  simp only [Phi5, sum_pm, val5]
  norm_num
  ring

theorem Phi5_tftftftttf (g : ℤ → ℝ) :
    Phi5 g 1 0 1 0 1 0 1 1 1 0 =
      2 * g 100 + 6 * g 108 + 8 * g 136 + 4 * g 144 + 6 * g 172 + 4 * g 208 := by
  simp only [Phi5, sum_pm, val5]
  norm_num
  ring

theorem Phi5_tftftfttft (g : ℤ → ℝ) :
    Phi5 g 1 0 1 0 1 0 1 1 0 1 =
      6 * g 108 + 12 * g 136 + 4 * g 144 + 6 * g 172 + 2 * g 244 := by
  simp only [Phi5, sum_pm, val5]
  norm_num
  ring

theorem Phi5_tftftfttff (g : ℤ → ℝ) :
    Phi5 g 1 0 1 0 1 0 1 1 0 0 =
      2 * g 90 + 6 * g 118 + 6 * g 126 + 10 * g 154 + 2 * g 162 + 2 * g 190 + 2 * g 226 := by
  simp only [Phi5, sum_pm, val5]
  norm_num
  ring

theorem Phi5_tftftftftt (g : ℤ → ℝ) :
    Phi5 g 1 0 1 0 1 0 1 0 1 1 =
      2 * g 100 + 6 * g 108 + 8 * g 136 + 4 * g 144 + 6 * g 172 + 4 * g 208 := by
  simp only [Phi5, sum_pm, val5]
  norm_num
  ring

theorem Phi5_tftftftftf (g : ℤ → ℝ) :
    Phi5 g 1 0 1 0 1 0 1 0 1 0 =
      2 * g 82 + 2 * g 90 + 2 * g 118 + 6 * g 126 + 10 * g 154 + 2 * g 162 + 6 * g 190 := by
  simp only [Phi5, sum_pm, val5]
  norm_num
  ring

theorem Phi5_tftftftfft (g : ℤ → ℝ) :
    Phi5 g 1 0 1 0 1 0 1 0 0 1 =
      2 * g 90 + 6 * g 118 + 6 * g 126 + 10 * g 154 + 2 * g 162 + 2 * g 190 + 2 * g 226 := by
  simp only [Phi5, sum_pm, val5]
  norm_num
  ring

theorem Phi5_tftftftfff (g : ℤ → ℝ) :
    Phi5 g 1 0 1 0 1 0 1 0 0 0 =
      2 * g 100 + 6 * g 108 + 10 * g 136 + 2 * g 144 + 6 * g 172 + 2 * g 180 + 2 * g 208 := by
  simp only [Phi5, sum_pm, val5]
  norm_num
  ring

theorem Phi5_tftftffttt (g : ℤ → ℝ) :
    Phi5 g 1 0 1 0 1 0 0 1 1 1 =
      2 * g 100 + 6 * g 108 + 8 * g 136 + 4 * g 144 + 6 * g 172 + 4 * g 208 := by
  simp only [Phi5, sum_pm, val5]
  norm_num
  ring

theorem Phi5_tftftffttf (g : ℤ → ℝ) :
    Phi5 g 1 0 1 0 1 0 0 1 1 0 =
      2 * g 90 + 6 * g 118 + 6 * g 126 + 10 * g 154 + 2 * g 162 + 2 * g 190 + 2 * g 226 := by
  simp only [Phi5, sum_pm, val5]
  norm_num
  ring

theorem Phi5_tftftfftft (g : ℤ → ℝ) :
    Phi5 g 1 0 1 0 1 0 0 1 0 1 =
      2 * g 90 + 6 * g 118 + 6 * g 126 + 10 * g 154 + 2 * g 162 + 2 * g 190 + 2 * g 226 := by
  simp only [Phi5, sum_pm, val5]
  norm_num
  ring

theorem Phi5_tftftfftff (g : ℤ → ℝ) :
    Phi5 g 1 0 1 0 1 0 0 1 0 0 =
      2 * g 72 + 16 * g 136 + 8 * g 144 + 4 * g 208 := by
  simp only [Phi5, sum_pm, val5]
  norm_num
  ring

theorem Phi5_tftftffftt (g : ℤ → ℝ) :
    Phi5 g 1 0 1 0 1 0 0 0 1 1 =
      10 * g 118 + 10 * g 126 + 10 * g 190 := by
  simp only [Phi5, sum_pm, val5]
  norm_num
  ring

theorem Phi5_tftftffftf (g : ℤ → ℝ) :
    Phi5 g 1 0 1 0 1 0 0 0 1 0 =
      4 * g 100 + 4 * g 108 + 6 * g 136 + 6 * g 144 + 8 * g 172 + 2 * g 208 := by
  simp only [Phi5, sum_pm, val5]
  norm_num
  ring

theorem Phi5_tftftfffft (g : ℤ → ℝ) :
    Phi5 g 1 0 1 0 1 0 0 0 0 1 =
      4 * g 100 + 4 * g 108 + 6 * g 136 + 6 * g 144 + 8 * g 172 + 2 * g 208 := by
  simp only [Phi5, sum_pm, val5]
  norm_num
  ring

theorem Phi5_tftftfffff (g : ℤ → ℝ) :
    Phi5 g 1 0 1 0 1 0 0 0 0 0 =
      2 * g 90 + 8 * g 118 + 4 * g 126 + 8 * g 154 + 4 * g 162 + 4 * g 190 := by
  simp only [Phi5, sum_pm, val5]
  norm_num
  ring

theorem Phi5_tftffttttt (g : ℤ → ℝ) :
    Phi5 g 1 0 1 0 0 1 1 1 1 1 =
      4 * g 90 + 4 * g 118 + 4 * g 126 + 8 * g 154 + 2 * g 162 + 8 * g 190 := by
  simp only [Phi5, sum_pm, val5]
  norm_num
  ring

theorem Phi5_tftffttttf (g : ℤ → ℝ) :
    Phi5 g 1 0 1 0 0 1 1 1 1 0 =
      2 * g 100 + 6 * g 108 + 8 * g 136 + 4 * g 144 + 6 * g 172 + 4 * g 208 := by
  simp only [Phi5, sum_pm, val5]
  norm_num
  ring

theorem Phi5_tftfftttft (g : ℤ → ℝ) :
    Phi5 g 1 0 1 0 0 1 1 1 0 1 =
      2 * g 72 + 4 * g 108 + 10 * g 136 + 2 * g 144 + 8 * g 172 + 2 * g 180 + 2 * g 208 := by
  simp only [Phi5, sum_pm, val5]
  norm_num
  ring

theorem Phi5_tftfftttff (g : ℤ → ℝ) :
    Phi5 g 1 0 1 0 0 1 1 1 0 0 =
      4 * g 90 + 6 * g 118 + 2 * g 126 + 8 * g 154 + 4 * g 162 + 6 * g 190 := by
  simp only [Phi5, sum_pm, val5]
  norm_num
  ring

theorem Phi5_tftffttftt (g : ℤ → ℝ) :
    Phi5 g 1 0 1 0 0 1 1 0 1 1 =
      2 * g 72 + 2 * g 100 + 2 * g 108 + 6 * g 136 + 6 * g 144 + 10 * g 172 + 2 * g 208 := by
  simp only [Phi5, sum_pm, val5]
  norm_num
  ring

theorem Phi5_tftffttftf (g : ℤ → ℝ) :
    Phi5 g 1 0 1 0 0 1 1 0 1 0 =
      2 * g 82 + 2 * g 90 + 2 * g 118 + 6 * g 126 + 10 * g 154 + 2 * g 162 + 6 * g 190 := by
  simp only [Phi5, sum_pm, val5]
  norm_num
  ring

theorem Phi5_tftffttfft (g : ℤ → ℝ) :
    Phi5 g 1 0 1 0 0 1 1 0 0 1 =
      2 * g 54 + 4 * g 118 + 4 * g 126 + 12 * g 154 + 4 * g 162 + 4 * g 190 := by
  simp only [Phi5, sum_pm, val5]
  norm_num
  ring

theorem Phi5_tftffttfff (g : ℤ → ℝ) :
    Phi5 g 1 0 1 0 0 1 1 0 0 0 =
      2 * g 72 + 2 * g 100 + 2 * g 108 + 8 * g 136 + 4 * g 144 + 10 * g 172 + 2 * g 180 := by
  simp only [Phi5, sum_pm, val5]
  norm_num
  ring

theorem Phi5_tftfftfttt (g : ℤ → ℝ) :
    Phi5 g 1 0 1 0 0 1 0 1 1 1 =
      4 * g 100 + 8 * g 108 + 16 * g 172 + 2 * g 180 := by
  simp only [Phi5, sum_pm, val5]
  norm_num
  ring

theorem Phi5_tftfftfttf (g : ℤ → ℝ) :
    Phi5 g 1 0 1 0 0 1 0 1 1 0 =
      2 * g 82 + 2 * g 90 + 2 * g 118 + 6 * g 126 + 10 * g 154 + 2 * g 162 + 6 * g 190 := by
  simp only [Phi5, sum_pm, val5]
  norm_num
  ring

theorem Phi5_tftfftftft (g : ℤ → ℝ) :
    Phi5 g 1 0 1 0 0 1 0 1 0 1 =
      4 * g 90 + 4 * g 118 + 4 * g 126 + 12 * g 154 + 4 * g 190 + 2 * g 198 := by
  simp only [Phi5, sum_pm, val5]
  norm_num
  ring

theorem Phi5_tftfftftff (g : ℤ → ℝ) :
    Phi5 g 1 0 1 0 0 1 0 1 0 0 =
      2 * g 72 + 2 * g 100 + 2 * g 108 + 8 * g 136 + 4 * g 144 + 10 * g 172 + 2 * g 180 := by
  simp only [Phi5, sum_pm, val5]
  norm_num
  ring

theorem Phi5_tftfftfftt (g : ℤ → ℝ) :
    Phi5 g 1 0 1 0 0 1 0 0 1 1 =
      2 * g 82 + 2 * g 90 + 2 * g 118 + 6 * g 126 + 10 * g 154 + 2 * g 162 + 6 * g 190 := by
  simp only [Phi5, sum_pm, val5]
  norm_num
  ring

theorem Phi5_tftfftfftf (g : ℤ → ℝ) :
    Phi5 g 1 0 1 0 0 1 0 0 1 0 =
      2 * g 64 + 4 * g 108 + 6 * g 136 + 6 * g 144 + 12 * g 172 := by
  simp only [Phi5, sum_pm, val5]
  norm_num
  ring

theorem Phi5_tftfftffft (g : ℤ → ℝ) :
    Phi5 g 1 0 1 0 0 1 0 0 0 1 =
      2 * g 72 + 2 * g 100 + 2 * g 108 + 8 * g 136 + 4 * g 144 + 10 * g 172 + 2 * g 180 := by
  simp only [Phi5, sum_pm, val5]
  norm_num
  ring

theorem Phi5_tftfftffff (g : ℤ → ℝ) :
    Phi5 g 1 0 1 0 0 1 0 0 0 0 =
      2 * g 82 + 4 * g 90 + 18 * g 154 + 6 * g 162 := by
  simp only [Phi5, sum_pm, val5]
  norm_num
  ring

theorem Phi5_tftffftttt (g : ℤ → ℝ) :
    Phi5 g 1 0 1 0 0 0 1 1 1 1 =
      2 * g 100 + 6 * g 108 + 8 * g 136 + 4 * g 144 + 6 * g 172 + 4 * g 208 := by
  simp only [Phi5, sum_pm, val5]
  norm_num
  ring

theorem Phi5_tftffftttf (g : ℤ → ℝ) :
    Phi5 g 1 0 1 0 0 0 1 1 1 0 =
      10 * g 118 + 10 * g 126 + 10 * g 190 := by
  simp only [Phi5, sum_pm, val5]
  norm_num
  ring

theorem Phi5_tftfffttft (g : ℤ → ℝ) :
    Phi5 g 1 0 1 0 0 0 1 1 0 1 =
      2 * g 90 + 6 * g 118 + 6 * g 126 + 10 * g 154 + 2 * g 162 + 2 * g 190 + 2 * g 226 := by
  simp only [Phi5, sum_pm, val5]
  norm_num
  ring

theorem Phi5_tftfffttff (g : ℤ → ℝ) :
    Phi5 g 1 0 1 0 0 0 1 1 0 0 =
      4 * g 100 + 4 * g 108 + 6 * g 136 + 6 * g 144 + 8 * g 172 + 2 * g 208 := by
  simp only [Phi5, sum_pm, val5]
  norm_num
  ring

theorem Phi5_tftffftftt (g : ℤ → ℝ) :
    Phi5 g 1 0 1 0 0 0 1 0 1 1 =
      2 * g 90 + 6 * g 118 + 6 * g 126 + 10 * g 154 + 2 * g 162 + 2 * g 190 + 2 * g 226 := by
  simp only [Phi5, sum_pm, val5]
  norm_num
  ring

theorem Phi5_tftffftftf (g : ℤ → ℝ) :
    Phi5 g 1 0 1 0 0 0 1 0 1 0 =
      4 * g 100 + 4 * g 108 + 6 * g 136 + 6 * g 144 + 8 * g 172 + 2 * g 208 := by
  simp only [Phi5, sum_pm, val5]
  norm_num
  ring

theorem Phi5_tftffftfft (g : ℤ → ℝ) :
    Phi5 g 1 0 1 0 0 0 1 0 0 1 =
      2 * g 72 + 16 * g 136 + 8 * g 144 + 4 * g 208 := by
  simp only [Phi5, sum_pm, val5]
  norm_num
  ring

theorem Phi5_tftffftfff (g : ℤ → ℝ) :
    Phi5 g 1 0 1 0 0 0 1 0 0 0 =
      2 * g 90 + 8 * g 118 + 4 * g 126 + 8 * g 154 + 4 * g 162 + 4 * g 190 := by
  simp only [Phi5, sum_pm, val5]
  norm_num
  ring

theorem Phi5_tftffffttt (g : ℤ → ℝ) :
    Phi5 g 1 0 1 0 0 0 0 1 1 1 =
      2 * g 82 + 2 * g 90 + 2 * g 118 + 6 * g 126 + 10 * g 154 + 2 * g 162 + 6 * g 190 := by
  simp only [Phi5, sum_pm, val5]
  norm_num
  ring

theorem Phi5_tftffffttf (g : ℤ → ℝ) :
    Phi5 g 1 0 1 0 0 0 0 1 1 0 =
      4 * g 100 + 4 * g 108 + 6 * g 136 + 6 * g 144 + 8 * g 172 + 2 * g 208 := by
  simp only [Phi5, sum_pm, val5]
  norm_num
  ring

theorem Phi5_tftfffftft (g : ℤ → ℝ) :
    Phi5 g 1 0 1 0 0 0 0 1 0 1 =
      2 * g 100 + 6 * g 108 + 10 * g 136 + 2 * g 144 + 6 * g 172 + 2 * g 180 + 2 * g 208 := by
  simp only [Phi5, sum_pm, val5]
  norm_num
  ring

theorem Phi5_tftfffftff (g : ℤ → ℝ) :
    Phi5 g 1 0 1 0 0 0 0 1 0 0 =
      2 * g 90 + 8 * g 118 + 4 * g 126 + 8 * g 154 + 4 * g 162 + 4 * g 190 := by
  simp only [Phi5, sum_pm, val5]
  norm_num
  ring

theorem Phi5_tftffffftt (g : ℤ → ℝ) :
    Phi5 g 1 0 1 0 0 0 0 0 1 1 =
      4 * g 100 + 4 * g 108 + 6 * g 136 + 6 * g 144 + 8 * g 172 + 2 * g 208 := by
  simp only [Phi5, sum_pm, val5]
  norm_num
  ring

theorem Phi5_tftffffftf (g : ℤ → ℝ) :
    Phi5 g 1 0 1 0 0 0 0 0 1 0 =
      2 * g 82 + 4 * g 118 + 8 * g 126 + 10 * g 154 + 2 * g 162 + 4 * g 190 := by
  simp only [Phi5, sum_pm, val5]
  norm_num
  ring

theorem Phi5_tftfffffft (g : ℤ → ℝ) :
    Phi5 g 1 0 1 0 0 0 0 0 0 1 =
      2 * g 90 + 8 * g 118 + 4 * g 126 + 8 * g 154 + 4 * g 162 + 4 * g 190 := by
  simp only [Phi5, sum_pm, val5]
  norm_num
  ring

theorem Phi5_tftfffffff (g : ℤ → ℝ) :
    Phi5 g 1 0 1 0 0 0 0 0 0 0 =
      2 * g 100 + 4 * g 108 + 12 * g 136 + 4 * g 144 + 6 * g 172 + 2 * g 180 := by
  simp only [Phi5, sum_pm, val5]
  norm_num
  ring

theorem Phi5_tffttttttt (g : ℤ → ℝ) :
    Phi5 g 1 0 0 1 1 1 1 1 1 1 =
      2 * g 72 + 4 * g 108 + 6 * g 136 + 4 * g 144 + 12 * g 172 + 2 * g 208 := by
  simp only [Phi5, sum_pm, val5]
  norm_num
  ring

theorem Phi5_tffttttttf (g : ℤ → ℝ) :
    Phi5 g 1 0 0 1 1 1 1 1 1 0 =
      4 * g 90 + 4 * g 118 + 4 * g 126 + 8 * g 154 + 2 * g 162 + 8 * g 190 := by
  simp only [Phi5, sum_pm, val5]
  norm_num
  ring

theorem Phi5_tfftttttft (g : ℤ → ℝ) :
    Phi5 g 1 0 0 1 1 1 1 1 0 1 =
      4 * g 90 + 4 * g 118 + 4 * g 126 + 8 * g 154 + 2 * g 162 + 8 * g 190 := by
  simp only [Phi5, sum_pm, val5]
  norm_num
  ring

theorem Phi5_tfftttttff (g : ℤ → ℝ) :
    Phi5 g 1 0 0 1 1 1 1 1 0 0 =
      4 * g 100 + 8 * g 108 + 16 * g 172 + 2 * g 180 := by
  simp only [Phi5, sum_pm, val5]
  norm_num
  ring

theorem Phi5_tffttttftt (g : ℤ → ℝ) :
    Phi5 g 1 0 0 1 1 1 1 0 1 1 =
      6 * g 90 + 18 * g 154 + 4 * g 162 + 2 * g 226 := by
  simp only [Phi5, sum_pm, val5]
  norm_num
  ring

theorem Phi5_tffttttftf (g : ℤ → ℝ) :
    Phi5 g 1 0 0 1 1 1 1 0 1 0 =
      2 * g 72 + 4 * g 108 + 10 * g 136 + 2 * g 144 + 8 * g 172 + 2 * g 180 + 2 * g 208 := by
  simp only [Phi5, sum_pm, val5]
  norm_num
  ring

theorem Phi5_tffttttfft (g : ℤ → ℝ) :
    Phi5 g 1 0 0 1 1 1 1 0 0 1 =
      2 * g 72 + 4 * g 108 + 10 * g 136 + 2 * g 144 + 8 * g 172 + 2 * g 180 + 2 * g 208 := by
  simp only [Phi5, sum_pm, val5]
  norm_num
  ring

theorem Phi5_tffttttfff (g : ℤ → ℝ) :
    Phi5 g 1 0 0 1 1 1 1 0 0 0 =
      4 * g 90 + 4 * g 118 + 4 * g 126 + 12 * g 154 + 4 * g 190 + 2 * g 198 := by
  simp only [Phi5, sum_pm, val5]
  norm_num
  ring

theorem Phi5_tfftttfttt (g : ℤ → ℝ) :
    Phi5 g 1 0 0 1 1 1 0 1 1 1 =
      2 * g 90 + 4 * g 118 + 8 * g 126 + 10 * g 154 + 4 * g 190 + 2 * g 226 := by
  simp only [Phi5, sum_pm, val5]
  norm_num
  ring

theorem Phi5_tfftttfttf (g : ℤ → ℝ) :
    Phi5 g 1 0 0 1 1 1 0 1 1 0 =
      2 * g 100 + 6 * g 108 + 8 * g 136 + 4 * g 144 + 6 * g 172 + 4 * g 208 := by
  simp only [Phi5, sum_pm, val5]
  norm_num
  ring

theorem Phi5_tfftttftft (g : ℤ → ℝ) :
    Phi5 g 1 0 0 1 1 1 0 1 0 1 =
      2 * g 100 + 6 * g 108 + 8 * g 136 + 4 * g 144 + 6 * g 172 + 4 * g 208 := by
  simp only [Phi5, sum_pm, val5]
  norm_num
  ring

theorem Phi5_tfftttftff (g : ℤ → ℝ) :
    Phi5 g 1 0 0 1 1 1 0 1 0 0 =
      2 * g 82 + 2 * g 90 + 2 * g 118 + 6 * g 126 + 10 * g 154 + 2 * g 162 + 6 * g 190 := by
  simp only [Phi5, sum_pm, val5]
  norm_num
  ring

theorem Phi5_tfftttfftt (g : ℤ → ℝ) :
    Phi5 g 1 0 0 1 1 1 0 0 1 1 =
      6 * g 108 + 12 * g 136 + 4 * g 144 + 6 * g 172 + 2 * g 244 := by
  simp only [Phi5, sum_pm, val5]
  norm_num
  ring

theorem Phi5_tfftttfftf (g : ℤ → ℝ) :
    Phi5 g 1 0 0 1 1 1 0 0 1 0 =
      2 * g 90 + 6 * g 118 + 6 * g 126 + 10 * g 154 + 2 * g 162 + 2 * g 190 + 2 * g 226 := by
  simp only [Phi5, sum_pm, val5]
  norm_num
  ring

theorem Phi5_tfftttffft (g : ℤ → ℝ) :
    Phi5 g 1 0 0 1 1 1 0 0 0 1 =
      2 * g 90 + 6 * g 118 + 6 * g 126 + 10 * g 154 + 2 * g 162 + 2 * g 190 + 2 * g 226 := by
  simp only [Phi5, sum_pm, val5]
  norm_num
  ring

theorem Phi5_tfftttffff (g : ℤ → ℝ) :
    Phi5 g 1 0 0 1 1 1 0 0 0 0 =
      2 * g 100 + 6 * g 108 + 10 * g 136 + 2 * g 144 + 6 * g 172 + 2 * g 180 + 2 * g 208 := by
  simp only [Phi5, sum_pm, val5]
  norm_num
  ring

theorem Phi5_tffttftttt (g : ℤ → ℝ) :
    Phi5 g 1 0 0 1 1 0 1 1 1 1 =
      4 * g 90 + 4 * g 118 + 4 * g 126 + 8 * g 154 + 2 * g 162 + 8 * g 190 := by
  simp only [Phi5, sum_pm, val5]
  norm_num
  ring

theorem Phi5_tffttftttf (g : ℤ → ℝ) :
    Phi5 g 1 0 0 1 1 0 1 1 1 0 =
      2 * g 72 + 2 * g 100 + 2 * g 108 + 6 * g 136 + 6 * g 144 + 10 * g 172 + 2 * g 208 := by
  simp only [Phi5, sum_pm, val5]
  norm_num
  ring

theorem Phi5_tffttfttft (g : ℤ → ℝ) :
    Phi5 g 1 0 0 1 1 0 1 1 0 1 =
      2 * g 100 + 6 * g 108 + 8 * g 136 + 4 * g 144 + 6 * g 172 + 4 * g 208 := by
  simp only [Phi5, sum_pm, val5]
  norm_num
  ring

theorem Phi5_tffttfttff (g : ℤ → ℝ) :
    Phi5 g 1 0 0 1 1 0 1 1 0 0 =
      2 * g 82 + 2 * g 90 + 2 * g 118 + 6 * g 126 + 10 * g 154 + 2 * g 162 + 6 * g 190 := by
  simp only [Phi5, sum_pm, val5]
  norm_num
  ring

theorem Phi5_tffttftftt (g : ℤ → ℝ) :
    Phi5 g 1 0 0 1 1 0 1 0 1 1 =
      2 * g 72 + 4 * g 108 + 10 * g 136 + 2 * g 144 + 8 * g 172 + 2 * g 180 + 2 * g 208 := by
  simp only [Phi5, sum_pm, val5]
  norm_num
  ring

theorem Phi5_tffttftftf (g : ℤ → ℝ) :
    Phi5 g 1 0 0 1 1 0 1 0 1 0 =
      2 * g 54 + 4 * g 118 + 4 * g 126 + 12 * g 154 + 4 * g 162 + 4 * g 190 := by
  simp only [Phi5, sum_pm, val5]
  norm_num
  ring

theorem Phi5_tffttftfft (g : ℤ → ℝ) :
    Phi5 g 1 0 0 1 1 0 1 0 0 1 =
      4 * g 90 + 6 * g 118 + 2 * g 126 + 8 * g 154 + 4 * g 162 + 6 * g 190 := by
  simp only [Phi5, sum_pm, val5]
  norm_num
  ring

theorem Phi5_tffttftfff (g : ℤ → ℝ) :
    Phi5 g 1 0 0 1 1 0 1 0 0 0 =
      2 * g 72 + 2 * g 100 + 2 * g 108 + 8 * g 136 + 4 * g 144 + 10 * g 172 + 2 * g 180 := by
  simp only [Phi5, sum_pm, val5]
  norm_num
  ring

theorem Phi5_tffttffttt (g : ℤ → ℝ) :
    Phi5 g 1 0 0 1 1 0 0 1 1 1 =
      2 * g 100 + 6 * g 108 + 8 * g 136 + 4 * g 144 + 6 * g 172 + 4 * g 208 := by
  simp only [Phi5, sum_pm, val5]
  norm_num
  ring

theorem Phi5_tffttffttf (g : ℤ → ℝ) :
    Phi5 g 1 0 0 1 1 0 0 1 1 0 =
      2 * g 90 + 6 * g 118 + 6 * g 126 + 10 * g 154 + 2 * g 162 + 2 * g 190 + 2 * g 226 := by
  simp only [Phi5, sum_pm, val5]
  norm_num
  ring

theorem Phi5_tffttfftft (g : ℤ → ℝ) :
    Phi5 g 1 0 0 1 1 0 0 1 0 1 =
      10 * g 118 + 10 * g 126 + 10 * g 190 := by
  simp only [Phi5, sum_pm, val5]
  norm_num
  ring

theorem Phi5_tffttfftff (g : ℤ → ℝ) :
    Phi5 g 1 0 0 1 1 0 0 1 0 0 =
      4 * g 100 + 4 * g 108 + 6 * g 136 + 6 * g 144 + 8 * g 172 + 2 * g 208 := by
  simp only [Phi5, sum_pm, val5]
  norm_num
  ring

theorem Phi5_tffttffftt (g : ℤ → ℝ) :
    Phi5 g 1 0 0 1 1 0 0 0 1 1 =
      2 * g 90 + 6 * g 118 + 6 * g 126 + 10 * g 154 + 2 * g 162 + 2 * g 190 + 2 * g 226 := by
  simp only [Phi5, sum_pm, val5]
  norm_num
  ring

theorem Phi5_tffttffftf (g : ℤ → ℝ) :
    Phi5 g 1 0 0 1 1 0 0 0 1 0 =
      2 * g 72 + 16 * g 136 + 8 * g 144 + 4 * g 208 := by
  simp only [Phi5, sum_pm, val5]
  norm_num
  ring

theorem Phi5_tffttfffft (g : ℤ → ℝ) :
    Phi5 g 1 0 0 1 1 0 0 0 0 1 =
      4 * g 100 + 4 * g 108 + 6 * g 136 + 6 * g 144 + 8 * g 172 + 2 * g 208 := by
  simp only [Phi5, sum_pm, val5]
  norm_num
  ring

theorem Phi5_tffttfffff (g : ℤ → ℝ) :
    Phi5 g 1 0 0 1 1 0 0 0 0 0 =
      2 * g 90 + 8 * g 118 + 4 * g 126 + 8 * g 154 + 4 * g 162 + 4 * g 190 := by
  simp only [Phi5, sum_pm, val5]
  norm_num
  ring

theorem Phi5_tfftfttttt (g : ℤ → ℝ) :
    Phi5 g 1 0 0 1 0 1 1 1 1 1 =
      4 * g 90 + 4 * g 118 + 4 * g 126 + 8 * g 154 + 2 * g 162 + 8 * g 190 := by
  simp only [Phi5, sum_pm, val5]
  norm_num
  ring

theorem Phi5_tfftfttttf (g : ℤ → ℝ) :
    Phi5 g 1 0 0 1 0 1 1 1 1 0 =
      2 * g 100 + 6 * g 108 + 8 * g 136 + 4 * g 144 + 6 * g 172 + 4 * g 208 := by
  simp only [Phi5, sum_pm, val5]
  norm_num
  ring

theorem Phi5_tfftftttft (g : ℤ → ℝ) :
    Phi5 g 1 0 0 1 0 1 1 1 0 1 =
      2 * g 72 + 2 * g 100 + 2 * g 108 + 6 * g 136 + 6 * g 144 + 10 * g 172 + 2 * g 208 := by
  simp only [Phi5, sum_pm, val5]
  norm_num
  ring

theorem Phi5_tfftftttff (g : ℤ → ℝ) :
    Phi5 g 1 0 0 1 0 1 1 1 0 0 =
      2 * g 82 + 2 * g 90 + 2 * g 118 + 6 * g 126 + 10 * g 154 + 2 * g 162 + 6 * g 190 := by
  simp only [Phi5, sum_pm, val5]
  norm_num
  ring

theorem Phi5_tfftfttftt (g : ℤ → ℝ) :
    Phi5 g 1 0 0 1 0 1 1 0 1 1 =
      2 * g 72 + 4 * g 108 + 10 * g 136 + 2 * g 144 + 8 * g 172 + 2 * g 180 + 2 * g 208 := by
  simp only [Phi5, sum_pm, val5]
  norm_num
  ring

theorem Phi5_tfftfttftf (g : ℤ → ℝ) :
    Phi5 g 1 0 0 1 0 1 1 0 1 0 =
      4 * g 90 + 6 * g 118 + 2 * g 126 + 8 * g 154 + 4 * g 162 + 6 * g 190 := by
  simp only [Phi5, sum_pm, val5]
  norm_num
  ring

theorem Phi5_tfftfttfft (g : ℤ → ℝ) :
    Phi5 g 1 0 0 1 0 1 1 0 0 1 =
      2 * g 54 + 4 * g 118 + 4 * g 126 + 12 * g 154 + 4 * g 162 + 4 * g 190 := by
  simp only [Phi5, sum_pm, val5]
  norm_num
  ring

theorem Phi5_tfftfttfff (g : ℤ → ℝ) :
    Phi5 g 1 0 0 1 0 1 1 0 0 0 =
      2 * g 72 + 2 * g 100 + 2 * g 108 + 8 * g 136 + 4 * g 144 + 10 * g 172 + 2 * g 180 := by
  simp only [Phi5, sum_pm, val5]
  norm_num
  ring

theorem Phi5_tfftftfttt (g : ℤ → ℝ) :
    Phi5 g 1 0 0 1 0 1 0 1 1 1 =
      2 * g 100 + 6 * g 108 + 8 * g 136 + 4 * g 144 + 6 * g 172 + 4 * g 208 := by
  simp only [Phi5, sum_pm, val5]
  norm_num
  ring

theorem Phi5_tfftftfttf (g : ℤ → ℝ) :
    Phi5 g 1 0 0 1 0 1 0 1 1 0 =
      10 * g 118 + 10 * g 126 + 10 * g 190 := by
  simp only [Phi5, sum_pm, val5]
  norm_num
  ring

theorem Phi5_tfftftftft (g : ℤ → ℝ) :
    Phi5 g 1 0 0 1 0 1 0 1 0 1 =
      2 * g 90 + 6 * g 118 + 6 * g 126 + 10 * g 154 + 2 * g 162 + 2 * g 190 + 2 * g 226 := by
  simp only [Phi5, sum_pm, val5]
  norm_num
  ring

theorem Phi5_tfftftftff (g : ℤ → ℝ) :
    Phi5 g 1 0 0 1 0 1 0 1 0 0 =
      4 * g 100 + 4 * g 108 + 6 * g 136 + 6 * g 144 + 8 * g 172 + 2 * g 208 := by
  simp only [Phi5, sum_pm, val5]
  norm_num
  ring

theorem Phi5_tfftftfftt (g : ℤ → ℝ) :
    Phi5 g 1 0 0 1 0 1 0 0 1 1 =
      2 * g 90 + 6 * g 118 + 6 * g 126 + 10 * g 154 + 2 * g 162 + 2 * g 190 + 2 * g 226 := by
  simp only [Phi5, sum_pm, val5]
  norm_num
  ring

theorem Phi5_tfftftfftf (g : ℤ → ℝ) :
    Phi5 g 1 0 0 1 0 1 0 0 1 0 =
      4 * g 100 + 4 * g 108 + 6 * g 136 + 6 * g 144 + 8 * g 172 + 2 * g 208 := by
  simp only [Phi5, sum_pm, val5]
  norm_num
  ring

theorem Phi5_tfftftffft (g : ℤ → ℝ) :
    Phi5 g 1 0 0 1 0 1 0 0 0 1 =
      2 * g 72 + 16 * g 136 + 8 * g 144 + 4 * g 208 := by
  simp only [Phi5, sum_pm, val5]
  norm_num
  ring

theorem Phi5_tfftftffff (g : ℤ → ℝ) :
    Phi5 g 1 0 0 1 0 1 0 0 0 0 =
      2 * g 90 + 8 * g 118 + 4 * g 126 + 8 * g 154 + 4 * g 162 + 4 * g 190 := by
  simp only [Phi5, sum_pm, val5]
  norm_num
  ring

theorem Phi5_tfftfftttt (g : ℤ → ℝ) :
    Phi5 g 1 0 0 1 0 0 1 1 1 1 =
      4 * g 100 + 8 * g 108 + 16 * g 172 + 2 * g 180 := by
  simp only [Phi5, sum_pm, val5]
  norm_num
  ring

theorem Phi5_tfftfftttf (g : ℤ → ℝ) :
    Phi5 g 1 0 0 1 0 0 1 1 1 0 =
      2 * g 82 + 2 * g 90 + 2 * g 118 + 6 * g 126 + 10 * g 154 + 2 * g 162 + 6 * g 190 := by
  simp only [Phi5, sum_pm, val5]
  norm_num
  ring

theorem Phi5_tfftffttft (g : ℤ → ℝ) :
    Phi5 g 1 0 0 1 0 0 1 1 0 1 =
      2 * g 82 + 2 * g 90 + 2 * g 118 + 6 * g 126 + 10 * g 154 + 2 * g 162 + 6 * g 190 := by
  simp only [Phi5, sum_pm, val5]
  norm_num
  ring

theorem Phi5_tfftffttff (g : ℤ → ℝ) :
    Phi5 g 1 0 0 1 0 0 1 1 0 0 =
      2 * g 64 + 4 * g 108 + 6 * g 136 + 6 * g 144 + 12 * g 172 := by
  simp only [Phi5, sum_pm, val5]
  norm_num
  ring

theorem Phi5_tfftfftftt (g : ℤ → ℝ) :
    Phi5 g 1 0 0 1 0 0 1 0 1 1 =
      4 * g 90 + 4 * g 118 + 4 * g 126 + 12 * g 154 + 4 * g 190 + 2 * g 198 := by
  simp only [Phi5, sum_pm, val5]
  norm_num
  ring

theorem Phi5_tfftfftftf (g : ℤ → ℝ) :
    Phi5 g 1 0 0 1 0 0 1 0 1 0 =
      2 * g 72 + 2 * g 100 + 2 * g 108 + 8 * g 136 + 4 * g 144 + 10 * g 172 + 2 * g 180 := by
  simp only [Phi5, sum_pm, val5]
  norm_num
  ring

theorem Phi5_tfftfftfft (g : ℤ → ℝ) :
    Phi5 g 1 0 0 1 0 0 1 0 0 1 =
      2 * g 72 + 2 * g 100 + 2 * g 108 + 8 * g 136 + 4 * g 144 + 10 * g 172 + 2 * g 180 := by
  simp only [Phi5, sum_pm, val5]
  norm_num
  ring

theorem Phi5_tfftfftfff (g : ℤ → ℝ) :
    Phi5 g 1 0 0 1 0 0 1 0 0 0 =
      2 * g 82 + 4 * g 90 + 18 * g 154 + 6 * g 162 := by
  simp only [Phi5, sum_pm, val5]
  norm_num
  ring

theorem Phi5_tfftfffttt (g : ℤ → ℝ) :
    Phi5 g 1 0 0 1 0 0 0 1 1 1 =
      2 * g 82 + 2 * g 90 + 2 * g 118 + 6 * g 126 + 10 * g 154 + 2 * g 162 + 6 * g 190 := by
  simp only [Phi5, sum_pm, val5]
  norm_num
  ring

theorem Phi5_tfftfffttf (g : ℤ → ℝ) :
    Phi5 g 1 0 0 1 0 0 0 1 1 0 =
      4 * g 100 + 4 * g 108 + 6 * g 136 + 6 * g 144 + 8 * g 172 + 2 * g 208 := by
  simp only [Phi5, sum_pm, val5]
  norm_num
  ring

theorem Phi5_tfftffftft (g : ℤ → ℝ) :
    Phi5 g 1 0 0 1 0 0 0 1 0 1 =
      4 * g 100 + 4 * g 108 + 6 * g 136 + 6 * g 144 + 8 * g 172 + 2 * g 208 := by
  simp only [Phi5, sum_pm, val5]
  norm_num
  ring

theorem Phi5_tfftffftff (g : ℤ → ℝ) :
    Phi5 g 1 0 0 1 0 0 0 1 0 0 =
      2 * g 82 + 4 * g 118 + 8 * g 126 + 10 * g 154 + 2 * g 162 + 4 * g 190 := by
  simp only [Phi5, sum_pm, val5]
  norm_num
  ring

theorem Phi5_tfftfffftt (g : ℤ → ℝ) :
    Phi5 g 1 0 0 1 0 0 0 0 1 1 =
      2 * g 100 + 6 * g 108 + 10 * g 136 + 2 * g 144 + 6 * g 172 + 2 * g 180 + 2 * g 208 := by
  simp only [Phi5, sum_pm, val5]
  norm_num
  ring

theorem Phi5_tfftfffftf (g : ℤ → ℝ) :
    Phi5 g 1 0 0 1 0 0 0 0 1 0 =
      2 * g 90 + 8 * g 118 + 4 * g 126 + 8 * g 154 + 4 * g 162 + 4 * g 190 := by
  simp only [Phi5, sum_pm, val5]
  norm_num
  ring

theorem Phi5_tfftffffft (g : ℤ → ℝ) :
    Phi5 g 1 0 0 1 0 0 0 0 0 1 =
      2 * g 90 + 8 * g 118 + 4 * g 126 + 8 * g 154 + 4 * g 162 + 4 * g 190 := by
  simp only [Phi5, sum_pm, val5]
  norm_num
  ring

theorem Phi5_tfftffffff (g : ℤ → ℝ) :
    Phi5 g 1 0 0 1 0 0 0 0 0 0 =
      2 * g 100 + 4 * g 108 + 12 * g 136 + 4 * g 144 + 6 * g 172 + 2 * g 180 := by
  simp only [Phi5, sum_pm, val5]
  norm_num
  ring

theorem Phi5_tffftttttt (g : ℤ → ℝ) :
    Phi5 g 1 0 0 0 1 1 1 1 1 1 =
      2 * g 54 + 2 * g 118 + 6 * g 126 + 12 * g 154 + 2 * g 162 + 6 * g 190 := by
  simp only [Phi5, sum_pm, val5]
  norm_num
  ring

theorem Phi5_tffftttttf (g : ℤ → ℝ) :
    Phi5 g 1 0 0 0 1 1 1 1 1 0 =
      2 * g 72 + 4 * g 108 + 10 * g 136 + 2 * g 144 + 8 * g 172 + 2 * g 180 + 2 * g 208 := by
  simp only [Phi5, sum_pm, val5]
  norm_num
  ring

theorem Phi5_tfffttttft (g : ℤ → ℝ) :
    Phi5 g 1 0 0 0 1 1 1 1 0 1 =
      2 * g 72 + 4 * g 108 + 10 * g 136 + 2 * g 144 + 8 * g 172 + 2 * g 180 + 2 * g 208 := by
  simp only [Phi5, sum_pm, val5]
  norm_num
  ring

theorem Phi5_tfffttttff (g : ℤ → ℝ) :
    Phi5 g 1 0 0 0 1 1 1 1 0 0 =
      4 * g 90 + 4 * g 118 + 4 * g 126 + 12 * g 154 + 4 * g 190 + 2 * g 198 := by
  simp only [Phi5, sum_pm, val5]
  norm_num
  ring

theorem Phi5_tffftttftt (g : ℤ → ℝ) :
    Phi5 g 1 0 0 0 1 1 1 0 1 1 =
      2 * g 72 + 4 * g 108 + 10 * g 136 + 2 * g 144 + 8 * g 172 + 2 * g 180 + 2 * g 208 := by
  simp only [Phi5, sum_pm, val5]
  norm_num
  ring

theorem Phi5_tffftttftf (g : ℤ → ℝ) :
    Phi5 g 1 0 0 0 1 1 1 0 1 0 =
      4 * g 90 + 4 * g 118 + 4 * g 126 + 12 * g 154 + 4 * g 190 + 2 * g 198 := by
  simp only [Phi5, sum_pm, val5]
  norm_num
  ring

theorem Phi5_tffftttfft (g : ℤ → ℝ) :
    Phi5 g 1 0 0 0 1 1 1 0 0 1 =
      4 * g 90 + 4 * g 118 + 4 * g 126 + 12 * g 154 + 4 * g 190 + 2 * g 198 := by
  simp only [Phi5, sum_pm, val5]
  norm_num
  ring

theorem Phi5_tffftttfff (g : ℤ → ℝ) :
    Phi5 g 1 0 0 0 1 1 1 0 0 0 =
      8 * g 108 + 12 * g 136 + 8 * g 172 + 2 * g 216 := by
  simp only [Phi5, sum_pm, val5]
  norm_num
  ring

theorem Phi5_tfffttfttt (g : ℤ → ℝ) :
    Phi5 g 1 0 0 0 1 1 0 1 1 1 =
      2 * g 72 + 2 * g 100 + 2 * g 108 + 6 * g 136 + 6 * g 144 + 10 * g 172 + 2 * g 208 := by
  simp only [Phi5, sum_pm, val5]
  norm_num
  ring

theorem Phi5_tfffttfttf (g : ℤ → ℝ) :
    Phi5 g 1 0 0 0 1 1 0 1 1 0 =
      4 * g 90 + 6 * g 118 + 2 * g 126 + 8 * g 154 + 4 * g 162 + 6 * g 190 := by
  simp only [Phi5, sum_pm, val5]
  norm_num
  ring

theorem Phi5_tfffttftft (g : ℤ → ℝ) :
    Phi5 g 1 0 0 0 1 1 0 1 0 1 =
      4 * g 90 + 6 * g 118 + 2 * g 126 + 8 * g 154 + 4 * g 162 + 6 * g 190 := by
  simp only [Phi5, sum_pm, val5]
  norm_num
  ring

theorem Phi5_tfffttftff (g : ℤ → ℝ) :
    Phi5 g 1 0 0 0 1 1 0 1 0 0 =
      2 * g 72 + 2 * g 100 + 2 * g 108 + 8 * g 136 + 4 * g 144 + 10 * g 172 + 2 * g 180 := by
  simp only [Phi5, sum_pm, val5]
  norm_num
  ring

theorem Phi5_tfffttfftt (g : ℤ → ℝ) :
    Phi5 g 1 0 0 0 1 1 0 0 1 1 =
      2 * g 90 + 6 * g 118 + 6 * g 126 + 10 * g 154 + 2 * g 162 + 2 * g 190 + 2 * g 226 := by
  simp only [Phi5, sum_pm, val5]
  norm_num
  ring

theorem Phi5_tfffttfftf (g : ℤ → ℝ) :
    Phi5 g 1 0 0 0 1 1 0 0 1 0 =
      2 * g 100 + 6 * g 108 + 10 * g 136 + 2 * g 144 + 6 * g 172 + 2 * g 180 + 2 * g 208 := by
  simp only [Phi5, sum_pm, val5]
  norm_num
  ring

theorem Phi5_tfffttffft (g : ℤ → ℝ) :
    Phi5 g 1 0 0 0 1 1 0 0 0 1 =
      2 * g 100 + 6 * g 108 + 10 * g 136 + 2 * g 144 + 6 * g 172 + 2 * g 180 + 2 * g 208 := by
  simp only [Phi5, sum_pm, val5]
  norm_num
  ring

theorem Phi5_tfffttffff (g : ℤ → ℝ) :
    Phi5 g 1 0 0 0 1 1 0 0 0 0 =
      2 * g 90 + 6 * g 118 + 6 * g 126 + 12 * g 154 + 2 * g 190 + 2 * g 198 := by
  simp only [Phi5, sum_pm, val5]
  norm_num
  ring

theorem Phi5_tffftftttt (g : ℤ → ℝ) :
    Phi5 g 1 0 0 0 1 0 1 1 1 1 =
      2 * g 72 + 2 * g 100 + 2 * g 108 + 6 * g 136 + 6 * g 144 + 10 * g 172 + 2 * g 208 := by
  simp only [Phi5, sum_pm, val5]
  norm_num
  ring

theorem Phi5_tffftftttf (g : ℤ → ℝ) :
    Phi5 g 1 0 0 0 1 0 1 1 1 0 =
      4 * g 90 + 6 * g 118 + 2 * g 126 + 8 * g 154 + 4 * g 162 + 6 * g 190 := by
  simp only [Phi5, sum_pm, val5]
  norm_num
  ring

theorem Phi5_tffftfttft (g : ℤ → ℝ) :
    Phi5 g 1 0 0 0 1 0 1 1 0 1 =
      2 * g 90 + 6 * g 118 + 6 * g 126 + 10 * g 154 + 2 * g 162 + 2 * g 190 + 2 * g 226 := by
  simp only [Phi5, sum_pm, val5]
  norm_num
  ring

theorem Phi5_tffftfttff (g : ℤ → ℝ) :
    Phi5 g 1 0 0 0 1 0 1 1 0 0 =
      2 * g 100 + 6 * g 108 + 10 * g 136 + 2 * g 144 + 6 * g 172 + 2 * g 180 + 2 * g 208 := by
  simp only [Phi5, sum_pm, val5]
  norm_num
  ring

theorem Phi5_tffftftftt (g : ℤ → ℝ) :
    Phi5 g 1 0 0 0 1 0 1 0 1 1 =
      4 * g 90 + 6 * g 118 + 2 * g 126 + 8 * g 154 + 4 * g 162 + 6 * g 190 := by
  simp only [Phi5, sum_pm, val5]
  norm_num
  ring

theorem Phi5_tffftftftf (g : ℤ → ℝ) :
    Phi5 g 1 0 0 0 1 0 1 0 1 0 =
      2 * g 72 + 2 * g 100 + 2 * g 108 + 8 * g 136 + 4 * g 144 + 10 * g 172 + 2 * g 180 := by
  simp only [Phi5, sum_pm, val5]
  norm_num
  ring

theorem Phi5_tffftftfft (g : ℤ → ℝ) :
    Phi5 g 1 0 0 0 1 0 1 0 0 1 =
      2 * g 100 + 6 * g 108 + 10 * g 136 + 2 * g 144 + 6 * g 172 + 2 * g 180 + 2 * g 208 := by
  simp only [Phi5, sum_pm, val5]
  norm_num
  ring

theorem Phi5_tffftftfff (g : ℤ → ℝ) :
    Phi5 g 1 0 0 0 1 0 1 0 0 0 =
      2 * g 90 + 6 * g 118 + 6 * g 126 + 12 * g 154 + 2 * g 190 + 2 * g 198 := by
  simp only [Phi5, sum_pm, val5]
  norm_num
  ring

theorem Phi5_tffftffttt (g : ℤ → ℝ) :
    Phi5 g 1 0 0 0 1 0 0 1 1 1 =
      2 * g 82 + 2 * g 90 + 2 * g 118 + 6 * g 126 + 10 * g 154 + 2 * g 162 + 6 * g 190 := by
  simp only [Phi5, sum_pm, val5]
  norm_num
  ring

theorem Phi5_tffftffttf (g : ℤ → ℝ) :
    Phi5 g 1 0 0 0 1 0 0 1 1 0 =
      2 * g 100 + 6 * g 108 + 10 * g 136 + 2 * g 144 + 6 * g 172 + 2 * g 180 + 2 * g 208 := by
  simp only [Phi5, sum_pm, val5]
  norm_num
  ring

theorem Phi5_tffftfftft (g : ℤ → ℝ) :
    Phi5 g 1 0 0 0 1 0 0 1 0 1 =
      4 * g 100 + 4 * g 108 + 6 * g 136 + 6 * g 144 + 8 * g 172 + 2 * g 208 := by
  simp only [Phi5, sum_pm, val5]
  norm_num
  ring

theorem Phi5_tffftfftff (g : ℤ → ℝ) :
    Phi5 g 1 0 0 0 1 0 0 1 0 0 =
      2 * g 90 + 8 * g 118 + 4 * g 126 + 8 * g 154 + 4 * g 162 + 4 * g 190 := by
  simp only [Phi5, sum_pm, val5]
  norm_num
  ring

theorem Phi5_tffftffftt (g : ℤ → ℝ) :
    Phi5 g 1 0 0 0 1 0 0 0 1 1 =
      4 * g 100 + 4 * g 108 + 6 * g 136 + 6 * g 144 + 8 * g 172 + 2 * g 208 := by
  simp only [Phi5, sum_pm, val5]
  norm_num
  ring

theorem Phi5_tffftffftf (g : ℤ → ℝ) :
    Phi5 g 1 0 0 0 1 0 0 0 1 0 =
      2 * g 90 + 8 * g 118 + 4 * g 126 + 8 * g 154 + 4 * g 162 + 4 * g 190 := by
  simp only [Phi5, sum_pm, val5]
  norm_num
  ring

theorem Phi5_tffftfffft (g : ℤ → ℝ) :
    Phi5 g 1 0 0 0 1 0 0 0 0 1 =
      2 * g 82 + 4 * g 118 + 8 * g 126 + 10 * g 154 + 2 * g 162 + 4 * g 190 := by
  simp only [Phi5, sum_pm, val5]
  norm_num
  ring

theorem Phi5_tffftfffff (g : ℤ → ℝ) :
    Phi5 g 1 0 0 0 1 0 0 0 0 0 =
      2 * g 100 + 4 * g 108 + 12 * g 136 + 4 * g 144 + 6 * g 172 + 2 * g 180 := by
  simp only [Phi5, sum_pm, val5]
  norm_num
  ring

theorem Phi5_tffffttttt (g : ℤ → ℝ) :
    Phi5 g 1 0 0 0 0 1 1 1 1 1 =
      2 * g 72 + 2 * g 100 + 2 * g 108 + 6 * g 136 + 6 * g 144 + 10 * g 172 + 2 * g 208 := by
  simp only [Phi5, sum_pm, val5]
  norm_num
  ring

theorem Phi5_tffffttttf (g : ℤ → ℝ) :
    Phi5 g 1 0 0 0 0 1 1 1 1 0 =
      2 * g 90 + 6 * g 118 + 6 * g 126 + 10 * g 154 + 2 * g 162 + 2 * g 190 + 2 * g 226 := by
  simp only [Phi5, sum_pm, val5]
  norm_num
  ring

theorem Phi5_tfffftttft (g : ℤ → ℝ) :
    Phi5 g 1 0 0 0 0 1 1 1 0 1 =
      4 * g 90 + 6 * g 118 + 2 * g 126 + 8 * g 154 + 4 * g 162 + 6 * g 190 := by
  simp only [Phi5, sum_pm, val5]
  norm_num
  ring

theorem Phi5_tfffftttff (g : ℤ → ℝ) :
    Phi5 g 1 0 0 0 0 1 1 1 0 0 =
      2 * g 100 + 6 * g 108 + 10 * g 136 + 2 * g 144 + 6 * g 172 + 2 * g 180 + 2 * g 208 := by
  simp only [Phi5, sum_pm, val5]
  norm_num
  ring

theorem Phi5_tffffttftt (g : ℤ → ℝ) :
    Phi5 g 1 0 0 0 0 1 1 0 1 1 =
      4 * g 90 + 6 * g 118 + 2 * g 126 + 8 * g 154 + 4 * g 162 + 6 * g 190 := by
  simp only [Phi5, sum_pm, val5]
  norm_num
  ring

theorem Phi5_tffffttftf (g : ℤ → ℝ) :
    Phi5 g 1 0 0 0 0 1 1 0 1 0 =
      2 * g 100 + 6 * g 108 + 10 * g 136 + 2 * g 144 + 6 * g 172 + 2 * g 180 + 2 * g 208 := by
  simp only [Phi5, sum_pm, val5]
  norm_num
  ring

theorem Phi5_tffffttfft (g : ℤ → ℝ) :
    Phi5 g 1 0 0 0 0 1 1 0 0 1 =
      2 * g 72 + 2 * g 100 + 2 * g 108 + 8 * g 136 + 4 * g 144 + 10 * g 172 + 2 * g 180 := by
  simp only [Phi5, sum_pm, val5]
  norm_num
  ring

theorem Phi5_tffffttfff (g : ℤ → ℝ) :
    Phi5 g 1 0 0 0 0 1 1 0 0 0 =
      2 * g 90 + 6 * g 118 + 6 * g 126 + 12 * g 154 + 2 * g 190 + 2 * g 198 := by
  simp only [Phi5, sum_pm, val5]
  norm_num
  ring

theorem Phi5_tfffftfttt (g : ℤ → ℝ) :
    Phi5 g 1 0 0 0 0 1 0 1 1 1 =
      2 * g 82 + 2 * g 90 + 2 * g 118 + 6 * g 126 + 10 * g 154 + 2 * g 162 + 6 * g 190 := by
  simp only [Phi5, sum_pm, val5]
  norm_num
  ring

theorem Phi5_tfffftfttf (g : ℤ → ℝ) :
    Phi5 g 1 0 0 0 0 1 0 1 1 0 =
      4 * g 100 + 4 * g 108 + 6 * g 136 + 6 * g 144 + 8 * g 172 + 2 * g 208 := by
  simp only [Phi5, sum_pm, val5]
  norm_num
  ring

theorem Phi5_tfffftftft (g : ℤ → ℝ) :
    Phi5 g 1 0 0 0 0 1 0 1 0 1 =
      2 * g 100 + 6 * g 108 + 10 * g 136 + 2 * g 144 + 6 * g 172 + 2 * g 180 + 2 * g 208 := by
  simp only [Phi5, sum_pm, val5]
  norm_num
  ring

theorem Phi5_tfffftftff (g : ℤ → ℝ) :
    Phi5 g 1 0 0 0 0 1 0 1 0 0 =
      2 * g 90 + 8 * g 118 + 4 * g 126 + 8 * g 154 + 4 * g 162 + 4 * g 190 := by
  simp only [Phi5, sum_pm, val5]
  norm_num
  ring

theorem Phi5_tfffftfftt (g : ℤ → ℝ) :
    Phi5 g 1 0 0 0 0 1 0 0 1 1 =
      4 * g 100 + 4 * g 108 + 6 * g 136 + 6 * g 144 + 8 * g 172 + 2 * g 208 := by
  simp only [Phi5, sum_pm, val5]
  norm_num
  ring

theorem Phi5_tfffftfftf (g : ℤ → ℝ) :
    Phi5 g 1 0 0 0 0 1 0 0 1 0 =
      2 * g 82 + 4 * g 118 + 8 * g 126 + 10 * g 154 + 2 * g 162 + 4 * g 190 := by
  simp only [Phi5, sum_pm, val5]
  norm_num
  ring

theorem Phi5_tfffftffft (g : ℤ → ℝ) :
    Phi5 g 1 0 0 0 0 1 0 0 0 1 =
      2 * g 90 + 8 * g 118 + 4 * g 126 + 8 * g 154 + 4 * g 162 + 4 * g 190 := by
  simp only [Phi5, sum_pm, val5]
  norm_num
  ring

theorem Phi5_tfffftffff (g : ℤ → ℝ) :
    Phi5 g 1 0 0 0 0 1 0 0 0 0 =
      2 * g 100 + 4 * g 108 + 12 * g 136 + 4 * g 144 + 6 * g 172 + 2 * g 180 := by
  simp only [Phi5, sum_pm, val5]
  norm_num
  ring

theorem Phi5_tffffftttt (g : ℤ → ℝ) :
    Phi5 g 1 0 0 0 0 0 1 1 1 1 =
      2 * g 82 + 2 * g 90 + 2 * g 118 + 6 * g 126 + 10 * g 154 + 2 * g 162 + 6 * g 190 := by
  simp only [Phi5, sum_pm, val5]
  norm_num
  ring

theorem Phi5_tffffftttf (g : ℤ → ℝ) :
    Phi5 g 1 0 0 0 0 0 1 1 1 0 =
      4 * g 100 + 4 * g 108 + 6 * g 136 + 6 * g 144 + 8 * g 172 + 2 * g 208 := by
  simp only [Phi5, sum_pm, val5]
  norm_num
  ring

theorem Phi5_tfffffttft (g : ℤ → ℝ) :
    Phi5 g 1 0 0 0 0 0 1 1 0 1 =
      4 * g 100 + 4 * g 108 + 6 * g 136 + 6 * g 144 + 8 * g 172 + 2 * g 208 := by
  simp only [Phi5, sum_pm, val5]
  norm_num
  ring

theorem Phi5_tfffffttff (g : ℤ → ℝ) :
    Phi5 g 1 0 0 0 0 0 1 1 0 0 =
      2 * g 82 + 4 * g 118 + 8 * g 126 + 10 * g 154 + 2 * g 162 + 4 * g 190 := by
  simp only [Phi5, sum_pm, val5]
  norm_num
  ring

theorem Phi5_tffffftftt (g : ℤ → ℝ) :
    Phi5 g 1 0 0 0 0 0 1 0 1 1 =
      2 * g 100 + 6 * g 108 + 10 * g 136 + 2 * g 144 + 6 * g 172 + 2 * g 180 + 2 * g 208 := by
  simp only [Phi5, sum_pm, val5]
  norm_num
  ring

theorem Phi5_tffffftftf (g : ℤ → ℝ) :
    Phi5 g 1 0 0 0 0 0 1 0 1 0 =
      2 * g 90 + 8 * g 118 + 4 * g 126 + 8 * g 154 + 4 * g 162 + 4 * g 190 := by
  simp only [Phi5, sum_pm, val5]
  norm_num
  ring

theorem Phi5_tffffftfft (g : ℤ → ℝ) :
    Phi5 g 1 0 0 0 0 0 1 0 0 1 =
      2 * g 90 + 8 * g 118 + 4 * g 126 + 8 * g 154 + 4 * g 162 + 4 * g 190 := by
  simp only [Phi5, sum_pm, val5]
  norm_num
  ring

theorem Phi5_tffffftfff (g : ℤ → ℝ) :
    Phi5 g 1 0 0 0 0 0 1 0 0 0 =
      2 * g 100 + 4 * g 108 + 12 * g 136 + 4 * g 144 + 6 * g 172 + 2 * g 180 := by
  simp only [Phi5, sum_pm, val5]
  norm_num
  ring

theorem Phi5_tffffffttt (g : ℤ → ℝ) :
    Phi5 g 1 0 0 0 0 0 0 1 1 1 =
      2 * g 64 + 4 * g 108 + 6 * g 136 + 6 * g 144 + 12 * g 172 := by
  simp only [Phi5, sum_pm, val5]
  norm_num
  ring

theorem Phi5_tffffffttf (g : ℤ → ℝ) :
    Phi5 g 1 0 0 0 0 0 0 1 1 0 =
      2 * g 82 + 4 * g 118 + 8 * g 126 + 10 * g 154 + 2 * g 162 + 4 * g 190 := by
  simp only [Phi5, sum_pm, val5]
  norm_num
  ring

theorem Phi5_tfffffftft (g : ℤ → ℝ) :
    Phi5 g 1 0 0 0 0 0 0 1 0 1 =
      2 * g 82 + 4 * g 118 + 8 * g 126 + 10 * g 154 + 2 * g 162 + 4 * g 190 := by
  simp only [Phi5, sum_pm, val5]
  norm_num
  ring

theorem Phi5_tfffffftff (g : ℤ → ℝ) :
    Phi5 g 1 0 0 0 0 0 0 1 0 0 =
      4 * g 100 + 2 * g 108 + 8 * g 136 + 8 * g 144 + 8 * g 172 := by
  simp only [Phi5, sum_pm, val5]
  norm_num
  ring

theorem Phi5_tffffffftt (g : ℤ → ℝ) :
    Phi5 g 1 0 0 0 0 0 0 0 1 1 =
      2 * g 82 + 4 * g 118 + 8 * g 126 + 10 * g 154 + 2 * g 162 + 4 * g 190 := by
  simp only [Phi5, sum_pm, val5]
  norm_num
  ring

theorem Phi5_tffffffftf (g : ℤ → ℝ) :
    Phi5 g 1 0 0 0 0 0 0 0 1 0 =
      4 * g 100 + 2 * g 108 + 8 * g 136 + 8 * g 144 + 8 * g 172 := by
  simp only [Phi5, sum_pm, val5]
  norm_num
  ring

theorem Phi5_tfffffffft (g : ℤ → ℝ) :
    Phi5 g 1 0 0 0 0 0 0 0 0 1 =
      4 * g 100 + 2 * g 108 + 8 * g 136 + 8 * g 144 + 8 * g 172 := by
  simp only [Phi5, sum_pm, val5]
  norm_num
  ring

theorem Phi5_tfffffffff (g : ℤ → ℝ) :
    Phi5 g 1 0 0 0 0 0 0 0 0 0 =
      8 * g 118 + 6 * g 126 + 12 * g 154 + 4 * g 162 := by
  simp only [Phi5, sum_pm, val5]
  norm_num
  ring

end Conway99LP.L5
