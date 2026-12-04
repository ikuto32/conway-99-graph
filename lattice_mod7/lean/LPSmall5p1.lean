import Mathlib
import ShortVector
import LPDefs
import LPSmall4a
import LPSmall5a

/-!
# Layer 5 of the signed vectors: the 30 sign patterns on each adjacency pattern (1/4)

`Phi5_x…x` (`x = t/f` for the pairs `ab, ac, ad, ae, bc, bd, be, cd, ce, de`; `t` = adjacent)
evaluates `Phi5 g x1 … x10`, the sum of `g (135 - 18 * ∑ ε_u ε_v + (∑ ε)²)` over the 30
non-constant sign vectors `ε`, at an adjacency pattern.  (Generated file.)
-/

namespace Conway99LP.L5

open Conway99LP.L4

theorem Phi5_tttttttttt (g : ℤ → ℝ) :
    Phi5 g 1 1 1 1 1 1 1 1 1 1 =
      10 * g 108 + 20 * g 172 := by
  simp only [Phi5, sum_pm, val5]
  norm_num
  ring

theorem Phi5_tttttttttf (g : ℤ → ℝ) :
    Phi5 g 1 1 1 1 1 1 1 1 1 0 =
      4 * g 90 + 6 * g 126 + 12 * g 154 + 8 * g 190 := by
  simp only [Phi5, sum_pm, val5]
  norm_num
  ring

theorem Phi5_ttttttttft (g : ℤ → ℝ) :
    Phi5 g 1 1 1 1 1 1 1 1 0 1 =
      4 * g 90 + 6 * g 126 + 12 * g 154 + 8 * g 190 := by
  simp only [Phi5, sum_pm, val5]
  norm_num
  ring

theorem Phi5_ttttttttff (g : ℤ → ℝ) :
    Phi5 g 1 1 1 1 1 1 1 1 0 0 =
      2 * g 72 + 4 * g 108 + 6 * g 136 + 4 * g 144 + 12 * g 172 + 2 * g 208 := by
  simp only [Phi5, sum_pm, val5]
  norm_num
  ring

theorem Phi5_tttttttftt (g : ℤ → ℝ) :
    Phi5 g 1 1 1 1 1 1 1 0 1 1 =
      4 * g 90 + 6 * g 126 + 12 * g 154 + 8 * g 190 := by
  simp only [Phi5, sum_pm, val5]
  norm_num
  ring

theorem Phi5_tttttttftf (g : ℤ → ℝ) :
    Phi5 g 1 1 1 1 1 1 1 0 1 0 =
      2 * g 72 + 4 * g 108 + 6 * g 136 + 4 * g 144 + 12 * g 172 + 2 * g 208 := by
  simp only [Phi5, sum_pm, val5]
  norm_num
  ring

theorem Phi5_tttttttfft (g : ℤ → ℝ) :
    Phi5 g 1 1 1 1 1 1 1 0 0 1 =
      2 * g 72 + 4 * g 108 + 6 * g 136 + 4 * g 144 + 12 * g 172 + 2 * g 208 := by
  simp only [Phi5, sum_pm, val5]
  norm_num
  ring

theorem Phi5_tttttttfff (g : ℤ → ℝ) :
    Phi5 g 1 1 1 1 1 1 1 0 0 0 =
      6 * g 90 + 18 * g 154 + 4 * g 162 + 2 * g 226 := by
  simp only [Phi5, sum_pm, val5]
  norm_num
  ring

theorem Phi5_ttttttfttt (g : ℤ → ℝ) :
    Phi5 g 1 1 1 1 1 1 0 1 1 1 =
      4 * g 90 + 6 * g 126 + 12 * g 154 + 8 * g 190 := by
  simp only [Phi5, sum_pm, val5]
  norm_num
  ring

theorem Phi5_ttttttfttf (g : ℤ → ℝ) :
    Phi5 g 1 1 1 1 1 1 0 1 1 0 =
      2 * g 72 + 4 * g 108 + 6 * g 136 + 4 * g 144 + 12 * g 172 + 2 * g 208 := by
  simp only [Phi5, sum_pm, val5]
  norm_num
  ring

theorem Phi5_ttttttftft (g : ℤ → ℝ) :
    Phi5 g 1 1 1 1 1 1 0 1 0 1 =
      2 * g 72 + 4 * g 108 + 6 * g 136 + 4 * g 144 + 12 * g 172 + 2 * g 208 := by
  simp only [Phi5, sum_pm, val5]
  norm_num
  ring

theorem Phi5_ttttttftff (g : ℤ → ℝ) :
    Phi5 g 1 1 1 1 1 1 0 1 0 0 =
      2 * g 54 + 2 * g 118 + 6 * g 126 + 12 * g 154 + 2 * g 162 + 6 * g 190 := by
  simp only [Phi5, sum_pm, val5]
  norm_num
  ring

theorem Phi5_ttttttfftt (g : ℤ → ℝ) :
    Phi5 g 1 1 1 1 1 1 0 0 1 1 =
      8 * g 108 + 8 * g 136 + 2 * g 144 + 8 * g 172 + 4 * g 208 := by
  simp only [Phi5, sum_pm, val5]
  norm_num
  ring

theorem Phi5_ttttttfftf (g : ℤ → ℝ) :
    Phi5 g 1 1 1 1 1 1 0 0 1 0 =
      4 * g 90 + 4 * g 118 + 4 * g 126 + 8 * g 154 + 2 * g 162 + 8 * g 190 := by
  simp only [Phi5, sum_pm, val5]
  norm_num
  ring

theorem Phi5_ttttttffft (g : ℤ → ℝ) :
    Phi5 g 1 1 1 1 1 1 0 0 0 1 =
      4 * g 90 + 4 * g 118 + 4 * g 126 + 8 * g 154 + 2 * g 162 + 8 * g 190 := by
  simp only [Phi5, sum_pm, val5]
  norm_num
  ring

theorem Phi5_ttttttffff (g : ℤ → ℝ) :
    Phi5 g 1 1 1 1 1 1 0 0 0 0 =
      2 * g 72 + 4 * g 108 + 10 * g 136 + 2 * g 144 + 8 * g 172 + 2 * g 180 + 2 * g 208 := by
  simp only [Phi5, sum_pm, val5]
  norm_num
  ring

theorem Phi5_tttttftttt (g : ℤ → ℝ) :
    Phi5 g 1 1 1 1 1 0 1 1 1 1 =
      4 * g 90 + 6 * g 126 + 12 * g 154 + 8 * g 190 := by
  simp only [Phi5, sum_pm, val5]
  norm_num
  ring

theorem Phi5_tttttftttf (g : ℤ → ℝ) :
    Phi5 g 1 1 1 1 1 0 1 1 1 0 =
      2 * g 72 + 4 * g 108 + 6 * g 136 + 4 * g 144 + 12 * g 172 + 2 * g 208 := by
  simp only [Phi5, sum_pm, val5]
  norm_num
  ring

theorem Phi5_tttttfttft (g : ℤ → ℝ) :
    Phi5 g 1 1 1 1 1 0 1 1 0 1 =
      8 * g 108 + 8 * g 136 + 2 * g 144 + 8 * g 172 + 4 * g 208 := by
  simp only [Phi5, sum_pm, val5]
  norm_num
  ring

theorem Phi5_tttttfttff (g : ℤ → ℝ) :
    Phi5 g 1 1 1 1 1 0 1 1 0 0 =
      4 * g 90 + 4 * g 118 + 4 * g 126 + 8 * g 154 + 2 * g 162 + 8 * g 190 := by
  simp only [Phi5, sum_pm, val5]
  norm_num
  ring

theorem Phi5_tttttftftt (g : ℤ → ℝ) :
    Phi5 g 1 1 1 1 1 0 1 0 1 1 =
      2 * g 72 + 4 * g 108 + 6 * g 136 + 4 * g 144 + 12 * g 172 + 2 * g 208 := by
  simp only [Phi5, sum_pm, val5]
  norm_num
  ring

theorem Phi5_tttttftftf (g : ℤ → ℝ) :
    Phi5 g 1 1 1 1 1 0 1 0 1 0 =
      2 * g 54 + 2 * g 118 + 6 * g 126 + 12 * g 154 + 2 * g 162 + 6 * g 190 := by
  simp only [Phi5, sum_pm, val5]
  norm_num
  ring

theorem Phi5_tttttftfft (g : ℤ → ℝ) :
    Phi5 g 1 1 1 1 1 0 1 0 0 1 =
      4 * g 90 + 4 * g 118 + 4 * g 126 + 8 * g 154 + 2 * g 162 + 8 * g 190 := by
  simp only [Phi5, sum_pm, val5]
  norm_num
  ring

theorem Phi5_tttttftfff (g : ℤ → ℝ) :
    Phi5 g 1 1 1 1 1 0 1 0 0 0 =
      2 * g 72 + 4 * g 108 + 10 * g 136 + 2 * g 144 + 8 * g 172 + 2 * g 180 + 2 * g 208 := by
  simp only [Phi5, sum_pm, val5]
  norm_num
  ring

theorem Phi5_tttttffttt (g : ℤ → ℝ) :
    Phi5 g 1 1 1 1 1 0 0 1 1 1 =
      2 * g 72 + 4 * g 108 + 6 * g 136 + 4 * g 144 + 12 * g 172 + 2 * g 208 := by
  simp only [Phi5, sum_pm, val5]
  norm_num
  ring

theorem Phi5_tttttffttf (g : ℤ → ℝ) :
    Phi5 g 1 1 1 1 1 0 0 1 1 0 =
      6 * g 90 + 18 * g 154 + 4 * g 162 + 2 * g 226 := by
  simp only [Phi5, sum_pm, val5]
  norm_num
  ring

theorem Phi5_tttttfftft (g : ℤ → ℝ) :
    Phi5 g 1 1 1 1 1 0 0 1 0 1 =
      4 * g 90 + 4 * g 118 + 4 * g 126 + 8 * g 154 + 2 * g 162 + 8 * g 190 := by
  simp only [Phi5, sum_pm, val5]
  norm_num
  ring

theorem Phi5_tttttfftff (g : ℤ → ℝ) :
    Phi5 g 1 1 1 1 1 0 0 1 0 0 =
      2 * g 72 + 4 * g 108 + 10 * g 136 + 2 * g 144 + 8 * g 172 + 2 * g 180 + 2 * g 208 := by
  simp only [Phi5, sum_pm, val5]
  norm_num
  ring

theorem Phi5_tttttffftt (g : ℤ → ℝ) :
    Phi5 g 1 1 1 1 1 0 0 0 1 1 =
      4 * g 90 + 4 * g 118 + 4 * g 126 + 8 * g 154 + 2 * g 162 + 8 * g 190 := by
  simp only [Phi5, sum_pm, val5]
  norm_num
  ring

theorem Phi5_tttttffftf (g : ℤ → ℝ) :
    Phi5 g 1 1 1 1 1 0 0 0 1 0 =
      2 * g 72 + 4 * g 108 + 10 * g 136 + 2 * g 144 + 8 * g 172 + 2 * g 180 + 2 * g 208 := by
  simp only [Phi5, sum_pm, val5]
  norm_num
  ring

theorem Phi5_tttttfffft (g : ℤ → ℝ) :
    Phi5 g 1 1 1 1 1 0 0 0 0 1 =
      4 * g 100 + 8 * g 108 + 16 * g 172 + 2 * g 180 := by
  simp only [Phi5, sum_pm, val5]
  norm_num
  ring

