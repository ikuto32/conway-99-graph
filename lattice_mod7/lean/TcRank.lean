import Mathlib
import TcDefs
import ShortVector

/-!
# The ranks of the integer eigenlattices of an `srg(99,14,1,2)`

For the adjacency matrix `A` of a strongly regular graph with parameters `(99,14,1,2)` the
integer eigenmodules `eigenModule A (-4)` and `eigenModule A 3` have ranks `44` and `54`.

Route:

* `ratEigen A c` is the rational eigenspace of `A`; the entrywise cast
  `castHom A c : eigenModule A c →ₗ[ℤ] ratEigen A c` exhibits it as the localization of the
  integer eigenmodule at the nonzero integers (clear denominators), so the `ℤ`-rank of the
  eigenmodule is the `ℚ`-dimension of the rational eigenspace (`finrank_eigenModule_eq`);
* if `M` is a rational matrix whose columns are `c`-eigenvectors and which acts as the scalar
  `n ≠ 0` on the `c`-eigenspace, then `n⁻¹ • M` is a projection onto the eigenspace, whence
  `dim * n = trace M` (`finrank_ratEigen_mul`);
* with `B` the rational adjacency matrix and `J` the all-ones matrix, take
  `M = 27 - 9 B + J`, `n = 63` for the eigenvalue `-4` (trace `2772 = 63 * 44`) and
  `M = 11 B + 44 - 2 J`, `n = 77` for the eigenvalue `3` (trace `4158 = 77 * 54`).
-/

open Matrix

namespace Conway99T

variable {V : Type*} [Fintype V] [DecidableEq V]

/-! ## The rational eigenspace and the comparison of ranks -/

/-- The rational eigenvectors of the integer matrix `A` for the eigenvalue `c`. -/
def ratEigen (A : Matrix V V ℤ) (c : ℤ) : Submodule ℚ (V → ℚ) where
  carrier := {x | A.map (Int.cast : ℤ → ℚ) *ᵥ x = (c : ℚ) • x}
  add_mem' := by
    intro x y hx hy
    change A.map (Int.cast : ℤ → ℚ) *ᵥ x = (c : ℚ) • x at hx
    change A.map (Int.cast : ℤ → ℚ) *ᵥ y = (c : ℚ) • y at hy
    change A.map (Int.cast : ℤ → ℚ) *ᵥ (x + y) = (c : ℚ) • (x + y)
    rw [Matrix.mulVec_add, hx, hy, smul_add]
  zero_mem' := by
    change A.map (Int.cast : ℤ → ℚ) *ᵥ (0 : V → ℚ) = (c : ℚ) • (0 : V → ℚ)
    simp
  smul_mem' := by
    intro a x hx
    change A.map (Int.cast : ℤ → ℚ) *ᵥ x = (c : ℚ) • x at hx
    change A.map (Int.cast : ℤ → ℚ) *ᵥ (a • x) = (c : ℚ) • (a • x)
    rw [Matrix.mulVec_smul, hx, smul_comm]

omit [DecidableEq V] in
theorem mem_ratEigen {A : Matrix V V ℤ} {c : ℤ} {x : V → ℚ} :
    x ∈ ratEigen A c ↔ A.map (Int.cast : ℤ → ℚ) *ᵥ x = (c : ℚ) • x := Iff.rfl

/-- The entrywise cast of an integer vector to a rational vector. -/
def castVec (x : V → ℤ) : V → ℚ := fun i => (x i : ℚ)

omit [Fintype V] [DecidableEq V] in
@[simp]
theorem castVec_apply (x : V → ℤ) (i : V) : castVec x i = (x i : ℚ) := rfl

omit [Fintype V] [DecidableEq V] in
theorem castVec_injective : Function.Injective (castVec : (V → ℤ) → (V → ℚ)) := by
  intro x y h
  funext i
  have hi := congrFun h i
  simp only [castVec_apply] at hi
  exact_mod_cast hi

omit [DecidableEq V] in
theorem map_mulVec_castVec (A : Matrix V V ℤ) (x : V → ℤ) :
    A.map (Int.cast : ℤ → ℚ) *ᵥ castVec x = castVec (A *ᵥ x) := by
  funext i
  simp [Matrix.mulVec, dotProduct]

omit [Fintype V] [DecidableEq V] in
theorem castVec_smul (c : ℤ) (x : V → ℤ) : castVec (c • x) = (c : ℚ) • castVec x := by
  funext i
  simp

