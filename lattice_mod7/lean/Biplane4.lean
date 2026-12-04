import Mathlib
import ShortVector
import Biplane
import Biplane2
import Biplane3

/-!
# The number of norm-14 vectors of the `(-4)`-eigenlattice is at most `choose 99 3`

Setting of `Biplane.lean`: `A` is the adjacency matrix of an `srg(99,14,1,2)` and `x` is an integer
`(-4)`-eigenvector with `x ⬝ᵥ x = 14`, with `P = Splus x`, `N = Sminus x` (7 vertices each).

For a set `S` of vertices let `cmn A S` be the set of the vertices adjacent to two distinct
vertices of `S`.  For a configuration `Config A P N T F`:

* `Config.cmn_subset_N`: `cmn A S ⊆ N` for `S ⊆ P` (two distinct vertices of `P` have all their
  common neighbours in `N`);
* `Config.cmn_P`: `cmn A P = N`;
* `Config.cmn_line`: for `b₀ ∈ N` and the "line" `L = {p ∈ P | p not adjacent to b₀}` (3 vertices),
  `cmn A L = N \ {b₀}`;
* `Config.cmn_erase`: `cmn A (N \ {b₀}) = P`.

Hence `P = cmn A (cmn A L)` and `N = cmn A P` are determined by the 3-element set `L`, and so is
`x = 1_P - 1_N`.  With `Lset A x` the line of a chosen `b₀ ∈ Sminus x`, the map `x ↦ Lset A x` is
injective on the norm-14 eigenvectors (`Lset_injOn`) with values in the 3-element subsets of `V`:

* `Conway99d.card_norm_fourteen_le` (for `Conway99c.IsTarget`, the notion used in `Biplane.lean`),
* `Conway99.card_norm_fourteen_le` (for `Conway99.IsTarget`; the two structures have the same
  fields).
-/

open Matrix Finset

namespace Conway99d

open Conway99c

variable {V : Type*} [Fintype V] [DecidableEq V] {A : Matrix V V ℤ}

/-- `cmn A S` is the set of the vertices adjacent to two distinct vertices of `S`. -/
def cmn (A : Matrix V V ℤ) (S : Finset V) : Finset V :=
  Finset.univ.filter fun z => 1 < (nbrIn A S z).card

omit [DecidableEq V] in
/-- A vertex with at least two neighbours in `S` lies in `cmn A S`. -/
theorem mem_cmn_of_one_lt_card {S : Finset V} {z : V} (h : 1 < (nbrIn A S z).card) :
    z ∈ cmn A S :=
  Finset.mem_filter.mpr ⟨Finset.mem_univ z, h⟩

omit [DecidableEq V] in
theorem mem_cmn {S : Finset V} {z : V} :
    z ∈ cmn A S ↔ ∃ a ∈ S, ∃ b ∈ S, a ≠ b ∧ A z a = 1 ∧ A z b = 1 := by
  unfold cmn
  rw [Finset.mem_filter, Finset.one_lt_card]
  constructor
  · rintro ⟨-, a, ha, b, hb, hab⟩
    rw [mem_nbrIn] at ha hb
    exact ⟨a, ha.1, b, hb.1, hab, ha.2, hb.2⟩
  · rintro ⟨a, ha, b, hb, hab, h1, h2⟩
    exact ⟨Finset.mem_univ z, a, mem_nbrIn.mpr ⟨ha, h1⟩, b, mem_nbrIn.mpr ⟨hb, h2⟩, hab⟩

namespace Config

variable {P N T F : Finset V}

/-- (i) Common neighbours of two distinct vertices of `S ⊆ P` lie in `N`. -/
theorem cmn_subset_N (hA : IsTarget A) (C : Config A P N T F) {S : Finset V} (hS : S ⊆ P) :
    cmn A S ⊆ N := by
  intro z hz
  obtain ⟨a, ha, b, hb, hab, h1, h2⟩ := mem_cmn.mp hz
  rw [apply_comm hA z a] at h1
  exact C.swap.common_N_mem_P hA (hS ha) (hS hb) hab h1 h2

/-- A vertex of `N` has exactly 4 neighbours in `P`. -/
theorem card_nbrIn_P (hA : IsTarget A) (C : Config A P N T F) {b : V} (hb : b ∈ N) :
    (nbrIn A P b).card = 4 := by
  have h := (C.nb_of_N hA hb).1
  rw [nb_eq_card hA] at h
  exact_mod_cast h

/-- (iv) `N` is the set of the vertices adjacent to two distinct vertices of `P`. -/
theorem cmn_P (hA : IsTarget A) (C : Config A P N T F) : cmn A P = N := by
  refine Finset.Subset.antisymm (C.cmn_subset_N hA (Finset.Subset.refl P)) fun b hb => ?_
  exact mem_cmn_of_one_lt_card (by rw [C.card_nbrIn_P hA hb]; norm_num)