theorem Phi5_tttttfffff (g : ℤ → ℝ) :
    Phi5 g 1 1 1 1 1 0 0 0 0 0 =
      4 * g 90 + 4 * g 118 + 4 * g 126 + 12 * g 154 + 4 * g 190 + 2 * g 198 := by
  simp only [Phi5, sum_pm, val5]
  norm_num
  ring

theorem Phi5_ttttfttttt (g : ℤ → ℝ) :
    Phi5 g 1 1 1 1 0 1 1 1 1 1 =
      4 * g 90 + 6 * g 126 + 12 * g 154 + 8 * g 190 := by
  simp only [Phi5, sum_pm, val5]
  norm_num
  ring

theorem Phi5_ttttfttttf (g : ℤ → ℝ) :
    Phi5 g 1 1 1 1 0 1 1 1 1 0 =
      8 * g 108 + 8 * g 136 + 2 * g 144 + 8 * g 172 + 4 * g 208 := by
  simp only [Phi5, sum_pm, val5]
  norm_num
  ring

theorem Phi5_ttttftttft (g : ℤ → ℝ) :
    Phi5 g 1 1 1 1 0 1 1 1 0 1 =
      2 * g 72 + 4 * g 108 + 6 * g 136 + 4 * g 144 + 12 * g 172 + 2 * g 208 := by
  simp only [Phi5, sum_pm, val5]
  norm_num
  ring

theorem Phi5_ttttftttff (g : ℤ → ℝ) :
    Phi5 g 1 1 1 1 0 1 1 1 0 0 =
      4 * g 90 + 4 * g 118 + 4 * g 126 + 8 * g 154 + 2 * g 162 + 8 * g 190 := by
  simp only [Phi5, sum_pm, val5]
  norm_num
  ring

theorem Phi5_ttttfttftt (g : ℤ → ℝ) :
    Phi5 g 1 1 1 1 0 1 1 0 1 1 =
      2 * g 72 + 4 * g 108 + 6 * g 136 + 4 * g 144 + 12 * g 172 + 2 * g 208 := by
  simp only [Phi5, sum_pm, val5]
  norm_num
  ring

theorem Phi5_ttttfttftf (g : ℤ → ℝ) :
    Phi5 g 1 1 1 1 0 1 1 0 1 0 =
      4 * g 90 + 4 * g 118 + 4 * g 126 + 8 * g 154 + 2 * g 162 + 8 * g 190 := by
  simp only [Phi5, sum_pm, val5]
  norm_num
  ring

theorem Phi5_ttttfttfft (g : ℤ → ℝ) :
    Phi5 g 1 1 1 1 0 1 1 0 0 1 =
      2 * g 54 + 2 * g 118 + 6 * g 126 + 12 * g 154 + 2 * g 162 + 6 * g 190 := by
  simp only [Phi5, sum_pm, val5]
  norm_num
  ring

theorem Phi5_ttttfttfff (g : ℤ → ℝ) :
    Phi5 g 1 1 1 1 0 1 1 0 0 0 =
      2 * g 72 + 4 * g 108 + 10 * g 136 + 2 * g 144 + 8 * g 172 + 2 * g 180 + 2 * g 208 := by
  simp only [Phi5, sum_pm, val5]
  norm_num
  ring

theorem Phi5_ttttftfttt (g : ℤ → ℝ) :
    Phi5 g 1 1 1 1 0 1 0 1 1 1 =
      2 * g 72 + 4 * g 108 + 6 * g 136 + 4 * g 144 + 12 * g 172 + 2 * g 208 := by
  simp only [Phi5, sum_pm, val5]
  norm_num
  ring

theorem Phi5_ttttftfttf (g : ℤ → ℝ) :
    Phi5 g 1 1 1 1 0 1 0 1 1 0 =
      4 * g 90 + 4 * g 118 + 4 * g 126 + 8 * g 154 + 2 * g 162 + 8 * g 190 := by
  simp only [Phi5, sum_pm, val5]
  norm_num
  ring

theorem Phi5_ttttftftft (g : ℤ → ℝ) :
    Phi5 g 1 1 1 1 0 1 0 1 0 1 =
      6 * g 90 + 18 * g 154 + 4 * g 162 + 2 * g 226 := by
  simp only [Phi5, sum_pm, val5]
  norm_num
  ring

theorem Phi5_ttttftftff (g : ℤ → ℝ) :
    Phi5 g 1 1 1 1 0 1 0 1 0 0 =
      2 * g 72 + 4 * g 108 + 10 * g 136 + 2 * g 144 + 8 * g 172 + 2 * g 180 + 2 * g 208 := by
  simp only [Phi5, sum_pm, val5]
  norm_num
  ring

theorem Phi5_ttttftfftt (g : ℤ → ℝ) :
    Phi5 g 1 1 1 1 0 1 0 0 1 1 =
      4 * g 90 + 4 * g 118 + 4 * g 126 + 8 * g 154 + 2 * g 162 + 8 * g 190 := by
  simp only [Phi5, sum_pm, val5]
  norm_num
  ring

theorem Phi5_ttttftfftf (g : ℤ → ℝ) :
    Phi5 g 1 1 1 1 0 1 0 0 1 0 =
      4 * g 100 + 8 * g 108 + 16 * g 172 + 2 * g 180 := by
  simp only [Phi5, sum_pm, val5]
  norm_num
  ring

theorem Phi5_ttttftffft (g : ℤ → ℝ) :
    Phi5 g 1 1 1 1 0 1 0 0 0 1 =
      2 * g 72 + 4 * g 108 + 10 * g 136 + 2 * g 144 + 8 * g 172 + 2 * g 180 + 2 * g 208 := by
  simp only [Phi5, sum_pm, val5]
  norm_num
  ring

theorem Phi5_ttttftffff (g : ℤ → ℝ) :
    Phi5 g 1 1 1 1 0 1 0 0 0 0 =
      4 * g 90 + 4 * g 118 + 4 * g 126 + 12 * g 154 + 4 * g 190 + 2 * g 198 := by
  simp only [Phi5, sum_pm, val5]
  norm_num
  ring

theorem Phi5_ttttfftttt (g : ℤ → ℝ) :
    Phi5 g 1 1 1 1 0 0 1 1 1 1 =
      2 * g 72 + 4 * g 108 + 6 * g 136 + 4 * g 144 + 12 * g 172 + 2 * g 208 := by
  simp only [Phi5, sum_pm, val5]
  norm_num
  ring

theorem Phi5_ttttfftttf (g : ℤ → ℝ) :
    Phi5 g 1 1 1 1 0 0 1 1 1 0 =
      4 * g 90 + 4 * g 118 + 4 * g 126 + 8 * g 154 + 2 * g 162 + 8 * g 190 := by
  simp only [Phi5, sum_pm, val5]
  norm_num
  ring

theorem Phi5_ttttffttft (g : ℤ → ℝ) :
    Phi5 g 1 1 1 1 0 0 1 1 0 1 =
      4 * g 90 + 4 * g 118 + 4 * g 126 + 8 * g 154 + 2 * g 162 + 8 * g 190 := by
  simp only [Phi5, sum_pm, val5]
  norm_num
  ring

theorem Phi5_ttttffttff (g : ℤ → ℝ) :
    Phi5 g 1 1 1 1 0 0 1 1 0 0 =
      4 * g 100 + 8 * g 108 + 16 * g 172 + 2 * g 180 := by
  simp only [Phi5, sum_pm, val5]
  norm_num
  ring

theorem Phi5_ttttfftftt (g : ℤ → ℝ) :
    Phi5 g 1 1 1 1 0 0 1 0 1 1 =
      6 * g 90 + 18 * g 154 + 4 * g 162 + 2 * g 226 := by
  simp only [Phi5, sum_pm, val5]
  norm_num
  ring

theorem Phi5_ttttfftftf (g : ℤ → ℝ) :
    Phi5 g 1 1 1 1 0 0 1 0 1 0 =
      2 * g 72 + 4 * g 108 + 10 * g 136 + 2 * g 144 + 8 * g 172 + 2 * g 180 + 2 * g 208 := by
  simp only [Phi5, sum_pm, val5]
  norm_num
  ring

theorem Phi5_ttttfftfft (g : ℤ → ℝ) :
    Phi5 g 1 1 1 1 0 0 1 0 0 1 =
      2 * g 72 + 4 * g 108 + 10 * g 136 + 2 * g 144 + 8 * g 172 + 2 * g 180 + 2 * g 208 := by
  simp only [Phi5, sum_pm, val5]
  norm_num
  ring

theorem Phi5_ttttfftfff (g : ℤ → ℝ) :
    Phi5 g 1 1 1 1 0 0 1 0 0 0 =
      4 * g 90 + 4 * g 118 + 4 * g 126 + 12 * g 154 + 4 * g 190 + 2 * g 198 := by
  simp only [Phi5, sum_pm, val5]
  norm_num
  ring

theorem Phi5_ttttfffttt (g : ℤ → ℝ) :
    Phi5 g 1 1 1 1 0 0 0 1 1 1 =
      2 * g 54 + 2 * g 118 + 6 * g 126 + 12 * g 154 + 2 * g 162 + 6 * g 190 := by
  simp only [Phi5, sum_pm, val5]
  norm_num
  ring

theorem Phi5_ttttfffttf (g : ℤ → ℝ) :
    Phi5 g 1 1 1 1 0 0 0 1 1 0 =
      2 * g 72 + 4 * g 108 + 10 * g 136 + 2 * g 144 + 8 * g 172 + 2 * g 180 + 2 * g 208 := by
  simp only [Phi5, sum_pm, val5]
  norm_num
  ring

theorem Phi5_ttttffftft (g : ℤ → ℝ) :
    Phi5 g 1 1 1 1 0 0 0 1 0 1 =
      2 * g 72 + 4 * g 108 + 10 * g 136 + 2 * g 144 + 8 * g 172 + 2 * g 180 + 2 * g 208 := by
  simp only [Phi5, sum_pm, val5]
  norm_num
  ring

theorem Phi5_ttttffftff (g : ℤ → ℝ) :
    Phi5 g 1 1 1 1 0 0 0 1 0 0 =
      4 * g 90 + 4 * g 118 + 4 * g 126 + 12 * g 154 + 4 * g 190 + 2 * g 198 := by
  simp only [Phi5, sum_pm, val5]
  norm_num
  ring

theorem Phi5_ttttfffftt (g : ℤ → ℝ) :
    Phi5 g 1 1 1 1 0 0 0 0 1 1 =
      2 * g 72 + 4 * g 108 + 10 * g 136 + 2 * g 144 + 8 * g 172 + 2 * g 180 + 2 * g 208 := by
  simp only [Phi5, sum_pm, val5]
  norm_num
  ring

theorem Phi5_ttttfffftf (g : ℤ → ℝ) :
    Phi5 g 1 1 1 1 0 0 0 0 1 0 =
      4 * g 90 + 4 * g 118 + 4 * g 126 + 12 * g 154 + 4 * g 190 + 2 * g 198 := by
  simp only [Phi5, sum_pm, val5]
  norm_num
  ring

theorem Phi5_ttttffffft (g : ℤ → ℝ) :
    Phi5 g 1 1 1 1 0 0 0 0 0 1 =
      4 * g 90 + 4 * g 118 + 4 * g 126 + 12 * g 154 + 4 * g 190 + 2 * g 198 := by
  simp only [Phi5, sum_pm, val5]
  norm_num
  ring

theorem Phi5_ttttffffff (g : ℤ → ℝ) :
    Phi5 g 1 1 1 1 0 0 0 0 0 0 =
      8 * g 108 + 12 * g 136 + 8 * g 172 + 2 * g 216 := by
  simp only [Phi5, sum_pm, val5]
  norm_num
  ring