/-- The entrywise cast, from the integer eigenmodule to the rational eigenspace. -/
def castHom (A : Matrix V V ℤ) (c : ℤ) : eigenModule A c →ₗ[ℤ] ratEigen A c where
  toFun x := ⟨castVec (x : V → ℤ), by
    rw [mem_ratEigen, map_mulVec_castVec, mem_eigenModule.mp x.2, castVec_smul]⟩
  map_add' x y := by
    apply Subtype.ext
    funext i
    simp
  map_smul' a x := by
    apply Subtype.ext
    funext i
    simp

omit [DecidableEq V] in
@[simp]
theorem coe_castHom (A : Matrix V V ℤ) (c : ℤ) (x : eigenModule A c) :
    ((castHom A c x : ratEigen A c) : V → ℚ) = castVec (x : V → ℤ) := rfl

/-- The rational eigenspace is the localization of the integer eigenmodule at the nonzero
integers. -/
instance castHom_isLocalizedModule (A : Matrix V V ℤ) (c : ℤ) :
    IsLocalizedModule (nonZeroDivisors ℤ) (castHom A c) where
  map_units s := by
    have hs : ((s : ℤ) : ℚ) ≠ 0 := by
      exact_mod_cast nonZeroDivisors.coe_ne_zero s
    rw [Module.End.isUnit_iff]
    constructor
    · intro y z h
      replace h : (s : ℤ) • y = (s : ℤ) • z := h
      apply Subtype.ext
      funext i
      have hi := congrFun (congrArg Subtype.val h) i
      simp only [Submodule.coe_smul_of_tower, Pi.smul_apply, zsmul_eq_mul] at hi
      exact mul_left_cancel₀ hs hi
    · intro y
      refine ⟨((s : ℤ) : ℚ)⁻¹ • y, ?_⟩
      change (s : ℤ) • (((s : ℤ) : ℚ)⁻¹ • y) = y
      apply Subtype.ext
      funext i
      simp only [Submodule.coe_smul_of_tower, Pi.smul_apply, zsmul_eq_mul, smul_eq_mul]
      field_simp
  surj y := by
    obtain ⟨b, hb⟩ := IsLocalization.exist_integer_multiples_of_finite (nonZeroDivisors ℤ)
      (fun i => (y : V → ℚ) i)
    choose n hn using hb
    have hcast : castVec n = ((b : ℤ) : ℚ) • (y : V → ℚ) := by
      funext i
      have := hn i
      simpa using this
    have hmem : n ∈ eigenModule A c := by
      rw [mem_eigenModule]
      apply castVec_injective
      rw [← map_mulVec_castVec, castVec_smul, hcast, Matrix.mulVec_smul, mem_ratEigen.mp y.2,
        smul_comm]
    refine ⟨(⟨n, hmem⟩, b), ?_⟩
    apply Subtype.ext
    funext i
    have := congrFun hcast i
    simp only [castVec_apply, Pi.smul_apply, smul_eq_mul] at this
    simp [this, Submonoid.smul_def]
  exists_of_eq := by
    intro x₁ x₂ h
    refine ⟨1, ?_⟩
    rw [one_smul, one_smul]
    apply Subtype.ext
    apply castVec_injective
    exact congrArg Subtype.val h

omit [DecidableEq V] in
/-- The `ℤ`-rank of the integer eigenmodule is the `ℚ`-dimension of the rational eigenspace. -/
theorem finrank_eigenModule_eq (A : Matrix V V ℤ) (c : ℤ) :
    Module.finrank ℤ (eigenModule A c) = Module.finrank ℚ (ratEigen A c) := by
  rw [IsLocalization.finrank_eq ℚ (nonZeroDivisors ℤ) le_rfl]
  exact (IsLocalizedModule.finrank_eq (nonZeroDivisors ℤ) (castHom A c) le_rfl).symm

/-! ## Dimension of an eigenspace from the trace of a multiple of the projection -/

