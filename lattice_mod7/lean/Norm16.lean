import Mathlib
import ShortVector
import Outside
import Biplane
import Biplane4

/-!
# Norm-16 vectors of the `(-4)`-eigenlattice of an `srg(99,14,1,2)`: structure, rigidity, count

Setting of `Outside.lean`/`Biplane.lean`: `A` is the adjacency matrix of a strongly regular graph
with parameters `(v, 14, 1, 2)` (`Conway99c.IsTarget A`).  A *norm-16 vector* is `x : V → ℤ` with
`A *ᵥ x = (-4) • x` and `x ⬝ᵥ x = 16` (`IsN16 A x`).  Written proof: `lp/level7/norm16_proof.md`.

## Structure (`Conway99e.str`, `Conway99e.norm_eq_sixteen_structure`)

The entries of `x` are `0, ±1`; `Splus x` and `Sminus x` have 8 elements each and are independent;
every vertex of `Splus x` has exactly 4 neighbours in `Sminus x` and vice versa.

## Rigidity (`Conway99e.eq_of_root`)

A norm-16 vector `x` is determined by a vertex `t ∈ Sminus x` and the set
`S = nbrIn A (Splus x) t` of the 4 neighbours of `t` in `Splus x`.  Steps, for two norm-16 vectors
`x ≠ x'` with the same `t` and `S`, and `Wset A t S` the set of the vertices `v ≠ t` with at least
two neighbours in `S`:

* `card_Wset_le`: `Wset A t S` has at most `6 = choose 4 2` elements (a vertex `v ≠ t` adjacent to
  two vertices of `S` is their second common neighbour);
* `five_le`: at least 5 vertices of `Wset A t S` lie in `Sminus x` (count the 12 edges between `S`
  and the 7 vertices of `Sminus x \ {t}`, each of which has at most 2 neighbours in `S`); so the
  set `F` of the vertices of `Wset A t S` in `Sminus x ∩ Sminus x'` has at least 4 elements;
* `no_clash`: no vertex `v` has `x v * x' v = -1` (a vertex of `Sminus x ∩ Splus x'` would have its
  4 neighbours in `Sminus x'` among the at most 3 vertices of `Sminus x' \ ({t} ∪ F)`);
* `dot_le_nine`: `x ⬝ᵥ x' ≤ 9`, because `x - x'` is a nonzero vector of the eigenlattice, of norm
  `32 - 2 * (x ⬝ᵥ x') ≥ 14` (`Conway99.fourteen_le_norm`);
* so `x ⬝ᵥ x' = 9`, the vectors agree exactly on `{t} ∪ S ∪ F`, `x - x'` is a norm-14 vector, and
  a vertex `μ ∈ F` has two neighbours `a ≠ b` in `Splus x \ S ⊆ Splus (x - x')`.  By the biplane
  property of norm-14 vectors (`Conway99d.cn_minus_of_plus`) the common neighbour `μ` of `a`, `b`
  lies in `Sminus (x - x')`; but `(x - x') μ = 0`.

## Counting

The map `(x, t) ↦ (t, nbrIn A (Splus x) t)` on the pairs with `t ∈ Sminus x` (8 for each `x`) is
injective, with values in the pairs `(t, S)`, `S` an independent set of 4 neighbours of `t`.  A
vertex has at most `14 * 12 * 10 * 8 / 24 = 560` such sets (`card_indep_four_le`, from
`card_indep_succ`: an independent `k`-set of neighbours of `t` has at most `14 - 2k` extensions).
Hence `8 * T.card ≤ 99 * 560` and

* `Conway99e.card_norm_sixteen_le`, `Conway99.card_norm_sixteen_le`: `T.card ≤ 6930`.
-/

open Matrix Finset

namespace Conway99e

open Conway99c Conway99d

variable {V : Type*} [Fintype V] [DecidableEq V] {A : Matrix V V ℤ}

/-- `x` is an integer `(-4)`-eigenvector of squared norm 16. -/
def IsN16 (A : Matrix V V ℤ) (x : V → ℤ) : Prop := A *ᵥ x = (-4 : ℤ) • x ∧ x ⬝ᵥ x = 16

/-! ## The structure of a norm-16 vector -/

