import Mathlib
import ShortVector
import ShortVector2
import Outside

/-!
# The equality configuration of a norm-14 vector: the biplane and the equitable partition

Setting of `Outside.lean`: `A` is the adjacency matrix of a strongly regular graph with parameters
`(v, 14, 1, 2)` (`Conway99c.IsTarget A`, which is used here directly) and `x` is an integer
`(-4)`-eigenvector with `x ⬝ᵥ x = 14`.  By `Conway99c.norm_eq_fourteen_structure` the entries of
`x` are `0, ±1`.  We put

* `Splus x  = {u | x u = 1}`  (7 vertices), `Sminus x = {u | x u = -1}`  (7 vertices),
* `Tset A x = {u | x u = 0, u has exactly one neighbour in Splus x}`  (70 vertices),
* `Fset A x = {u | x u = 0, u has no neighbour in Splus x}`  (15 vertices if `|V| = 99`).

Counting is done with integer valued sums: for a finset `s` of vertices,

* `ind s u = if u ∈ s then 1 else 0`,
* `nb A s u = ∑ w, A u w * ind s w` is the number of neighbours of `u` in `s`
  (`nb_eq_card`: it is the cardinality of `nbrIn A s u = s.filter fun w => A u w = 1`),
* `cn A s u w = ∑ z, A u z * A z w * ind s z` is the number of common neighbours of `u` and `w`
  in `s` (`cn_eq_card`).

Everything is derived from the abstract notion `Config A P N T F` (the four sets partition the
vertices, `|P| = |N| = 7`, `A 1_P = 4 1_N + 1_T`, `A 1_N = 4 1_P + 1_T`), which is symmetric in
`P` and `N` (`Config.swap`); `config` shows that `(Splus x, Sminus x, Tset A x, Fset A x)` is such
a configuration.  The key computation is `Config.nbT`/`Config.nbF`:
`A 1_T = 10 1_P + 10 1_N + 9 1_T + 14 1_F` and `A 1_F = 3 1_T`, obtained by applying
`A * A = 12 • 1 - A + 2 • J` to `1_P`.

Main results (for `hA : IsTarget A`, `hx : A *ᵥ x = (-4 : ℤ) • x`, `h14 : x ⬝ᵥ x = 14`):

* (B1) `cn_plus_of_minus`, `cn_minus_of_plus`: the 2-design (biplane) property.
* (B2) `cn_T_of_plus_minus`: common neighbours of `p ∈ Splus x` and `B ∈ Sminus x` lie in `Tset`.
* (B3) `nb_of_T`: a vertex of `Tset` has `1, 1, 9, 3` neighbours in `Splus, Sminus, Tset, Fset`.
* (B4) `nb_of_F`, `F_nbr_mem_T`, `F_independent`: all 14 neighbours of a vertex of `Fset` are in
  `Tset`.
* (B5) `equitable_partition` (and `equitable_partition_card`, `partition`).
* (B6) `T_F_nbrs_ne`, `cn_F_le_two`, `cn_T_of_F_F`: the `Fset`-neighbourhoods of the vertices of
  `Tset` form a 2-(15,3,2) design without repeated blocks.
-/

open Matrix Finset

namespace Conway99d

open Conway99c

/-! ## Indicator functions -/

section Ind

variable {V : Type*} [DecidableEq V]

/-- Indicator function of a finite set of vertices. -/
def ind (s : Finset V) (u : V) : ℤ := if u ∈ s then 1 else 0

theorem ind_of_mem {s : Finset V} {u : V} (h : u ∈ s) : ind s u = 1 := ite_eq_left h

theorem ind_of_not_mem {s : Finset V} {u : V} (h : u ∉ s) : ind s u = 0 := ite_eq_right h

theorem ind_mem_or (s : Finset V) (u : V) :
    (u ∈ s ∧ ind s u = 1) ∨ (u ∉ s ∧ ind s u = 0) := by
  by_cases h : u ∈ s
  · exact Or.inl ⟨h, ind_of_mem h⟩
  · exact Or.inr ⟨h, ind_of_not_mem h⟩

theorem ind_eq (s : Finset V) (u : V) : ind s u = 0 ∨ ind s u = 1 := by
  rcases ind_mem_or s u with h | h
  · exact Or.inr h.2
  · exact Or.inl h.2

theorem ind_nonneg (s : Finset V) (u : V) : 0 ≤ ind s u := by
  rcases ind_eq s u with h | h <;> omega

theorem ind_le_one (s : Finset V) (u : V) : ind s u ≤ 1 := by
  rcases ind_eq s u with h | h <;> omega

theorem one_sub_ind_nonneg (s : Finset V) (u : V) : 0 ≤ 1 - ind s u := by
  rcases ind_eq s u with h | h <;> omega

theorem mem_of_ind_eq_one {s : Finset V} {u : V} (h : ind s u = 1) : u ∈ s := by
  rcases ind_mem_or s u with h' | h'
  · exact h'.1
  · omega

theorem not_mem_of_ind_eq_zero {s : Finset V} {u : V} (h : ind s u = 0) : u ∉ s := by
  rcases ind_mem_or s u with h' | h'
  · omega
  · exact h'.1

theorem ne_of_ind {s : Finset V} {u w : V} (h1 : ind s u = 1) (h2 : ind s w = 0) : u ≠ w := by
  rintro rfl
  omega

end Ind

variable {V : Type*} [Fintype V] [DecidableEq V] {A : Matrix V V ℤ}

/-- `∑ u, ind s u` is the cardinality of `s`. -/
theorem sum_ind (s : Finset V) : ∑ u, ind s u = (s.card : ℤ) := by
  simp [ind]

/-- A sum weighted by an indicator is the sum over the set. -/
theorem sum_ind_mul (s : Finset V) (f : V → ℤ) : ∑ u, ind s u * f u = ∑ u ∈ s, f u := by
  simp [ind]

/-! ## Neighbour counts and common neighbour counts -/

/-- `nb A s u` is the number of neighbours of `u` in `s`. -/
def nb (A : Matrix V V ℤ) (s : Finset V) (u : V) : ℤ := ∑ w, A u w * ind s w

/-- `cn A s u w` is the number of common neighbours of `u` and `w` in `s`. -/
def cn (A : Matrix V V ℤ) (s : Finset V) (u w : V) : ℤ := ∑ z, A u z * A z w * ind s z

/-- The set of neighbours of `u` in `s`. -/
def nbrIn (A : Matrix V V ℤ) (s : Finset V) (u : V) : Finset V := s.filter fun w => A u w = 1

