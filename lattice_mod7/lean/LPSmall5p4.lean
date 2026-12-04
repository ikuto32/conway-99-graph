import Mathlib
import ShortVector
import LPDefs
import LPSmall4a
import LPSmall5a

/-!
# Layer 5 of the signed vectors: the 30 sign patterns on each adjacency pattern (4/4)

`Phi5_x…x` (`x = t/f` for the pairs `ab, ac, ad, ae, bc, bd, be, cd, ce, de`; `t` = adjacent)
evaluates `Phi5 g x1 … x10`, the sum of `g (135 - 18 * ∑ ε_u ε_v + (∑ ε)²)` over the 30
non-constant sign vectors `ε`, at an adjacency pattern.  (Generated file.)
-/

namespace Conway99LP.L5

open Conway99LP.L4

theorem Phi5_fftttttttt (g : ℤ → ℝ) :
    Phi5 g 0 0 1 1 1 1 1 1 1 1 =
      2 * g 72 + 4 * g 108 + 6 * g 136 + 4 * g 144 + 12 * g 172 + 2 * g 208 := by
  simp only [Phi5, sum_pm, val5]
  norm_num
  ring

theorem Phi5_fftttttttf (g : ℤ → ℝ) :
    Phi5 g 0 0 1 1 1 1 1 1 1 0 =
      2 * g 90 + 4 * g 118 + 8 * g 126 + 10 * g 154 + 4 * g 190 + 2 * g 226 := by
  simp only [Phi5, sum_pm, val5]
  norm_num
  ring

theorem Phi5_ffttttttft (g : ℤ → ℝ) :
    Phi5 g 0 0 1 1 1 1 1 1 0 1 =
      4 * g 90 + 4 * g 118 + 4 * g 126 + 8 * g 154 + 2 * g 162 + 8 * g 190 := by
  simp only [Phi5, sum_pm, val5]
  norm_num
  ring

theorem Phi5_ffttttttff (g : ℤ → ℝ) :
    Phi5 g 0 0 1 1 1 1 1 1 0 0 =
      2 * g 100 + 6 * g 108 + 8 * g 136 + 4 * g 144 + 6 * g 172 + 4 * g 208 := by
  simp only [Phi5, sum_pm, val5]
  norm_num
  ring

theorem Phi5_fftttttftt (g : ℤ → ℝ) :
    Phi5 g 0 0 1 1 1 1 1 0 1 1 =
      4 * g 90 + 4 * g 118 + 4 * g 126 + 8 * g 154 + 2 * g 162 + 8 * g 190 := by
  simp only [Phi5, sum_pm, val5]
  norm_num
  ring

theorem Phi5_fftttttftf (g : ℤ → ℝ) :
    Phi5 g 0 0 1 1 1 1 1 0 1 0 =
      2 * g 100 + 6 * g 108 + 8 * g 136 + 4 * g 144 + 6 * g 172 + 4 * g 208 := by
  simp only [Phi5, sum_pm, val5]
  norm_num
  ring

theorem Phi5_fftttttfft (g : ℤ → ℝ) :
    Phi5 g 0 0 1 1 1 1 1 0 0 1 =
      2 * g 72 + 2 * g 100 + 2 * g 108 + 6 * g 136 + 6 * g 144 + 10 * g 172 + 2 * g 208 := by
  simp only [Phi5, sum_pm, val5]
  norm_num
  ring

theorem Phi5_fftttttfff (g : ℤ → ℝ) :
    Phi5 g 0 0 1 1 1 1 1 0 0 0 =
      2 * g 90 + 6 * g 118 + 6 * g 126 + 10 * g 154 + 2 * g 162 + 2 * g 190 + 2 * g 226 := by
  simp only [Phi5, sum_pm, val5]
  norm_num
  ring

theorem Phi5_ffttttfttt (g : ℤ → ℝ) :
    Phi5 g 0 0 1 1 1 1 0 1 1 1 =
      4 * g 90 + 4 * g 118 + 4 * g 126 + 8 * g 154 + 2 * g 162 + 8 * g 190 := by
  simp only [Phi5, sum_pm, val5]
  norm_num
  ring

theorem Phi5_ffttttfttf (g : ℤ → ℝ) :
    Phi5 g 0 0 1 1 1 1 0 1 1 0 =
      2 * g 100 + 6 * g 108 + 8 * g 136 + 4 * g 144 + 6 * g 172 + 4 * g 208 := by
  simp only [Phi5, sum_pm, val5]
  norm_num
  ring

theorem Phi5_ffttttftft (g : ℤ → ℝ) :
    Phi5 g 0 0 1 1 1 1 0 1 0 1 =
      4 * g 100 + 8 * g 108 + 16 * g 172 + 2 * g 180 := by
  simp only [Phi5, sum_pm, val5]
  norm_num
  ring

theorem Phi5_ffttttftff (g : ℤ → ℝ) :
    Phi5 g 0 0 1 1 1 1 0 1 0 0 =
      2 * g 82 + 2 * g 90 + 2 * g 118 + 6 * g 126 + 10 * g 154 + 2 * g 162 + 6 * g 190 := by
  simp only [Phi5, sum_pm, val5]
  norm_num
  ring

theorem Phi5_ffttttfftt (g : ℤ → ℝ) :
    Phi5 g 0 0 1 1 1 1 0 0 1 1 =
      2 * g 100 + 6 * g 108 + 8 * g 136 + 4 * g 144 + 6 * g 172 + 4 * g 208 := by
  simp only [Phi5, sum_pm, val5]
  norm_num
  ring

theorem Phi5_ffttttfftf (g : ℤ → ℝ) :
    Phi5 g 0 0 1 1 1 1 0 0 1 0 =
      10 * g 118 + 10 * g 126 + 10 * g 190 := by
  simp only [Phi5, sum_pm, val5]
  norm_num
  ring

theorem Phi5_ffttttffft (g : ℤ → ℝ) :
    Phi5 g 0 0 1 1 1 1 0 0 0 1 =
      2 * g 82 + 2 * g 90 + 2 * g 118 + 6 * g 126 + 10 * g 154 + 2 * g 162 + 6 * g 190 := by
  simp only [Phi5, sum_pm, val5]
  norm_num
  ring

theorem Phi5_ffttttffff (g : ℤ → ℝ) :
    Phi5 g 0 0 1 1 1 1 0 0 0 0 =
      4 * g 100 + 4 * g 108 + 6 * g 136 + 6 * g 144 + 8 * g 172 + 2 * g 208 := by
  simp only [Phi5, sum_pm, val5]
  norm_num
  ring

theorem Phi5_fftttftttt (g : ℤ → ℝ) :
    Phi5 g 0 0 1 1 1 0 1 1 1 1 =
      4 * g 90 + 4 * g 118 + 4 * g 126 + 8 * g 154 + 2 * g 162 + 8 * g 190 := by
  simp only [Phi5, sum_pm, val5]
  norm_num
  ring

theorem Phi5_fftttftttf (g : ℤ → ℝ) :
    Phi5 g 0 0 1 1 1 0 1 1 1 0 =
      2 * g 100 + 6 * g 108 + 8 * g 136 + 4 * g 144 + 6 * g 172 + 4 * g 208 := by
  simp only [Phi5, sum_pm, val5]
  norm_num
  ring

theorem Phi5_fftttfttft (g : ℤ → ℝ) :
    Phi5 g 0 0 1 1 1 0 1 1 0 1 =
      2 * g 100 + 6 * g 108 + 8 * g 136 + 4 * g 144 + 6 * g 172 + 4 * g 208 := by
  simp only [Phi5, sum_pm, val5]
  norm_num
  ring

theorem Phi5_fftttfttff (g : ℤ → ℝ) :
    Phi5 g 0 0 1 1 1 0 1 1 0 0 =
      10 * g 118 + 10 * g 126 + 10 * g 190 := by
  simp only [Phi5, sum_pm, val5]
  norm_num
  ring

theorem Phi5_fftttftftt (g : ℤ → ℝ) :
    Phi5 g 0 0 1 1 1 0 1 0 1 1 =
      4 * g 100 + 8 * g 108 + 16 * g 172 + 2 * g 180 := by
  simp only [Phi5, sum_pm, val5]
  norm_num
  ring

theorem Phi5_fftttftftf (g : ℤ → ℝ) :
    Phi5 g 0 0 1 1 1 0 1 0 1 0 =
      2 * g 82 + 2 * g 90 + 2 * g 118 + 6 * g 126 + 10 * g 154 + 2 * g 162 + 6 * g 190 := by
  simp only [Phi5, sum_pm, val5]
  norm_num
  ring

theorem Phi5_fftttftfft (g : ℤ → ℝ) :
    Phi5 g 0 0 1 1 1 0 1 0 0 1 =
      2 * g 82 + 2 * g 90 + 2 * g 118 + 6 * g 126 + 10 * g 154 + 2 * g 162 + 6 * g 190 := by
  simp only [Phi5, sum_pm, val5]
  norm_num
  ring

theorem Phi5_fftttftfff (g : ℤ → ℝ) :
    Phi5 g 0 0 1 1 1 0 1 0 0 0 =
      4 * g 100 + 4 * g 108 + 6 * g 136 + 6 * g 144 + 8 * g 172 + 2 * g 208 := by
  simp only [Phi5, sum_pm, val5]
  norm_num
  ring

theorem Phi5_fftttffttt (g : ℤ → ℝ) :
    Phi5 g 0 0 1 1 1 0 0 1 1 1 =
      2 * g 72 + 2 * g 100 + 2 * g 108 + 6 * g 136 + 6 * g 144 + 10 * g 172 + 2 * g 208 := by
  simp only [Phi5, sum_pm, val5]
  norm_num
  ring

theorem Phi5_fftttffttf (g : ℤ → ℝ) :
    Phi5 g 0 0 1 1 1 0 0 1 1 0 =
      2 * g 90 + 6 * g 118 + 6 * g 126 + 10 * g 154 + 2 * g 162 + 2 * g 190 + 2 * g 226 := by
  simp only [Phi5, sum_pm, val5]
  norm_num
  ring

theorem Phi5_fftttfftft (g : ℤ → ℝ) :
    Phi5 g 0 0 1 1 1 0 0 1 0 1 =
      2 * g 82 + 2 * g 90 + 2 * g 118 + 6 * g 126 + 10 * g 154 + 2 * g 162 + 6 * g 190 := by
  simp only [Phi5, sum_pm, val5]
  norm_num
  ring

theorem Phi5_fftttfftff (g : ℤ → ℝ) :
    Phi5 g 0 0 1 1 1 0 0 1 0 0 =
      4 * g 100 + 4 * g 108 + 6 * g 136 + 6 * g 144 + 8 * g 172 + 2 * g 208 := by
  simp only [Phi5, sum_pm, val5]
  norm_num
  ring

theorem Phi5_fftttffftt (g : ℤ → ℝ) :
    Phi5 g 0 0 1 1 1 0 0 0 1 1 =
      2 * g 82 + 2 * g 90 + 2 * g 118 + 6 * g 126 + 10 * g 154 + 2 * g 162 + 6 * g 190 := by
  simp only [Phi5, sum_pm, val5]
  norm_num
  ring

theorem Phi5_fftttffftf (g : ℤ → ℝ) :
    Phi5 g 0 0 1 1 1 0 0 0 1 0 =
      4 * g 100 + 4 * g 108 + 6 * g 136 + 6 * g 144 + 8 * g 172 + 2 * g 208 := by
  simp only [Phi5, sum_pm, val5]
  norm_num
  ring

