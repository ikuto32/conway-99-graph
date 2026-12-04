import Mathlib
import ShortVector
import LPDefs

/-!
# Layer 4 of the signed vectors, part (a): reindexing by ordered 4-tuples

`(k + 1) * ∑ z ∈ signedLayer V (k + 1), G z` is a sum over `signedLayer V k` of the vectors
obtained by filling one more coordinate with `±1` (`layer_succ`: double count of the pairs
(vector, nonzero coordinate)).  Four such steps (`layer4_peel`, `peel4_eq`) turn
`24 * ∑ z ∈ signedLayer V 4, G z` into a sum over ordered 4-tuples `(a, b, c, d)` of pairwise
distinct vertices and four signs.  For `G = g ∘ qf A` the summand only depends on the signs and on
the six adjacency bits of the tuple (`qf_upd4`), which gives `layer4_qf`:

  `24 * ∑ z ∈ signedLayer V 4, g (qf A z) = ∑ a b c d, ddp a b c d * Phi g (A a b) … (A c d)`

with `ddp` the indicator of "pairwise distinct" and `Phi g x1 … x6` the sum of
`g (108 - 18 * ∑ ε_u ε_v x_uv + (∑ ε)²)` over the 16 sign vectors `ε`.
-/

open Finset

namespace Conway99LP.L4

variable {V : Type*} [Fintype V] [DecidableEq V]

/-- The two signs. -/
def pm : Finset ℤ := {1, -1}

theorem pm_ne : (1 : ℤ) ≠ -1 := by decide

theorem mem_pm {e : ℤ} : e ∈ pm ↔ e = 1 ∨ e = -1 := by
  simp [pm]

theorem pm_ne_zero {e : ℤ} (he : e ∈ pm) : e ≠ 0 := by
  rcases mem_pm.mp he with h | h <;> rw [h] <;> decide

theorem sum_pm (f : ℤ → ℝ) : ∑ e ∈ pm, f e = f 1 + f (-1) :=
  Finset.sum_pair pm_ne

theorem mem_signedLayer {k : ℕ} {z : V → ℤ} :
    z ∈ signedLayer V k ↔
      (∀ u, z u = -1 ∨ z u = 0 ∨ z u = 1) ∧ (univ.filter fun u => z u ≠ 0).card = k := by
  simp [signedLayer, Fintype.mem_piFinset]

theorem signedLayer_zero : signedLayer V 0 = {0} := by
  ext z
  rw [mem_signedLayer, Finset.mem_singleton, Finset.card_eq_zero, Finset.filter_eq_empty_iff]
  constructor
  · rintro ⟨-, h⟩
    funext u
    have := h (Finset.mem_univ u)
    simpa using this
  · rintro rfl
    exact ⟨fun u => Or.inr (Or.inl rfl), fun u _ => by simp⟩

/-- Support of `update z u ε` for `ε ≠ 0`. -/
theorem supp_update_ne {z : V → ℤ} {u : V} {ε : ℤ} (hε : ε ≠ 0) :
    (univ.filter fun w => Function.update z u ε w ≠ 0) = insert u (univ.filter fun w => z w ≠ 0) := by
  ext w
  by_cases h : w = u
  · subst h
    simp [hε]
  · simp [h]

/-- Support of `update z u 0`. -/
theorem supp_update_zero {z : V → ℤ} {u : V} :
    (univ.filter fun w => Function.update z u 0 w ≠ 0) = (univ.filter fun w => z w ≠ 0).erase u := by
  ext w
  by_cases h : w = u
  · subst h
    simp
  · simp [h]

theorem update_mem_layer {k : ℕ} {z : V → ℤ} {u : V} {ε : ℤ} (hz : z ∈ signedLayer V k)
    (hu : z u = 0) (hε : ε ∈ pm) : Function.update z u ε ∈ signedLayer V (k + 1) := by
  rw [mem_signedLayer] at hz ⊢
  have hε' := mem_pm.mp hε
  have hε0 : ε ≠ 0 := by rcases hε' with h | h <;> rw [h] <;> decide
  refine ⟨fun w => ?_, ?_⟩
  · by_cases h : w = u
    · subst h
      rw [Function.update_self]
      rcases hε' with h | h <;> simp [h]
    · rw [Function.update_of_ne h]
      exact hz.1 w
  · rw [supp_update_ne hε0, Finset.card_insert_of_notMem (by simp [hu]), hz.2]

