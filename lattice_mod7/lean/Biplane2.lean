import Mathlib
import ShortVector
import ShortVector2
import Outside
import Biplane

/-!
# The equality configuration of a norm-14 vector: rows and columns

Continuation of `Biplane.lean` (same namespace `Conway99d`, same notation: `ind`, `nb`, `cn`,
`nbrIn`, `Splus x`, `Sminus x`, `Tset A x`, `Fset A x`, `Config`).

For `p ∈ Splus x` the *row* of `p` is `nbrIn A (Tset A x) p`, the set of the 10 neighbours of `p`
in `Tset A x`; for `B ∈ Sminus x` the *column* of `B` is `nbrIn A (Tset A x) B`.  Every vertex
`w ∈ Tset A x` lies in exactly one row (that of its unique neighbour `p` in `Splus x`) and in
exactly one column (that of its unique neighbour `B` in `Sminus x`).

Main results (for `hA : IsTarget A`, `hx : A *ᵥ x = (-4 : ℤ) • x`, `h14 : x ⬝ᵥ x = 14`):

* (C1) `nb_row`, `nb_col` (uniform formula `2 - A w q - A B q`), `nb_row_cases`, `nb_col_cases`.
* (C2) `nb_line_of_F`: a vertex of `Fset A x` has exactly 2 neighbours in each row and column.
* (C3) `card_edges_T_T`, `card_edges_T_F`: 630 ordered adjacent pairs inside `Tset A x`
  (315 edges) and 210 edges between `Tset A x` and `Fset A x`.
* (C4) `line_cn_F_le_one`, `line_F_degree`, `line_F_degree_sum`, `card_line`: in a row (or
  column), "having a common neighbour in `Fset A x`" is a graph of degree 3 (15 edges).
* (C5) `card_edges_line`: a row (or column) contains 6 ordered adjacent pairs (3 edges).
-/

open Matrix Finset

namespace Conway99d

open Conway99c

variable {V : Type*} [Fintype V] [DecidableEq V] {A : Matrix V V ℤ}

/-! ## General lemmas -/

/-- If no vertex of `s` is adjacent to `w`, then `u` and `w` have no common neighbour in `s`. -/
theorem cn_eq_zero_of_right {s : Finset V} {u w : V} (h : ∀ z ∈ s, A z w = 0) :
    cn A s u w = 0 := by
  unfold cn
  refine Finset.sum_eq_zero fun z _ => ?_
  by_cases hz : z ∈ s
  · rw [h z hz, mul_zero, zero_mul]
  · rw [ind_of_not_mem hz, mul_zero]