theorem Phi5_fftttfffft (g : ℤ → ℝ) :
    Phi5 g 0 0 1 1 1 0 0 0 0 1 =
      2 * g 64 + 4 * g 108 + 6 * g 136 + 6 * g 144 + 12 * g 172 := by
  simp only [Phi5, sum_pm, val5]
  norm_num
  ring

theorem Phi5_fftttfffff (g : ℤ → ℝ) :
    Phi5 g 0 0 1 1 1 0 0 0 0 0 =
      2 * g 82 + 4 * g 118 + 8 * g 126 + 10 * g 154 + 2 * g 162 + 4 * g 190 := by
  simp only [Phi5, sum_pm, val5]
  norm_num
  ring

theorem Phi5_ffttfttttt (g : ℤ → ℝ) :
    Phi5 g 0 0 1 1 0 1 1 1 1 1 =
      6 * g 90 + 18 * g 154 + 4 * g 162 + 2 * g 226 := by
  simp only [Phi5, sum_pm, val5]
  norm_num
  ring

theorem Phi5_ffttfttttf (g : ℤ → ℝ) :
    Phi5 g 0 0 1 1 0 1 1 1 1 0 =
      6 * g 108 + 12 * g 136 + 4 * g 144 + 6 * g 172 + 2 * g 244 := by
  simp only [Phi5, sum_pm, val5]
  norm_num
  ring

theorem Phi5_ffttftttft (g : ℤ → ℝ) :
    Phi5 g 0 0 1 1 0 1 1 1 0 1 =
      2 * g 72 + 4 * g 108 + 10 * g 136 + 2 * g 144 + 8 * g 172 + 2 * g 180 + 2 * g 208 := by
  simp only [Phi5, sum_pm, val5]
  norm_num
  ring

theorem Phi5_ffttftttff (g : ℤ → ℝ) :
    Phi5 g 0 0 1 1 0 1 1 1 0 0 =
      2 * g 90 + 6 * g 118 + 6 * g 126 + 10 * g 154 + 2 * g 162 + 2 * g 190 + 2 * g 226 := by
  simp only [Phi5, sum_pm, val5]
  norm_num
  ring

theorem Phi5_ffttfttftt (g : ℤ → ℝ) :
    Phi5 g 0 0 1 1 0 1 1 0 1 1 =
      2 * g 72 + 4 * g 108 + 10 * g 136 + 2 * g 144 + 8 * g 172 + 2 * g 180 + 2 * g 208 := by
  simp only [Phi5, sum_pm, val5]
  norm_num
  ring

theorem Phi5_ffttfttftf (g : ℤ → ℝ) :
    Phi5 g 0 0 1 1 0 1 1 0 1 0 =
      2 * g 90 + 6 * g 118 + 6 * g 126 + 10 * g 154 + 2 * g 162 + 2 * g 190 + 2 * g 226 := by
  simp only [Phi5, sum_pm, val5]
  norm_num
  ring

theorem Phi5_ffttfttfft (g : ℤ → ℝ) :
    Phi5 g 0 0 1 1 0 1 1 0 0 1 =
      2 * g 54 + 4 * g 118 + 4 * g 126 + 12 * g 154 + 4 * g 162 + 4 * g 190 := by
  simp only [Phi5, sum_pm, val5]
  norm_num
  ring

theorem Phi5_ffttfttfff (g : ℤ → ℝ) :
    Phi5 g 0 0 1 1 0 1 1 0 0 0 =
      2 * g 72 + 16 * g 136 + 8 * g 144 + 4 * g 208 := by
  simp only [Phi5, sum_pm, val5]
  norm_num
  ring

theorem Phi5_ffttftfttt (g : ℤ → ℝ) :
    Phi5 g 0 0 1 1 0 1 0 1 1 1 =
      2 * g 72 + 4 * g 108 + 10 * g 136 + 2 * g 144 + 8 * g 172 + 2 * g 180 + 2 * g 208 := by
  simp only [Phi5, sum_pm, val5]
  norm_num
  ring

theorem Phi5_ffttftfttf (g : ℤ → ℝ) :
    Phi5 g 0 0 1 1 0 1 0 1 1 0 =
      2 * g 90 + 6 * g 118 + 6 * g 126 + 10 * g 154 + 2 * g 162 + 2 * g 190 + 2 * g 226 := by
  simp only [Phi5, sum_pm, val5]
  norm_num
  ring

theorem Phi5_ffttftftft (g : ℤ → ℝ) :
    Phi5 g 0 0 1 1 0 1 0 1 0 1 =
      4 * g 90 + 4 * g 118 + 4 * g 126 + 12 * g 154 + 4 * g 190 + 2 * g 198 := by
  simp only [Phi5, sum_pm, val5]
  norm_num
  ring

theorem Phi5_ffttftftff (g : ℤ → ℝ) :
    Phi5 g 0 0 1 1 0 1 0 1 0 0 =
      2 * g 100 + 6 * g 108 + 10 * g 136 + 2 * g 144 + 6 * g 172 + 2 * g 180 + 2 * g 208 := by
  simp only [Phi5, sum_pm, val5]
  norm_num
  ring

theorem Phi5_ffttftfftt (g : ℤ → ℝ) :
    Phi5 g 0 0 1 1 0 1 0 0 1 1 =
      4 * g 90 + 6 * g 118 + 2 * g 126 + 8 * g 154 + 4 * g 162 + 6 * g 190 := by
  simp only [Phi5, sum_pm, val5]
  norm_num
  ring

theorem Phi5_ffttftfftf (g : ℤ → ℝ) :
    Phi5 g 0 0 1 1 0 1 0 0 1 0 =
      4 * g 100 + 4 * g 108 + 6 * g 136 + 6 * g 144 + 8 * g 172 + 2 * g 208 := by
  simp only [Phi5, sum_pm, val5]
  norm_num
  ring

theorem Phi5_ffttftffft (g : ℤ → ℝ) :
    Phi5 g 0 0 1 1 0 1 0 0 0 1 =
      2 * g 72 + 2 * g 100 + 2 * g 108 + 8 * g 136 + 4 * g 144 + 10 * g 172 + 2 * g 180 := by
  simp only [Phi5, sum_pm, val5]
  norm_num
  ring

theorem Phi5_ffttftffff (g : ℤ → ℝ) :
    Phi5 g 0 0 1 1 0 1 0 0 0 0 =
      2 * g 90 + 8 * g 118 + 4 * g 126 + 8 * g 154 + 4 * g 162 + 4 * g 190 := by
  simp only [Phi5, sum_pm, val5]
  norm_num
  ring

theorem Phi5_ffttfftttt (g : ℤ → ℝ) :
    Phi5 g 0 0 1 1 0 0 1 1 1 1 =
      2 * g 72 + 4 * g 108 + 10 * g 136 + 2 * g 144 + 8 * g 172 + 2 * g 180 + 2 * g 208 := by
  simp only [Phi5, sum_pm, val5]
  norm_num
  ring

theorem Phi5_ffttfftttf (g : ℤ → ℝ) :
    Phi5 g 0 0 1 1 0 0 1 1 1 0 =
      2 * g 90 + 6 * g 118 + 6 * g 126 + 10 * g 154 + 2 * g 162 + 2 * g 190 + 2 * g 226 := by
  simp only [Phi5, sum_pm, val5]
  norm_num
  ring

theorem Phi5_ffttffttft (g : ℤ → ℝ) :
    Phi5 g 0 0 1 1 0 0 1 1 0 1 =
      4 * g 90 + 6 * g 118 + 2 * g 126 + 8 * g 154 + 4 * g 162 + 6 * g 190 := by
  simp only [Phi5, sum_pm, val5]
  norm_num
  ring

theorem Phi5_ffttffttff (g : ℤ → ℝ) :
    Phi5 g 0 0 1 1 0 0 1 1 0 0 =
      4 * g 100 + 4 * g 108 + 6 * g 136 + 6 * g 144 + 8 * g 172 + 2 * g 208 := by
  simp only [Phi5, sum_pm, val5]
  norm_num
  ring

theorem Phi5_ffttfftftt (g : ℤ → ℝ) :
    Phi5 g 0 0 1 1 0 0 1 0 1 1 =
      4 * g 90 + 4 * g 118 + 4 * g 126 + 12 * g 154 + 4 * g 190 + 2 * g 198 := by
  simp only [Phi5, sum_pm, val5]
  norm_num
  ring

theorem Phi5_ffttfftftf (g : ℤ → ℝ) :
    Phi5 g 0 0 1 1 0 0 1 0 1 0 =
      2 * g 100 + 6 * g 108 + 10 * g 136 + 2 * g 144 + 6 * g 172 + 2 * g 180 + 2 * g 208 := by
  simp only [Phi5, sum_pm, val5]
  norm_num
  ring

theorem Phi5_ffttfftfft (g : ℤ → ℝ) :
    Phi5 g 0 0 1 1 0 0 1 0 0 1 =
      2 * g 72 + 2 * g 100 + 2 * g 108 + 8 * g 136 + 4 * g 144 + 10 * g 172 + 2 * g 180 := by
  simp only [Phi5, sum_pm, val5]
  norm_num
  ring

theorem Phi5_ffttfftfff (g : ℤ → ℝ) :
    Phi5 g 0 0 1 1 0 0 1 0 0 0 =
      2 * g 90 + 8 * g 118 + 4 * g 126 + 8 * g 154 + 4 * g 162 + 4 * g 190 := by
  simp only [Phi5, sum_pm, val5]
  norm_num
  ring

theorem Phi5_ffttfffttt (g : ℤ → ℝ) :
    Phi5 g 0 0 1 1 0 0 0 1 1 1 =
      2 * g 54 + 4 * g 118 + 4 * g 126 + 12 * g 154 + 4 * g 162 + 4 * g 190 := by
  simp only [Phi5, sum_pm, val5]
  norm_num
  ring

theorem Phi5_ffttfffttf (g : ℤ → ℝ) :
    Phi5 g 0 0 1 1 0 0 0 1 1 0 =
      2 * g 72 + 16 * g 136 + 8 * g 144 + 4 * g 208 := by
  simp only [Phi5, sum_pm, val5]
  norm_num
  ring

theorem Phi5_ffttffftft (g : ℤ → ℝ) :
    Phi5 g 0 0 1 1 0 0 0 1 0 1 =
      2 * g 72 + 2 * g 100 + 2 * g 108 + 8 * g 136 + 4 * g 144 + 10 * g 172 + 2 * g 180 := by
  simp only [Phi5, sum_pm, val5]
  norm_num
  ring

theorem Phi5_ffttffftff (g : ℤ → ℝ) :
    Phi5 g 0 0 1 1 0 0 0 1 0 0 =
      2 * g 90 + 8 * g 118 + 4 * g 126 + 8 * g 154 + 4 * g 162 + 4 * g 190 := by
  simp only [Phi5, sum_pm, val5]
  norm_num
  ring

theorem Phi5_ffttfffftt (g : ℤ → ℝ) :
    Phi5 g 0 0 1 1 0 0 0 0 1 1 =
      2 * g 72 + 2 * g 100 + 2 * g 108 + 8 * g 136 + 4 * g 144 + 10 * g 172 + 2 * g 180 := by
  simp only [Phi5, sum_pm, val5]
  norm_num
  ring

theorem Phi5_ffttfffftf (g : ℤ → ℝ) :
    Phi5 g 0 0 1 1 0 0 0 0 1 0 =
      2 * g 90 + 8 * g 118 + 4 * g 126 + 8 * g 154 + 4 * g 162 + 4 * g 190 := by
  simp only [Phi5, sum_pm, val5]
  norm_num
  ring