theorem update_zero_mem_layer {k : ℕ} {z : V → ℤ} {u : V} (hz : z ∈ signedLayer V (k + 1))
    (hu : z u ≠ 0) : Function.update z u 0 ∈ signedLayer V k := by
  rw [mem_signedLayer] at hz ⊢
  refine ⟨fun w => ?_, ?_⟩
  · by_cases h : w = u
    · subst h
      rw [Function.update_self]
      exact Or.inr (Or.inl rfl)
    · rw [Function.update_of_ne h]
      exact hz.1 w
  · rw [supp_update_zero, Finset.card_erase_of_mem (by simp [hu]), hz.2]
    rfl

/-- Peeling off one nonzero coordinate. -/
theorem layer_succ (k : ℕ) (G : (V → ℤ) → ℝ) :
    ((k : ℝ) + 1) * ∑ z ∈ signedLayer V (k + 1), G z =
      ∑ z ∈ signedLayer V k, ∑ u, ∑ ε ∈ pm,
        if z u = 0 then G (Function.update z u ε) else 0 := by
  have h1 : ((k : ℝ) + 1) * ∑ z ∈ signedLayer V (k + 1), G z =
      ∑ u, ∑ z ∈ (signedLayer V (k + 1)).filter (fun z => z u ≠ 0), G z := by
    rw [Finset.mul_sum]
    have h : ∀ z ∈ signedLayer V (k + 1),
        ((k : ℝ) + 1) * G z = ∑ u, if z u ≠ 0 then G z else 0 := by
      intro z hz
      rw [← Finset.sum_filter, Finset.sum_const, (mem_signedLayer.mp hz).2]
      simp
    rw [Finset.sum_congr rfl h, Finset.sum_comm]
    refine Finset.sum_congr rfl fun u _ => ?_
    rw [Finset.sum_filter]
  have h2 : (∑ z ∈ signedLayer V k, ∑ u, ∑ ε ∈ pm,
        if z u = 0 then G (Function.update z u ε) else 0) =
      ∑ u, ∑ p ∈ ((signedLayer V k).filter (fun z => z u = 0)) ×ˢ pm,
        G (Function.update p.1 u p.2) := by
    rw [Finset.sum_comm]
    refine Finset.sum_congr rfl fun u _ => ?_
    rw [Finset.sum_product, Finset.sum_filter]
    refine Finset.sum_congr rfl fun z _ => ?_
    split_ifs <;> simp
  rw [h1, h2]
  refine Finset.sum_congr rfl fun u _ => ?_
  symm
  refine Finset.sum_nbij' (fun p => Function.update p.1 u p.2)
    (fun z => (Function.update z u 0, z u)) ?_ ?_ ?_ ?_ ?_
  · rintro ⟨z, ε⟩ hp
    rw [Finset.mem_product, Finset.mem_filter] at hp
    rw [Finset.mem_filter]
    refine ⟨update_mem_layer hp.1.1 hp.1.2 hp.2, ?_⟩
    simp only [Function.update_self]
    exact pm_ne_zero hp.2
  · intro z hz
    rw [Finset.mem_filter] at hz
    rw [Finset.mem_product, Finset.mem_filter]
    refine ⟨⟨update_zero_mem_layer hz.1 hz.2, by simp⟩, ?_⟩
    rw [mem_pm]
    rcases (mem_signedLayer.mp hz.1).1 u with h | h | h
    · exact Or.inr h
    · exact absurd h hz.2
    · exact Or.inl h
  · rintro ⟨z, ε⟩ hp
    rw [Finset.mem_product, Finset.mem_filter] at hp
    have hz : z u = 0 := hp.1.2
    simp only [Function.update_idem, Function.update_self]
    rw [← hz, Function.update_eq_self]
  · intro z _
    simp only [Function.update_idem, Function.update_eq_self]
  · intro p _
    rfl