theorem Phi5_tttftttttt (g : ℤ → ℝ) :
    Phi5 g 1 1 1 0 1 1 1 1 1 1 =
      4 * g 90 + 6 * g 126 + 12 * g 154 + 8 * g 190 := by
  simp only [Phi5, sum_pm, val5]
  norm_num
  ring

theorem Phi5_tttftttttf (g : ℤ → ℝ) :
    Phi5 g 1 1 1 0 1 1 1 1 1 0 =
      2 * g 72 + 4 * g 108 + 6 * g 136 + 4 * g 144 + 12 * g 172 + 2 * g 208 := by
  simp only [Phi5, sum_pm, val5]
  norm_num
  ring

theorem Phi5_tttfttttft (g : ℤ → ℝ) :
    Phi5 g 1 1 1 0 1 1 1 1 0 1 =
      2 * g 72 + 4 * g 108 + 6 * g 136 + 4 * g 144 + 12 * g 172 + 2 * g 208 := by
  simp only [Phi5, sum_pm, val5]
  norm_num
  ring

theorem Phi5_tttfttttff (g : ℤ → ℝ) :
    Phi5 g 1 1 1 0 1 1 1 1 0 0 =
      2 * g 54 + 2 * g 118 + 6 * g 126 + 12 * g 154 + 2 * g 162 + 6 * g 190 := by
  simp only [Phi5, sum_pm, val5]
  norm_num
  ring

theorem Phi5_tttftttftt (g : ℤ → ℝ) :
    Phi5 g 1 1 1 0 1 1 1 0 1 1 =
      8 * g 108 + 8 * g 136 + 2 * g 144 + 8 * g 172 + 4 * g 208 := by
  simp only [Phi5, sum_pm, val5]
  norm_num
  ring

theorem Phi5_tttftttftf (g : ℤ → ℝ) :
    Phi5 g 1 1 1 0 1 1 1 0 1 0 =
      4 * g 90 + 4 * g 118 + 4 * g 126 + 8 * g 154 + 2 * g 162 + 8 * g 190 := by
  simp only [Phi5, sum_pm, val5]
  norm_num
  ring

theorem Phi5_tttftttfft (g : ℤ → ℝ) :
    Phi5 g 1 1 1 0 1 1 1 0 0 1 =
      4 * g 90 + 4 * g 118 + 4 * g 126 + 8 * g 154 + 2 * g 162 + 8 * g 190 := by
  simp only [Phi5, sum_pm, val5]
  norm_num
  ring

theorem Phi5_tttftttfff (g : ℤ → ℝ) :
    Phi5 g 1 1 1 0 1 1 1 0 0 0 =
      2 * g 72 + 4 * g 108 + 10 * g 136 + 2 * g 144 + 8 * g 172 + 2 * g 180 + 2 * g 208 := by
  simp only [Phi5, sum_pm, val5]
  norm_num
  ring

theorem Phi5_tttfttfttt (g : ℤ → ℝ) :
    Phi5 g 1 1 1 0 1 1 0 1 1 1 =
      2 * g 72 + 4 * g 108 + 6 * g 136 + 4 * g 144 + 12 * g 172 + 2 * g 208 := by
  simp only [Phi5, sum_pm, val5]
  norm_num
  ring

theorem Phi5_tttfttfttf (g : ℤ → ℝ) :
    Phi5 g 1 1 1 0 1 1 0 1 1 0 =
      2 * g 54 + 2 * g 118 + 6 * g 126 + 12 * g 154 + 2 * g 162 + 6 * g 190 := by
  simp only [Phi5, sum_pm, val5]
  norm_num
  ring

theorem Phi5_tttfttftft (g : ℤ → ℝ) :
    Phi5 g 1 1 1 0 1 1 0 1 0 1 =
      2 * g 54 + 2 * g 118 + 6 * g 126 + 12 * g 154 + 2 * g 162 + 6 * g 190 := by
  simp only [Phi5, sum_pm, val5]
  norm_num
  ring

theorem Phi5_tttfttftff (g : ℤ → ℝ) :
    Phi5 g 1 1 1 0 1 1 0 1 0 0 =
      2 * g 36 + 8 * g 136 + 8 * g 144 + 12 * g 172 := by
  simp only [Phi5, sum_pm, val5]
  norm_num
  ring

theorem Phi5_tttfttfftt (g : ℤ → ℝ) :
    Phi5 g 1 1 1 0 1 1 0 0 1 1 =
      2 * g 90 + 4 * g 118 + 8 * g 126 + 10 * g 154 + 4 * g 190 + 2 * g 226 := by
  simp only [Phi5, sum_pm, val5]
  norm_num
  ring

theorem Phi5_tttfttfftf (g : ℤ → ℝ) :
    Phi5 g 1 1 1 0 1 1 0 0 1 0 =
      2 * g 72 + 2 * g 100 + 2 * g 108 + 6 * g 136 + 6 * g 144 + 10 * g 172 + 2 * g 208 := by
  simp only [Phi5, sum_pm, val5]
  norm_num
  ring

theorem Phi5_tttfttffft (g : ℤ → ℝ) :
    Phi5 g 1 1 1 0 1 1 0 0 0 1 =
      2 * g 72 + 2 * g 100 + 2 * g 108 + 6 * g 136 + 6 * g 144 + 10 * g 172 + 2 * g 208 := by
  simp only [Phi5, sum_pm, val5]
  norm_num
  ring

theorem Phi5_tttfttffff (g : ℤ → ℝ) :
    Phi5 g 1 1 1 0 1 1 0 0 0 0 =
      2 * g 54 + 4 * g 118 + 4 * g 126 + 12 * g 154 + 4 * g 162 + 4 * g 190 := by
  simp only [Phi5, sum_pm, val5]
  norm_num
  ring

theorem Phi5_tttftftttt (g : ℤ → ℝ) :
    Phi5 g 1 1 1 0 1 0 1 1 1 1 =
      8 * g 108 + 8 * g 136 + 2 * g 144 + 8 * g 172 + 4 * g 208 := by
  simp only [Phi5, sum_pm, val5]
  norm_num
  ring

theorem Phi5_tttftftttf (g : ℤ → ℝ) :
    Phi5 g 1 1 1 0 1 0 1 1 1 0 =
      4 * g 90 + 4 * g 118 + 4 * g 126 + 8 * g 154 + 2 * g 162 + 8 * g 190 := by
  simp only [Phi5, sum_pm, val5]
  norm_num
  ring

theorem Phi5_tttftfttft (g : ℤ → ℝ) :
    Phi5 g 1 1 1 0 1 0 1 1 0 1 =
      2 * g 90 + 4 * g 118 + 8 * g 126 + 10 * g 154 + 4 * g 190 + 2 * g 226 := by
  simp only [Phi5, sum_pm, val5]
  norm_num
  ring

theorem Phi5_tttftfttff (g : ℤ → ℝ) :
    Phi5 g 1 1 1 0 1 0 1 1 0 0 =
      2 * g 72 + 2 * g 100 + 2 * g 108 + 6 * g 136 + 6 * g 144 + 10 * g 172 + 2 * g 208 := by
  simp only [Phi5, sum_pm, val5]
  norm_num
  ring

theorem Phi5_tttftftftt (g : ℤ → ℝ) :
    Phi5 g 1 1 1 0 1 0 1 0 1 1 =
      2 * g 90 + 4 * g 118 + 8 * g 126 + 10 * g 154 + 4 * g 190 + 2 * g 226 := by
  simp only [Phi5, sum_pm, val5]
  norm_num
  ring

theorem Phi5_tttftftftf (g : ℤ → ℝ) :
    Phi5 g 1 1 1 0 1 0 1 0 1 0 =
      2 * g 72 + 2 * g 100 + 2 * g 108 + 6 * g 136 + 6 * g 144 + 10 * g 172 + 2 * g 208 := by
  simp only [Phi5, sum_pm, val5]
  norm_num
  ring

theorem Phi5_tttftftfft (g : ℤ → ℝ) :
    Phi5 g 1 1 1 0 1 0 1 0 0 1 =
      2 * g 100 + 6 * g 108 + 8 * g 136 + 4 * g 144 + 6 * g 172 + 4 * g 208 := by
  simp only [Phi5, sum_pm, val5]
  norm_num
  ring

theorem Phi5_tttftftfff (g : ℤ → ℝ) :
    Phi5 g 1 1 1 0 1 0 1 0 0 0 =
      4 * g 90 + 6 * g 118 + 2 * g 126 + 8 * g 154 + 4 * g 162 + 6 * g 190 := by
  simp only [Phi5, sum_pm, val5]
  norm_num
  ring

theorem Phi5_tttftffttt (g : ℤ → ℝ) :
    Phi5 g 1 1 1 0 1 0 0 1 1 1 =
      4 * g 90 + 4 * g 118 + 4 * g 126 + 8 * g 154 + 2 * g 162 + 8 * g 190 := by
  simp only [Phi5, sum_pm, val5]
  norm_num
  ring

theorem Phi5_tttftffttf (g : ℤ → ℝ) :
    Phi5 g 1 1 1 0 1 0 0 1 1 0 =
      2 * g 72 + 4 * g 108 + 10 * g 136 + 2 * g 144 + 8 * g 172 + 2 * g 180 + 2 * g 208 := by
  simp only [Phi5, sum_pm, val5]
  norm_num
  ring

theorem Phi5_tttftfftft (g : ℤ → ℝ) :
    Phi5 g 1 1 1 0 1 0 0 1 0 1 =
      2 * g 72 + 2 * g 100 + 2 * g 108 + 6 * g 136 + 6 * g 144 + 10 * g 172 + 2 * g 208 := by
  simp only [Phi5, sum_pm, val5]
  norm_num
  ring

theorem Phi5_tttftfftff (g : ℤ → ℝ) :
    Phi5 g 1 1 1 0 1 0 0 1 0 0 =
      2 * g 54 + 4 * g 118 + 4 * g 126 + 12 * g 154 + 4 * g 162 + 4 * g 190 := by
  simp only [Phi5, sum_pm, val5]
  norm_num
  ring

theorem Phi5_tttftffftt (g : ℤ → ℝ) :
    Phi5 g 1 1 1 0 1 0 0 0 1 1 =
      2 * g 100 + 6 * g 108 + 8 * g 136 + 4 * g 144 + 6 * g 172 + 4 * g 208 := by
  simp only [Phi5, sum_pm, val5]
  norm_num
  ring

theorem Phi5_tttftffftf (g : ℤ → ℝ) :
    Phi5 g 1 1 1 0 1 0 0 0 1 0 =
      4 * g 90 + 6 * g 118 + 2 * g 126 + 8 * g 154 + 4 * g 162 + 6 * g 190 := by
  simp only [Phi5, sum_pm, val5]
  norm_num
  ring

theorem Phi5_tttftfffft (g : ℤ → ℝ) :
    Phi5 g 1 1 1 0 1 0 0 0 0 1 =
      2 * g 82 + 2 * g 90 + 2 * g 118 + 6 * g 126 + 10 * g 154 + 2 * g 162 + 6 * g 190 := by
  simp only [Phi5, sum_pm, val5]
  norm_num
  ring

theorem Phi5_tttftfffff (g : ℤ → ℝ) :
    Phi5 g 1 1 1 0 1 0 0 0 0 0 =
      2 * g 72 + 2 * g 100 + 2 * g 108 + 8 * g 136 + 4 * g 144 + 10 * g 172 + 2 * g 180 := by
  simp only [Phi5, sum_pm, val5]
  norm_num
  ring