theorem Phi5_ffttffffft (g : ℤ → ℝ) :
    Phi5 g 0 0 1 1 0 0 0 0 0 1 =
      2 * g 82 + 4 * g 90 + 18 * g 154 + 6 * g 162 := by
  simp only [Phi5, sum_pm, val5]
  norm_num
  ring

theorem Phi5_ffttffffff (g : ℤ → ℝ) :
    Phi5 g 0 0 1 1 0 0 0 0 0 0 =
      2 * g 100 + 4 * g 108 + 12 * g 136 + 4 * g 144 + 6 * g 172 + 2 * g 180 := by
  simp only [Phi5, sum_pm, val5]
  norm_num
  ring

theorem Phi5_fftftttttt (g : ℤ → ℝ) :
    Phi5 g 0 0 1 0 1 1 1 1 1 1 =
      2 * g 54 + 2 * g 118 + 6 * g 126 + 12 * g 154 + 2 * g 162 + 6 * g 190 := by
  simp only [Phi5, sum_pm, val5]
  norm_num
  ring

theorem Phi5_fftftttttf (g : ℤ → ℝ) :
    Phi5 g 0 0 1 0 1 1 1 1 1 0 =
      2 * g 72 + 2 * g 100 + 2 * g 108 + 6 * g 136 + 6 * g 144 + 10 * g 172 + 2 * g 208 := by
  simp only [Phi5, sum_pm, val5]
  norm_num
  ring

theorem Phi5_fftfttttft (g : ℤ → ℝ) :
    Phi5 g 0 0 1 0 1 1 1 1 0 1 =
      2 * g 72 + 4 * g 108 + 10 * g 136 + 2 * g 144 + 8 * g 172 + 2 * g 180 + 2 * g 208 := by
  simp only [Phi5, sum_pm, val5]
  norm_num
  ring

theorem Phi5_fftfttttff (g : ℤ → ℝ) :
    Phi5 g 0 0 1 0 1 1 1 1 0 0 =
      4 * g 90 + 6 * g 118 + 2 * g 126 + 8 * g 154 + 4 * g 162 + 6 * g 190 := by
  simp only [Phi5, sum_pm, val5]
  norm_num
  ring

theorem Phi5_fftftttftt (g : ℤ → ℝ) :
    Phi5 g 0 0 1 0 1 1 1 0 1 1 =
      2 * g 72 + 2 * g 100 + 2 * g 108 + 6 * g 136 + 6 * g 144 + 10 * g 172 + 2 * g 208 := by
  simp only [Phi5, sum_pm, val5]
  norm_num
  ring

theorem Phi5_fftftttftf (g : ℤ → ℝ) :
    Phi5 g 0 0 1 0 1 1 1 0 1 0 =
      2 * g 82 + 2 * g 90 + 2 * g 118 + 6 * g 126 + 10 * g 154 + 2 * g 162 + 6 * g 190 := by
  simp only [Phi5, sum_pm, val5]
  norm_num
  ring

theorem Phi5_fftftttfft (g : ℤ → ℝ) :
    Phi5 g 0 0 1 0 1 1 1 0 0 1 =
      4 * g 90 + 6 * g 118 + 2 * g 126 + 8 * g 154 + 4 * g 162 + 6 * g 190 := by
  simp only [Phi5, sum_pm, val5]
  norm_num
  ring

theorem Phi5_fftftttfff (g : ℤ → ℝ) :
    Phi5 g 0 0 1 0 1 1 1 0 0 0 =
      2 * g 100 + 6 * g 108 + 10 * g 136 + 2 * g 144 + 6 * g 172 + 2 * g 180 + 2 * g 208 := by
  simp only [Phi5, sum_pm, val5]
  norm_num
  ring

theorem Phi5_fftfttfttt (g : ℤ → ℝ) :
    Phi5 g 0 0 1 0 1 1 0 1 1 1 =
      2 * g 72 + 4 * g 108 + 10 * g 136 + 2 * g 144 + 8 * g 172 + 2 * g 180 + 2 * g 208 := by
  simp only [Phi5, sum_pm, val5]
  norm_num
  ring

theorem Phi5_fftfttfttf (g : ℤ → ℝ) :
    Phi5 g 0 0 1 0 1 1 0 1 1 0 =
      4 * g 90 + 6 * g 118 + 2 * g 126 + 8 * g 154 + 4 * g 162 + 6 * g 190 := by
  simp only [Phi5, sum_pm, val5]
  norm_num
  ring

theorem Phi5_fftfttftft (g : ℤ → ℝ) :
    Phi5 g 0 0 1 0 1 1 0 1 0 1 =
      4 * g 90 + 4 * g 118 + 4 * g 126 + 12 * g 154 + 4 * g 190 + 2 * g 198 := by
  simp only [Phi5, sum_pm, val5]
  norm_num
  ring

theorem Phi5_fftfttftff (g : ℤ → ℝ) :
    Phi5 g 0 0 1 0 1 1 0 1 0 0 =
      2 * g 72 + 2 * g 100 + 2 * g 108 + 8 * g 136 + 4 * g 144 + 10 * g 172 + 2 * g 180 := by
  simp only [Phi5, sum_pm, val5]
  norm_num
  ring

theorem Phi5_fftfttfftt (g : ℤ → ℝ) :
    Phi5 g 0 0 1 0 1 1 0 0 1 1 =
      2 * g 90 + 6 * g 118 + 6 * g 126 + 10 * g 154 + 2 * g 162 + 2 * g 190 + 2 * g 226 := by
  simp only [Phi5, sum_pm, val5]
  norm_num
  ring

theorem Phi5_fftfttfftf (g : ℤ → ℝ) :
    Phi5 g 0 0 1 0 1 1 0 0 1 0 =
      4 * g 100 + 4 * g 108 + 6 * g 136 + 6 * g 144 + 8 * g 172 + 2 * g 208 := by
  simp only [Phi5, sum_pm, val5]
  norm_num
  ring

theorem Phi5_fftfttffft (g : ℤ → ℝ) :
    Phi5 g 0 0 1 0 1 1 0 0 0 1 =
      2 * g 100 + 6 * g 108 + 10 * g 136 + 2 * g 144 + 6 * g 172 + 2 * g 180 + 2 * g 208 := by
  simp only [Phi5, sum_pm, val5]
  norm_num
  ring

theorem Phi5_fftfttffff (g : ℤ → ℝ) :
    Phi5 g 0 0 1 0 1 1 0 0 0 0 =
      2 * g 90 + 8 * g 118 + 4 * g 126 + 8 * g 154 + 4 * g 162 + 4 * g 190 := by
  simp only [Phi5, sum_pm, val5]
  norm_num
  ring

theorem Phi5_fftftftttt (g : ℤ → ℝ) :
    Phi5 g 0 0 1 0 1 0 1 1 1 1 =
      2 * g 72 + 2 * g 100 + 2 * g 108 + 6 * g 136 + 6 * g 144 + 10 * g 172 + 2 * g 208 := by
  simp only [Phi5, sum_pm, val5]
  norm_num
  ring

theorem Phi5_fftftftttf (g : ℤ → ℝ) :
    Phi5 g 0 0 1 0 1 0 1 1 1 0 =
      2 * g 82 + 2 * g 90 + 2 * g 118 + 6 * g 126 + 10 * g 154 + 2 * g 162 + 6 * g 190 := by
  simp only [Phi5, sum_pm, val5]
  norm_num
  ring

theorem Phi5_fftftfttft (g : ℤ → ℝ) :
    Phi5 g 0 0 1 0 1 0 1 1 0 1 =
      2 * g 90 + 6 * g 118 + 6 * g 126 + 10 * g 154 + 2 * g 162 + 2 * g 190 + 2 * g 226 := by
  simp only [Phi5, sum_pm, val5]
  norm_num
  ring

theorem Phi5_fftftfttff (g : ℤ → ℝ) :
    Phi5 g 0 0 1 0 1 0 1 1 0 0 =
      4 * g 100 + 4 * g 108 + 6 * g 136 + 6 * g 144 + 8 * g 172 + 2 * g 208 := by
  simp only [Phi5, sum_pm, val5]
  norm_num
  ring

theorem Phi5_fftftftftt (g : ℤ → ℝ) :
    Phi5 g 0 0 1 0 1 0 1 0 1 1 =
      2 * g 82 + 2 * g 90 + 2 * g 118 + 6 * g 126 + 10 * g 154 + 2 * g 162 + 6 * g 190 := by
  simp only [Phi5, sum_pm, val5]
  norm_num
  ring

theorem Phi5_fftftftftf (g : ℤ → ℝ) :
    Phi5 g 0 0 1 0 1 0 1 0 1 0 =
      2 * g 64 + 4 * g 108 + 6 * g 136 + 6 * g 144 + 12 * g 172 := by
  simp only [Phi5, sum_pm, val5]
  norm_num
  ring

theorem Phi5_fftftftfft (g : ℤ → ℝ) :
    Phi5 g 0 0 1 0 1 0 1 0 0 1 =
      4 * g 100 + 4 * g 108 + 6 * g 136 + 6 * g 144 + 8 * g 172 + 2 * g 208 := by
  simp only [Phi5, sum_pm, val5]
  norm_num
  ring

theorem Phi5_fftftftfff (g : ℤ → ℝ) :
    Phi5 g 0 0 1 0 1 0 1 0 0 0 =
      2 * g 82 + 4 * g 118 + 8 * g 126 + 10 * g 154 + 2 * g 162 + 4 * g 190 := by
  simp only [Phi5, sum_pm, val5]
  norm_num
  ring

theorem Phi5_fftftffttt (g : ℤ → ℝ) :
    Phi5 g 0 0 1 0 1 0 0 1 1 1 =
      4 * g 90 + 6 * g 118 + 2 * g 126 + 8 * g 154 + 4 * g 162 + 6 * g 190 := by
  simp only [Phi5, sum_pm, val5]
  norm_num
  ring

theorem Phi5_fftftffttf (g : ℤ → ℝ) :
    Phi5 g 0 0 1 0 1 0 0 1 1 0 =
      2 * g 100 + 6 * g 108 + 10 * g 136 + 2 * g 144 + 6 * g 172 + 2 * g 180 + 2 * g 208 := by
  simp only [Phi5, sum_pm, val5]
  norm_num
  ring

theorem Phi5_fftftfftft (g : ℤ → ℝ) :
    Phi5 g 0 0 1 0 1 0 0 1 0 1 =
      2 * g 100 + 6 * g 108 + 10 * g 136 + 2 * g 144 + 6 * g 172 + 2 * g 180 + 2 * g 208 := by
  simp only [Phi5, sum_pm, val5]
  norm_num
  ring

theorem Phi5_fftftfftff (g : ℤ → ℝ) :
    Phi5 g 0 0 1 0 1 0 0 1 0 0 =
      2 * g 90 + 8 * g 118 + 4 * g 126 + 8 * g 154 + 4 * g 162 + 4 * g 190 := by
  simp only [Phi5, sum_pm, val5]
  norm_num
  ring

theorem Phi5_fftftffftt (g : ℤ → ℝ) :
    Phi5 g 0 0 1 0 1 0 0 0 1 1 =
      4 * g 100 + 4 * g 108 + 6 * g 136 + 6 * g 144 + 8 * g 172 + 2 * g 208 := by
  simp only [Phi5, sum_pm, val5]
  norm_num
  ring

theorem Phi5_fftftffftf (g : ℤ → ℝ) :
    Phi5 g 0 0 1 0 1 0 0 0 1 0 =
      2 * g 82 + 4 * g 118 + 8 * g 126 + 10 * g 154 + 2 * g 162 + 4 * g 190 := by
  simp only [Phi5, sum_pm, val5]
  norm_num
  ring