/-- One peeling step as an operator on functions. -/
def peel (G : (V → ℤ) → ℝ) (z : V → ℤ) : ℝ :=
  ∑ u, ∑ ε ∈ pm, if z u = 0 then G (Function.update z u ε) else 0

theorem layer_succ' (k : ℕ) (G : (V → ℤ) → ℝ) :
    ((k : ℝ) + 1) * ∑ z ∈ signedLayer V (k + 1), G z = ∑ z ∈ signedLayer V k, peel G z :=
  layer_succ k G

/-- Four-fold peeling. -/
theorem layer4_peel (G : (V → ℤ) → ℝ) :
    24 * ∑ z ∈ signedLayer V 4, G z = peel (peel (peel (peel G))) (0 : V → ℤ) := by
  have s4 : (((3 : ℕ) : ℝ) + 1) * ∑ z ∈ signedLayer V 4, G z = ∑ z ∈ signedLayer V 3, peel G z :=
    layer_succ' 3 G
  have s3 : (((2 : ℕ) : ℝ) + 1) * ∑ z ∈ signedLayer V 3, peel G z =
      ∑ z ∈ signedLayer V 2, peel (peel G) z := layer_succ' 2 (peel G)
  have s2 : (((1 : ℕ) : ℝ) + 1) * ∑ z ∈ signedLayer V 2, peel (peel G) z =
      ∑ z ∈ signedLayer V 1, peel (peel (peel G)) z := layer_succ' 1 (peel (peel G))
  have s1 : (((0 : ℕ) : ℝ) + 1) * ∑ z ∈ signedLayer V 1, peel (peel (peel G)) z =
      ∑ z ∈ signedLayer V 0, peel (peel (peel (peel G))) z := layer_succ' 0 (peel (peel (peel G)))
  rw [signedLayer_zero, Finset.sum_singleton] at s1
  rw [← s1, ← s2, ← s3, ← s4]
  push_cast
  ring

/-- Indicator of `u ≠ v`. -/
def dd (u v : V) : ℝ := if u = v then 0 else 1

omit [Fintype V] in
theorem dd_comm (u v : V) : dd u v = dd v u := by
  unfold dd
  by_cases h : u = v
  · rw [ite_eq_left h, ite_eq_left h.symm]
  · rw [ite_eq_right h, ite_eq_right (Ne.symm h)]

omit [Fintype V] in
theorem ite_upd {z : V → ℤ} {u w : V} {ε : ℤ} (hε : ε ≠ 0) (X : ℝ) :
    (if Function.update z u ε w = 0 then X else 0) = dd w u * (if z w = 0 then X else 0) := by
  by_cases h : w = u
  · subst h
    simp [hε, dd]
  · simp [h, dd]

/-- The vector with entries `e1, e2, e3, e4` at `a, b, c, d`. -/
def upd4 (a b c d : V) (e1 e2 e3 e4 : ℤ) : V → ℤ :=
  Function.update (Function.update (Function.update (Function.update (0 : V → ℤ) a e1) b e2)
    c e3) d e4

/-- Indicator of "pairwise distinct". -/
def ddp (a b c d : V) : ℝ := dd a b * dd a c * dd a d * dd b c * dd b d * dd c d

