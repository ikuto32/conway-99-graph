import Mathlib
import ShortVector
import LPDefs
import LPSmall4a
import LPSmall5a

/-!
# Layer 5 of the signed vectors: the 30 sign patterns on each adjacency pattern (3/4)

`Phi5_x…x` (`x = t/f` for the pairs `ab, ac, ad, ae, bc, bd, be, cd, ce, de`; `t` = adjacent)
evaluates `Phi5 g x1 … x10`, the sum of `g (135 - 18 * ∑ ε_u ε_v + (∑ ε)²)` over the 30
non-constant sign vectors `ε`, at an adjacency pattern.  (Generated file.)
-/

namespace Conway99LP.L5

open Conway99LP.L4

theorem Phi5_fttttttttt (g : ℤ → ℝ) :
    Phi5 g 0 1 1 1 1 1 1 1 1 1 =
      4 * g 90 + 6 * g 126 + 12 * g 154 + 8 * g 190 := by
  simp only [Phi5, sum_pm, val5]
  norm_num
  ring

theorem Phi5_fttttttttf (g : ℤ → ℝ) :
    Phi5 g 0 1 1 1 1 1 1 1 1 0 =
      8 * g 108 + 8 * g 136 + 2 * g 144 + 8 * g 172 + 4 * g 208 := by
  simp only [Phi5, sum_pm, val5]
  norm_num
  ring

theorem Phi5_ftttttttft (g : ℤ → ℝ) :
    Phi5 g 0 1 1 1 1 1 1 1 0 1 =
      8 * g 108 + 8 * g 136 + 2 * g 144 + 8 * g 172 + 4 * g 208 := by
  simp only [Phi5, sum_pm, val5]
  norm_num
  ring

theorem Phi5_ftttttttff (g : ℤ → ℝ) :
    Phi5 g 0 1 1 1 1 1 1 1 0 0 =
      2 * g 90 + 4 * g 118 + 8 * g 126 + 10 * g 154 + 4 * g 190 + 2 * g 226 := by
  simp only [Phi5, sum_pm, val5]
  norm_num
  ring

theorem Phi5_fttttttftt (g : ℤ → ℝ) :
    Phi5 g 0 1 1 1 1 1 1 0 1 1 =
      8 * g 108 + 8 * g 136 + 2 * g 144 + 8 * g 172 + 4 * g 208 := by
  simp only [Phi5, sum_pm, val5]
  norm_num
  ring

theorem Phi5_fttttttftf (g : ℤ → ℝ) :
    Phi5 g 0 1 1 1 1 1 1 0 1 0 =
      2 * g 90 + 4 * g 118 + 8 * g 126 + 10 * g 154 + 4 * g 190 + 2 * g 226 := by
  simp only [Phi5, sum_pm, val5]
  norm_num
  ring

theorem Phi5_fttttttfft (g : ℤ → ℝ) :
    Phi5 g 0 1 1 1 1 1 1 0 0 1 =
      2 * g 90 + 4 * g 118 + 8 * g 126 + 10 * g 154 + 4 * g 190 + 2 * g 226 := by
  simp only [Phi5, sum_pm, val5]
  norm_num
  ring

theorem Phi5_fttttttfff (g : ℤ → ℝ) :
    Phi5 g 0 1 1 1 1 1 1 0 0 0 =
      6 * g 108 + 12 * g 136 + 4 * g 144 + 6 * g 172 + 2 * g 244 := by
  simp only [Phi5, sum_pm, val5]
  norm_num
  ring

theorem Phi5_ftttttfttt (g : ℤ → ℝ) :
    Phi5 g 0 1 1 1 1 1 0 1 1 1 =
      2 * g 72 + 4 * g 108 + 6 * g 136 + 4 * g 144 + 12 * g 172 + 2 * g 208 := by
  simp only [Phi5, sum_pm, val5]
  norm_num
  ring

theorem Phi5_ftttttfttf (g : ℤ → ℝ) :
    Phi5 g 0 1 1 1 1 1 0 1 1 0 =
      4 * g 90 + 4 * g 118 + 4 * g 126 + 8 * g 154 + 2 * g 162 + 8 * g 190 := by
  simp only [Phi5, sum_pm, val5]
  norm_num
  ring

theorem Phi5_ftttttftft (g : ℤ → ℝ) :
    Phi5 g 0 1 1 1 1 1 0 1 0 1 =
      4 * g 90 + 4 * g 118 + 4 * g 126 + 8 * g 154 + 2 * g 162 + 8 * g 190 := by
  simp only [Phi5, sum_pm, val5]
  norm_num
  ring

theorem Phi5_ftttttftff (g : ℤ → ℝ) :
    Phi5 g 0 1 1 1 1 1 0 1 0 0 =
      2 * g 72 + 2 * g 100 + 2 * g 108 + 6 * g 136 + 6 * g 144 + 10 * g 172 + 2 * g 208 := by
  simp only [Phi5, sum_pm, val5]
  norm_num
  ring

theorem Phi5_ftttttfftt (g : ℤ → ℝ) :
    Phi5 g 0 1 1 1 1 1 0 0 1 1 =
      2 * g 90 + 4 * g 118 + 8 * g 126 + 10 * g 154 + 4 * g 190 + 2 * g 226 := by
  simp only [Phi5, sum_pm, val5]
  norm_num
  ring

theorem Phi5_ftttttfftf (g : ℤ → ℝ) :
    Phi5 g 0 1 1 1 1 1 0 0 1 0 =
      2 * g 100 + 6 * g 108 + 8 * g 136 + 4 * g 144 + 6 * g 172 + 4 * g 208 := by
  simp only [Phi5, sum_pm, val5]
  norm_num
  ring

theorem Phi5_ftttttffft (g : ℤ → ℝ) :
    Phi5 g 0 1 1 1 1 1 0 0 0 1 =
      2 * g 100 + 6 * g 108 + 8 * g 136 + 4 * g 144 + 6 * g 172 + 4 * g 208 := by
  simp only [Phi5, sum_pm, val5]
  norm_num
  ring

theorem Phi5_ftttttffff (g : ℤ → ℝ) :
    Phi5 g 0 1 1 1 1 1 0 0 0 0 =
      2 * g 90 + 6 * g 118 + 6 * g 126 + 10 * g 154 + 2 * g 162 + 2 * g 190 + 2 * g 226 := by
  simp only [Phi5, sum_pm, val5]
  norm_num
  ring

theorem Phi5_fttttftttt (g : ℤ → ℝ) :
    Phi5 g 0 1 1 1 1 0 1 1 1 1 =
      2 * g 72 + 4 * g 108 + 6 * g 136 + 4 * g 144 + 12 * g 172 + 2 * g 208 := by
  simp only [Phi5, sum_pm, val5]
  norm_num
  ring

theorem Phi5_fttttftttf (g : ℤ → ℝ) :
    Phi5 g 0 1 1 1 1 0 1 1 1 0 =
      4 * g 90 + 4 * g 118 + 4 * g 126 + 8 * g 154 + 2 * g 162 + 8 * g 190 := by
  simp only [Phi5, sum_pm, val5]
  norm_num
  ring

theorem Phi5_fttttfttft (g : ℤ → ℝ) :
    Phi5 g 0 1 1 1 1 0 1 1 0 1 =
      2 * g 90 + 4 * g 118 + 8 * g 126 + 10 * g 154 + 4 * g 190 + 2 * g 226 := by
  simp only [Phi5, sum_pm, val5]
  norm_num
  ring

theorem Phi5_fttttfttff (g : ℤ → ℝ) :
    Phi5 g 0 1 1 1 1 0 1 1 0 0 =
      2 * g 100 + 6 * g 108 + 8 * g 136 + 4 * g 144 + 6 * g 172 + 4 * g 208 := by
  simp only [Phi5, sum_pm, val5]
  norm_num
  ring

theorem Phi5_fttttftftt (g : ℤ → ℝ) :
    Phi5 g 0 1 1 1 1 0 1 0 1 1 =
      4 * g 90 + 4 * g 118 + 4 * g 126 + 8 * g 154 + 2 * g 162 + 8 * g 190 := by
  simp only [Phi5, sum_pm, val5]
  norm_num
  ring

theorem Phi5_fttttftftf (g : ℤ → ℝ) :
    Phi5 g 0 1 1 1 1 0 1 0 1 0 =
      2 * g 72 + 2 * g 100 + 2 * g 108 + 6 * g 136 + 6 * g 144 + 10 * g 172 + 2 * g 208 := by
  simp only [Phi5, sum_pm, val5]
  norm_num
  ring

theorem Phi5_fttttftfft (g : ℤ → ℝ) :
    Phi5 g 0 1 1 1 1 0 1 0 0 1 =
      2 * g 100 + 6 * g 108 + 8 * g 136 + 4 * g 144 + 6 * g 172 + 4 * g 208 := by
  simp only [Phi5, sum_pm, val5]
  norm_num
  ring

theorem Phi5_fttttftfff (g : ℤ → ℝ) :
    Phi5 g 0 1 1 1 1 0 1 0 0 0 =
      2 * g 90 + 6 * g 118 + 6 * g 126 + 10 * g 154 + 2 * g 162 + 2 * g 190 + 2 * g 226 := by
  simp only [Phi5, sum_pm, val5]
  norm_num
  ring

theorem Phi5_fttttffttt (g : ℤ → ℝ) :
    Phi5 g 0 1 1 1 1 0 0 1 1 1 =
      2 * g 54 + 2 * g 118 + 6 * g 126 + 12 * g 154 + 2 * g 162 + 6 * g 190 := by
  simp only [Phi5, sum_pm, val5]
  norm_num
  ring

theorem Phi5_fttttffttf (g : ℤ → ℝ) :
    Phi5 g 0 1 1 1 1 0 0 1 1 0 =
      2 * g 72 + 4 * g 108 + 10 * g 136 + 2 * g 144 + 8 * g 172 + 2 * g 180 + 2 * g 208 := by
  simp only [Phi5, sum_pm, val5]
  norm_num
  ring

theorem Phi5_fttttfftft (g : ℤ → ℝ) :
    Phi5 g 0 1 1 1 1 0 0 1 0 1 =
      2 * g 72 + 2 * g 100 + 2 * g 108 + 6 * g 136 + 6 * g 144 + 10 * g 172 + 2 * g 208 := by
  simp only [Phi5, sum_pm, val5]
  norm_num
  ring

theorem Phi5_fttttfftff (g : ℤ → ℝ) :
    Phi5 g 0 1 1 1 1 0 0 1 0 0 =
      4 * g 90 + 6 * g 118 + 2 * g 126 + 8 * g 154 + 4 * g 162 + 6 * g 190 := by
  simp only [Phi5, sum_pm, val5]
  norm_num
  ring

theorem Phi5_fttttffftt (g : ℤ → ℝ) :
    Phi5 g 0 1 1 1 1 0 0 0 1 1 =
      2 * g 72 + 2 * g 100 + 2 * g 108 + 6 * g 136 + 6 * g 144 + 10 * g 172 + 2 * g 208 := by
  simp only [Phi5, sum_pm, val5]
  norm_num
  ring

theorem Phi5_fttttffftf (g : ℤ → ℝ) :
    Phi5 g 0 1 1 1 1 0 0 0 1 0 =
      4 * g 90 + 6 * g 118 + 2 * g 126 + 8 * g 154 + 4 * g 162 + 6 * g 190 := by
  simp only [Phi5, sum_pm, val5]
  norm_num
  ring

theorem Phi5_fttttfffft (g : ℤ → ℝ) :
    Phi5 g 0 1 1 1 1 0 0 0 0 1 =
      2 * g 82 + 2 * g 90 + 2 * g 118 + 6 * g 126 + 10 * g 154 + 2 * g 162 + 6 * g 190 := by
  simp only [Phi5, sum_pm, val5]
  norm_num
  ring

