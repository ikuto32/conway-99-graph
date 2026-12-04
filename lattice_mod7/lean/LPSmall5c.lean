import Mathlib
import ShortVector
import LPDefs
import LPSmall4a
import LPSmall4b
import LPSmall5a
import LPSmall5b

/-!
# Layer 5 of the signed vectors, part (c): the flip identities for all ten pairs

`flip10` (label of the pair `de` summed out) is transported to the other nine pairs by the
symmetries `W5_swapAB … W5_swapDE`; `W5_K5`: there is no `K5` (and no `K5` minus an edge).
`chunk` is the part of the sum over the 1024 patterns with the first five labels fixed.
(The statements of `flip1 … flip9` are generated.)
-/

open Finset

namespace Conway99LP.L5

open Conway99 Conway99LP.L4

variable {V : Type*} [Fintype V] [DecidableEq V] {A : Matrix V V ℤ}

theorem flip9 (hA : IsTarget A) (hcard : Fintype.card V = 99)
    (x1 x2 x3 x4 x5 x6 x7 x8 x10 : Bool) :
    W5 A x1 x2 x3 x4 x5 x6 x7 x8 true x10 + W5 A x1 x2 x3 x4 x5 x6 x7 x8 false x10 =
      R5 x1 x3 x2 x4 x6 x5 x7 x8 x10 := by
  rw [W5_swapCD hA x1 x2 x3 x4 x5 x6 x7 x8 true x10,
    W5_swapCD hA x1 x2 x3 x4 x5 x6 x7 x8 false x10]
  exact flip10 hA hcard _ _ _ _ _ _ _ _ _

theorem flip8 (hA : IsTarget A) (hcard : Fintype.card V = 99)
    (x1 x2 x3 x4 x5 x6 x7 x9 x10 : Bool) :
    W5 A x1 x2 x3 x4 x5 x6 x7 true x9 x10 + W5 A x1 x2 x3 x4 x5 x6 x7 false x9 x10 =
      R5 x1 x4 x2 x3 x7 x5 x6 x9 x10 := by
  rw [W5_swapDE hA x1 x2 x3 x4 x5 x6 x7 true x9 x10,
    W5_swapDE hA x1 x2 x3 x4 x5 x6 x7 false x9 x10]
  exact flip9 hA hcard _ _ _ _ _ _ _ _ _

theorem flip7 (hA : IsTarget A) (hcard : Fintype.card V = 99)
    (x1 x2 x3 x4 x5 x6 x8 x9 x10 : Bool) :
    W5 A x1 x2 x3 x4 x5 x6 true x8 x9 x10 + W5 A x1 x2 x3 x4 x5 x6 false x8 x9 x10 =
      R5 x2 x3 x1 x4 x8 x5 x9 x6 x10 := by
  rw [W5_swapBC hA x1 x2 x3 x4 x5 x6 true x8 x9 x10,
    W5_swapBC hA x1 x2 x3 x4 x5 x6 false x8 x9 x10]
  exact flip9 hA hcard _ _ _ _ _ _ _ _ _

theorem flip6 (hA : IsTarget A) (hcard : Fintype.card V = 99)
    (x1 x2 x3 x4 x5 x7 x8 x9 x10 : Bool) :
    W5 A x1 x2 x3 x4 x5 true x7 x8 x9 x10 + W5 A x1 x2 x3 x4 x5 false x7 x8 x9 x10 =
      R5 x2 x4 x1 x3 x9 x5 x8 x7 x10 := by
  rw [W5_swapBC hA x1 x2 x3 x4 x5 true x7 x8 x9 x10,
    W5_swapBC hA x1 x2 x3 x4 x5 false x7 x8 x9 x10]
  exact flip8 hA hcard _ _ _ _ _ _ _ _ _

theorem flip5 (hA : IsTarget A) (hcard : Fintype.card V = 99)
    (x1 x2 x3 x4 x6 x7 x8 x9 x10 : Bool) :
    W5 A x1 x2 x3 x4 true x6 x7 x8 x9 x10 + W5 A x1 x2 x3 x4 false x6 x7 x8 x9 x10 =
      R5 x3 x4 x1 x2 x10 x6 x8 x7 x9 := by
  rw [W5_swapCD hA x1 x2 x3 x4 true x6 x7 x8 x9 x10,
    W5_swapCD hA x1 x2 x3 x4 false x6 x7 x8 x9 x10]
  exact flip6 hA hcard _ _ _ _ _ _ _ _ _

