import Mathlib
import TcTwoStepFinal
import TwoStepCert30

/-!
# `a ≥ 32` (two-step Poisson summation on the overlattice `Λ`)

For the adjacency matrix `A` of an `srg(99,14,1,2)` and `a = rankSeven A`:
`thirtytwo_le_rankSeven : 32 ≤ a`.

Ingredients:
* `TcLambda1/2.lean`: the index-`3` overlattice `Λ` of the `(-4)`-eigenlattice (even, minimum
  `≥ 14`, covolume `√(7^a)`, `7‖y‖² ∈ 2ℤ` on `Λ*`, the dual vectors `P z` with `3 ∣ ∑ z`);
* `Biplane4.lean`: at most `choose 99 3 = 156849` vectors of norm `14`;
* `TwoStep1–4.lean`: the two-step Poisson identity and the resulting linear programming bound
  with the twisted test functions `cos(X/7) (p + W p)`, `sin(X/7) (p - W p)`;
* `TwoStepCert30.lean`: the certificate (degree `23`) and its verification;
* `TcTwoStepFinal.lean`: the assembly.
-/

open Matrix Polynomial
open scoped Real

namespace Conway99T

open Conway99LP

variable {V : Type*} [Fintype V] [DecidableEq V] {A : Matrix V V ℤ}

theorem twoTerm_cert : twoTerm C30.P0 = C30.certTerm := rfl

/-- **`a ≥ 32`**: the case `a = 30` is impossible. -/
theorem thirtytwo_le_rankSeven (hA : Conway99.IsTarget A) (hcard : Fintype.card V = 99) :
    32 ≤ rankSeven A := by
  refine thirtytwo_le_rankSeven_of_cert hA hcard C30.P0 C30.PC C30.PS C30.M C30.M_nonneg
    C30.cert_M C30.cert_neg C30.cert_q ?_
  rw [twoTerm_cert]
  exact C30.cert_value

section Graph

variable (G : SimpleGraph V) [DecidableRel G.Adj]

/-- **Summary for a graph.**  For an `srg(99,14,1,2)` with adjacency matrix `A`, the number
`a = rank_{F_7}(A - 3I + 3J)` (for which `det K = 9 · 7^a`) is even and `32 ≤ a ≤ 42`. -/
theorem rankSeven_mem_range'' (h : G.IsSRGWith 99 14 1 2) :
    Even (rankSeven (G.adjMatrix ℤ)) ∧
    32 ≤ rankSeven (G.adjMatrix ℤ) ∧ rankSeven (G.adjMatrix ℤ) ≤ 42 ∧
    (eigenLattice (G.adjMatrix ℤ) (-4)).determinant = 9 * 7 ^ rankSeven (G.adjMatrix ℤ) := by
  have hA := isTarget G h
  exact ⟨even_rankSeven hA h.card, thirtytwo_le_rankSeven hA h.card,
    rankSeven_le_fortytwo hA h.card, determinant_neg_four_eq hA h.card⟩

end Graph

end Conway99T

#print axioms Conway99T.thirtytwo_le_rankSeven
#print axioms Conway99T.rankSeven_mem_range''