theorem Phi5_fttttfffff (g : ℤ → ℝ) :
    Phi5 g 0 1 1 1 1 0 0 0 0 0 =
      2 * g 100 + 6 * g 108 + 10 * g 136 + 2 * g 144 + 6 * g 172 + 2 * g 180 + 2 * g 208 := by
  simp only [Phi5, sum_pm, val5]
  norm_num
  ring

theorem Phi5_ftttfttttt (g : ℤ → ℝ) :
    Phi5 g 0 1 1 1 0 1 1 1 1 1 =
      2 * g 72 + 4 * g 108 + 6 * g 136 + 4 * g 144 + 12 * g 172 + 2 * g 208 := by
  simp only [Phi5, sum_pm, val5]
  norm_num
  ring

theorem Phi5_ftttfttttf (g : ℤ → ℝ) :
    Phi5 g 0 1 1 1 0 1 1 1 1 0 =
      2 * g 90 + 4 * g 118 + 8 * g 126 + 10 * g 154 + 4 * g 190 + 2 * g 226 := by
  simp only [Phi5, sum_pm, val5]
  norm_num
  ring

theorem Phi5_ftttftttft (g : ℤ → ℝ) :
    Phi5 g 0 1 1 1 0 1 1 1 0 1 =
      4 * g 90 + 4 * g 118 + 4 * g 126 + 8 * g 154 + 2 * g 162 + 8 * g 190 := by
  simp only [Phi5, sum_pm, val5]
  norm_num
  ring

theorem Phi5_ftttftttff (g : ℤ → ℝ) :
    Phi5 g 0 1 1 1 0 1 1 1 0 0 =
      2 * g 100 + 6 * g 108 + 8 * g 136 + 4 * g 144 + 6 * g 172 + 4 * g 208 := by
  simp only [Phi5, sum_pm, val5]
  norm_num
  ring

theorem Phi5_ftttfttftt (g : ℤ → ℝ) :
    Phi5 g 0 1 1 1 0 1 1 0 1 1 =
      4 * g 90 + 4 * g 118 + 4 * g 126 + 8 * g 154 + 2 * g 162 + 8 * g 190 := by
  simp only [Phi5, sum_pm, val5]
  norm_num
  ring

theorem Phi5_ftttfttftf (g : ℤ → ℝ) :
    Phi5 g 0 1 1 1 0 1 1 0 1 0 =
      2 * g 100 + 6 * g 108 + 8 * g 136 + 4 * g 144 + 6 * g 172 + 4 * g 208 := by
  simp only [Phi5, sum_pm, val5]
  norm_num
  ring

theorem Phi5_ftttfttfft (g : ℤ → ℝ) :
    Phi5 g 0 1 1 1 0 1 1 0 0 1 =
      2 * g 72 + 2 * g 100 + 2 * g 108 + 6 * g 136 + 6 * g 144 + 10 * g 172 + 2 * g 208 := by
  simp only [Phi5, sum_pm, val5]
  norm_num
  ring

theorem Phi5_ftttfttfff (g : ℤ → ℝ) :
    Phi5 g 0 1 1 1 0 1 1 0 0 0 =
      2 * g 90 + 6 * g 118 + 6 * g 126 + 10 * g 154 + 2 * g 162 + 2 * g 190 + 2 * g 226 := by
  simp only [Phi5, sum_pm, val5]
  norm_num
  ring

theorem Phi5_ftttftfttt (g : ℤ → ℝ) :
    Phi5 g 0 1 1 1 0 1 0 1 1 1 =
      2 * g 54 + 2 * g 118 + 6 * g 126 + 12 * g 154 + 2 * g 162 + 6 * g 190 := by
  simp only [Phi5, sum_pm, val5]
  norm_num
  ring

theorem Phi5_ftttftfttf (g : ℤ → ℝ) :
    Phi5 g 0 1 1 1 0 1 0 1 1 0 =
      2 * g 72 + 2 * g 100 + 2 * g 108 + 6 * g 136 + 6 * g 144 + 10 * g 172 + 2 * g 208 := by
  simp only [Phi5, sum_pm, val5]
  norm_num
  ring

theorem Phi5_ftttftftft (g : ℤ → ℝ) :
    Phi5 g 0 1 1 1 0 1 0 1 0 1 =
      2 * g 72 + 4 * g 108 + 10 * g 136 + 2 * g 144 + 8 * g 172 + 2 * g 180 + 2 * g 208 := by
  simp only [Phi5, sum_pm, val5]
  norm_num
  ring

theorem Phi5_ftttftftff (g : ℤ → ℝ) :
    Phi5 g 0 1 1 1 0 1 0 1 0 0 =
      4 * g 90 + 6 * g 118 + 2 * g 126 + 8 * g 154 + 4 * g 162 + 6 * g 190 := by
  simp only [Phi5, sum_pm, val5]
  norm_num
  ring

theorem Phi5_ftttftfftt (g : ℤ → ℝ) :
    Phi5 g 0 1 1 1 0 1 0 0 1 1 =
      2 * g 72 + 2 * g 100 + 2 * g 108 + 6 * g 136 + 6 * g 144 + 10 * g 172 + 2 * g 208 := by
  simp only [Phi5, sum_pm, val5]
  norm_num
  ring

theorem Phi5_ftttftfftf (g : ℤ → ℝ) :
    Phi5 g 0 1 1 1 0 1 0 0 1 0 =
      2 * g 82 + 2 * g 90 + 2 * g 118 + 6 * g 126 + 10 * g 154 + 2 * g 162 + 6 * g 190 := by
  simp only [Phi5, sum_pm, val5]
  norm_num
  ring

theorem Phi5_ftttftffft (g : ℤ → ℝ) :
    Phi5 g 0 1 1 1 0 1 0 0 0 1 =
      4 * g 90 + 6 * g 118 + 2 * g 126 + 8 * g 154 + 4 * g 162 + 6 * g 190 := by
  simp only [Phi5, sum_pm, val5]
  norm_num
  ring

theorem Phi5_ftttftffff (g : ℤ → ℝ) :
    Phi5 g 0 1 1 1 0 1 0 0 0 0 =
      2 * g 100 + 6 * g 108 + 10 * g 136 + 2 * g 144 + 6 * g 172 + 2 * g 180 + 2 * g 208 := by
  simp only [Phi5, sum_pm, val5]
  norm_num
  ring

theorem Phi5_ftttfftttt (g : ℤ → ℝ) :
    Phi5 g 0 1 1 1 0 0 1 1 1 1 =
      2 * g 54 + 2 * g 118 + 6 * g 126 + 12 * g 154 + 2 * g 162 + 6 * g 190 := by
  simp only [Phi5, sum_pm, val5]
  norm_num
  ring

theorem Phi5_ftttfftttf (g : ℤ → ℝ) :
    Phi5 g 0 1 1 1 0 0 1 1 1 0 =
      2 * g 72 + 2 * g 100 + 2 * g 108 + 6 * g 136 + 6 * g 144 + 10 * g 172 + 2 * g 208 := by
  simp only [Phi5, sum_pm, val5]
  norm_num
  ring

theorem Phi5_ftttffttft (g : ℤ → ℝ) :
    Phi5 g 0 1 1 1 0 0 1 1 0 1 =
      2 * g 72 + 2 * g 100 + 2 * g 108 + 6 * g 136 + 6 * g 144 + 10 * g 172 + 2 * g 208 := by
  simp only [Phi5, sum_pm, val5]
  norm_num
  ring

theorem Phi5_ftttffttff (g : ℤ → ℝ) :
    Phi5 g 0 1 1 1 0 0 1 1 0 0 =
      2 * g 82 + 2 * g 90 + 2 * g 118 + 6 * g 126 + 10 * g 154 + 2 * g 162 + 6 * g 190 := by
  simp only [Phi5, sum_pm, val5]
  norm_num
  ring

theorem Phi5_ftttfftftt (g : ℤ → ℝ) :
    Phi5 g 0 1 1 1 0 0 1 0 1 1 =
      2 * g 72 + 4 * g 108 + 10 * g 136 + 2 * g 144 + 8 * g 172 + 2 * g 180 + 2 * g 208 := by
  simp only [Phi5, sum_pm, val5]
  norm_num
  ring

theorem Phi5_ftttfftftf (g : ℤ → ℝ) :
    Phi5 g 0 1 1 1 0 0 1 0 1 0 =
      4 * g 90 + 6 * g 118 + 2 * g 126 + 8 * g 154 + 4 * g 162 + 6 * g 190 := by
  simp only [Phi5, sum_pm, val5]
  norm_num
  ring

theorem Phi5_ftttfftfft (g : ℤ → ℝ) :
    Phi5 g 0 1 1 1 0 0 1 0 0 1 =
      4 * g 90 + 6 * g 118 + 2 * g 126 + 8 * g 154 + 4 * g 162 + 6 * g 190 := by
  simp only [Phi5, sum_pm, val5]
  norm_num
  ring

theorem Phi5_ftttfftfff (g : ℤ → ℝ) :
    Phi5 g 0 1 1 1 0 0 1 0 0 0 =
      2 * g 100 + 6 * g 108 + 10 * g 136 + 2 * g 144 + 6 * g 172 + 2 * g 180 + 2 * g 208 := by
  simp only [Phi5, sum_pm, val5]
  norm_num
  ring

theorem Phi5_ftttfffttt (g : ℤ → ℝ) :
    Phi5 g 0 1 1 1 0 0 0 1 1 1 =
      2 * g 36 + 8 * g 136 + 8 * g 144 + 12 * g 172 := by
  simp only [Phi5, sum_pm, val5]
  norm_num
  ring

theorem Phi5_ftttfffttf (g : ℤ → ℝ) :
    Phi5 g 0 1 1 1 0 0 0 1 1 0 =
      2 * g 54 + 4 * g 118 + 4 * g 126 + 12 * g 154 + 4 * g 162 + 4 * g 190 := by
  simp only [Phi5, sum_pm, val5]
  norm_num
  ring

theorem Phi5_ftttffftft (g : ℤ → ℝ) :
    Phi5 g 0 1 1 1 0 0 0 1 0 1 =
      2 * g 54 + 4 * g 118 + 4 * g 126 + 12 * g 154 + 4 * g 162 + 4 * g 190 := by
  simp only [Phi5, sum_pm, val5]
  norm_num
  ring

theorem Phi5_ftttffftff (g : ℤ → ℝ) :
    Phi5 g 0 1 1 1 0 0 0 1 0 0 =
      2 * g 72 + 2 * g 100 + 2 * g 108 + 8 * g 136 + 4 * g 144 + 10 * g 172 + 2 * g 180 := by
  simp only [Phi5, sum_pm, val5]
  norm_num
  ring

theorem Phi5_ftttfffftt (g : ℤ → ℝ) :
    Phi5 g 0 1 1 1 0 0 0 0 1 1 =
      2 * g 54 + 4 * g 118 + 4 * g 126 + 12 * g 154 + 4 * g 162 + 4 * g 190 := by
  simp only [Phi5, sum_pm, val5]
  norm_num
  ring

theorem Phi5_ftttfffftf (g : ℤ → ℝ) :
    Phi5 g 0 1 1 1 0 0 0 0 1 0 =
      2 * g 72 + 2 * g 100 + 2 * g 108 + 8 * g 136 + 4 * g 144 + 10 * g 172 + 2 * g 180 := by
  simp only [Phi5, sum_pm, val5]
  norm_num
  ring