theorem Phi5_tttffttttt (g : ℤ → ℝ) :
    Phi5 g 1 1 1 0 0 1 1 1 1 1 =
      8 * g 108 + 8 * g 136 + 2 * g 144 + 8 * g 172 + 4 * g 208 := by
  simp only [Phi5, sum_pm, val5]
  norm_num
  ring

theorem Phi5_tttffttttf (g : ℤ → ℝ) :
    Phi5 g 1 1 1 0 0 1 1 1 1 0 =
      2 * g 90 + 4 * g 118 + 8 * g 126 + 10 * g 154 + 4 * g 190 + 2 * g 226 := by
  simp only [Phi5, sum_pm, val5]
  norm_num
  ring

theorem Phi5_tttfftttft (g : ℤ → ℝ) :
    Phi5 g 1 1 1 0 0 1 1 1 0 1 =
      4 * g 90 + 4 * g 118 + 4 * g 126 + 8 * g 154 + 2 * g 162 + 8 * g 190 := by
  simp only [Phi5, sum_pm, val5]
  norm_num
  ring

theorem Phi5_tttfftttff (g : ℤ → ℝ) :
    Phi5 g 1 1 1 0 0 1 1 1 0 0 =
      2 * g 72 + 2 * g 100 + 2 * g 108 + 6 * g 136 + 6 * g 144 + 10 * g 172 + 2 * g 208 := by
  simp only [Phi5, sum_pm, val5]
  norm_num
  ring

theorem Phi5_tttffttftt (g : ℤ → ℝ) :
    Phi5 g 1 1 1 0 0 1 1 0 1 1 =
      2 * g 90 + 4 * g 118 + 8 * g 126 + 10 * g 154 + 4 * g 190 + 2 * g 226 := by
  simp only [Phi5, sum_pm, val5]
  norm_num
  ring

theorem Phi5_tttffttftf (g : ℤ → ℝ) :
    Phi5 g 1 1 1 0 0 1 1 0 1 0 =
      2 * g 100 + 6 * g 108 + 8 * g 136 + 4 * g 144 + 6 * g 172 + 4 * g 208 := by
  simp only [Phi5, sum_pm, val5]
  norm_num
  ring

theorem Phi5_tttffttfft (g : ℤ → ℝ) :
    Phi5 g 1 1 1 0 0 1 1 0 0 1 =
      2 * g 72 + 2 * g 100 + 2 * g 108 + 6 * g 136 + 6 * g 144 + 10 * g 172 + 2 * g 208 := by
  simp only [Phi5, sum_pm, val5]
  norm_num
  ring

theorem Phi5_tttffttfff (g : ℤ → ℝ) :
    Phi5 g 1 1 1 0 0 1 1 0 0 0 =
      4 * g 90 + 6 * g 118 + 2 * g 126 + 8 * g 154 + 4 * g 162 + 6 * g 190 := by
  simp only [Phi5, sum_pm, val5]
  norm_num
  ring

theorem Phi5_tttfftfttt (g : ℤ → ℝ) :
    Phi5 g 1 1 1 0 0 1 0 1 1 1 =
      4 * g 90 + 4 * g 118 + 4 * g 126 + 8 * g 154 + 2 * g 162 + 8 * g 190 := by
  simp only [Phi5, sum_pm, val5]
  norm_num
  ring

theorem Phi5_tttfftfttf (g : ℤ → ℝ) :
    Phi5 g 1 1 1 0 0 1 0 1 1 0 =
      2 * g 72 + 2 * g 100 + 2 * g 108 + 6 * g 136 + 6 * g 144 + 10 * g 172 + 2 * g 208 := by
  simp only [Phi5, sum_pm, val5]
  norm_num
  ring

theorem Phi5_tttfftftft (g : ℤ → ℝ) :
    Phi5 g 1 1 1 0 0 1 0 1 0 1 =
      2 * g 72 + 4 * g 108 + 10 * g 136 + 2 * g 144 + 8 * g 172 + 2 * g 180 + 2 * g 208 := by
  simp only [Phi5, sum_pm, val5]
  norm_num
  ring

theorem Phi5_tttfftftff (g : ℤ → ℝ) :
    Phi5 g 1 1 1 0 0 1 0 1 0 0 =
      2 * g 54 + 4 * g 118 + 4 * g 126 + 12 * g 154 + 4 * g 162 + 4 * g 190 := by
  simp only [Phi5, sum_pm, val5]
  norm_num
  ring

theorem Phi5_tttfftfftt (g : ℤ → ℝ) :
    Phi5 g 1 1 1 0 0 1 0 0 1 1 =
      2 * g 100 + 6 * g 108 + 8 * g 136 + 4 * g 144 + 6 * g 172 + 4 * g 208 := by
  simp only [Phi5, sum_pm, val5]
  norm_num
  ring

theorem Phi5_tttfftfftf (g : ℤ → ℝ) :
    Phi5 g 1 1 1 0 0 1 0 0 1 0 =
      2 * g 82 + 2 * g 90 + 2 * g 118 + 6 * g 126 + 10 * g 154 + 2 * g 162 + 6 * g 190 := by
  simp only [Phi5, sum_pm, val5]
  norm_num
  ring

theorem Phi5_tttfftffft (g : ℤ → ℝ) :
    Phi5 g 1 1 1 0 0 1 0 0 0 1 =
      4 * g 90 + 6 * g 118 + 2 * g 126 + 8 * g 154 + 4 * g 162 + 6 * g 190 := by
  simp only [Phi5, sum_pm, val5]
  norm_num
  ring

theorem Phi5_tttfftffff (g : ℤ → ℝ) :
    Phi5 g 1 1 1 0 0 1 0 0 0 0 =
      2 * g 72 + 2 * g 100 + 2 * g 108 + 8 * g 136 + 4 * g 144 + 10 * g 172 + 2 * g 180 := by
  simp only [Phi5, sum_pm, val5]
  norm_num
  ring

theorem Phi5_tttffftttt (g : ℤ → ℝ) :
    Phi5 g 1 1 1 0 0 0 1 1 1 1 =
      2 * g 90 + 4 * g 118 + 8 * g 126 + 10 * g 154 + 4 * g 190 + 2 * g 226 := by
  simp only [Phi5, sum_pm, val5]
  norm_num
  ring

theorem Phi5_tttffftttf (g : ℤ → ℝ) :
    Phi5 g 1 1 1 0 0 0 1 1 1 0 =
      2 * g 100 + 6 * g 108 + 8 * g 136 + 4 * g 144 + 6 * g 172 + 4 * g 208 := by
  simp only [Phi5, sum_pm, val5]
  norm_num
  ring

theorem Phi5_tttfffttft (g : ℤ → ℝ) :
    Phi5 g 1 1 1 0 0 0 1 1 0 1 =
      2 * g 100 + 6 * g 108 + 8 * g 136 + 4 * g 144 + 6 * g 172 + 4 * g 208 := by
  simp only [Phi5, sum_pm, val5]
  norm_num
  ring

theorem Phi5_tttfffttff (g : ℤ → ℝ) :
    Phi5 g 1 1 1 0 0 0 1 1 0 0 =
      2 * g 82 + 2 * g 90 + 2 * g 118 + 6 * g 126 + 10 * g 154 + 2 * g 162 + 6 * g 190 := by
  simp only [Phi5, sum_pm, val5]
  norm_num
  ring

theorem Phi5_tttffftftt (g : ℤ → ℝ) :
    Phi5 g 1 1 1 0 0 0 1 0 1 1 =
      6 * g 108 + 12 * g 136 + 4 * g 144 + 6 * g 172 + 2 * g 244 := by
  simp only [Phi5, sum_pm, val5]
  norm_num
  ring

theorem Phi5_tttffftftf (g : ℤ → ℝ) :
    Phi5 g 1 1 1 0 0 0 1 0 1 0 =
      2 * g 90 + 6 * g 118 + 6 * g 126 + 10 * g 154 + 2 * g 162 + 2 * g 190 + 2 * g 226 := by
  simp only [Phi5, sum_pm, val5]
  norm_num
  ring

theorem Phi5_tttffftfft (g : ℤ → ℝ) :
    Phi5 g 1 1 1 0 0 0 1 0 0 1 =
      2 * g 90 + 6 * g 118 + 6 * g 126 + 10 * g 154 + 2 * g 162 + 2 * g 190 + 2 * g 226 := by
  simp only [Phi5, sum_pm, val5]
  norm_num
  ring

theorem Phi5_tttffftfff (g : ℤ → ℝ) :
    Phi5 g 1 1 1 0 0 0 1 0 0 0 =
      2 * g 100 + 6 * g 108 + 10 * g 136 + 2 * g 144 + 6 * g 172 + 2 * g 180 + 2 * g 208 := by
  simp only [Phi5, sum_pm, val5]
  norm_num
  ring

theorem Phi5_tttffffttt (g : ℤ → ℝ) :
    Phi5 g 1 1 1 0 0 0 0 1 1 1 =
      2 * g 72 + 2 * g 100 + 2 * g 108 + 6 * g 136 + 6 * g 144 + 10 * g 172 + 2 * g 208 := by
  simp only [Phi5, sum_pm, val5]
  norm_num
  ring

theorem Phi5_tttffffttf (g : ℤ → ℝ) :
    Phi5 g 1 1 1 0 0 0 0 1 1 0 =
      4 * g 90 + 6 * g 118 + 2 * g 126 + 8 * g 154 + 4 * g 162 + 6 * g 190 := by
  simp only [Phi5, sum_pm, val5]
  norm_num
  ring

theorem Phi5_tttfffftft (g : ℤ → ℝ) :
    Phi5 g 1 1 1 0 0 0 0 1 0 1 =
      4 * g 90 + 6 * g 118 + 2 * g 126 + 8 * g 154 + 4 * g 162 + 6 * g 190 := by
  simp only [Phi5, sum_pm, val5]
  norm_num
  ring

theorem Phi5_tttfffftff (g : ℤ → ℝ) :
    Phi5 g 1 1 1 0 0 0 0 1 0 0 =
      2 * g 72 + 2 * g 100 + 2 * g 108 + 8 * g 136 + 4 * g 144 + 10 * g 172 + 2 * g 180 := by
  simp only [Phi5, sum_pm, val5]
  norm_num
  ring

theorem Phi5_tttffffftt (g : ℤ → ℝ) :
    Phi5 g 1 1 1 0 0 0 0 0 1 1 =
      2 * g 90 + 6 * g 118 + 6 * g 126 + 10 * g 154 + 2 * g 162 + 2 * g 190 + 2 * g 226 := by
  simp only [Phi5, sum_pm, val5]
  norm_num
  ring

theorem Phi5_tttffffftf (g : ℤ → ℝ) :
    Phi5 g 1 1 1 0 0 0 0 0 1 0 =
      2 * g 100 + 6 * g 108 + 10 * g 136 + 2 * g 144 + 6 * g 172 + 2 * g 180 + 2 * g 208 := by
  simp only [Phi5, sum_pm, val5]
  norm_num
  ring

theorem Phi5_tttfffffft (g : ℤ → ℝ) :
    Phi5 g 1 1 1 0 0 0 0 0 0 1 =
      2 * g 100 + 6 * g 108 + 10 * g 136 + 2 * g 144 + 6 * g 172 + 2 * g 180 + 2 * g 208 := by
  simp only [Phi5, sum_pm, val5]
  norm_num
  ring

theorem Phi5_tttfffffff (g : ℤ → ℝ) :
    Phi5 g 1 1 1 0 0 0 0 0 0 0 =
      2 * g 90 + 6 * g 118 + 6 * g 126 + 12 * g 154 + 2 * g 190 + 2 * g 198 := by
  simp only [Phi5, sum_pm, val5]
  norm_num
  ring

