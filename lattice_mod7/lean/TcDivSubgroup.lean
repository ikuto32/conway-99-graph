import Mathlib

/-!
# The subgroup of integer vectors `v` with `Q v` divisible by `n`

For an integer matrix `Q` and an integer `n`, `Conway99T.divSubgroup Q n` is the additive subgroup
of `V → ℤ` of the vectors `v` such that every coordinate of `Q *ᵥ v` is divisible by `n`.

It is used in two ways:

* `TcDual.lean`: if `Q` is symmetric, has its columns in the `c`-eigenmodule of `A` and acts as
  the nonzero integer `n` on it, the discriminant group of the eigenlattice is `ℤ^V` modulo
  `divSubgroup Q n`;
* `TcIndex.lean`: for the matrices `Q₁`, `Q₂` of an `srg(99,14,1,2)` the index of this subgroup
  is `9 * 7 ^ a`, resp. `11 * 7 ^ a`, with `a` the rank of `A - 3 I + 3 J` over `ZMod 7`.
-/

open Matrix

namespace Conway99T

variable {V : Type*} [Fintype V]

/-- The integer vectors `v` such that `Q *ᵥ v` is divisible by `n`. -/
def divSubgroup (Q : Matrix V V ℤ) (n : ℤ) : AddSubgroup (V → ℤ) where
  carrier := {v | ∃ w : V → ℤ, Q *ᵥ v = n • w}
  zero_mem' := ⟨0, by simp⟩
  add_mem' := by
    rintro a b ⟨wa, ha⟩ ⟨wb, hb⟩
    exact ⟨wa + wb, by rw [Matrix.mulVec_add, ha, hb, smul_add]⟩
  neg_mem' := by
    rintro a ⟨wa, ha⟩
    exact ⟨-wa, by rw [Matrix.mulVec_neg, ha, smul_neg]⟩

theorem mem_divSubgroup {Q : Matrix V V ℤ} {n : ℤ} {v : V → ℤ} :
    v ∈ divSubgroup Q n ↔ ∃ w : V → ℤ, Q *ᵥ v = n • w := Iff.rfl

/-- Coordinatewise form of the membership. -/
theorem mem_divSubgroup_iff_dvd {Q : Matrix V V ℤ} {n : ℤ} {v : V → ℤ} :
    v ∈ divSubgroup Q n ↔ ∀ i, n ∣ (Q *ᵥ v) i := by
  constructor
  · rintro ⟨w, hw⟩ i
    exact ⟨w i, by rw [hw]; simp⟩
  · intro h
    choose w hw using h
    exact ⟨w, funext fun i => by rw [hw i]; simp⟩

end Conway99T