/-- Core of the structure theorem: if `p - n` is a `(-4)`-eigenvector and `∑ n = 8`, then the
support of `p` is independent and every vertex of the support of `p` has exactly 4 neighbours in
the support of `n`. -/
theorem sixteen_core (hA : IsTarget A) {p n : V → ℤ} (D : Decomp A (-4) p n)
    (hm : ∑ u, n u = 8) :
    (∀ u w, p u = 1 → p w = 1 → A u w = 0) ∧ (∀ u, p u = 1 → ∑ w, A u w * n w = 4) := by
  have hp0 : ∀ u, 0 ≤ p u := fun u => by rcases D.hp u with h | h <;> omega
  have hn0 : ∀ u, 0 ≤ n u := fun u => by rcases D.hn u with h | h <;> omega
  obtain ⟨d, hd⟩ : ∃ d : V → ℤ, ∀ u, d u = ∑ w, A u w * n w := ⟨_, fun _ => rfl⟩
  obtain ⟨c, hc⟩ : ∃ c : V → ℤ, ∀ u, c u = ∑ w, A u w * p w := ⟨_, fun _ => rfl⟩
  have hc0 : ∀ u, 0 ≤ c u := fun u => by
    rw [hc u]
    exact Finset.sum_nonneg fun w _ => mul_nonneg (entry_nonneg hA u w) (hp0 w)
  have hrel : ∀ u, c u - d u = -4 * (p u - n u) := fun u => by
    rw [hc u, hd u, ← Finset.sum_sub_distrib, ← D.heig u]
    exact Finset.sum_congr rfl fun w _ => by ring
  have hsump : ∑ u, p u = 8 := by rw [D.hsum, hm]
  have hnu_of : ∀ u, p u = 1 → n u = 0 := fun u h => by
    rcases D.hdisj u with h' | h'
    · omega
    · exact h'
  have hpu_of : ∀ u, n u = 1 → p u = 0 := fun u h => by
    rcases D.hdisj u with h' | h'
    · exact h'
    · omega
  have hpd : ∀ u, p u * d u = p u * c u + 4 * p u := by
    intro u
    rcases D.hp u with h | h
    · rw [h]; ring
    · have h1 := hrel u
      rw [h, hnu_of u h] at h1
      rw [h]; linarith
  have hnc : ∀ u, n u * c u = n u * d u + 4 * n u := by
    intro u
    rcases D.hn u with h | h
    · rw [h]; ring
    · have h1 := hrel u
      rw [h, hpu_of u h] at h1
      rw [h]; linarith
  have hsymm : ∑ u, p u * d u = ∑ u, n u * c u := by
    simp only [hd, hc, Finset.mul_sum]
    rw [Finset.sum_comm]
    exact Finset.sum_congr rfl fun w _ => Finset.sum_congr rfl fun u _ => by
      rw [apply_comm hA u w]; ring
  have hκ : ∑ u, p u * c u = ∑ u, n u * d u := by
    have e1 : ∑ u, p u * d u = ∑ u, p u * c u + 4 * ∑ u, p u := by
      rw [Finset.mul_sum, ← Finset.sum_add_distrib]
      exact Finset.sum_congr rfl fun u _ => hpd u
    have e2 : ∑ u, n u * c u = ∑ u, n u * d u + 4 * ∑ u, n u := by
      rw [Finset.mul_sum, ← Finset.sum_add_distrib]
      exact Finset.sum_congr rfl fun u _ => hnc u
    linarith
  have hsumd : ∑ u, d u = 14 * ∑ w, n w := by
    rw [← sum_mulVec hA n]
    exact Finset.sum_congr rfl fun u _ => hd u
  have hsumdd : ∑ u, d u * d u
      = 12 * ∑ u, n u - ∑ u, n u * d u + 2 * (∑ w, n w) ^ 2 := by
    have h := sum_mulVec_mul_self hA n D.hn
    simp only [← hd] at h
    exact h
  have key : ∀ u, 0 ≤ d u * d u - d u - 12 * p u - 8 * (p u * c u) := by
    intro u
    rcases D.hp u with h | h
    · rw [h]
      have := int_le_mul_self (d u)
      linarith
    · have h1 := hrel u
      rw [h, hnu_of u h] at h1
      have hdu : d u = c u + 4 := by linarith
      rw [h, hdu]
      have := int_le_mul_self (c u)
      nlinarith
  have hsum : 0 ≤ ∑ u, (d u * d u - d u - 12 * p u - 8 * (p u * c u)) :=
    Finset.sum_nonneg fun u _ => key u
  have hexp : ∑ u, (d u * d u - d u - 12 * p u - 8 * (p u * c u))
      = ∑ u, d u * d u - ∑ u, d u - 12 * ∑ u, p u - 8 * ∑ u, p u * c u := by
    simp only [Finset.sum_sub_distrib, Finset.mul_sum]
  have hκ1 : ∑ u, p u * c u ≤ 1 := by
    rw [hexp, hsumdd, hsumd, hsump, hm, ← hκ] at hsum
    have h9 : 9 * ∑ u, p u * c u ≤ 16 := by linarith
    omega
  have hind : ∀ u w, p u = 1 → p w = 1 → A u w = 0 := by
    intro u w hu hw
    rcases hA.entries u w with h | h
    · exact h
    · exfalso
      have huw : u ≠ w := by
        rintro rfl
        rw [hA.diag u] at h
        norm_num at h
      have c1 : 1 ≤ c u := by
        have h1 := Finset.single_le_sum (f := fun z => A u z * p z)
          (fun z _ => mul_nonneg (entry_nonneg hA u z) (hp0 z)) (Finset.mem_univ w)
        simp only [h, hw, mul_one] at h1
        rw [hc u]
        exact h1
      have c2 : 1 ≤ c w := by
        have h1 := Finset.single_le_sum (f := fun z => A w z * p z)
          (fun z _ => mul_nonneg (entry_nonneg hA w z) (hp0 z)) (Finset.mem_univ u)
        simp only [apply_comm hA w u, h, hu, mul_one] at h1
        rw [hc w]
        exact h1
      have hpair : ∑ v ∈ ({u, w} : Finset V), p v * c v ≤ ∑ v, p v * c v :=
        Finset.sum_le_sum_of_subset_of_nonneg (Finset.subset_univ _)
          fun v _ _ => mul_nonneg (hp0 v) (hc0 v)
      rw [Finset.sum_pair huw, hu, hw] at hpair
      linarith
  refine ⟨hind, fun u hu => ?_⟩
  have hcu : c u = 0 := by
    rw [hc u]
    refine Finset.sum_eq_zero fun w _ => ?_
    rcases D.hp w with h | h
    · rw [h, mul_zero]
    · rw [hind u w hu h, zero_mul]
  have h1 := hrel u
  rw [hu, hnu_of u hu, hcu] at h1
  rw [← hd u]
  linarith

/-- The structure of a norm-16 vector, in terms of `Splus x` and `Sminus x`. -/
structure Str (A : Matrix V V ℤ) (x : V → ℤ) : Prop where
  entries : ∀ u, x u = -1 ∨ x u = 0 ∨ x u = 1
  cardP : (Splus x).card = 8
  cardN : (Sminus x).card = 8
  indP : ∀ u w, u ∈ Splus x → w ∈ Splus x → A u w = 0
  indN : ∀ u w, u ∈ Sminus x → w ∈ Sminus x → A u w = 0
  nbN : ∀ u, u ∈ Splus x → (nbrIn A (Sminus x) u).card = 4
  nbP : ∀ u, u ∈ Sminus x → (nbrIn A (Splus x) u).card = 4

/-- **Structure of a norm-16 vector**: the entries are `0, ±1`, the positive and the negative
support have 8 elements each and are independent, and every vertex of one of them has exactly 4
neighbours in the other. -/
theorem str (hA : IsTarget A) {x : V → ℤ} (h : IsN16 A x) : Str A x := by
  obtain ⟨hx, h16⟩ := h
  have hcase := entries_small (sq_add_seven_abs_le_neg_four hA hx) (by rw [h16]; norm_num)
  have D := decomp_of_small hA hx (by norm_num) hcase
  have hdot := dot_eq_of_small hcase
  have hsum := D.hsum
  have hp8 : ∑ u, posInd x u = 8 := by linarith
  have hn8 : ∑ u, negInd x u = 8 := by linarith
  obtain ⟨c1, c2⟩ := sixteen_core hA D hn8
  obtain ⟨c3, c4⟩ := sixteen_core hA D.swap hp8
  have iP : ∀ u, ind (Splus x) u = posInd x u := fun u => by simp [ind, Splus, posInd]
  have iN : ∀ u, ind (Sminus x) u = negInd x u := fun u => by simp [ind, Sminus, negInd]
  have hpos : ∀ u, u ∈ Splus x → posInd x u = 1 := fun u h => by
    simp [posInd, mem_Splus.mp h]
  have hneg : ∀ u, u ∈ Sminus x → negInd x u = 1 := fun u h => by
    simp [negInd, mem_Sminus.mp h]
  refine ⟨hcase, ?_, ?_, fun u w hu hw => c1 u w (hpos u hu) (hpos w hw),
    fun u w hu hw => c3 u w (hneg u hu) (hneg w hw), fun u hu => ?_, fun u hu => ?_⟩
  · have h := card_pos_eq x
    rw [hp8] at h
    unfold Splus
    exact_mod_cast h
  · have h := card_neg_eq x
    rw [hn8] at h
    unfold Sminus
    exact_mod_cast h
  · have e : nb A (Sminus x) u = 4 := by
      unfold nb
      simp only [iN]
      exact c2 u (hpos u hu)
    rw [nb_eq_card hA] at e
    exact_mod_cast e
  · have e : nb A (Splus x) u = 4 := by
      unfold nb
      simp only [iP]
      exact c4 u (hneg u hu)
    rw [nb_eq_card hA] at e
    exact_mod_cast e