theorem Phi5_ttfttttttt (g : ℤ → ℝ) :
    Phi5 g 1 1 0 1 1 1 1 1 1 1 =
      4 * g 90 + 6 * g 126 + 12 * g 154 + 8 * g 190 := by
  simp only [Phi5, sum_pm, val5]
  norm_num
  ring

theorem Phi5_ttfttttttf (g : ℤ → ℝ) :
    Phi5 g 1 1 0 1 1 1 1 1 1 0 =
      2 * g 72 + 4 * g 108 + 6 * g 136 + 4 * g 144 + 12 * g 172 + 2 * g 208 := by
  simp only [Phi5, sum_pm, val5]
  norm_num
  ring

theorem Phi5_ttftttttft (g : ℤ → ℝ) :
    Phi5 g 1 1 0 1 1 1 1 1 0 1 =
      8 * g 108 + 8 * g 136 + 2 * g 144 + 8 * g 172 + 4 * g 208 := by
  simp only [Phi5, sum_pm, val5]
  norm_num
  ring

theorem Phi5_ttftttttff (g : ℤ → ℝ) :
    Phi5 g 1 1 0 1 1 1 1 1 0 0 =
      4 * g 90 + 4 * g 118 + 4 * g 126 + 8 * g 154 + 2 * g 162 + 8 * g 190 := by
  simp only [Phi5, sum_pm, val5]
  norm_num
  ring

theorem Phi5_ttfttttftt (g : ℤ → ℝ) :
    Phi5 g 1 1 0 1 1 1 1 0 1 1 =
      2 * g 72 + 4 * g 108 + 6 * g 136 + 4 * g 144 + 12 * g 172 + 2 * g 208 := by
  simp only [Phi5, sum_pm, val5]
  norm_num
  ring

theorem Phi5_ttfttttftf (g : ℤ → ℝ) :
    Phi5 g 1 1 0 1 1 1 1 0 1 0 =
      2 * g 54 + 2 * g 118 + 6 * g 126 + 12 * g 154 + 2 * g 162 + 6 * g 190 := by
  simp only [Phi5, sum_pm, val5]
  norm_num
  ring

theorem Phi5_ttfttttfft (g : ℤ → ℝ) :
    Phi5 g 1 1 0 1 1 1 1 0 0 1 =
      4 * g 90 + 4 * g 118 + 4 * g 126 + 8 * g 154 + 2 * g 162 + 8 * g 190 := by
  simp only [Phi5, sum_pm, val5]
  norm_num
  ring

theorem Phi5_ttfttttfff (g : ℤ → ℝ) :
    Phi5 g 1 1 0 1 1 1 1 0 0 0 =
      2 * g 72 + 4 * g 108 + 10 * g 136 + 2 * g 144 + 8 * g 172 + 2 * g 180 + 2 * g 208 := by
  simp only [Phi5, sum_pm, val5]
  norm_num
  ring

theorem Phi5_ttftttfttt (g : ℤ → ℝ) :
    Phi5 g 1 1 0 1 1 1 0 1 1 1 =
      8 * g 108 + 8 * g 136 + 2 * g 144 + 8 * g 172 + 4 * g 208 := by
  simp only [Phi5, sum_pm, val5]
  norm_num
  ring

theorem Phi5_ttftttfttf (g : ℤ → ℝ) :
    Phi5 g 1 1 0 1 1 1 0 1 1 0 =
      4 * g 90 + 4 * g 118 + 4 * g 126 + 8 * g 154 + 2 * g 162 + 8 * g 190 := by
  simp only [Phi5, sum_pm, val5]
  norm_num
  ring

theorem Phi5_ttftttftft (g : ℤ → ℝ) :
    Phi5 g 1 1 0 1 1 1 0 1 0 1 =
      2 * g 90 + 4 * g 118 + 8 * g 126 + 10 * g 154 + 4 * g 190 + 2 * g 226 := by
  simp only [Phi5, sum_pm, val5]
  norm_num
  ring

theorem Phi5_ttftttftff (g : ℤ → ℝ) :
    Phi5 g 1 1 0 1 1 1 0 1 0 0 =
      2 * g 72 + 2 * g 100 + 2 * g 108 + 6 * g 136 + 6 * g 144 + 10 * g 172 + 2 * g 208 := by
  simp only [Phi5, sum_pm, val5]
  norm_num
  ring

theorem Phi5_ttftttfftt (g : ℤ → ℝ) :
    Phi5 g 1 1 0 1 1 1 0 0 1 1 =
      2 * g 90 + 4 * g 118 + 8 * g 126 + 10 * g 154 + 4 * g 190 + 2 * g 226 := by
  simp only [Phi5, sum_pm, val5]
  norm_num
  ring

theorem Phi5_ttftttfftf (g : ℤ → ℝ) :
    Phi5 g 1 1 0 1 1 1 0 0 1 0 =
      2 * g 72 + 2 * g 100 + 2 * g 108 + 6 * g 136 + 6 * g 144 + 10 * g 172 + 2 * g 208 := by
  simp only [Phi5, sum_pm, val5]
  norm_num
  ring

theorem Phi5_ttftttffft (g : ℤ → ℝ) :
    Phi5 g 1 1 0 1 1 1 0 0 0 1 =
      2 * g 100 + 6 * g 108 + 8 * g 136 + 4 * g 144 + 6 * g 172 + 4 * g 208 := by
  simp only [Phi5, sum_pm, val5]
  norm_num
  ring

theorem Phi5_ttftttffff (g : ℤ → ℝ) :
    Phi5 g 1 1 0 1 1 1 0 0 0 0 =
      4 * g 90 + 6 * g 118 + 2 * g 126 + 8 * g 154 + 4 * g 162 + 6 * g 190 := by
  simp only [Phi5, sum_pm, val5]
  norm_num
  ring

theorem Phi5_ttfttftttt (g : ℤ → ℝ) :
    Phi5 g 1 1 0 1 1 0 1 1 1 1 =
      2 * g 72 + 4 * g 108 + 6 * g 136 + 4 * g 144 + 12 * g 172 + 2 * g 208 := by
  simp only [Phi5, sum_pm, val5]
  norm_num
  ring

theorem Phi5_ttfttftttf (g : ℤ → ℝ) :
    Phi5 g 1 1 0 1 1 0 1 1 1 0 =
      2 * g 54 + 2 * g 118 + 6 * g 126 + 12 * g 154 + 2 * g 162 + 6 * g 190 := by
  simp only [Phi5, sum_pm, val5]
  norm_num
  ring

theorem Phi5_ttfttfttft (g : ℤ → ℝ) :
    Phi5 g 1 1 0 1 1 0 1 1 0 1 =
      2 * g 90 + 4 * g 118 + 8 * g 126 + 10 * g 154 + 4 * g 190 + 2 * g 226 := by
  simp only [Phi5, sum_pm, val5]
  norm_num
  ring

theorem Phi5_ttfttfttff (g : ℤ → ℝ) :
    Phi5 g 1 1 0 1 1 0 1 1 0 0 =
      2 * g 72 + 2 * g 100 + 2 * g 108 + 6 * g 136 + 6 * g 144 + 10 * g 172 + 2 * g 208 := by
  simp only [Phi5, sum_pm, val5]
  norm_num
  ring

theorem Phi5_ttfttftftt (g : ℤ → ℝ) :
    Phi5 g 1 1 0 1 1 0 1 0 1 1 =
      2 * g 54 + 2 * g 118 + 6 * g 126 + 12 * g 154 + 2 * g 162 + 6 * g 190 := by
  simp only [Phi5, sum_pm, val5]
  norm_num
  ring

theorem Phi5_ttfttftftf (g : ℤ → ℝ) :
    Phi5 g 1 1 0 1 1 0 1 0 1 0 =
      2 * g 36 + 8 * g 136 + 8 * g 144 + 12 * g 172 := by
  simp only [Phi5, sum_pm, val5]
  norm_num
  ring

theorem Phi5_ttfttftfft (g : ℤ → ℝ) :
    Phi5 g 1 1 0 1 1 0 1 0 0 1 =
      2 * g 72 + 2 * g 100 + 2 * g 108 + 6 * g 136 + 6 * g 144 + 10 * g 172 + 2 * g 208 := by
  simp only [Phi5, sum_pm, val5]
  norm_num
  ring

theorem Phi5_ttfttftfff (g : ℤ → ℝ) :
    Phi5 g 1 1 0 1 1 0 1 0 0 0 =
      2 * g 54 + 4 * g 118 + 4 * g 126 + 12 * g 154 + 4 * g 162 + 4 * g 190 := by
  simp only [Phi5, sum_pm, val5]
  norm_num
  ring

theorem Phi5_ttfttffttt (g : ℤ → ℝ) :
    Phi5 g 1 1 0 1 1 0 0 1 1 1 =
      4 * g 90 + 4 * g 118 + 4 * g 126 + 8 * g 154 + 2 * g 162 + 8 * g 190 := by
  simp only [Phi5, sum_pm, val5]
  norm_num
  ring

theorem Phi5_ttfttffttf (g : ℤ → ℝ) :
    Phi5 g 1 1 0 1 1 0 0 1 1 0 =
      2 * g 72 + 4 * g 108 + 10 * g 136 + 2 * g 144 + 8 * g 172 + 2 * g 180 + 2 * g 208 := by
  simp only [Phi5, sum_pm, val5]
  norm_num
  ring

theorem Phi5_ttfttfftft (g : ℤ → ℝ) :
    Phi5 g 1 1 0 1 1 0 0 1 0 1 =
      2 * g 100 + 6 * g 108 + 8 * g 136 + 4 * g 144 + 6 * g 172 + 4 * g 208 := by
  simp only [Phi5, sum_pm, val5]
  norm_num
  ring

theorem Phi5_ttfttfftff (g : ℤ → ℝ) :
    Phi5 g 1 1 0 1 1 0 0 1 0 0 =
      4 * g 90 + 6 * g 118 + 2 * g 126 + 8 * g 154 + 4 * g 162 + 6 * g 190 := by
  simp only [Phi5, sum_pm, val5]
  norm_num
  ring

theorem Phi5_ttfttffftt (g : ℤ → ℝ) :
    Phi5 g 1 1 0 1 1 0 0 0 1 1 =
      2 * g 72 + 2 * g 100 + 2 * g 108 + 6 * g 136 + 6 * g 144 + 10 * g 172 + 2 * g 208 := by
  simp only [Phi5, sum_pm, val5]
  norm_num
  ring

theorem Phi5_ttfttffftf (g : ℤ → ℝ) :
    Phi5 g 1 1 0 1 1 0 0 0 1 0 =
      2 * g 54 + 4 * g 118 + 4 * g 126 + 12 * g 154 + 4 * g 162 + 4 * g 190 := by
  simp only [Phi5, sum_pm, val5]
  norm_num
  ring

theorem Phi5_ttfttfffft (g : ℤ → ℝ) :
    Phi5 g 1 1 0 1 1 0 0 0 0 1 =
      2 * g 82 + 2 * g 90 + 2 * g 118 + 6 * g 126 + 10 * g 154 + 2 * g 162 + 6 * g 190 := by
  simp only [Phi5, sum_pm, val5]
  norm_num
  ring

theorem Phi5_ttfttfffff (g : ℤ → ℝ) :
    Phi5 g 1 1 0 1 1 0 0 0 0 0 =
      2 * g 72 + 2 * g 100 + 2 * g 108 + 8 * g 136 + 4 * g 144 + 10 * g 172 + 2 * g 180 := by
  simp only [Phi5, sum_pm, val5]
  norm_num
  ring