theorem Phi5_ftttffffft (g : ℤ → ℝ) :
    Phi5 g 0 1 1 1 0 0 0 0 0 1 =
      2 * g 72 + 2 * g 100 + 2 * g 108 + 8 * g 136 + 4 * g 144 + 10 * g 172 + 2 * g 180 := by
  simp only [Phi5, sum_pm, val5]
  norm_num
  ring

theorem Phi5_ftttffffff (g : ℤ → ℝ) :
    Phi5 g 0 1 1 1 0 0 0 0 0 0 =
      2 * g 90 + 6 * g 118 + 6 * g 126 + 12 * g 154 + 2 * g 190 + 2 * g 198 := by
  simp only [Phi5, sum_pm, val5]
  norm_num
  ring

theorem Phi5_fttftttttt (g : ℤ → ℝ) :
    Phi5 g 0 1 1 0 1 1 1 1 1 1 =
      2 * g 72 + 4 * g 108 + 6 * g 136 + 4 * g 144 + 12 * g 172 + 2 * g 208 := by
  simp only [Phi5, sum_pm, val5]
  norm_num
  ring

theorem Phi5_fttftttttf (g : ℤ → ℝ) :
    Phi5 g 0 1 1 0 1 1 1 1 1 0 =
      4 * g 90 + 4 * g 118 + 4 * g 126 + 8 * g 154 + 2 * g 162 + 8 * g 190 := by
  simp only [Phi5, sum_pm, val5]
  norm_num
  ring

theorem Phi5_fttfttttft (g : ℤ → ℝ) :
    Phi5 g 0 1 1 0 1 1 1 1 0 1 =
      4 * g 90 + 4 * g 118 + 4 * g 126 + 8 * g 154 + 2 * g 162 + 8 * g 190 := by
  simp only [Phi5, sum_pm, val5]
  norm_num
  ring

theorem Phi5_fttfttttff (g : ℤ → ℝ) :
    Phi5 g 0 1 1 0 1 1 1 1 0 0 =
      2 * g 72 + 2 * g 100 + 2 * g 108 + 6 * g 136 + 6 * g 144 + 10 * g 172 + 2 * g 208 := by
  simp only [Phi5, sum_pm, val5]
  norm_num
  ring

theorem Phi5_fttftttftt (g : ℤ → ℝ) :
    Phi5 g 0 1 1 0 1 1 1 0 1 1 =
      2 * g 90 + 4 * g 118 + 8 * g 126 + 10 * g 154 + 4 * g 190 + 2 * g 226 := by
  simp only [Phi5, sum_pm, val5]
  norm_num
  ring

theorem Phi5_fttftttftf (g : ℤ → ℝ) :
    Phi5 g 0 1 1 0 1 1 1 0 1 0 =
      2 * g 100 + 6 * g 108 + 8 * g 136 + 4 * g 144 + 6 * g 172 + 4 * g 208 := by
  simp only [Phi5, sum_pm, val5]
  norm_num
  ring

theorem Phi5_fttftttfft (g : ℤ → ℝ) :
    Phi5 g 0 1 1 0 1 1 1 0 0 1 =
      2 * g 100 + 6 * g 108 + 8 * g 136 + 4 * g 144 + 6 * g 172 + 4 * g 208 := by
  simp only [Phi5, sum_pm, val5]
  norm_num
  ring

theorem Phi5_fttftttfff (g : ℤ → ℝ) :
    Phi5 g 0 1 1 0 1 1 1 0 0 0 =
      2 * g 90 + 6 * g 118 + 6 * g 126 + 10 * g 154 + 2 * g 162 + 2 * g 190 + 2 * g 226 := by
  simp only [Phi5, sum_pm, val5]
  norm_num
  ring

theorem Phi5_fttfttfttt (g : ℤ → ℝ) :
    Phi5 g 0 1 1 0 1 1 0 1 1 1 =
      6 * g 90 + 18 * g 154 + 4 * g 162 + 2 * g 226 := by
  simp only [Phi5, sum_pm, val5]
  norm_num
  ring

theorem Phi5_fttfttfttf (g : ℤ → ℝ) :
    Phi5 g 0 1 1 0 1 1 0 1 1 0 =
      2 * g 72 + 4 * g 108 + 10 * g 136 + 2 * g 144 + 8 * g 172 + 2 * g 180 + 2 * g 208 := by
  simp only [Phi5, sum_pm, val5]
  norm_num
  ring

theorem Phi5_fttfttftft (g : ℤ → ℝ) :
    Phi5 g 0 1 1 0 1 1 0 1 0 1 =
      2 * g 72 + 4 * g 108 + 10 * g 136 + 2 * g 144 + 8 * g 172 + 2 * g 180 + 2 * g 208 := by
  simp only [Phi5, sum_pm, val5]
  norm_num
  ring

theorem Phi5_fttfttftff (g : ℤ → ℝ) :
    Phi5 g 0 1 1 0 1 1 0 1 0 0 =
      2 * g 54 + 4 * g 118 + 4 * g 126 + 12 * g 154 + 4 * g 162 + 4 * g 190 := by
  simp only [Phi5, sum_pm, val5]
  norm_num
  ring

theorem Phi5_fttfttfftt (g : ℤ → ℝ) :
    Phi5 g 0 1 1 0 1 1 0 0 1 1 =
      6 * g 108 + 12 * g 136 + 4 * g 144 + 6 * g 172 + 2 * g 244 := by
  simp only [Phi5, sum_pm, val5]
  norm_num
  ring

theorem Phi5_fttfttfftf (g : ℤ → ℝ) :
    Phi5 g 0 1 1 0 1 1 0 0 1 0 =
      2 * g 90 + 6 * g 118 + 6 * g 126 + 10 * g 154 + 2 * g 162 + 2 * g 190 + 2 * g 226 := by
  simp only [Phi5, sum_pm, val5]
  norm_num
  ring

theorem Phi5_fttfttffft (g : ℤ → ℝ) :
    Phi5 g 0 1 1 0 1 1 0 0 0 1 =
      2 * g 90 + 6 * g 118 + 6 * g 126 + 10 * g 154 + 2 * g 162 + 2 * g 190 + 2 * g 226 := by
  simp only [Phi5, sum_pm, val5]
  norm_num
  ring

theorem Phi5_fttfttffff (g : ℤ → ℝ) :
    Phi5 g 0 1 1 0 1 1 0 0 0 0 =
      2 * g 72 + 16 * g 136 + 8 * g 144 + 4 * g 208 := by
  simp only [Phi5, sum_pm, val5]
  norm_num
  ring

theorem Phi5_fttftftttt (g : ℤ → ℝ) :
    Phi5 g 0 1 1 0 1 0 1 1 1 1 =
      4 * g 90 + 4 * g 118 + 4 * g 126 + 8 * g 154 + 2 * g 162 + 8 * g 190 := by
  simp only [Phi5, sum_pm, val5]
  norm_num
  ring

theorem Phi5_fttftftttf (g : ℤ → ℝ) :
    Phi5 g 0 1 1 0 1 0 1 1 1 0 =
      4 * g 100 + 8 * g 108 + 16 * g 172 + 2 * g 180 := by
  simp only [Phi5, sum_pm, val5]
  norm_num
  ring

theorem Phi5_fttftfttft (g : ℤ → ℝ) :
    Phi5 g 0 1 1 0 1 0 1 1 0 1 =
      2 * g 100 + 6 * g 108 + 8 * g 136 + 4 * g 144 + 6 * g 172 + 4 * g 208 := by
  simp only [Phi5, sum_pm, val5]
  norm_num
  ring

theorem Phi5_fttftfttff (g : ℤ → ℝ) :
    Phi5 g 0 1 1 0 1 0 1 1 0 0 =
      2 * g 82 + 2 * g 90 + 2 * g 118 + 6 * g 126 + 10 * g 154 + 2 * g 162 + 6 * g 190 := by
  simp only [Phi5, sum_pm, val5]
  norm_num
  ring

theorem Phi5_fttftftftt (g : ℤ → ℝ) :
    Phi5 g 0 1 1 0 1 0 1 0 1 1 =
      2 * g 100 + 6 * g 108 + 8 * g 136 + 4 * g 144 + 6 * g 172 + 4 * g 208 := by
  simp only [Phi5, sum_pm, val5]
  norm_num
  ring

theorem Phi5_fttftftftf (g : ℤ → ℝ) :
    Phi5 g 0 1 1 0 1 0 1 0 1 0 =
      2 * g 82 + 2 * g 90 + 2 * g 118 + 6 * g 126 + 10 * g 154 + 2 * g 162 + 6 * g 190 := by
  simp only [Phi5, sum_pm, val5]
  norm_num
  ring

theorem Phi5_fttftftfft (g : ℤ → ℝ) :
    Phi5 g 0 1 1 0 1 0 1 0 0 1 =
      10 * g 118 + 10 * g 126 + 10 * g 190 := by
  simp only [Phi5, sum_pm, val5]
  norm_num
  ring

theorem Phi5_fttftftfff (g : ℤ → ℝ) :
    Phi5 g 0 1 1 0 1 0 1 0 0 0 =
      4 * g 100 + 4 * g 108 + 6 * g 136 + 6 * g 144 + 8 * g 172 + 2 * g 208 := by
  simp only [Phi5, sum_pm, val5]
  norm_num
  ring

theorem Phi5_fttftffttt (g : ℤ → ℝ) :
    Phi5 g 0 1 1 0 1 0 0 1 1 1 =
      2 * g 72 + 4 * g 108 + 10 * g 136 + 2 * g 144 + 8 * g 172 + 2 * g 180 + 2 * g 208 := by
  simp only [Phi5, sum_pm, val5]
  norm_num
  ring

theorem Phi5_fttftffttf (g : ℤ → ℝ) :
    Phi5 g 0 1 1 0 1 0 0 1 1 0 =
      4 * g 90 + 4 * g 118 + 4 * g 126 + 12 * g 154 + 4 * g 190 + 2 * g 198 := by
  simp only [Phi5, sum_pm, val5]
  norm_num
  ring

theorem Phi5_fttftfftft (g : ℤ → ℝ) :
    Phi5 g 0 1 1 0 1 0 0 1 0 1 =
      4 * g 90 + 6 * g 118 + 2 * g 126 + 8 * g 154 + 4 * g 162 + 6 * g 190 := by
  simp only [Phi5, sum_pm, val5]
  norm_num
  ring

theorem Phi5_fttftfftff (g : ℤ → ℝ) :
    Phi5 g 0 1 1 0 1 0 0 1 0 0 =
      2 * g 72 + 2 * g 100 + 2 * g 108 + 8 * g 136 + 4 * g 144 + 10 * g 172 + 2 * g 180 := by
  simp only [Phi5, sum_pm, val5]
  norm_num
  ring

theorem Phi5_fttftffftt (g : ℤ → ℝ) :
    Phi5 g 0 1 1 0 1 0 0 0 1 1 =
      2 * g 90 + 6 * g 118 + 6 * g 126 + 10 * g 154 + 2 * g 162 + 2 * g 190 + 2 * g 226 := by
  simp only [Phi5, sum_pm, val5]
  norm_num
  ring

theorem Phi5_fttftffftf (g : ℤ → ℝ) :
    Phi5 g 0 1 1 0 1 0 0 0 1 0 =
      2 * g 100 + 6 * g 108 + 10 * g 136 + 2 * g 144 + 6 * g 172 + 2 * g 180 + 2 * g 208 := by
  simp only [Phi5, sum_pm, val5]
  norm_num
  ring

theorem Phi5_fttftfffft (g : ℤ → ℝ) :
    Phi5 g 0 1 1 0 1 0 0 0 0 1 =
      4 * g 100 + 4 * g 108 + 6 * g 136 + 6 * g 144 + 8 * g 172 + 2 * g 208 := by
  simp only [Phi5, sum_pm, val5]
  norm_num
  ring