theorem Phi5_fftftfffft (g : ℤ → ℝ) :
    Phi5 g 0 0 1 0 1 0 0 0 0 1 =
      2 * g 82 + 4 * g 118 + 8 * g 126 + 10 * g 154 + 2 * g 162 + 4 * g 190 := by
  simp only [Phi5, sum_pm, val5]
  norm_num
  ring

theorem Phi5_fftftfffff (g : ℤ → ℝ) :
    Phi5 g 0 0 1 0 1 0 0 0 0 0 =
      4 * g 100 + 2 * g 108 + 8 * g 136 + 8 * g 144 + 8 * g 172 := by
  simp only [Phi5, sum_pm, val5]
  norm_num
  ring

theorem Phi5_fftffttttt (g : ℤ → ℝ) :
    Phi5 g 0 0 1 0 0 1 1 1 1 1 =
      2 * g 72 + 4 * g 108 + 10 * g 136 + 2 * g 144 + 8 * g 172 + 2 * g 180 + 2 * g 208 := by
  simp only [Phi5, sum_pm, val5]
  norm_num
  ring

theorem Phi5_fftffttttf (g : ℤ → ℝ) :
    Phi5 g 0 0 1 0 0 1 1 1 1 0 =
      2 * g 90 + 6 * g 118 + 6 * g 126 + 10 * g 154 + 2 * g 162 + 2 * g 190 + 2 * g 226 := by
  simp only [Phi5, sum_pm, val5]
  norm_num
  ring

theorem Phi5_fftfftttft (g : ℤ → ℝ) :
    Phi5 g 0 0 1 0 0 1 1 1 0 1 =
      4 * g 90 + 4 * g 118 + 4 * g 126 + 12 * g 154 + 4 * g 190 + 2 * g 198 := by
  simp only [Phi5, sum_pm, val5]
  norm_num
  ring

theorem Phi5_fftfftttff (g : ℤ → ℝ) :
    Phi5 g 0 0 1 0 0 1 1 1 0 0 =
      2 * g 100 + 6 * g 108 + 10 * g 136 + 2 * g 144 + 6 * g 172 + 2 * g 180 + 2 * g 208 := by
  simp only [Phi5, sum_pm, val5]
  norm_num
  ring

theorem Phi5_fftffttftt (g : ℤ → ℝ) :
    Phi5 g 0 0 1 0 0 1 1 0 1 1 =
      4 * g 90 + 6 * g 118 + 2 * g 126 + 8 * g 154 + 4 * g 162 + 6 * g 190 := by
  simp only [Phi5, sum_pm, val5]
  norm_num
  ring

theorem Phi5_fftffttftf (g : ℤ → ℝ) :
    Phi5 g 0 0 1 0 0 1 1 0 1 0 =
      4 * g 100 + 4 * g 108 + 6 * g 136 + 6 * g 144 + 8 * g 172 + 2 * g 208 := by
  simp only [Phi5, sum_pm, val5]
  norm_num
  ring

theorem Phi5_fftffttfft (g : ℤ → ℝ) :
    Phi5 g 0 0 1 0 0 1 1 0 0 1 =
      2 * g 72 + 2 * g 100 + 2 * g 108 + 8 * g 136 + 4 * g 144 + 10 * g 172 + 2 * g 180 := by
  simp only [Phi5, sum_pm, val5]
  norm_num
  ring

theorem Phi5_fftffttfff (g : ℤ → ℝ) :
    Phi5 g 0 0 1 0 0 1 1 0 0 0 =
      2 * g 90 + 8 * g 118 + 4 * g 126 + 8 * g 154 + 4 * g 162 + 4 * g 190 := by
  simp only [Phi5, sum_pm, val5]
  norm_num
  ring

theorem Phi5_fftfftfttt (g : ℤ → ℝ) :
    Phi5 g 0 0 1 0 0 1 0 1 1 1 =
      4 * g 90 + 4 * g 118 + 4 * g 126 + 12 * g 154 + 4 * g 190 + 2 * g 198 := by
  simp only [Phi5, sum_pm, val5]
  norm_num
  ring

theorem Phi5_fftfftfttf (g : ℤ → ℝ) :
    Phi5 g 0 0 1 0 0 1 0 1 1 0 =
      2 * g 100 + 6 * g 108 + 10 * g 136 + 2 * g 144 + 6 * g 172 + 2 * g 180 + 2 * g 208 := by
  simp only [Phi5, sum_pm, val5]
  norm_num
  ring

theorem Phi5_fftfftftft (g : ℤ → ℝ) :
    Phi5 g 0 0 1 0 0 1 0 1 0 1 =
      8 * g 108 + 12 * g 136 + 8 * g 172 + 2 * g 216 := by
  simp only [Phi5, sum_pm, val5]
  norm_num
  ring

theorem Phi5_fftfftftff (g : ℤ → ℝ) :
    Phi5 g 0 0 1 0 0 1 0 1 0 0 =
      2 * g 90 + 6 * g 118 + 6 * g 126 + 12 * g 154 + 2 * g 190 + 2 * g 198 := by
  simp only [Phi5, sum_pm, val5]
  norm_num
  ring

theorem Phi5_fftfftfftt (g : ℤ → ℝ) :
    Phi5 g 0 0 1 0 0 1 0 0 1 1 =
      2 * g 100 + 6 * g 108 + 10 * g 136 + 2 * g 144 + 6 * g 172 + 2 * g 180 + 2 * g 208 := by
  simp only [Phi5, sum_pm, val5]
  norm_num
  ring

theorem Phi5_fftfftfftf (g : ℤ → ℝ) :
    Phi5 g 0 0 1 0 0 1 0 0 1 0 =
      2 * g 82 + 4 * g 118 + 8 * g 126 + 10 * g 154 + 2 * g 162 + 4 * g 190 := by
  simp only [Phi5, sum_pm, val5]
  norm_num
  ring

theorem Phi5_fftfftffft (g : ℤ → ℝ) :
    Phi5 g 0 0 1 0 0 1 0 0 0 1 =
      2 * g 90 + 6 * g 118 + 6 * g 126 + 12 * g 154 + 2 * g 190 + 2 * g 198 := by
  simp only [Phi5, sum_pm, val5]
  norm_num
  ring

theorem Phi5_fftfftffff (g : ℤ → ℝ) :
    Phi5 g 0 0 1 0 0 1 0 0 0 0 =
      2 * g 100 + 4 * g 108 + 12 * g 136 + 4 * g 144 + 6 * g 172 + 2 * g 180 := by
  simp only [Phi5, sum_pm, val5]
  norm_num
  ring

theorem Phi5_fftffftttt (g : ℤ → ℝ) :
    Phi5 g 0 0 1 0 0 0 1 1 1 1 =
      4 * g 90 + 6 * g 118 + 2 * g 126 + 8 * g 154 + 4 * g 162 + 6 * g 190 := by
  simp only [Phi5, sum_pm, val5]
  norm_num
  ring

theorem Phi5_fftffftttf (g : ℤ → ℝ) :
    Phi5 g 0 0 1 0 0 0 1 1 1 0 =
      4 * g 100 + 4 * g 108 + 6 * g 136 + 6 * g 144 + 8 * g 172 + 2 * g 208 := by
  simp only [Phi5, sum_pm, val5]
  norm_num
  ring

theorem Phi5_fftfffttft (g : ℤ → ℝ) :
    Phi5 g 0 0 1 0 0 0 1 1 0 1 =
      2 * g 100 + 6 * g 108 + 10 * g 136 + 2 * g 144 + 6 * g 172 + 2 * g 180 + 2 * g 208 := by
  simp only [Phi5, sum_pm, val5]
  norm_num
  ring

theorem Phi5_fftfffttff (g : ℤ → ℝ) :
    Phi5 g 0 0 1 0 0 0 1 1 0 0 =
      2 * g 82 + 4 * g 118 + 8 * g 126 + 10 * g 154 + 2 * g 162 + 4 * g 190 := by
  simp only [Phi5, sum_pm, val5]
  norm_num
  ring

theorem Phi5_fftffftftt (g : ℤ → ℝ) :
    Phi5 g 0 0 1 0 0 0 1 0 1 1 =
      2 * g 100 + 6 * g 108 + 10 * g 136 + 2 * g 144 + 6 * g 172 + 2 * g 180 + 2 * g 208 := by
  simp only [Phi5, sum_pm, val5]
  norm_num
  ring

theorem Phi5_fftffftftf (g : ℤ → ℝ) :
    Phi5 g 0 0 1 0 0 0 1 0 1 0 =
      2 * g 82 + 4 * g 118 + 8 * g 126 + 10 * g 154 + 2 * g 162 + 4 * g 190 := by
  simp only [Phi5, sum_pm, val5]
  norm_num
  ring

theorem Phi5_fftffftfft (g : ℤ → ℝ) :
    Phi5 g 0 0 1 0 0 0 1 0 0 1 =
      2 * g 90 + 8 * g 118 + 4 * g 126 + 8 * g 154 + 4 * g 162 + 4 * g 190 := by
  simp only [Phi5, sum_pm, val5]
  norm_num
  ring

theorem Phi5_fftffftfff (g : ℤ → ℝ) :
    Phi5 g 0 0 1 0 0 0 1 0 0 0 =
      4 * g 100 + 2 * g 108 + 8 * g 136 + 8 * g 144 + 8 * g 172 := by
  simp only [Phi5, sum_pm, val5]
  norm_num
  ring

theorem Phi5_fftffffttt (g : ℤ → ℝ) :
    Phi5 g 0 0 1 0 0 0 0 1 1 1 =
      2 * g 72 + 2 * g 100 + 2 * g 108 + 8 * g 136 + 4 * g 144 + 10 * g 172 + 2 * g 180 := by
  simp only [Phi5, sum_pm, val5]
  norm_num
  ring

theorem Phi5_fftffffttf (g : ℤ → ℝ) :
    Phi5 g 0 0 1 0 0 0 0 1 1 0 =
      2 * g 90 + 8 * g 118 + 4 * g 126 + 8 * g 154 + 4 * g 162 + 4 * g 190 := by
  simp only [Phi5, sum_pm, val5]
  norm_num
  ring

theorem Phi5_fftfffftft (g : ℤ → ℝ) :
    Phi5 g 0 0 1 0 0 0 0 1 0 1 =
      2 * g 90 + 6 * g 118 + 6 * g 126 + 12 * g 154 + 2 * g 190 + 2 * g 198 := by
  simp only [Phi5, sum_pm, val5]
  norm_num
  ring

theorem Phi5_fftfffftff (g : ℤ → ℝ) :
    Phi5 g 0 0 1 0 0 0 0 1 0 0 =
      2 * g 100 + 4 * g 108 + 12 * g 136 + 4 * g 144 + 6 * g 172 + 2 * g 180 := by
  simp only [Phi5, sum_pm, val5]
  norm_num
  ring

theorem Phi5_fftffffftt (g : ℤ → ℝ) :
    Phi5 g 0 0 1 0 0 0 0 0 1 1 =
      2 * g 90 + 8 * g 118 + 4 * g 126 + 8 * g 154 + 4 * g 162 + 4 * g 190 := by
  simp only [Phi5, sum_pm, val5]
  norm_num
  ring

theorem Phi5_fftffffftf (g : ℤ → ℝ) :
    Phi5 g 0 0 1 0 0 0 0 0 1 0 =
      4 * g 100 + 2 * g 108 + 8 * g 136 + 8 * g 144 + 8 * g 172 := by
  simp only [Phi5, sum_pm, val5]
  norm_num
  ring