theorem Phi5_ttftfttttt (g : ℤ → ℝ) :
    Phi5 g 1 1 0 1 0 1 1 1 1 1 =
      8 * g 108 + 8 * g 136 + 2 * g 144 + 8 * g 172 + 4 * g 208 := by
  simp only [Phi5, sum_pm, val5]
  norm_num
  ring

theorem Phi5_ttftfttttf (g : ℤ → ℝ) :
    Phi5 g 1 1 0 1 0 1 1 1 1 0 =
      2 * g 90 + 4 * g 118 + 8 * g 126 + 10 * g 154 + 4 * g 190 + 2 * g 226 := by
  simp only [Phi5, sum_pm, val5]
  norm_num
  ring

theorem Phi5_ttftftttft (g : ℤ → ℝ) :
    Phi5 g 1 1 0 1 0 1 1 1 0 1 =
      2 * g 90 + 4 * g 118 + 8 * g 126 + 10 * g 154 + 4 * g 190 + 2 * g 226 := by
  simp only [Phi5, sum_pm, val5]
  norm_num
  ring

theorem Phi5_ttftftttff (g : ℤ → ℝ) :
    Phi5 g 1 1 0 1 0 1 1 1 0 0 =
      2 * g 100 + 6 * g 108 + 8 * g 136 + 4 * g 144 + 6 * g 172 + 4 * g 208 := by
  simp only [Phi5, sum_pm, val5]
  norm_num
  ring

theorem Phi5_ttftfttftt (g : ℤ → ℝ) :
    Phi5 g 1 1 0 1 0 1 1 0 1 1 =
      4 * g 90 + 4 * g 118 + 4 * g 126 + 8 * g 154 + 2 * g 162 + 8 * g 190 := by
  simp only [Phi5, sum_pm, val5]
  norm_num
  ring

theorem Phi5_ttftfttftf (g : ℤ → ℝ) :
    Phi5 g 1 1 0 1 0 1 1 0 1 0 =
      2 * g 72 + 2 * g 100 + 2 * g 108 + 6 * g 136 + 6 * g 144 + 10 * g 172 + 2 * g 208 := by
  simp only [Phi5, sum_pm, val5]
  norm_num
  ring

theorem Phi5_ttftfttfft (g : ℤ → ℝ) :
    Phi5 g 1 1 0 1 0 1 1 0 0 1 =
      2 * g 72 + 2 * g 100 + 2 * g 108 + 6 * g 136 + 6 * g 144 + 10 * g 172 + 2 * g 208 := by
  simp only [Phi5, sum_pm, val5]
  norm_num
  ring

theorem Phi5_ttftfttfff (g : ℤ → ℝ) :
    Phi5 g 1 1 0 1 0 1 1 0 0 0 =
      4 * g 90 + 6 * g 118 + 2 * g 126 + 8 * g 154 + 4 * g 162 + 6 * g 190 := by
  simp only [Phi5, sum_pm, val5]
  norm_num
  ring

theorem Phi5_ttftftfttt (g : ℤ → ℝ) :
    Phi5 g 1 1 0 1 0 1 0 1 1 1 =
      2 * g 90 + 4 * g 118 + 8 * g 126 + 10 * g 154 + 4 * g 190 + 2 * g 226 := by
  simp only [Phi5, sum_pm, val5]
  norm_num
  ring

theorem Phi5_ttftftfttf (g : ℤ → ℝ) :
    Phi5 g 1 1 0 1 0 1 0 1 1 0 =
      2 * g 100 + 6 * g 108 + 8 * g 136 + 4 * g 144 + 6 * g 172 + 4 * g 208 := by
  simp only [Phi5, sum_pm, val5]
  norm_num
  ring

theorem Phi5_ttftftftft (g : ℤ → ℝ) :
    Phi5 g 1 1 0 1 0 1 0 1 0 1 =
      6 * g 108 + 12 * g 136 + 4 * g 144 + 6 * g 172 + 2 * g 244 := by
  simp only [Phi5, sum_pm, val5]
  norm_num
  ring

theorem Phi5_ttftftftff (g : ℤ → ℝ) :
    Phi5 g 1 1 0 1 0 1 0 1 0 0 =
      2 * g 90 + 6 * g 118 + 6 * g 126 + 10 * g 154 + 2 * g 162 + 2 * g 190 + 2 * g 226 := by
  simp only [Phi5, sum_pm, val5]
  norm_num
  ring

theorem Phi5_ttftftfftt (g : ℤ → ℝ) :
    Phi5 g 1 1 0 1 0 1 0 0 1 1 =
      2 * g 100 + 6 * g 108 + 8 * g 136 + 4 * g 144 + 6 * g 172 + 4 * g 208 := by
  simp only [Phi5, sum_pm, val5]
  norm_num
  ring

theorem Phi5_ttftftfftf (g : ℤ → ℝ) :
    Phi5 g 1 1 0 1 0 1 0 0 1 0 =
      2 * g 82 + 2 * g 90 + 2 * g 118 + 6 * g 126 + 10 * g 154 + 2 * g 162 + 6 * g 190 := by
  simp only [Phi5, sum_pm, val5]
  norm_num
  ring

theorem Phi5_ttftftffft (g : ℤ → ℝ) :
    Phi5 g 1 1 0 1 0 1 0 0 0 1 =
      2 * g 90 + 6 * g 118 + 6 * g 126 + 10 * g 154 + 2 * g 162 + 2 * g 190 + 2 * g 226 := by
  simp only [Phi5, sum_pm, val5]
  norm_num
  ring

theorem Phi5_ttftftffff (g : ℤ → ℝ) :
    Phi5 g 1 1 0 1 0 1 0 0 0 0 =
      2 * g 100 + 6 * g 108 + 10 * g 136 + 2 * g 144 + 6 * g 172 + 2 * g 180 + 2 * g 208 := by
  simp only [Phi5, sum_pm, val5]
  norm_num
  ring

theorem Phi5_ttftfftttt (g : ℤ → ℝ) :
    Phi5 g 1 1 0 1 0 0 1 1 1 1 =
      4 * g 90 + 4 * g 118 + 4 * g 126 + 8 * g 154 + 2 * g 162 + 8 * g 190 := by
  simp only [Phi5, sum_pm, val5]
  norm_num
  ring

theorem Phi5_ttftfftttf (g : ℤ → ℝ) :
    Phi5 g 1 1 0 1 0 0 1 1 1 0 =
      2 * g 72 + 2 * g 100 + 2 * g 108 + 6 * g 136 + 6 * g 144 + 10 * g 172 + 2 * g 208 := by
  simp only [Phi5, sum_pm, val5]
  norm_num
  ring

theorem Phi5_ttftffttft (g : ℤ → ℝ) :
    Phi5 g 1 1 0 1 0 0 1 1 0 1 =
      2 * g 100 + 6 * g 108 + 8 * g 136 + 4 * g 144 + 6 * g 172 + 4 * g 208 := by
  simp only [Phi5, sum_pm, val5]
  norm_num
  ring

theorem Phi5_ttftffttff (g : ℤ → ℝ) :
    Phi5 g 1 1 0 1 0 0 1 1 0 0 =
      2 * g 82 + 2 * g 90 + 2 * g 118 + 6 * g 126 + 10 * g 154 + 2 * g 162 + 6 * g 190 := by
  simp only [Phi5, sum_pm, val5]
  norm_num
  ring

theorem Phi5_ttftfftftt (g : ℤ → ℝ) :
    Phi5 g 1 1 0 1 0 0 1 0 1 1 =
      2 * g 72 + 4 * g 108 + 10 * g 136 + 2 * g 144 + 8 * g 172 + 2 * g 180 + 2 * g 208 := by
  simp only [Phi5, sum_pm, val5]
  norm_num
  ring

theorem Phi5_ttftfftftf (g : ℤ → ℝ) :
    Phi5 g 1 1 0 1 0 0 1 0 1 0 =
      2 * g 54 + 4 * g 118 + 4 * g 126 + 12 * g 154 + 4 * g 162 + 4 * g 190 := by
  simp only [Phi5, sum_pm, val5]
  norm_num
  ring

theorem Phi5_ttftfftfft (g : ℤ → ℝ) :
    Phi5 g 1 1 0 1 0 0 1 0 0 1 =
      4 * g 90 + 6 * g 118 + 2 * g 126 + 8 * g 154 + 4 * g 162 + 6 * g 190 := by
  simp only [Phi5, sum_pm, val5]
  norm_num
  ring

theorem Phi5_ttftfftfff (g : ℤ → ℝ) :
    Phi5 g 1 1 0 1 0 0 1 0 0 0 =
      2 * g 72 + 2 * g 100 + 2 * g 108 + 8 * g 136 + 4 * g 144 + 10 * g 172 + 2 * g 180 := by
  simp only [Phi5, sum_pm, val5]
  norm_num
  ring

theorem Phi5_ttftfffttt (g : ℤ → ℝ) :
    Phi5 g 1 1 0 1 0 0 0 1 1 1 =
      2 * g 72 + 2 * g 100 + 2 * g 108 + 6 * g 136 + 6 * g 144 + 10 * g 172 + 2 * g 208 := by
  simp only [Phi5, sum_pm, val5]
  norm_num
  ring

theorem Phi5_ttftfffttf (g : ℤ → ℝ) :
    Phi5 g 1 1 0 1 0 0 0 1 1 0 =
      4 * g 90 + 6 * g 118 + 2 * g 126 + 8 * g 154 + 4 * g 162 + 6 * g 190 := by
  simp only [Phi5, sum_pm, val5]
  norm_num
  ring

theorem Phi5_ttftffftft (g : ℤ → ℝ) :
    Phi5 g 1 1 0 1 0 0 0 1 0 1 =
      2 * g 90 + 6 * g 118 + 6 * g 126 + 10 * g 154 + 2 * g 162 + 2 * g 190 + 2 * g 226 := by
  simp only [Phi5, sum_pm, val5]
  norm_num
  ring

theorem Phi5_ttftffftff (g : ℤ → ℝ) :
    Phi5 g 1 1 0 1 0 0 0 1 0 0 =
      2 * g 100 + 6 * g 108 + 10 * g 136 + 2 * g 144 + 6 * g 172 + 2 * g 180 + 2 * g 208 := by
  simp only [Phi5, sum_pm, val5]
  norm_num
  ring

theorem Phi5_ttftfffftt (g : ℤ → ℝ) :
    Phi5 g 1 1 0 1 0 0 0 0 1 1 =
      4 * g 90 + 6 * g 118 + 2 * g 126 + 8 * g 154 + 4 * g 162 + 6 * g 190 := by
  simp only [Phi5, sum_pm, val5]
  norm_num
  ring

theorem Phi5_ttftfffftf (g : ℤ → ℝ) :
    Phi5 g 1 1 0 1 0 0 0 0 1 0 =
      2 * g 72 + 2 * g 100 + 2 * g 108 + 8 * g 136 + 4 * g 144 + 10 * g 172 + 2 * g 180 := by
  simp only [Phi5, sum_pm, val5]
  norm_num
  ring

theorem Phi5_ttftffffft (g : ℤ → ℝ) :
    Phi5 g 1 1 0 1 0 0 0 0 0 1 =
      2 * g 100 + 6 * g 108 + 10 * g 136 + 2 * g 144 + 6 * g 172 + 2 * g 180 + 2 * g 208 := by
  simp only [Phi5, sum_pm, val5]
  norm_num
  ring

theorem Phi5_ttftffffff (g : ℤ → ℝ) :
    Phi5 g 1 1 0 1 0 0 0 0 0 0 =
      2 * g 90 + 6 * g 118 + 6 * g 126 + 12 * g 154 + 2 * g 190 + 2 * g 198 := by
  simp only [Phi5, sum_pm, val5]
  norm_num
  ring