/-- The four-fold peeling as a sum over ordered tuples of distinct vertices and signs. -/
theorem peel4_eq (G : (V → ℤ) → ℝ) :
    peel (peel (peel (peel G))) (0 : V → ℤ) =
      ∑ a, ∑ e1 ∈ pm, ∑ b, ∑ e2 ∈ pm, ∑ c, ∑ e3 ∈ pm, ∑ d, ∑ e4 ∈ pm,
        ddp a b c d * G (upd4 a b c d e1 e2 e3 e4) := by
  simp only [peel]
  refine Finset.sum_congr rfl fun a _ => Finset.sum_congr rfl fun e1 he1 => ?_
  rw [ite_eq_left (Pi.zero_apply _)]
  refine Finset.sum_congr rfl fun b _ => Finset.sum_congr rfl fun e2 he2 => ?_
  rw [ite_upd (pm_ne_zero he1), ite_eq_left (Pi.zero_apply _), Finset.mul_sum]
  refine Finset.sum_congr rfl fun c _ => ?_
  rw [Finset.mul_sum]
  refine Finset.sum_congr rfl fun e3 he3 => ?_
  rw [ite_upd (pm_ne_zero he2), ite_upd (pm_ne_zero he1), ite_eq_left (Pi.zero_apply _), Finset.mul_sum,
    Finset.mul_sum, Finset.mul_sum]
  refine Finset.sum_congr rfl fun d _ => ?_
  rw [Finset.mul_sum, Finset.mul_sum, Finset.mul_sum]
  refine Finset.sum_congr rfl fun e4 _ => ?_
  rw [ite_upd (pm_ne_zero he3), ite_upd (pm_ne_zero he2), ite_upd (pm_ne_zero he1), ite_eq_left (Pi.zero_apply _)]
  unfold ddp upd4
  rw [dd_comm b a, dd_comm c b, dd_comm c a, dd_comm d c, dd_comm d b, dd_comm d a]
  ring

omit [DecidableEq V] in
/-- Commuting the sign sums past the vertex sums. -/
theorem sum_reorder (s : Finset ℤ) (F : V → ℤ → V → ℤ → V → ℤ → V → ℤ → ℝ) :
    ∑ a, ∑ e1 ∈ s, ∑ b, ∑ e2 ∈ s, ∑ c, ∑ e3 ∈ s, ∑ d, ∑ e4 ∈ s, F a e1 b e2 c e3 d e4 =
      ∑ a, ∑ b, ∑ c, ∑ d, ∑ e1 ∈ s, ∑ e2 ∈ s, ∑ e3 ∈ s, ∑ e4 ∈ s, F a e1 b e2 c e3 d e4 := by
  refine Finset.sum_congr rfl fun a _ => ?_
  rw [Finset.sum_comm]
  refine Finset.sum_congr rfl fun b _ => ?_
  have h1 : ∀ e1 ∈ s, ∑ e2 ∈ s, ∑ c, ∑ e3 ∈ s, ∑ d, ∑ e4 ∈ s, F a e1 b e2 c e3 d e4 =
      ∑ c, ∑ d, ∑ e2 ∈ s, ∑ e3 ∈ s, ∑ e4 ∈ s, F a e1 b e2 c e3 d e4 := by
    intro e1 _
    rw [Finset.sum_comm]
    refine Finset.sum_congr rfl fun c _ => ?_
    have h2 : ∀ e2 ∈ s, ∑ e3 ∈ s, ∑ d, ∑ e4 ∈ s, F a e1 b e2 c e3 d e4 =
        ∑ d, ∑ e3 ∈ s, ∑ e4 ∈ s, F a e1 b e2 c e3 d e4 := fun e2 _ => Finset.sum_comm
    rw [Finset.sum_congr rfl h2, Finset.sum_comm]
  rw [Finset.sum_congr rfl h1, Finset.sum_comm]
  refine Finset.sum_congr rfl fun c _ => ?_
  rw [Finset.sum_comm]

omit [Fintype V] in
/-- The vector `upd4` for pairwise distinct positions, as a sum of `Pi.single`s. -/
theorem upd4_eq {a b c d : V} (hab : a ≠ b) (hac : a ≠ c) (had : a ≠ d) (hbc : b ≠ c)
    (hbd : b ≠ d) (hcd : c ≠ d) (e1 e2 e3 e4 : ℤ) :
    upd4 a b c d e1 e2 e3 e4 =
      Pi.single a e1 + Pi.single b e2 + Pi.single c e3 + Pi.single d e4 := by
  funext w
  simp only [upd4, Function.update_apply, Pi.add_apply, Pi.single_apply, Pi.zero_apply]
  by_cases h4 : w = d
  · subst h4
    simp [Ne.symm had, Ne.symm hbd, Ne.symm hcd]
  · by_cases h3 : w = c
    · subst h3
      simp [h4, Ne.symm hac, Ne.symm hbc]
    · by_cases h2 : w = b
      · subst h2
        simp [h4, h3, Ne.symm hab]
      · simp [h4, h3, h2]

variable {A : Matrix V V ℤ}