omit [Fintype V] [DecidableEq V] in
theorem mem_nbrIn {s : Finset V} {u w : V} : w ∈ nbrIn A s u ↔ w ∈ s ∧ A u w = 1 :=
  Finset.mem_filter

theorem ind_nbrIn (hA : IsTarget A) (s : Finset V) (q z : V) :
    ind (nbrIn A s q) z = A q z * ind s z := by
  unfold ind nbrIn
  rcases hA.entries q z with h | h <;> by_cases hz : z ∈ s <;> simp [h, hz]

/-- `nb A s u` is the number of elements of `nbrIn A s u`. -/
theorem nb_eq_card (hA : IsTarget A) (s : Finset V) (u : V) :
    nb A s u = ((nbrIn A s u).card : ℤ) := by
  rw [← sum_ind]
  exact Finset.sum_congr rfl fun w _ => (ind_nbrIn hA s u w).symm

/-- `cn A s u w` is the number of `z ∈ s` adjacent to both `u` and `w`. -/
theorem cn_eq_card (hA : IsTarget A) (s : Finset V) (u w : V) :
    cn A s u w = ((s.filter fun z => A u z = 1 ∧ A z w = 1).card : ℤ) := by
  rw [← sum_ind]
  refine Finset.sum_congr rfl fun z _ => ?_
  unfold ind
  rcases hA.entries u z with h | h <;> rcases hA.entries z w with h' | h' <;>
    by_cases hz : z ∈ s <;> simp [h, h', hz]

/-- The number of neighbours of `w` in `nbrIn A s q` is the number of common neighbours of `w`
and `q` in `s`. -/
theorem nb_nbrIn (hA : IsTarget A) (s : Finset V) (q w : V) :
    nb A (nbrIn A s q) w = cn A s w q := by
  unfold nb cn
  refine Finset.sum_congr rfl fun z _ => ?_
  rw [ind_nbrIn hA, apply_comm hA q z]
  ring

theorem nb_nonneg (hA : IsTarget A) (s : Finset V) (u : V) : 0 ≤ nb A s u :=
  Finset.sum_nonneg fun w _ => mul_nonneg (entry_nonneg hA u w) (ind_nonneg s w)

theorem cn_nonneg (hA : IsTarget A) (s : Finset V) (u w : V) : 0 ≤ cn A s u w :=
  Finset.sum_nonneg fun z _ =>
    mul_nonneg (mul_nonneg (entry_nonneg hA u z) (entry_nonneg hA z w)) (ind_nonneg s z)

/-- `A (A q) = 12 q - A q + 2 (∑ q)`, entrywise. -/
theorem sum_mul_sum (hA : IsTarget A) (q : V → ℤ) (u : V) :
    ∑ w, A u w * ∑ z, A w z * q z = 12 * q u - ∑ z, A u z * q z + 2 * ∑ z, q z := by
  have h1 : ∑ w, A u w * ∑ z, A w z * q z = ∑ z, (∑ w, A u w * A w z) * q z := by
    simp only [Finset.mul_sum, Finset.sum_mul]
    rw [Finset.sum_comm]
    exact Finset.sum_congr rfl fun z _ => Finset.sum_congr rfl fun w _ => by ring
  have h2 : ∀ z, (∑ w, A u w * A w z) * q z
      = (if u = z then 12 * q z else 0) - A u z * q z + 2 * q z := by
    intro z
    rw [sq_apply hA]
    split_ifs <;> ring
  rw [h1]
  simp only [h2, Finset.sum_add_distrib, Finset.sum_sub_distrib, Finset.sum_ite_eq,
    Finset.mem_univ, ite_true, Finset.mul_sum]

/-- The number of common neighbours in `s` is at most the total number of common neighbours. -/
theorem cn_le (hA : IsTarget A) (s : Finset V) (u w : V) :
    cn A s u w ≤ (if u = w then 12 else 0) - A u w + 2 := by
  rw [← sq_apply hA u w]
  unfold cn
  refine Finset.sum_le_sum fun z _ => ?_
  exact mul_le_of_le_one_right (mul_nonneg (entry_nonneg hA u z) (entry_nonneg hA z w))
    (ind_le_one s z)

/-- If all common neighbours of `u` and `w` lie in `s`, then `cn A s u w` is the total number of
common neighbours. -/
theorem cn_of_forall (hA : IsTarget A) {s : Finset V} {u w : V}
    (h : ∀ z, A u z = 1 → A z w = 1 → z ∈ s) :
    cn A s u w = (if u = w then 12 else 0) - A u w + 2 := by
  rw [← sq_apply hA u w]
  unfold cn
  refine Finset.sum_congr rfl fun z _ => ?_
  rcases hA.entries u z with h1 | h1
  · rw [h1]; ring
  · rcases hA.entries z w with h2 | h2
    · rw [h2]; ring
    · rw [ind_of_mem (h z h1 h2), mul_one]

/-- A vertex without neighbours in `s` is not adjacent to any vertex of `s`. -/
theorem adj_eq_zero_of_nb_eq_zero (hA : IsTarget A) {s : Finset V} {u w : V}
    (h : nb A s u = 0) (hw : w ∈ s) : A u w = 0 := by
  have h2 := (Finset.sum_eq_zero_iff_of_nonneg fun w _ =>
    mul_nonneg (entry_nonneg hA u w) (ind_nonneg s w)).mp h w (Finset.mem_univ w)
  rw [ind_of_mem hw, mul_one] at h2
  exact h2

/-- If all 14 neighbours of `u` are in `s`, every neighbour of `u` is in `s`. -/
theorem mem_of_nb_eq_fourteen (hA : IsTarget A) {s : Finset V} {u w : V}
    (h : nb A s u = 14) (hw : A u w = 1) : w ∈ s := by
  have h0 : ∑ z, A u z * (1 - ind s z) = 0 := by
    have e : ∑ z, A u z * (1 - ind s z) = ∑ z, A u z - nb A s u := by
      unfold nb
      rw [← Finset.sum_sub_distrib]
      exact Finset.sum_congr rfl fun z _ => by ring
    rw [e, row_sum hA, h]
    norm_num
  have h2 := (Finset.sum_eq_zero_iff_of_nonneg fun z _ =>
    mul_nonneg (entry_nonneg hA u z) (one_sub_ind_nonneg s z)).mp h0 w (Finset.mem_univ w)
  rw [hw, one_mul] at h2
  by_contra hn
  rw [ind_of_not_mem hn] at h2
  norm_num at h2

/-- If `u` has exactly one neighbour in `s` and `w ∈ s` is a neighbour of `u`, then `w` is the
only neighbour of `u` in `s`. -/
theorem adj_mul_ind_of_nb_eq_one (hA : IsTarget A) {s : Finset V} {u w : V}
    (h : nb A s u = 1) (hw : w ∈ s) (huw : A u w = 1) (z : V) :
    A u z * ind s z = if z = w then 1 else 0 := by
  by_cases hz : z = w
  · rw [ite_eq_left hz, hz, huw, ind_of_mem hw]
    norm_num
  · rw [ite_eq_right hz]
    have h1 : ∑ z ∈ Finset.univ.erase w, A u z * ind s z = 0 := by
      rw [Finset.sum_erase_eq_sub (Finset.mem_univ w)]
      have e : ∑ z, A u z * ind s z = 1 := h
      rw [e, huw, ind_of_mem hw]
      norm_num
    exact (Finset.sum_eq_zero_iff_of_nonneg fun z _ =>
      mul_nonneg (entry_nonneg hA u z) (ind_nonneg s z)).mp h1 z
        (Finset.mem_erase.mpr ⟨hz, Finset.mem_univ z⟩)

/-- A vertex with a positive number of neighbours in `s` has a neighbour in `s`. -/
theorem exists_of_nb_pos (hA : IsTarget A) {s : Finset V} {u : V} (h : 0 < nb A s u) :
    ∃ w ∈ s, A u w = 1 := by
  by_contra hcon
  push Not at hcon
  have h0 : nb A s u = 0 := by
    unfold nb
    refine Finset.sum_eq_zero fun w _ => ?_
    by_cases hw : w ∈ s
    · rcases hA.entries u w with e | e
      · rw [e, zero_mul]
      · exact absurd e (hcon w hw)
    · rw [ind_of_not_mem hw, mul_zero]
  omega

/-! ## Abstract configurations -/

/-- `Config A P N T F`: the four sets partition the vertex set, `P` and `N` have 7 elements,
and the numbers of neighbours of a vertex `u` in `P` and in `N` are `4 * 1_N u + 1_T u` and
`4 * 1_P u + 1_T u`.  (For `P = Splus x`, `N = Sminus x`, `T = Tset A x`, `F = Fset A x` this is
`config`.)  The notion is symmetric in `P` and `N`. -/
structure Config (A : Matrix V V ℤ) (P N T F : Finset V) : Prop where
  part : ∀ u, ind P u + ind N u + ind T u + ind F u = 1
  cardP : ∑ u, ind P u = 7
  cardN : ∑ u, ind N u = 7
  nbP : ∀ u, nb A P u = 4 * ind N u + ind T u
  nbN : ∀ u, nb A N u = 4 * ind P u + ind T u

namespace Config

variable {P N T F : Finset V}

theorem swap (C : Config A P N T F) : Config A N P T F where
  part := fun u => by
    have := C.part u
    linarith
  cardP := C.cardN
  cardN := C.cardP
  nbP := C.nbN
  nbN := C.nbP

omit [Fintype V] in
/-- Values of the four indicators at a vertex. -/
theorem vals (part : ∀ u, ind P u + ind N u + ind T u + ind F u = 1) (u : V) :
    (ind P u = 1 ∧ ind N u = 0 ∧ ind T u = 0 ∧ ind F u = 0) ∨
    (ind P u = 0 ∧ ind N u = 1 ∧ ind T u = 0 ∧ ind F u = 0) ∨
    (ind P u = 0 ∧ ind N u = 0 ∧ ind T u = 1 ∧ ind F u = 0) ∨
    (ind P u = 0 ∧ ind N u = 0 ∧ ind T u = 0 ∧ ind F u = 1) := by
  have h := part u
  rcases ind_eq P u with a | a <;> rcases ind_eq N u with b | b <;>
    rcases ind_eq T u with c | c <;> rcases ind_eq F u with d | d <;> omega

/-- Every vertex lies in exactly one of the four sets. -/
theorem cases (C : Config A P N T F) (u : V) :
    (u ∈ P ∧ u ∉ N ∧ u ∉ T ∧ u ∉ F) ∨ (u ∉ P ∧ u ∈ N ∧ u ∉ T ∧ u ∉ F) ∨
    (u ∉ P ∧ u ∉ N ∧ u ∈ T ∧ u ∉ F) ∨ (u ∉ P ∧ u ∉ N ∧ u ∉ T ∧ u ∈ F) := by
  rcases vals C.part u with ⟨a, b, c, d⟩ | ⟨a, b, c, d⟩ | ⟨a, b, c, d⟩ | ⟨a, b, c, d⟩
  · exact Or.inl ⟨mem_of_ind_eq_one a, not_mem_of_ind_eq_zero b, not_mem_of_ind_eq_zero c,
      not_mem_of_ind_eq_zero d⟩
  · exact Or.inr (Or.inl ⟨not_mem_of_ind_eq_zero a, mem_of_ind_eq_one b,
      not_mem_of_ind_eq_zero c, not_mem_of_ind_eq_zero d⟩)
  · exact Or.inr (Or.inr (Or.inl ⟨not_mem_of_ind_eq_zero a, not_mem_of_ind_eq_zero b,
      mem_of_ind_eq_one c, not_mem_of_ind_eq_zero d⟩))
  · exact Or.inr (Or.inr (Or.inr ⟨not_mem_of_ind_eq_zero a, not_mem_of_ind_eq_zero b,
      not_mem_of_ind_eq_zero c, mem_of_ind_eq_one d⟩))

theorem vals_P (C : Config A P N T F) {u : V} (hu : u ∈ P) :
    ind P u = 1 ∧ ind N u = 0 ∧ ind T u = 0 ∧ ind F u = 0 := by
  have h := ind_of_mem hu
  rcases vals C.part u with h' | h' | h' | h' <;> omega

theorem vals_N (C : Config A P N T F) {u : V} (hu : u ∈ N) :
    ind P u = 0 ∧ ind N u = 1 ∧ ind T u = 0 ∧ ind F u = 0 := by
  have h := ind_of_mem hu
  rcases vals C.part u with h' | h' | h' | h' <;> omega

theorem vals_T (C : Config A P N T F) {u : V} (hu : u ∈ T) :
    ind P u = 0 ∧ ind N u = 0 ∧ ind T u = 1 ∧ ind F u = 0 := by
  have h := ind_of_mem hu
  rcases vals C.part u with h' | h' | h' | h' <;> omega

theorem vals_F (C : Config A P N T F) {u : V} (hu : u ∈ F) :
    ind P u = 0 ∧ ind N u = 0 ∧ ind T u = 0 ∧ ind F u = 1 := by
  have h := ind_of_mem hu
  rcases vals C.part u with h' | h' | h' | h' <;> omega

/-- `A 1_T = 10 1_P + 10 1_N + 9 1_T + 14 1_F`. -/
theorem nbT (hA : IsTarget A) (C : Config A P N T F) (u : V) :
    nb A T u = 10 * ind P u + 10 * ind N u + 9 * ind T u + 14 * ind F u := by
  have h1 := sum_mul_sum hA (ind P) u
  have h2 : ∑ w, A u w * ∑ z, A w z * ind P z = 4 * nb A N u + nb A T u := by
    have e : ∀ w, A u w * ∑ z, A w z * ind P z
        = 4 * (A u w * ind N w) + A u w * ind T w := by
      intro w
      have e' : ∑ z, A w z * ind P z = 4 * ind N w + ind T w := C.nbP w
      rw [e']
      ring
    simp only [e, Finset.sum_add_distrib, ← Finset.mul_sum]
    rfl
  have h3 : ∑ z, A u z * ind P z = nb A P u := rfl
  rw [h2, h3, C.nbP u, C.nbN u, C.cardP] at h1
  have := C.part u
  linarith

/-- `A 1_F = 3 1_T`. -/
theorem nbF (hA : IsTarget A) (C : Config A P N T F) (u : V) : nb A F u = 3 * ind T u := by
  have h : nb A P u + nb A N u + nb A T u + nb A F u = 14 := by
    unfold nb
    rw [← Finset.sum_add_distrib, ← Finset.sum_add_distrib, ← Finset.sum_add_distrib,
      ← row_sum hA u]
    refine Finset.sum_congr rfl fun w _ => ?_
    rw [← mul_add, ← mul_add, ← mul_add, C.part w, mul_one]
  rw [C.nbP, C.nbN, C.nbT hA] at h
  have := C.part u
  linarith

/-- `|T| = 70`. -/
theorem cardT (hA : IsTarget A) (C : Config A P N T F) : ∑ u, ind T u = 70 := by
  have h1 := sum_mulVec hA (ind P)
  have h2 : ∑ u, ∑ w, A u w * ind P w = 4 * ∑ u, ind N u + ∑ u, ind T u := by
    rw [Finset.mul_sum, ← Finset.sum_add_distrib]
    exact Finset.sum_congr rfl fun u _ => C.nbP u
  rw [h2, C.cardP, C.cardN] at h1
  linarith

/-- `|F| = 15` if there are 99 vertices. -/
theorem cardF (hA : IsTarget A) (C : Config A P N T F) (hcard : Fintype.card V = 99) :
    ∑ u, ind F u = 15 := by
  have hone : ∑ _u : V, (1 : ℤ) = 99 := by simp [hcard]
  have hsplit : ∑ _u : V, (1 : ℤ)
      = ∑ u, ind P u + ∑ u, ind N u + ∑ u, ind T u + ∑ u, ind F u := by
    simp only [← Finset.sum_add_distrib]
    exact Finset.sum_congr rfl fun u _ => (C.part u).symm
  rw [C.cardP, C.cardN, C.cardT hA] at hsplit
  linarith

/-- Neighbour counts of a vertex of `P`: `(0, 4, 10, 0)`. -/
theorem nb_of_P (hA : IsTarget A) (C : Config A P N T F) {u : V} (hu : u ∈ P) :
    nb A P u = 0 ∧ nb A N u = 4 ∧ nb A T u = 10 ∧ nb A F u = 0 := by
  obtain ⟨a, b, c, d⟩ := C.vals_P hu
  have h1 := C.nbP u
  have h2 := C.nbN u
  have h3 := C.nbT hA u
  have h4 := C.nbF hA u
  refine ⟨by linarith, by linarith, by linarith, by linarith⟩

/-- Neighbour counts of a vertex of `N`: `(4, 0, 10, 0)`. -/
theorem nb_of_N (hA : IsTarget A) (C : Config A P N T F) {u : V} (hu : u ∈ N) :
    nb A P u = 4 ∧ nb A N u = 0 ∧ nb A T u = 10 ∧ nb A F u = 0 := by
  obtain ⟨a, b, c, d⟩ := C.vals_N hu
  have h1 := C.nbP u
  have h2 := C.nbN u
  have h3 := C.nbT hA u
  have h4 := C.nbF hA u
  refine ⟨by linarith, by linarith, by linarith, by linarith⟩

/-- Neighbour counts of a vertex of `T`: `(1, 1, 9, 3)`. -/
theorem nb_of_T (hA : IsTarget A) (C : Config A P N T F) {u : V} (hu : u ∈ T) :
    nb A P u = 1 ∧ nb A N u = 1 ∧ nb A T u = 9 ∧ nb A F u = 3 := by
  obtain ⟨a, b, c, d⟩ := C.vals_T hu
  have h1 := C.nbP u
  have h2 := C.nbN u
  have h3 := C.nbT hA u
  have h4 := C.nbF hA u
  refine ⟨by linarith, by linarith, by linarith, by linarith⟩

/-- Neighbour counts of a vertex of `F`: `(0, 0, 14, 0)`. -/
theorem nb_of_F (hA : IsTarget A) (C : Config A P N T F) {u : V} (hu : u ∈ F) :
    nb A P u = 0 ∧ nb A N u = 0 ∧ nb A T u = 14 ∧ nb A F u = 0 := by
  obtain ⟨a, b, c, d⟩ := C.vals_F hu
  have h1 := C.nbP u
  have h2 := C.nbN u
  have h3 := C.nbT hA u
  have h4 := C.nbF hA u
  refine ⟨by linarith, by linarith, by linarith, by linarith⟩

theorem adj_PP (hA : IsTarget A) (C : Config A P N T F) {u w : V} (hu : u ∈ P) (hw : w ∈ P) :
    A u w = 0 :=
  adj_eq_zero_of_nb_eq_zero hA (C.nb_of_P hA hu).1 hw

theorem adj_NN (hA : IsTarget A) (C : Config A P N T F) {u w : V} (hu : u ∈ N) (hw : w ∈ N) :
    A u w = 0 :=
  adj_eq_zero_of_nb_eq_zero hA (C.nb_of_N hA hu).2.1 hw

theorem adj_PF (hA : IsTarget A) (C : Config A P N T F) {u w : V} (hu : u ∈ P) (hw : w ∈ F) :
    A u w = 0 :=
  adj_eq_zero_of_nb_eq_zero hA (C.nb_of_P hA hu).2.2.2 hw

theorem adj_FP (hA : IsTarget A) (C : Config A P N T F) {u w : V} (hu : u ∈ F) (hw : w ∈ P) :
    A u w = 0 :=
  adj_eq_zero_of_nb_eq_zero hA (C.nb_of_F hA hu).1 hw

theorem adj_FF (hA : IsTarget A) (C : Config A P N T F) {u w : V} (hu : u ∈ F) (hw : w ∈ F) :
    A u w = 0 :=
  adj_eq_zero_of_nb_eq_zero hA (C.nb_of_F hA hu).2.2.2 hw

/-- Every neighbour of a vertex of `F` lies in `T`. -/
theorem F_nbr_mem_T (hA : IsTarget A) (C : Config A P N T F) {f z : V} (hf : f ∈ F)
    (h : A f z = 1) : z ∈ T :=
  mem_of_nb_eq_fourteen hA (C.nb_of_F hA hf).2.2.1 h

/-- (B1) Common neighbours of two distinct vertices of `N` lie in `P`. -/
theorem common_N_mem_P (hA : IsTarget A) (C : Config A P N T F) {u w : V} (hu : u ∈ N)
    (hw : w ∈ N) (huw : u ≠ w) {z : V} (h1 : A u z = 1) (h2 : A z w = 1) : z ∈ P := by
  obtain ⟨G, hG⟩ : ∃ G : V → ℤ, ∀ w, G w = ∑ z, A u z * A z w * (1 - ind P z) :=
    ⟨_, fun _ => rfl⟩
  have hterm : ∀ w z, 0 ≤ A u z * A z w * (1 - ind P z) := fun w z =>
    mul_nonneg (mul_nonneg (entry_nonneg hA u z) (entry_nonneg hA z w)) (one_sub_ind_nonneg P z)
  have hG0 : ∀ w, 0 ≤ G w := fun w => by
    rw [hG]
    exact Finset.sum_nonneg fun z _ => hterm w z
  obtain ⟨a1, _, a3, _⟩ := C.nb_of_N hA hu
  -- `∑_{w ∈ N} G w = 10`
  have hsum : ∑ w, ind N w * G w = 10 := by
    have e1 : ∑ w, ind N w * G w = ∑ z, A u z * (1 - ind P z) * nb A N z := by
      simp only [hG, nb, Finset.mul_sum]
      rw [Finset.sum_comm]
      exact Finset.sum_congr rfl fun z _ => Finset.sum_congr rfl fun w _ => by ring
    have e2 : ∀ z, A u z * (1 - ind P z) * nb A N z = A u z * ind T z := by
      intro z
      rw [C.nbN z]
      rcases vals C.part z with ⟨a, b, c, d⟩ | ⟨a, b, c, d⟩ | ⟨a, b, c, d⟩ | ⟨a, b, c, d⟩ <;>
        rw [a, c] <;> ring
    rw [e1]
    simp only [e2]
    exact a3
  -- `G u = 10`
  have hGu : G u = 10 := by
    rw [hG]
    have e : ∀ z, A u z * A z u * (1 - ind P z) = A u z - A u z * ind P z := fun z => by
      rw [apply_comm hA z u, entry_mul_self hA]
      ring
    simp only [e, Finset.sum_sub_distrib]
    rw [row_sum hA u]
    have e' : ∑ z, A u z * ind P z = 4 := a1
    rw [e']
    norm_num
  have hrest : ∑ w ∈ Finset.univ.erase u, ind N w * G w = 0 := by
    rw [Finset.sum_erase_eq_sub (Finset.mem_univ u), hsum, hGu, ind_of_mem hu]
    norm_num
  have hw0 : ind N w * G w = 0 :=
    (Finset.sum_eq_zero_iff_of_nonneg fun w _ => mul_nonneg (ind_nonneg N w) (hG0 w)).mp hrest w
      (Finset.mem_erase.mpr ⟨Ne.symm huw, Finset.mem_univ w⟩)
  rw [ind_of_mem hw, one_mul, hG] at hw0
  have hz := (Finset.sum_eq_zero_iff_of_nonneg fun z _ => hterm w z).mp hw0 z (Finset.mem_univ z)
  rw [h1, h2] at hz
  by_contra hn
  rw [ind_of_not_mem hn] at hz
  norm_num at hz

/-- (B1) Two distinct vertices of `N` have exactly 2 common neighbours in `P`. -/
theorem cn_P_of_N (hA : IsTarget A) (C : Config A P N T F) {u w : V} (hu : u ∈ N)
    (hw : w ∈ N) (huw : u ≠ w) : cn A P u w = 2 := by
  rw [cn_of_forall hA fun z h1 h2 => C.common_N_mem_P hA hu hw huw h1 h2, ite_eq_right huw,
    C.adj_NN hA hu hw]
  norm_num

/-- (B2) Common neighbours of a vertex of `P` and a vertex of `N` lie in `T`. -/
theorem common_P_N_mem_T (hA : IsTarget A) (C : Config A P N T F) {p b : V} (hp : p ∈ P)
    (hb : b ∈ N) {z : V} (h1 : A p z = 1) (h2 : A z b = 1) : z ∈ T := by
  rcases C.cases z with h | h | h | h
  · have := C.adj_PP hA hp h.1
    omega
  · have := C.adj_NN hA h.2.1 hb
    omega
  · exact h.2.2.1
  · have := C.adj_PF hA hp h.2.2.2
    omega

theorem ne_of_P_N (C : Config A P N T F) {p b : V} (hp : p ∈ P) (hb : b ∈ N) : p ≠ b :=
  ne_of_ind (C.vals_P hp).1 (C.vals_N hb).1

/-- (B2) The number of common neighbours in `T` of `p ∈ P` and `b ∈ N` is the total number
`2 - A p b` of common neighbours. -/
theorem cn_T_of_P_N (hA : IsTarget A) (C : Config A P N T F) {p b : V} (hp : p ∈ P)
    (hb : b ∈ N) : cn A T p b = 2 - A p b := by
  rw [cn_of_forall hA fun z h1 h2 => C.common_P_N_mem_T hA hp hb h1 h2,
    ite_eq_right (C.ne_of_P_N hp hb)]
  ring

/-- All common neighbours of `f ∈ F` and any vertex `w` lie in `T`. -/
theorem cn_T_of_F (hA : IsTarget A) (C : Config A P N T F) {f : V} (hf : f ∈ F) (w : V) :
    cn A T f w = (if f = w then 12 else 0) - A f w + 2 :=
  cn_of_forall hA fun _ h1 _ => C.F_nbr_mem_T hA hf h1

/-- (B6) Two distinct vertices of `F` have exactly 2 common neighbours in `T`. -/
theorem cn_T_of_F_F (hA : IsTarget A) (C : Config A P N T F) {f f' : V} (hf : f ∈ F)
    (hf' : f' ∈ F) (hne : f ≠ f') : cn A T f f' = 2 := by
  rw [C.cn_T_of_F hA hf, ite_eq_right hne, C.adj_FF hA hf hf']
  norm_num

/-- (B6) A vertex `t ∈ T` and a different vertex `t'` do not have the same neighbours in `F`. -/
theorem exists_F_adj_ne (hA : IsTarget A) (C : Config A P N T F) {t t' : V} (ht : t ∈ T)
    (hne : t ≠ t') : ∃ f ∈ F, A t f ≠ A t' f := by
  by_contra hcon
  push Not at hcon
  have h1 : cn A F t t' = nb A F t := by
    unfold cn nb
    refine Finset.sum_congr rfl fun z _ => ?_
    by_cases hz : z ∈ F
    · rw [apply_comm hA z t', ← hcon z hz, entry_mul_self hA]
    · rw [ind_of_not_mem hz, mul_zero, mul_zero]
  have h2 := cn_le hA F t t'
  rw [ite_eq_right hne] at h2
  have h3 := (C.nb_of_T hA ht).2.2.2
  have h4 := entry_nonneg hA t t'
  linarith

end Config

/-! ## The configuration of a norm-14 vector -/

/-- The positive support `{u | x u = 1}`. -/
def Splus (x : V → ℤ) : Finset V := Finset.univ.filter fun u => x u = 1

/-- The negative support `{u | x u = -1}`. -/
def Sminus (x : V → ℤ) : Finset V := Finset.univ.filter fun u => x u = -1

/-- The vertices outside the support with exactly one neighbour in the positive support. -/
def Tset (A : Matrix V V ℤ) (x : V → ℤ) : Finset V :=
  Finset.univ.filter fun u => x u = 0 ∧ ∑ w, A u w * posInd x w = 1

/-- The vertices outside the support without neighbours in the positive support. -/
def Fset (A : Matrix V V ℤ) (x : V → ℤ) : Finset V :=
  Finset.univ.filter fun u => x u = 0 ∧ ∑ w, A u w * posInd x w = 0

variable {x : V → ℤ}

omit [DecidableEq V] in
theorem mem_Splus {u : V} : u ∈ Splus x ↔ x u = 1 := by simp [Splus]

omit [DecidableEq V] in
theorem mem_Sminus {u : V} : u ∈ Sminus x ↔ x u = -1 := by simp [Sminus]

omit [DecidableEq V] in
theorem mem_Tset {u : V} : u ∈ Tset A x ↔ x u = 0 ∧ ∑ w, A u w * posInd x w = 1 := by
  simp [Tset]

omit [DecidableEq V] in
theorem mem_Fset {u : V} : u ∈ Fset A x ↔ x u = 0 ∧ ∑ w, A u w * posInd x w = 0 := by
  simp [Fset]

/-- The sets `Splus x`, `Sminus x`, `Tset A x`, `Fset A x` form a configuration. -/
theorem config (hA : IsTarget A) (hx : A *ᵥ x = (-4 : ℤ) • x) (h14 : x ⬝ᵥ x = 14) :
    Config A (Splus x) (Sminus x) (Tset A x) (Fset A x) := by
  obtain ⟨hcase, hp7, hn7, f1, f2, f3, f4⟩ := equality_facts hA hx h14
  obtain ⟨_, _, _, _, g1, g2, _⟩ := norm_eq_fourteen_structure hA hx h14
  have k1 : ∀ u, x u = 1 → ∑ w, A u w * negInd x w = 4 := g2
  have k2 : ∀ u, x u = -1 → ∑ w, A u w * negInd x w = 0 := fun u hu =>
    Finset.sum_eq_zero fun w _ => by
      by_cases hw : x w = -1
      · rw [g1 u w hu hw, zero_mul]
      · simp [negInd, hw]
  have iP : ∀ u, ind (Splus x) u = posInd x u := fun u => by simp [ind, Splus, posInd]
  have iN : ∀ u, ind (Sminus x) u = negInd x u := fun u => by simp [ind, Sminus, negInd]
  have iT : ∀ u, ind (Tset A x) u
      = if x u = 0 ∧ ∑ w, A u w * posInd x w = 1 then 1 else 0 := fun u => by
    simp [ind, Tset]
  have iF : ∀ u, ind (Fset A x) u
      = if x u = 0 ∧ ∑ w, A u w * posInd x w = 0 then 1 else 0 := fun u => by
    simp [ind, Fset]
  refine ⟨fun u => ?_, ?_, ?_, fun u => ?_, fun u => ?_⟩
  · rw [iP, iN, iT, iF]
    rcases Conway99c.ind_cases (hcase u) with ⟨a, b, c⟩ | ⟨a, b, c⟩ | ⟨a, b, c⟩
    · simp [a, b, c]
    · rcases f4 u a with h | h <;> simp [a, b, c, h]
    · simp [a, b, c]
  · simp only [iP]
    exact hp7
  · simp only [iN]
    exact hn7
  · unfold nb
    simp only [iP]
    rw [iN, iT]
    rcases Conway99c.ind_cases (hcase u) with ⟨a, b, c⟩ | ⟨a, b, c⟩ | ⟨a, b, c⟩
    · simp [a, c, f2 u a]
    · rcases f4 u a with h | h <;> simp [a, c, h]
    · simp [a, c, f1 u a]
  · unfold nb
    simp only [iN]
    rw [iP, iT]
    rcases Conway99c.ind_cases (hcase u) with ⟨a, b, c⟩ | ⟨a, b, c⟩ | ⟨a, b, c⟩
    · simp [a, b, k2 u a]
    · rw [← f3 u a]
      rcases f4 u a with h | h <;> simp [a, b, h]
    · simp [a, b, k1 u a]

/-! ### Cardinalities -/

theorem card_Splus (hA : IsTarget A) (hx : A *ᵥ x = (-4 : ℤ) • x) (h14 : x ⬝ᵥ x = 14) :
    (Splus x).card = 7 :=
  (norm_eq_fourteen_structure hA hx h14).2.1

theorem card_Sminus (hA : IsTarget A) (hx : A *ᵥ x = (-4 : ℤ) • x) (h14 : x ⬝ᵥ x = 14) :
    (Sminus x).card = 7 :=
  (norm_eq_fourteen_structure hA hx h14).2.2.1

theorem card_Tset (hA : IsTarget A) (hx : A *ᵥ x = (-4 : ℤ) • x) (h14 : x ⬝ᵥ x = 14) :
    (Tset A x).card = 70 :=
  card_outside_one hA hx h14

theorem card_Fset (hA : IsTarget A) (hcard : Fintype.card V = 99)
    (hx : A *ᵥ x = (-4 : ℤ) • x) (h14 : x ⬝ᵥ x = 14) : (Fset A x).card = 15 :=
  card_outside_zero hA hcard hx h14

/-! ### (B1) The 2-design property -/

/-- **(B1)** Two distinct vertices of `Sminus x` have exactly 2 common neighbours in `Splus x`,
and all their common neighbours lie in `Splus x`. -/
theorem cn_plus_of_minus (hA : IsTarget A) (hx : A *ᵥ x = (-4 : ℤ) • x) (h14 : x ⬝ᵥ x = 14)
    {u w : V} (hu : u ∈ Sminus x) (hw : w ∈ Sminus x) (huw : u ≠ w) :
    cn A (Splus x) u w = 2 ∧ ∀ z, A u z = 1 → A z w = 1 → z ∈ Splus x :=
  ⟨(config hA hx h14).cn_P_of_N hA hu hw huw,
    fun _ h1 h2 => (config hA hx h14).common_N_mem_P hA hu hw huw h1 h2⟩

/-- **(B1)** Two distinct vertices of `Splus x` have exactly 2 common neighbours in `Sminus x`,
and all their common neighbours lie in `Sminus x`. -/
theorem cn_minus_of_plus (hA : IsTarget A) (hx : A *ᵥ x = (-4 : ℤ) • x) (h14 : x ⬝ᵥ x = 14)
    {u w : V} (hu : u ∈ Splus x) (hw : w ∈ Splus x) (huw : u ≠ w) :
    cn A (Sminus x) u w = 2 ∧ ∀ z, A u z = 1 → A z w = 1 → z ∈ Sminus x :=
  ⟨(config hA hx h14).swap.cn_P_of_N hA hu hw huw,
    fun _ h1 h2 => (config hA hx h14).swap.common_N_mem_P hA hu hw huw h1 h2⟩

/-! ### (B2) Common neighbours of a positive and a negative vertex -/

/-- **(B2)** For `p ∈ Splus x` and `B ∈ Sminus x`, all common neighbours lie in `Tset A x`;
their number is `2 - A p B`, i.e. `1` if `p` and `B` are adjacent and `2` otherwise. -/
theorem cn_T_of_plus_minus (hA : IsTarget A) (hx : A *ᵥ x = (-4 : ℤ) • x) (h14 : x ⬝ᵥ x = 14)
    {p B : V} (hp : p ∈ Splus x) (hB : B ∈ Sminus x) :
    cn A (Tset A x) p B = 2 - A p B ∧ ∀ z, A p z = 1 → A z B = 1 → z ∈ Tset A x :=
  ⟨(config hA hx h14).cn_T_of_P_N hA hp hB,
    fun _ h1 h2 => (config hA hx h14).common_P_N_mem_T hA hp hB h1 h2⟩

/-! ### (B3)–(B5) The equitable partition -/

/-- Every vertex lies in exactly one of `Splus x`, `Sminus x`, `Tset A x`, `Fset A x`. -/
theorem partition (hA : IsTarget A) (hx : A *ᵥ x = (-4 : ℤ) • x) (h14 : x ⬝ᵥ x = 14) (u : V) :
    (u ∈ Splus x ∧ u ∉ Sminus x ∧ u ∉ Tset A x ∧ u ∉ Fset A x) ∨
    (u ∉ Splus x ∧ u ∈ Sminus x ∧ u ∉ Tset A x ∧ u ∉ Fset A x) ∨
    (u ∉ Splus x ∧ u ∉ Sminus x ∧ u ∈ Tset A x ∧ u ∉ Fset A x) ∨
    (u ∉ Splus x ∧ u ∉ Sminus x ∧ u ∉ Tset A x ∧ u ∈ Fset A x) :=
  (config hA hx h14).cases u

/-- **(B3)** Every vertex of `Tset A x` has exactly 1 neighbour in `Splus x`, 1 in `Sminus x`,
9 in `Tset A x` and 3 in `Fset A x`. -/
theorem nb_of_T (hA : IsTarget A) (hx : A *ᵥ x = (-4 : ℤ) • x) (h14 : x ⬝ᵥ x = 14)
    {w : V} (hw : w ∈ Tset A x) :
    nb A (Splus x) w = 1 ∧ nb A (Sminus x) w = 1 ∧ nb A (Tset A x) w = 9 ∧
      nb A (Fset A x) w = 3 :=
  (config hA hx h14).nb_of_T hA hw

/-- **(B4)** Every vertex of `Fset A x` has no neighbour in `Splus x`, `Sminus x`, `Fset A x`
and 14 neighbours in `Tset A x`. -/
theorem nb_of_F (hA : IsTarget A) (hx : A *ᵥ x = (-4 : ℤ) • x) (h14 : x ⬝ᵥ x = 14)
    {f : V} (hf : f ∈ Fset A x) :
    nb A (Splus x) f = 0 ∧ nb A (Sminus x) f = 0 ∧ nb A (Tset A x) f = 14 ∧
      nb A (Fset A x) f = 0 :=
  (config hA hx h14).nb_of_F hA hf

/-- **(B4)** Every neighbour of a vertex of `Fset A x` lies in `Tset A x`. -/
theorem F_nbr_mem_T (hA : IsTarget A) (hx : A *ᵥ x = (-4 : ℤ) • x) (h14 : x ⬝ᵥ x = 14)
    {f z : V} (hf : f ∈ Fset A x) (h : A f z = 1) : z ∈ Tset A x :=
  (config hA hx h14).F_nbr_mem_T hA hf h

/-- **(B4)** `Fset A x` is an independent set. -/
theorem F_independent (hA : IsTarget A) (hx : A *ᵥ x = (-4 : ℤ) • x) (h14 : x ⬝ᵥ x = 14)
    {f f' : V} (hf : f ∈ Fset A x) (hf' : f' ∈ Fset A x) : A f f' = 0 :=
  (config hA hx h14).adj_FF hA hf hf'

/-- **(B5)** The partition `(Splus x, Sminus x, Tset A x, Fset A x)` is equitable with quotient
matrix `[[0,4,10,0],[4,0,10,0],[1,1,9,3],[0,0,14,0]]`: the numbers of neighbours of a vertex of
the `i`-th part in the four parts are the entries of the `i`-th row. -/
theorem equitable_partition (hA : IsTarget A) (hx : A *ᵥ x = (-4 : ℤ) • x)
    (h14 : x ⬝ᵥ x = 14) (u : V) :
    (u ∈ Splus x → nb A (Splus x) u = 0 ∧ nb A (Sminus x) u = 4 ∧ nb A (Tset A x) u = 10 ∧
      nb A (Fset A x) u = 0) ∧
    (u ∈ Sminus x → nb A (Splus x) u = 4 ∧ nb A (Sminus x) u = 0 ∧ nb A (Tset A x) u = 10 ∧
      nb A (Fset A x) u = 0) ∧
    (u ∈ Tset A x → nb A (Splus x) u = 1 ∧ nb A (Sminus x) u = 1 ∧ nb A (Tset A x) u = 9 ∧
      nb A (Fset A x) u = 3) ∧
    (u ∈ Fset A x → nb A (Splus x) u = 0 ∧ nb A (Sminus x) u = 0 ∧ nb A (Tset A x) u = 14 ∧
      nb A (Fset A x) u = 0) :=
  ⟨fun h => (config hA hx h14).nb_of_P hA h, fun h => (config hA hx h14).nb_of_N hA h,
    fun h => (config hA hx h14).nb_of_T hA h, fun h => (config hA hx h14).nb_of_F hA h⟩

/-- **(B5)**, cardinality form: `nbrIn A s u = s.filter fun w => A u w = 1` is the set of
neighbours of `u` in `s`. -/
theorem equitable_partition_card (hA : IsTarget A) (hx : A *ᵥ x = (-4 : ℤ) • x)
    (h14 : x ⬝ᵥ x = 14) (u : V) :
    (u ∈ Splus x → (nbrIn A (Splus x) u).card = 0 ∧ (nbrIn A (Sminus x) u).card = 4 ∧
      (nbrIn A (Tset A x) u).card = 10 ∧ (nbrIn A (Fset A x) u).card = 0) ∧
    (u ∈ Sminus x → (nbrIn A (Splus x) u).card = 4 ∧ (nbrIn A (Sminus x) u).card = 0 ∧
      (nbrIn A (Tset A x) u).card = 10 ∧ (nbrIn A (Fset A x) u).card = 0) ∧
    (u ∈ Tset A x → (nbrIn A (Splus x) u).card = 1 ∧ (nbrIn A (Sminus x) u).card = 1 ∧
      (nbrIn A (Tset A x) u).card = 9 ∧ (nbrIn A (Fset A x) u).card = 3) ∧
    (u ∈ Fset A x → (nbrIn A (Splus x) u).card = 0 ∧ (nbrIn A (Sminus x) u).card = 0 ∧
      (nbrIn A (Tset A x) u).card = 14 ∧ (nbrIn A (Fset A x) u).card = 0) := by
  obtain ⟨h1, h2, h3, h4⟩ := equitable_partition hA hx h14 u
  have e1 := nb_eq_card hA (Splus x) u
  have e2 := nb_eq_card hA (Sminus x) u
  have e3 := nb_eq_card hA (Tset A x) u
  have e4 := nb_eq_card hA (Fset A x) u
  refine ⟨fun h => ?_, fun h => ?_, fun h => ?_, fun h => ?_⟩
  · obtain ⟨a, b, c, d⟩ := h1 h
    refine ⟨by omega, by omega, by omega, by omega⟩
  · obtain ⟨a, b, c, d⟩ := h2 h
    refine ⟨by omega, by omega, by omega, by omega⟩
  · obtain ⟨a, b, c, d⟩ := h3 h
    refine ⟨by omega, by omega, by omega, by omega⟩
  · obtain ⟨a, b, c, d⟩ := h4 h
    refine ⟨by omega, by omega, by omega, by omega⟩

/-! ### (B6) The 2-(15,3,2) design on `Fset A x` -/

/-- **(B6)** A vertex `t ∈ Tset A x` and a vertex `t' ≠ t` (in particular another vertex of
`Tset A x`) do not have the same neighbours in `Fset A x`. -/
theorem T_F_nbrs_ne (hA : IsTarget A) (hx : A *ᵥ x = (-4 : ℤ) • x) (h14 : x ⬝ᵥ x = 14)
    {t t' : V} (ht : t ∈ Tset A x) (hne : t ≠ t') : ∃ f ∈ Fset A x, A t f ≠ A t' f :=
  (config hA hx h14).exists_F_adj_ne hA ht hne

/-- **(B6)** Two distinct vertices have at most 2 common neighbours in `Fset A x` (whereas a
vertex of `Tset A x` has 3 neighbours in `Fset A x`). -/
theorem cn_F_le_two (hA : IsTarget A) {t t' : V} (hne : t ≠ t') : cn A (Fset A x) t t' ≤ 2 := by
  have h := cn_le hA (Fset A x) t t'
  rw [ite_eq_right hne] at h
  have := entry_nonneg hA t t'
  linarith

/-- **(B6)** Two distinct vertices of `Fset A x` have exactly 2 common neighbours in
`Tset A x`, and all their common neighbours lie in `Tset A x`. -/
theorem cn_T_of_F_F (hA : IsTarget A) (hx : A *ᵥ x = (-4 : ℤ) • x) (h14 : x ⬝ᵥ x = 14)
    {f f' : V} (hf : f ∈ Fset A x) (hf' : f' ∈ Fset A x) (hne : f ≠ f') :
    cn A (Tset A x) f f' = 2 ∧ ∀ z, A f z = 1 → A z f' = 1 → z ∈ Tset A x :=
  ⟨(config hA hx h14).cn_T_of_F_F hA hf hf' hne,
    fun _ h1 _ => (config hA hx h14).F_nbr_mem_T hA hf h1⟩

end Conway99d

#print axioms Conway99d.config
#print axioms Conway99d.cn_plus_of_minus
#print axioms Conway99d.cn_minus_of_plus
#print axioms Conway99d.cn_T_of_plus_minus
#print axioms Conway99d.partition
#print axioms Conway99d.nb_of_T
#print axioms Conway99d.nb_of_F
#print axioms Conway99d.F_nbr_mem_T
#print axioms Conway99d.F_independent
#print axioms Conway99d.equitable_partition
#print axioms Conway99d.equitable_partition_card
#print axioms Conway99d.T_F_nbrs_ne
#print axioms Conway99d.cn_F_le_two
#print axioms Conway99d.cn_T_of_F_F
#print axioms Conway99d.card_Tset
#print axioms Conway99d.card_Fset
#print axioms Conway99d.card_Splus
#print axioms Conway99d.card_Sminus
#print axioms Conway99d.nb_eq_card
#print axioms Conway99d.cn_eq_card