theorem Phi5_fftfffffft (g : ℤ → ℝ) :
    Phi5 g 0 0 1 0 0 0 0 0 0 1 =
      2 * g 100 + 4 * g 108 + 12 * g 136 + 4 * g 144 + 6 * g 172 + 2 * g 180 := by
  simp only [Phi5, sum_pm, val5]
  norm_num
  ring

theorem Phi5_fftfffffff (g : ℤ → ℝ) :
    Phi5 g 0 0 1 0 0 0 0 0 0 0 =
      8 * g 118 + 6 * g 126 + 12 * g 154 + 4 * g 162 := by
  simp only [Phi5, sum_pm, val5]
  norm_num
  ring

theorem Phi5_fffttttttt (g : ℤ → ℝ) :
    Phi5 g 0 0 0 1 1 1 1 1 1 1 =
      2 * g 54 + 2 * g 118 + 6 * g 126 + 12 * g 154 + 2 * g 162 + 6 * g 190 := by
  simp only [Phi5, sum_pm, val5]
  norm_num
  ring

theorem Phi5_fffttttttf (g : ℤ → ℝ) :
    Phi5 g 0 0 0 1 1 1 1 1 1 0 =
      2 * g 72 + 2 * g 100 + 2 * g 108 + 6 * g 136 + 6 * g 144 + 10 * g 172 + 2 * g 208 := by
  simp only [Phi5, sum_pm, val5]
  norm_num
  ring

theorem Phi5_ffftttttft (g : ℤ → ℝ) :
    Phi5 g 0 0 0 1 1 1 1 1 0 1 =
      2 * g 72 + 2 * g 100 + 2 * g 108 + 6 * g 136 + 6 * g 144 + 10 * g 172 + 2 * g 208 := by
  simp only [Phi5, sum_pm, val5]
  norm_num
  ring

theorem Phi5_ffftttttff (g : ℤ → ℝ) :
    Phi5 g 0 0 0 1 1 1 1 1 0 0 =
      2 * g 82 + 2 * g 90 + 2 * g 118 + 6 * g 126 + 10 * g 154 + 2 * g 162 + 6 * g 190 := by
  simp only [Phi5, sum_pm, val5]
  norm_num
  ring

theorem Phi5_fffttttftt (g : ℤ → ℝ) :
    Phi5 g 0 0 0 1 1 1 1 0 1 1 =
      2 * g 72 + 4 * g 108 + 10 * g 136 + 2 * g 144 + 8 * g 172 + 2 * g 180 + 2 * g 208 := by
  simp only [Phi5, sum_pm, val5]
  norm_num
  ring

theorem Phi5_fffttttftf (g : ℤ → ℝ) :
    Phi5 g 0 0 0 1 1 1 1 0 1 0 =
      4 * g 90 + 6 * g 118 + 2 * g 126 + 8 * g 154 + 4 * g 162 + 6 * g 190 := by
  simp only [Phi5, sum_pm, val5]
  norm_num
  ring

theorem Phi5_fffttttfft (g : ℤ → ℝ) :
    Phi5 g 0 0 0 1 1 1 1 0 0 1 =
      4 * g 90 + 6 * g 118 + 2 * g 126 + 8 * g 154 + 4 * g 162 + 6 * g 190 := by
  simp only [Phi5, sum_pm, val5]
  norm_num
  ring

theorem Phi5_fffttttfff (g : ℤ → ℝ) :
    Phi5 g 0 0 0 1 1 1 1 0 0 0 =
      2 * g 100 + 6 * g 108 + 10 * g 136 + 2 * g 144 + 6 * g 172 + 2 * g 180 + 2 * g 208 := by
  simp only [Phi5, sum_pm, val5]
  norm_num
  ring

theorem Phi5_ffftttfttt (g : ℤ → ℝ) :
    Phi5 g 0 0 0 1 1 1 0 1 1 1 =
      2 * g 72 + 2 * g 100 + 2 * g 108 + 6 * g 136 + 6 * g 144 + 10 * g 172 + 2 * g 208 := by
  simp only [Phi5, sum_pm, val5]
  norm_num
  ring

theorem Phi5_ffftttfttf (g : ℤ → ℝ) :
    Phi5 g 0 0 0 1 1 1 0 1 1 0 =
      2 * g 82 + 2 * g 90 + 2 * g 118 + 6 * g 126 + 10 * g 154 + 2 * g 162 + 6 * g 190 := by
  simp only [Phi5, sum_pm, val5]
  norm_num
  ring

theorem Phi5_ffftttftft (g : ℤ → ℝ) :
    Phi5 g 0 0 0 1 1 1 0 1 0 1 =
      2 * g 82 + 2 * g 90 + 2 * g 118 + 6 * g 126 + 10 * g 154 + 2 * g 162 + 6 * g 190 := by
  simp only [Phi5, sum_pm, val5]
  norm_num
  ring

theorem Phi5_ffftttftff (g : ℤ → ℝ) :
    Phi5 g 0 0 0 1 1 1 0 1 0 0 =
      2 * g 64 + 4 * g 108 + 6 * g 136 + 6 * g 144 + 12 * g 172 := by
  simp only [Phi5, sum_pm, val5]
  norm_num
  ring

theorem Phi5_ffftttfftt (g : ℤ → ℝ) :
    Phi5 g 0 0 0 1 1 1 0 0 1 1 =
      2 * g 90 + 6 * g 118 + 6 * g 126 + 10 * g 154 + 2 * g 162 + 2 * g 190 + 2 * g 226 := by
  simp only [Phi5, sum_pm, val5]
  norm_num
  ring

theorem Phi5_ffftttfftf (g : ℤ → ℝ) :
    Phi5 g 0 0 0 1 1 1 0 0 1 0 =
      4 * g 100 + 4 * g 108 + 6 * g 136 + 6 * g 144 + 8 * g 172 + 2 * g 208 := by
  simp only [Phi5, sum_pm, val5]
  norm_num
  ring

theorem Phi5_ffftttffft (g : ℤ → ℝ) :
    Phi5 g 0 0 0 1 1 1 0 0 0 1 =
      4 * g 100 + 4 * g 108 + 6 * g 136 + 6 * g 144 + 8 * g 172 + 2 * g 208 := by
  simp only [Phi5, sum_pm, val5]
  norm_num
  ring

theorem Phi5_ffftttffff (g : ℤ → ℝ) :
    Phi5 g 0 0 0 1 1 1 0 0 0 0 =
      2 * g 82 + 4 * g 118 + 8 * g 126 + 10 * g 154 + 2 * g 162 + 4 * g 190 := by
  simp only [Phi5, sum_pm, val5]
  norm_num
  ring

theorem Phi5_fffttftttt (g : ℤ → ℝ) :
    Phi5 g 0 0 0 1 1 0 1 1 1 1 =
      2 * g 72 + 4 * g 108 + 10 * g 136 + 2 * g 144 + 8 * g 172 + 2 * g 180 + 2 * g 208 := by
  simp only [Phi5, sum_pm, val5]
  norm_num
  ring

theorem Phi5_fffttftttf (g : ℤ → ℝ) :
    Phi5 g 0 0 0 1 1 0 1 1 1 0 =
      4 * g 90 + 6 * g 118 + 2 * g 126 + 8 * g 154 + 4 * g 162 + 6 * g 190 := by
  simp only [Phi5, sum_pm, val5]
  norm_num
  ring

theorem Phi5_fffttfttft (g : ℤ → ℝ) :
    Phi5 g 0 0 0 1 1 0 1 1 0 1 =
      2 * g 90 + 6 * g 118 + 6 * g 126 + 10 * g 154 + 2 * g 162 + 2 * g 190 + 2 * g 226 := by
  simp only [Phi5, sum_pm, val5]
  norm_num
  ring

theorem Phi5_fffttfttff (g : ℤ → ℝ) :
    Phi5 g 0 0 0 1 1 0 1 1 0 0 =
      4 * g 100 + 4 * g 108 + 6 * g 136 + 6 * g 144 + 8 * g 172 + 2 * g 208 := by
  simp only [Phi5, sum_pm, val5]
  norm_num
  ring

theorem Phi5_fffttftftt (g : ℤ → ℝ) :
    Phi5 g 0 0 0 1 1 0 1 0 1 1 =
      4 * g 90 + 4 * g 118 + 4 * g 126 + 12 * g 154 + 4 * g 190 + 2 * g 198 := by
  simp only [Phi5, sum_pm, val5]
  norm_num
  ring

theorem Phi5_fffttftftf (g : ℤ → ℝ) :
    Phi5 g 0 0 0 1 1 0 1 0 1 0 =
      2 * g 72 + 2 * g 100 + 2 * g 108 + 8 * g 136 + 4 * g 144 + 10 * g 172 + 2 * g 180 := by
  simp only [Phi5, sum_pm, val5]
  norm_num
  ring

theorem Phi5_fffttftfft (g : ℤ → ℝ) :
    Phi5 g 0 0 0 1 1 0 1 0 0 1 =
      2 * g 100 + 6 * g 108 + 10 * g 136 + 2 * g 144 + 6 * g 172 + 2 * g 180 + 2 * g 208 := by
  simp only [Phi5, sum_pm, val5]
  norm_num
  ring

theorem Phi5_fffttftfff (g : ℤ → ℝ) :
    Phi5 g 0 0 0 1 1 0 1 0 0 0 =
      2 * g 90 + 8 * g 118 + 4 * g 126 + 8 * g 154 + 4 * g 162 + 4 * g 190 := by
  simp only [Phi5, sum_pm, val5]
  norm_num
  ring

theorem Phi5_fffttffttt (g : ℤ → ℝ) :
    Phi5 g 0 0 0 1 1 0 0 1 1 1 =
      4 * g 90 + 6 * g 118 + 2 * g 126 + 8 * g 154 + 4 * g 162 + 6 * g 190 := by
  simp only [Phi5, sum_pm, val5]
  norm_num
  ring

theorem Phi5_fffttffttf (g : ℤ → ℝ) :
    Phi5 g 0 0 0 1 1 0 0 1 1 0 =
      2 * g 100 + 6 * g 108 + 10 * g 136 + 2 * g 144 + 6 * g 172 + 2 * g 180 + 2 * g 208 := by
  simp only [Phi5, sum_pm, val5]
  norm_num
  ring

theorem Phi5_fffttfftft (g : ℤ → ℝ) :
    Phi5 g 0 0 0 1 1 0 0 1 0 1 =
      4 * g 100 + 4 * g 108 + 6 * g 136 + 6 * g 144 + 8 * g 172 + 2 * g 208 := by
  simp only [Phi5, sum_pm, val5]
  norm_num
  ring

theorem Phi5_fffttfftff (g : ℤ → ℝ) :
    Phi5 g 0 0 0 1 1 0 0 1 0 0 =
      2 * g 82 + 4 * g 118 + 8 * g 126 + 10 * g 154 + 2 * g 162 + 4 * g 190 := by
  simp only [Phi5, sum_pm, val5]
  norm_num
  ring

theorem Phi5_fffttffftt (g : ℤ → ℝ) :
    Phi5 g 0 0 0 1 1 0 0 0 1 1 =
      2 * g 100 + 6 * g 108 + 10 * g 136 + 2 * g 144 + 6 * g 172 + 2 * g 180 + 2 * g 208 := by
  simp only [Phi5, sum_pm, val5]
  norm_num
  ring

theorem Phi5_fffttffftf (g : ℤ → ℝ) :
    Phi5 g 0 0 0 1 1 0 0 0 1 0 =
      2 * g 90 + 8 * g 118 + 4 * g 126 + 8 * g 154 + 4 * g 162 + 4 * g 190 := by
  simp only [Phi5, sum_pm, val5]
  norm_num
  ring

