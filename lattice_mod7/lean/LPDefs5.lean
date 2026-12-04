import LPDefs

/-!
# Layer 5 of the signed vectors: definitions (§19 of the note)

`mixedLayer5 V` is the set of the vectors with entries in `{-1, 0, 1}`, exactly five nonzero
entries, not all of the same sign (the sum of the entries is odd, so `|∑ z| ≤ 4` means
`∑ z ∈ {-3, -1, 1, 3}`).  The vectors with five equal nonzero entries are left out because their
projections `P z` can coincide with projections of vectors with four nonzero entries.

`layerTable5` lists the values of `qf A` on `mixedLayer5 V` with multiplicities, for the adjacency
matrix `A` of an `srg(99,14,1,2)`.  The multiplicities add up to `30 * (99 choose 5)`.
-/

namespace Conway99LP

/-- The vectors with entries in `{-1, 0, 1}` and exactly five nonzero entries, not all equal. -/
def mixedLayer5 (V : Type*) [Fintype V] [DecidableEq V] : Finset (V → ℤ) :=
  (signedLayer V 5).filter fun z => |∑ u, z u| ≤ 4

/-- Values of `qf A` on `mixedLayer5 V` with multiplicities. -/
def layerTable5 : List (ℤ × ℕ) :=
  [(64, 110880), (72, 1043658), (82, 5197500), (90, 14586264), (100, 58519692),
   (108, 75401172), (118, 263556216), (126, 201513312), (136, 522560808), (144, 261554832),
   (154, 395949708), (162, 129499524), (172, 148451688), (180, 28611198), (190, 32149656),
   (198, 2910600), (208, 3800412), (216, 110880), (226, 166320)]

end Conway99LP