theorem Phi5_ttfftttttt (g : ℤ → ℝ) :
    Phi5 g 1 1 0 0 1 1 1 1 1 1 =
      2 * g 72 + 4 * g 108 + 6 * g 136 + 4 * g 144 + 12 * g 172 + 2 * g 208 := by
  simp only [Phi5, sum_pm, val5]
  norm_num
  ring

theorem Phi5_ttfftttttf (g : ℤ → ℝ) :
    Phi5 g 1 1 0 0 1 1 1 1 1 0 =
      6 * g 90 + 18 * g 154 + 4 * g 162 + 2 * g 226 := by
  simp only [Phi5, sum_pm, val5]
  norm_num
  ring

theorem Phi5_ttffttttft (g : ℤ → ℝ) :
    Phi5 g 1 1 0 0 1 1 1 1 0 1 =
      4 * g 90 + 4 * g 118 + 4 * g 126 + 8 * g 154 + 2 * g 162 + 8 * g 190 := by
  simp only [Phi5, sum_pm, val5]
  norm_num
  ring

theorem Phi5_ttffttttff (g : ℤ → ℝ) :
    Phi5 g 1 1 0 0 1 1 1 1 0 0 =
      2 * g 72 + 4 * g 108 + 10 * g 136 + 2 * g 144 + 8 * g 172 + 2 * g 180 + 2 * g 208 := by
  simp only [Phi5, sum_pm, val5]
  norm_num
  ring

theorem Phi5_ttfftttftt (g : ℤ → ℝ) :
    Phi5 g 1 1 0 0 1 1 1 0 1 1 =
      4 * g 90 + 4 * g 118 + 4 * g 126 + 8 * g 154 + 2 * g 162 + 8 * g 190 := by
  simp only [Phi5, sum_pm, val5]
  norm_num
  ring

theorem Phi5_ttfftttftf (g : ℤ → ℝ) :
    Phi5 g 1 1 0 0 1 1 1 0 1 0 =
      2 * g 72 + 4 * g 108 + 10 * g 136 + 2 * g 144 + 8 * g 172 + 2 * g 180 + 2 * g 208 := by
  simp only [Phi5, sum_pm, val5]
  norm_num
  ring

theorem Phi5_ttfftttfft (g : ℤ → ℝ) :
    Phi5 g 1 1 0 0 1 1 1 0 0 1 =
      4 * g 100 + 8 * g 108 + 16 * g 172 + 2 * g 180 := by
  simp only [Phi5, sum_pm, val5]
  norm_num
  ring

theorem Phi5_ttfftttfff (g : ℤ → ℝ) :
    Phi5 g 1 1 0 0 1 1 1 0 0 0 =
      4 * g 90 + 4 * g 118 + 4 * g 126 + 12 * g 154 + 4 * g 190 + 2 * g 198 := by
  simp only [Phi5, sum_pm, val5]
  norm_num
  ring

theorem Phi5_ttffttfttt (g : ℤ → ℝ) :
    Phi5 g 1 1 0 0 1 1 0 1 1 1 =
      4 * g 90 + 4 * g 118 + 4 * g 126 + 8 * g 154 + 2 * g 162 + 8 * g 190 := by
  simp only [Phi5, sum_pm, val5]
  norm_num
  ring

theorem Phi5_ttffttfttf (g : ℤ → ℝ) :
    Phi5 g 1 1 0 0 1 1 0 1 1 0 =
      2 * g 72 + 4 * g 108 + 10 * g 136 + 2 * g 144 + 8 * g 172 + 2 * g 180 + 2 * g 208 := by
  simp only [Phi5, sum_pm, val5]
  norm_num
  ring

theorem Phi5_ttffttftft (g : ℤ → ℝ) :
    Phi5 g 1 1 0 0 1 1 0 1 0 1 =
      2 * g 72 + 2 * g 100 + 2 * g 108 + 6 * g 136 + 6 * g 144 + 10 * g 172 + 2 * g 208 := by
  simp only [Phi5, sum_pm, val5]
  norm_num
  ring

theorem Phi5_ttffttftff (g : ℤ → ℝ) :
    Phi5 g 1 1 0 0 1 1 0 1 0 0 =
      2 * g 54 + 4 * g 118 + 4 * g 126 + 12 * g 154 + 4 * g 162 + 4 * g 190 := by
  simp only [Phi5, sum_pm, val5]
  norm_num
  ring

theorem Phi5_ttffttfftt (g : ℤ → ℝ) :
    Phi5 g 1 1 0 0 1 1 0 0 1 1 =
      2 * g 100 + 6 * g 108 + 8 * g 136 + 4 * g 144 + 6 * g 172 + 4 * g 208 := by
  simp only [Phi5, sum_pm, val5]
  norm_num
  ring

theorem Phi5_ttffttfftf (g : ℤ → ℝ) :
    Phi5 g 1 1 0 0 1 1 0 0 1 0 =
      4 * g 90 + 6 * g 118 + 2 * g 126 + 8 * g 154 + 4 * g 162 + 6 * g 190 := by
  simp only [Phi5, sum_pm, val5]
  norm_num
  ring

theorem Phi5_ttffttffft (g : ℤ → ℝ) :
    Phi5 g 1 1 0 0 1 1 0 0 0 1 =
      2 * g 82 + 2 * g 90 + 2 * g 118 + 6 * g 126 + 10 * g 154 + 2 * g 162 + 6 * g 190 := by
  simp only [Phi5, sum_pm, val5]
  norm_num
  ring

theorem Phi5_ttffttffff (g : ℤ → ℝ) :
    Phi5 g 1 1 0 0 1 1 0 0 0 0 =
      2 * g 72 + 2 * g 100 + 2 * g 108 + 8 * g 136 + 4 * g 144 + 10 * g 172 + 2 * g 180 := by
  simp only [Phi5, sum_pm, val5]
  norm_num
  ring

theorem Phi5_ttfftftttt (g : ℤ → ℝ) :
    Phi5 g 1 1 0 0 1 0 1 1 1 1 =
      4 * g 90 + 4 * g 118 + 4 * g 126 + 8 * g 154 + 2 * g 162 + 8 * g 190 := by
  simp only [Phi5, sum_pm, val5]
  norm_num
  ring

theorem Phi5_ttfftftttf (g : ℤ → ℝ) :
    Phi5 g 1 1 0 0 1 0 1 1 1 0 =
      2 * g 72 + 4 * g 108 + 10 * g 136 + 2 * g 144 + 8 * g 172 + 2 * g 180 + 2 * g 208 := by
  simp only [Phi5, sum_pm, val5]
  norm_num
  ring

theorem Phi5_ttfftfttft (g : ℤ → ℝ) :
    Phi5 g 1 1 0 0 1 0 1 1 0 1 =
      2 * g 100 + 6 * g 108 + 8 * g 136 + 4 * g 144 + 6 * g 172 + 4 * g 208 := by
  simp only [Phi5, sum_pm, val5]
  norm_num
  ring

theorem Phi5_ttfftfttff (g : ℤ → ℝ) :
    Phi5 g 1 1 0 0 1 0 1 1 0 0 =
      4 * g 90 + 6 * g 118 + 2 * g 126 + 8 * g 154 + 4 * g 162 + 6 * g 190 := by
  simp only [Phi5, sum_pm, val5]
  norm_num
  ring

theorem Phi5_ttfftftftt (g : ℤ → ℝ) :
    Phi5 g 1 1 0 0 1 0 1 0 1 1 =
      2 * g 72 + 2 * g 100 + 2 * g 108 + 6 * g 136 + 6 * g 144 + 10 * g 172 + 2 * g 208 := by
  simp only [Phi5, sum_pm, val5]
  norm_num
  ring

theorem Phi5_ttfftftftf (g : ℤ → ℝ) :
    Phi5 g 1 1 0 0 1 0 1 0 1 0 =
      2 * g 54 + 4 * g 118 + 4 * g 126 + 12 * g 154 + 4 * g 162 + 4 * g 190 := by
  simp only [Phi5, sum_pm, val5]
  norm_num
  ring

theorem Phi5_ttfftftfft (g : ℤ → ℝ) :
    Phi5 g 1 1 0 0 1 0 1 0 0 1 =
      2 * g 82 + 2 * g 90 + 2 * g 118 + 6 * g 126 + 10 * g 154 + 2 * g 162 + 6 * g 190 := by
  simp only [Phi5, sum_pm, val5]
  norm_num
  ring

theorem Phi5_ttfftftfff (g : ℤ → ℝ) :
    Phi5 g 1 1 0 0 1 0 1 0 0 0 =
      2 * g 72 + 2 * g 100 + 2 * g 108 + 8 * g 136 + 4 * g 144 + 10 * g 172 + 2 * g 180 := by
  simp only [Phi5, sum_pm, val5]
  norm_num
  ring

theorem Phi5_ttfftffttt (g : ℤ → ℝ) :
    Phi5 g 1 1 0 0 1 0 0 1 1 1 =
      4 * g 100 + 8 * g 108 + 16 * g 172 + 2 * g 180 := by
  simp only [Phi5, sum_pm, val5]
  norm_num
  ring

theorem Phi5_ttfftffttf (g : ℤ → ℝ) :
    Phi5 g 1 1 0 0 1 0 0 1 1 0 =
      4 * g 90 + 4 * g 118 + 4 * g 126 + 12 * g 154 + 4 * g 190 + 2 * g 198 := by
  simp only [Phi5, sum_pm, val5]
  norm_num
  ring

theorem Phi5_ttfftfftft (g : ℤ → ℝ) :
    Phi5 g 1 1 0 0 1 0 0 1 0 1 =
      2 * g 82 + 2 * g 90 + 2 * g 118 + 6 * g 126 + 10 * g 154 + 2 * g 162 + 6 * g 190 := by
  simp only [Phi5, sum_pm, val5]
  norm_num
  ring

theorem Phi5_ttfftfftff (g : ℤ → ℝ) :
    Phi5 g 1 1 0 0 1 0 0 1 0 0 =
      2 * g 72 + 2 * g 100 + 2 * g 108 + 8 * g 136 + 4 * g 144 + 10 * g 172 + 2 * g 180 := by
  simp only [Phi5, sum_pm, val5]
  norm_num
  ring

theorem Phi5_ttfftffftt (g : ℤ → ℝ) :
    Phi5 g 1 1 0 0 1 0 0 0 1 1 =
      2 * g 82 + 2 * g 90 + 2 * g 118 + 6 * g 126 + 10 * g 154 + 2 * g 162 + 6 * g 190 := by
  simp only [Phi5, sum_pm, val5]
  norm_num
  ring

theorem Phi5_ttfftffftf (g : ℤ → ℝ) :
    Phi5 g 1 1 0 0 1 0 0 0 1 0 =
      2 * g 72 + 2 * g 100 + 2 * g 108 + 8 * g 136 + 4 * g 144 + 10 * g 172 + 2 * g 180 := by
  simp only [Phi5, sum_pm, val5]
  norm_num
  ring

theorem Phi5_ttfftfffft (g : ℤ → ℝ) :
    Phi5 g 1 1 0 0 1 0 0 0 0 1 =
      2 * g 64 + 4 * g 108 + 6 * g 136 + 6 * g 144 + 12 * g 172 := by
  simp only [Phi5, sum_pm, val5]
  norm_num
  ring

theorem Phi5_ttfftfffff (g : ℤ → ℝ) :
    Phi5 g 1 1 0 0 1 0 0 0 0 0 =
      2 * g 82 + 4 * g 90 + 18 * g 154 + 6 * g 162 := by
  simp only [Phi5, sum_pm, val5]
  norm_num
  ring