/-- If `b` is the unique neighbour of `w` in `s`, then the number of common neighbours of `w` and
`q` in `s` is `A b q`. -/
theorem cn_of_nb_eq_one (hA : IsTarget A) {s : Finset V} {w b : V} (h : nb A s w = 1)
    (hb : b ∈ s) (hwb : A w b = 1) (q : V) : cn A s w q = A b q := by
  unfold cn
  have e : ∀ z, A w z * A z q * ind s z = if z = b then A z q else 0 := by
    intro z
    have e' := adj_mul_ind_of_nb_eq_one hA h hb hwb z
    have e'' : A w z * A z q * ind s z = (A w z * ind s z) * A z q := by ring
    rw [e'', e']
    split_ifs <;> ring
  simp only [e, Finset.sum_ite_eq', Finset.mem_univ, ite_true]

/-- `u` and `w` have a common neighbour in `s` iff `cn A s u w` is positive. -/
theorem cn_pos_iff (hA : IsTarget A) (s : Finset V) (u w : V) :
    0 < cn A s u w ↔ ∃ z ∈ s, A u z = 1 ∧ A z w = 1 := by
  constructor
  · intro h
    by_contra hcon
    push Not at hcon
    have h0 : cn A s u w = 0 := by
      unfold cn
      refine Finset.sum_eq_zero fun z _ => ?_
      by_cases hz : z ∈ s
      · rcases hA.entries u z with h1 | h1
        · rw [h1]; ring
        · rcases hA.entries z w with h2 | h2
          · rw [h2]; ring
          · exact absurd h2 (hcon z hz h1)
      · rw [ind_of_not_mem hz, mul_zero]
    omega
  · rintro ⟨z, hz, h1, h2⟩
    have e : A u z * A z w * ind s z = 1 := by
      rw [h1, h2, ind_of_mem hz]
      norm_num
    have hle : A u z * A z w * ind s z ≤ cn A s u w :=
      Finset.single_le_sum (f := fun z => A u z * A z w * ind s z)
        (fun z _ => mul_nonneg (mul_nonneg (entry_nonneg hA u z) (entry_nonneg hA z w))
          (ind_nonneg s z)) (Finset.mem_univ z)
    omega

/-- Two distinct vertices with a common neighbour `p ∉ s` have at most one common neighbour in
`s`. -/
theorem cn_le_one_of_common (hA : IsTarget A) {s : Finset V} {p t t' : V} (hp : p ∉ s)
    (ht : A t p = 1) (ht' : A p t' = 1) (hne : t ≠ t') : cn A s t t' ≤ 1 := by
  have h1 : cn A s t t' + ∑ z, A t z * A z t' * (1 - ind s z)
      = (if t = t' then 12 else 0) - A t t' + 2 := by
    rw [← sq_apply hA t t']
    unfold cn
    rw [← Finset.sum_add_distrib]
    exact Finset.sum_congr rfl fun z _ => by ring
  have e : A t p * A p t' * (1 - ind s p) = 1 := by
    rw [ht, ht', ind_of_not_mem hp]
    norm_num
  have h2 : A t p * A p t' * (1 - ind s p) ≤ ∑ z, A t z * A z t' * (1 - ind s z) :=
    Finset.single_le_sum (f := fun z => A t z * A z t' * (1 - ind s z))
      (fun z _ => mul_nonneg (mul_nonneg (entry_nonneg hA t z) (entry_nonneg hA z t'))
        (one_sub_ind_nonneg s z)) (Finset.mem_univ p)
  rw [ite_eq_right hne] at h1
  have := entry_nonneg hA t t'
  linarith

/-- The number of ordered pairs `(u, w) ∈ s × t` of adjacent vertices. -/
theorem card_edges (hA : IsTarget A) (s t : Finset V) :
    (((s ×ˢ t).filter fun e : V × V => A e.1 e.2 = 1).card : ℤ) = ∑ u, ind s u * nb A t u := by
  rw [sum_ind_mul, Finset.card_filter, Finset.sum_product]
  push_cast
  refine Finset.sum_congr rfl fun u _ => ?_
  rw [nb_eq_card hA]
  unfold nbrIn
  rw [Finset.card_filter]
  push_cast
  rfl

/-! ## Abstract configurations -/

namespace Config

variable {P N T F : Finset V}

/-- The common neighbours of two vertices are distributed over the four parts. -/
theorem cn_part (hA : IsTarget A) (C : Config A P N T F) (u w : V) :
    cn A P u w + cn A N u w + cn A T u w + cn A F u w
      = (if u = w then 12 else 0) - A u w + 2 := by
  rw [← sq_apply hA u w]
  unfold cn
  rw [← Finset.sum_add_distrib, ← Finset.sum_add_distrib, ← Finset.sum_add_distrib]
  refine Finset.sum_congr rfl fun z _ => ?_
  rw [← mul_add, ← mul_add, ← mul_add, C.part z, mul_one]

/-- For `w ∈ T` and `q ∈ P`, the common neighbours of `w` and `q` lie in `N ∪ T`. -/
theorem cn_T_of_T_P (hA : IsTarget A) (C : Config A P N T F) {w q : V} (hw : w ∈ T)
    (hq : q ∈ P) : cn A T w q = 2 - A w q - cn A N w q := by
  have h := C.cn_part hA w q
  have hne : w ≠ q := ne_of_ind (C.vals_T hw).2.2.1 (C.vals_P hq).2.2.1
  rw [ite_eq_right hne, cn_eq_zero_of_right (s := P) (u := w) (fun z hz => C.adj_PP hA hz hq),
    cn_eq_zero_of_right (s := F) (u := w) (fun z hz => C.adj_FP hA hz hq)] at h
  linarith

/-- The neighbour in `P` of a vertex of `T` is unique. -/
theorem adj_T_P_unique (hA : IsTarget A) (C : Config A P N T F) {w p q : V} (hw : w ∈ T)
    (hp : p ∈ P) (hwp : A w p = 1) (hq : q ∈ P) (hqp : q ≠ p) : A w q = 0 := by
  have h := adj_mul_ind_of_nb_eq_one hA (C.nb_of_T hA hw).1 hp hwp q
  rw [ind_of_mem hq, mul_one, ite_eq_right hqp] at h
  exact h

/-- (C1) Let `w ∈ T` have the neighbour `b ∈ N`.  For `q ∈ P`, the number of neighbours of `w`
in the row `nbrIn A T q` is `2 - A w q - A b q`. -/
theorem row_count (hA : IsTarget A) (C : Config A P N T F) {w b q : V} (hw : w ∈ T)
    (hb : b ∈ N) (hwb : A w b = 1) (hq : q ∈ P) :
    nb A (nbrIn A T q) w = 2 - A w q - A b q := by
  rw [nb_nbrIn hA, C.cn_T_of_T_P hA hw hq, cn_of_nb_eq_one hA (C.nb_of_T hA hw).2.1 hb hwb]

/-- (C1) in cases. -/
theorem row_count_cases (hA : IsTarget A) (C : Config A P N T F) {w p b : V} (hw : w ∈ T)
    (hp : p ∈ P) (hwp : A w p = 1) (hb : b ∈ N) (hwb : A w b = 1) :
    (∀ q ∈ P, q ≠ p → A q b = 0 → nb A (nbrIn A T q) w = 2) ∧
    (∀ q ∈ P, q ≠ p → A q b = 1 → nb A (nbrIn A T q) w = 1) ∧
    (A p b = 1 → nb A (nbrIn A T p) w = 0) ∧
    (A p b = 0 → nb A (nbrIn A T p) w = 1) := by
  refine ⟨fun q hq hqp h => ?_, fun q hq hqp h => ?_, fun h => ?_, fun h => ?_⟩
  · rw [C.row_count hA hw hb hwb hq, C.adj_T_P_unique hA hw hp hwp hq hqp, apply_comm hA b q, h]
    norm_num
  · rw [C.row_count hA hw hb hwb hq, C.adj_T_P_unique hA hw hp hwp hq hqp, apply_comm hA b q, h]
    norm_num
  · rw [C.row_count hA hw hb hwb hp, hwp, apply_comm hA b p, h]
    norm_num
  · rw [C.row_count hA hw hb hwb hp, hwp, apply_comm hA b p, h]
    norm_num

/-- (C2) A vertex of `F` has exactly 2 neighbours in each row. -/
theorem row_count_of_F (hA : IsTarget A) (C : Config A P N T F) {f q : V} (hf : f ∈ F)
    (hq : q ∈ P) : nb A (nbrIn A T q) f = 2 := by
  rw [nb_nbrIn hA, C.cn_T_of_F hA hf,
    ite_eq_right (ne_of_ind (C.vals_F hf).2.2.2 (C.vals_P hq).2.2.2), C.adj_FP hA hf hq]
  norm_num

/-- A row has 10 elements. -/
theorem card_row (hA : IsTarget A) (C : Config A P N T F) {p : V} (hp : p ∈ P) :
    (nbrIn A T p).card = 10 := by
  have h1 := nb_eq_card hA T p
  have h2 := (C.nb_of_P hA hp).2.2.1
  omega

/-- (C3) Ordered count of adjacent pairs inside `T`. -/
theorem sum_T_nb_T (hA : IsTarget A) (C : Config A P N T F) :
    ∑ u, ind T u * nb A T u = 630 := by
  have e : ∀ u, ind T u * nb A T u = 9 * ind T u := by
    intro u
    by_cases hu : u ∈ T
    · rw [(C.nb_of_T hA hu).2.2.1, ind_of_mem hu]
      norm_num
    · rw [ind_of_not_mem hu]
      ring
  simp only [e]
  rw [← Finset.mul_sum, C.cardT hA]
  norm_num

/-- (C3) Count of adjacent pairs in `T × F`. -/
theorem sum_T_nb_F (hA : IsTarget A) (C : Config A P N T F) :
    ∑ u, ind T u * nb A F u = 210 := by
  have e : ∀ u, ind T u * nb A F u = 3 * ind T u := by
    intro u
    by_cases hu : u ∈ T
    · rw [(C.nb_of_T hA hu).2.2.2, ind_of_mem hu]
      norm_num
    · rw [ind_of_not_mem hu]
      ring
  simp only [e]
  rw [← Finset.mul_sum, C.cardT hA]
  norm_num

/-- (C4) Two distinct vertices of a row have at most one common neighbour in `F`. -/
theorem row_cn_F_le_one (hA : IsTarget A) (C : Config A P N T F) {p t t' : V} (hp : p ∈ P)
    (ht : t ∈ nbrIn A T p) (ht' : t' ∈ nbrIn A T p) (hne : t ≠ t') : cn A F t t' ≤ 1 := by
  have h1 : A t p = 1 := by
    rw [apply_comm hA t p]
    exact (mem_nbrIn.mp ht).2
  exact cn_le_one_of_common hA (not_mem_of_ind_eq_zero (C.vals_P hp).2.2.2) h1
    (mem_nbrIn.mp ht').2 hne

/-- (C4) For `t` in the row of `p`, the total number of common `F`-neighbours of `t` with the
other vertices of the row is 3. -/
theorem sum_row_cn_F (hA : IsTarget A) (C : Config A P N T F) {p t : V} (hp : p ∈ P)
    (ht : t ∈ nbrIn A T p) : ∑ t' ∈ (nbrIn A T p).erase t, cn A F t t' = 3 := by
  rw [Finset.sum_erase_eq_sub ht, ← sum_ind_mul]
  have e1 : ∑ t', ind (nbrIn A T p) t' * cn A F t t'
      = ∑ z, A t z * ind F z * nb A (nbrIn A T p) z := by
    unfold cn nb
    simp only [Finset.mul_sum]
    rw [Finset.sum_comm]
    exact Finset.sum_congr rfl fun z _ => Finset.sum_congr rfl fun t' _ => by ring
  have e2 : ∀ z, A t z * ind F z * nb A (nbrIn A T p) z = 2 * (A t z * ind F z) := by
    intro z
    by_cases hz : z ∈ F
    · rw [C.row_count_of_F hA hz hp]
      ring
    · rw [ind_of_not_mem hz]
      ring
  have e3 : cn A F t t = nb A F t := by
    unfold cn nb
    exact Finset.sum_congr rfl fun z _ => by rw [apply_comm hA z t, entry_mul_self hA]
  have hT : t ∈ T := (mem_nbrIn.mp ht).1
  have e4 : ∑ z, A t z * ind F z = nb A F t := rfl
  rw [e1]
  simp only [e2]
  rw [← Finset.mul_sum, e3, e4, (C.nb_of_T hA hT).2.2.2]
  norm_num

/-- (C4) In the row of `p`, every vertex `t` has exactly 3 other vertices of the row with which
it has a common neighbour in `F`. -/
theorem card_row_F_adj (hA : IsTarget A) (C : Config A P N T F) {p t : V} (hp : p ∈ P)
    (ht : t ∈ nbrIn A T p) :
    (((nbrIn A T p).erase t).filter fun t' => ∃ f ∈ F, A t f = 1 ∧ A f t' = 1).card = 3 := by
  have hsum := C.sum_row_cn_F hA hp ht
  have hkey : ∀ t' ∈ (nbrIn A T p).erase t,
      cn A F t t' = if (∃ f ∈ F, A t f = 1 ∧ A f t' = 1) then 1 else 0 := by
    intro t' ht'
    obtain ⟨hne, hmem⟩ := Finset.mem_erase.mp ht'
    have hle := C.row_cn_F_le_one hA hp ht hmem (Ne.symm hne)
    have h0 := cn_nonneg hA F t t'
    have hiff := cn_pos_iff hA F t t'
    split_ifs with hex
    · have := hiff.mpr hex
      omega
    · have : ¬ 0 < cn A F t t' := fun h => hex (hiff.mp h)
      omega
  rw [Finset.sum_congr rfl hkey] at hsum
  rw [Finset.card_filter]
  exact_mod_cast hsum

/-- (C5) Ordered count of adjacent pairs inside a row. -/
theorem sum_row_nb_row (hA : IsTarget A) (C : Config A P N T F) {p : V} (hp : p ∈ P) :
    ∑ w, ind (nbrIn A T p) w * nb A (nbrIn A T p) w = 6 := by
  obtain ⟨_, a2, a3, _⟩ := C.nb_of_P hA hp
  have e1 : ∀ w, ind (nbrIn A T p) w * nb A (nbrIn A T p) w
      = A p w * ind T w - A p w * ind T w * cn A N w p := by
    intro w
    rw [ind_nbrIn hA, nb_nbrIn hA]
    by_cases hw : w ∈ T
    · rcases hA.entries p w with h | h
      · rw [h]
        ring
      · rw [C.cn_T_of_T_P hA hw hp, apply_comm hA w p, h]
        ring
    · rw [ind_of_not_mem hw]
      ring
  have e2 : ∑ w, A p w * ind T w * cn A N w p = ∑ b, ind N b * A b p * cn A T p b := by
    unfold cn
    simp only [Finset.mul_sum]
    rw [Finset.sum_comm]
    exact Finset.sum_congr rfl fun b _ => Finset.sum_congr rfl fun w _ => by ring
  have e3 : ∀ b, ind N b * A b p * cn A T p b = A p b * ind N b := by
    intro b
    by_cases hb : b ∈ N
    · rw [C.cn_T_of_P_N hA hp hb, apply_comm hA b p]
      rcases hA.entries p b with h | h <;> rw [h] <;> ring
    · rw [ind_of_not_mem hb]
      ring
  have h1 : ∑ w, A p w * ind T w = 10 := a3
  have h2 : ∑ b, A p b * ind N b = 4 := a2
  simp only [e1, Finset.sum_sub_distrib]
  rw [e2]
  simp only [e3]
  rw [h1, h2]
  norm_num

end Config

/-! ## Rows and columns of the configuration of a norm-14 vector -/

variable {x : V → ℤ}

/-- Every vertex of `Tset A x` has a neighbour in `Splus x` (so it lies in a row). -/
theorem exists_plus_nbr (hA : IsTarget A) (hx : A *ᵥ x = (-4 : ℤ) • x) (h14 : x ⬝ᵥ x = 14)
    {w : V} (hw : w ∈ Tset A x) : ∃ p ∈ Splus x, A w p = 1 :=
  exists_of_nb_pos hA (by rw [(nb_of_T hA hx h14 hw).1]; norm_num)

/-- Every vertex of `Tset A x` has a neighbour in `Sminus x` (so it lies in a column). -/
theorem exists_minus_nbr (hA : IsTarget A) (hx : A *ᵥ x = (-4 : ℤ) • x) (h14 : x ⬝ᵥ x = 14)
    {w : V} (hw : w ∈ Tset A x) : ∃ B ∈ Sminus x, A w B = 1 :=
  exists_of_nb_pos hA (by rw [(nb_of_T hA hx h14 hw).2.1]; norm_num)

/-- The neighbour in `Splus x` of a vertex of `Tset A x` is unique. -/
theorem plus_nbr_unique (hA : IsTarget A) (hx : A *ᵥ x = (-4 : ℤ) • x) (h14 : x ⬝ᵥ x = 14)
    {w p q : V} (hw : w ∈ Tset A x) (hp : p ∈ Splus x) (hwp : A w p = 1) (hq : q ∈ Splus x)
    (hqp : q ≠ p) : A w q = 0 :=
  (config hA hx h14).adj_T_P_unique hA hw hp hwp hq hqp

/-- The neighbour in `Sminus x` of a vertex of `Tset A x` is unique. -/
theorem minus_nbr_unique (hA : IsTarget A) (hx : A *ᵥ x = (-4 : ℤ) • x) (h14 : x ⬝ᵥ x = 14)
    {w B C : V} (hw : w ∈ Tset A x) (hB : B ∈ Sminus x) (hwB : A w B = 1) (hC : C ∈ Sminus x)
    (hCB : C ≠ B) : A w C = 0 :=
  (config hA hx h14).swap.adj_T_P_unique hA hw hB hwB hC hCB

/-! ### (C1) Neighbours of a vertex of `Tset A x` in the rows and columns -/

/-- **(C1)**, uniform formula for rows.  Let `w ∈ Tset A x` have the neighbour `B ∈ Sminus x`.
For `q ∈ Splus x`, the number of neighbours of `w` in the row `nbrIn A (Tset A x) q` of `q` is
`2 - A w q - A B q`. -/
theorem nb_row (hA : IsTarget A) (hx : A *ᵥ x = (-4 : ℤ) • x) (h14 : x ⬝ᵥ x = 14)
    {w B q : V} (hw : w ∈ Tset A x) (hB : B ∈ Sminus x) (hwB : A w B = 1) (hq : q ∈ Splus x) :
    nb A (nbrIn A (Tset A x) q) w = 2 - A w q - A B q :=
  (config hA hx h14).row_count hA hw hB hwB hq

/-- **(C1)**, uniform formula for columns.  Let `w ∈ Tset A x` have the neighbour `p ∈ Splus x`.
For `C ∈ Sminus x`, the number of neighbours of `w` in the column `nbrIn A (Tset A x) C` of `C`
is `2 - A w C - A p C`. -/
theorem nb_col (hA : IsTarget A) (hx : A *ᵥ x = (-4 : ℤ) • x) (h14 : x ⬝ᵥ x = 14)
    {w p C : V} (hw : w ∈ Tset A x) (hp : p ∈ Splus x) (hwp : A w p = 1) (hC : C ∈ Sminus x) :
    nb A (nbrIn A (Tset A x) C) w = 2 - A w C - A p C :=
  (config hA hx h14).swap.row_count hA hw hp hwp hC

/-- **(C1)** for rows.  Let `w ∈ Tset A x` have the neighbours `p ∈ Splus x` and `B ∈ Sminus x`.
For `q ∈ Splus x`, `q ≠ p`, the vertex `w` has exactly 2 neighbours in the row of `q` if `q` is
not adjacent to `B`, and exactly 1 if `q` is adjacent to `B`.  In its own row (that of `p`), `w`
has no neighbour if `p` is adjacent to `B` and exactly 1 neighbour otherwise. -/
theorem nb_row_cases (hA : IsTarget A) (hx : A *ᵥ x = (-4 : ℤ) • x) (h14 : x ⬝ᵥ x = 14)
    {w p B : V} (hw : w ∈ Tset A x) (hp : p ∈ Splus x) (hwp : A w p = 1) (hB : B ∈ Sminus x)
    (hwB : A w B = 1) :
    (∀ q ∈ Splus x, q ≠ p → A q B = 0 → nb A (nbrIn A (Tset A x) q) w = 2) ∧
    (∀ q ∈ Splus x, q ≠ p → A q B = 1 → nb A (nbrIn A (Tset A x) q) w = 1) ∧
    (A p B = 1 → nb A (nbrIn A (Tset A x) p) w = 0) ∧
    (A p B = 0 → nb A (nbrIn A (Tset A x) p) w = 1) :=
  (config hA hx h14).row_count_cases hA hw hp hwp hB hwB

/-- **(C1)** for columns.  Let `w ∈ Tset A x` have the neighbours `p ∈ Splus x` and
`B ∈ Sminus x`.  For `C ∈ Sminus x`, `C ≠ B`, the vertex `w` has exactly 2 neighbours in the
column of `C` if `C` is not adjacent to `p`, and exactly 1 if `C` is adjacent to `p`.  In its own
column (that of `B`), `w` has no neighbour if `B` is adjacent to `p` and exactly 1 neighbour
otherwise. -/
theorem nb_col_cases (hA : IsTarget A) (hx : A *ᵥ x = (-4 : ℤ) • x) (h14 : x ⬝ᵥ x = 14)
    {w p B : V} (hw : w ∈ Tset A x) (hp : p ∈ Splus x) (hwp : A w p = 1) (hB : B ∈ Sminus x)
    (hwB : A w B = 1) :
    (∀ C ∈ Sminus x, C ≠ B → A C p = 0 → nb A (nbrIn A (Tset A x) C) w = 2) ∧
    (∀ C ∈ Sminus x, C ≠ B → A C p = 1 → nb A (nbrIn A (Tset A x) C) w = 1) ∧
    (A B p = 1 → nb A (nbrIn A (Tset A x) B) w = 0) ∧
    (A B p = 0 → nb A (nbrIn A (Tset A x) B) w = 1) :=
  (config hA hx h14).swap.row_count_cases hA hw hB hwB hp hwp

/-! ### (C2) Neighbours of a vertex of `Fset A x` in the rows and columns -/

/-- **(C2)** Every vertex of `Fset A x` has exactly 2 neighbours in each row
(`q ∈ Splus x`) and in each column (`q ∈ Sminus x`). -/
theorem nb_line_of_F (hA : IsTarget A) (hx : A *ᵥ x = (-4 : ℤ) • x) (h14 : x ⬝ᵥ x = 14)
    {f q : V} (hf : f ∈ Fset A x) (hq : q ∈ Splus x ∨ q ∈ Sminus x) :
    nb A (nbrIn A (Tset A x) q) f = 2 := by
  rcases hq with h | h
  · exact (config hA hx h14).row_count_of_F hA hf h
  · exact (config hA hx h14).swap.row_count_of_F hA hf h

/-- **(C2)**, cardinality form. -/
theorem card_line_of_F (hA : IsTarget A) (hx : A *ᵥ x = (-4 : ℤ) • x) (h14 : x ⬝ᵥ x = 14)
    {f q : V} (hf : f ∈ Fset A x) (hq : q ∈ Splus x ∨ q ∈ Sminus x) :
    ((nbrIn A (Tset A x) q).filter fun t => A f t = 1).card = 2 := by
  have h1 := nb_line_of_F hA hx h14 hf hq
  have h2 := nb_eq_card hA (nbrIn A (Tset A x) q) f
  have h3 : (nbrIn A (nbrIn A (Tset A x) q) f).card = 2 := by omega
  exact h3

/-- Every row (`q ∈ Splus x`) and every column (`q ∈ Sminus x`) has 10 elements. -/
theorem card_line (hA : IsTarget A) (hx : A *ᵥ x = (-4 : ℤ) • x) (h14 : x ⬝ᵥ x = 14)
    {q : V} (hq : q ∈ Splus x ∨ q ∈ Sminus x) : (nbrIn A (Tset A x) q).card = 10 := by
  rcases hq with h | h
  · exact (config hA hx h14).card_row hA h
  · exact (config hA hx h14).swap.card_row hA h

/-! ### (C3) Edge counts -/

/-- **(C3)** There are 630 ordered pairs of adjacent vertices of `Tset A x`, i.e. (`A` being
symmetric with zero diagonal) `315 = 70 * 9 / 2` edges inside `Tset A x`. -/
theorem card_edges_T_T (hA : IsTarget A) (hx : A *ᵥ x = (-4 : ℤ) • x) (h14 : x ⬝ᵥ x = 14) :
    ((Tset A x ×ˢ Tset A x).filter fun e : V × V => A e.1 e.2 = 1).card = 2 * 315 := by
  have h := card_edges hA (Tset A x) (Tset A x)
  rw [(config hA hx h14).sum_T_nb_T hA] at h
  exact_mod_cast h

/-- **(C3)** There are 210 edges between `Tset A x` and `Fset A x`. -/
theorem card_edges_T_F (hA : IsTarget A) (hx : A *ᵥ x = (-4 : ℤ) • x) (h14 : x ⬝ᵥ x = 14) :
    ((Tset A x ×ˢ Fset A x).filter fun e : V × V => A e.1 e.2 = 1).card = 210 := by
  have h := card_edges hA (Tset A x) (Fset A x)
  rw [(config hA hx h14).sum_T_nb_F hA] at h
  exact_mod_cast h

/-! ### (C4) The cubic graph on a row -/

/-- **(C4)** Two distinct vertices of a row (or column) have at most one common neighbour in
`Fset A x`. -/
theorem line_cn_F_le_one (hA : IsTarget A) (hx : A *ᵥ x = (-4 : ℤ) • x) (h14 : x ⬝ᵥ x = 14)
    {q t t' : V} (hq : q ∈ Splus x ∨ q ∈ Sminus x) (ht : t ∈ nbrIn A (Tset A x) q)
    (ht' : t' ∈ nbrIn A (Tset A x) q) (hne : t ≠ t') : cn A (Fset A x) t t' ≤ 1 := by
  rcases hq with h | h
  · exact (config hA hx h14).row_cn_F_le_one hA h ht ht' hne
  · exact (config hA hx h14).swap.row_cn_F_le_one hA h ht ht' hne

/-- **(C4)** Join two distinct vertices of a row (`q ∈ Splus x`) or column (`q ∈ Sminus x`) when
they have a common neighbour in `Fset A x`.  In this graph every vertex has degree 3. -/
theorem line_F_degree (hA : IsTarget A) (hx : A *ᵥ x = (-4 : ℤ) • x) (h14 : x ⬝ᵥ x = 14)
    {q t : V} (hq : q ∈ Splus x ∨ q ∈ Sminus x) (ht : t ∈ nbrIn A (Tset A x) q) :
    (((nbrIn A (Tset A x) q).erase t).filter
      fun t' => ∃ f ∈ Fset A x, A t f = 1 ∧ A f t' = 1).card = 3 := by
  rcases hq with h | h
  · exact (config hA hx h14).card_row_F_adj hA h ht
  · exact (config hA hx h14).swap.card_row_F_adj hA h ht

/-- **(C4)** The graph of `line_F_degree` on a row or column has `30 = 2 * 15` ordered adjacent
pairs, i.e. 15 edges; by `card_line_of_F` and `line_cn_F_le_one` these edges correspond
bijectively to the vertices of `Fset A x`. -/
theorem line_F_degree_sum (hA : IsTarget A) (hx : A *ᵥ x = (-4 : ℤ) • x) (h14 : x ⬝ᵥ x = 14)
    {q : V} (hq : q ∈ Splus x ∨ q ∈ Sminus x) :
    ∑ t ∈ nbrIn A (Tset A x) q, (((nbrIn A (Tset A x) q).erase t).filter
      fun t' => ∃ f ∈ Fset A x, A t f = 1 ∧ A f t' = 1).card = 2 * 15 := by
  rw [Finset.sum_congr rfl fun t ht => line_F_degree hA hx h14 hq ht, Finset.sum_const,
    card_line hA hx h14 hq]
  rfl

/-! ### (C5) Edges inside a row -/

/-- **(C5)** A row (`q ∈ Splus x`) or column (`q ∈ Sminus x`) contains exactly 6 ordered pairs
of adjacent vertices, i.e. exactly 3 of its `45 = 10 * 9 / 2` pairs are edges. -/
theorem card_edges_line (hA : IsTarget A) (hx : A *ᵥ x = (-4 : ℤ) • x) (h14 : x ⬝ᵥ x = 14)
    {q : V} (hq : q ∈ Splus x ∨ q ∈ Sminus x) :
    ((nbrIn A (Tset A x) q ×ˢ nbrIn A (Tset A x) q).filter
      fun e : V × V => A e.1 e.2 = 1).card = 2 * 3 := by
  have h := card_edges hA (nbrIn A (Tset A x) q) (nbrIn A (Tset A x) q)
  have h6 : ∑ w, ind (nbrIn A (Tset A x) q) w * nb A (nbrIn A (Tset A x) q) w = 6 := by
    rcases hq with h' | h'
    · exact (config hA hx h14).sum_row_nb_row hA h'
    · exact (config hA hx h14).swap.sum_row_nb_row hA h'
  rw [h6] at h
  exact_mod_cast h

end Conway99d

#print axioms Conway99d.exists_plus_nbr
#print axioms Conway99d.exists_minus_nbr
#print axioms Conway99d.plus_nbr_unique
#print axioms Conway99d.minus_nbr_unique
#print axioms Conway99d.nb_row
#print axioms Conway99d.nb_col
#print axioms Conway99d.nb_row_cases
#print axioms Conway99d.nb_col_cases
#print axioms Conway99d.nb_line_of_F
#print axioms Conway99d.card_line_of_F
#print axioms Conway99d.card_line
#print axioms Conway99d.card_edges_T_T
#print axioms Conway99d.card_edges_T_F
#print axioms Conway99d.line_cn_F_le_one
#print axioms Conway99d.line_F_degree
#print axioms Conway99d.line_F_degree_sum
#print axioms Conway99d.card_edges_line
