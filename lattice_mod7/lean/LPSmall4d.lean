import Mathlib
import ShortVector
import LPDefs
import LPSmall4a

/-!
# Layer 4 of the signed vectors, part (d): the 16 sign patterns on each adjacency pattern

`Phi_xxxxxx` (`x = t/f` for the pairs `ab, ac, ad, bc, bd, cd`; `t` = adjacent) evaluates
`Phi g x1 … x6`, the sum of `g (108 - 18 * ∑ ε_u ε_v + (∑ ε)²)` over the 16 sign vectors `ε`,
at the 64 adjacency patterns.  (Generated file.)
-/

namespace Conway99LP.L4

theorem Phi_tttttt (g : ℤ → ℝ) :
    Phi g 1 1 1 1 1 1 = 2 * g 16 + 8 * g 112 + 6 * g 144 := by
  simp only [Phi, sum_pm, val]
  norm_num
  ring

theorem Phi_tttttf (g : ℤ → ℝ) :
    Phi g 1 1 1 1 1 0 = 2 * g 34 + 4 * g 94 + 4 * g 126 + 4 * g 130 + 2 * g 162 := by
  simp only [Phi, sum_pm, val]
  norm_num
  ring

theorem Phi_ttttft (g : ℤ → ℝ) :
    Phi g 1 1 1 1 0 1 = 2 * g 34 + 4 * g 94 + 4 * g 126 + 4 * g 130 + 2 * g 162 := by
  simp only [Phi, sum_pm, val]
  norm_num
  ring

theorem Phi_tttftt (g : ℤ → ℝ) :
    Phi g 1 1 1 0 1 1 = 2 * g 34 + 4 * g 94 + 4 * g 126 + 4 * g 130 + 2 * g 162 := by
  simp only [Phi, sum_pm, val]
  norm_num
  ring

theorem Phi_ttfttt (g : ℤ → ℝ) :
    Phi g 1 1 0 1 1 1 = 2 * g 34 + 4 * g 94 + 4 * g 126 + 4 * g 130 + 2 * g 162 := by
  simp only [Phi, sum_pm, val]
  norm_num
  ring

theorem Phi_tftttt (g : ℤ → ℝ) :
    Phi g 1 0 1 1 1 1 = 2 * g 34 + 4 * g 94 + 4 * g 126 + 4 * g 130 + 2 * g 162 := by
  simp only [Phi, sum_pm, val]
  norm_num
  ring

theorem Phi_fttttt (g : ℤ → ℝ) :
    Phi g 0 1 1 1 1 1 = 2 * g 34 + 4 * g 94 + 4 * g 126 + 4 * g 130 + 2 * g 162 := by
  simp only [Phi, sum_pm, val]
  norm_num
  ring

theorem Phi_ttttff (g : ℤ → ℝ) :
    Phi g 1 1 1 1 0 0 = 2 * g 52 + 2 * g 76 + 2 * g 108 + 4 * g 112 + 4 * g 144 + 2 * g 148 := by
  simp only [Phi, sum_pm, val]
  norm_num
  ring

theorem Phi_tttftf (g : ℤ → ℝ) :
    Phi g 1 1 1 0 1 0 = 2 * g 52 + 2 * g 76 + 2 * g 108 + 4 * g 112 + 4 * g 144 + 2 * g 148 := by
  simp only [Phi, sum_pm, val]
  norm_num
  ring

theorem Phi_tttfft (g : ℤ → ℝ) :
    Phi g 1 1 1 0 0 1 = 2 * g 52 + 2 * g 76 + 2 * g 108 + 4 * g 112 + 4 * g 144 + 2 * g 148 := by
  simp only [Phi, sum_pm, val]
  norm_num
  ring

theorem Phi_ttfttf (g : ℤ → ℝ) :
    Phi g 1 1 0 1 1 0 = 2 * g 52 + 2 * g 76 + 2 * g 108 + 4 * g 112 + 4 * g 144 + 2 * g 148 := by
  simp only [Phi, sum_pm, val]
  norm_num
  ring