theorem Phi5_fttftfffff (g : ℤ → ℝ) :
    Phi5 g 0 1 1 0 1 0 0 0 0 0 =
      2 * g 90 + 8 * g 118 + 4 * g 126 + 8 * g 154 + 4 * g 162 + 4 * g 190 := by
  simp only [Phi5, sum_pm, val5]
  norm_num
  ring

theorem Phi5_fttffttttt (g : ℤ → ℝ) :
    Phi5 g 0 1 1 0 0 1 1 1 1 1 =
      4 * g 90 + 4 * g 118 + 4 * g 126 + 8 * g 154 + 2 * g 162 + 8 * g 190 := by
  simp only [Phi5, sum_pm, val5]
  norm_num
  ring

theorem Phi5_fttffttttf (g : ℤ → ℝ) :
    Phi5 g 0 1 1 0 0 1 1 1 1 0 =
      2 * g 100 + 6 * g 108 + 8 * g 136 + 4 * g 144 + 6 * g 172 + 4 * g 208 := by
  simp only [Phi5, sum_pm, val5]
  norm_num
  ring

theorem Phi5_fttfftttft (g : ℤ → ℝ) :
    Phi5 g 0 1 1 0 0 1 1 1 0 1 =
      4 * g 100 + 8 * g 108 + 16 * g 172 + 2 * g 180 := by
  simp only [Phi5, sum_pm, val5]
  norm_num
  ring

theorem Phi5_fttfftttff (g : ℤ → ℝ) :
    Phi5 g 0 1 1 0 0 1 1 1 0 0 =
      2 * g 82 + 2 * g 90 + 2 * g 118 + 6 * g 126 + 10 * g 154 + 2 * g 162 + 6 * g 190 := by
  simp only [Phi5, sum_pm, val5]
  norm_num
  ring

theorem Phi5_fttffttftt (g : ℤ → ℝ) :
    Phi5 g 0 1 1 0 0 1 1 0 1 1 =
      2 * g 100 + 6 * g 108 + 8 * g 136 + 4 * g 144 + 6 * g 172 + 4 * g 208 := by
  simp only [Phi5, sum_pm, val5]
  norm_num
  ring

theorem Phi5_fttffttftf (g : ℤ → ℝ) :
    Phi5 g 0 1 1 0 0 1 1 0 1 0 =
      10 * g 118 + 10 * g 126 + 10 * g 190 := by
  simp only [Phi5, sum_pm, val5]
  norm_num
  ring

theorem Phi5_fttffttfft (g : ℤ → ℝ) :
    Phi5 g 0 1 1 0 0 1 1 0 0 1 =
      2 * g 82 + 2 * g 90 + 2 * g 118 + 6 * g 126 + 10 * g 154 + 2 * g 162 + 6 * g 190 := by
  simp only [Phi5, sum_pm, val5]
  norm_num
  ring

theorem Phi5_fttffttfff (g : ℤ → ℝ) :
    Phi5 g 0 1 1 0 0 1 1 0 0 0 =
      4 * g 100 + 4 * g 108 + 6 * g 136 + 6 * g 144 + 8 * g 172 + 2 * g 208 := by
  simp only [Phi5, sum_pm, val5]
  norm_num
  ring

theorem Phi5_fttfftfttt (g : ℤ → ℝ) :
    Phi5 g 0 1 1 0 0 1 0 1 1 1 =
      2 * g 72 + 4 * g 108 + 10 * g 136 + 2 * g 144 + 8 * g 172 + 2 * g 180 + 2 * g 208 := by
  simp only [Phi5, sum_pm, val5]
  norm_num
  ring

theorem Phi5_fttfftfttf (g : ℤ → ℝ) :
    Phi5 g 0 1 1 0 0 1 0 1 1 0 =
      4 * g 90 + 6 * g 118 + 2 * g 126 + 8 * g 154 + 4 * g 162 + 6 * g 190 := by
  simp only [Phi5, sum_pm, val5]
  norm_num
  ring

theorem Phi5_fttfftftft (g : ℤ → ℝ) :
    Phi5 g 0 1 1 0 0 1 0 1 0 1 =
      4 * g 90 + 4 * g 118 + 4 * g 126 + 12 * g 154 + 4 * g 190 + 2 * g 198 := by
  simp only [Phi5, sum_pm, val5]
  norm_num
  ring

theorem Phi5_fttfftftff (g : ℤ → ℝ) :
    Phi5 g 0 1 1 0 0 1 0 1 0 0 =
      2 * g 72 + 2 * g 100 + 2 * g 108 + 8 * g 136 + 4 * g 144 + 10 * g 172 + 2 * g 180 := by
  simp only [Phi5, sum_pm, val5]
  norm_num
  ring

theorem Phi5_fttfftfftt (g : ℤ → ℝ) :
    Phi5 g 0 1 1 0 0 1 0 0 1 1 =
      2 * g 90 + 6 * g 118 + 6 * g 126 + 10 * g 154 + 2 * g 162 + 2 * g 190 + 2 * g 226 := by
  simp only [Phi5, sum_pm, val5]
  norm_num
  ring

theorem Phi5_fttfftfftf (g : ℤ → ℝ) :
    Phi5 g 0 1 1 0 0 1 0 0 1 0 =
      4 * g 100 + 4 * g 108 + 6 * g 136 + 6 * g 144 + 8 * g 172 + 2 * g 208 := by
  simp only [Phi5, sum_pm, val5]
  norm_num
  ring

theorem Phi5_fttfftffft (g : ℤ → ℝ) :
    Phi5 g 0 1 1 0 0 1 0 0 0 1 =
      2 * g 100 + 6 * g 108 + 10 * g 136 + 2 * g 144 + 6 * g 172 + 2 * g 180 + 2 * g 208 := by
  simp only [Phi5, sum_pm, val5]
  norm_num
  ring

theorem Phi5_fttfftffff (g : ℤ → ℝ) :
    Phi5 g 0 1 1 0 0 1 0 0 0 0 =
      2 * g 90 + 8 * g 118 + 4 * g 126 + 8 * g 154 + 4 * g 162 + 4 * g 190 := by
  simp only [Phi5, sum_pm, val5]
  norm_num
  ring

theorem Phi5_fttffftttt (g : ℤ → ℝ) :
    Phi5 g 0 1 1 0 0 0 1 1 1 1 =
      2 * g 72 + 2 * g 100 + 2 * g 108 + 6 * g 136 + 6 * g 144 + 10 * g 172 + 2 * g 208 := by
  simp only [Phi5, sum_pm, val5]
  norm_num
  ring

theorem Phi5_fttffftttf (g : ℤ → ℝ) :
    Phi5 g 0 1 1 0 0 0 1 1 1 0 =
      2 * g 82 + 2 * g 90 + 2 * g 118 + 6 * g 126 + 10 * g 154 + 2 * g 162 + 6 * g 190 := by
  simp only [Phi5, sum_pm, val5]
  norm_num
  ring

theorem Phi5_fttfffttft (g : ℤ → ℝ) :
    Phi5 g 0 1 1 0 0 0 1 1 0 1 =
      2 * g 82 + 2 * g 90 + 2 * g 118 + 6 * g 126 + 10 * g 154 + 2 * g 162 + 6 * g 190 := by
  simp only [Phi5, sum_pm, val5]
  norm_num
  ring

theorem Phi5_fttfffttff (g : ℤ → ℝ) :
    Phi5 g 0 1 1 0 0 0 1 1 0 0 =
      2 * g 64 + 4 * g 108 + 6 * g 136 + 6 * g 144 + 12 * g 172 := by
  simp only [Phi5, sum_pm, val5]
  norm_num
  ring

theorem Phi5_fttffftftt (g : ℤ → ℝ) :
    Phi5 g 0 1 1 0 0 0 1 0 1 1 =
      2 * g 90 + 6 * g 118 + 6 * g 126 + 10 * g 154 + 2 * g 162 + 2 * g 190 + 2 * g 226 := by
  simp only [Phi5, sum_pm, val5]
  norm_num
  ring

theorem Phi5_fttffftftf (g : ℤ → ℝ) :
    Phi5 g 0 1 1 0 0 0 1 0 1 0 =
      4 * g 100 + 4 * g 108 + 6 * g 136 + 6 * g 144 + 8 * g 172 + 2 * g 208 := by
  simp only [Phi5, sum_pm, val5]
  norm_num
  ring

theorem Phi5_fttffftfft (g : ℤ → ℝ) :
    Phi5 g 0 1 1 0 0 0 1 0 0 1 =
      4 * g 100 + 4 * g 108 + 6 * g 136 + 6 * g 144 + 8 * g 172 + 2 * g 208 := by
  simp only [Phi5, sum_pm, val5]
  norm_num
  ring

theorem Phi5_fttffftfff (g : ℤ → ℝ) :
    Phi5 g 0 1 1 0 0 0 1 0 0 0 =
      2 * g 82 + 4 * g 118 + 8 * g 126 + 10 * g 154 + 2 * g 162 + 4 * g 190 := by
  simp only [Phi5, sum_pm, val5]
  norm_num
  ring

theorem Phi5_fttffffttt (g : ℤ → ℝ) :
    Phi5 g 0 1 1 0 0 0 0 1 1 1 =
      2 * g 54 + 4 * g 118 + 4 * g 126 + 12 * g 154 + 4 * g 162 + 4 * g 190 := by
  simp only [Phi5, sum_pm, val5]
  norm_num
  ring

theorem Phi5_fttffffttf (g : ℤ → ℝ) :
    Phi5 g 0 1 1 0 0 0 0 1 1 0 =
      2 * g 72 + 2 * g 100 + 2 * g 108 + 8 * g 136 + 4 * g 144 + 10 * g 172 + 2 * g 180 := by
  simp only [Phi5, sum_pm, val5]
  norm_num
  ring

theorem Phi5_fttfffftft (g : ℤ → ℝ) :
    Phi5 g 0 1 1 0 0 0 0 1 0 1 =
      2 * g 72 + 2 * g 100 + 2 * g 108 + 8 * g 136 + 4 * g 144 + 10 * g 172 + 2 * g 180 := by
  simp only [Phi5, sum_pm, val5]
  norm_num
  ring

theorem Phi5_fttfffftff (g : ℤ → ℝ) :
    Phi5 g 0 1 1 0 0 0 0 1 0 0 =
      2 * g 82 + 4 * g 90 + 18 * g 154 + 6 * g 162 := by
  simp only [Phi5, sum_pm, val5]
  norm_num
  ring

theorem Phi5_fttffffftt (g : ℤ → ℝ) :
    Phi5 g 0 1 1 0 0 0 0 0 1 1 =
      2 * g 72 + 16 * g 136 + 8 * g 144 + 4 * g 208 := by
  simp only [Phi5, sum_pm, val5]
  norm_num
  ring

theorem Phi5_fttffffftf (g : ℤ → ℝ) :
    Phi5 g 0 1 1 0 0 0 0 0 1 0 =
      2 * g 90 + 8 * g 118 + 4 * g 126 + 8 * g 154 + 4 * g 162 + 4 * g 190 := by
  simp only [Phi5, sum_pm, val5]
  norm_num
  ring

theorem Phi5_fttfffffft (g : ℤ → ℝ) :
    Phi5 g 0 1 1 0 0 0 0 0 0 1 =
      2 * g 90 + 8 * g 118 + 4 * g 126 + 8 * g 154 + 4 * g 162 + 4 * g 190 := by
  simp only [Phi5, sum_pm, val5]
  norm_num
  ring