theorem Phi5_ttfffttttt (g : ℤ → ℝ) :
    Phi5 g 1 1 0 0 0 1 1 1 1 1 =
      2 * g 90 + 4 * g 118 + 8 * g 126 + 10 * g 154 + 4 * g 190 + 2 * g 226 := by
  simp only [Phi5, sum_pm, val5]
  norm_num
  ring

theorem Phi5_ttfffttttf (g : ℤ → ℝ) :
    Phi5 g 1 1 0 0 0 1 1 1 1 0 =
      6 * g 108 + 12 * g 136 + 4 * g 144 + 6 * g 172 + 2 * g 244 := by
  simp only [Phi5, sum_pm, val5]
  norm_num
  ring

theorem Phi5_ttffftttft (g : ℤ → ℝ) :
    Phi5 g 1 1 0 0 0 1 1 1 0 1 =
      2 * g 100 + 6 * g 108 + 8 * g 136 + 4 * g 144 + 6 * g 172 + 4 * g 208 := by
  simp only [Phi5, sum_pm, val5]
  norm_num
  ring

theorem Phi5_ttffftttff (g : ℤ → ℝ) :
    Phi5 g 1 1 0 0 0 1 1 1 0 0 =
      2 * g 90 + 6 * g 118 + 6 * g 126 + 10 * g 154 + 2 * g 162 + 2 * g 190 + 2 * g 226 := by
  simp only [Phi5, sum_pm, val5]
  norm_num
  ring

theorem Phi5_ttfffttftt (g : ℤ → ℝ) :
    Phi5 g 1 1 0 0 0 1 1 0 1 1 =
      2 * g 100 + 6 * g 108 + 8 * g 136 + 4 * g 144 + 6 * g 172 + 4 * g 208 := by
  simp only [Phi5, sum_pm, val5]
  norm_num
  ring

theorem Phi5_ttfffttftf (g : ℤ → ℝ) :
    Phi5 g 1 1 0 0 0 1 1 0 1 0 =
      2 * g 90 + 6 * g 118 + 6 * g 126 + 10 * g 154 + 2 * g 162 + 2 * g 190 + 2 * g 226 := by
  simp only [Phi5, sum_pm, val5]
  norm_num
  ring

theorem Phi5_ttfffttfft (g : ℤ → ℝ) :
    Phi5 g 1 1 0 0 0 1 1 0 0 1 =
      2 * g 82 + 2 * g 90 + 2 * g 118 + 6 * g 126 + 10 * g 154 + 2 * g 162 + 6 * g 190 := by
  simp only [Phi5, sum_pm, val5]
  norm_num
  ring

theorem Phi5_ttfffttfff (g : ℤ → ℝ) :
    Phi5 g 1 1 0 0 0 1 1 0 0 0 =
      2 * g 100 + 6 * g 108 + 10 * g 136 + 2 * g 144 + 6 * g 172 + 2 * g 180 + 2 * g 208 := by
  simp only [Phi5, sum_pm, val5]
  norm_num
  ring

theorem Phi5_ttffftfttt (g : ℤ → ℝ) :
    Phi5 g 1 1 0 0 0 1 0 1 1 1 =
      2 * g 100 + 6 * g 108 + 8 * g 136 + 4 * g 144 + 6 * g 172 + 4 * g 208 := by
  simp only [Phi5, sum_pm, val5]
  norm_num
  ring

theorem Phi5_ttffftfttf (g : ℤ → ℝ) :
    Phi5 g 1 1 0 0 0 1 0 1 1 0 =
      2 * g 90 + 6 * g 118 + 6 * g 126 + 10 * g 154 + 2 * g 162 + 2 * g 190 + 2 * g 226 := by
  simp only [Phi5, sum_pm, val5]
  norm_num
  ring

theorem Phi5_ttffftftft (g : ℤ → ℝ) :
    Phi5 g 1 1 0 0 0 1 0 1 0 1 =
      2 * g 90 + 6 * g 118 + 6 * g 126 + 10 * g 154 + 2 * g 162 + 2 * g 190 + 2 * g 226 := by
  simp only [Phi5, sum_pm, val5]
  norm_num
  ring

theorem Phi5_ttffftftff (g : ℤ → ℝ) :
    Phi5 g 1 1 0 0 0 1 0 1 0 0 =
      2 * g 72 + 16 * g 136 + 8 * g 144 + 4 * g 208 := by
  simp only [Phi5, sum_pm, val5]
  norm_num
  ring

theorem Phi5_ttffftfftt (g : ℤ → ℝ) :
    Phi5 g 1 1 0 0 0 1 0 0 1 1 =
      10 * g 118 + 10 * g 126 + 10 * g 190 := by
  simp only [Phi5, sum_pm, val5]
  norm_num
  ring

theorem Phi5_ttffftfftf (g : ℤ → ℝ) :
    Phi5 g 1 1 0 0 0 1 0 0 1 0 =
      4 * g 100 + 4 * g 108 + 6 * g 136 + 6 * g 144 + 8 * g 172 + 2 * g 208 := by
  simp only [Phi5, sum_pm, val5]
  norm_num
  ring

theorem Phi5_ttffftffft (g : ℤ → ℝ) :
    Phi5 g 1 1 0 0 0 1 0 0 0 1 =
      4 * g 100 + 4 * g 108 + 6 * g 136 + 6 * g 144 + 8 * g 172 + 2 * g 208 := by
  simp only [Phi5, sum_pm, val5]
  norm_num
  ring

theorem Phi5_ttffftffff (g : ℤ → ℝ) :
    Phi5 g 1 1 0 0 0 1 0 0 0 0 =
      2 * g 90 + 8 * g 118 + 4 * g 126 + 8 * g 154 + 4 * g 162 + 4 * g 190 := by
  simp only [Phi5, sum_pm, val5]
  norm_num
  ring

theorem Phi5_ttfffftttt (g : ℤ → ℝ) :
    Phi5 g 1 1 0 0 0 0 1 1 1 1 =
      2 * g 100 + 6 * g 108 + 8 * g 136 + 4 * g 144 + 6 * g 172 + 4 * g 208 := by
  simp only [Phi5, sum_pm, val5]
  norm_num
  ring

theorem Phi5_ttfffftttf (g : ℤ → ℝ) :
    Phi5 g 1 1 0 0 0 0 1 1 1 0 =
      2 * g 90 + 6 * g 118 + 6 * g 126 + 10 * g 154 + 2 * g 162 + 2 * g 190 + 2 * g 226 := by
  simp only [Phi5, sum_pm, val5]
  norm_num
  ring

theorem Phi5_ttffffttft (g : ℤ → ℝ) :
    Phi5 g 1 1 0 0 0 0 1 1 0 1 =
      10 * g 118 + 10 * g 126 + 10 * g 190 := by
  simp only [Phi5, sum_pm, val5]
  norm_num
  ring

theorem Phi5_ttffffttff (g : ℤ → ℝ) :
    Phi5 g 1 1 0 0 0 0 1 1 0 0 =
      4 * g 100 + 4 * g 108 + 6 * g 136 + 6 * g 144 + 8 * g 172 + 2 * g 208 := by
  simp only [Phi5, sum_pm, val5]
  norm_num
  ring

theorem Phi5_ttfffftftt (g : ℤ → ℝ) :
    Phi5 g 1 1 0 0 0 0 1 0 1 1 =
      2 * g 90 + 6 * g 118 + 6 * g 126 + 10 * g 154 + 2 * g 162 + 2 * g 190 + 2 * g 226 := by
  simp only [Phi5, sum_pm, val5]
  norm_num
  ring

theorem Phi5_ttfffftftf (g : ℤ → ℝ) :
    Phi5 g 1 1 0 0 0 0 1 0 1 0 =
      2 * g 72 + 16 * g 136 + 8 * g 144 + 4 * g 208 := by
  simp only [Phi5, sum_pm, val5]
  norm_num
  ring

theorem Phi5_ttfffftfft (g : ℤ → ℝ) :
    Phi5 g 1 1 0 0 0 0 1 0 0 1 =
      4 * g 100 + 4 * g 108 + 6 * g 136 + 6 * g 144 + 8 * g 172 + 2 * g 208 := by
  simp only [Phi5, sum_pm, val5]
  norm_num
  ring

theorem Phi5_ttfffftfff (g : ℤ → ℝ) :
    Phi5 g 1 1 0 0 0 0 1 0 0 0 =
      2 * g 90 + 8 * g 118 + 4 * g 126 + 8 * g 154 + 4 * g 162 + 4 * g 190 := by
  simp only [Phi5, sum_pm, val5]
  norm_num
  ring

theorem Phi5_ttfffffttt (g : ℤ → ℝ) :
    Phi5 g 1 1 0 0 0 0 0 1 1 1 =
      2 * g 82 + 2 * g 90 + 2 * g 118 + 6 * g 126 + 10 * g 154 + 2 * g 162 + 6 * g 190 := by
  simp only [Phi5, sum_pm, val5]
  norm_num
  ring

theorem Phi5_ttfffffttf (g : ℤ → ℝ) :
    Phi5 g 1 1 0 0 0 0 0 1 1 0 =
      2 * g 100 + 6 * g 108 + 10 * g 136 + 2 * g 144 + 6 * g 172 + 2 * g 180 + 2 * g 208 := by
  simp only [Phi5, sum_pm, val5]
  norm_num
  ring

theorem Phi5_ttffffftft (g : ℤ → ℝ) :
    Phi5 g 1 1 0 0 0 0 0 1 0 1 =
      4 * g 100 + 4 * g 108 + 6 * g 136 + 6 * g 144 + 8 * g 172 + 2 * g 208 := by
  simp only [Phi5, sum_pm, val5]
  norm_num
  ring

theorem Phi5_ttffffftff (g : ℤ → ℝ) :
    Phi5 g 1 1 0 0 0 0 0 1 0 0 =
      2 * g 90 + 8 * g 118 + 4 * g 126 + 8 * g 154 + 4 * g 162 + 4 * g 190 := by
  simp only [Phi5, sum_pm, val5]
  norm_num
  ring

theorem Phi5_ttfffffftt (g : ℤ → ℝ) :
    Phi5 g 1 1 0 0 0 0 0 0 1 1 =
      4 * g 100 + 4 * g 108 + 6 * g 136 + 6 * g 144 + 8 * g 172 + 2 * g 208 := by
  simp only [Phi5, sum_pm, val5]
  norm_num
  ring

theorem Phi5_ttfffffftf (g : ℤ → ℝ) :
    Phi5 g 1 1 0 0 0 0 0 0 1 0 =
      2 * g 90 + 8 * g 118 + 4 * g 126 + 8 * g 154 + 4 * g 162 + 4 * g 190 := by
  simp only [Phi5, sum_pm, val5]
  norm_num
  ring

theorem Phi5_ttffffffft (g : ℤ → ℝ) :
    Phi5 g 1 1 0 0 0 0 0 0 0 1 =
      2 * g 82 + 4 * g 118 + 8 * g 126 + 10 * g 154 + 2 * g 162 + 4 * g 190 := by
  simp only [Phi5, sum_pm, val5]
  norm_num
  ring

theorem Phi5_ttffffffff (g : ℤ → ℝ) :
    Phi5 g 1 1 0 0 0 0 0 0 0 0 =
      2 * g 100 + 4 * g 108 + 12 * g 136 + 4 * g 144 + 6 * g 172 + 2 * g 180 := by
  simp only [Phi5, sum_pm, val5]
  norm_num
  ring

end Conway99LP.L5