theorem Phi_ttftft (g : ℤ → ℝ) :
    Phi g 1 1 0 1 0 1 = 2 * g 52 + 2 * g 76 + 2 * g 108 + 4 * g 112 + 4 * g 144 + 2 * g 148 := by
  simp only [Phi, sum_pm, val]
  norm_num
  ring

theorem Phi_ttfftt (g : ℤ → ℝ) :
    Phi g 1 1 0 0 1 1 = 2 * g 52 + 4 * g 108 + 8 * g 112 + 2 * g 180 := by
  simp only [Phi, sum_pm, val]
  norm_num
  ring

theorem Phi_tftttf (g : ℤ → ℝ) :
    Phi g 1 0 1 1 1 0 = 2 * g 52 + 2 * g 76 + 2 * g 108 + 4 * g 112 + 4 * g 144 + 2 * g 148 := by
  simp only [Phi, sum_pm, val]
  norm_num
  ring

theorem Phi_tfttft (g : ℤ → ℝ) :
    Phi g 1 0 1 1 0 1 = 2 * g 52 + 4 * g 108 + 8 * g 112 + 2 * g 180 := by
  simp only [Phi, sum_pm, val]
  norm_num
  ring

theorem Phi_tftftt (g : ℤ → ℝ) :
    Phi g 1 0 1 0 1 1 = 2 * g 52 + 2 * g 76 + 2 * g 108 + 4 * g 112 + 4 * g 144 + 2 * g 148 := by
  simp only [Phi, sum_pm, val]
  norm_num
  ring

theorem Phi_tffttt (g : ℤ → ℝ) :
    Phi g 1 0 0 1 1 1 = 2 * g 52 + 2 * g 76 + 2 * g 108 + 4 * g 112 + 4 * g 144 + 2 * g 148 := by
  simp only [Phi, sum_pm, val]
  norm_num
  ring

theorem Phi_fttttf (g : ℤ → ℝ) :
    Phi g 0 1 1 1 1 0 = 2 * g 52 + 4 * g 108 + 8 * g 112 + 2 * g 180 := by
  simp only [Phi, sum_pm, val]
  norm_num
  ring

theorem Phi_ftttft (g : ℤ → ℝ) :
    Phi g 0 1 1 1 0 1 = 2 * g 52 + 2 * g 76 + 2 * g 108 + 4 * g 112 + 4 * g 144 + 2 * g 148 := by
  simp only [Phi, sum_pm, val]
  norm_num
  ring

theorem Phi_fttftt (g : ℤ → ℝ) :
    Phi g 0 1 1 0 1 1 = 2 * g 52 + 2 * g 76 + 2 * g 108 + 4 * g 112 + 4 * g 144 + 2 * g 148 := by
  simp only [Phi, sum_pm, val]
  norm_num
  ring

theorem Phi_ftfttt (g : ℤ → ℝ) :
    Phi g 0 1 0 1 1 1 = 2 * g 52 + 2 * g 76 + 2 * g 108 + 4 * g 112 + 4 * g 144 + 2 * g 148 := by
  simp only [Phi, sum_pm, val]
  norm_num
  ring

theorem Phi_fftttt (g : ℤ → ℝ) :
    Phi g 0 0 1 1 1 1 = 2 * g 52 + 2 * g 76 + 2 * g 108 + 4 * g 112 + 4 * g 144 + 2 * g 148 := by
  simp only [Phi, sum_pm, val]
  norm_num
  ring

theorem Phi_tttfff (g : ℤ → ℝ) :
    Phi g 1 1 1 0 0 0 = 2 * g 70 + 6 * g 94 + 6 * g 126 + 2 * g 166 := by
  simp only [Phi, sum_pm, val]
  norm_num
  ring

theorem Phi_ttftff (g : ℤ → ℝ) :
    Phi g 1 1 0 1 0 0 = 2 * g 58 + 2 * g 70 + 6 * g 126 + 6 * g 130 := by
  simp only [Phi, sum_pm, val]
  norm_num
  ring

