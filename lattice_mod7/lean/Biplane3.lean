import Mathlib
import Biplane
import Biplane2

/-!
# The equality configuration of a norm-14 vector: Fano plane, edge decomposition, invariance

Continuation of `Biplane.lean` and `Biplane2.lean` (same namespace `Conway99d`, same notation:
`ind`, `nb`, `cn`, `nbrIn`, `Splus x`, `Sminus x`, `Tset A x`, `Fset A x`, `Config`).  `A` is the
adjacency matrix of a strongly regular graph with parameters `(v, 14, 1, 2)` (`IsTarget A`) and
`x` is an integer `(-4)`-eigenvector with `x ⬝ᵥ x = 14`.  The *row* of `p ∈ Splus x` is
`nbrIn A (Tset A x) p`, the *column* of `B ∈ Sminus x` is `nbrIn A (Tset A x) B`.

The hypothesis `Fintype.card V = 99` of the earlier files is not needed here: `card_vertices`
derives it from `IsTarget A` (and the existence of a vertex), `card_Fset'` is the resulting
`|Fset A x| = 15`.

Main results (for `hA : IsTarget A`, `hx : A *ᵥ x = (-4 : ℤ) • x`, `h14 : x ⬝ᵥ x = 14`):

* (D1) `fano_line_card`, `fano_point_card`, `fano_lines_meet_card`, `fano_points_join_card`
  (and the `∃!` forms `fano_lines_meet`, `fano_points_join`): with points `Splus x`, lines
  `Sminus x` and incidence = non-adjacency we get a projective plane of order 2.
* (D2) `F_nbr_unique_nbr`, `card_edges_F_nbrs`: the 14 neighbours of a vertex of `Fset A x` carry
  a perfect matching.
* (D3) `adj_common_unique`, `card_edges_T_T_plus`, `card_edges_T_T_minus`, `card_edges_T_T_F`,
  `card_edges_T_T_T`: the `630 = 42 + 42 + 210 + 336` ordered adjacent pairs inside `Tset A x`,
  sorted by the class of their unique common neighbour.
* (D4) `card_triangles_T`: 336 ordered triangles (56 triangles) inside `Tset A x`.
* (D5) `card_line_offDiag`, `line_pair_common`, `row_pair_cn`, `col_pair_cn`, `card_row_pairs`,
  `card_col_pairs`: pairs of vertices of a row or column.
* (D6) `nb_row_formula`, `nb_col_formula` (the vector `A 1_{row q}`), `PerpU`, `perpU_iff`,
  `perpU_mulVec`, `perpU_sq`: the space of vectors supported on `Tset A x ∪ Fset A x` that are
  orthogonal to `1_F` and to the indicator vectors of the rows and columns is `A`-invariant, and
  `A² + A = 12` on it.
* (D7) `card_edges_TF_TF`: 1050 ordered adjacent pairs inside `Tset A x ∪ Fset A x`.
* (D8) `quotientMatrix`, `quotientMatrix_spec`, `quotientMatrix_annihilator`,
  `quotientMatrix_trace`, `quotientMatrix_det`.
* (D9) `indOp` (the adjacency operator `X` of the induced subgraph on `Tset A x ∪ Fset A x`),
  `shift` (`X + 1`), `lineSum`, `transfer`; `indOp_ind_T_F`, `indOp_indOp_TF`,
  `tfMatrix_annihilator` (`X² = 9 X + 42` on `span {1_T, 1_F}`), `indOp_lineSum_plus`,
  `indOp_lineSum_minus`, `transfer_facts`, `shift_shift_lineSum` (`(X + 1)² = 2` on the
  combinations of rows and columns with coefficient sums 0).
-/

open Matrix Finset

namespace Conway99d

open Conway99c

variable {V : Type*} [Fintype V] [DecidableEq V] {A : Matrix V V ℤ}

/-! ## General lemmas -/

/-- A strongly regular graph with parameters `(v, 14, 1, 2)` that has a vertex has `v = 99`
vertices: `14 * 14 = 12 - 14 + 2 * v`. -/
theorem card_vertices (hA : IsTarget A) (u : V) : Fintype.card V = 99 := by
  have h : ∑ w, A u w * ∑ z, A w z * 1 = 12 * 1 - ∑ z, A u z * 1 + 2 * ∑ _z : V, (1 : ℤ) :=
    sum_mul_sum hA (fun _ => (1 : ℤ)) u
  simp only [mul_one, row_sum hA, ← Finset.sum_mul, Finset.sum_const, Finset.card_univ,
    nsmul_eq_mul] at h
  omega

/-- The cardinality of a filtered finset as the sum of a `0/1`-valued integer function. -/
theorem card_filter_of_forall {α : Type*} (s : Finset α) (p : α → Prop) [DecidablePred p]
    (g : α → ℤ) (h : ∀ a ∈ s, g a = if p a then 1 else 0) :
    ((s.filter p).card : ℤ) = ∑ a ∈ s, g a := by
  rw [Finset.card_filter]
  push_cast
  exact Finset.sum_congr rfl fun a ha => (h a ha).symm

/-- A filtered finset with one element gives a unique element with the property. -/
theorem existsUnique_of_card_filter_eq_one {α : Type*} (s : Finset α) (p : α → Prop)
    [DecidablePred p] (h : (s.filter p).card = 1) : ∃! a, a ∈ s ∧ p a := by
  obtain ⟨a, ha⟩ := Finset.card_eq_one.mp h
  have hmem : ∀ c, c ∈ s ∧ p c ↔ c = a := fun c => by
    rw [← Finset.mem_filter, ha, Finset.mem_singleton]
  exact ⟨a, (hmem a).mpr rfl, fun c hc => (hmem c).mp hc⟩

/-- A sum over a product of two sets of vertices, written with indicators. -/
theorem sum_product_ind (s t : Finset V) (g : V → V → ℤ) :
    ∑ e ∈ s ×ˢ t, g e.1 e.2 = ∑ u, ∑ w, ind s u * ind t w * g u w := by
  rw [Finset.sum_product, ← sum_ind_mul]
  refine Finset.sum_congr rfl fun u _ => ?_
  rw [← sum_ind_mul, Finset.mul_sum]
  exact Finset.sum_congr rfl fun w _ => by ring

/-- If `g` is constant `c` on `R`, then `∑ t ∈ R, g t = c * |R|`. -/
theorem sum_ind_mul_const (R : Finset V) (g : V → ℤ) (c : ℤ) (h : ∀ t ∈ R, g t = c) :
    ∑ t, ind R t * g t = c * (R.card : ℤ) := by
  rw [sum_ind_mul, Finset.sum_congr rfl h, Finset.sum_const, nsmul_eq_mul]
  ring

/-- `A 1_s = nb A s`: the vector of neighbour counts is the image of the indicator vector. -/
theorem mulVec_ind (A : Matrix V V ℤ) (s : Finset V) : A *ᵥ ind s = nb A s := by
  funext u
  rfl

theorem ne_of_adj (hA : IsTarget A) {u w : V} (h : A u w = 1) : u ≠ w := by
  rintro rfl
  rw [hA.diag] at h
  norm_num at h

theorem cn_comm (hA : IsTarget A) (s : Finset V) (u w : V) : cn A s u w = cn A s w u := by
  unfold cn
  refine Finset.sum_congr rfl fun z _ => ?_
  rw [apply_comm hA u z, apply_comm hA z w]
  ring

theorem cn_self (hA : IsTarget A) (s : Finset V) (u : V) : cn A s u u = nb A s u := by
  unfold cn nb
  exact Finset.sum_congr rfl fun z _ => by rw [apply_comm hA z u, entry_mul_self hA]