/-- The value of the quadratic form on a vector with four nonzero entries. -/
theorem qf_upd4 (hA : Conway99.IsTarget A) {a b c d : V} (hab : a ≠ b) (hac : a ≠ c)
    (had : a ≠ d) (hbc : b ≠ c) (hbd : b ≠ d) (hcd : c ≠ d) (e1 e2 e3 e4 : ℤ) :
    qf A (upd4 a b c d e1 e2 e3 e4) =
      27 * (e1 * e1 + e2 * e2 + e3 * e3 + e4 * e4) -
        18 * (e1 * e2 * A a b + e1 * e3 * A a c + e1 * e4 * A a d + e2 * e3 * A b c +
          e2 * e4 * A b d + e3 * e4 * A c d) + (e1 + e2 + e3 + e4) ^ 2 := by
  rw [upd4_eq hab hac had hbc hbd hcd]
  have hba := Ne.symm hab
  have hca := Ne.symm hac
  have hda := Ne.symm had
  have hcb := Ne.symm hbc
  have hdb := Ne.symm hbd
  have hdc := Ne.symm hcd
  have h1 : (Pi.single a e1 + Pi.single b e2 + Pi.single c e3 + Pi.single d e4 : V → ℤ) ⬝ᵥ
      (Pi.single a e1 + Pi.single b e2 + Pi.single c e3 + Pi.single d e4) =
      e1 * e1 + e2 * e2 + e3 * e3 + e4 * e4 := by
    simp [hab, hac, had, hbc, hbd, hcd, hba, hca, hda, hcb, hdb, hdc]
  have h2 : (Pi.single a e1 + Pi.single b e2 + Pi.single c e3 + Pi.single d e4 : V → ℤ) ⬝ᵥ
      A.mulVec (Pi.single a e1 + Pi.single b e2 + Pi.single c e3 + Pi.single d e4) =
      2 * (e1 * e2 * A a b + e1 * e3 * A a c + e1 * e4 * A a d + e2 * e3 * A b c +
          e2 * e4 * A b d + e3 * e4 * A c d) := by
    simp only [add_dotProduct, single_dotProduct, Matrix.mulVec_add, Matrix.mulVec_single,
      Pi.add_apply, Pi.smul_apply, Matrix.col_apply, MulOpposite.smul_eq_mul_unop,
      MulOpposite.unop_op, hA.diag]
    rw [Conway99.apply_comm hA b a, Conway99.apply_comm hA c a, Conway99.apply_comm hA d a,
      Conway99.apply_comm hA c b, Conway99.apply_comm hA d b, Conway99.apply_comm hA d c]
    ring
  have h3 : ∑ u, (Pi.single a e1 + Pi.single b e2 + Pi.single c e3 + Pi.single d e4 : V → ℤ) u =
      e1 + e2 + e3 + e4 := by
    simp [Finset.sum_add_distrib]
  rw [qf, h1, h2, h3]
  ring

/-- The value of `qf` on a vector with four entries `±1`, in terms of the adjacency bits. -/
def val (e1 e2 e3 e4 x1 x2 x3 x4 x5 x6 : ℤ) : ℤ :=
  108 - 18 * (e1 * e2 * x1 + e1 * e3 * x2 + e1 * e4 * x3 + e2 * e3 * x4 + e2 * e4 * x5 +
    e3 * e4 * x6) + (e1 + e2 + e3 + e4) ^ 2

/-- The sum of `g ∘ qf` over the 16 sign patterns on a support with adjacency bits `x`. -/
def Phi (g : ℤ → ℝ) (x1 x2 x3 x4 x5 x6 : ℤ) : ℝ :=
  ∑ e1 ∈ pm, ∑ e2 ∈ pm, ∑ e3 ∈ pm, ∑ e4 ∈ pm, g (val e1 e2 e3 e4 x1 x2 x3 x4 x5 x6)