/-- (ii) For `b₀ ∈ N` and the line `L` of the non-neighbours of `b₀` in `P`,
`cmn A L = N \ {b₀}`. -/
theorem cmn_line (hA : IsTarget A) (C : Config A P N T F) {b₀ : V} (hb₀ : b₀ ∈ N) :
    cmn A (P.filter fun p => A b₀ p = 0) = N.erase b₀ := by
  refine Finset.Subset.antisymm (fun z hz => ?_) fun b hb => ?_
  · refine Finset.mem_erase.mpr ⟨?_, C.cmn_subset_N hA (Finset.filter_subset _ _) hz⟩
    rintro rfl
    obtain ⟨a, ha, -, -, -, h1, -⟩ := mem_cmn.mp hz
    have h0 := (Finset.mem_filter.mp ha).2
    omega
  · obtain ⟨hne, hbN⟩ := Finset.mem_erase.mp hb
    apply mem_cmn_of_one_lt_card
    have h3 : (P.filter fun p => A b₀ p = 0).card = 3 := C.card_nonadj_P hA hb₀
    have h1 : ((P.filter fun p => A b₀ p = 0).filter fun p => A b p = 0).card = 1 := by
      rw [Finset.filter_filter]
      exact C.card_nonadj_P_P hA hb₀ hbN (Ne.symm hne)
    have hsplit := Finset.card_filter_add_card_filter_not
      (s := P.filter fun p => A b₀ p = 0) (fun p => A b p = 0)
    have e : nbrIn A (P.filter fun p => A b₀ p = 0) b
        = (P.filter fun p => A b₀ p = 0).filter fun p => ¬ A b p = 0 := by
      unfold nbrIn
      refine Finset.filter_congr fun p _ => ?_
      rcases hA.entries b p with h | h <;> simp [h]
    rw [e]
    omega

/-- (iii) `P` is the set of the vertices adjacent to two distinct vertices of `N \ {b₀}`. -/
theorem cmn_erase (hA : IsTarget A) (C : Config A P N T F) (b₀ : V) :
    cmn A (N.erase b₀) = P := by
  refine Finset.Subset.antisymm (C.swap.cmn_subset_N hA (Finset.erase_subset _ _)) fun p hp => ?_
  apply mem_cmn_of_one_lt_card
  have h4 : (nbrIn A N p).card = 4 := C.swap.card_nbrIn_P hA hp
  have e : nbrIn A (N.erase b₀) p = (nbrIn A N p).erase b₀ := by
    unfold nbrIn
    rw [Finset.filter_erase]
  have h := Finset.pred_card_le_card_erase (s := nbrIn A N p) (a := b₀)
  rw [e]
  omega

/-- `P` is determined by the line of any `b₀ ∈ N`. -/
theorem cmn_cmn_line (hA : IsTarget A) (C : Config A P N T F) {b₀ : V} (hb₀ : b₀ ∈ N) :
    cmn A (cmn A (P.filter fun p => A b₀ p = 0)) = P := by
  rw [C.cmn_line hA hb₀, C.cmn_erase hA]

end Config

/-! ## The line of a norm-14 vector -/

variable {x : V → ℤ}

/-- The line of a chosen vertex `b₀` of `Sminus x`: the vertices of `Splus x` not adjacent to
`b₀`. -/
noncomputable def Lset (A : Matrix V V ℤ) (x : V → ℤ) : Finset V :=
  if h : (Sminus x).Nonempty then (Splus x).filter fun p => A h.choose p = 0 else ∅

/-- `Lset A x` has 3 elements and determines `Splus x`. -/
theorem Lset_spec (hA : IsTarget A) (hx : A *ᵥ x = (-4 : ℤ) • x) (h14 : x ⬝ᵥ x = 14) :
    (Lset A x).card = 3 ∧ cmn A (cmn A (Lset A x)) = Splus x := by
  have C := config hA hx h14
  have hne : (Sminus x).Nonempty :=
    Finset.card_pos.mp (by rw [card_Sminus hA hx h14]; norm_num)
  have hb := hne.choose_spec
  unfold Lset
  rw [dite_eq_left hne]
  exact ⟨C.card_nonadj_P hA hb, C.cmn_cmn_line hA hb⟩

/-- `Splus x = cmn A (cmn A (Lset A x))`. -/
theorem Splus_eq_cmn (hA : IsTarget A) (hx : A *ᵥ x = (-4 : ℤ) • x) (h14 : x ⬝ᵥ x = 14) :
    Splus x = cmn A (cmn A (Lset A x)) :=
  (Lset_spec hA hx h14).2.symm