/-- If the columns of the rational matrix `M` are `c`-eigenvectors of `A` and `M` acts on the
`c`-eigenspace as the nonzero scalar `n`, then `dim * n = trace M`. -/
theorem finrank_ratEigen_mul (A : Matrix V V ℤ) (c : ℤ) (M : Matrix V V ℚ) (n : ℚ) (hn : n ≠ 0)
    (h1 : A.map (Int.cast : ℤ → ℚ) * M = (c : ℚ) • M)
    (h2 : ∀ x : V → ℚ, A.map (Int.cast : ℤ → ℚ) *ᵥ x = (c : ℚ) • x → M *ᵥ x = n • x) :
    (Module.finrank ℚ (ratEigen A c) : ℚ) * n = M.trace := by
  have hproj : LinearMap.IsProj (ratEigen A c) (Matrix.toLin' (n⁻¹ • M)) := by
    constructor
    · intro x
      rw [mem_ratEigen, Matrix.toLin'_apply, Matrix.smul_mulVec, Matrix.mulVec_smul,
        Matrix.mulVec_mulVec, h1, Matrix.smul_mulVec, smul_comm]
    · intro x hx
      rw [Matrix.toLin'_apply, Matrix.smul_mulVec, h2 x (mem_ratEigen.mp hx), smul_smul,
        inv_mul_cancel₀ hn, one_smul]
  have htr := hproj.trace
  rw [Matrix.trace_toLin'_eq, Matrix.trace_smul, smul_eq_mul] at htr
  rw [← htr]
  field_simp

/-! ## The rational adjacency matrix of an `srg(99,14,1,2)` -/

section Target

variable {A : Matrix V V ℤ}

/-- The rational all-ones matrix. -/
def onesQ (V : Type*) : Matrix V V ℚ := Matrix.of fun _ _ => (1 : ℚ)

theorem map_mul_self (hA : Conway99.IsTarget A) :
    A.map (Int.cast : ℤ → ℚ) * A.map (Int.cast : ℤ → ℚ) =
      (12 : ℚ) • (1 : Matrix V V ℚ) - A.map (Int.cast : ℤ → ℚ) + (2 : ℚ) • onesQ V := by
  ext i j
  have h := congrArg (Int.cast : ℤ → ℚ) (Conway99.sq_apply hA i j)
  push_cast at h
  simp only [Matrix.mul_apply, Matrix.map_apply, Matrix.sub_apply, Matrix.add_apply,
    Matrix.smul_apply, Matrix.one_apply, Matrix.of_apply, smul_eq_mul, onesQ]
  rw [h]
  split_ifs <;> ring

theorem map_mul_onesQ (hA : Conway99.IsTarget A) :
    A.map (Int.cast : ℤ → ℚ) * onesQ V = (14 : ℚ) • onesQ V := by
  ext i j
  have h := congrArg (Int.cast : ℤ → ℚ) (Conway99.row_sum hA i)
  push_cast at h
  simp only [Matrix.mul_apply, Matrix.map_apply, Matrix.smul_apply, Matrix.of_apply, smul_eq_mul,
    onesQ, mul_one]
  exact h

/-- A rational eigenvector for an eigenvalue other than `14` has coordinate sum `0`, so it is
killed by the all-ones matrix. -/
theorem onesQ_mulVec_eq_zero (hA : Conway99.IsTarget A) {c : ℚ} (hc : c ≠ 14) {x : V → ℚ}
    (hx : A.map (Int.cast : ℤ → ℚ) *ᵥ x = c • x) : onesQ V *ᵥ x = 0 := by
  have h1 : ∑ u, (A.map (Int.cast : ℤ → ℚ) *ᵥ x) u = 14 * ∑ w, x w := by
    simp only [Matrix.mulVec, dotProduct, Matrix.map_apply]
    rw [Finset.sum_comm, Finset.mul_sum]
    refine Finset.sum_congr rfl fun w _ => ?_
    rw [← Finset.sum_mul]
    have h := congrArg (Int.cast : ℤ → ℚ) (Conway99.col_sum hA w)
    push_cast at h
    rw [h]
  have h2 : ∑ u, (A.map (Int.cast : ℤ → ℚ) *ᵥ x) u = c * ∑ w, x w := by
    rw [hx, Finset.mul_sum]
    simp
  have h3 : (14 - c) * ∑ w, x w = 0 := by linarith
  have h4 : ∑ w, x w = 0 := by
    rcases mul_eq_zero.mp h3 with h | h
    · exact absurd (by linarith) hc
    · exact h
  funext i
  simp [Matrix.mulVec, dotProduct, onesQ, h4]

theorem trace_map_cast (hA : Conway99.IsTarget A) : (A.map (Int.cast : ℤ → ℚ)).trace = 0 := by
  simp [Matrix.trace, hA.diag]

omit [DecidableEq V] in
theorem trace_onesQ : (onesQ V).trace = Fintype.card V := by
  simp [Matrix.trace, onesQ]

/-- The rational `(-4)`-eigenspace has dimension `44`. -/
theorem finrank_ratEigen_neg_four (hA : Conway99.IsTarget A) (hcard : Fintype.card V = 99) :
    Module.finrank ℚ (ratEigen A (-4)) = 44 := by
  have key := finrank_ratEigen_mul A (-4)
    ((27 : ℚ) • (1 : Matrix V V ℚ) - (9 : ℚ) • A.map (Int.cast : ℤ → ℚ) + onesQ V) 63
    (by norm_num)
    (by
      rw [mul_add, mul_sub, mul_smul_comm, mul_smul_comm, mul_one, map_mul_self hA,
        map_mul_onesQ hA]
      push_cast
      module)
    (by
      intro x hx
      rw [Matrix.add_mulVec, Matrix.sub_mulVec, Matrix.smul_mulVec, Matrix.smul_mulVec,
        Matrix.one_mulVec, hx, onesQ_mulVec_eq_zero hA (by norm_num) hx]
      push_cast
      module)
  rw [Matrix.trace_add, Matrix.trace_sub, Matrix.trace_smul, Matrix.trace_smul, Matrix.trace_one,
    trace_map_cast hA, trace_onesQ, hcard] at key
  have h : (Module.finrank ℚ (ratEigen A (-4)) : ℚ) = 44 := by
    norm_num at key
    linarith
  exact_mod_cast h

/-- The rational `3`-eigenspace has dimension `54`. -/
theorem finrank_ratEigen_three (hA : Conway99.IsTarget A) (hcard : Fintype.card V = 99) :
    Module.finrank ℚ (ratEigen A 3) = 54 := by
  have key := finrank_ratEigen_mul A 3
    ((11 : ℚ) • A.map (Int.cast : ℤ → ℚ) + (44 : ℚ) • (1 : Matrix V V ℚ) - (2 : ℚ) • onesQ V) 77
    (by norm_num)
    (by
      rw [mul_sub, mul_add, mul_smul_comm, mul_smul_comm, mul_smul_comm, mul_one,
        map_mul_self hA, map_mul_onesQ hA]
      push_cast
      module)
    (by
      intro x hx
      rw [Matrix.sub_mulVec, Matrix.add_mulVec, Matrix.smul_mulVec, Matrix.smul_mulVec,
        Matrix.smul_mulVec, Matrix.one_mulVec, hx, onesQ_mulVec_eq_zero hA (by norm_num) hx]
      push_cast
      module)
  rw [Matrix.trace_sub, Matrix.trace_add, Matrix.trace_smul, Matrix.trace_smul,
    Matrix.trace_smul, Matrix.trace_one, trace_map_cast hA, trace_onesQ, hcard] at key
  have h : (Module.finrank ℚ (ratEigen A 3) : ℚ) = 54 := by
    norm_num at key
    linarith
  exact_mod_cast h

end Target

/-! ## Main theorems -/

/-- The integer `(-4)`-eigenlattice of an `srg(99,14,1,2)` has rank `44`. -/
theorem finrank_eigenModule_neg_four {V : Type*} [Fintype V] [DecidableEq V] {A : Matrix V V ℤ}
    (hA : Conway99.IsTarget A) (hcard : Fintype.card V = 99) :
    Module.finrank ℤ (eigenModule A (-4)) = 44 := by
  rw [finrank_eigenModule_eq, finrank_ratEigen_neg_four hA hcard]

/-- The integer `3`-eigenlattice of an `srg(99,14,1,2)` has rank `54`. -/
theorem finrank_eigenModule_three {V : Type*} [Fintype V] [DecidableEq V] {A : Matrix V V ℤ}
    (hA : Conway99.IsTarget A) (hcard : Fintype.card V = 99) :
    Module.finrank ℤ (eigenModule A 3) = 54 := by
  rw [finrank_eigenModule_eq, finrank_ratEigen_three hA hcard]

end Conway99T

#print axioms Conway99T.finrank_eigenModule_neg_four
#print axioms Conway99T.finrank_eigenModule_three