omit [Fintype V] in
theorem ddp_eq_zero_or (a b c d : V) :
    ddp a b c d = 0 ∨ (a ≠ b ∧ a ≠ c ∧ a ≠ d ∧ b ≠ c ∧ b ≠ d ∧ c ≠ d) := by
  by_cases hab : a = b
  · left; simp [ddp, dd, hab]
  by_cases hac : a = c
  · left; simp [ddp, dd, hac]
  by_cases had : a = d
  · left; simp [ddp, dd, had]
  by_cases hbc : b = c
  · left; simp [ddp, dd, hbc]
  by_cases hbd : b = d
  · left; simp [ddp, dd, hbd]
  by_cases hcd : c = d
  · left; simp [ddp, dd, hcd]
  exact Or.inr ⟨hab, hac, had, hbc, hbd, hcd⟩

/-- Part (a): the layer sum as a sum over ordered 4-tuples of distinct vertices. -/
theorem layer4_qf (hA : Conway99.IsTarget A) (g : ℤ → ℝ) :
    24 * ∑ z ∈ signedLayer V 4, g (qf A z) =
      ∑ a, ∑ b, ∑ c, ∑ d,
        ddp a b c d * Phi g (A a b) (A a c) (A a d) (A b c) (A b d) (A c d) := by
  rw [layer4_peel, peel4_eq]
  have h : ∀ a, ∀ e1 ∈ pm, ∀ b, ∀ e2 ∈ pm, ∀ c, ∀ e3 ∈ pm, ∀ d, ∀ e4 ∈ pm,
      ddp a b c d * g (qf A (upd4 a b c d e1 e2 e3 e4)) =
        ddp a b c d * g (val e1 e2 e3 e4 (A a b) (A a c) (A a d) (A b c) (A b d) (A c d)) := by
    intro a e1 he1 b e2 he2 c e3 he3 d e4 he4
    rcases ddp_eq_zero_or a b c d with h0 | ⟨hab, hac, had, hbc, hbd, hcd⟩
    · rw [h0, zero_mul, zero_mul]
    · rw [qf_upd4 hA hab hac had hbc hbd hcd]
      have q1 : e1 * e1 = 1 := by rcases mem_pm.mp he1 with h | h <;> rw [h] <;> rfl
      have q2 : e2 * e2 = 1 := by rcases mem_pm.mp he2 with h | h <;> rw [h] <;> rfl
      have q3 : e3 * e3 = 1 := by rcases mem_pm.mp he3 with h | h <;> rw [h] <;> rfl
      have q4 : e4 * e4 = 1 := by rcases mem_pm.mp he4 with h | h <;> rw [h] <;> rfl
      rw [q1, q2, q3, q4]
      rfl
  have h' : (∑ a, ∑ e1 ∈ pm, ∑ b, ∑ e2 ∈ pm, ∑ c, ∑ e3 ∈ pm, ∑ d, ∑ e4 ∈ pm,
      ddp a b c d * g (qf A (upd4 a b c d e1 e2 e3 e4))) =
      ∑ a, ∑ e1 ∈ pm, ∑ b, ∑ e2 ∈ pm, ∑ c, ∑ e3 ∈ pm, ∑ d, ∑ e4 ∈ pm,
        ddp a b c d * g (val e1 e2 e3 e4 (A a b) (A a c) (A a d) (A b c) (A b d) (A c d)) :=
    Finset.sum_congr rfl fun a _ => Finset.sum_congr rfl fun e1 he1 =>
      Finset.sum_congr rfl fun b _ => Finset.sum_congr rfl fun e2 he2 =>
      Finset.sum_congr rfl fun c _ => Finset.sum_congr rfl fun e3 he3 =>
      Finset.sum_congr rfl fun d _ => Finset.sum_congr rfl fun e4 he4 =>
        h a e1 he1 b e2 he2 c e3 he3 d e4 he4
  rw [h', sum_reorder pm
    (fun a e1 b e2 c e3 d e4 =>
      ddp a b c d * g (val e1 e2 e3 e4 (A a b) (A a c) (A a d) (A b c) (A b d) (A c d)))]
  refine Finset.sum_congr rfl fun a _ => Finset.sum_congr rfl fun b _ =>
    Finset.sum_congr rfl fun c _ => Finset.sum_congr rfl fun d _ => ?_
  simp only [Phi, Finset.mul_sum]

end Conway99LP.L4