theorem Phi_ttfftf (g : ℤ → ℝ) :
    Phi g 1 1 0 0 1 0 = 2 * g 70 + 2 * g 90 + 4 * g 94 + 2 * g 126 + 4 * g 130 + 2 * g 162 := by
  simp only [Phi, sum_pm, val]
  norm_num
  ring

theorem Phi_ttffft (g : ℤ → ℝ) :
    Phi g 1 1 0 0 0 1 = 2 * g 70 + 2 * g 90 + 4 * g 94 + 2 * g 126 + 4 * g 130 + 2 * g 162 := by
  simp only [Phi, sum_pm, val]
  norm_num
  ring

theorem Phi_tfttff (g : ℤ → ℝ) :
    Phi g 1 0 1 1 0 0 = 2 * g 70 + 2 * g 90 + 4 * g 94 + 2 * g 126 + 4 * g 130 + 2 * g 162 := by
  simp only [Phi, sum_pm, val]
  norm_num
  ring

theorem Phi_tftftf (g : ℤ → ℝ) :
    Phi g 1 0 1 0 1 0 = 2 * g 58 + 2 * g 70 + 6 * g 126 + 6 * g 130 := by
  simp only [Phi, sum_pm, val]
  norm_num
  ring

theorem Phi_tftfft (g : ℤ → ℝ) :
    Phi g 1 0 1 0 0 1 = 2 * g 70 + 2 * g 90 + 4 * g 94 + 2 * g 126 + 4 * g 130 + 2 * g 162 := by
  simp only [Phi, sum_pm, val]
  norm_num
  ring

theorem Phi_tffttf (g : ℤ → ℝ) :
    Phi g 1 0 0 1 1 0 = 2 * g 70 + 6 * g 94 + 6 * g 126 + 2 * g 166 := by
  simp only [Phi, sum_pm, val]
  norm_num
  ring

theorem Phi_tfftft (g : ℤ → ℝ) :
    Phi g 1 0 0 1 0 1 = 2 * g 70 + 2 * g 90 + 4 * g 94 + 2 * g 126 + 4 * g 130 + 2 * g 162 := by
  simp only [Phi, sum_pm, val]
  norm_num
  ring

theorem Phi_tffftt (g : ℤ → ℝ) :
    Phi g 1 0 0 0 1 1 = 2 * g 70 + 2 * g 90 + 4 * g 94 + 2 * g 126 + 4 * g 130 + 2 * g 162 := by
  simp only [Phi, sum_pm, val]
  norm_num
  ring

theorem Phi_ftttff (g : ℤ → ℝ) :
    Phi g 0 1 1 1 0 0 = 2 * g 70 + 2 * g 90 + 4 * g 94 + 2 * g 126 + 4 * g 130 + 2 * g 162 := by
  simp only [Phi, sum_pm, val]
  norm_num
  ring

theorem Phi_fttftf (g : ℤ → ℝ) :
    Phi g 0 1 1 0 1 0 = 2 * g 70 + 2 * g 90 + 4 * g 94 + 2 * g 126 + 4 * g 130 + 2 * g 162 := by
  simp only [Phi, sum_pm, val]
  norm_num
  ring

theorem Phi_fttfft (g : ℤ → ℝ) :
    Phi g 0 1 1 0 0 1 = 2 * g 58 + 2 * g 70 + 6 * g 126 + 6 * g 130 := by
  simp only [Phi, sum_pm, val]
  norm_num
  ring

theorem Phi_ftfttf (g : ℤ → ℝ) :
    Phi g 0 1 0 1 1 0 = 2 * g 70 + 2 * g 90 + 4 * g 94 + 2 * g 126 + 4 * g 130 + 2 * g 162 := by
  simp only [Phi, sum_pm, val]
  norm_num
  ring

theorem Phi_ftftft (g : ℤ → ℝ) :
    Phi g 0 1 0 1 0 1 = 2 * g 70 + 6 * g 94 + 6 * g 126 + 2 * g 166 := by
  simp only [Phi, sum_pm, val]
  norm_num
  ring

theorem Phi_ftfftt (g : ℤ → ℝ) :
    Phi g 0 1 0 0 1 1 = 2 * g 70 + 2 * g 90 + 4 * g 94 + 2 * g 126 + 4 * g 130 + 2 * g 162 := by
  simp only [Phi, sum_pm, val]
  norm_num
  ring