theorem Phi5_fttfffffff (g : ℤ → ℝ) :
    Phi5 g 0 1 1 0 0 0 0 0 0 0 =
      2 * g 100 + 4 * g 108 + 12 * g 136 + 4 * g 144 + 6 * g 172 + 2 * g 180 := by
  simp only [Phi5, sum_pm, val5]
  norm_num
  ring

theorem Phi5_ftfttttttt (g : ℤ → ℝ) :
    Phi5 g 0 1 0 1 1 1 1 1 1 1 =
      2 * g 72 + 4 * g 108 + 6 * g 136 + 4 * g 144 + 12 * g 172 + 2 * g 208 := by
  simp only [Phi5, sum_pm, val5]
  norm_num
  ring

theorem Phi5_ftfttttttf (g : ℤ → ℝ) :
    Phi5 g 0 1 0 1 1 1 1 1 1 0 =
      4 * g 90 + 4 * g 118 + 4 * g 126 + 8 * g 154 + 2 * g 162 + 8 * g 190 := by
  simp only [Phi5, sum_pm, val5]
  norm_num
  ring

theorem Phi5_ftftttttft (g : ℤ → ℝ) :
    Phi5 g 0 1 0 1 1 1 1 1 0 1 =
      2 * g 90 + 4 * g 118 + 8 * g 126 + 10 * g 154 + 4 * g 190 + 2 * g 226 := by
  simp only [Phi5, sum_pm, val5]
  norm_num
  ring

theorem Phi5_ftftttttff (g : ℤ → ℝ) :
    Phi5 g 0 1 0 1 1 1 1 1 0 0 =
      2 * g 100 + 6 * g 108 + 8 * g 136 + 4 * g 144 + 6 * g 172 + 4 * g 208 := by
  simp only [Phi5, sum_pm, val5]
  norm_num
  ring

theorem Phi5_ftfttttftt (g : ℤ → ℝ) :
    Phi5 g 0 1 0 1 1 1 1 0 1 1 =
      4 * g 90 + 4 * g 118 + 4 * g 126 + 8 * g 154 + 2 * g 162 + 8 * g 190 := by
  simp only [Phi5, sum_pm, val5]
  norm_num
  ring

theorem Phi5_ftfttttftf (g : ℤ → ℝ) :
    Phi5 g 0 1 0 1 1 1 1 0 1 0 =
      2 * g 72 + 2 * g 100 + 2 * g 108 + 6 * g 136 + 6 * g 144 + 10 * g 172 + 2 * g 208 := by
  simp only [Phi5, sum_pm, val5]
  norm_num
  ring

theorem Phi5_ftfttttfft (g : ℤ → ℝ) :
    Phi5 g 0 1 0 1 1 1 1 0 0 1 =
      2 * g 100 + 6 * g 108 + 8 * g 136 + 4 * g 144 + 6 * g 172 + 4 * g 208 := by
  simp only [Phi5, sum_pm, val5]
  norm_num
  ring

theorem Phi5_ftfttttfff (g : ℤ → ℝ) :
    Phi5 g 0 1 0 1 1 1 1 0 0 0 =
      2 * g 90 + 6 * g 118 + 6 * g 126 + 10 * g 154 + 2 * g 162 + 2 * g 190 + 2 * g 226 := by
  simp only [Phi5, sum_pm, val5]
  norm_num
  ring

theorem Phi5_ftftttfttt (g : ℤ → ℝ) :
    Phi5 g 0 1 0 1 1 1 0 1 1 1 =
      4 * g 90 + 4 * g 118 + 4 * g 126 + 8 * g 154 + 2 * g 162 + 8 * g 190 := by
  simp only [Phi5, sum_pm, val5]
  norm_num
  ring

theorem Phi5_ftftttfttf (g : ℤ → ℝ) :
    Phi5 g 0 1 0 1 1 1 0 1 1 0 =
      4 * g 100 + 8 * g 108 + 16 * g 172 + 2 * g 180 := by
  simp only [Phi5, sum_pm, val5]
  norm_num
  ring

theorem Phi5_ftftttftft (g : ℤ → ℝ) :
    Phi5 g 0 1 0 1 1 1 0 1 0 1 =
      2 * g 100 + 6 * g 108 + 8 * g 136 + 4 * g 144 + 6 * g 172 + 4 * g 208 := by
  simp only [Phi5, sum_pm, val5]
  norm_num
  ring

theorem Phi5_ftftttftff (g : ℤ → ℝ) :
    Phi5 g 0 1 0 1 1 1 0 1 0 0 =
      2 * g 82 + 2 * g 90 + 2 * g 118 + 6 * g 126 + 10 * g 154 + 2 * g 162 + 6 * g 190 := by
  simp only [Phi5, sum_pm, val5]
  norm_num
  ring

theorem Phi5_ftftttfftt (g : ℤ → ℝ) :
    Phi5 g 0 1 0 1 1 1 0 0 1 1 =
      2 * g 100 + 6 * g 108 + 8 * g 136 + 4 * g 144 + 6 * g 172 + 4 * g 208 := by
  simp only [Phi5, sum_pm, val5]
  norm_num
  ring

theorem Phi5_ftftttfftf (g : ℤ → ℝ) :
    Phi5 g 0 1 0 1 1 1 0 0 1 0 =
      2 * g 82 + 2 * g 90 + 2 * g 118 + 6 * g 126 + 10 * g 154 + 2 * g 162 + 6 * g 190 := by
  simp only [Phi5, sum_pm, val5]
  norm_num
  ring

theorem Phi5_ftftttffft (g : ℤ → ℝ) :
    Phi5 g 0 1 0 1 1 1 0 0 0 1 =
      10 * g 118 + 10 * g 126 + 10 * g 190 := by
  simp only [Phi5, sum_pm, val5]
  norm_num
  ring

theorem Phi5_ftftttffff (g : ℤ → ℝ) :
    Phi5 g 0 1 0 1 1 1 0 0 0 0 =
      4 * g 100 + 4 * g 108 + 6 * g 136 + 6 * g 144 + 8 * g 172 + 2 * g 208 := by
  simp only [Phi5, sum_pm, val5]
  norm_num
  ring

theorem Phi5_ftfttftttt (g : ℤ → ℝ) :
    Phi5 g 0 1 0 1 1 0 1 1 1 1 =
      6 * g 90 + 18 * g 154 + 4 * g 162 + 2 * g 226 := by
  simp only [Phi5, sum_pm, val5]
  norm_num
  ring

theorem Phi5_ftfttftttf (g : ℤ → ℝ) :
    Phi5 g 0 1 0 1 1 0 1 1 1 0 =
      2 * g 72 + 4 * g 108 + 10 * g 136 + 2 * g 144 + 8 * g 172 + 2 * g 180 + 2 * g 208 := by
  simp only [Phi5, sum_pm, val5]
  norm_num
  ring

theorem Phi5_ftfttfttft (g : ℤ → ℝ) :
    Phi5 g 0 1 0 1 1 0 1 1 0 1 =
      6 * g 108 + 12 * g 136 + 4 * g 144 + 6 * g 172 + 2 * g 244 := by
  simp only [Phi5, sum_pm, val5]
  norm_num
  ring

theorem Phi5_ftfttfttff (g : ℤ → ℝ) :
    Phi5 g 0 1 0 1 1 0 1 1 0 0 =
      2 * g 90 + 6 * g 118 + 6 * g 126 + 10 * g 154 + 2 * g 162 + 2 * g 190 + 2 * g 226 := by
  simp only [Phi5, sum_pm, val5]
  norm_num
  ring

theorem Phi5_ftfttftftt (g : ℤ → ℝ) :
    Phi5 g 0 1 0 1 1 0 1 0 1 1 =
      2 * g 72 + 4 * g 108 + 10 * g 136 + 2 * g 144 + 8 * g 172 + 2 * g 180 + 2 * g 208 := by
  simp only [Phi5, sum_pm, val5]
  norm_num
  ring

theorem Phi5_ftfttftftf (g : ℤ → ℝ) :
    Phi5 g 0 1 0 1 1 0 1 0 1 0 =
      2 * g 54 + 4 * g 118 + 4 * g 126 + 12 * g 154 + 4 * g 162 + 4 * g 190 := by
  simp only [Phi5, sum_pm, val5]
  norm_num
  ring

theorem Phi5_ftfttftfft (g : ℤ → ℝ) :
    Phi5 g 0 1 0 1 1 0 1 0 0 1 =
      2 * g 90 + 6 * g 118 + 6 * g 126 + 10 * g 154 + 2 * g 162 + 2 * g 190 + 2 * g 226 := by
  simp only [Phi5, sum_pm, val5]
  norm_num
  ring

theorem Phi5_ftfttftfff (g : ℤ → ℝ) :
    Phi5 g 0 1 0 1 1 0 1 0 0 0 =
      2 * g 72 + 16 * g 136 + 8 * g 144 + 4 * g 208 := by
  simp only [Phi5, sum_pm, val5]
  norm_num
  ring

theorem Phi5_ftfttffttt (g : ℤ → ℝ) :
    Phi5 g 0 1 0 1 1 0 0 1 1 1 =
      2 * g 72 + 4 * g 108 + 10 * g 136 + 2 * g 144 + 8 * g 172 + 2 * g 180 + 2 * g 208 := by
  simp only [Phi5, sum_pm, val5]
  norm_num
  ring

theorem Phi5_ftfttffttf (g : ℤ → ℝ) :
    Phi5 g 0 1 0 1 1 0 0 1 1 0 =
      4 * g 90 + 4 * g 118 + 4 * g 126 + 12 * g 154 + 4 * g 190 + 2 * g 198 := by
  simp only [Phi5, sum_pm, val5]
  norm_num
  ring

theorem Phi5_ftfttfftft (g : ℤ → ℝ) :
    Phi5 g 0 1 0 1 1 0 0 1 0 1 =
      2 * g 90 + 6 * g 118 + 6 * g 126 + 10 * g 154 + 2 * g 162 + 2 * g 190 + 2 * g 226 := by
  simp only [Phi5, sum_pm, val5]
  norm_num
  ring

theorem Phi5_ftfttfftff (g : ℤ → ℝ) :
    Phi5 g 0 1 0 1 1 0 0 1 0 0 =
      2 * g 100 + 6 * g 108 + 10 * g 136 + 2 * g 144 + 6 * g 172 + 2 * g 180 + 2 * g 208 := by
  simp only [Phi5, sum_pm, val5]
  norm_num
  ring

theorem Phi5_ftfttffftt (g : ℤ → ℝ) :
    Phi5 g 0 1 0 1 1 0 0 0 1 1 =
      4 * g 90 + 6 * g 118 + 2 * g 126 + 8 * g 154 + 4 * g 162 + 6 * g 190 := by
  simp only [Phi5, sum_pm, val5]
  norm_num
  ring

theorem Phi5_ftfttffftf (g : ℤ → ℝ) :
    Phi5 g 0 1 0 1 1 0 0 0 1 0 =
      2 * g 72 + 2 * g 100 + 2 * g 108 + 8 * g 136 + 4 * g 144 + 10 * g 172 + 2 * g 180 := by
  simp only [Phi5, sum_pm, val5]
  norm_num
  ring

theorem Phi5_ftfttfffft (g : ℤ → ℝ) :
    Phi5 g 0 1 0 1 1 0 0 0 0 1 =
      4 * g 100 + 4 * g 108 + 6 * g 136 + 6 * g 144 + 8 * g 172 + 2 * g 208 := by
  simp only [Phi5, sum_pm, val5]
  norm_num
  ring

theorem Phi5_ftfttfffff (g : ℤ → ℝ) :
    Phi5 g 0 1 0 1 1 0 0 0 0 0 =
      2 * g 90 + 8 * g 118 + 4 * g 126 + 8 * g 154 + 4 * g 162 + 4 * g 190 := by
  simp only [Phi5, sum_pm, val5]
  norm_num
  ring