/-- Adjacent vertices have exactly one common neighbour (`λ = 1`). -/
theorem adj_common_unique (hA : IsTarget A) {u w : V} (h : A u w = 1) :
    ∃! z, A u z = 1 ∧ A z w = 1 := by
  have h1 : (((Finset.univ : Finset V).filter fun z => A u z = 1 ∧ A z w = 1).card : ℤ)
      = ∑ z, A u z * A z w :=
    card_filter_of_forall _ _ _ fun z _ => by
      rcases hA.entries u z with e | e <;> rcases hA.entries z w with e' | e' <;> simp [e, e']
  rw [sq_apply hA, ite_eq_right (ne_of_adj hA h), h] at h1
  have h2 : ((Finset.univ : Finset V).filter fun z => A u z = 1 ∧ A z w = 1).card = 1 := by
    omega
  obtain ⟨z, hz, huniq⟩ := existsUnique_of_card_filter_eq_one _ _ h2
  exact ⟨z, hz.2, fun y hy => huniq y ⟨Finset.mem_univ y, hy⟩⟩

/-- For adjacent `u, w` the number of common neighbours in `s` is `0` or `1`; in general
`A u w * cn A s u w` is the indicator of "`u ~ w` and they have a common neighbour in `s`". -/
theorem adj_mul_cn_eq_ite (hA : IsTarget A) (s : Finset V) (u w : V) :
    A u w * cn A s u w
      = if (A u w = 1 ∧ ∃ z ∈ s, A u z = 1 ∧ A z w = 1) then 1 else 0 := by
  rcases hA.entries u w with h | h
  · have hc : ¬ (A u w = 1 ∧ ∃ z ∈ s, A u z = 1 ∧ A z w = 1) := fun hc => by
      have := hc.1
      omega
    rw [ite_eq_right hc, h, zero_mul]
  · have hle := cn_le hA s u w
    rw [ite_eq_right (ne_of_adj hA h), h] at hle
    have h0 := cn_nonneg hA s u w
    have hiff := cn_pos_iff hA s u w
    by_cases hex : ∃ z ∈ s, A u z = 1 ∧ A z w = 1
    · have := hiff.mpr hex
      rw [ite_eq_left ⟨h, hex⟩, h]
      omega
    · have : ¬ 0 < cn A s u w := fun hp => hex (hiff.mp hp)
      rw [ite_eq_right (fun hc => hex hc.2), h]
      omega

/-- If `cn A s t t' ≤ 1 - A t t'`, then `cn A s t t'` is the indicator of "`t ≁ t'` and they have
a common neighbour in `s`". -/
theorem cn_eq_ite_of_le (hA : IsTarget A) {s : Finset V} {t t' : V}
    (hle : cn A s t t' ≤ 1 - A t t') :
    cn A s t t' = if (A t t' = 0 ∧ ∃ z ∈ s, A t z = 1 ∧ A z t' = 1) then 1 else 0 := by
  have h0 := cn_nonneg hA s t t'
  have hiff := cn_pos_iff hA s t t'
  rcases hA.entries t t' with h | h
  · by_cases hex : ∃ z ∈ s, A t z = 1 ∧ A z t' = 1
    · have := hiff.mpr hex
      rw [ite_eq_left ⟨h, hex⟩]
      omega
    · have : ¬ 0 < cn A s t t' := fun hp => hex (hiff.mp hp)
      rw [ite_eq_right (fun hc => hex hc.2)]
      omega
  · have hc : ¬ (A t t' = 0 ∧ ∃ z ∈ s, A t z = 1 ∧ A z t' = 1) := fun hc => by
      have := hc.1
      omega
    rw [ite_eq_right hc]
    omega

/-- Adjacent pairs of `T` with a common neighbour in `s`, counted from the common neighbour `z`:
they are the adjacent pairs inside the neighbourhood `nbrIn A T z` of `z` in `T`. -/
theorem sum_adj_cn (hA : IsTarget A) (T s : Finset V) :
    ∑ u, ∑ w, ind T u * ind T w * A u w * cn A s u w
      = ∑ z, ind s z * ∑ u, ind (nbrIn A T z) u * nb A (nbrIn A T z) u := by
  calc ∑ u, ∑ w, ind T u * ind T w * A u w * cn A s u w
      = ∑ u, ∑ z, ∑ w, ind T u * ind T w * A u w * (A u z * A z w * ind s z) := by
        simp only [cn, Finset.mul_sum]
        exact Finset.sum_congr rfl fun u _ => Finset.sum_comm
    _ = ∑ z, ∑ u, ∑ w, ind T u * ind T w * A u w * (A u z * A z w * ind s z) :=
        Finset.sum_comm
    _ = ∑ z, ind s z * ∑ u, ind (nbrIn A T z) u * nb A (nbrIn A T z) u := by
        simp only [nb, ind_nbrIn hA, Finset.mul_sum]
        refine Finset.sum_congr rfl fun z _ => Finset.sum_congr rfl fun u _ =>
          Finset.sum_congr rfl fun w _ => ?_
        rw [apply_comm hA u z]
        ring

/-- The number of ordered adjacent pairs of `T` having a common neighbour in `s`. -/
theorem card_adj_cn (hA : IsTarget A) (T s : Finset V) :
    (((T ×ˢ T).filter fun e : V × V =>
        A e.1 e.2 = 1 ∧ ∃ z ∈ s, A e.1 z = 1 ∧ A z e.2 = 1).card : ℤ)
      = ∑ u, ∑ w, ind T u * ind T w * A u w * cn A s u w := by
  rw [card_filter_of_forall (T ×ˢ T) _ (fun e : V × V => A e.1 e.2 * cn A s e.1 e.2)
    (fun e _ => adj_mul_cn_eq_ite hA s e.1 e.2),
    sum_product_ind T T fun u w => A u w * cn A s u w]
  exact Finset.sum_congr rfl fun u _ => Finset.sum_congr rfl fun w _ => by ring

/-- The number of ordered triangles inside `T`. -/
theorem card_triangles (hA : IsTarget A) (T : Finset V) :
    (((T ×ˢ T ×ˢ T).filter fun e : V × V × V =>
        A e.1 e.2.1 = 1 ∧ A e.2.1 e.2.2 = 1 ∧ A e.2.2 e.1 = 1).card : ℤ)
      = ∑ u, ∑ w, ind T u * ind T w * A u w * cn A T u w := by
  have h1 : ∀ e : V × V × V, A e.1 e.2.1 * A e.2.1 e.2.2 * A e.2.2 e.1
      = if (A e.1 e.2.1 = 1 ∧ A e.2.1 e.2.2 = 1 ∧ A e.2.2 e.1 = 1) then 1 else 0 := by
    intro e
    rcases hA.entries e.1 e.2.1 with h | h <;> rcases hA.entries e.2.1 e.2.2 with h' | h' <;>
      rcases hA.entries e.2.2 e.1 with h'' | h'' <;> simp [h, h', h'']
  rw [card_filter_of_forall _ _ _ fun e _ => h1 e, Finset.sum_product, ← sum_ind_mul]
  refine Finset.sum_congr rfl fun u _ => ?_
  rw [sum_product_ind T T fun w z => A u w * A w z * A z u, Finset.mul_sum]
  refine Finset.sum_congr rfl fun w _ => ?_
  unfold cn
  rw [Finset.mul_sum, Finset.mul_sum]
  refine Finset.sum_congr rfl fun z _ => ?_
  rw [apply_comm hA z u, apply_comm hA w z]
  ring

/-- Counting pairs of `R` together with a common neighbour in `s`, from the common neighbour. -/
theorem sum_sum_cn (hA : IsTarget A) (R s : Finset V) :
    ∑ t, ∑ t', ind R t * ind R t' * cn A s t t' = ∑ z, ind s z * (nb A R z * nb A R z) := by
  calc ∑ t, ∑ t', ind R t * ind R t' * cn A s t t'
      = ∑ t, ∑ z, ∑ t', ind R t * ind R t' * (A t z * A z t' * ind s z) := by
        simp only [cn, Finset.mul_sum]
        exact Finset.sum_congr rfl fun t _ => Finset.sum_comm
    _ = ∑ z, ∑ t, ∑ t', ind R t * ind R t' * (A t z * A z t' * ind s z) := Finset.sum_comm
    _ = ∑ z, ind s z * (nb A R z * nb A R z) := by
        refine Finset.sum_congr rfl fun z _ => ?_
        unfold nb
        rw [Finset.sum_mul_sum, Finset.mul_sum]
        refine Finset.sum_congr rfl fun t _ => ?_
        rw [Finset.mul_sum]
        refine Finset.sum_congr rfl fun t' _ => ?_
        rw [apply_comm hA t z]
        ring

/-- The number of ordered pairs of distinct non-adjacent vertices of `R` having a common
neighbour in `s`, provided two distinct vertices of `R` have at most `1 - A t t'` common
neighbours in `s`. -/
theorem card_pairs_cn (hA : IsTarget A) (R s : Finset V)
    (hs : ∀ t ∈ R, ∀ t' ∈ R, t ≠ t' → cn A s t t' ≤ 1 - A t t') :
    (((R ×ˢ R).filter fun e : V × V =>
        e.1 ≠ e.2 ∧ A e.1 e.2 = 0 ∧ ∃ z ∈ s, A e.1 z = 1 ∧ A z e.2 = 1).card : ℤ)
      = ∑ t, ∑ t', ind R t * ind R t' * cn A s t t' - ∑ t, ind R t * nb A s t := by
  have hg : ∀ e ∈ R ×ˢ R,
      (fun e : V × V => cn A s e.1 e.2 - if e.1 = e.2 then cn A s e.1 e.2 else 0) e
        = if (e.1 ≠ e.2 ∧ A e.1 e.2 = 0 ∧ ∃ z ∈ s, A e.1 z = 1 ∧ A z e.2 = 1) then 1 else 0 := by
    intro e he
    obtain ⟨h1, h2⟩ := Finset.mem_product.mp he
    dsimp only
    by_cases h : e.1 = e.2
    · rw [ite_eq_left h, ite_eq_right (fun hc => hc.1 h)]
      ring
    · rw [ite_eq_right h, sub_zero, cn_eq_ite_of_le hA (hs e.1 h1 e.2 h2 h)]
      by_cases hc : A e.1 e.2 = 0 ∧ ∃ z ∈ s, A e.1 z = 1 ∧ A z e.2 = 1
      · rw [ite_eq_left hc, ite_eq_left ⟨h, hc⟩]
      · rw [ite_eq_right hc, ite_eq_right (fun hc' => hc hc'.2)]
  rw [card_filter_of_forall (R ×ˢ R) _ _ hg,
    sum_product_ind R R fun t t' => cn A s t t' - if t = t' then cn A s t t' else 0,
    ← Finset.sum_sub_distrib]
  refine Finset.sum_congr rfl fun t _ => ?_
  have e : ∀ t', ind R t * ind R t' * (cn A s t t' - if t = t' then cn A s t t' else 0)
      = ind R t * ind R t' * cn A s t t'
        - (if t = t' then ind R t * ind R t' * cn A s t t' else 0) := by
    intro t'
    split_ifs <;> ring
  simp only [e, Finset.sum_sub_distrib, Finset.sum_ite_eq, Finset.mem_univ, ite_true]
  rw [cn_self hA]
  rcases ind_eq R t with h | h <;> rw [h] <;> ring

/-! ## Abstract configurations -/

namespace Config

variable {P N T F : Finset V}

theorem card_P (C : Config A P N T F) : P.card = 7 := by
  have h := C.cardP
  rw [sum_ind] at h
  exact_mod_cast h

/-- `|F| = 15`, without assuming the number of vertices. -/
theorem cardF' (hA : IsTarget A) (C : Config A P N T F) : ∑ u, ind F u = 15 := by
  obtain ⟨p, -⟩ : P.Nonempty := Finset.card_pos.mp (by rw [C.card_P]; norm_num)
  exact C.cardF hA (card_vertices hA p)

/-- `1_{T ∪ F} = 1_T + 1_F`. -/
theorem ind_union_TF (C : Config A P N T F) (u : V) : ind (T ∪ F) u = ind T u + ind F u := by
  rcases C.cases u with h | h | h | h <;> simp [ind, h.2.2.1, h.2.2.2]

/-! ### (D1) The Fano plane -/

/-- (D1) A vertex of `N` has exactly 3 non-neighbours in `P`. -/
theorem card_nonadj_P (hA : IsTarget A) (C : Config A P N T F) {b : V} (hb : b ∈ N) :
    (P.filter fun p => A b p = 0).card = 3 := by
  have h1 : ((P.filter fun p => A b p = 0).card : ℤ) = ∑ p ∈ P, (1 - A b p) :=
    card_filter_of_forall P _ _ fun p _ => by
      rcases hA.entries b p with h | h <;> simp [h]
  have h2 : ∑ p ∈ P, (1 - A b p) = ∑ p, ind P p - nb A P b := by
    rw [← sum_ind_mul]
    unfold nb
    rw [← Finset.sum_sub_distrib]
    exact Finset.sum_congr rfl fun p _ => by ring
  rw [h2, C.cardP, (C.nb_of_N hA hb).1] at h1
  omega

/-- (D1) For two distinct vertices of `N` there is exactly one vertex of `P` adjacent to
neither: `7 - (4 + 4 - 2) = 1`. -/
theorem card_nonadj_P_P (hA : IsTarget A) (C : Config A P N T F) {b b' : V} (hb : b ∈ N)
    (hb' : b' ∈ N) (hne : b ≠ b') : (P.filter fun p => A b p = 0 ∧ A b' p = 0).card = 1 := by
  have h1 : ((P.filter fun p => A b p = 0 ∧ A b' p = 0).card : ℤ)
      = ∑ p ∈ P, (1 - A b p) * (1 - A b' p) :=
    card_filter_of_forall P _ _ fun p _ => by
      rcases hA.entries b p with h | h <;> rcases hA.entries b' p with h' | h' <;> simp [h, h']
  have h2 : ∑ p ∈ P, (1 - A b p) * (1 - A b' p)
      = ∑ p, ind P p - nb A P b - nb A P b' + cn A P b b' := by
    rw [← sum_ind_mul]
    unfold nb cn
    rw [← Finset.sum_sub_distrib, ← Finset.sum_sub_distrib, ← Finset.sum_add_distrib]
    refine Finset.sum_congr rfl fun p _ => ?_
    rw [apply_comm hA p b']
    ring
  rw [h2, C.cardP, (C.nb_of_N hA hb).1, (C.nb_of_N hA hb').1, C.cn_P_of_N hA hb hb' hne] at h1
  omega

/-! ### (D2) The neighbourhood of a vertex of `F` -/

/-- The neighbours of `f ∈ F` in `T` are all the neighbours of `f`. -/
theorem nbrIn_T_of_F (hA : IsTarget A) (C : Config A P N T F) {f : V} (hf : f ∈ F) :
    nbrIn A T f = Finset.univ.filter fun t => A f t = 1 := by
  ext t
  rw [mem_nbrIn, Finset.mem_filter]
  exact ⟨fun h => ⟨Finset.mem_univ t, h.2⟩, fun h => ⟨C.F_nbr_mem_T hA hf h.2, h.2⟩⟩

/-- (D2) A neighbour `t` of `f ∈ F` has exactly one neighbour among the neighbours of `f`. -/
theorem nb_nbrs_of_F (hA : IsTarget A) (C : Config A P N T F) {f t : V} (hf : f ∈ F)
    (ht : A f t = 1) : nb A (nbrIn A T f) t = 1 := by
  rw [nb_nbrIn hA, cn_comm hA, C.cn_T_of_F hA hf, ite_eq_right (ne_of_adj hA ht), ht]
  norm_num

/-- (D2) The neighbourhood of `f ∈ F` contains exactly 14 ordered adjacent pairs. -/
theorem sum_F_nbrs (hA : IsTarget A) (C : Config A P N T F) {f : V} (hf : f ∈ F) :
    ∑ u, ind (nbrIn A T f) u * nb A (nbrIn A T f) u = 14 := by
  rw [sum_ind_mul_const _ _ 1 fun t ht => C.nb_nbrs_of_F hA hf (mem_nbrIn.mp ht).2,
    ← nb_eq_card hA, (C.nb_of_F hA hf).2.2.1]
  norm_num

/-! ### (D3), (D4) Edges inside `T` by the class of the common neighbour -/

/-- For adjacent vertices the four counts of common neighbours add up to 1. -/
theorem adj_mul_cn_part (hA : IsTarget A) (C : Config A P N T F) (u w : V) :
    A u w * (cn A P u w + cn A N u w + cn A T u w + cn A F u w) = A u w := by
  rw [C.cn_part hA]
  rcases hA.entries u w with h | h
  · rw [h]
    ring
  · rw [ite_eq_right (ne_of_adj hA h), h]
    norm_num

/-- (D3) Ordered adjacent pairs of `T` with common neighbour in `P`: 7 rows, 6 pairs each. -/
theorem sum_adj_cn_P (hA : IsTarget A) (C : Config A P N T F) :
    ∑ u, ∑ w, ind T u * ind T w * A u w * cn A P u w = 42 := by
  rw [sum_adj_cn hA]
  have e : ∀ z, ind P z * ∑ u, ind (nbrIn A T z) u * nb A (nbrIn A T z) u = 6 * ind P z := by
    intro z
    by_cases hz : z ∈ P
    · rw [C.sum_row_nb_row hA hz, ind_of_mem hz]
      norm_num
    · rw [ind_of_not_mem hz]
      ring
  simp only [e]
  rw [← Finset.mul_sum, C.cardP]
  norm_num

/-- (D3) Ordered adjacent pairs of `T` with common neighbour in `F`: `15 * 14`. -/
theorem sum_adj_cn_F (hA : IsTarget A) (C : Config A P N T F) :
    ∑ u, ∑ w, ind T u * ind T w * A u w * cn A F u w = 210 := by
  rw [sum_adj_cn hA]
  have e : ∀ z, ind F z * ∑ u, ind (nbrIn A T z) u * nb A (nbrIn A T z) u = 14 * ind F z := by
    intro z
    by_cases hz : z ∈ F
    · rw [C.sum_F_nbrs hA hz, ind_of_mem hz]
      norm_num
    · rw [ind_of_not_mem hz]
      ring
  simp only [e]
  rw [← Finset.mul_sum, C.cardF' hA]
  norm_num

/-- (D3), (D4) Ordered adjacent pairs of `T` with common neighbour in `T`:
`630 - 42 - 42 - 210 = 336`. -/
theorem sum_adj_cn_T (hA : IsTarget A) (C : Config A P N T F) :
    ∑ u, ∑ w, ind T u * ind T w * A u w * cn A T u w = 336 := by
  have hall : ∑ u, ∑ w, ind T u * ind T w * A u w * cn A P u w
      + ∑ u, ∑ w, ind T u * ind T w * A u w * cn A N u w
      + ∑ u, ∑ w, ind T u * ind T w * A u w * cn A T u w
      + ∑ u, ∑ w, ind T u * ind T w * A u w * cn A F u w = 630 := by
    rw [← C.sum_T_nb_T hA]
    simp only [← Finset.sum_add_distrib]
    refine Finset.sum_congr rfl fun u _ => ?_
    unfold nb
    rw [Finset.mul_sum]
    refine Finset.sum_congr rfl fun w _ => ?_
    have := C.adj_mul_cn_part hA u w
    linear_combination (ind T u * ind T w) * this
  have hP := C.sum_adj_cn_P hA
  have hN := C.swap.sum_adj_cn_P hA
  have hF := C.sum_adj_cn_F hA
  linarith

/-! ### (D5) Pairs of vertices of a row -/

/-- (D5) Two vertices `t, t'` of the row of `p ∈ P` have exactly one common neighbour in `P`
(namely `p`); the numbers of their common neighbours in the other three parts add up to
`1 - A t t'` if `t ≠ t'`. -/
theorem row_pair (hA : IsTarget A) (C : Config A P N T F) {p t t' : V} (hp : p ∈ P)
    (ht : t ∈ nbrIn A T p) (ht' : t' ∈ nbrIn A T p) :
    cn A P t t' = 1 ∧ cn A N t t' + cn A T t t' + cn A F t t'
      = (if t = t' then 12 else 0) - A t t' + 1 := by
  obtain ⟨hT, hpt⟩ := mem_nbrIn.mp ht
  obtain ⟨_, hpt'⟩ := mem_nbrIn.mp ht'
  have hpt2 : A t p = 1 := by
    rw [apply_comm hA t p]
    exact hpt
  have h1 : cn A P t t' = 1 := by
    rw [cn_of_nb_eq_one hA (C.nb_of_T hA hT).1 hp hpt2 t', hpt']
  have h2 := C.cn_part hA t t'
  exact ⟨h1, by linarith⟩

/-- (D5) Pairs of the row of `p ∈ P` with a common neighbour in `N`, diagonal included:
`∑_{b ∈ N} (2 - A p b)² = 4 * 1 + 3 * 4`. -/
theorem sum_row_cn_N (hA : IsTarget A) (C : Config A P N T F) {p : V} (hp : p ∈ P) :
    ∑ t, ∑ t', ind (nbrIn A T p) t * ind (nbrIn A T p) t' * cn A N t t' = 16 := by
  rw [sum_sum_cn hA]
  have e : ∀ z, ind N z * (nb A (nbrIn A T p) z * nb A (nbrIn A T p) z)
      = 4 * ind N z - 3 * (A p z * ind N z) := by
    intro z
    by_cases hz : z ∈ N
    · rw [nb_nbrIn hA, cn_comm hA, C.cn_T_of_P_N hA hp hz, ind_of_mem hz]
      rcases hA.entries p z with h | h <;> rw [h] <;> norm_num
    · rw [ind_of_not_mem hz]
      ring
  simp only [e, Finset.sum_sub_distrib, ← Finset.mul_sum]
  have h2 : ∑ b, A p b * ind N b = 4 := (C.nb_of_P hA hp).2.1
  rw [C.cardN, h2]
  norm_num

/-- (D5) Pairs of the row of `p ∈ P` with a common neighbour in `F`, diagonal included:
`15 * 2²`. -/
theorem sum_row_cn_F' (hA : IsTarget A) (C : Config A P N T F) {p : V} (hp : p ∈ P) :
    ∑ t, ∑ t', ind (nbrIn A T p) t * ind (nbrIn A T p) t' * cn A F t t' = 60 := by
  rw [sum_sum_cn hA]
  have e : ∀ z, ind F z * (nb A (nbrIn A T p) z * nb A (nbrIn A T p) z) = 4 * ind F z := by
    intro z
    by_cases hz : z ∈ F
    · rw [C.row_count_of_F hA hz hp, ind_of_mem hz]
      norm_num
    · rw [ind_of_not_mem hz]
      ring
  simp only [e]
  rw [← Finset.mul_sum, C.cardF' hA]
  norm_num

/-- (D5) Pairs of the row of `p ∈ P` with a common neighbour outside `P`, diagonal included:
`10 * 13 + (90 - 6)`. -/
theorem sum_row_cn_NTF (hA : IsTarget A) (C : Config A P N T F) {p : V} (hp : p ∈ P) :
    ∑ t, ∑ t', ind (nbrIn A T p) t * ind (nbrIn A T p) t'
      * (cn A N t t' + cn A T t t' + cn A F t t') = 214 := by
  have hcard : ∑ t, ind (nbrIn A T p) t = 10 := by
    rw [sum_ind, C.card_row hA hp]
    norm_num
  have e : ∀ t, ∑ t', ind (nbrIn A T p) t * ind (nbrIn A T p) t'
        * (cn A N t t' + cn A T t t' + cn A F t t')
      = 22 * ind (nbrIn A T p) t - ind (nbrIn A T p) t * nb A (nbrIn A T p) t := by
    intro t
    by_cases ht : t ∈ nbrIn A T p
    · have e' : ∀ t', ind (nbrIn A T p) t * ind (nbrIn A T p) t'
            * (cn A N t t' + cn A T t t' + cn A F t t')
          = (if t = t' then 12 else 0) + ind (nbrIn A T p) t'
            - A t t' * ind (nbrIn A T p) t' := by
        intro t'
        by_cases ht' : t' ∈ nbrIn A T p
        · rw [(C.row_pair hA hp ht ht').2, ind_of_mem ht, ind_of_mem ht']
          ring
        · rw [ind_of_not_mem ht', ite_eq_right (fun h : t = t' => ht' (h ▸ ht))]
          ring
      simp only [e', Finset.sum_add_distrib, Finset.sum_sub_distrib, Finset.sum_ite_eq,
        Finset.mem_univ, ite_true]
      rw [hcard, ind_of_mem ht]
      unfold nb
      ring
    · rw [ind_of_not_mem ht]
      simp
  simp only [e, Finset.sum_sub_distrib, ← Finset.mul_sum]
  rw [hcard, C.sum_row_nb_row hA hp]
  norm_num

/-- (D5) Among the ordered pairs of distinct non-adjacent vertices of the row of `p ∈ P`, the
second common neighbour (the first one is `p`) lies in `N` for 6 pairs, in `F` for 30 pairs and in
`T` for 48 pairs. -/
theorem card_row_pairs (hA : IsTarget A) (C : Config A P N T F) {p : V} (hp : p ∈ P) :
    ((nbrIn A T p ×ˢ nbrIn A T p).filter fun e : V × V =>
      e.1 ≠ e.2 ∧ A e.1 e.2 = 0 ∧ ∃ z ∈ N, A e.1 z = 1 ∧ A z e.2 = 1).card = 6 ∧
    ((nbrIn A T p ×ˢ nbrIn A T p).filter fun e : V × V =>
      e.1 ≠ e.2 ∧ A e.1 e.2 = 0 ∧ ∃ z ∈ F, A e.1 z = 1 ∧ A z e.2 = 1).card = 30 ∧
    ((nbrIn A T p ×ˢ nbrIn A T p).filter fun e : V × V =>
      e.1 ≠ e.2 ∧ A e.1 e.2 = 0 ∧ ∃ z ∈ T, A e.1 z = 1 ∧ A z e.2 = 1).card = 48 := by
  have hle : ∀ t ∈ nbrIn A T p, ∀ t' ∈ nbrIn A T p, t ≠ t' →
      cn A N t t' + cn A T t t' + cn A F t t' = 1 - A t t' := fun t ht t' ht' hne => by
    have := (C.row_pair hA hp ht ht').2
    rw [ite_eq_right hne] at this
    linarith
  have hN := card_pairs_cn hA (nbrIn A T p) N fun t ht t' ht' hne => by
    have := hle t ht t' ht' hne
    have := cn_nonneg hA T t t'
    have := cn_nonneg hA F t t'
    linarith
  have hF := card_pairs_cn hA (nbrIn A T p) F fun t ht t' ht' hne => by
    have := hle t ht t' ht' hne
    have := cn_nonneg hA T t t'
    have := cn_nonneg hA N t t'
    linarith
  have hT := card_pairs_cn hA (nbrIn A T p) T fun t ht t' ht' hne => by
    have := hle t ht t' ht' hne
    have := cn_nonneg hA N t t'
    have := cn_nonneg hA F t t'
    linarith
  have dN : ∑ t, ind (nbrIn A T p) t * nb A N t = 10 := by
    rw [sum_ind_mul_const _ _ 1 fun t ht => (C.nb_of_T hA (mem_nbrIn.mp ht).1).2.1,
      C.card_row hA hp]
    norm_num
  have dF : ∑ t, ind (nbrIn A T p) t * nb A F t = 30 := by
    rw [sum_ind_mul_const _ _ 3 fun t ht => (C.nb_of_T hA (mem_nbrIn.mp ht).1).2.2.2,
      C.card_row hA hp]
    norm_num
  have dT : ∑ t, ind (nbrIn A T p) t * nb A T t = 90 := by
    rw [sum_ind_mul_const _ _ 9 fun t ht => (C.nb_of_T hA (mem_nbrIn.mp ht).1).2.2.1,
      C.card_row hA hp]
    norm_num
  have sN := C.sum_row_cn_N hA hp
  have sF := C.sum_row_cn_F' hA hp
  have sAll := C.sum_row_cn_NTF hA hp
  simp only [mul_add, Finset.sum_add_distrib] at sAll
  rw [sN, dN] at hN
  rw [sF, dF] at hF
  rw [dT] at hT
  refine ⟨?_, ?_, ?_⟩
  · have h : (((nbrIn A T p ×ˢ nbrIn A T p).filter fun e : V × V =>
        e.1 ≠ e.2 ∧ A e.1 e.2 = 0 ∧ ∃ z ∈ N, A e.1 z = 1 ∧ A z e.2 = 1).card : ℤ) = 6 := by
      linarith
    exact_mod_cast h
  · have h : (((nbrIn A T p ×ˢ nbrIn A T p).filter fun e : V × V =>
        e.1 ≠ e.2 ∧ A e.1 e.2 = 0 ∧ ∃ z ∈ F, A e.1 z = 1 ∧ A z e.2 = 1).card : ℤ) = 30 := by
      linarith
    exact_mod_cast h
  · have h : (((nbrIn A T p ×ˢ nbrIn A T p).filter fun e : V × V =>
        e.1 ≠ e.2 ∧ A e.1 e.2 = 0 ∧ ∃ z ∈ T, A e.1 z = 1 ∧ A z e.2 = 1).card : ℤ) = 48 := by
      linarith
    exact_mod_cast h

/-! ### (D6) The vector `A 1_{row q}` -/

/-- (D6) The number of neighbours of an arbitrary vertex `w` in the row of `q ∈ P`, i.e. the
vector `A 1_{row q}`:
`A 1_{row q} = 10 e_q + ∑_{b ∈ N} (2 - A q b) e_b + 2 1_T + 2 1_F - 1_{row q}
  - ∑_{b ∈ N, b ~ q} 1_{column b}`. -/
theorem row_formula (hA : IsTarget A) (C : Config A P N T F) {q : V} (hq : q ∈ P) (w : V) :
    nb A (nbrIn A T q) w
      = 10 * (if w = q then 1 else 0) + (2 - A q w) * ind N w + 2 * ind T w + 2 * ind F w
        - ind (nbrIn A T q) w - ∑ b, ind N b * A q b * ind (nbrIn A T b) w := by
  have hsum0 : w ∉ T → ∑ b, ind N b * A q b * ind (nbrIn A T b) w = 0 := fun hw =>
    Finset.sum_eq_zero fun b _ => by rw [ind_nbrIn hA, ind_of_not_mem hw]; ring
  rw [ind_nbrIn hA, nb_nbrIn hA]
  rcases C.cases w with h | h | h | h
  · -- `w ∈ P`
    rw [hsum0 h.2.2.1, ind_of_not_mem h.2.1, ind_of_not_mem h.2.2.1, ind_of_not_mem h.2.2.2]
    by_cases hwq : w = q
    · rw [ite_eq_left hwq, hwq, cn_self hA, (C.nb_of_P hA hq).2.2.1]
      norm_num
    · rw [ite_eq_right hwq]
      have h1 := C.cn_part hA w q
      rw [ite_eq_right hwq, C.swap.cn_P_of_N hA h.1 hq hwq, C.adj_PP hA h.1 hq] at h1
      have h2 := cn_nonneg hA P w q
      have h3 := cn_nonneg hA T w q
      have h4 := cn_nonneg hA F w q
      linarith
  · -- `w ∈ N`
    have hwq : w ≠ q := fun e => h.1 (e ▸ hq)
    rw [hsum0 h.2.2.1, ind_of_mem h.2.1, ind_of_not_mem h.2.2.1, ind_of_not_mem h.2.2.2,
      ite_eq_right hwq, cn_comm hA, C.cn_T_of_P_N hA hq h.2.1]
    ring
  · -- `w ∈ T`
    have hwq : w ≠ q := fun e => h.1 (e ▸ hq)
    have hs : ∑ b, ind N b * A q b * ind (nbrIn A T b) w = cn A N w q := by
      unfold cn
      refine Finset.sum_congr rfl fun b _ => ?_
      rw [ind_nbrIn hA, ind_of_mem h.2.2.1, apply_comm hA w b, apply_comm hA b q]
      ring
    rw [hs, ind_of_not_mem h.2.1, ind_of_mem h.2.2.1, ind_of_not_mem h.2.2.2, ite_eq_right hwq,
      C.cn_T_of_T_P hA h.2.2.1 hq, apply_comm hA w q]
    ring
  · -- `w ∈ F`
    have hwq : w ≠ q := fun e => h.1 (e ▸ hq)
    rw [hsum0 h.2.2.1, ind_of_not_mem h.2.1, ind_of_not_mem h.2.2.1, ind_of_mem h.2.2.2,
      ite_eq_right hwq, ← nb_nbrIn hA, C.row_count_of_F hA h.2.2.2 hq]
    ring

/-! ### (D7) Edges inside `T ∪ F` -/

/-- (D7) Ordered adjacent pairs inside `T ∪ F`: `70 * 12 + 15 * 14`. -/
theorem sum_TF_nb_TF (hA : IsTarget A) (C : Config A P N T F) :
    ∑ u, ind (T ∪ F) u * nb A (T ∪ F) u = 1050 := by
  have e1 : ∀ u, nb A (T ∪ F) u = nb A T u + nb A F u := by
    intro u
    unfold nb
    rw [← Finset.sum_add_distrib]
    exact Finset.sum_congr rfl fun w _ => by rw [C.ind_union_TF]; ring
  have e2 : ∀ u, ind (T ∪ F) u * nb A (T ∪ F) u = 12 * ind T u + 14 * ind F u := by
    intro u
    rw [e1, C.ind_union_TF, C.nbT hA, C.nbF hA]
    rcases vals C.part u with ⟨a, b, c, d⟩ | ⟨a, b, c, d⟩ | ⟨a, b, c, d⟩ | ⟨a, b, c, d⟩ <;>
      rw [a, b, c, d] <;> norm_num
  simp only [e2, Finset.sum_add_distrib, ← Finset.mul_sum]
  rw [C.cardT hA, C.cardF' hA]
  norm_num

end Config

/-! ## (D6) Vectors orthogonal to `1_F` and to the rows and columns -/

/-- `PerpU A P N T F v`: the vector `v` vanishes on `P ∪ N` and is orthogonal to `1_F` and to
the indicator vectors of all rows `nbrIn A T q` (`q ∈ P`) and columns `nbrIn A T q` (`q ∈ N`).
(So `v` is supported on `T ∪ F` and orthogonal to `U = span {1_F, 1_{rows}, 1_{columns}}`.) -/
structure PerpU (A : Matrix V V ℤ) (P N T F : Finset V) (v : V → ℤ) : Prop where
  zeroP : ∀ u ∈ P, v u = 0
  zeroN : ∀ u ∈ N, v u = 0
  sumF : ∑ u ∈ F, v u = 0
  rowP : ∀ q ∈ P, ∑ u ∈ nbrIn A T q, v u = 0
  rowN : ∀ q ∈ N, ∑ u ∈ nbrIn A T q, v u = 0

omit [Fintype V] [DecidableEq V] in
/-- The conditions (i), (ii), (iii) in one formula. -/
theorem perpU_iff {P N T F : Finset V} {v : V → ℤ} :
    PerpU A P N T F v ↔ (∀ u, u ∈ P ∨ u ∈ N → v u = 0) ∧ ∑ u ∈ F, v u = 0 ∧
      ∀ q, q ∈ P ∨ q ∈ N → ∑ u ∈ nbrIn A T q, v u = 0 :=
  ⟨fun h => ⟨fun u hu => hu.elim (h.zeroP u) (h.zeroN u), h.sumF,
      fun q hq => hq.elim (h.rowP q) (h.rowN q)⟩,
    fun h => ⟨fun u hu => h.1 u (Or.inl hu), fun u hu => h.1 u (Or.inr hu), h.2.1,
      fun q hq => h.2.2 q (Or.inl hq), fun q hq => h.2.2 q (Or.inr hq)⟩⟩

/-- `∑ u ∈ s, (A v) u = (A 1_s) ⬝ᵥ v`. -/
theorem sum_mulVec_eq (hA : IsTarget A) (s : Finset V) (v : V → ℤ) :
    ∑ u ∈ s, (A *ᵥ v) u = ∑ w, nb A s w * v w := by
  rw [← sum_ind_mul]
  simp only [Matrix.mulVec, dotProduct, nb, Finset.mul_sum, Finset.sum_mul]
  rw [Finset.sum_comm]
  exact Finset.sum_congr rfl fun w _ => Finset.sum_congr rfl fun u _ => by
    rw [apply_comm hA u w]
    ring

namespace PerpU

variable {P N T F : Finset V} {v : V → ℤ}

omit [Fintype V] [DecidableEq V] in
theorem swap (hv : PerpU A P N T F v) : PerpU A N P T F v :=
  ⟨hv.zeroN, hv.zeroP, hv.sumF, hv.rowN, hv.rowP⟩

/-- `1_T` is the sum of the indicator vectors of the rows, so `v` is orthogonal to `1_T`. -/
theorem sumT (hA : IsTarget A) (C : Config A P N T F) (hv : PerpU A P N T F v) :
    ∑ u ∈ T, v u = 0 := by
  have key : ∀ u, ind T u * v u = ∑ p, ind P p * (ind (nbrIn A T p) u * v u) := by
    intro u
    by_cases hu : u ∈ T
    · have h1 : nb A P u = 1 := (C.nb_of_T hA hu).1
      have h2 : ∑ p, ind P p * (ind (nbrIn A T p) u * v u) = nb A P u * (ind T u * v u) := by
        unfold nb
        rw [Finset.sum_mul]
        refine Finset.sum_congr rfl fun p _ => ?_
        rw [ind_nbrIn hA, apply_comm hA p u]
        ring
      rw [h2, h1, one_mul]
    · rw [ind_of_not_mem hu, zero_mul]
      refine (Finset.sum_eq_zero fun p _ => ?_).symm
      rw [ind_nbrIn hA, ind_of_not_mem hu]
      ring
  calc ∑ u ∈ T, v u = ∑ u, ind T u * v u := (sum_ind_mul T v).symm
    _ = ∑ u, ∑ p, ind P p * (ind (nbrIn A T p) u * v u) :=
        Finset.sum_congr rfl fun u _ => key u
    _ = ∑ p, ∑ u, ind P p * (ind (nbrIn A T p) u * v u) := Finset.sum_comm
    _ = 0 := Finset.sum_eq_zero fun p _ => by
        rw [← Finset.mul_sum, sum_ind_mul]
        by_cases hp : p ∈ P
        · rw [hv.rowP p hp, mul_zero]
        · rw [ind_of_not_mem hp, zero_mul]

/-- `v` is supported on `T ∪ F`. -/
theorem eq_TF (C : Config A P N T F) (hv : PerpU A P N T F v) (u : V) :
    v u = ind T u * v u + ind F u * v u := by
  rcases C.cases u with h | h | h | h
  · rw [hv.zeroP u h.1]
    ring
  · rw [hv.zeroN u h.2.1]
    ring
  · rw [ind_of_mem h.2.2.1, ind_of_not_mem h.2.2.2]
    ring
  · rw [ind_of_not_mem h.2.2.1, ind_of_mem h.2.2.2]
    ring

/-- The coordinate sum of `v` is zero. -/
theorem sum_eq_zero (hA : IsTarget A) (C : Config A P N T F) (hv : PerpU A P N T F v) :
    ∑ u, v u = 0 := by
  rw [Finset.sum_congr rfl fun u _ => hv.eq_TF C u, Finset.sum_add_distrib, sum_ind_mul,
    sum_ind_mul, hv.sumT hA C, hv.sumF, add_zero]

/-- `A v` vanishes on `P`: its value at `p ∈ P` is the sum of `v` over the row of `p`. -/
theorem mulVec_zeroP (hA : IsTarget A) (C : Config A P N T F) (hv : PerpU A P N T F v) :
    ∀ p ∈ P, (A *ᵥ v) p = 0 := by
  intro p hp
  have e : ∀ w, A p w * v w = ind (nbrIn A T p) w * v w := by
    intro w
    rw [ind_nbrIn hA]
    rcases C.cases w with h | h | h | h
    · rw [hv.zeroP w h.1]
      ring
    · rw [hv.zeroN w h.2.1]
      ring
    · rw [ind_of_mem h.2.2.1]
      ring
    · rw [C.adj_PF hA hp h.2.2.2]
      ring
  have h : (A *ᵥ v) p = ∑ w, A p w * v w := rfl
  rw [h, Finset.sum_congr rfl fun w _ => e w, sum_ind_mul, hv.rowP p hp]

/-- `A v` is orthogonal to `1_F`, because `A 1_F = 3 1_T`. -/
theorem mulVec_sumF (hA : IsTarget A) (C : Config A P N T F) (hv : PerpU A P N T F v) :
    ∑ u ∈ F, (A *ᵥ v) u = 0 := by
  rw [sum_mulVec_eq hA]
  have e : ∀ w, nb A F w * v w = 3 * (ind T w * v w) := fun w => by
    rw [C.nbF hA]
    ring
  rw [Finset.sum_congr rfl fun w _ => e w, ← Finset.mul_sum, sum_ind_mul, hv.sumT hA C]
  norm_num

/-- `A v` is orthogonal to the rows, by `Config.row_formula`. -/
theorem mulVec_rowP (hA : IsTarget A) (C : Config A P N T F) (hv : PerpU A P N T F v) :
    ∀ q ∈ P, ∑ u ∈ nbrIn A T q, (A *ᵥ v) u = 0 := by
  intro q hq
  rw [sum_mulVec_eq hA]
  have e : ∀ w, nb A (nbrIn A T q) w * v w
      = 2 * (ind T w * v w) + 2 * (ind F w * v w) - ind (nbrIn A T q) w * v w
        - ∑ b, ind N b * A q b * (ind (nbrIn A T b) w * v w) := by
    intro w
    have hsum : ∑ b, ind N b * A q b * (ind (nbrIn A T b) w * v w)
        = (∑ b, ind N b * A q b * ind (nbrIn A T b) w) * v w := by
      rw [Finset.sum_mul]
      exact Finset.sum_congr rfl fun b _ => by ring
    rw [hsum, C.row_formula hA hq w]
    rcases C.cases w with h | h | h | h
    · rw [hv.zeroP w h.1]
      ring
    · rw [hv.zeroN w h.2.1]
      ring
    · rw [ite_eq_right (fun e : w = q => h.1 (e ▸ hq)), ind_of_not_mem h.2.1]
      ring
    · rw [ite_eq_right (fun e : w = q => h.1 (e ▸ hq)), ind_of_not_mem h.2.1]
      ring
  have h4 : ∑ w, ∑ b, ind N b * A q b * (ind (nbrIn A T b) w * v w) = 0 := by
    rw [Finset.sum_comm]
    refine Finset.sum_eq_zero fun b _ => ?_
    rw [← Finset.mul_sum, sum_ind_mul]
    by_cases hb : b ∈ N
    · rw [hv.rowN b hb, mul_zero]
    · rw [ind_of_not_mem hb]
      ring
  rw [Finset.sum_congr rfl fun w _ => e w, Finset.sum_sub_distrib, Finset.sum_sub_distrib,
    Finset.sum_add_distrib, ← Finset.mul_sum, ← Finset.mul_sum, sum_ind_mul, sum_ind_mul,
    sum_ind_mul, hv.sumT hA C, hv.sumF, hv.rowP q hq, h4]
  norm_num

/-- (D6) The conditions `PerpU` are preserved by `A`. -/
theorem mulVec (hA : IsTarget A) (C : Config A P N T F) (hv : PerpU A P N T F v) :
    PerpU A P N T F (A *ᵥ v) :=
  ⟨hv.mulVec_zeroP hA C, hv.swap.mulVec_zeroP hA C.swap, hv.mulVec_sumF hA C,
    hv.mulVec_rowP hA C, hv.swap.mulVec_rowP hA C.swap⟩

/-- (D6) `A² v + A v = 12 v`. -/
theorem sq (hA : IsTarget A) (C : Config A P N T F) (hv : PerpU A P N T F v) :
    A *ᵥ (A *ᵥ v) + A *ᵥ v = (12 : ℤ) • v := by
  funext u
  have h := sum_mul_sum hA v u
  rw [hv.sum_eq_zero hA C] at h
  have h1 : (A *ᵥ (A *ᵥ v)) u = ∑ w, A u w * ∑ z, A w z * v z := rfl
  have h2 : (A *ᵥ v) u = ∑ z, A u z * v z := rfl
  rw [Pi.add_apply, Pi.smul_apply, smul_eq_mul, h1, h2, h]
  ring

end PerpU

/-! ## (D9) The induced subgraph on `T ∪ F` -/

/-- The adjacency operator `X` of the induced subgraph on `T ∪ F` (for disjoint `T`, `F`), acting
on all vectors `V → ℤ`: `indOp A T F u = 1_{T ∪ F} * (A (1_{T ∪ F} * u))`. -/
def indOp (A : Matrix V V ℤ) (T F : Finset V) (u : V → ℤ) : V → ℤ :=
  fun w => (ind T w + ind F w) * ∑ z, A w z * ((ind T z + ind F z) * u z)

/-- The operator `X + 1`, where `X = indOp A T F`. -/
def shift (A : Matrix V V ℤ) (T F : Finset V) (u : V → ℤ) : V → ℤ := indOp A T F u + u

/-- `lineSum A S T a = ∑_{q ∈ S} a q • 1_{nbrIn A T q}`: a combination of the indicator vectors
of the rows (`S = P`) or of the columns (`S = N`). -/
def lineSum (A : Matrix V V ℤ) (S T : Finset V) (a : V → ℤ) : V → ℤ :=
  fun w => ∑ q, ind S q * a q * ind (nbrIn A T q) w

/-- `transfer A S a q = ∑_{p ∈ S, p ~ q} a p`: multiplication by the incidence matrix of the
biplane. -/
def transfer (A : Matrix V V ℤ) (S : Finset V) (a : V → ℤ) : V → ℤ :=
  fun q => ∑ p, ind S p * A q p * a p

theorem indOp_apply (T F : Finset V) (u : V → ℤ) (w : V) :
    indOp A T F u w = (ind T w + ind F w) * ∑ z, A w z * ((ind T z + ind F z) * u z) := rfl

theorem shift_apply (T F : Finset V) (u : V → ℤ) (w : V) :
    shift A T F u w = indOp A T F u w + u w := rfl

theorem lineSum_apply (S T : Finset V) (a : V → ℤ) (w : V) :
    lineSum A S T a w = ∑ q, ind S q * a q * ind (nbrIn A T q) w := rfl

theorem transfer_apply (S : Finset V) (a : V → ℤ) (q : V) :
    transfer A S a q = ∑ p, ind S p * A q p * a p := rfl

theorem indOp_add (T F : Finset V) (u u' : V → ℤ) :
    indOp A T F (u + u') = indOp A T F u + indOp A T F u' := by
  funext w
  simp only [indOp_apply, Pi.add_apply, mul_add, Finset.sum_add_distrib]

theorem indOp_neg (T F : Finset V) (u : V → ℤ) : indOp A T F (-u) = -indOp A T F u := by
  funext w
  simp only [indOp_apply, Pi.neg_apply, mul_neg, Finset.sum_neg_distrib]

theorem indOp_smul (T F : Finset V) (c : ℤ) (u : V → ℤ) :
    indOp A T F (c • u) = c • indOp A T F u := by
  funext w
  simp only [indOp_apply, Pi.smul_apply, smul_eq_mul, Finset.mul_sum]
  exact Finset.sum_congr rfl fun z _ => by ring

theorem shift_add (T F : Finset V) (u u' : V → ℤ) :
    shift A T F (u + u') = shift A T F u + shift A T F u' := by
  unfold shift
  rw [indOp_add]
  abel

theorem shift_neg (T F : Finset V) (u : V → ℤ) : shift A T F (-u) = -shift A T F u := by
  unfold shift
  rw [indOp_neg]
  abel

namespace Config

variable {P N T F : Finset V}

/-- (D9) `X 1_T = 9 1_T + 14 1_F`. -/
theorem indOp_ind_T (hA : IsTarget A) (C : Config A P N T F) :
    indOp A T F (ind T) = (9 : ℤ) • ind T + (14 : ℤ) • ind F := by
  funext w
  have e : ∀ z, A w z * ((ind T z + ind F z) * ind T z) = A w z * ind T z := by
    intro z
    rcases vals C.part z with ⟨a, b, c, d⟩ | ⟨a, b, c, d⟩ | ⟨a, b, c, d⟩ | ⟨a, b, c, d⟩ <;>
      rw [c, d] <;> ring
  have h : indOp A T F (ind T) w = (ind T w + ind F w) * nb A T w := by
    rw [indOp_apply, Finset.sum_congr rfl fun z _ => e z]
    rfl
  rw [h, C.nbT hA, Pi.add_apply, Pi.smul_apply, Pi.smul_apply, smul_eq_mul, smul_eq_mul]
  rcases vals C.part w with ⟨a, b, c, d⟩ | ⟨a, b, c, d⟩ | ⟨a, b, c, d⟩ | ⟨a, b, c, d⟩ <;>
    rw [a, b, c, d] <;> norm_num

/-- (D9) `X 1_F = 3 1_T`. -/
theorem indOp_ind_F (hA : IsTarget A) (C : Config A P N T F) :
    indOp A T F (ind F) = (3 : ℤ) • ind T := by
  funext w
  have e : ∀ z, A w z * ((ind T z + ind F z) * ind F z) = A w z * ind F z := by
    intro z
    rcases vals C.part z with ⟨a, b, c, d⟩ | ⟨a, b, c, d⟩ | ⟨a, b, c, d⟩ | ⟨a, b, c, d⟩ <;>
      rw [c, d] <;> ring
  have h : indOp A T F (ind F) w = (ind T w + ind F w) * nb A F w := by
    rw [indOp_apply, Finset.sum_congr rfl fun z _ => e z]
    rfl
  rw [h, C.nbF hA, Pi.smul_apply, smul_eq_mul]
  rcases vals C.part w with ⟨a, b, c, d⟩ | ⟨a, b, c, d⟩ | ⟨a, b, c, d⟩ | ⟨a, b, c, d⟩ <;>
    rw [c, d] <;> norm_num

/-- (D9) On `span {1_T, 1_F}`, `X² = 9 X + 42`. -/
theorem indOp_indOp_TF (hA : IsTarget A) (C : Config A P N T F) (c d : ℤ) :
    indOp A T F (indOp A T F (c • ind T + d • ind F))
      = (9 : ℤ) • indOp A T F (c • ind T + d • ind F) + (42 : ℤ) • (c • ind T + d • ind F) := by
  have h : indOp A T F (c • ind T + d • ind F) = (9 * c + 3 * d) • ind T + (14 * c) • ind F := by
    rw [indOp_add, indOp_smul, indOp_smul, C.indOp_ind_T hA, C.indOp_ind_F hA]
    funext w
    simp only [Pi.add_apply, Pi.smul_apply, smul_eq_mul]
    ring
  rw [h, indOp_add, indOp_smul, indOp_smul, C.indOp_ind_T hA, C.indOp_ind_F hA]
  funext w
  simp only [Pi.add_apply, Pi.smul_apply, smul_eq_mul]
  ring

/-- The indicator vector of a row is supported on `T`. -/
theorem TF_mul_line (hA : IsTarget A) (C : Config A P N T F) (q z : V) :
    (ind T z + ind F z) * ind (nbrIn A T q) z = ind (nbrIn A T q) z := by
  rw [ind_nbrIn hA]
  rcases vals C.part z with ⟨a, b, c, d⟩ | ⟨a, b, c, d⟩ | ⟨a, b, c, d⟩ | ⟨a, b, c, d⟩ <;>
    rw [c, d] <;> ring

/-- `X` applied to a combination of rows (or columns), in terms of the vectors `A 1_{row q}`. -/
theorem indOp_lineSum_eq (hA : IsTarget A) (C : Config A P N T F) (S : Finset V) (a : V → ℤ)
    (w : V) :
    indOp A T F (lineSum A S T a) w
      = (ind T w + ind F w) * ∑ q, ind S q * a q * nb A (nbrIn A T q) w := by
  show (ind T w + ind F w)
      * ∑ z, A w z * ((ind T z + ind F z) * ∑ q, ind S q * a q * ind (nbrIn A T q) z)
    = (ind T w + ind F w) * ∑ q, ind S q * a q * ∑ z, A w z * ind (nbrIn A T q) z
  congr 1
  have e : ∀ z, A w z * ((ind T z + ind F z) * ∑ q, ind S q * a q * ind (nbrIn A T q) z)
      = ∑ q, ind S q * a q * (A w z * ind (nbrIn A T q) z) := by
    intro z
    rw [Finset.mul_sum, Finset.mul_sum]
    refine Finset.sum_congr rfl fun q _ => ?_
    have := C.TF_mul_line hA q z
    linear_combination (A w z * ind S q * a q) * this
  rw [Finset.sum_congr rfl fun z _ => e z, Finset.sum_comm]
  exact Finset.sum_congr rfl fun q _ => by rw [Finset.mul_sum]

/-- (D6), (D9) The vector `A 1_{row q}` on `T ∪ F`:
`1_{T ∪ F} * A 1_{row q} = 2 1_{T ∪ F} - 1_{row q} - ∑_{b ∈ N, b ~ q} 1_{column b}`. -/
theorem row_formula_TF (hA : IsTarget A) (C : Config A P N T F) {q : V} (hq : q ∈ P) (w : V) :
    (ind T w + ind F w) * nb A (nbrIn A T q) w
      = 2 * (ind T w + ind F w) - ind (nbrIn A T q) w
        - ∑ b, ind N b * A q b * ind (nbrIn A T b) w := by
  have hsum0 : w ∉ T → ∑ b, ind N b * A q b * ind (nbrIn A T b) w = 0 := fun hw =>
    Finset.sum_eq_zero fun b _ => by rw [ind_nbrIn hA, ind_of_not_mem hw]; ring
  rcases C.cases w with h | h | h | h
  · rw [hsum0 h.2.2.1, ind_nbrIn hA, ind_of_not_mem h.2.2.1, ind_of_not_mem h.2.2.2]
    ring
  · rw [hsum0 h.2.2.1, ind_nbrIn hA, ind_of_not_mem h.2.2.1, ind_of_not_mem h.2.2.2]
    ring
  · rw [C.row_formula hA hq w, ite_eq_right (fun e : w = q => h.1 (e ▸ hq)),
      ind_of_not_mem h.2.1, ind_of_mem h.2.2.1, ind_of_not_mem h.2.2.2]
    ring
  · rw [C.row_formula hA hq w, ite_eq_right (fun e : w = q => h.1 (e ▸ hq)),
      ind_of_not_mem h.2.1, ind_of_not_mem h.2.2.1, ind_of_mem h.2.2.2]
    ring

/-- (D9) `X (∑_p a_p 1_{row p}) = -∑_p a_p 1_{row p} - ∑_b (∑_{p ~ b} a_p) 1_{column b}` if
`∑_p a_p = 0`. -/
theorem indOp_lineSum (hA : IsTarget A) (C : Config A P N T F) {a : V → ℤ}
    (ha : ∑ p, ind P p * a p = 0) (w : V) :
    indOp A T F (lineSum A P T a) w
      = -lineSum A P T a w - lineSum A N T (transfer A P a) w := by
  rw [C.indOp_lineSum_eq hA]
  have h2 : ∀ q, (ind T w + ind F w) * (ind P q * a q * nb A (nbrIn A T q) w)
      = 2 * (ind T w + ind F w) * (ind P q * a q) - ind P q * a q * ind (nbrIn A T q) w
        - ∑ b, ind P q * a q * (ind N b * A q b * ind (nbrIn A T b) w) := by
    intro q
    by_cases hq : q ∈ P
    · rw [← Finset.mul_sum]
      have := C.row_formula_TF hA hq w
      linear_combination (ind P q * a q) * this
    · rw [ind_of_not_mem hq]
      simp
  have h3 : ∑ q, ∑ b, ind P q * a q * (ind N b * A q b * ind (nbrIn A T b) w)
      = lineSum A N T (transfer A P a) w := by
    show _ = ∑ b, ind N b * (∑ p, ind P p * A b p * a p) * ind (nbrIn A T b) w
    rw [Finset.sum_comm]
    refine Finset.sum_congr rfl fun b _ => ?_
    rw [Finset.mul_sum, Finset.sum_mul]
    refine Finset.sum_congr rfl fun q _ => ?_
    rw [apply_comm hA q b]
    ring
  rw [Finset.mul_sum, Finset.sum_congr rfl fun q _ => h2 q, Finset.sum_sub_distrib,
    Finset.sum_sub_distrib, ← Finset.mul_sum, ha, h3, lineSum_apply P T a w]
  ring

/-- (D9) The coefficients `transfer A P a` have sum `4 ∑ a` over `N`. -/
theorem sum_transfer (hA : IsTarget A) (C : Config A P N T F) (a : V → ℤ) :
    ∑ b, ind N b * transfer A P a b = 4 * ∑ p, ind P p * a p := by
  simp only [transfer_apply, Finset.mul_sum]
  rw [Finset.sum_comm]
  refine Finset.sum_congr rfl fun p _ => ?_
  by_cases hp : p ∈ P
  · have h : ∑ b, A p b * ind N b = 4 := (C.nb_of_P hA hp).2.1
    have e : ∑ b, ind N b * (ind P p * A b p * a p)
        = (∑ b, A p b * ind N b) * (ind P p * a p) := by
      rw [Finset.sum_mul]
      exact Finset.sum_congr rfl fun b _ => by rw [apply_comm hA b p]; ring
    rw [e, h]
  · rw [ind_of_not_mem hp]
    simp

/-- (D9) Applying the incidence matrix of the biplane and its transpose:
`M Mᵀ = 2 + 2 J`. -/
theorem transfer_transfer (hA : IsTarget A) (C : Config A P N T F) (a : V → ℤ) {p : V}
    (hp : p ∈ P) :
    transfer A N (transfer A P a) p = 2 * a p + 2 * ∑ p', ind P p' * a p' := by
  have e1 : transfer A N (transfer A P a) p = ∑ p', ind P p' * a p' * cn A N p p' := by
    simp only [transfer_apply, cn, Finset.mul_sum]
    rw [Finset.sum_comm]
    exact Finset.sum_congr rfl fun p' _ => Finset.sum_congr rfl fun b _ => by ring
  have e2 : ∀ p', ind P p' * a p' * cn A N p p'
      = 2 * (ind P p' * a p') + if p = p' then 2 * a p' else 0 := by
    intro p'
    by_cases hp' : p' ∈ P
    · by_cases hne : p = p'
      · rw [ite_eq_left hne, ← hne, cn_self hA, (C.nb_of_P hA hp).2.1, ind_of_mem hp]
        ring
      · rw [ite_eq_right hne, C.swap.cn_P_of_N hA hp hp' hne]
        ring
    · rw [ind_of_not_mem hp', ite_eq_right (fun h : p = p' => hp' (h ▸ hp))]
      ring
  rw [e1, Finset.sum_congr rfl fun p' _ => e2 p', Finset.sum_add_distrib, Finset.sum_ite_eq,
    ← Finset.mul_sum, ite_eq_left (Finset.mem_univ p)]
  ring

theorem lineSum_transfer_transfer (hA : IsTarget A) (C : Config A P N T F) {a : V → ℤ}
    (ha : ∑ p, ind P p * a p = 0) :
    lineSum A P T (transfer A N (transfer A P a)) = (2 : ℤ) • lineSum A P T a := by
  funext w
  rw [Pi.smul_apply, smul_eq_mul, lineSum_apply, lineSum_apply, Finset.mul_sum]
  refine Finset.sum_congr rfl fun q _ => ?_
  by_cases hq : q ∈ P
  · rw [C.transfer_transfer hA a hq, ha]
    ring
  · rw [ind_of_not_mem hq]
    ring

/-- (D9) `(X + 1) (∑_p a_p 1_{row p}) = -∑_b (∑_{p ~ b} a_p) 1_{column b}` if `∑_p a_p = 0`. -/
theorem shift_lineSum (hA : IsTarget A) (C : Config A P N T F) {a : V → ℤ}
    (ha : ∑ p, ind P p * a p = 0) :
    shift A T F (lineSum A P T a) = -lineSum A N T (transfer A P a) := by
  funext w
  rw [shift_apply, C.indOp_lineSum hA ha, Pi.neg_apply]
  ring

/-- (D9) `(X + 1)² = 2` on the combinations of rows with coefficient sum 0. -/
theorem shift_shift_lineSum (hA : IsTarget A) (C : Config A P N T F) {a : V → ℤ}
    (ha : ∑ p, ind P p * a p = 0) :
    shift A T F (shift A T F (lineSum A P T a)) = (2 : ℤ) • lineSum A P T a := by
  have hb : ∑ b, ind N b * transfer A P a b = 0 := by
    rw [C.sum_transfer hA, ha]
    norm_num
  rw [C.shift_lineSum hA ha, shift_neg, C.swap.shift_lineSum hA hb, neg_neg,
    C.lineSum_transfer_transfer hA ha]

end Config

/-! ## The configuration of a norm-14 vector -/

variable {x : V → ℤ}

/-- `|Fset A x| = 15`; the number of vertices need not be assumed. -/
theorem card_Fset' (hA : IsTarget A) (hx : A *ᵥ x = (-4 : ℤ) • x) (h14 : x ⬝ᵥ x = 14) :
    (Fset A x).card = 15 := by
  have h := (config hA hx h14).cardF' hA
  rw [sum_ind] at h
  exact_mod_cast h

/-- The graph has 99 vertices. -/
theorem card_vertices_of_norm (hA : IsTarget A) (hx : A *ᵥ x = (-4 : ℤ) • x)
    (h14 : x ⬝ᵥ x = 14) : Fintype.card V = 99 := by
  obtain ⟨p, -⟩ : (Splus x).Nonempty :=
    Finset.card_pos.mp (by rw [card_Splus hA hx h14]; norm_num)
  exact card_vertices hA p

/-! ### (D1) The Fano plane -/

/-- **(D1)** Every `B ∈ Sminus x` has exactly 3 non-neighbours in `Splus x`: every line of the
Fano plane has 3 points. -/
theorem fano_line_card (hA : IsTarget A) (hx : A *ᵥ x = (-4 : ℤ) • x) (h14 : x ⬝ᵥ x = 14)
    {B : V} (hB : B ∈ Sminus x) : ((Splus x).filter fun p => A B p = 0).card = 3 :=
  (config hA hx h14).card_nonadj_P hA hB

/-- **(D1)** Every `p ∈ Splus x` has exactly 3 non-neighbours in `Sminus x`: every point of the
Fano plane lies on 3 lines. -/
theorem fano_point_card (hA : IsTarget A) (hx : A *ᵥ x = (-4 : ℤ) • x) (h14 : x ⬝ᵥ x = 14)
    {p : V} (hp : p ∈ Splus x) : ((Sminus x).filter fun B => A p B = 0).card = 3 :=
  (config hA hx h14).swap.card_nonadj_P hA hp

/-- **(D1)** For distinct `B, B' ∈ Sminus x` exactly one `p ∈ Splus x` is adjacent to neither:
two lines of the Fano plane meet in exactly one point. -/
theorem fano_lines_meet_card (hA : IsTarget A) (hx : A *ᵥ x = (-4 : ℤ) • x)
    (h14 : x ⬝ᵥ x = 14) {B B' : V} (hB : B ∈ Sminus x) (hB' : B' ∈ Sminus x) (hne : B ≠ B') :
    ((Splus x).filter fun p => A B p = 0 ∧ A B' p = 0).card = 1 :=
  (config hA hx h14).card_nonadj_P_P hA hB hB' hne

/-- **(D1)** For distinct `p, p' ∈ Splus x` exactly one `B ∈ Sminus x` is adjacent to neither:
two points of the Fano plane lie on exactly one line. -/
theorem fano_points_join_card (hA : IsTarget A) (hx : A *ᵥ x = (-4 : ℤ) • x)
    (h14 : x ⬝ᵥ x = 14) {p p' : V} (hp : p ∈ Splus x) (hp' : p' ∈ Splus x) (hne : p ≠ p') :
    ((Sminus x).filter fun B => A p B = 0 ∧ A p' B = 0).card = 1 :=
  (config hA hx h14).swap.card_nonadj_P_P hA hp hp' hne

/-- **(D1)**, `∃!` form of `fano_lines_meet_card`. -/
theorem fano_lines_meet (hA : IsTarget A) (hx : A *ᵥ x = (-4 : ℤ) • x) (h14 : x ⬝ᵥ x = 14)
    {B B' : V} (hB : B ∈ Sminus x) (hB' : B' ∈ Sminus x) (hne : B ≠ B') :
    ∃! p, p ∈ Splus x ∧ A B p = 0 ∧ A B' p = 0 :=
  existsUnique_of_card_filter_eq_one _ _ (fano_lines_meet_card hA hx h14 hB hB' hne)

/-- **(D1)**, `∃!` form of `fano_points_join_card`. -/
theorem fano_points_join (hA : IsTarget A) (hx : A *ᵥ x = (-4 : ℤ) • x) (h14 : x ⬝ᵥ x = 14)
    {p p' : V} (hp : p ∈ Splus x) (hp' : p' ∈ Splus x) (hne : p ≠ p') :
    ∃! B, B ∈ Sminus x ∧ A p B = 0 ∧ A p' B = 0 :=
  existsUnique_of_card_filter_eq_one _ _ (fano_points_join_card hA hx h14 hp hp' hne)

/-! ### (D2) The neighbourhood of a vertex of `Fset A x` -/

/-- **(D2)** Let `t` be a neighbour of `f ∈ Fset A x`.  Then `t` has exactly one neighbour among
the neighbours of `f` (`λ = 1`), and all neighbours of `f` lie in `Tset A x`. -/
theorem F_nbr_unique_nbr (hA : IsTarget A) (hx : A *ᵥ x = (-4 : ℤ) • x) (h14 : x ⬝ᵥ x = 14)
    {f t : V} (hf : f ∈ Fset A x) (ht : A f t = 1) :
    nb A (nbrIn A (Tset A x) f) t = 1 ∧ (∃! t', A f t' = 1 ∧ A t t' = 1) ∧
      ∀ t', A f t' = 1 → t' ∈ Tset A x := by
  have C := config hA hx h14
  have h1 := C.nb_nbrs_of_F hA hf ht
  refine ⟨h1, ?_, fun t' ht' => C.F_nbr_mem_T hA hf ht'⟩
  have h2 : (nbrIn A (nbrIn A (Tset A x) f) t).card = 1 := by
    have := nb_eq_card hA (nbrIn A (Tset A x) f) t
    omega
  obtain ⟨t', ht', huniq⟩ := existsUnique_of_card_filter_eq_one _ _ h2
  refine ⟨t', ⟨(mem_nbrIn.mp ht'.1).2, ht'.2⟩, fun y hy => huniq y ⟨?_, hy.2⟩⟩
  exact mem_nbrIn.mpr ⟨C.F_nbr_mem_T hA hf hy.1, hy.1⟩

/-- **(D2)** The 14 neighbours of `f ∈ Fset A x` carry exactly `14 = 2 * 7` ordered adjacent
pairs: the neighbourhood of `f` is a perfect matching of 7 edges. -/
theorem card_edges_F_nbrs (hA : IsTarget A) (hx : A *ᵥ x = (-4 : ℤ) • x) (h14 : x ⬝ᵥ x = 14)
    {f : V} (hf : f ∈ Fset A x) :
    (Finset.univ.filter fun t => A f t = 1).card = 14 ∧
    (((Finset.univ.filter fun t => A f t = 1) ×ˢ (Finset.univ.filter fun t => A f t = 1)).filter
      fun e : V × V => A e.1 e.2 = 1).card = 2 * 7 := by
  have C := config hA hx h14
  rw [← C.nbrIn_T_of_F hA hf]
  have h1 := nb_eq_card hA (Tset A x) f
  rw [(C.nb_of_F hA hf).2.2.1] at h1
  have h2 := card_edges hA (nbrIn A (Tset A x) f) (nbrIn A (Tset A x) f)
  rw [C.sum_F_nbrs hA hf] at h2
  exact ⟨by exact_mod_cast h1.symm, by exact_mod_cast h2⟩

/-! ### (D3) Edges inside `Tset A x` by the class of the common neighbour -/

/-- **(D3)** `42 = 2 * 21` ordered adjacent pairs of `Tset A x` have their common neighbour in
`Splus x` (they are the adjacent pairs inside the 7 rows). -/
theorem card_edges_T_T_plus (hA : IsTarget A) (hx : A *ᵥ x = (-4 : ℤ) • x)
    (h14 : x ⬝ᵥ x = 14) :
    ((Tset A x ×ˢ Tset A x).filter fun e : V × V =>
      A e.1 e.2 = 1 ∧ ∃ z ∈ Splus x, A e.1 z = 1 ∧ A z e.2 = 1).card = 2 * 21 := by
  have h := card_adj_cn hA (Tset A x) (Splus x)
  rw [(config hA hx h14).sum_adj_cn_P hA] at h
  exact_mod_cast h

/-- **(D3)** `42 = 2 * 21` ordered adjacent pairs of `Tset A x` have their common neighbour in
`Sminus x` (they are the adjacent pairs inside the 7 columns). -/
theorem card_edges_T_T_minus (hA : IsTarget A) (hx : A *ᵥ x = (-4 : ℤ) • x)
    (h14 : x ⬝ᵥ x = 14) :
    ((Tset A x ×ˢ Tset A x).filter fun e : V × V =>
      A e.1 e.2 = 1 ∧ ∃ z ∈ Sminus x, A e.1 z = 1 ∧ A z e.2 = 1).card = 2 * 21 := by
  have h := card_adj_cn hA (Tset A x) (Sminus x)
  rw [(config hA hx h14).swap.sum_adj_cn_P hA] at h
  exact_mod_cast h

/-- **(D3)** `210 = 2 * 105` ordered adjacent pairs of `Tset A x` have their common neighbour in
`Fset A x` (`15 * 14`, by (D2)). -/
theorem card_edges_T_T_F (hA : IsTarget A) (hx : A *ᵥ x = (-4 : ℤ) • x) (h14 : x ⬝ᵥ x = 14) :
    ((Tset A x ×ˢ Tset A x).filter fun e : V × V =>
      A e.1 e.2 = 1 ∧ ∃ z ∈ Fset A x, A e.1 z = 1 ∧ A z e.2 = 1).card = 2 * 105 := by
  have h := card_adj_cn hA (Tset A x) (Fset A x)
  rw [(config hA hx h14).sum_adj_cn_F hA] at h
  exact_mod_cast h

/-- **(D3)** `336 = 2 * 168` ordered adjacent pairs of `Tset A x` have their common neighbour in
`Tset A x` (`630 = 42 + 42 + 210 + 336`). -/
theorem card_edges_T_T_T (hA : IsTarget A) (hx : A *ᵥ x = (-4 : ℤ) • x) (h14 : x ⬝ᵥ x = 14) :
    ((Tset A x ×ˢ Tset A x).filter fun e : V × V =>
      A e.1 e.2 = 1 ∧ ∃ z ∈ Tset A x, A e.1 z = 1 ∧ A z e.2 = 1).card = 2 * 168 := by
  have h := card_adj_cn hA (Tset A x) (Tset A x)
  rw [(config hA hx h14).sum_adj_cn_T hA] at h
  exact_mod_cast h

/-! ### (D4) Triangles inside `Tset A x` -/

/-- **(D4)** There are `336 = 6 * 56` ordered triples of pairwise adjacent vertices of
`Tset A x`, i.e. 56 triangles inside `Tset A x`. -/
theorem card_triangles_T (hA : IsTarget A) (hx : A *ᵥ x = (-4 : ℤ) • x) (h14 : x ⬝ᵥ x = 14) :
    ((Tset A x ×ˢ Tset A x ×ˢ Tset A x).filter fun e : V × V × V =>
      A e.1 e.2.1 = 1 ∧ A e.2.1 e.2.2 = 1 ∧ A e.2.2 e.1 = 1).card = 6 * 56 := by
  have h := card_triangles hA (Tset A x)
  rw [(config hA hx h14).sum_adj_cn_T hA] at h
  exact_mod_cast h

/-! ### (D5) Pairs of vertices of a row or column -/

/-- **(D5)** A row (`q ∈ Splus x`) or column (`q ∈ Sminus x`) has `90 = 10 * 9` ordered pairs of
distinct vertices (6 of them are adjacent, `card_edges_line`). -/
theorem card_line_offDiag (hA : IsTarget A) (hx : A *ᵥ x = (-4 : ℤ) • x) (h14 : x ⬝ᵥ x = 14)
    {q : V} (hq : q ∈ Splus x ∨ q ∈ Sminus x) :
    ((nbrIn A (Tset A x) q ×ˢ nbrIn A (Tset A x) q).filter
      fun e : V × V => e.1 ≠ e.2).card = 90 := by
  have e : ((nbrIn A (Tset A x) q ×ˢ nbrIn A (Tset A x) q).filter
      fun e : V × V => e.1 ≠ e.2) = (nbrIn A (Tset A x) q).offDiag := by
    ext e
    rw [Finset.mem_filter, Finset.mem_product, Finset.mem_offDiag, and_assoc]
  rw [e, Finset.offDiag_card, card_line hA hx h14 hq]

/-- **(D5)** Two distinct non-adjacent vertices `t, t'` of the row or column of `q` have exactly
2 common neighbours: `q` and exactly one further vertex. -/
theorem line_pair_common (hA : IsTarget A) {T : Finset V} {q t t' : V} (ht : t ∈ nbrIn A T q)
    (ht' : t' ∈ nbrIn A T q) (hne : t ≠ t') (hna : A t t' = 0) :
    ∑ z, A t z * A z t' = 2 ∧ A t q = 1 ∧ A q t' = 1 ∧
      ∃! z, z ≠ q ∧ A t z = 1 ∧ A z t' = 1 := by
  have h2 : ∑ z, A t z * A z t' = 2 := by
    rw [sq_apply hA, ite_eq_right hne, hna]
    norm_num
  have h3 : A t q = 1 := by
    rw [apply_comm hA t q]
    exact (mem_nbrIn.mp ht).2
  have h4 : A q t' = 1 := (mem_nbrIn.mp ht').2
  refine ⟨h2, h3, h4, ?_⟩
  have h5 : (((Finset.univ.erase q).filter fun z => A t z = 1 ∧ A z t' = 1).card : ℤ)
      = ∑ z ∈ Finset.univ.erase q, A t z * A z t' :=
    card_filter_of_forall _ _ _ fun z _ => by
      rcases hA.entries t z with h | h <;> rcases hA.entries z t' with h' | h' <;> simp [h, h']
  rw [Finset.sum_erase_eq_sub (Finset.mem_univ q), h2, h3, h4] at h5
  have h6 : ((Finset.univ.erase q).filter fun z => A t z = 1 ∧ A z t' = 1).card = 1 := by
    omega
  obtain ⟨z, hz, huniq⟩ := existsUnique_of_card_filter_eq_one _ _ h6
  exact ⟨z, ⟨(Finset.mem_erase.mp hz.1).1, hz.2⟩,
    fun y hy => huniq y ⟨Finset.mem_erase.mpr ⟨hy.1, Finset.mem_univ y⟩, hy.2⟩⟩

/-- **(D5)** Two distinct vertices `t, t'` of the row of `p ∈ Splus x` have exactly one common
neighbour in `Splus x` (namely `p`), and `1 - A t t'` further common neighbours, distributed over
`Sminus x`, `Tset A x`, `Fset A x`. -/
theorem row_pair_cn (hA : IsTarget A) (hx : A *ᵥ x = (-4 : ℤ) • x) (h14 : x ⬝ᵥ x = 14)
    {p t t' : V} (hp : p ∈ Splus x) (ht : t ∈ nbrIn A (Tset A x) p)
    (ht' : t' ∈ nbrIn A (Tset A x) p) (hne : t ≠ t') :
    cn A (Splus x) t t' = 1 ∧
      cn A (Sminus x) t t' + cn A (Tset A x) t t' + cn A (Fset A x) t t' = 1 - A t t' := by
  obtain ⟨h1, h2⟩ := (config hA hx h14).row_pair hA hp ht ht'
  rw [ite_eq_right hne] at h2
  exact ⟨h1, by linarith⟩

/-- **(D5)** Two distinct vertices `t, t'` of the column of `B ∈ Sminus x` have exactly one
common neighbour in `Sminus x` (namely `B`), and `1 - A t t'` further common neighbours,
distributed over `Splus x`, `Tset A x`, `Fset A x`. -/
theorem col_pair_cn (hA : IsTarget A) (hx : A *ᵥ x = (-4 : ℤ) • x) (h14 : x ⬝ᵥ x = 14)
    {B t t' : V} (hB : B ∈ Sminus x) (ht : t ∈ nbrIn A (Tset A x) B)
    (ht' : t' ∈ nbrIn A (Tset A x) B) (hne : t ≠ t') :
    cn A (Sminus x) t t' = 1 ∧
      cn A (Splus x) t t' + cn A (Tset A x) t t' + cn A (Fset A x) t t' = 1 - A t t' := by
  obtain ⟨h1, h2⟩ := (config hA hx h14).swap.row_pair hA hB ht ht'
  rw [ite_eq_right hne] at h2
  exact ⟨h1, by linarith⟩

/-- **(D5)** Let `R` be the row of `p ∈ Splus x`.  Of the 90 ordered pairs of distinct vertices
of `R`, 6 are adjacent (`card_edges_line`); for the 84 non-adjacent ones the second common
neighbour (the first one is `p`, see `line_pair_common`) lies in `Sminus x` for 6 pairs, in
`Fset A x` for 30 pairs and in `Tset A x` for 48 pairs. -/
theorem card_row_pairs (hA : IsTarget A) (hx : A *ᵥ x = (-4 : ℤ) • x) (h14 : x ⬝ᵥ x = 14)
    {p : V} (hp : p ∈ Splus x) :
    ((nbrIn A (Tset A x) p ×ˢ nbrIn A (Tset A x) p).filter fun e : V × V =>
      e.1 ≠ e.2 ∧ A e.1 e.2 = 0 ∧ ∃ z ∈ Sminus x, A e.1 z = 1 ∧ A z e.2 = 1).card = 6 ∧
    ((nbrIn A (Tset A x) p ×ˢ nbrIn A (Tset A x) p).filter fun e : V × V =>
      e.1 ≠ e.2 ∧ A e.1 e.2 = 0 ∧ ∃ z ∈ Fset A x, A e.1 z = 1 ∧ A z e.2 = 1).card = 30 ∧
    ((nbrIn A (Tset A x) p ×ˢ nbrIn A (Tset A x) p).filter fun e : V × V =>
      e.1 ≠ e.2 ∧ A e.1 e.2 = 0 ∧ ∃ z ∈ Tset A x, A e.1 z = 1 ∧ A z e.2 = 1).card = 48 :=
  (config hA hx h14).card_row_pairs hA hp

/-- **(D5)** Let `R` be the column of `B ∈ Sminus x`.  Of the 90 ordered pairs of distinct
vertices of `R`, 6 are adjacent; for the 84 non-adjacent ones the second common neighbour (the
first one is `B`) lies in `Splus x` for 6 pairs, in `Fset A x` for 30 pairs and in `Tset A x` for
48 pairs. -/
theorem card_col_pairs (hA : IsTarget A) (hx : A *ᵥ x = (-4 : ℤ) • x) (h14 : x ⬝ᵥ x = 14)
    {B : V} (hB : B ∈ Sminus x) :
    ((nbrIn A (Tset A x) B ×ˢ nbrIn A (Tset A x) B).filter fun e : V × V =>
      e.1 ≠ e.2 ∧ A e.1 e.2 = 0 ∧ ∃ z ∈ Splus x, A e.1 z = 1 ∧ A z e.2 = 1).card = 6 ∧
    ((nbrIn A (Tset A x) B ×ˢ nbrIn A (Tset A x) B).filter fun e : V × V =>
      e.1 ≠ e.2 ∧ A e.1 e.2 = 0 ∧ ∃ z ∈ Fset A x, A e.1 z = 1 ∧ A z e.2 = 1).card = 30 ∧
    ((nbrIn A (Tset A x) B ×ˢ nbrIn A (Tset A x) B).filter fun e : V × V =>
      e.1 ≠ e.2 ∧ A e.1 e.2 = 0 ∧ ∃ z ∈ Tset A x, A e.1 z = 1 ∧ A z e.2 = 1).card = 48 :=
  (config hA hx h14).swap.card_row_pairs hA hB

/-! ### (D6) `A 1_{row q}` and the invariance of the orthogonal complement of `U` -/

/-- **(D6)** The vector `A 1_{row q}` for `q ∈ Splus x` (recall `A *ᵥ ind s = nb A s`,
`mulVec_ind`): for every vertex `w`,
`(A 1_{row q}) w = 10 [w = q] + (2 - A q w) 1_{S₋} w + 2 1_T w + 2 1_F w - 1_{row q} w
  - ∑_{B ∈ S₋, B ~ q} 1_{column B} w`.
On `Tset A x ∪ Fset A x` this is `2 1_T + 2 1_F - 1_{row q} - ∑_{B ∈ S₋, B ~ q} 1_{column B}`. -/
theorem nb_row_formula (hA : IsTarget A) (hx : A *ᵥ x = (-4 : ℤ) • x) (h14 : x ⬝ᵥ x = 14)
    {q : V} (hq : q ∈ Splus x) (w : V) :
    nb A (nbrIn A (Tset A x) q) w
      = 10 * (if w = q then 1 else 0) + (2 - A q w) * ind (Sminus x) w
        + 2 * ind (Tset A x) w + 2 * ind (Fset A x) w - ind (nbrIn A (Tset A x) q) w
        - ∑ B, ind (Sminus x) B * A q B * ind (nbrIn A (Tset A x) B) w :=
  (config hA hx h14).row_formula hA hq w

/-- **(D6)** The vector `A 1_{column q}` for `q ∈ Sminus x`: for every vertex `w`,
`(A 1_{column q}) w = 10 [w = q] + (2 - A q w) 1_{S₊} w + 2 1_T w + 2 1_F w - 1_{column q} w
  - ∑_{p ∈ S₊, p ~ q} 1_{row p} w`. -/
theorem nb_col_formula (hA : IsTarget A) (hx : A *ᵥ x = (-4 : ℤ) • x) (h14 : x ⬝ᵥ x = 14)
    {q : V} (hq : q ∈ Sminus x) (w : V) :
    nb A (nbrIn A (Tset A x) q) w
      = 10 * (if w = q then 1 else 0) + (2 - A q w) * ind (Splus x) w
        + 2 * ind (Tset A x) w + 2 * ind (Fset A x) w - ind (nbrIn A (Tset A x) q) w
        - ∑ p, ind (Splus x) p * A q p * ind (nbrIn A (Tset A x) p) w :=
  (config hA hx h14).swap.row_formula hA hq w

/-- **(D6)** Let `v` vanish on `Splus x ∪ Sminus x` and be orthogonal to `1_F` and to the
indicator vectors of all rows and columns (`PerpU`, see `perpU_iff`).  Then `A *ᵥ v` has the same
properties. -/
theorem perpU_mulVec (hA : IsTarget A) (hx : A *ᵥ x = (-4 : ℤ) • x) (h14 : x ⬝ᵥ x = 14)
    {v : V → ℤ} (hv : PerpU A (Splus x) (Sminus x) (Tset A x) (Fset A x) v) :
    PerpU A (Splus x) (Sminus x) (Tset A x) (Fset A x) (A *ᵥ v) :=
  hv.mulVec hA (config hA hx h14)

/-- **(D6)** On the vectors satisfying `PerpU`, `A² + A = 12`: such a vector is orthogonal to the
all-ones vector (`perpU_sum_eq_zero`), so the term `2 J` of `A² = 12 - A + 2 J` vanishes. -/
theorem perpU_sq (hA : IsTarget A) (hx : A *ᵥ x = (-4 : ℤ) • x) (h14 : x ⬝ᵥ x = 14)
    {v : V → ℤ} (hv : PerpU A (Splus x) (Sminus x) (Tset A x) (Fset A x) v) :
    A *ᵥ (A *ᵥ v) + A *ᵥ v = (12 : ℤ) • v :=
  hv.sq hA (config hA hx h14)

/-- **(D6)** A vector satisfying `PerpU` has coordinate sum 0 and is orthogonal to `1_T`. -/
theorem perpU_sum_eq_zero (hA : IsTarget A) (hx : A *ᵥ x = (-4 : ℤ) • x) (h14 : x ⬝ᵥ x = 14)
    {v : V → ℤ} (hv : PerpU A (Splus x) (Sminus x) (Tset A x) (Fset A x) v) :
    ∑ u, v u = 0 ∧ ∑ u ∈ Tset A x, v u = 0 :=
  ⟨hv.sum_eq_zero hA (config hA hx h14), hv.sumT hA (config hA hx h14)⟩

/-! ### (D7) Edges inside `Tset A x ∪ Fset A x` -/

/-- **(D7)** There are `1050 = 630 + 2 * 210` ordered adjacent pairs inside
`Tset A x ∪ Fset A x` (the trace of the square of the adjacency matrix of the induced
subgraph). -/
theorem card_edges_TF_TF (hA : IsTarget A) (hx : A *ᵥ x = (-4 : ℤ) • x) (h14 : x ⬝ᵥ x = 14) :
    (((Tset A x ∪ Fset A x) ×ˢ (Tset A x ∪ Fset A x)).filter
      fun e : V × V => A e.1 e.2 = 1).card = 1050 := by
  have h := card_edges hA (Tset A x ∪ Fset A x) (Tset A x ∪ Fset A x)
  rw [(config hA hx h14).sum_TF_nb_TF hA] at h
  exact_mod_cast h

/-! ### (D8) The quotient matrix -/

/-- The quotient matrix of the equitable partition
`(Splus x, Sminus x, Tset A x, Fset A x)`. -/
def quotientMatrix : Matrix (Fin 4) (Fin 4) ℤ :=
  !![0, 4, 10, 0; 4, 0, 10, 0; 1, 1, 9, 3; 0, 0, 14, 0]

/-- The four parts of the partition. -/
def part (A : Matrix V V ℤ) (x : V → ℤ) : Fin 4 → Finset V :=
  ![Splus x, Sminus x, Tset A x, Fset A x]

/-- **(D8)** `quotientMatrix` is the quotient matrix: a vertex of the `i`-th part has
`quotientMatrix i j` neighbours in the `j`-th part. -/
theorem quotientMatrix_spec (hA : IsTarget A) (hx : A *ᵥ x = (-4 : ℤ) • x) (h14 : x ⬝ᵥ x = 14)
    (i j : Fin 4) {u : V} (hu : u ∈ part A x i) : nb A (part A x j) u = quotientMatrix i j := by
  obtain ⟨h1, h2, h3, h4⟩ := equitable_partition hA hx h14 u
  fin_cases i
  · obtain ⟨a, b, c, d⟩ := h1 hu
    fin_cases j
    · exact a
    · exact b
    · exact c
    · exact d
  · obtain ⟨a, b, c, d⟩ := h2 hu
    fin_cases j
    · exact a
    · exact b
    · exact c
    · exact d
  · obtain ⟨a, b, c, d⟩ := h3 hu
    fin_cases j
    · exact a
    · exact b
    · exact c
    · exact d
  · obtain ⟨a, b, c, d⟩ := h4 hu
    fin_cases j
    · exact a
    · exact b
    · exact c
    · exact d

/-- **(D8)** The quotient matrix is annihilated by `(t - 14) (t - 3) (t + 4)`. -/
theorem quotientMatrix_annihilator :
    (quotientMatrix - 14) * (quotientMatrix - 3) * (quotientMatrix + 4) = 0 := by
  decide

/-- **(D8)** The trace of the quotient matrix is `9 = 14 + 3 - 4 - 4`, so its eigenvalues are
`14, 3, -4, -4`. -/
theorem quotientMatrix_trace : quotientMatrix.trace = 9 := by
  decide

/-- **(D8)** The determinant of the quotient matrix is `672 = 14 * 3 * (-4) * (-4)`. -/
theorem quotientMatrix_det : quotientMatrix.det = 672 := by
  decide

/-! ### (D9) The induced subgraph on `Tset A x ∪ Fset A x` -/

/-- **(D9)** The adjacency operator `X = indOp A (Tset A x) (Fset A x)` of the induced subgraph
on `Tset A x ∪ Fset A x` maps `1_T` to `9 1_T + 14 1_F` and `1_F` to `3 1_T`: on
`span {1_T, 1_F}` it acts by `tfMatrix = [[9, 3], [14, 0]]`. -/
theorem indOp_ind_T_F (hA : IsTarget A) (hx : A *ᵥ x = (-4 : ℤ) • x) (h14 : x ⬝ᵥ x = 14) :
    indOp A (Tset A x) (Fset A x) (ind (Tset A x))
        = (9 : ℤ) • ind (Tset A x) + (14 : ℤ) • ind (Fset A x) ∧
      indOp A (Tset A x) (Fset A x) (ind (Fset A x)) = (3 : ℤ) • ind (Tset A x) :=
  ⟨(config hA hx h14).indOp_ind_T hA, (config hA hx h14).indOp_ind_F hA⟩

/-- **(D9)** On `span {1_T, 1_F}` the operator `X` satisfies `X² = 9 X + 42` (eigenvalues
`(9 ± √249) / 2`). -/
theorem indOp_indOp_TF (hA : IsTarget A) (hx : A *ᵥ x = (-4 : ℤ) • x) (h14 : x ⬝ᵥ x = 14)
    (c d : ℤ) :
    indOp A (Tset A x) (Fset A x)
        (indOp A (Tset A x) (Fset A x) (c • ind (Tset A x) + d • ind (Fset A x)))
      = (9 : ℤ) • indOp A (Tset A x) (Fset A x) (c • ind (Tset A x) + d • ind (Fset A x))
        + (42 : ℤ) • (c • ind (Tset A x) + d • ind (Fset A x)) :=
  (config hA hx h14).indOp_indOp_TF hA c d

/-- The matrix of `X` on `span {1_T, 1_F}`. -/
def tfMatrix : Matrix (Fin 2) (Fin 2) ℤ := !![9, 3; 14, 0]

/-- **(D9)** `tfMatrix` is a root of `t² - 9 t - 42`. -/
theorem tfMatrix_annihilator : tfMatrix * tfMatrix - 9 * tfMatrix - 42 = 0 := by
  decide

/-- **(D9)** `X` on a combination of rows with coefficient sum 0:
`X (∑_p a_p 1_{row p}) = -∑_p a_p 1_{row p} - ∑_B (∑_{p ~ B} a_p) 1_{column B}`. -/
theorem indOp_lineSum_plus (hA : IsTarget A) (hx : A *ᵥ x = (-4 : ℤ) • x) (h14 : x ⬝ᵥ x = 14)
    {a : V → ℤ} (ha : ∑ p ∈ Splus x, a p = 0) :
    indOp A (Tset A x) (Fset A x) (lineSum A (Splus x) (Tset A x) a)
      = -lineSum A (Splus x) (Tset A x) a
        - lineSum A (Sminus x) (Tset A x) (transfer A (Splus x) a) := by
  rw [← sum_ind_mul] at ha
  funext w
  exact (config hA hx h14).indOp_lineSum hA ha w

/-- **(D9)** `X` on a combination of columns with coefficient sum 0:
`X (∑_B b_B 1_{column B}) = -∑_B b_B 1_{column B} - ∑_p (∑_{B ~ p} b_B) 1_{row p}`. -/
theorem indOp_lineSum_minus (hA : IsTarget A) (hx : A *ᵥ x = (-4 : ℤ) • x) (h14 : x ⬝ᵥ x = 14)
    {b : V → ℤ} (hb : ∑ B ∈ Sminus x, b B = 0) :
    indOp A (Tset A x) (Fset A x) (lineSum A (Sminus x) (Tset A x) b)
      = -lineSum A (Sminus x) (Tset A x) b
        - lineSum A (Splus x) (Tset A x) (transfer A (Sminus x) b) := by
  rw [← sum_ind_mul] at hb
  funext w
  exact (config hA hx h14).swap.indOp_lineSum hA hb w

/-- **(D9)** The transferred coefficients have sum 0 again, and transferring twice multiplies the
coefficients by 2 (`M Mᵀ = 2 + 2 J` for the incidence matrix `M` of the biplane). -/
theorem transfer_facts (hA : IsTarget A) (hx : A *ᵥ x = (-4 : ℤ) • x) (h14 : x ⬝ᵥ x = 14)
    {a : V → ℤ} (ha : ∑ p ∈ Splus x, a p = 0) :
    ∑ B ∈ Sminus x, transfer A (Splus x) a B = 0 ∧
      ∀ p ∈ Splus x, transfer A (Sminus x) (transfer A (Splus x) a) p = 2 * a p := by
  have C := config hA hx h14
  rw [← sum_ind_mul] at ha
  refine ⟨?_, fun p hp => ?_⟩
  · rw [← sum_ind_mul, C.sum_transfer hA, ha]
    norm_num
  · rw [C.transfer_transfer hA a hp, ha]
    ring

/-- **(D9)** With `X` the adjacency operator of the induced subgraph on `Tset A x ∪ Fset A x`
and `shift = X + 1`: on the combinations `∑_p a_p 1_{row p} + ∑_B b_B 1_{column B}` with
`∑ a = ∑ b = 0` we have `(X + 1)² = 2` (eigenvalues `-1 ± √2` of `X`). -/
theorem shift_shift_lineSum (hA : IsTarget A) (hx : A *ᵥ x = (-4 : ℤ) • x) (h14 : x ⬝ᵥ x = 14)
    {a b : V → ℤ} (ha : ∑ p ∈ Splus x, a p = 0) (hb : ∑ B ∈ Sminus x, b B = 0) :
    shift A (Tset A x) (Fset A x) (shift A (Tset A x) (Fset A x)
        (lineSum A (Splus x) (Tset A x) a + lineSum A (Sminus x) (Tset A x) b))
      = (2 : ℤ) • (lineSum A (Splus x) (Tset A x) a + lineSum A (Sminus x) (Tset A x) b) := by
  have C := config hA hx h14
  rw [← sum_ind_mul] at ha hb
  rw [shift_add, shift_add, C.shift_shift_lineSum hA ha, C.swap.shift_shift_lineSum hA hb,
    smul_add]

end Conway99d

#print axioms Conway99d.card_vertices
#print axioms Conway99d.card_Fset'
#print axioms Conway99d.fano_line_card
#print axioms Conway99d.fano_point_card
#print axioms Conway99d.fano_lines_meet_card
#print axioms Conway99d.fano_points_join_card
#print axioms Conway99d.fano_lines_meet
#print axioms Conway99d.fano_points_join
#print axioms Conway99d.F_nbr_unique_nbr
#print axioms Conway99d.card_edges_F_nbrs
#print axioms Conway99d.adj_common_unique
#print axioms Conway99d.card_edges_T_T_plus
#print axioms Conway99d.card_edges_T_T_minus
#print axioms Conway99d.card_edges_T_T_F
#print axioms Conway99d.card_edges_T_T_T
#print axioms Conway99d.card_triangles_T
#print axioms Conway99d.card_line_offDiag
#print axioms Conway99d.line_pair_common
#print axioms Conway99d.row_pair_cn
#print axioms Conway99d.col_pair_cn
#print axioms Conway99d.card_row_pairs
#print axioms Conway99d.card_col_pairs
#print axioms Conway99d.nb_row_formula
#print axioms Conway99d.nb_col_formula
#print axioms Conway99d.perpU_iff
#print axioms Conway99d.perpU_mulVec
#print axioms Conway99d.perpU_sq
#print axioms Conway99d.perpU_sum_eq_zero
#print axioms Conway99d.card_edges_TF_TF
#print axioms Conway99d.quotientMatrix_spec
#print axioms Conway99d.quotientMatrix_annihilator
#print axioms Conway99d.quotientMatrix_trace
#print axioms Conway99d.quotientMatrix_det
#print axioms Conway99d.indOp_ind_T_F
#print axioms Conway99d.indOp_indOp_TF
#print axioms Conway99d.tfMatrix_annihilator
#print axioms Conway99d.indOp_lineSum_plus
#print axioms Conway99d.indOp_lineSum_minus
#print axioms Conway99d.transfer_facts
#print axioms Conway99d.shift_shift_lineSum