theorem Phi_fftttf (g : ℤ → ℝ) :
    Phi g 0 0 1 1 1 0 = 2 * g 70 + 2 * g 90 + 4 * g 94 + 2 * g 126 + 4 * g 130 + 2 * g 162 := by
  simp only [Phi, sum_pm, val]
  norm_num
  ring

theorem Phi_ffttft (g : ℤ → ℝ) :
    Phi g 0 0 1 1 0 1 = 2 * g 70 + 2 * g 90 + 4 * g 94 + 2 * g 126 + 4 * g 130 + 2 * g 162 := by
  simp only [Phi, sum_pm, val]
  norm_num
  ring

theorem Phi_fftftt (g : ℤ → ℝ) :
    Phi g 0 0 1 0 1 1 = 2 * g 70 + 6 * g 94 + 6 * g 126 + 2 * g 166 := by
  simp only [Phi, sum_pm, val]
  norm_num
  ring

theorem Phi_fffttt (g : ℤ → ℝ) :
    Phi g 0 0 0 1 1 1 = 2 * g 58 + 2 * g 70 + 6 * g 126 + 6 * g 130 := by
  simp only [Phi, sum_pm, val]
  norm_num
  ring

theorem Phi_ttffff (g : ℤ → ℝ) :
    Phi g 1 1 0 0 0 0 = 2 * g 76 + 2 * g 88 + 4 * g 108 + 4 * g 112 + 2 * g 144 + 2 * g 148 := by
  simp only [Phi, sum_pm, val]
  norm_num
  ring

theorem Phi_tftfff (g : ℤ → ℝ) :
    Phi g 1 0 1 0 0 0 = 2 * g 76 + 2 * g 88 + 4 * g 108 + 4 * g 112 + 2 * g 144 + 2 * g 148 := by
  simp only [Phi, sum_pm, val]
  norm_num
  ring

theorem Phi_tfftff (g : ℤ → ℝ) :
    Phi g 1 0 0 1 0 0 = 2 * g 76 + 2 * g 88 + 4 * g 108 + 4 * g 112 + 2 * g 144 + 2 * g 148 := by
  simp only [Phi, sum_pm, val]
  norm_num
  ring

theorem Phi_tffftf (g : ℤ → ℝ) :
    Phi g 1 0 0 0 1 0 = 2 * g 76 + 2 * g 88 + 4 * g 108 + 4 * g 112 + 2 * g 144 + 2 * g 148 := by
  simp only [Phi, sum_pm, val]
  norm_num
  ring

theorem Phi_tfffft (g : ℤ → ℝ) :
    Phi g 1 0 0 0 0 1 = 2 * g 72 + 2 * g 88 + 8 * g 112 + 4 * g 144 := by
  simp only [Phi, sum_pm, val]
  norm_num
  ring

theorem Phi_fttfff (g : ℤ → ℝ) :
    Phi g 0 1 1 0 0 0 = 2 * g 76 + 2 * g 88 + 4 * g 108 + 4 * g 112 + 2 * g 144 + 2 * g 148 := by
  simp only [Phi, sum_pm, val]
  norm_num
  ring

theorem Phi_ftftff (g : ℤ → ℝ) :
    Phi g 0 1 0 1 0 0 = 2 * g 76 + 2 * g 88 + 4 * g 108 + 4 * g 112 + 2 * g 144 + 2 * g 148 := by
  simp only [Phi, sum_pm, val]
  norm_num
  ring

theorem Phi_ftfftf (g : ℤ → ℝ) :
    Phi g 0 1 0 0 1 0 = 2 * g 72 + 2 * g 88 + 8 * g 112 + 4 * g 144 := by
  simp only [Phi, sum_pm, val]
  norm_num
  ring

theorem Phi_ftffft (g : ℤ → ℝ) :
    Phi g 0 1 0 0 0 1 = 2 * g 76 + 2 * g 88 + 4 * g 108 + 4 * g 112 + 2 * g 144 + 2 * g 148 := by
  simp only [Phi, sum_pm, val]
  norm_num
  ring

