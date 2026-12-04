import Mathlib
import TcDual
import TcIndex

/-!
# The projections onto the eigenspaces (§1 of the note)

For the adjacency matrix `A` of an `srg(99,14,1,2)` the orthogonal projections onto the
eigenspaces of `-4` and `3` are `P = Q₁ / 63` and `P'' = Q₂ / 77` with
`Q₁ = 27 I - 9 A + J` and `Q₂ = 11 (A + 4 I) - 2 J`.  The identities of §1 of the note, cleared of
denominators:

* `Q₁_mul_Q₁`, `Q₂_mul_Q₂` : `P² = P`, `P''² = P''`;
* `Q₁_mul_Q₂`, `Q₂_mul_Q₁` : `P P'' = P'' P = 0`;
* `eleven_Q₁_add_nine_Q₂` : `P + P'' + J / 99 = I`, i.e. `11 Q₁ + 9 Q₂ + 7 J = 693 I`;
* `Q₁_diag`, `Q₂_diag` : the diagonal entries `P_uu = 28 / 63 = 4 / 9` and
  `P''_uu = 42 / 77 = 6 / 11`;
* `sub_three_mul_self` : `(A - 3 I)² = 21 I - 7 A + 2 J` (so `M² ≡ 2 J (mod 7)`).
-/

open Matrix

namespace Conway99T

variable {V : Type*} [Fintype V] [DecidableEq V] {A : Matrix V V ℤ}

/-- `Q₁` kills the `3`-eigenmodule. -/
theorem Q₁_mulVec_eq_zero (hA : Conway99.IsTarget A) {m : V → ℤ} (hm : m ∈ eigenModule A 3) :
    Q₁ A *ᵥ m = 0 := by
  funext i
  rw [Q₁_mulVec_apply, mem_eigenModule.mp hm,
    sum_eq_zero_of_mem_eigenModule hA (by norm_num) hm]
  simp only [Pi.smul_apply, smul_eq_mul, Pi.zero_apply]
  ring

/-- `Q₂` kills the `(-4)`-eigenmodule. -/
theorem Q₂_mulVec_eq_zero (hA : Conway99.IsTarget A) {m : V → ℤ} (hm : m ∈ eigenModule A (-4)) :
    Q₂ A *ᵥ m = 0 := by
  funext i
  rw [Q₂_mulVec_apply, mem_eigenModule.mp hm,
    sum_eq_zero_of_mem_eigenModule hA (by norm_num) hm]
  simp only [Pi.smul_apply, smul_eq_mul, Pi.zero_apply]
  ring

/-- `P² = P`: `Q₁² = 63 Q₁`. -/
theorem Q₁_mul_Q₁ (hA : Conway99.IsTarget A) : Q₁ A * Q₁ A = (63 : ℤ) • Q₁ A := by
  apply Matrix.mulVec_injective
  funext v
  rw [← Matrix.mulVec_mulVec, Q₁_mulVec hA (mulVec_mem_eigenModule (mul_Q₁ hA) v),
    Matrix.smul_mulVec]

/-- `P''² = P''`: `Q₂² = 77 Q₂`. -/
theorem Q₂_mul_Q₂ (hA : Conway99.IsTarget A) : Q₂ A * Q₂ A = (77 : ℤ) • Q₂ A := by
  apply Matrix.mulVec_injective
  funext v
  rw [← Matrix.mulVec_mulVec, Q₂_mulVec hA (mulVec_mem_eigenModule (mul_Q₂ hA) v),
    Matrix.smul_mulVec]

/-- `P P'' = 0`. -/
theorem Q₁_mul_Q₂ (hA : Conway99.IsTarget A) : Q₁ A * Q₂ A = 0 := by
  apply Matrix.mulVec_injective
  funext v
  rw [← Matrix.mulVec_mulVec, Q₁_mulVec_eq_zero hA (mulVec_mem_eigenModule (mul_Q₂ hA) v),
    Matrix.zero_mulVec]

/-- `P'' P = 0`. -/
theorem Q₂_mul_Q₁ (hA : Conway99.IsTarget A) : Q₂ A * Q₁ A = 0 := by
  apply Matrix.mulVec_injective
  funext v
  rw [← Matrix.mulVec_mulVec, Q₂_mulVec_eq_zero hA (mulVec_mem_eigenModule (mul_Q₁ hA) v),
    Matrix.zero_mulVec]

omit [Fintype V] in
/-- `P + P'' + J / 99 = I`: `11 Q₁ + 9 Q₂ + 7 J = 693 I`. -/
theorem eleven_Q₁_add_nine_Q₂ (A : Matrix V V ℤ) :
    (11 : ℤ) • Q₁ A + (9 : ℤ) • Q₂ A + (7 : ℤ) • Matrix.of (fun _ _ : V => (1 : ℤ)) =
      (693 : ℤ) • (1 : Matrix V V ℤ) := by
  ext i j
  simp only [Q₁, Q₂, Matrix.add_apply, Matrix.sub_apply, Matrix.smul_apply, Matrix.of_apply,
    smul_eq_mul]
  ring

/-- `P_uu = 4 / 9`: the diagonal entries of `Q₁` are `28 = 63 * 4 / 9`. -/
theorem Q₁_diag (hA : Conway99.IsTarget A) (u : V) : Q₁ A u u = 28 := by
  simp only [Q₁, Matrix.add_apply, Matrix.sub_apply, Matrix.smul_apply, Matrix.of_apply,
    Matrix.one_apply, hA.diag u, ite_true, smul_eq_mul]
  norm_num

/-- `P''_uu = 6 / 11`: the diagonal entries of `Q₂` are `42 = 77 * 6 / 11`. -/
theorem Q₂_diag (hA : Conway99.IsTarget A) (u : V) : Q₂ A u u = 42 := by
  simp only [Q₂, Matrix.add_apply, Matrix.sub_apply, Matrix.smul_apply, Matrix.of_apply,
    Matrix.one_apply, hA.diag u, ite_true, smul_eq_mul]
  norm_num

/-- `M² = 21 I - 7 A + 2 J` for `M = A - 3 I`; in particular `M² ≡ 2 J (mod 7)`. -/
theorem sub_three_mul_self (hA : Conway99.IsTarget A) :
    (A - (3 : ℤ) • (1 : Matrix V V ℤ)) * (A - (3 : ℤ) • (1 : Matrix V V ℤ)) =
      (21 : ℤ) • (1 : Matrix V V ℤ) - (7 : ℤ) • A +
        (2 : ℤ) • Matrix.of (fun _ _ : V => (1 : ℤ)) := by
  rw [Matrix.sub_mul, Matrix.mul_sub, Matrix.mul_sub, hA.sq, Matrix.mul_smul, Matrix.smul_mul,
    Matrix.smul_mul, Matrix.mul_smul, Matrix.mul_one, Matrix.one_mul, Matrix.one_mul]
  module

end Conway99T

#print axioms Conway99T.Q₁_mul_Q₁
#print axioms Conway99T.Q₂_mul_Q₂
#print axioms Conway99T.Q₁_mul_Q₂
#print axioms Conway99T.Q₂_mul_Q₁
#print axioms Conway99T.eleven_Q₁_add_nine_Q₂
#print axioms Conway99T.Q₁_diag
#print axioms Conway99T.Q₂_diag
#print axioms Conway99T.sub_three_mul_self