theorem Phi5_ftftfttttt (g : ℤ → ℝ) :
    Phi5 g 0 1 0 1 0 1 1 1 1 1 =
      4 * g 90 + 4 * g 118 + 4 * g 126 + 8 * g 154 + 2 * g 162 + 8 * g 190 := by
  simp only [Phi5, sum_pm, val5]
  norm_num
  ring

theorem Phi5_ftftfttttf (g : ℤ → ℝ) :
    Phi5 g 0 1 0 1 0 1 1 1 1 0 =
      2 * g 100 + 6 * g 108 + 8 * g 136 + 4 * g 144 + 6 * g 172 + 4 * g 208 := by
  simp only [Phi5, sum_pm, val5]
  norm_num
  ring

theorem Phi5_ftftftttft (g : ℤ → ℝ) :
    Phi5 g 0 1 0 1 0 1 1 1 0 1 =
      2 * g 100 + 6 * g 108 + 8 * g 136 + 4 * g 144 + 6 * g 172 + 4 * g 208 := by
  simp only [Phi5, sum_pm, val5]
  norm_num
  ring

theorem Phi5_ftftftttff (g : ℤ → ℝ) :
    Phi5 g 0 1 0 1 0 1 1 1 0 0 =
      10 * g 118 + 10 * g 126 + 10 * g 190 := by
  simp only [Phi5, sum_pm, val5]
  norm_num
  ring

theorem Phi5_ftftfttftt (g : ℤ → ℝ) :
    Phi5 g 0 1 0 1 0 1 1 0 1 1 =
      4 * g 100 + 8 * g 108 + 16 * g 172 + 2 * g 180 := by
  simp only [Phi5, sum_pm, val5]
  norm_num
  ring

theorem Phi5_ftftfttftf (g : ℤ → ℝ) :
    Phi5 g 0 1 0 1 0 1 1 0 1 0 =
      2 * g 82 + 2 * g 90 + 2 * g 118 + 6 * g 126 + 10 * g 154 + 2 * g 162 + 6 * g 190 := by
  simp only [Phi5, sum_pm, val5]
  norm_num
  ring

theorem Phi5_ftftfttfft (g : ℤ → ℝ) :
    Phi5 g 0 1 0 1 0 1 1 0 0 1 =
      2 * g 82 + 2 * g 90 + 2 * g 118 + 6 * g 126 + 10 * g 154 + 2 * g 162 + 6 * g 190 := by
  simp only [Phi5, sum_pm, val5]
  norm_num
  ring

theorem Phi5_ftftfttfff (g : ℤ → ℝ) :
    Phi5 g 0 1 0 1 0 1 1 0 0 0 =
      4 * g 100 + 4 * g 108 + 6 * g 136 + 6 * g 144 + 8 * g 172 + 2 * g 208 := by
  simp only [Phi5, sum_pm, val5]
  norm_num
  ring

theorem Phi5_ftftftfttt (g : ℤ → ℝ) :
    Phi5 g 0 1 0 1 0 1 0 1 1 1 =
      2 * g 72 + 2 * g 100 + 2 * g 108 + 6 * g 136 + 6 * g 144 + 10 * g 172 + 2 * g 208 := by
  simp only [Phi5, sum_pm, val5]
  norm_num
  ring

theorem Phi5_ftftftfttf (g : ℤ → ℝ) :
    Phi5 g 0 1 0 1 0 1 0 1 1 0 =
      2 * g 82 + 2 * g 90 + 2 * g 118 + 6 * g 126 + 10 * g 154 + 2 * g 162 + 6 * g 190 := by
  simp only [Phi5, sum_pm, val5]
  norm_num
  ring

theorem Phi5_ftftftftft (g : ℤ → ℝ) :
    Phi5 g 0 1 0 1 0 1 0 1 0 1 =
      2 * g 90 + 6 * g 118 + 6 * g 126 + 10 * g 154 + 2 * g 162 + 2 * g 190 + 2 * g 226 := by
  simp only [Phi5, sum_pm, val5]
  norm_num
  ring

theorem Phi5_ftftftftff (g : ℤ → ℝ) :
    Phi5 g 0 1 0 1 0 1 0 1 0 0 =
      4 * g 100 + 4 * g 108 + 6 * g 136 + 6 * g 144 + 8 * g 172 + 2 * g 208 := by
  simp only [Phi5, sum_pm, val5]
  norm_num
  ring

theorem Phi5_ftftftfftt (g : ℤ → ℝ) :
    Phi5 g 0 1 0 1 0 1 0 0 1 1 =
      2 * g 82 + 2 * g 90 + 2 * g 118 + 6 * g 126 + 10 * g 154 + 2 * g 162 + 6 * g 190 := by
  simp only [Phi5, sum_pm, val5]
  norm_num
  ring

theorem Phi5_ftftftfftf (g : ℤ → ℝ) :
    Phi5 g 0 1 0 1 0 1 0 0 1 0 =
      2 * g 64 + 4 * g 108 + 6 * g 136 + 6 * g 144 + 12 * g 172 := by
  simp only [Phi5, sum_pm, val5]
  norm_num
  ring

theorem Phi5_ftftftffft (g : ℤ → ℝ) :
    Phi5 g 0 1 0 1 0 1 0 0 0 1 =
      4 * g 100 + 4 * g 108 + 6 * g 136 + 6 * g 144 + 8 * g 172 + 2 * g 208 := by
  simp only [Phi5, sum_pm, val5]
  norm_num
  ring

theorem Phi5_ftftftffff (g : ℤ → ℝ) :
    Phi5 g 0 1 0 1 0 1 0 0 0 0 =
      2 * g 82 + 4 * g 118 + 8 * g 126 + 10 * g 154 + 2 * g 162 + 4 * g 190 := by
  simp only [Phi5, sum_pm, val5]
  norm_num
  ring

theorem Phi5_ftftfftttt (g : ℤ → ℝ) :
    Phi5 g 0 1 0 1 0 0 1 1 1 1 =
      2 * g 72 + 4 * g 108 + 10 * g 136 + 2 * g 144 + 8 * g 172 + 2 * g 180 + 2 * g 208 := by
  simp only [Phi5, sum_pm, val5]
  norm_num
  ring

theorem Phi5_ftftfftttf (g : ℤ → ℝ) :
    Phi5 g 0 1 0 1 0 0 1 1 1 0 =
      4 * g 90 + 6 * g 118 + 2 * g 126 + 8 * g 154 + 4 * g 162 + 6 * g 190 := by
  simp only [Phi5, sum_pm, val5]
  norm_num
  ring

theorem Phi5_ftftffttft (g : ℤ → ℝ) :
    Phi5 g 0 1 0 1 0 0 1 1 0 1 =
      2 * g 90 + 6 * g 118 + 6 * g 126 + 10 * g 154 + 2 * g 162 + 2 * g 190 + 2 * g 226 := by
  simp only [Phi5, sum_pm, val5]
  norm_num
  ring

theorem Phi5_ftftffttff (g : ℤ → ℝ) :
    Phi5 g 0 1 0 1 0 0 1 1 0 0 =
      4 * g 100 + 4 * g 108 + 6 * g 136 + 6 * g 144 + 8 * g 172 + 2 * g 208 := by
  simp only [Phi5, sum_pm, val5]
  norm_num
  ring

theorem Phi5_ftftfftftt (g : ℤ → ℝ) :
    Phi5 g 0 1 0 1 0 0 1 0 1 1 =
      4 * g 90 + 4 * g 118 + 4 * g 126 + 12 * g 154 + 4 * g 190 + 2 * g 198 := by
  simp only [Phi5, sum_pm, val5]
  norm_num
  ring

theorem Phi5_ftftfftftf (g : ℤ → ℝ) :
    Phi5 g 0 1 0 1 0 0 1 0 1 0 =
      2 * g 72 + 2 * g 100 + 2 * g 108 + 8 * g 136 + 4 * g 144 + 10 * g 172 + 2 * g 180 := by
  simp only [Phi5, sum_pm, val5]
  norm_num
  ring

theorem Phi5_ftftfftfft (g : ℤ → ℝ) :
    Phi5 g 0 1 0 1 0 0 1 0 0 1 =
      2 * g 100 + 6 * g 108 + 10 * g 136 + 2 * g 144 + 6 * g 172 + 2 * g 180 + 2 * g 208 := by
  simp only [Phi5, sum_pm, val5]
  norm_num
  ring

theorem Phi5_ftftfftfff (g : ℤ → ℝ) :
    Phi5 g 0 1 0 1 0 0 1 0 0 0 =
      2 * g 90 + 8 * g 118 + 4 * g 126 + 8 * g 154 + 4 * g 162 + 4 * g 190 := by
  simp only [Phi5, sum_pm, val5]
  norm_num
  ring

theorem Phi5_ftftfffttt (g : ℤ → ℝ) :
    Phi5 g 0 1 0 1 0 0 0 1 1 1 =
      2 * g 54 + 4 * g 118 + 4 * g 126 + 12 * g 154 + 4 * g 162 + 4 * g 190 := by
  simp only [Phi5, sum_pm, val5]
  norm_num
  ring

theorem Phi5_ftftfffttf (g : ℤ → ℝ) :
    Phi5 g 0 1 0 1 0 0 0 1 1 0 =
      2 * g 72 + 2 * g 100 + 2 * g 108 + 8 * g 136 + 4 * g 144 + 10 * g 172 + 2 * g 180 := by
  simp only [Phi5, sum_pm, val5]
  norm_num
  ring

theorem Phi5_ftftffftft (g : ℤ → ℝ) :
    Phi5 g 0 1 0 1 0 0 0 1 0 1 =
      2 * g 72 + 16 * g 136 + 8 * g 144 + 4 * g 208 := by
  simp only [Phi5, sum_pm, val5]
  norm_num
  ring

theorem Phi5_ftftffftff (g : ℤ → ℝ) :
    Phi5 g 0 1 0 1 0 0 0 1 0 0 =
      2 * g 90 + 8 * g 118 + 4 * g 126 + 8 * g 154 + 4 * g 162 + 4 * g 190 := by
  simp only [Phi5, sum_pm, val5]
  norm_num
  ring

theorem Phi5_ftftfffftt (g : ℤ → ℝ) :
    Phi5 g 0 1 0 1 0 0 0 0 1 1 =
      2 * g 72 + 2 * g 100 + 2 * g 108 + 8 * g 136 + 4 * g 144 + 10 * g 172 + 2 * g 180 := by
  simp only [Phi5, sum_pm, val5]
  norm_num
  ring

theorem Phi5_ftftfffftf (g : ℤ → ℝ) :
    Phi5 g 0 1 0 1 0 0 0 0 1 0 =
      2 * g 82 + 4 * g 90 + 18 * g 154 + 6 * g 162 := by
  simp only [Phi5, sum_pm, val5]
  norm_num
  ring

theorem Phi5_ftftffffft (g : ℤ → ℝ) :
    Phi5 g 0 1 0 1 0 0 0 0 0 1 =
      2 * g 90 + 8 * g 118 + 4 * g 126 + 8 * g 154 + 4 * g 162 + 4 * g 190 := by
  simp only [Phi5, sum_pm, val5]
  norm_num
  ring

theorem Phi5_ftftffffff (g : ℤ → ℝ) :
    Phi5 g 0 1 0 1 0 0 0 0 0 0 =
      2 * g 100 + 4 * g 108 + 12 * g 136 + 4 * g 144 + 6 * g 172 + 2 * g 180 := by
  simp only [Phi5, sum_pm, val5]
  norm_num
  ring