/-- `Sminus x = cmn A (Splus x)`. -/
theorem Sminus_eq_cmn (hA : IsTarget A) (hx : A *ᵥ x = (-4 : ℤ) • x) (h14 : x ⬝ᵥ x = 14) :
    Sminus x = cmn A (Splus x) :=
  ((config hA hx h14).cmn_P hA).symm

omit [DecidableEq V] in
/-- A vector with entries `0, ±1` is determined by its positive and negative supports. -/
theorem eq_of_Splus_Sminus {x x' : V → ℤ} (h : ∀ u, x u = -1 ∨ x u = 0 ∨ x u = 1)
    (h' : ∀ u, x' u = -1 ∨ x' u = 0 ∨ x' u = 1) (hP : Splus x = Splus x')
    (hN : Sminus x = Sminus x') : x = x' := by
  funext u
  have eP : x u = 1 ↔ x' u = 1 := by rw [← mem_Splus, ← mem_Splus, hP]
  have eN : x u = -1 ↔ x' u = -1 := by rw [← mem_Sminus, ← mem_Sminus, hN]
  rcases h u with a | a | a <;> rcases h' u with b | b | b <;> omega

/-- A norm-14 vector of the `(-4)`-eigenlattice is determined by its line. -/
theorem eq_of_Lset_eq (hA : IsTarget A) {x x' : V → ℤ} (hx : A *ᵥ x = (-4 : ℤ) • x)
    (h14 : x ⬝ᵥ x = 14) (hx' : A *ᵥ x' = (-4 : ℤ) • x') (h14' : x' ⬝ᵥ x' = 14)
    (h : Lset A x = Lset A x') : x = x' := by
  have hP : Splus x = Splus x' := by
    rw [Splus_eq_cmn hA hx h14, Splus_eq_cmn hA hx' h14', h]
  have hN : Sminus x = Sminus x' := by
    rw [Sminus_eq_cmn hA hx h14, Sminus_eq_cmn hA hx' h14', hP]
  exact eq_of_Splus_Sminus (norm_eq_fourteen_structure hA hx h14).1
    (norm_eq_fourteen_structure hA hx' h14').1 hP hN

/-- **The number of norm-14 vectors of the `(-4)`-eigenlattice is at most `choose 99 3`.** -/
theorem card_norm_fourteen_le (hA : IsTarget A) (hcard : Fintype.card V = 99)
    (T : Finset (V → ℤ)) (hT : ∀ x ∈ T, A *ᵥ x = (-4 : ℤ) • x ∧ x ⬝ᵥ x = 14) :
    T.card ≤ Nat.choose 99 3 := by
  have h := Finset.card_le_card_of_injOn (s := T)
    (t := Finset.powersetCard 3 (Finset.univ : Finset V)) (Lset A)
    (fun x hx => Finset.mem_coe.mpr (Finset.mem_powersetCard.mpr
      ⟨Finset.subset_univ _, (Lset_spec hA (hT x hx).1 (hT x hx).2).1⟩))
    (fun x hx x' hx' h =>
      eq_of_Lset_eq hA (hT x hx).1 (hT x hx).2 (hT x' hx').1 (hT x' hx').2 h)
  rwa [Finset.card_powersetCard, Finset.card_univ, hcard] at h

end Conway99d

namespace Conway99

variable {V : Type*} [Fintype V] [DecidableEq V] {A : Matrix V V ℤ}

/-- `Conway99.IsTarget` and `Conway99c.IsTarget` have the same fields. -/
theorem isTarget_c (hA : IsTarget A) : Conway99c.IsTarget A :=
  ⟨hA.entries, hA.symm, hA.diag, hA.sq⟩

/-- **The number of norm-14 vectors of the `(-4)`-eigenlattice of an `srg(99,14,1,2)` is at most
`choose 99 3 = 156849`.** -/
theorem card_norm_fourteen_le (hA : IsTarget A) (hcard : Fintype.card V = 99)
    (T : Finset (V → ℤ)) (hT : ∀ x ∈ T, A *ᵥ x = (-4 : ℤ) • x ∧ x ⬝ᵥ x = 14) :
    T.card ≤ Nat.choose 99 3 :=
  Conway99d.card_norm_fourteen_le (isTarget_c hA) hcard T hT

/-- `choose 99 3 = 156849`. -/
theorem choose_99_3 : Nat.choose 99 3 = 156849 := by decide

end Conway99

#print axioms Conway99d.card_norm_fourteen_le
#print axioms Conway99.card_norm_fourteen_le
#print axioms Conway99.choose_99_3
