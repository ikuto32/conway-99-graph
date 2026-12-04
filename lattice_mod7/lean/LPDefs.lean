import Mathlib

/-!
# The linear programming bound with known dual vectors: shared definitions (§19 of the note)

For a lattice `L` of rank `n` in a Euclidean space and a real polynomial `p`, put
`f(x) = p(π‖x‖²) exp(-π α ‖x‖²)`.  Its Fourier transform is
`α^(-n/2) q(π‖ξ‖²) exp(-π‖ξ‖²/α)` with `q = dualPoly (n/2) α p`, where for `p = ∑ a_k X^k`

  `q(Y) = ∑ a_k α^(-k) Λ_k(Y/α)`,  `Λ_0 = 1`,  `Λ_{k+1} = (k + n/2 - X) Λ_k + X Λ_k'`

(`Λ_k = k! L_k^{(n/2-1)}`, a Laguerre polynomial; `lag`).

The tables `layerTable k` list, for an `srg(99,14,1,2)` with adjacency matrix `A`, the values of
the quadratic form `qf A z = 27 z·z - 9 zᵀAz + (∑ z)² = 63 ‖P z‖²` (`P` the orthogonal projection
on the `(-4)`-eigenspace) on the vectors `z` with entries in `{-1,0,1}` and exactly `k` nonzero
entries (`signedLayer V k`), as pairs (value, number of vectors).
-/

open Polynomial

namespace Conway99LP

/-- `lag h k = k! L_k^{(h-1)}`: `Λ_0 = 1`, `Λ_{k+1} = (k + h - X) Λ_k + X Λ_k'`. -/
noncomputable def lag (h : ℝ) : ℕ → ℝ[X]
  | 0 => 1
  | k + 1 => (C ((k : ℝ) + h) - X) * lag h k + X * derivative (lag h k)

/-- The dual polynomial of `p = ∑ a_k X^k`: `∑ a_k α^(-k) Λ_k(Y/α)`. -/
noncomputable def dualPoly (h α : ℝ) (p : ℝ[X]) : ℝ[X] :=
  p.sum fun k a => C (a * α⁻¹ ^ k) * (lag h k).comp (C α⁻¹ * X)

variable {V : Type*} [Fintype V] [DecidableEq V]

/-- `63 ‖P z‖² = 27 z·z - 9 zᵀAz + (∑ z)²`. -/
def qf (A : Matrix V V ℤ) (z : V → ℤ) : ℤ :=
  27 * (z ⬝ᵥ z) - 9 * (z ⬝ᵥ A.mulVec z) + (∑ u, z u) ^ 2

/-- The vectors with entries in `{-1, 0, 1}` and exactly `k` nonzero entries. -/
def signedLayer (V : Type*) [Fintype V] [DecidableEq V] (k : ℕ) : Finset (V → ℤ) :=
  (Fintype.piFinset fun _ : V => ({-1, 0, 1} : Finset ℤ)).filter
    fun z => (Finset.univ.filter fun u => z u ≠ 0).card = k

/-- Values of `qf A` on `signedLayer V 1` with multiplicities. -/
def layerTable1 : List (ℤ × ℕ) :=
  [(28, 198)]

/-- Values of `qf A` on `signedLayer V 2` with multiplicities. -/
def layerTable2 : List (ℤ × ℕ) :=
  [(40, 1386), (54, 8316), (58, 8316), (72, 1386)]

/-- Values of `qf A` on `signedLayer V 3` with multiplicities. -/
def layerTable3 : List (ℤ × ℕ) :=
  [(36, 462), (54, 16632), (64, 99792), (72, 99792), (82, 623700), (90, 196812), (100, 200970),
   (118, 16632)]

/-- Values of `qf A` on `signedLayer V 4` with multiplicities. -/
def layerTable4 : List (ℤ × ℕ) :=
  [(52, 20790), (58, 27720), (70, 266112), (72, 253638), (76, 1031184), (88, 1268190),
   (90, 3218292), (94, 6602904), (106, 3035340), (108, 10869012), (112, 14846832),
   (124, 2938320), (126, 6503112), (130, 6519744), (144, 1555092), (148, 1031184),
   (162, 182952), (166, 55440), (180, 4158)]

/-- The sum `∑ N_m g(m)` over a table. -/
def tableSum (t : List (ℤ × ℕ)) (g : ℤ → ℝ) : ℝ :=
  (t.map fun r => (r.2 : ℝ) * g r.1).sum

end Conway99LP