theorem Phi5_fffttfffft (g : ℤ → ℝ) :
    Phi5 g 0 0 0 1 1 0 0 0 0 1 =
      2 * g 82 + 4 * g 118 + 8 * g 126 + 10 * g 154 + 2 * g 162 + 4 * g 190 := by
  simp only [Phi5, sum_pm, val5]
  norm_num
  ring

theorem Phi5_fffttfffff (g : ℤ → ℝ) :
    Phi5 g 0 0 0 1 1 0 0 0 0 0 =
      4 * g 100 + 2 * g 108 + 8 * g 136 + 8 * g 144 + 8 * g 172 := by
  simp only [Phi5, sum_pm, val5]
  norm_num
  ring

theorem Phi5_ffftfttttt (g : ℤ → ℝ) :
    Phi5 g 0 0 0 1 0 1 1 1 1 1 =
      2 * g 72 + 4 * g 108 + 10 * g 136 + 2 * g 144 + 8 * g 172 + 2 * g 180 + 2 * g 208 := by
  simp only [Phi5, sum_pm, val5]
  norm_num
  ring

theorem Phi5_ffftfttttf (g : ℤ → ℝ) :
    Phi5 g 0 0 0 1 0 1 1 1 1 0 =
      2 * g 90 + 6 * g 118 + 6 * g 126 + 10 * g 154 + 2 * g 162 + 2 * g 190 + 2 * g 226 := by
  simp only [Phi5, sum_pm, val5]
  norm_num
  ring

theorem Phi5_ffftftttft (g : ℤ → ℝ) :
    Phi5 g 0 0 0 1 0 1 1 1 0 1 =
      4 * g 90 + 6 * g 118 + 2 * g 126 + 8 * g 154 + 4 * g 162 + 6 * g 190 := by
  simp only [Phi5, sum_pm, val5]
  norm_num
  ring

theorem Phi5_ffftftttff (g : ℤ → ℝ) :
    Phi5 g 0 0 0 1 0 1 1 1 0 0 =
      4 * g 100 + 4 * g 108 + 6 * g 136 + 6 * g 144 + 8 * g 172 + 2 * g 208 := by
  simp only [Phi5, sum_pm, val5]
  norm_num
  ring

theorem Phi5_ffftfttftt (g : ℤ → ℝ) :
    Phi5 g 0 0 0 1 0 1 1 0 1 1 =
      4 * g 90 + 4 * g 118 + 4 * g 126 + 12 * g 154 + 4 * g 190 + 2 * g 198 := by
  simp only [Phi5, sum_pm, val5]
  norm_num
  ring

theorem Phi5_ffftfttftf (g : ℤ → ℝ) :
    Phi5 g 0 0 0 1 0 1 1 0 1 0 =
      2 * g 100 + 6 * g 108 + 10 * g 136 + 2 * g 144 + 6 * g 172 + 2 * g 180 + 2 * g 208 := by
  simp only [Phi5, sum_pm, val5]
  norm_num
  ring

theorem Phi5_ffftfttfft (g : ℤ → ℝ) :
    Phi5 g 0 0 0 1 0 1 1 0 0 1 =
      2 * g 72 + 2 * g 100 + 2 * g 108 + 8 * g 136 + 4 * g 144 + 10 * g 172 + 2 * g 180 := by
  simp only [Phi5, sum_pm, val5]
  norm_num
  ring

theorem Phi5_ffftfttfff (g : ℤ → ℝ) :
    Phi5 g 0 0 0 1 0 1 1 0 0 0 =
      2 * g 90 + 8 * g 118 + 4 * g 126 + 8 * g 154 + 4 * g 162 + 4 * g 190 := by
  simp only [Phi5, sum_pm, val5]
  norm_num
  ring

theorem Phi5_ffftftfttt (g : ℤ → ℝ) :
    Phi5 g 0 0 0 1 0 1 0 1 1 1 =
      4 * g 90 + 6 * g 118 + 2 * g 126 + 8 * g 154 + 4 * g 162 + 6 * g 190 := by
  simp only [Phi5, sum_pm, val5]
  norm_num
  ring

theorem Phi5_ffftftfttf (g : ℤ → ℝ) :
    Phi5 g 0 0 0 1 0 1 0 1 1 0 =
      4 * g 100 + 4 * g 108 + 6 * g 136 + 6 * g 144 + 8 * g 172 + 2 * g 208 := by
  simp only [Phi5, sum_pm, val5]
  norm_num
  ring

theorem Phi5_ffftftftft (g : ℤ → ℝ) :
    Phi5 g 0 0 0 1 0 1 0 1 0 1 =
      2 * g 100 + 6 * g 108 + 10 * g 136 + 2 * g 144 + 6 * g 172 + 2 * g 180 + 2 * g 208 := by
  simp only [Phi5, sum_pm, val5]
  norm_num
  ring

theorem Phi5_ffftftftff (g : ℤ → ℝ) :
    Phi5 g 0 0 0 1 0 1 0 1 0 0 =
      2 * g 82 + 4 * g 118 + 8 * g 126 + 10 * g 154 + 2 * g 162 + 4 * g 190 := by
  simp only [Phi5, sum_pm, val5]
  norm_num
  ring

theorem Phi5_ffftftfftt (g : ℤ → ℝ) :
    Phi5 g 0 0 0 1 0 1 0 0 1 1 =
      2 * g 100 + 6 * g 108 + 10 * g 136 + 2 * g 144 + 6 * g 172 + 2 * g 180 + 2 * g 208 := by
  simp only [Phi5, sum_pm, val5]
  norm_num
  ring

theorem Phi5_ffftftfftf (g : ℤ → ℝ) :
    Phi5 g 0 0 0 1 0 1 0 0 1 0 =
      2 * g 82 + 4 * g 118 + 8 * g 126 + 10 * g 154 + 2 * g 162 + 4 * g 190 := by
  simp only [Phi5, sum_pm, val5]
  norm_num
  ring

theorem Phi5_ffftftffft (g : ℤ → ℝ) :
    Phi5 g 0 0 0 1 0 1 0 0 0 1 =
      2 * g 90 + 8 * g 118 + 4 * g 126 + 8 * g 154 + 4 * g 162 + 4 * g 190 := by
  simp only [Phi5, sum_pm, val5]
  norm_num
  ring

theorem Phi5_ffftftffff (g : ℤ → ℝ) :
    Phi5 g 0 0 0 1 0 1 0 0 0 0 =
      4 * g 100 + 2 * g 108 + 8 * g 136 + 8 * g 144 + 8 * g 172 := by
  simp only [Phi5, sum_pm, val5]
  norm_num
  ring

theorem Phi5_ffftfftttt (g : ℤ → ℝ) :
    Phi5 g 0 0 0 1 0 0 1 1 1 1 =
      4 * g 90 + 4 * g 118 + 4 * g 126 + 12 * g 154 + 4 * g 190 + 2 * g 198 := by
  simp only [Phi5, sum_pm, val5]
  norm_num
  ring

theorem Phi5_ffftfftttf (g : ℤ → ℝ) :
    Phi5 g 0 0 0 1 0 0 1 1 1 0 =
      2 * g 100 + 6 * g 108 + 10 * g 136 + 2 * g 144 + 6 * g 172 + 2 * g 180 + 2 * g 208 := by
  simp only [Phi5, sum_pm, val5]
  norm_num
  ring

theorem Phi5_ffftffttft (g : ℤ → ℝ) :
    Phi5 g 0 0 0 1 0 0 1 1 0 1 =
      2 * g 100 + 6 * g 108 + 10 * g 136 + 2 * g 144 + 6 * g 172 + 2 * g 180 + 2 * g 208 := by
  simp only [Phi5, sum_pm, val5]
  norm_num
  ring

theorem Phi5_ffftffttff (g : ℤ → ℝ) :
    Phi5 g 0 0 0 1 0 0 1 1 0 0 =
      2 * g 82 + 4 * g 118 + 8 * g 126 + 10 * g 154 + 2 * g 162 + 4 * g 190 := by
  simp only [Phi5, sum_pm, val5]
  norm_num
  ring

theorem Phi5_ffftfftftt (g : ℤ → ℝ) :
    Phi5 g 0 0 0 1 0 0 1 0 1 1 =
      8 * g 108 + 12 * g 136 + 8 * g 172 + 2 * g 216 := by
  simp only [Phi5, sum_pm, val5]
  norm_num
  ring

theorem Phi5_ffftfftftf (g : ℤ → ℝ) :
    Phi5 g 0 0 0 1 0 0 1 0 1 0 =
      2 * g 90 + 6 * g 118 + 6 * g 126 + 12 * g 154 + 2 * g 190 + 2 * g 198 := by
  simp only [Phi5, sum_pm, val5]
  norm_num
  ring

theorem Phi5_ffftfftfft (g : ℤ → ℝ) :
    Phi5 g 0 0 0 1 0 0 1 0 0 1 =
      2 * g 90 + 6 * g 118 + 6 * g 126 + 12 * g 154 + 2 * g 190 + 2 * g 198 := by
  simp only [Phi5, sum_pm, val5]
  norm_num
  ring

theorem Phi5_ffftfftfff (g : ℤ → ℝ) :
    Phi5 g 0 0 0 1 0 0 1 0 0 0 =
      2 * g 100 + 4 * g 108 + 12 * g 136 + 4 * g 144 + 6 * g 172 + 2 * g 180 := by
  simp only [Phi5, sum_pm, val5]
  norm_num
  ring

theorem Phi5_ffftfffttt (g : ℤ → ℝ) :
    Phi5 g 0 0 0 1 0 0 0 1 1 1 =
      2 * g 72 + 2 * g 100 + 2 * g 108 + 8 * g 136 + 4 * g 144 + 10 * g 172 + 2 * g 180 := by
  simp only [Phi5, sum_pm, val5]
  norm_num
  ring

theorem Phi5_ffftfffttf (g : ℤ → ℝ) :
    Phi5 g 0 0 0 1 0 0 0 1 1 0 =
      2 * g 90 + 8 * g 118 + 4 * g 126 + 8 * g 154 + 4 * g 162 + 4 * g 190 := by
  simp only [Phi5, sum_pm, val5]
  norm_num
  ring

theorem Phi5_ffftffftft (g : ℤ → ℝ) :
    Phi5 g 0 0 0 1 0 0 0 1 0 1 =
      2 * g 90 + 8 * g 118 + 4 * g 126 + 8 * g 154 + 4 * g 162 + 4 * g 190 := by
  simp only [Phi5, sum_pm, val5]
  norm_num
  ring

theorem Phi5_ffftffftff (g : ℤ → ℝ) :
    Phi5 g 0 0 0 1 0 0 0 1 0 0 =
      4 * g 100 + 2 * g 108 + 8 * g 136 + 8 * g 144 + 8 * g 172 := by
  simp only [Phi5, sum_pm, val5]
  norm_num
  ring

theorem Phi5_ffftfffftt (g : ℤ → ℝ) :
    Phi5 g 0 0 0 1 0 0 0 0 1 1 =
      2 * g 90 + 6 * g 118 + 6 * g 126 + 12 * g 154 + 2 * g 190 + 2 * g 198 := by
  simp only [Phi5, sum_pm, val5]
  norm_num
  ring

theorem Phi5_ffftfffftf (g : ℤ → ℝ) :
    Phi5 g 0 0 0 1 0 0 0 0 1 0 =
      2 * g 100 + 4 * g 108 + 12 * g 136 + 4 * g 144 + 6 * g 172 + 2 * g 180 := by
  simp only [Phi5, sum_pm, val5]
  norm_num
  ring