/-- **Structure of a norm-16 vector**, stated without auxiliary definitions: (a) the entries are
in `{-1, 0, 1}`; (b) exactly 8 entries are `1` and exactly 8 are `-1`; (c) the positive support
and the negative support are independent sets; (d) every vertex of the positive support has
exactly 4 neighbours in the negative support, and vice versa. -/
theorem norm_eq_sixteen_structure (hA : IsTarget A) {x : V → ℤ}
    (hx : A *ᵥ x = (-4 : ℤ) • x) (h16 : x ⬝ᵥ x = 16) :
    (∀ u, x u = -1 ∨ x u = 0 ∨ x u = 1) ∧
    (Finset.univ.filter fun u => x u = 1).card = 8 ∧
    (Finset.univ.filter fun u => x u = -1).card = 8 ∧
    (∀ u w, x u = 1 → x w = 1 → A u w = 0) ∧
    (∀ u w, x u = -1 → x w = -1 → A u w = 0) ∧
    (∀ u, x u = 1 → (Finset.univ.filter fun w => x w = -1 ∧ A u w = 1).card = 4) ∧
    (∀ u, x u = -1 → (Finset.univ.filter fun w => x w = 1 ∧ A u w = 1).card = 4) := by
  have X := str hA ⟨hx, h16⟩
  refine ⟨X.entries, X.cardP, X.cardN,
    fun u w hu hw => X.indP u w (mem_Splus.mpr hu) (mem_Splus.mpr hw),
    fun u w hu hw => X.indN u w (mem_Sminus.mpr hu) (mem_Sminus.mpr hw),
    fun u hu => ?_, fun u hu => ?_⟩
  · have h := X.nbN u (mem_Splus.mpr hu)
    unfold nbrIn Sminus at h
    rwa [Finset.filter_filter] at h
  · have h := X.nbP u (mem_Sminus.mpr hu)
    unfold nbrIn Splus at h
    rwa [Finset.filter_filter] at h

/-! ## Two graph facts -/

/-- Two distinct vertices have at most 2 common neighbours. -/
theorem common_le_two (hA : IsTarget A) {a b : V} (hab : a ≠ b) :
    (Finset.univ.filter fun z => A a z = 1 ∧ A z b = 1).card ≤ 2 := by
  have h1 := cn_le hA Finset.univ a b
  rw [cn_eq_card hA, ite_eq_right hab] at h1
  have h2 := entry_nonneg hA a b
  have h3 : ((Finset.univ.filter fun z => A a z = 1 ∧ A z b = 1).card : ℤ) ≤ 2 := by linarith
  exact_mod_cast h3

/-- Every vertex has exactly 14 neighbours. -/
theorem card_nbr (hA : IsTarget A) (t : V) : (nbrIn A Finset.univ t).card = 14 := by
  have h := nb_eq_card hA Finset.univ t
  have h2 : nb A Finset.univ t = 14 := by
    unfold nb
    rw [← row_sum hA t]
    exact Finset.sum_congr rfl fun w _ => by rw [ind_of_mem (Finset.mem_univ w), mul_one]
  rw [h2] at h
  exact_mod_cast h.symm

/-- A vertex `v ≠ t` has at most 2 neighbours in a set of neighbours of `t`. -/
theorem card_nbrIn_le_two (hA : IsTarget A) {t v : V} (hvt : v ≠ t) {S : Finset V}
    (hSt : ∀ s ∈ S, A t s = 1) : (nbrIn A S v).card ≤ 2 := by
  refine le_trans (Finset.card_le_card ?_) (common_le_two hA hvt)
  intro s hs
  obtain ⟨hsS, hvs⟩ := mem_nbrIn.mp hs
  exact Finset.mem_filter.mpr
    ⟨Finset.mem_univ s, hvs, by rw [apply_comm hA s t]; exact hSt s hsS⟩

/-! ## The second common neighbours of the pairs of `S` -/

/-- The vertices other than `t` with at least two neighbours in `S`. -/
def Wset (A : Matrix V V ℤ) (t : V) (S : Finset V) : Finset V :=
  Finset.univ.filter fun v => v ≠ t ∧ 2 ≤ (nbrIn A S v).card

theorem mem_Wset {t v : V} {S : Finset V} :
    v ∈ Wset A t S ↔ v ≠ t ∧ 2 ≤ (nbrIn A S v).card := by
  simp [Wset]