theorem Phi5_ftfftttttt (g : ℤ → ℝ) :
    Phi5 g 0 1 0 0 1 1 1 1 1 1 =
      2 * g 54 + 2 * g 118 + 6 * g 126 + 12 * g 154 + 2 * g 162 + 6 * g 190 := by
  simp only [Phi5, sum_pm, val5]
  norm_num
  ring

theorem Phi5_ftfftttttf (g : ℤ → ℝ) :
    Phi5 g 0 1 0 0 1 1 1 1 1 0 =
      2 * g 72 + 4 * g 108 + 10 * g 136 + 2 * g 144 + 8 * g 172 + 2 * g 180 + 2 * g 208 := by
  simp only [Phi5, sum_pm, val5]
  norm_num
  ring

theorem Phi5_ftffttttft (g : ℤ → ℝ) :
    Phi5 g 0 1 0 0 1 1 1 1 0 1 =
      2 * g 72 + 2 * g 100 + 2 * g 108 + 6 * g 136 + 6 * g 144 + 10 * g 172 + 2 * g 208 := by
  simp only [Phi5, sum_pm, val5]
  norm_num
  ring

theorem Phi5_ftffttttff (g : ℤ → ℝ) :
    Phi5 g 0 1 0 0 1 1 1 1 0 0 =
      4 * g 90 + 6 * g 118 + 2 * g 126 + 8 * g 154 + 4 * g 162 + 6 * g 190 := by
  simp only [Phi5, sum_pm, val5]
  norm_num
  ring

theorem Phi5_ftfftttftt (g : ℤ → ℝ) :
    Phi5 g 0 1 0 0 1 1 1 0 1 1 =
      2 * g 72 + 2 * g 100 + 2 * g 108 + 6 * g 136 + 6 * g 144 + 10 * g 172 + 2 * g 208 := by
  simp only [Phi5, sum_pm, val5]
  norm_num
  ring

theorem Phi5_ftfftttftf (g : ℤ → ℝ) :
    Phi5 g 0 1 0 0 1 1 1 0 1 0 =
      4 * g 90 + 6 * g 118 + 2 * g 126 + 8 * g 154 + 4 * g 162 + 6 * g 190 := by
  simp only [Phi5, sum_pm, val5]
  norm_num
  ring

theorem Phi5_ftfftttfft (g : ℤ → ℝ) :
    Phi5 g 0 1 0 0 1 1 1 0 0 1 =
      2 * g 82 + 2 * g 90 + 2 * g 118 + 6 * g 126 + 10 * g 154 + 2 * g 162 + 6 * g 190 := by
  simp only [Phi5, sum_pm, val5]
  norm_num
  ring

theorem Phi5_ftfftttfff (g : ℤ → ℝ) :
    Phi5 g 0 1 0 0 1 1 1 0 0 0 =
      2 * g 100 + 6 * g 108 + 10 * g 136 + 2 * g 144 + 6 * g 172 + 2 * g 180 + 2 * g 208 := by
  simp only [Phi5, sum_pm, val5]
  norm_num
  ring

theorem Phi5_ftffttfttt (g : ℤ → ℝ) :
    Phi5 g 0 1 0 0 1 1 0 1 1 1 =
      2 * g 72 + 4 * g 108 + 10 * g 136 + 2 * g 144 + 8 * g 172 + 2 * g 180 + 2 * g 208 := by
  simp only [Phi5, sum_pm, val5]
  norm_num
  ring

theorem Phi5_ftffttfttf (g : ℤ → ℝ) :
    Phi5 g 0 1 0 0 1 1 0 1 1 0 =
      4 * g 90 + 4 * g 118 + 4 * g 126 + 12 * g 154 + 4 * g 190 + 2 * g 198 := by
  simp only [Phi5, sum_pm, val5]
  norm_num
  ring

theorem Phi5_ftffttftft (g : ℤ → ℝ) :
    Phi5 g 0 1 0 0 1 1 0 1 0 1 =
      4 * g 90 + 6 * g 118 + 2 * g 126 + 8 * g 154 + 4 * g 162 + 6 * g 190 := by
  simp only [Phi5, sum_pm, val5]
  norm_num
  ring

theorem Phi5_ftffttftff (g : ℤ → ℝ) :
    Phi5 g 0 1 0 0 1 1 0 1 0 0 =
      2 * g 72 + 2 * g 100 + 2 * g 108 + 8 * g 136 + 4 * g 144 + 10 * g 172 + 2 * g 180 := by
  simp only [Phi5, sum_pm, val5]
  norm_num
  ring

theorem Phi5_ftffttfftt (g : ℤ → ℝ) :
    Phi5 g 0 1 0 0 1 1 0 0 1 1 =
      2 * g 90 + 6 * g 118 + 6 * g 126 + 10 * g 154 + 2 * g 162 + 2 * g 190 + 2 * g 226 := by
  simp only [Phi5, sum_pm, val5]
  norm_num
  ring

theorem Phi5_ftffttfftf (g : ℤ → ℝ) :
    Phi5 g 0 1 0 0 1 1 0 0 1 0 =
      2 * g 100 + 6 * g 108 + 10 * g 136 + 2 * g 144 + 6 * g 172 + 2 * g 180 + 2 * g 208 := by
  simp only [Phi5, sum_pm, val5]
  norm_num
  ring

theorem Phi5_ftffttffft (g : ℤ → ℝ) :
    Phi5 g 0 1 0 0 1 1 0 0 0 1 =
      4 * g 100 + 4 * g 108 + 6 * g 136 + 6 * g 144 + 8 * g 172 + 2 * g 208 := by
  simp only [Phi5, sum_pm, val5]
  norm_num
  ring

theorem Phi5_ftffttffff (g : ℤ → ℝ) :
    Phi5 g 0 1 0 0 1 1 0 0 0 0 =
      2 * g 90 + 8 * g 118 + 4 * g 126 + 8 * g 154 + 4 * g 162 + 4 * g 190 := by
  simp only [Phi5, sum_pm, val5]
  norm_num
  ring

theorem Phi5_ftfftftttt (g : ℤ → ℝ) :
    Phi5 g 0 1 0 0 1 0 1 1 1 1 =
      2 * g 72 + 4 * g 108 + 10 * g 136 + 2 * g 144 + 8 * g 172 + 2 * g 180 + 2 * g 208 := by
  simp only [Phi5, sum_pm, val5]
  norm_num
  ring

theorem Phi5_ftfftftttf (g : ℤ → ℝ) :
    Phi5 g 0 1 0 0 1 0 1 1 1 0 =
      4 * g 90 + 4 * g 118 + 4 * g 126 + 12 * g 154 + 4 * g 190 + 2 * g 198 := by
  simp only [Phi5, sum_pm, val5]
  norm_num
  ring

theorem Phi5_ftfftfttft (g : ℤ → ℝ) :
    Phi5 g 0 1 0 0 1 0 1 1 0 1 =
      2 * g 90 + 6 * g 118 + 6 * g 126 + 10 * g 154 + 2 * g 162 + 2 * g 190 + 2 * g 226 := by
  simp only [Phi5, sum_pm, val5]
  norm_num
  ring

theorem Phi5_ftfftfttff (g : ℤ → ℝ) :
    Phi5 g 0 1 0 0 1 0 1 1 0 0 =
      2 * g 100 + 6 * g 108 + 10 * g 136 + 2 * g 144 + 6 * g 172 + 2 * g 180 + 2 * g 208 := by
  simp only [Phi5, sum_pm, val5]
  norm_num
  ring

theorem Phi5_ftfftftftt (g : ℤ → ℝ) :
    Phi5 g 0 1 0 0 1 0 1 0 1 1 =
      4 * g 90 + 6 * g 118 + 2 * g 126 + 8 * g 154 + 4 * g 162 + 6 * g 190 := by
  simp only [Phi5, sum_pm, val5]
  norm_num
  ring

theorem Phi5_ftfftftftf (g : ℤ → ℝ) :
    Phi5 g 0 1 0 0 1 0 1 0 1 0 =
      2 * g 72 + 2 * g 100 + 2 * g 108 + 8 * g 136 + 4 * g 144 + 10 * g 172 + 2 * g 180 := by
  simp only [Phi5, sum_pm, val5]
  norm_num
  ring

theorem Phi5_ftfftftfft (g : ℤ → ℝ) :
    Phi5 g 0 1 0 0 1 0 1 0 0 1 =
      4 * g 100 + 4 * g 108 + 6 * g 136 + 6 * g 144 + 8 * g 172 + 2 * g 208 := by
  simp only [Phi5, sum_pm, val5]
  norm_num
  ring

theorem Phi5_ftfftftfff (g : ℤ → ℝ) :
    Phi5 g 0 1 0 0 1 0 1 0 0 0 =
      2 * g 90 + 8 * g 118 + 4 * g 126 + 8 * g 154 + 4 * g 162 + 4 * g 190 := by
  simp only [Phi5, sum_pm, val5]
  norm_num
  ring

theorem Phi5_ftfftffttt (g : ℤ → ℝ) :
    Phi5 g 0 1 0 0 1 0 0 1 1 1 =
      4 * g 90 + 4 * g 118 + 4 * g 126 + 12 * g 154 + 4 * g 190 + 2 * g 198 := by
  simp only [Phi5, sum_pm, val5]
  norm_num
  ring

theorem Phi5_ftfftffttf (g : ℤ → ℝ) :
    Phi5 g 0 1 0 0 1 0 0 1 1 0 =
      8 * g 108 + 12 * g 136 + 8 * g 172 + 2 * g 216 := by
  simp only [Phi5, sum_pm, val5]
  norm_num
  ring

theorem Phi5_ftfftfftft (g : ℤ → ℝ) :
    Phi5 g 0 1 0 0 1 0 0 1 0 1 =
      2 * g 100 + 6 * g 108 + 10 * g 136 + 2 * g 144 + 6 * g 172 + 2 * g 180 + 2 * g 208 := by
  simp only [Phi5, sum_pm, val5]
  norm_num
  ring

theorem Phi5_ftfftfftff (g : ℤ → ℝ) :
    Phi5 g 0 1 0 0 1 0 0 1 0 0 =
      2 * g 90 + 6 * g 118 + 6 * g 126 + 12 * g 154 + 2 * g 190 + 2 * g 198 := by
  simp only [Phi5, sum_pm, val5]
  norm_num
  ring

theorem Phi5_ftfftffftt (g : ℤ → ℝ) :
    Phi5 g 0 1 0 0 1 0 0 0 1 1 =
      2 * g 100 + 6 * g 108 + 10 * g 136 + 2 * g 144 + 6 * g 172 + 2 * g 180 + 2 * g 208 := by
  simp only [Phi5, sum_pm, val5]
  norm_num
  ring

theorem Phi5_ftfftffftf (g : ℤ → ℝ) :
    Phi5 g 0 1 0 0 1 0 0 0 1 0 =
      2 * g 90 + 6 * g 118 + 6 * g 126 + 12 * g 154 + 2 * g 190 + 2 * g 198 := by
  simp only [Phi5, sum_pm, val5]
  norm_num
  ring

theorem Phi5_ftfftfffft (g : ℤ → ℝ) :
    Phi5 g 0 1 0 0 1 0 0 0 0 1 =
      2 * g 82 + 4 * g 118 + 8 * g 126 + 10 * g 154 + 2 * g 162 + 4 * g 190 := by
  simp only [Phi5, sum_pm, val5]
  norm_num
  ring

theorem Phi5_ftfftfffff (g : ℤ → ℝ) :
    Phi5 g 0 1 0 0 1 0 0 0 0 0 =
      2 * g 100 + 4 * g 108 + 12 * g 136 + 4 * g 144 + 6 * g 172 + 2 * g 180 := by
  simp only [Phi5, sum_pm, val5]
  norm_num
  ring