theorem Phi5_ffftffffft (g : ℤ → ℝ) :
    Phi5 g 0 0 0 1 0 0 0 0 0 1 =
      2 * g 100 + 4 * g 108 + 12 * g 136 + 4 * g 144 + 6 * g 172 + 2 * g 180 := by
  simp only [Phi5, sum_pm, val5]
  norm_num
  ring

theorem Phi5_ffftffffff (g : ℤ → ℝ) :
    Phi5 g 0 0 0 1 0 0 0 0 0 0 =
      8 * g 118 + 6 * g 126 + 12 * g 154 + 4 * g 162 := by
  simp only [Phi5, sum_pm, val5]
  norm_num
  ring

theorem Phi5_fffftttttt (g : ℤ → ℝ) :
    Phi5 g 0 0 0 0 1 1 1 1 1 1 =
      2 * g 36 + 8 * g 136 + 8 * g 144 + 12 * g 172 := by
  simp only [Phi5, sum_pm, val5]
  norm_num
  ring

theorem Phi5_fffftttttf (g : ℤ → ℝ) :
    Phi5 g 0 0 0 0 1 1 1 1 1 0 =
      2 * g 54 + 4 * g 118 + 4 * g 126 + 12 * g 154 + 4 * g 162 + 4 * g 190 := by
  simp only [Phi5, sum_pm, val5]
  norm_num
  ring

theorem Phi5_ffffttttft (g : ℤ → ℝ) :
    Phi5 g 0 0 0 0 1 1 1 1 0 1 =
      2 * g 54 + 4 * g 118 + 4 * g 126 + 12 * g 154 + 4 * g 162 + 4 * g 190 := by
  simp only [Phi5, sum_pm, val5]
  norm_num
  ring

theorem Phi5_ffffttttff (g : ℤ → ℝ) :
    Phi5 g 0 0 0 0 1 1 1 1 0 0 =
      2 * g 72 + 2 * g 100 + 2 * g 108 + 8 * g 136 + 4 * g 144 + 10 * g 172 + 2 * g 180 := by
  simp only [Phi5, sum_pm, val5]
  norm_num
  ring

theorem Phi5_fffftttftt (g : ℤ → ℝ) :
    Phi5 g 0 0 0 0 1 1 1 0 1 1 =
      2 * g 54 + 4 * g 118 + 4 * g 126 + 12 * g 154 + 4 * g 162 + 4 * g 190 := by
  simp only [Phi5, sum_pm, val5]
  norm_num
  ring

theorem Phi5_fffftttftf (g : ℤ → ℝ) :
    Phi5 g 0 0 0 0 1 1 1 0 1 0 =
      2 * g 72 + 2 * g 100 + 2 * g 108 + 8 * g 136 + 4 * g 144 + 10 * g 172 + 2 * g 180 := by
  simp only [Phi5, sum_pm, val5]
  norm_num
  ring

theorem Phi5_fffftttfft (g : ℤ → ℝ) :
    Phi5 g 0 0 0 0 1 1 1 0 0 1 =
      2 * g 72 + 2 * g 100 + 2 * g 108 + 8 * g 136 + 4 * g 144 + 10 * g 172 + 2 * g 180 := by
  simp only [Phi5, sum_pm, val5]
  norm_num
  ring

theorem Phi5_fffftttfff (g : ℤ → ℝ) :
    Phi5 g 0 0 0 0 1 1 1 0 0 0 =
      2 * g 90 + 6 * g 118 + 6 * g 126 + 12 * g 154 + 2 * g 190 + 2 * g 198 := by
  simp only [Phi5, sum_pm, val5]
  norm_num
  ring

theorem Phi5_ffffttfttt (g : ℤ → ℝ) :
    Phi5 g 0 0 0 0 1 1 0 1 1 1 =
      2 * g 54 + 4 * g 118 + 4 * g 126 + 12 * g 154 + 4 * g 162 + 4 * g 190 := by
  simp only [Phi5, sum_pm, val5]
  norm_num
  ring

theorem Phi5_ffffttfttf (g : ℤ → ℝ) :
    Phi5 g 0 0 0 0 1 1 0 1 1 0 =
      2 * g 72 + 2 * g 100 + 2 * g 108 + 8 * g 136 + 4 * g 144 + 10 * g 172 + 2 * g 180 := by
  simp only [Phi5, sum_pm, val5]
  norm_num
  ring

theorem Phi5_ffffttftft (g : ℤ → ℝ) :
    Phi5 g 0 0 0 0 1 1 0 1 0 1 =
      2 * g 72 + 2 * g 100 + 2 * g 108 + 8 * g 136 + 4 * g 144 + 10 * g 172 + 2 * g 180 := by
  simp only [Phi5, sum_pm, val5]
  norm_num
  ring

theorem Phi5_ffffttftff (g : ℤ → ℝ) :
    Phi5 g 0 0 0 0 1 1 0 1 0 0 =
      2 * g 82 + 4 * g 90 + 18 * g 154 + 6 * g 162 := by
  simp only [Phi5, sum_pm, val5]
  norm_num
  ring

theorem Phi5_ffffttfftt (g : ℤ → ℝ) :
    Phi5 g 0 0 0 0 1 1 0 0 1 1 =
      2 * g 72 + 16 * g 136 + 8 * g 144 + 4 * g 208 := by
  simp only [Phi5, sum_pm, val5]
  norm_num
  ring

theorem Phi5_ffffttfftf (g : ℤ → ℝ) :
    Phi5 g 0 0 0 0 1 1 0 0 1 0 =
      2 * g 90 + 8 * g 118 + 4 * g 126 + 8 * g 154 + 4 * g 162 + 4 * g 190 := by
  simp only [Phi5, sum_pm, val5]
  norm_num
  ring

theorem Phi5_ffffttffft (g : ℤ → ℝ) :
    Phi5 g 0 0 0 0 1 1 0 0 0 1 =
      2 * g 90 + 8 * g 118 + 4 * g 126 + 8 * g 154 + 4 * g 162 + 4 * g 190 := by
  simp only [Phi5, sum_pm, val5]
  norm_num
  ring

theorem Phi5_ffffttffff (g : ℤ → ℝ) :
    Phi5 g 0 0 0 0 1 1 0 0 0 0 =
      2 * g 100 + 4 * g 108 + 12 * g 136 + 4 * g 144 + 6 * g 172 + 2 * g 180 := by
  simp only [Phi5, sum_pm, val5]
  norm_num
  ring

theorem Phi5_fffftftttt (g : ℤ → ℝ) :
    Phi5 g 0 0 0 0 1 0 1 1 1 1 =
      2 * g 54 + 4 * g 118 + 4 * g 126 + 12 * g 154 + 4 * g 162 + 4 * g 190 := by
  simp only [Phi5, sum_pm, val5]
  norm_num
  ring

theorem Phi5_fffftftttf (g : ℤ → ℝ) :
    Phi5 g 0 0 0 0 1 0 1 1 1 0 =
      2 * g 72 + 2 * g 100 + 2 * g 108 + 8 * g 136 + 4 * g 144 + 10 * g 172 + 2 * g 180 := by
  simp only [Phi5, sum_pm, val5]
  norm_num
  ring

theorem Phi5_fffftfttft (g : ℤ → ℝ) :
    Phi5 g 0 0 0 0 1 0 1 1 0 1 =
      2 * g 72 + 16 * g 136 + 8 * g 144 + 4 * g 208 := by
  simp only [Phi5, sum_pm, val5]
  norm_num
  ring

theorem Phi5_fffftfttff (g : ℤ → ℝ) :
    Phi5 g 0 0 0 0 1 0 1 1 0 0 =
      2 * g 90 + 8 * g 118 + 4 * g 126 + 8 * g 154 + 4 * g 162 + 4 * g 190 := by
  simp only [Phi5, sum_pm, val5]
  norm_num
  ring

theorem Phi5_fffftftftt (g : ℤ → ℝ) :
    Phi5 g 0 0 0 0 1 0 1 0 1 1 =
      2 * g 72 + 2 * g 100 + 2 * g 108 + 8 * g 136 + 4 * g 144 + 10 * g 172 + 2 * g 180 := by
  simp only [Phi5, sum_pm, val5]
  norm_num
  ring

theorem Phi5_fffftftftf (g : ℤ → ℝ) :
    Phi5 g 0 0 0 0 1 0 1 0 1 0 =
      2 * g 82 + 4 * g 90 + 18 * g 154 + 6 * g 162 := by
  simp only [Phi5, sum_pm, val5]
  norm_num
  ring

theorem Phi5_fffftftfft (g : ℤ → ℝ) :
    Phi5 g 0 0 0 0 1 0 1 0 0 1 =
      2 * g 90 + 8 * g 118 + 4 * g 126 + 8 * g 154 + 4 * g 162 + 4 * g 190 := by
  simp only [Phi5, sum_pm, val5]
  norm_num
  ring

theorem Phi5_fffftftfff (g : ℤ → ℝ) :
    Phi5 g 0 0 0 0 1 0 1 0 0 0 =
      2 * g 100 + 4 * g 108 + 12 * g 136 + 4 * g 144 + 6 * g 172 + 2 * g 180 := by
  simp only [Phi5, sum_pm, val5]
  norm_num
  ring

theorem Phi5_fffftffttt (g : ℤ → ℝ) :
    Phi5 g 0 0 0 0 1 0 0 1 1 1 =
      2 * g 72 + 2 * g 100 + 2 * g 108 + 8 * g 136 + 4 * g 144 + 10 * g 172 + 2 * g 180 := by
  simp only [Phi5, sum_pm, val5]
  norm_num
  ring

theorem Phi5_fffftffttf (g : ℤ → ℝ) :
    Phi5 g 0 0 0 0 1 0 0 1 1 0 =
      2 * g 90 + 6 * g 118 + 6 * g 126 + 12 * g 154 + 2 * g 190 + 2 * g 198 := by
  simp only [Phi5, sum_pm, val5]
  norm_num
  ring

theorem Phi5_fffftfftft (g : ℤ → ℝ) :
    Phi5 g 0 0 0 0 1 0 0 1 0 1 =
      2 * g 90 + 8 * g 118 + 4 * g 126 + 8 * g 154 + 4 * g 162 + 4 * g 190 := by
  simp only [Phi5, sum_pm, val5]
  norm_num
  ring

theorem Phi5_fffftfftff (g : ℤ → ℝ) :
    Phi5 g 0 0 0 0 1 0 0 1 0 0 =
      2 * g 100 + 4 * g 108 + 12 * g 136 + 4 * g 144 + 6 * g 172 + 2 * g 180 := by
  simp only [Phi5, sum_pm, val5]
  norm_num
  ring

theorem Phi5_fffftffftt (g : ℤ → ℝ) :
    Phi5 g 0 0 0 0 1 0 0 0 1 1 =
      2 * g 90 + 8 * g 118 + 4 * g 126 + 8 * g 154 + 4 * g 162 + 4 * g 190 := by
  simp only [Phi5, sum_pm, val5]
  norm_num
  ring

theorem Phi5_fffftffftf (g : ℤ → ℝ) :
    Phi5 g 0 0 0 0 1 0 0 0 1 0 =
      2 * g 100 + 4 * g 108 + 12 * g 136 + 4 * g 144 + 6 * g 172 + 2 * g 180 := by
  simp only [Phi5, sum_pm, val5]
  norm_num
  ring

