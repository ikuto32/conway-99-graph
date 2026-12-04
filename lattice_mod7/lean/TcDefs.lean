import Mathlib
import TauCeti.LinearAlgebra.IntegralLattice.Milgram
import TauCeti.LinearAlgebra.IntegralLattice.PosDef.Minkowski

/-!
# The integer eigenlattices as Tau Ceti integral lattices: definitions

For an integer matrix `A` and an integer `c`:

* `Conway99T.eigenModule A c`: the `ℤ`-module of integer vectors `x` with `A *ᵥ x = c • x`;
* `Conway99T.dotForm A c`: the dot product on it;
* `Conway99T.eigenLattice A c`: the resulting `TauCeti.IntegralLattice` (in `ℚ ⊗[ℤ] eigenModule A c`);
* `Conway99T.eigenEquiv A c`: the identification of `eigenModule A c` with the carrier of the
  lattice, under which the integral form is the dot product.

For the adjacency matrix of an `srg(99,14,1,2)` the lattices `K` and `K''` of the note are
`eigenLattice A (-4)` and `eigenLattice A 3`.
-/

open Matrix
open scoped TensorProduct

namespace Conway99T

variable {V : Type*} [Fintype V] [DecidableEq V]

/-- The integer eigenvectors of `A` for the eigenvalue `c` (together with `0`). -/
def eigenModule (A : Matrix V V ℤ) (c : ℤ) : Submodule ℤ (V → ℤ) where
  carrier := {x | A *ᵥ x = c • x}
  add_mem' := by
    intro x y hx hy
    change A *ᵥ x = c • x at hx
    change A *ᵥ y = c • y at hy
    change A *ᵥ (x + y) = c • (x + y)
    rw [Matrix.mulVec_add, hx, hy, smul_add]
  zero_mem' := by
    change A *ᵥ (0 : V → ℤ) = c • (0 : V → ℤ)
    simp
  smul_mem' := by
    intro a x hx
    change A *ᵥ x = c • x at hx
    change A *ᵥ (a • x) = c • (a • x)
    rw [Matrix.mulVec_smul, hx, smul_comm]

omit [DecidableEq V] in
@[simp]
theorem mem_eigenModule {A : Matrix V V ℤ} {c : ℤ} {x : V → ℤ} :
    x ∈ eigenModule A c ↔ A *ᵥ x = c • x := Iff.rfl

/-- The dot product on the eigenmodule. -/
def dotForm (A : Matrix V V ℤ) (c : ℤ) : LinearMap.BilinForm ℤ (eigenModule A c) :=
  LinearMap.mk₂ ℤ (fun x y => (x : V → ℤ) ⬝ᵥ (y : V → ℤ))
    (fun x y z => by simp [add_dotProduct])
    (fun a x y => by simp only [Submodule.coe_smul, smul_dotProduct, smul_eq_mul])
    (fun x y z => by simp [dotProduct_add])
    (fun a x y => by simp only [Submodule.coe_smul, dotProduct_smul, smul_eq_mul])

omit [DecidableEq V] in
@[simp]
theorem dotForm_apply (A : Matrix V V ℤ) (c : ℤ) (x y : eigenModule A c) :
    dotForm A c x y = (x : V → ℤ) ⬝ᵥ (y : V → ℤ) := rfl

omit [DecidableEq V] in
theorem dotForm_isSymm (A : Matrix V V ℤ) (c : ℤ) : (dotForm A c).IsSymm :=
  ⟨fun x y => by simp [dotProduct_comm]⟩

/-- The eigenlattice as a Tau Ceti integral lattice. -/
noncomputable def eigenLattice (A : Matrix V V ℤ) (c : ℤ) :
    TauCeti.IntegralLattice (ℚ ⊗[ℤ] eigenModule A c) :=
  TauCeti.IntegralLattice.ofIntegralForm (dotForm A c) (dotForm_isSymm A c)

/-- The eigenmodule is the carrier of the eigenlattice. -/
noncomputable def eigenEquiv (A : Matrix V V ℤ) (c : ℤ) :
    eigenModule A c ≃ₗ[ℤ] eigenLattice A c :=
  TauCeti.IntegralLattice.ofIntegralForm.carrierEquiv (dotForm A c) (dotForm_isSymm A c)

omit [DecidableEq V] in
/-- Under `eigenEquiv` the integral form of the eigenlattice is the dot product. -/
@[simp]
theorem integralForm_eigenEquiv (A : Matrix V V ℤ) (c : ℤ) (x y : eigenModule A c) :
    (eigenLattice A c).integralForm (eigenEquiv A c x) (eigenEquiv A c y) =
      (x : V → ℤ) ⬝ᵥ (y : V → ℤ) :=
  TauCeti.IntegralLattice.ofIntegralForm.integralForm_carrierEquiv _ _ x y

omit [DecidableEq V] in
/-- Under `eigenEquiv` the integral norm of the eigenlattice is the squared length. -/
@[simp]
theorem integralNorm_eigenEquiv (A : Matrix V V ℤ) (c : ℤ) (x : eigenModule A c) :
    (eigenLattice A c).integralNorm (eigenEquiv A c x) = (x : V → ℤ) ⬝ᵥ (x : V → ℤ) := by
  rw [TauCeti.IntegralLattice.integralNorm_apply, integralForm_eigenEquiv]

end Conway99T