/-- If `S` is a set of 4 neighbours of `t`, at most `6 = choose 4 2` vertices other than `t` have
two neighbours in `S`. -/
theorem card_Wset_le (hA : IsTarget A) {t : V} {S : Finset V} (hSt : ∀ s ∈ S, A t s = 1)
    (hS : S.card = 4) : (Wset A t S).card ≤ 6 := by
  have hmaps : Set.MapsTo (fun v => nbrIn A S v) (Wset A t S : Set V)
      (S.powersetCard 2 : Set (Finset V)) := by
    intro v hv
    obtain ⟨hvt, h2⟩ := mem_Wset.mp (Finset.mem_coe.mp hv)
    exact Finset.mem_coe.mpr (Finset.mem_powersetCard.mpr
      ⟨Finset.filter_subset _ _, le_antisymm (card_nbrIn_le_two hA hvt hSt) h2⟩)
  have hinj : Set.InjOn (fun v => nbrIn A S v) (Wset A t S : Set V) := by
    intro v hv v' hv' heq
    by_contra hne
    obtain ⟨hvt, h2⟩ := mem_Wset.mp (Finset.mem_coe.mp hv)
    obtain ⟨hvt', -⟩ := mem_Wset.mp (Finset.mem_coe.mp hv')
    obtain ⟨a, ha, b, hb, hab⟩ := Finset.one_lt_card.mp h2
    have heq' : nbrIn A S v = nbrIn A S v' := heq
    have ha' : a ∈ nbrIn A S v' := heq' ▸ ha
    have hb' : b ∈ nbrIn A S v' := heq' ▸ hb
    obtain ⟨haS, hva⟩ := mem_nbrIn.mp ha
    obtain ⟨hbS, hvb⟩ := mem_nbrIn.mp hb
    obtain ⟨-, hva'⟩ := mem_nbrIn.mp ha'
    obtain ⟨-, hvb'⟩ := mem_nbrIn.mp hb'
    have hsub : ({v, v', t} : Finset V) ⊆ Finset.univ.filter fun z => A a z = 1 ∧ A z b = 1 := by
      intro z hz
      rw [Finset.mem_insert, Finset.mem_insert, Finset.mem_singleton] at hz
      refine Finset.mem_filter.mpr ⟨Finset.mem_univ z, ?_⟩
      rcases hz with rfl | rfl | rfl
      · exact ⟨by rw [apply_comm hA a z]; exact hva, hvb⟩
      · exact ⟨by rw [apply_comm hA a z]; exact hva', hvb'⟩
      · exact ⟨by rw [apply_comm hA a z]; exact hSt a haS, hSt b hbS⟩
    have hc3 : ({v, v', t} : Finset V).card = 3 :=
      Finset.card_eq_three.mpr ⟨v, v', t, hne, hvt, hvt', rfl⟩
    have h4 := Finset.card_le_card hsub
    have h5 := common_le_two hA hab
    omega
  have h := Finset.card_le_card_of_injOn (fun v => nbrIn A S v) hmaps hinj
  rw [Finset.card_powersetCard, hS] at h
  have h6 : Nat.choose 4 2 = 6 := by decide
  omega

/-- **At least 5 of the second common neighbours lie in the negative support.**  For
`t ∈ Sminus x` and `S` the set of the 4 neighbours of `t` in `Splus x`, at least 5 vertices
`v ≠ t` of `Sminus x` have two neighbours in `S`. -/
theorem five_le (hA : IsTarget A) {x : V → ℤ} (h : IsN16 A x) {t : V} (ht : t ∈ Sminus x) :
    5 ≤ (Wset A t (nbrIn A (Splus x) t) ∩ Sminus x).card := by
  have X := str hA h
  obtain ⟨S, hSdef⟩ : ∃ S, S = nbrIn A (Splus x) t := ⟨_, rfl⟩
  rw [← hSdef]
  obtain ⟨R, hR⟩ : ∃ R, R = (Sminus x).erase t := ⟨_, rfl⟩
  have hRcard : R.card = 7 := by rw [hR, Finset.card_erase_of_mem ht, X.cardN]
  have hScard : S.card = 4 := by rw [hSdef]; exact X.nbP t ht
  have hSt : ∀ s ∈ S, A t s = 1 := fun s hs => (mem_nbrIn.mp (hSdef ▸ hs)).2
  have hSP : ∀ s ∈ S, s ∈ Splus x := fun s hs => (mem_nbrIn.mp (hSdef ▸ hs)).1
  -- double count of the edges between `S` and `R`
  have hdc : ∑ r ∈ R, (nbrIn A S r).card = 12 := by
    have e1 : ∀ r, (nbrIn A S r).card = ∑ s ∈ S, if A r s = 1 then 1 else 0 := fun r => by
      unfold nbrIn
      rw [Finset.card_filter]
    have e2 : ∀ s ∈ S, (∑ r ∈ R, if A r s = 1 then 1 else 0) = 3 := by
      intro s hs
      have h4 := X.nbN s (hSP s hs)
      have e3 : R.filter (fun r => A r s = 1) = (nbrIn A (Sminus x) s).erase t := by
        ext r
        simp only [Finset.mem_filter, hR, Finset.mem_erase, mem_nbrIn]
        rw [apply_comm hA r s]
        tauto
      have htm : t ∈ nbrIn A (Sminus x) s :=
        mem_nbrIn.mpr ⟨ht, by rw [apply_comm hA s t]; exact hSt s hs⟩
      rw [← Finset.card_filter, e3, Finset.card_erase_of_mem htm, h4]
    simp only [e1]
    rw [Finset.sum_comm, Finset.sum_congr rfl e2]
    simp [hScard]
  -- every vertex of `R` outside `Wset` has at most one neighbour in `S`
  have hpt : ∀ r ∈ R, (nbrIn A S r).card
      ≤ 1 + (if r ∈ Wset A t S ∩ Sminus x then 1 else 0) := by
    intro r hr
    obtain ⟨hrt, hrN⟩ := Finset.mem_erase.mp (hR ▸ hr)
    by_cases hw : r ∈ Wset A t S ∩ Sminus x
    · rw [ite_eq_left hw]
      exact card_nbrIn_le_two hA hrt hSt
    · rw [ite_eq_right hw]
      by_contra hcon
      exact hw (Finset.mem_inter.mpr ⟨mem_Wset.mpr ⟨hrt, by omega⟩, hrN⟩)
  have hsum := Finset.sum_le_sum hpt
  rw [Finset.sum_add_distrib, hdc] at hsum
  have eW : ∑ r ∈ R, (if r ∈ Wset A t S ∩ Sminus x then 1 else 0)
      ≤ (Wset A t S ∩ Sminus x).card := by
    rw [← Finset.card_filter, Finset.filter_mem_eq_inter]
    exact Finset.card_le_card Finset.inter_subset_right
  simp only [Finset.sum_const, smul_eq_mul, mul_one, hRcard] at hsum
  omega

/-! ## Two norm-16 vectors with a large common part are equal -/

theorem isTarget_a (hA : IsTarget A) : Conway99.IsTarget A :=
  ⟨hA.entries, hA.symm, hA.diag, hA.sq⟩

omit [DecidableEq V] in
theorem sub_eig {x x' : V → ℤ} (h : IsN16 A x) (h' : IsN16 A x') :
    A *ᵥ (x - x') = (-4 : ℤ) • (x - x') := by
  rw [Matrix.mulVec_sub, h.1, h'.1, smul_sub]

omit [DecidableEq V] in
theorem sub_norm {x x' : V → ℤ} (h : IsN16 A x) (h' : IsN16 A x') :
    (x - x') ⬝ᵥ (x - x') = 32 - 2 * (x ⬝ᵥ x') := by
  rw [sub_dotProduct, dotProduct_sub, dotProduct_sub, h.2, h'.2, dotProduct_comm x' x]
  ring

/-- Two distinct norm-16 vectors have inner product at most 9 (their difference is a nonzero
vector of the eigenlattice, so it has norm at least 14). -/
theorem dot_le_nine (hA : IsTarget A) {x x' : V → ℤ} (h : IsN16 A x) (h' : IsN16 A x')
    (hne : x ≠ x') : x ⬝ᵥ x' ≤ 9 := by
  have h14 := Conway99.fourteen_le_norm (isTarget_a hA) (sub_eig h h') (sub_ne_zero.mpr hne)
  rw [sub_norm h h'] at h14
  linarith

/-- No vertex lies in the negative support of `x` and in the positive support of `x'`, if `x` and
`x'` have `t` in their negative supports, the same neighbours of `t` in their positive supports
and a set `F` of at least 4 further common vertices in their negative supports. -/
theorem no_clash (hA : IsTarget A) {x x' : V → ℤ} (X : Str A x) (X' : Str A x') {t : V}
    (ht' : t ∈ Sminus x')
    (hS : nbrIn A (Splus x) t = nbrIn A (Splus x') t) {F : Finset V}
    (hF : F ⊆ Sminus x) (hF' : F ⊆ Sminus x') (htF : t ∉ F) (hF4 : 4 ≤ F.card)
    {v : V} (hv : v ∈ Sminus x) (hv' : v ∈ Splus x') : False := by
  have h4 := X'.nbN v hv'
  have hsub : nbrIn A (Sminus x') v ⊆ ((Sminus x').erase t) \ F := by
    intro r hr
    obtain ⟨hrN', hvr⟩ := mem_nbrIn.mp hr
    refine Finset.mem_sdiff.mpr ⟨Finset.mem_erase.mpr ⟨?_, hrN'⟩, fun hrF => ?_⟩
    · rintro rfl
      have hvS : v ∈ nbrIn A (Splus x) r := by
        rw [hS]
        exact mem_nbrIn.mpr ⟨hv', by rw [apply_comm hA r v]; exact hvr⟩
      have h1 := mem_Splus.mp (mem_nbrIn.mp hvS).1
      have h2 := mem_Sminus.mp hv
      omega
    · have h0 := X.indN v r hv (hF hrF)
      omega
  have hFsub : F ⊆ (Sminus x').erase t := fun r hr =>
    Finset.mem_erase.mpr ⟨fun h => htF (h ▸ hr), hF' hr⟩
  have hc := Finset.card_sdiff_add_card_eq_card hFsub
  have h7 : ((Sminus x').erase t).card = 7 := by
    rw [Finset.card_erase_of_mem ht', X'.cardN]
  have hle := Finset.card_le_card hsub
  omega

/-- **Rigidity.**  A norm-16 vector `x` is determined by a vertex `t` of its negative support
together with the set of the 4 neighbours of `t` in its positive support. -/
theorem eq_of_root (hA : IsTarget A) {x x' : V → ℤ} (h : IsN16 A x) (h' : IsN16 A x') {t : V}
    (ht : t ∈ Sminus x) (ht' : t ∈ Sminus x')
    (hS : nbrIn A (Splus x) t = nbrIn A (Splus x') t) : x = x' := by
  by_contra hne
  have X := str hA h
  have X' := str hA h'
  have h5 := five_le hA h ht
  have h5' := five_le hA h' ht'
  rw [← hS] at h5'
  obtain ⟨S, hSdef⟩ : ∃ S, S = nbrIn A (Splus x) t := ⟨_, rfl⟩
  rw [← hSdef] at h5 h5'
  have hSdef' : S = nbrIn A (Splus x') t := by rw [hSdef, hS]
  have hScard : S.card = 4 := by rw [hSdef]; exact X.nbP t ht
  have hSt : ∀ s ∈ S, A t s = 1 := fun s hs => (mem_nbrIn.mp (hSdef ▸ hs)).2
  -- the common second neighbours
  obtain ⟨F, hFdef⟩ : ∃ F, F = (Wset A t S ∩ Sminus x) ∩ (Wset A t S ∩ Sminus x') := ⟨_, rfl⟩
  have hF : F ⊆ Sminus x := fun v hv =>
    (Finset.mem_inter.mp (Finset.mem_inter.mp (hFdef ▸ hv)).1).2
  have hF' : F ⊆ Sminus x' := fun v hv =>
    (Finset.mem_inter.mp (Finset.mem_inter.mp (hFdef ▸ hv)).2).2
  have hFW : F ⊆ Wset A t S := fun v hv =>
    (Finset.mem_inter.mp (Finset.mem_inter.mp (hFdef ▸ hv)).1).1
  have htF : t ∉ F := fun htF => (mem_Wset.mp (hFW htF)).1 rfl
  have hF4 : 4 ≤ F.card := by
    have h6 := card_Wset_le hA hSt hScard
    have hu := Finset.card_union_add_card_inter (Wset A t S ∩ Sminus x) (Wset A t S ∩ Sminus x')
    have hsub : (Wset A t S ∩ Sminus x) ∪ (Wset A t S ∩ Sminus x') ⊆ Wset A t S :=
      Finset.union_subset Finset.inter_subset_left Finset.inter_subset_left
    have hle := Finset.card_le_card hsub
    rw [← hFdef] at hu
    omega
  -- no clash, and agreement on `{t} ∪ S ∪ F`
  have hpt : ∀ v, ind {t} v + ind S v + ind F v ≤ x v * x' v := by
    intro v
    by_cases hvt : v = t
    · have h1 : x v = -1 := by rw [hvt]; exact mem_Sminus.mp ht
      have h2 : x' v = -1 := by rw [hvt]; exact mem_Sminus.mp ht'
      have h3 : v ∉ S := fun hvS => by
        have := mem_Splus.mp (mem_nbrIn.mp (hSdef ▸ hvS)).1
        omega
      have h4 : v ∉ F := fun hvF => htF (hvt ▸ hvF)
      rw [ind_of_not_mem h3, ind_of_not_mem h4, h1, h2]
      have := ind_le_one {t} v
      linarith
    · have h0 : ind ({t} : Finset V) v = 0 :=
        ind_of_not_mem (fun hm => hvt (Finset.mem_singleton.mp hm))
      by_cases hvS : v ∈ S
      · have h1 : x v = 1 := mem_Splus.mp (mem_nbrIn.mp (hSdef ▸ hvS)).1
        have h2 : x' v = 1 := mem_Splus.mp (mem_nbrIn.mp (hSdef' ▸ hvS)).1
        have h4 : v ∉ F := fun hvF => by
          have := mem_Sminus.mp (hF hvF)
          omega
        rw [h0, ind_of_mem hvS, ind_of_not_mem h4, h1, h2]
        norm_num
      · by_cases hvF : v ∈ F
        · have h1 : x v = -1 := mem_Sminus.mp (hF hvF)
          have h2 : x' v = -1 := mem_Sminus.mp (hF' hvF)
          rw [h0, ind_of_not_mem hvS, ind_of_mem hvF, h1, h2]
          norm_num
        · rw [h0, ind_of_not_mem hvS, ind_of_not_mem hvF]
          rcases X.entries v with a | a | a <;> rcases X'.entries v with b | b | b <;>
            rw [a, b] <;> norm_num
          · exact no_clash hA X X' ht' hS hF hF' htF hF4 (mem_Sminus.mpr a) (mem_Splus.mpr b)
          · exact no_clash hA X' X ht hS.symm hF' hF htF hF4 (mem_Sminus.mpr b) (mem_Splus.mpr a)
  -- the inner product is exactly 9 and there is no further agreement
  have hsum : ∑ v, (x v * x' v - (ind {t} v + ind S v + ind F v))
      = x ⬝ᵥ x' - (5 + (F.card : ℤ)) := by
    rw [Finset.sum_sub_distrib, Finset.sum_add_distrib, Finset.sum_add_distrib, sum_ind, sum_ind,
      sum_ind, hScard, Finset.card_singleton]
    have hdot : ∑ v, x v * x' v = x ⬝ᵥ x' := rfl
    rw [hdot]
    push_cast
    ring
  have hnn : ∀ v ∈ (Finset.univ : Finset V),
      0 ≤ x v * x' v - (ind {t} v + ind S v + ind F v) := fun v _ => by
    have := hpt v
    linarith
  have hs0 := Finset.sum_nonneg hnn
  have h9 := dot_le_nine hA h h' hne
  have hF4' : (4 : ℤ) ≤ (F.card : ℤ) := by exact_mod_cast hF4
  rw [hsum] at hs0
  have hdot9 : x ⬝ᵥ x' = 9 := by linarith
  have hz0 : ∑ v, (x v * x' v - (ind {t} v + ind S v + ind F v)) = 0 := by
    rw [hsum]
    linarith
  have hzero : ∀ v, x v * x' v = ind {t} v + ind S v + ind F v := fun v => by
    have := (Finset.sum_eq_zero_iff_of_nonneg hnn).mp hz0 v (Finset.mem_univ v)
    linarith
  -- a vertex `μ` of `F` and two of its neighbours in `Splus x \ S`
  obtain ⟨μ, hμ⟩ : F.Nonempty := Finset.card_pos.mp (by omega)
  have hμN : μ ∈ Sminus x := hF hμ
  have hμt : μ ≠ t := fun hμt => htF (hμt ▸ hμ)
  have hB4 := X.nbP μ hμN
  have hB2 := card_nbrIn_le_two hA hμt hSt
  have hsd : 1 < (nbrIn A (Splus x) μ \ S).card := by
    have e := Finset.card_inter_add_card_sdiff (nbrIn A (Splus x) μ) S
    have hle : (nbrIn A (Splus x) μ ∩ S).card ≤ (nbrIn A S μ).card :=
      Finset.card_le_card fun z hz =>
        mem_nbrIn.mpr ⟨(Finset.mem_inter.mp hz).2, (mem_nbrIn.mp (Finset.mem_inter.mp hz).1).2⟩
    omega
  obtain ⟨a, ha, b, hb, hab⟩ := Finset.one_lt_card.mp hsd
  -- the difference `x - x'` is a norm-14 vector
  have hy := sub_eig h h'
  have hy14 : (x - x') ⬝ᵥ (x - x') = 14 := by
    rw [sub_norm h h', hdot9]
    norm_num
  have key : ∀ a, a ∈ nbrIn A (Splus x) μ \ S → a ∈ Splus (x - x') ∧ A μ a = 1 := by
    intro a ha
    obtain ⟨haB, haS⟩ := Finset.mem_sdiff.mp ha
    obtain ⟨haP, haμ⟩ := mem_nbrIn.mp haB
    have hxa : x a = 1 := mem_Splus.mp haP
    have hat : a ∉ ({t} : Finset V) := fun hm => by
      have h1 := mem_Sminus.mp ht
      rw [Finset.mem_singleton.mp hm] at hxa
      omega
    have haF : a ∉ F := fun hm => by
      have := mem_Sminus.mp (hF hm)
      omega
    have hz := hzero a
    rw [ind_of_not_mem hat, ind_of_not_mem haS, ind_of_not_mem haF, hxa] at hz
    refine ⟨mem_Splus.mpr ?_, haμ⟩
    rw [Pi.sub_apply, hxa]
    linarith
  obtain ⟨haY, haμ⟩ := key a ha
  obtain ⟨hbY, hbμ⟩ := key b hb
  have hμY := (cn_minus_of_plus hA hy hy14 haY hbY hab).2 μ
    (by rw [apply_comm hA a μ]; exact haμ) hbμ
  have h1 := mem_Sminus.mp hμY
  have h2 := mem_Sminus.mp hμN
  have h3 := mem_Sminus.mp (hF' hμ)
  rw [Pi.sub_apply, h2, h3] at h1
  norm_num at h1

/-! ## Independent sets of neighbours of a vertex -/

/-- Two adjacent vertices have at most one common neighbour. -/
theorem common_le_one (hA : IsTarget A) {a b : V} (hab : A a b = 1) :
    (Finset.univ.filter fun z => A a z = 1 ∧ A z b = 1).card ≤ 1 := by
  have hne : a ≠ b := by
    rintro rfl
    rw [hA.diag a] at hab
    norm_num at hab
  have h1 := cn_le hA Finset.univ a b
  rw [cn_eq_card hA, ite_eq_right hne, hab] at h1
  have h3 : ((Finset.univ.filter fun z => A a z = 1 ∧ A z b = 1).card : ℤ) ≤ 1 := by linarith
  exact_mod_cast h3

/-- Two adjacent vertices have exactly one common neighbour. -/
theorem common_eq_one (hA : IsTarget A) {a b : V} (hab : A a b = 1) :
    (Finset.univ.filter fun z => A a z = 1 ∧ A z b = 1).card = 1 := by
  have hne : a ≠ b := by
    rintro rfl
    rw [hA.diag a] at hab
    norm_num at hab
  have h1 := cn_of_forall hA (s := Finset.univ) (u := a) (w := b) fun z _ _ => Finset.mem_univ z
  rw [cn_eq_card hA, ite_eq_right hne, hab] at h1
  have h3 : ((Finset.univ.filter fun z => A a z = 1 ∧ A z b = 1).card : ℤ) = 1 := by linarith
  exact_mod_cast h3

open scoped Classical in
/-- The independent `k`-subsets of the neighbourhood of `t`. -/
noncomputable def indep (A : Matrix V V ℤ) (t : V) (k : ℕ) : Finset (Finset V) :=
  ((nbrIn A Finset.univ t).powersetCard k).filter fun S => ∀ a ∈ S, ∀ b ∈ S, A a b = 0

open scoped Classical in
theorem mem_indep {t : V} {k : ℕ} {S : Finset V} :
    S ∈ indep A t k ↔ (S ⊆ nbrIn A Finset.univ t ∧ S.card = k) ∧ ∀ a ∈ S, ∀ b ∈ S, A a b = 0 := by
  unfold indep
  rw [Finset.mem_filter, Finset.mem_powersetCard]

open scoped Classical in
/-- The neighbours of `t` which can be added to the independent set `S`. -/
noncomputable def extSet (A : Matrix V V ℤ) (t : V) (S : Finset V) : Finset V :=
  (nbrIn A Finset.univ t).filter fun s => s ∉ S ∧ ∀ u ∈ S, A s u = 0

open scoped Classical in
theorem mem_extSet {t s : V} {S : Finset V} :
    s ∈ extSet A t S ↔ s ∈ nbrIn A Finset.univ t ∧ s ∉ S ∧ ∀ u ∈ S, A s u = 0 := by
  unfold extSet
  rw [Finset.mem_filter]

/-- An independent set `S` of neighbours of `t` can be extended by at most `14 - 2 |S|` vertices
(the vertices of `S` and their common neighbours with `t` are excluded). -/
theorem card_extSet_le (hA : IsTarget A) {t : V} {k : ℕ} {S : Finset V} (hS : S ∈ indep A t k) :
    (extSet A t S).card + 2 * k ≤ 14 := by
  obtain ⟨⟨hsub, hcard⟩, hind⟩ := mem_indep.mp hS
  have hSt : ∀ s ∈ S, A t s = 1 := fun s hs => (mem_nbrIn.mp (hsub hs)).2
  obtain ⟨Nt, hNt⟩ : ∃ Nt, Nt = nbrIn A Finset.univ t := ⟨_, rfl⟩
  rw [← hNt] at hsub
  have hNtc : Nt.card = 14 := by rw [hNt]; exact card_nbr hA t
  have hmemNt : ∀ s, s ∈ Nt ↔ A t s = 1 := fun s => by
    rw [hNt, mem_nbrIn]
    exact ⟨fun h => h.2, fun h => ⟨Finset.mem_univ s, h⟩⟩
  -- pointwise
  have hpt : ∀ s ∈ Nt, (if s ∈ extSet A t S then 1 else 0) + (if s ∈ S then 1 else 0)
      + (nbrIn A S s).card ≤ 1 := by
    intro s hs
    have hts : A t s = 1 := (hmemNt s).mp hs
    by_cases hsS : s ∈ S
    · have h1 : s ∉ extSet A t S := fun hm => (mem_extSet.mp hm).2.1 hsS
      have h2 : nbrIn A S s = ∅ := by
        unfold nbrIn
        refine Finset.filter_eq_empty_iff.mpr fun u hu h => ?_
        have := hind s hsS u hu
        omega
      rw [ite_eq_right h1, ite_eq_left hsS, h2, Finset.card_empty]
    · by_cases hsE : s ∈ extSet A t S
      · have h2 : nbrIn A S s = ∅ := by
          unfold nbrIn
          refine Finset.filter_eq_empty_iff.mpr fun u hu h => ?_
          have := (mem_extSet.mp hsE).2.2 u hu
          omega
        rw [ite_eq_left hsE, ite_eq_right hsS, h2, Finset.card_empty]
      · have h2 : (nbrIn A S s).card ≤ 1 := by
          refine le_trans (Finset.card_le_card ?_)
            (common_le_one hA (a := s) (b := t) (by rw [apply_comm hA s t]; exact hts))
          intro u hu
          obtain ⟨huS, hsu⟩ := mem_nbrIn.mp hu
          exact Finset.mem_filter.mpr
            ⟨Finset.mem_univ u, hsu, by rw [apply_comm hA u t]; exact hSt u huS⟩
        rw [ite_eq_right hsE, ite_eq_right hsS]
        omega
  have hsum := Finset.sum_le_sum hpt
  rw [Finset.sum_add_distrib, Finset.sum_add_distrib] at hsum
  have e1 : ∑ s ∈ Nt, (if s ∈ extSet A t S then 1 else 0) = (extSet A t S).card := by
    rw [← Finset.card_filter, Finset.filter_mem_eq_inter]
    congr 1
    refine Finset.inter_eq_right.mpr fun s hs => ?_
    rw [hNt]
    exact (mem_extSet.mp hs).1
  have e2 : ∑ s ∈ Nt, (if s ∈ S then 1 else 0) = k := by
    rw [← Finset.card_filter, Finset.filter_mem_eq_inter, Finset.inter_eq_right.mpr hsub, hcard]
  have e3 : ∑ s ∈ Nt, (nbrIn A S s).card = k := by
    have f1 : ∀ s, (nbrIn A S s).card = ∑ u ∈ S, if A s u = 1 then 1 else 0 := fun s => by
      unfold nbrIn
      rw [Finset.card_filter]
    have f2 : ∀ u ∈ S, (∑ s ∈ Nt, if A s u = 1 then 1 else 0) = 1 := by
      intro u hu
      rw [← Finset.card_filter, ← common_eq_one hA (hSt u hu)]
      congr 1
      ext s
      simp only [Finset.mem_filter, hmemNt, Finset.mem_univ, true_and]
    simp only [f1]
    rw [Finset.sum_comm, Finset.sum_congr rfl f2]
    simp [hcard]
  rw [e1, e2, e3] at hsum
  simp only [Finset.sum_const, smul_eq_mul, mul_one, hNtc] at hsum
  omega

/-- Counting the pairs (independent `(k+1)`-set, element): removing the element gives an
independent `k`-set and one of its at most `14 - 2k` extensions. -/
theorem card_indep_succ (hA : IsTarget A) (t : V) (k : ℕ) :
    (k + 1) * (indep A t (k + 1)).card + 2 * k * (indep A t k).card
      ≤ 14 * (indep A t k).card := by
  obtain ⟨Pr, hPr⟩ : ∃ Pr : Finset (Σ _ : Finset V, V),
      Pr = (indep A t (k + 1)).sigma fun S => S := ⟨_, rfl⟩
  obtain ⟨Th, hTh⟩ : ∃ Th : Finset (Σ _ : Finset V, V),
      Th = (indep A t k).sigma fun S => extSet A t S := ⟨_, rfl⟩
  have hPcard : Pr.card = (k + 1) * (indep A t (k + 1)).card := by
    rw [hPr, Finset.card_sigma,
      Finset.sum_congr rfl fun S hS => (mem_indep.mp hS).1.2]
    simp [mul_comm]
  have hThcard : Th.card + 2 * k * (indep A t k).card ≤ 14 * (indep A t k).card := by
    rw [hTh, Finset.card_sigma]
    have h1 : ∑ S ∈ indep A t k, ((extSet A t S).card + 2 * k) ≤ ∑ _S ∈ indep A t k, 14 :=
      Finset.sum_le_sum fun S hS => card_extSet_le hA hS
    rw [Finset.sum_add_distrib] at h1
    simp only [Finset.sum_const, smul_eq_mul] at h1
    linarith
  have hmaps : Set.MapsTo (fun q : (Σ _ : Finset V, V) => (⟨q.1.erase q.2, q.2⟩ : Σ _ : Finset V, V))
      (Pr : Set (Σ _ : Finset V, V)) (Th : Set (Σ _ : Finset V, V)) := by
    rintro ⟨S, s⟩ hq
    rw [Finset.mem_coe, hPr, Finset.mem_sigma] at hq
    obtain ⟨hS, hs⟩ := hq
    obtain ⟨⟨hsub, hcard⟩, hind⟩ := mem_indep.mp hS
    rw [Finset.mem_coe, hTh, Finset.mem_sigma]
    refine ⟨mem_indep.mpr ⟨⟨fun u hu => hsub (Finset.mem_of_mem_erase hu), ?_⟩,
      fun a ha b hb => hind a (Finset.mem_of_mem_erase ha) b (Finset.mem_of_mem_erase hb)⟩, ?_⟩
    · rw [Finset.card_erase_of_mem hs, hcard]
      rfl
    · exact mem_extSet.mpr ⟨hsub hs, Finset.notMem_erase s S,
        fun u hu => hind s hs u (Finset.mem_of_mem_erase hu)⟩
  have hinj : Set.InjOn (fun q : (Σ _ : Finset V, V) => (⟨q.1.erase q.2, q.2⟩ : Σ _ : Finset V, V))
      (Pr : Set (Σ _ : Finset V, V)) := by
    rintro ⟨S, s⟩ hq ⟨S', s'⟩ hq' heq
    rw [Finset.mem_coe, hPr, Finset.mem_sigma] at hq hq'
    obtain ⟨-, hs⟩ := hq
    obtain ⟨-, hs'⟩ := hq'
    simp only [Sigma.mk.injEq, heq_eq_eq] at heq
    obtain ⟨he, rfl⟩ := heq
    have hs1 : s ∈ S := hs
    have hs1' : s ∈ S' := hs'
    have hSS : S = S' := by
      calc S = insert s (S.erase s) := (Finset.insert_erase hs1).symm
        _ = insert s (S'.erase s) := by rw [he]
        _ = S' := Finset.insert_erase hs1'
    subst hSS
    rfl
  have hle := Finset.card_le_card_of_injOn _ hmaps hinj
  rw [hPcard] at hle
  omega

open scoped Classical in
/-- A vertex has at most `560` independent sets of 4 neighbours. -/
theorem card_indep_four_le (hA : IsTarget A) (t : V) : (indep A t 4).card ≤ 560 := by
  have h0 : (indep A t 0).card ≤ 1 := by
    unfold indep
    refine le_trans (Finset.card_filter_le _ _) ?_
    rw [Finset.card_powersetCard, Nat.choose_zero_right]
  have h1 : 1 * (indep A t 1).card + 2 * 0 * (indep A t 0).card
      ≤ 14 * (indep A t 0).card := card_indep_succ hA t 0
  have h2 : 2 * (indep A t 2).card + 2 * 1 * (indep A t 1).card
      ≤ 14 * (indep A t 1).card := card_indep_succ hA t 1
  have h3 : 3 * (indep A t 3).card + 2 * 2 * (indep A t 2).card
      ≤ 14 * (indep A t 2).card := card_indep_succ hA t 2
  have h4 : 4 * (indep A t 4).card + 2 * 3 * (indep A t 3).card
      ≤ 14 * (indep A t 3).card := card_indep_succ hA t 3
  omega

/-! ## Counting -/

/-- The set of the pairs `(t, S)` with `S` an independent set of 4 neighbours of `t`. -/
noncomputable def rootSet (A : Matrix V V ℤ) : Finset (V × Finset V) :=
  Finset.univ.biUnion fun t => (indep A t 4).image fun S => (t, S)

theorem card_rootSet_le (hA : IsTarget A) (hcard : Fintype.card V = 99) :
    (rootSet A).card ≤ 99 * 560 := by
  unfold rootSet
  refine le_trans Finset.card_biUnion_le ?_
  have hin : ∀ t ∈ (Finset.univ : Finset V),
      ((indep A t 4).image fun S => (t, S)).card ≤ 560 := fun t _ =>
    le_trans Finset.card_image_le (card_indep_four_le hA t)
  refine le_trans (Finset.sum_le_card_nsmul _ _ _ hin) ?_
  rw [Finset.card_univ, hcard, smul_eq_mul]

/-- Counting the pairs `(x, t)` with `t ∈ Sminus x`: the map `(x, t) ↦ (t, nbrIn A (Splus x) t)`
is injective. -/
theorem eight_mul_card_le (hA : IsTarget A) (hcard : Fintype.card V = 99)
    (T : Finset (V → ℤ)) (hT : ∀ x ∈ T, IsN16 A x) : 8 * T.card ≤ 99 * 560 := by
  obtain ⟨Pr, hPr⟩ : ∃ Pr : Finset (Σ _ : V → ℤ, V), Pr = T.sigma fun x => Sminus x := ⟨_, rfl⟩
  have hPcard : Pr.card = 8 * T.card := by
    rw [hPr, Finset.card_sigma, Finset.sum_congr rfl fun x hx => (str hA (hT x hx)).cardN]
    simp [mul_comm]
  have hmaps : Set.MapsTo (fun q : (Σ _ : V → ℤ, V) => (q.2, nbrIn A (Splus q.1) q.2))
      (Pr : Set (Σ _ : V → ℤ, V)) (rootSet A : Set (V × Finset V)) := by
    rintro ⟨x, t⟩ hq
    rw [Finset.mem_coe, hPr, Finset.mem_sigma] at hq
    obtain ⟨hxT, ht⟩ := hq
    have X := str hA (hT x hxT)
    refine Finset.mem_coe.mpr (Finset.mem_biUnion.mpr ⟨t, Finset.mem_univ t,
      Finset.mem_image.mpr ⟨nbrIn A (Splus x) t, ?_, rfl⟩⟩)
    refine mem_indep.mpr ⟨⟨fun s hs => ?_, X.nbP t ht⟩, fun a ha b hb => ?_⟩
    · exact mem_nbrIn.mpr ⟨Finset.mem_univ s, (mem_nbrIn.mp hs).2⟩
    · exact X.indP a b (mem_nbrIn.mp ha).1 (mem_nbrIn.mp hb).1
  have hinj : Set.InjOn (fun q : (Σ _ : V → ℤ, V) => (q.2, nbrIn A (Splus q.1) q.2))
      (Pr : Set (Σ _ : V → ℤ, V)) := by
    rintro ⟨x, t⟩ hq ⟨x', t'⟩ hq' heq
    rw [Finset.mem_coe, hPr, Finset.mem_sigma] at hq hq'
    obtain ⟨hxT, ht⟩ := hq
    obtain ⟨hxT', ht'⟩ := hq'
    simp only [Prod.mk.injEq] at heq
    obtain ⟨rfl, hS⟩ := heq
    have hxx : x = x' := eq_of_root hA (hT x hxT) (hT x' hxT') ht ht' hS
    subst hxx
    rfl
  have hle := Finset.card_le_card_of_injOn _ hmaps hinj
  rw [hPcard] at hle
  exact le_trans hle (card_rootSet_le hA hcard)

/-- **The number of norm-16 vectors of the `(-4)`-eigenlattice is at most `6930`**
(for `Conway99c.IsTarget`). -/
theorem card_norm_sixteen_le (hA : IsTarget A) (hcard : Fintype.card V = 99)
    (T : Finset (V → ℤ)) (hT : ∀ x ∈ T, A *ᵥ x = (-4 : ℤ) • x ∧ x ⬝ᵥ x = 16) :
    T.card ≤ 6930 := by
  have h := eight_mul_card_le hA hcard T hT
  omega

end Conway99e

namespace Conway99

variable {V : Type*} [Fintype V] [DecidableEq V] {A : Matrix V V ℤ}

/-- **The number of norm-16 vectors of the `(-4)`-eigenlattice of an `srg(99,14,1,2)` is at most
`6930 = 99 * 560 / 8`.** -/
theorem card_norm_sixteen_le (hA : IsTarget A) (hcard : Fintype.card V = 99)
    (T : Finset (V → ℤ)) (hT : ∀ x ∈ T, A *ᵥ x = (-4 : ℤ) • x ∧ x ⬝ᵥ x = 16) :
    T.card ≤ 6930 :=
  Conway99e.card_norm_sixteen_le (isTarget_c hA) hcard T hT

end Conway99

#print axioms Conway99e.str
#print axioms Conway99e.norm_eq_sixteen_structure
#print axioms Conway99e.five_le
#print axioms Conway99e.eq_of_root
#print axioms Conway99e.card_indep_four_le
#print axioms Conway99e.card_norm_sixteen_le
#print axioms Conway99.card_norm_sixteen_le