theorem flip4 (hA : IsTarget A) (hcard : Fintype.card V = 99)
    (x1 x2 x3 x5 x6 x7 x8 x9 x10 : Bool) :
    W5 A x1 x2 x3 true x5 x6 x7 x8 x9 x10 + W5 A x1 x2 x3 false x5 x6 x7 x8 x9 x10 =
      R5 x5 x6 x1 x7 x8 x2 x9 x3 x10 := by
  rw [W5_swapAB hA x1 x2 x3 true x5 x6 x7 x8 x9 x10,
    W5_swapAB hA x1 x2 x3 false x5 x6 x7 x8 x9 x10]
  exact flip7 hA hcard _ _ _ _ _ _ _ _ _

theorem flip3 (hA : IsTarget A) (hcard : Fintype.card V = 99)
    (x1 x2 x4 x5 x6 x7 x8 x9 x10 : Bool) :
    W5 A x1 x2 true x4 x5 x6 x7 x8 x9 x10 + W5 A x1 x2 false x4 x5 x6 x7 x8 x9 x10 =
      R5 x5 x7 x1 x6 x9 x2 x8 x4 x10 := by
  rw [W5_swapAB hA x1 x2 true x4 x5 x6 x7 x8 x9 x10,
    W5_swapAB hA x1 x2 false x4 x5 x6 x7 x8 x9 x10]
  exact flip6 hA hcard _ _ _ _ _ _ _ _ _

theorem flip2 (hA : IsTarget A) (hcard : Fintype.card V = 99)
    (x1 x3 x4 x5 x6 x7 x8 x9 x10 : Bool) :
    W5 A x1 true x3 x4 x5 x6 x7 x8 x9 x10 + W5 A x1 false x3 x4 x5 x6 x7 x8 x9 x10 =
      R5 x6 x7 x1 x5 x10 x3 x8 x4 x9 := by
  rw [W5_swapAB hA x1 true x3 x4 x5 x6 x7 x8 x9 x10,
    W5_swapAB hA x1 false x3 x4 x5 x6 x7 x8 x9 x10]
  exact flip5 hA hcard _ _ _ _ _ _ _ _ _

theorem flip1 (hA : IsTarget A) (hcard : Fintype.card V = 99)
    (x2 x3 x4 x5 x6 x7 x8 x9 x10 : Bool) :
    W5 A true x2 x3 x4 x5 x6 x7 x8 x9 x10 + W5 A false x2 x3 x4 x5 x6 x7 x8 x9 x10 =
      R5 x8 x9 x2 x5 x10 x3 x6 x4 x7 := by
  rw [W5_swapBC hA true x2 x3 x4 x5 x6 x7 x8 x9 x10,
    W5_swapBC hA false x2 x3 x4 x5 x6 x7 x8 x9 x10]
  exact flip2 hA hcard _ _ _ _ _ _ _ _ _

/-- No `K5`: the starting point. -/
theorem W5_K5 (hA : IsTarget A) (hcard : Fintype.card V = 99) :
    W5 A true true true true true true true true true true = 0 := by
  have h := flip10 hA hcard true true true true true true true true true
  have h1 := W5_nonneg hA true true true true true true true true true true
  have h2 := W5_nonneg hA true true true true true true true true true false
  have hR : R5 true true true true true true true true true = 0 := by decide
  rw [hR] at h
  linarith

/-- The part of the sum over the patterns with the first five labels fixed. -/
def chunk (A : Matrix V V ℤ) (g : ℤ → ℝ) (x1 x2 x3 x4 x5 : Bool) : ℝ :=
  ∑ x6, ∑ x7, ∑ x8, ∑ x9, ∑ x10,
    (W5 A x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 : ℝ) *
      Phi5 g (iota x1) (iota x2) (iota x3) (iota x4) (iota x5) (iota x6) (iota x7) (iota x8)
        (iota x9) (iota x10)

theorem iota_true : iota true = 1 := rfl

theorem iota_false : iota false = 0 := rfl

end Conway99LP.L5