theorem Phi5_fffftfffft (g : ℤ → ℝ) :
    Phi5 g 0 0 0 0 1 0 0 0 0 1 =
      4 * g 100 + 2 * g 108 + 8 * g 136 + 8 * g 144 + 8 * g 172 := by
  simp only [Phi5, sum_pm, val5]
  norm_num
  ring

theorem Phi5_fffftfffff (g : ℤ → ℝ) :
    Phi5 g 0 0 0 0 1 0 0 0 0 0 =
      8 * g 118 + 6 * g 126 + 12 * g 154 + 4 * g 162 := by
  simp only [Phi5, sum_pm, val5]
  norm_num
  ring

theorem Phi5_fffffttttt (g : ℤ → ℝ) :
    Phi5 g 0 0 0 0 0 1 1 1 1 1 =
      2 * g 54 + 4 * g 118 + 4 * g 126 + 12 * g 154 + 4 * g 162 + 4 * g 190 := by
  simp only [Phi5, sum_pm, val5]
  norm_num
  ring

theorem Phi5_fffffttttf (g : ℤ → ℝ) :
    Phi5 g 0 0 0 0 0 1 1 1 1 0 =
      2 * g 72 + 16 * g 136 + 8 * g 144 + 4 * g 208 := by
  simp only [Phi5, sum_pm, val5]
  norm_num
  ring

theorem Phi5_ffffftttft (g : ℤ → ℝ) :
    Phi5 g 0 0 0 0 0 1 1 1 0 1 =
      2 * g 72 + 2 * g 100 + 2 * g 108 + 8 * g 136 + 4 * g 144 + 10 * g 172 + 2 * g 180 := by
  simp only [Phi5, sum_pm, val5]
  norm_num
  ring

theorem Phi5_ffffftttff (g : ℤ → ℝ) :
    Phi5 g 0 0 0 0 0 1 1 1 0 0 =
      2 * g 90 + 8 * g 118 + 4 * g 126 + 8 * g 154 + 4 * g 162 + 4 * g 190 := by
  simp only [Phi5, sum_pm, val5]
  norm_num
  ring

theorem Phi5_fffffttftt (g : ℤ → ℝ) :
    Phi5 g 0 0 0 0 0 1 1 0 1 1 =
      2 * g 72 + 2 * g 100 + 2 * g 108 + 8 * g 136 + 4 * g 144 + 10 * g 172 + 2 * g 180 := by
  simp only [Phi5, sum_pm, val5]
  norm_num
  ring

theorem Phi5_fffffttftf (g : ℤ → ℝ) :
    Phi5 g 0 0 0 0 0 1 1 0 1 0 =
      2 * g 90 + 8 * g 118 + 4 * g 126 + 8 * g 154 + 4 * g 162 + 4 * g 190 := by
  simp only [Phi5, sum_pm, val5]
  norm_num
  ring

theorem Phi5_fffffttfft (g : ℤ → ℝ) :
    Phi5 g 0 0 0 0 0 1 1 0 0 1 =
      2 * g 82 + 4 * g 90 + 18 * g 154 + 6 * g 162 := by
  simp only [Phi5, sum_pm, val5]
  norm_num
  ring

theorem Phi5_fffffttfff (g : ℤ → ℝ) :
    Phi5 g 0 0 0 0 0 1 1 0 0 0 =
      2 * g 100 + 4 * g 108 + 12 * g 136 + 4 * g 144 + 6 * g 172 + 2 * g 180 := by
  simp only [Phi5, sum_pm, val5]
  norm_num
  ring

theorem Phi5_ffffftfttt (g : ℤ → ℝ) :
    Phi5 g 0 0 0 0 0 1 0 1 1 1 =
      2 * g 72 + 2 * g 100 + 2 * g 108 + 8 * g 136 + 4 * g 144 + 10 * g 172 + 2 * g 180 := by
  simp only [Phi5, sum_pm, val5]
  norm_num
  ring

theorem Phi5_ffffftfttf (g : ℤ → ℝ) :
    Phi5 g 0 0 0 0 0 1 0 1 1 0 =
      2 * g 90 + 8 * g 118 + 4 * g 126 + 8 * g 154 + 4 * g 162 + 4 * g 190 := by
  simp only [Phi5, sum_pm, val5]
  norm_num
  ring

theorem Phi5_ffffftftft (g : ℤ → ℝ) :
    Phi5 g 0 0 0 0 0 1 0 1 0 1 =
      2 * g 90 + 6 * g 118 + 6 * g 126 + 12 * g 154 + 2 * g 190 + 2 * g 198 := by
  simp only [Phi5, sum_pm, val5]
  norm_num
  ring

theorem Phi5_ffffftftff (g : ℤ → ℝ) :
    Phi5 g 0 0 0 0 0 1 0 1 0 0 =
      2 * g 100 + 4 * g 108 + 12 * g 136 + 4 * g 144 + 6 * g 172 + 2 * g 180 := by
  simp only [Phi5, sum_pm, val5]
  norm_num
  ring

theorem Phi5_ffffftfftt (g : ℤ → ℝ) :
    Phi5 g 0 0 0 0 0 1 0 0 1 1 =
      2 * g 90 + 8 * g 118 + 4 * g 126 + 8 * g 154 + 4 * g 162 + 4 * g 190 := by
  simp only [Phi5, sum_pm, val5]
  norm_num
  ring

theorem Phi5_ffffftfftf (g : ℤ → ℝ) :
    Phi5 g 0 0 0 0 0 1 0 0 1 0 =
      4 * g 100 + 2 * g 108 + 8 * g 136 + 8 * g 144 + 8 * g 172 := by
  simp only [Phi5, sum_pm, val5]
  norm_num
  ring

theorem Phi5_ffffftffft (g : ℤ → ℝ) :
    Phi5 g 0 0 0 0 0 1 0 0 0 1 =
      2 * g 100 + 4 * g 108 + 12 * g 136 + 4 * g 144 + 6 * g 172 + 2 * g 180 := by
  simp only [Phi5, sum_pm, val5]
  norm_num
  ring

theorem Phi5_ffffftffff (g : ℤ → ℝ) :
    Phi5 g 0 0 0 0 0 1 0 0 0 0 =
      8 * g 118 + 6 * g 126 + 12 * g 154 + 4 * g 162 := by
  simp only [Phi5, sum_pm, val5]
  norm_num
  ring

theorem Phi5_fffffftttt (g : ℤ → ℝ) :
    Phi5 g 0 0 0 0 0 0 1 1 1 1 =
      2 * g 72 + 2 * g 100 + 2 * g 108 + 8 * g 136 + 4 * g 144 + 10 * g 172 + 2 * g 180 := by
  simp only [Phi5, sum_pm, val5]
  norm_num
  ring

theorem Phi5_fffffftttf (g : ℤ → ℝ) :
    Phi5 g 0 0 0 0 0 0 1 1 1 0 =
      2 * g 90 + 8 * g 118 + 4 * g 126 + 8 * g 154 + 4 * g 162 + 4 * g 190 := by
  simp only [Phi5, sum_pm, val5]
  norm_num
  ring

theorem Phi5_ffffffttft (g : ℤ → ℝ) :
    Phi5 g 0 0 0 0 0 0 1 1 0 1 =
      2 * g 90 + 8 * g 118 + 4 * g 126 + 8 * g 154 + 4 * g 162 + 4 * g 190 := by
  simp only [Phi5, sum_pm, val5]
  norm_num
  ring

theorem Phi5_ffffffttff (g : ℤ → ℝ) :
    Phi5 g 0 0 0 0 0 0 1 1 0 0 =
      4 * g 100 + 2 * g 108 + 8 * g 136 + 8 * g 144 + 8 * g 172 := by
  simp only [Phi5, sum_pm, val5]
  norm_num
  ring

theorem Phi5_fffffftftt (g : ℤ → ℝ) :
    Phi5 g 0 0 0 0 0 0 1 0 1 1 =
      2 * g 90 + 6 * g 118 + 6 * g 126 + 12 * g 154 + 2 * g 190 + 2 * g 198 := by
  simp only [Phi5, sum_pm, val5]
  norm_num
  ring

theorem Phi5_fffffftftf (g : ℤ → ℝ) :
    Phi5 g 0 0 0 0 0 0 1 0 1 0 =
      2 * g 100 + 4 * g 108 + 12 * g 136 + 4 * g 144 + 6 * g 172 + 2 * g 180 := by
  simp only [Phi5, sum_pm, val5]
  norm_num
  ring

theorem Phi5_fffffftfft (g : ℤ → ℝ) :
    Phi5 g 0 0 0 0 0 0 1 0 0 1 =
      2 * g 100 + 4 * g 108 + 12 * g 136 + 4 * g 144 + 6 * g 172 + 2 * g 180 := by
  simp only [Phi5, sum_pm, val5]
  norm_num
  ring

theorem Phi5_fffffftfff (g : ℤ → ℝ) :
    Phi5 g 0 0 0 0 0 0 1 0 0 0 =
      8 * g 118 + 6 * g 126 + 12 * g 154 + 4 * g 162 := by
  simp only [Phi5, sum_pm, val5]
  norm_num
  ring

theorem Phi5_fffffffttt (g : ℤ → ℝ) :
    Phi5 g 0 0 0 0 0 0 0 1 1 1 =
      2 * g 82 + 4 * g 90 + 18 * g 154 + 6 * g 162 := by
  simp only [Phi5, sum_pm, val5]
  norm_num
  ring

theorem Phi5_fffffffttf (g : ℤ → ℝ) :
    Phi5 g 0 0 0 0 0 0 0 1 1 0 =
      2 * g 100 + 4 * g 108 + 12 * g 136 + 4 * g 144 + 6 * g 172 + 2 * g 180 := by
  simp only [Phi5, sum_pm, val5]
  norm_num
  ring

theorem Phi5_ffffffftft (g : ℤ → ℝ) :
    Phi5 g 0 0 0 0 0 0 0 1 0 1 =
      2 * g 100 + 4 * g 108 + 12 * g 136 + 4 * g 144 + 6 * g 172 + 2 * g 180 := by
  simp only [Phi5, sum_pm, val5]
  norm_num
  ring

theorem Phi5_ffffffftff (g : ℤ → ℝ) :
    Phi5 g 0 0 0 0 0 0 0 1 0 0 =
      8 * g 118 + 6 * g 126 + 12 * g 154 + 4 * g 162 := by
  simp only [Phi5, sum_pm, val5]
  norm_num
  ring

theorem Phi5_fffffffftt (g : ℤ → ℝ) :
    Phi5 g 0 0 0 0 0 0 0 0 1 1 =
      2 * g 100 + 4 * g 108 + 12 * g 136 + 4 * g 144 + 6 * g 172 + 2 * g 180 := by
  simp only [Phi5, sum_pm, val5]
  norm_num
  ring

theorem Phi5_fffffffftf (g : ℤ → ℝ) :
    Phi5 g 0 0 0 0 0 0 0 0 1 0 =
      8 * g 118 + 6 * g 126 + 12 * g 154 + 4 * g 162 := by
  simp only [Phi5, sum_pm, val5]
  norm_num
  ring

theorem Phi5_ffffffffft (g : ℤ → ℝ) :
    Phi5 g 0 0 0 0 0 0 0 0 0 1 =
      8 * g 118 + 6 * g 126 + 12 * g 154 + 4 * g 162 := by
  simp only [Phi5, sum_pm, val5]
  norm_num
  ring

theorem Phi5_ffffffffff (g : ℤ → ℝ) :
    Phi5 g 0 0 0 0 0 0 0 0 0 0 =
      20 * g 136 + 10 * g 144 := by
  simp only [Phi5, sum_pm, val5]
  norm_num
  ring

end Conway99LP.L5