theorem Phi_ffttff (g : ℤ → ℝ) :
    Phi g 0 0 1 1 0 0 = 2 * g 72 + 2 * g 88 + 8 * g 112 + 4 * g 144 := by
  simp only [Phi, sum_pm, val]
  norm_num
  ring

theorem Phi_fftftf (g : ℤ → ℝ) :
    Phi g 0 0 1 0 1 0 = 2 * g 76 + 2 * g 88 + 4 * g 108 + 4 * g 112 + 2 * g 144 + 2 * g 148 := by
  simp only [Phi, sum_pm, val]
  norm_num
  ring

theorem Phi_fftfft (g : ℤ → ℝ) :
    Phi g 0 0 1 0 0 1 = 2 * g 76 + 2 * g 88 + 4 * g 108 + 4 * g 112 + 2 * g 144 + 2 * g 148 := by
  simp only [Phi, sum_pm, val]
  norm_num
  ring

theorem Phi_fffttf (g : ℤ → ℝ) :
    Phi g 0 0 0 1 1 0 = 2 * g 76 + 2 * g 88 + 4 * g 108 + 4 * g 112 + 2 * g 144 + 2 * g 148 := by
  simp only [Phi, sum_pm, val]
  norm_num
  ring

theorem Phi_ffftft (g : ℤ → ℝ) :
    Phi g 0 0 0 1 0 1 = 2 * g 76 + 2 * g 88 + 4 * g 108 + 4 * g 112 + 2 * g 144 + 2 * g 148 := by
  simp only [Phi, sum_pm, val]
  norm_num
  ring

theorem Phi_fffftt (g : ℤ → ℝ) :
    Phi g 0 0 0 0 1 1 = 2 * g 76 + 2 * g 88 + 4 * g 108 + 4 * g 112 + 2 * g 144 + 2 * g 148 := by
  simp only [Phi, sum_pm, val]
  norm_num
  ring

theorem Phi_tfffff (g : ℤ → ℝ) :
    Phi g 1 0 0 0 0 0 = 2 * g 90 + 4 * g 94 + 2 * g 106 + 4 * g 126 + 4 * g 130 := by
  simp only [Phi, sum_pm, val]
  norm_num
  ring

theorem Phi_ftffff (g : ℤ → ℝ) :
    Phi g 0 1 0 0 0 0 = 2 * g 90 + 4 * g 94 + 2 * g 106 + 4 * g 126 + 4 * g 130 := by
  simp only [Phi, sum_pm, val]
  norm_num
  ring

theorem Phi_fftfff (g : ℤ → ℝ) :
    Phi g 0 0 1 0 0 0 = 2 * g 90 + 4 * g 94 + 2 * g 106 + 4 * g 126 + 4 * g 130 := by
  simp only [Phi, sum_pm, val]
  norm_num
  ring

theorem Phi_ffftff (g : ℤ → ℝ) :
    Phi g 0 0 0 1 0 0 = 2 * g 90 + 4 * g 94 + 2 * g 106 + 4 * g 126 + 4 * g 130 := by
  simp only [Phi, sum_pm, val]
  norm_num
  ring

theorem Phi_fffftf (g : ℤ → ℝ) :
    Phi g 0 0 0 0 1 0 = 2 * g 90 + 4 * g 94 + 2 * g 106 + 4 * g 126 + 4 * g 130 := by
  simp only [Phi, sum_pm, val]
  norm_num
  ring

theorem Phi_ffffft (g : ℤ → ℝ) :
    Phi g 0 0 0 0 0 1 = 2 * g 90 + 4 * g 94 + 2 * g 106 + 4 * g 126 + 4 * g 130 := by
  simp only [Phi, sum_pm, val]
  norm_num
  ring

theorem Phi_ffffff (g : ℤ → ℝ) :
    Phi g 0 0 0 0 0 0 = 6 * g 108 + 8 * g 112 + 2 * g 124 := by
  simp only [Phi, sum_pm, val]
  norm_num
  ring

end Conway99LP.L4