theorem Phi5_ftfffttttt (g : ℤ → ℝ) :
    Phi5 g 0 1 0 0 0 1 1 1 1 1 =
      2 * g 72 + 2 * g 100 + 2 * g 108 + 6 * g 136 + 6 * g 144 + 10 * g 172 + 2 * g 208 := by
  simp only [Phi5, sum_pm, val5]
  norm_num
  ring

theorem Phi5_ftfffttttf (g : ℤ → ℝ) :
    Phi5 g 0 1 0 0 0 1 1 1 1 0 =
      2 * g 90 + 6 * g 118 + 6 * g 126 + 10 * g 154 + 2 * g 162 + 2 * g 190 + 2 * g 226 := by
  simp only [Phi5, sum_pm, val5]
  norm_num
  ring

theorem Phi5_ftffftttft (g : ℤ → ℝ) :
    Phi5 g 0 1 0 0 0 1 1 1 0 1 =
      2 * g 82 + 2 * g 90 + 2 * g 118 + 6 * g 126 + 10 * g 154 + 2 * g 162 + 6 * g 190 := by
  simp only [Phi5, sum_pm, val5]
  norm_num
  ring

theorem Phi5_ftffftttff (g : ℤ → ℝ) :
    Phi5 g 0 1 0 0 0 1 1 1 0 0 =
      4 * g 100 + 4 * g 108 + 6 * g 136 + 6 * g 144 + 8 * g 172 + 2 * g 208 := by
  simp only [Phi5, sum_pm, val5]
  norm_num
  ring

theorem Phi5_ftfffttftt (g : ℤ → ℝ) :
    Phi5 g 0 1 0 0 0 1 1 0 1 1 =
      2 * g 82 + 2 * g 90 + 2 * g 118 + 6 * g 126 + 10 * g 154 + 2 * g 162 + 6 * g 190 := by
  simp only [Phi5, sum_pm, val5]
  norm_num
  ring

theorem Phi5_ftfffttftf (g : ℤ → ℝ) :
    Phi5 g 0 1 0 0 0 1 1 0 1 0 =
      4 * g 100 + 4 * g 108 + 6 * g 136 + 6 * g 144 + 8 * g 172 + 2 * g 208 := by
  simp only [Phi5, sum_pm, val5]
  norm_num
  ring

theorem Phi5_ftfffttfft (g : ℤ → ℝ) :
    Phi5 g 0 1 0 0 0 1 1 0 0 1 =
      2 * g 64 + 4 * g 108 + 6 * g 136 + 6 * g 144 + 12 * g 172 := by
  simp only [Phi5, sum_pm, val5]
  norm_num
  ring

theorem Phi5_ftfffttfff (g : ℤ → ℝ) :
    Phi5 g 0 1 0 0 0 1 1 0 0 0 =
      2 * g 82 + 4 * g 118 + 8 * g 126 + 10 * g 154 + 2 * g 162 + 4 * g 190 := by
  simp only [Phi5, sum_pm, val5]
  norm_num
  ring

theorem Phi5_ftffftfttt (g : ℤ → ℝ) :
    Phi5 g 0 1 0 0 0 1 0 1 1 1 =
      4 * g 90 + 6 * g 118 + 2 * g 126 + 8 * g 154 + 4 * g 162 + 6 * g 190 := by
  simp only [Phi5, sum_pm, val5]
  norm_num
  ring

theorem Phi5_ftffftfttf (g : ℤ → ℝ) :
    Phi5 g 0 1 0 0 0 1 0 1 1 0 =
      2 * g 100 + 6 * g 108 + 10 * g 136 + 2 * g 144 + 6 * g 172 + 2 * g 180 + 2 * g 208 := by
  simp only [Phi5, sum_pm, val5]
  norm_num
  ring

theorem Phi5_ftffftftft (g : ℤ → ℝ) :
    Phi5 g 0 1 0 0 0 1 0 1 0 1 =
      2 * g 100 + 6 * g 108 + 10 * g 136 + 2 * g 144 + 6 * g 172 + 2 * g 180 + 2 * g 208 := by
  simp only [Phi5, sum_pm, val5]
  norm_num
  ring

theorem Phi5_ftffftftff (g : ℤ → ℝ) :
    Phi5 g 0 1 0 0 0 1 0 1 0 0 =
      2 * g 90 + 8 * g 118 + 4 * g 126 + 8 * g 154 + 4 * g 162 + 4 * g 190 := by
  simp only [Phi5, sum_pm, val5]
  norm_num
  ring

theorem Phi5_ftffftfftt (g : ℤ → ℝ) :
    Phi5 g 0 1 0 0 0 1 0 0 1 1 =
      4 * g 100 + 4 * g 108 + 6 * g 136 + 6 * g 144 + 8 * g 172 + 2 * g 208 := by
  simp only [Phi5, sum_pm, val5]
  norm_num
  ring

theorem Phi5_ftffftfftf (g : ℤ → ℝ) :
    Phi5 g 0 1 0 0 0 1 0 0 1 0 =
      2 * g 82 + 4 * g 118 + 8 * g 126 + 10 * g 154 + 2 * g 162 + 4 * g 190 := by
  simp only [Phi5, sum_pm, val5]
  norm_num
  ring

theorem Phi5_ftffftffft (g : ℤ → ℝ) :
    Phi5 g 0 1 0 0 0 1 0 0 0 1 =
      2 * g 82 + 4 * g 118 + 8 * g 126 + 10 * g 154 + 2 * g 162 + 4 * g 190 := by
  simp only [Phi5, sum_pm, val5]
  norm_num
  ring

theorem Phi5_ftffftffff (g : ℤ → ℝ) :
    Phi5 g 0 1 0 0 0 1 0 0 0 0 =
      4 * g 100 + 2 * g 108 + 8 * g 136 + 8 * g 144 + 8 * g 172 := by
  simp only [Phi5, sum_pm, val5]
  norm_num
  ring

theorem Phi5_ftfffftttt (g : ℤ → ℝ) :
    Phi5 g 0 1 0 0 0 0 1 1 1 1 =
      4 * g 90 + 6 * g 118 + 2 * g 126 + 8 * g 154 + 4 * g 162 + 6 * g 190 := by
  simp only [Phi5, sum_pm, val5]
  norm_num
  ring

theorem Phi5_ftfffftttf (g : ℤ → ℝ) :
    Phi5 g 0 1 0 0 0 0 1 1 1 0 =
      2 * g 100 + 6 * g 108 + 10 * g 136 + 2 * g 144 + 6 * g 172 + 2 * g 180 + 2 * g 208 := by
  simp only [Phi5, sum_pm, val5]
  norm_num
  ring

theorem Phi5_ftffffttft (g : ℤ → ℝ) :
    Phi5 g 0 1 0 0 0 0 1 1 0 1 =
      4 * g 100 + 4 * g 108 + 6 * g 136 + 6 * g 144 + 8 * g 172 + 2 * g 208 := by
  simp only [Phi5, sum_pm, val5]
  norm_num
  ring

theorem Phi5_ftffffttff (g : ℤ → ℝ) :
    Phi5 g 0 1 0 0 0 0 1 1 0 0 =
      2 * g 82 + 4 * g 118 + 8 * g 126 + 10 * g 154 + 2 * g 162 + 4 * g 190 := by
  simp only [Phi5, sum_pm, val5]
  norm_num
  ring

theorem Phi5_ftfffftftt (g : ℤ → ℝ) :
    Phi5 g 0 1 0 0 0 0 1 0 1 1 =
      2 * g 100 + 6 * g 108 + 10 * g 136 + 2 * g 144 + 6 * g 172 + 2 * g 180 + 2 * g 208 := by
  simp only [Phi5, sum_pm, val5]
  norm_num
  ring

theorem Phi5_ftfffftftf (g : ℤ → ℝ) :
    Phi5 g 0 1 0 0 0 0 1 0 1 0 =
      2 * g 90 + 8 * g 118 + 4 * g 126 + 8 * g 154 + 4 * g 162 + 4 * g 190 := by
  simp only [Phi5, sum_pm, val5]
  norm_num
  ring

theorem Phi5_ftfffftfft (g : ℤ → ℝ) :
    Phi5 g 0 1 0 0 0 0 1 0 0 1 =
      2 * g 82 + 4 * g 118 + 8 * g 126 + 10 * g 154 + 2 * g 162 + 4 * g 190 := by
  simp only [Phi5, sum_pm, val5]
  norm_num
  ring

theorem Phi5_ftfffftfff (g : ℤ → ℝ) :
    Phi5 g 0 1 0 0 0 0 1 0 0 0 =
      4 * g 100 + 2 * g 108 + 8 * g 136 + 8 * g 144 + 8 * g 172 := by
  simp only [Phi5, sum_pm, val5]
  norm_num
  ring

theorem Phi5_ftfffffttt (g : ℤ → ℝ) :
    Phi5 g 0 1 0 0 0 0 0 1 1 1 =
      2 * g 72 + 2 * g 100 + 2 * g 108 + 8 * g 136 + 4 * g 144 + 10 * g 172 + 2 * g 180 := by
  simp only [Phi5, sum_pm, val5]
  norm_num
  ring

theorem Phi5_ftfffffttf (g : ℤ → ℝ) :
    Phi5 g 0 1 0 0 0 0 0 1 1 0 =
      2 * g 90 + 6 * g 118 + 6 * g 126 + 12 * g 154 + 2 * g 190 + 2 * g 198 := by
  simp only [Phi5, sum_pm, val5]
  norm_num
  ring

theorem Phi5_ftffffftft (g : ℤ → ℝ) :
    Phi5 g 0 1 0 0 0 0 0 1 0 1 =
      2 * g 90 + 8 * g 118 + 4 * g 126 + 8 * g 154 + 4 * g 162 + 4 * g 190 := by
  simp only [Phi5, sum_pm, val5]
  norm_num
  ring

theorem Phi5_ftffffftff (g : ℤ → ℝ) :
    Phi5 g 0 1 0 0 0 0 0 1 0 0 =
      2 * g 100 + 4 * g 108 + 12 * g 136 + 4 * g 144 + 6 * g 172 + 2 * g 180 := by
  simp only [Phi5, sum_pm, val5]
  norm_num
  ring

theorem Phi5_ftfffffftt (g : ℤ → ℝ) :
    Phi5 g 0 1 0 0 0 0 0 0 1 1 =
      2 * g 90 + 8 * g 118 + 4 * g 126 + 8 * g 154 + 4 * g 162 + 4 * g 190 := by
  simp only [Phi5, sum_pm, val5]
  norm_num
  ring

theorem Phi5_ftfffffftf (g : ℤ → ℝ) :
    Phi5 g 0 1 0 0 0 0 0 0 1 0 =
      2 * g 100 + 4 * g 108 + 12 * g 136 + 4 * g 144 + 6 * g 172 + 2 * g 180 := by
  simp only [Phi5, sum_pm, val5]
  norm_num
  ring

theorem Phi5_ftffffffft (g : ℤ → ℝ) :
    Phi5 g 0 1 0 0 0 0 0 0 0 1 =
      4 * g 100 + 2 * g 108 + 8 * g 136 + 8 * g 144 + 8 * g 172 := by
  simp only [Phi5, sum_pm, val5]
  norm_num
  ring

theorem Phi5_ftffffffff (g : ℤ → ℝ) :
    Phi5 g 0 1 0 0 0 0 0 0 0 0 =
      8 * g 118 + 6 * g 126 + 12 * g 154 + 4 * g 162 := by
  simp only [Phi5, sum_pm, val5]
  norm_num
  ring

end Conway99LP.L5
