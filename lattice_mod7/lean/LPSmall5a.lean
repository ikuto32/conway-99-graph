import Mathlib
import ShortVector
import LPDefs
import LPDefs5
import LPSmall4a

/-!
# Layer 5 of the signed vectors, part (a): reindexing by ordered 5-tuples

One more peeling step (`L4.layer_succ'`) on top of `L4.layer4_peel`, `L4.peel4_eq` turns
`120 * ∑ z ∈ mixedLayer5 V, g (qf A z)` into a sum over ordered 5-tuples `(a, b, c, d, e)` of
pairwise distinct vertices (`layer5_qf`):

  `120 * ∑ z ∈ mixedLayer5 V, g (qf A z) = ∑ a b c d e, ddp5 a b c d e * Phi5 g (A a b) … (A d e)`

with `ddp5` the indicator of "pairwise distinct" and `Phi5 g x1 … x10` the sum of
`g (135 - 18 * ∑ ε_u ε_v x_uv + (∑ ε)²)` over the 30 sign vectors `ε` that are not constant
(the pairs are ordered `ab, ac, ad, ae, bc, bd, be, cd, ce, de`).
-/

open Finset

namespace Conway99LP.L5

open Conway99LP.L4

variable {V : Type*} [Fintype V] [DecidableEq V]

/-- Indicator of "pairwise distinct" for five vertices. -/
def ddp5 (a b c d e : V) : ℝ :=
  dd a b * dd a c * dd a d * dd a e * dd b c * dd b d * dd b e * dd c d * dd c e * dd d e

omit [Fintype V] in
theorem ddp5_eq_zero_or (a b c d e : V) :
    ddp5 a b c d e = 0 ∨
      (a ≠ b ∧ a ≠ c ∧ a ≠ d ∧ a ≠ e ∧ b ≠ c ∧ b ≠ d ∧ b ≠ e ∧ c ≠ d ∧ c ≠ e ∧ d ≠ e) := by
  by_cases hab : a = b
  · left; simp [ddp5, dd, hab]
  by_cases hac : a = c
  · left; simp [ddp5, dd, hac]
  by_cases had : a = d
  · left; simp [ddp5, dd, had]
  by_cases hae : a = e
  · left; simp [ddp5, dd, hae]
  by_cases hbc : b = c
  · left; simp [ddp5, dd, hbc]
  by_cases hbd : b = d
  · left; simp [ddp5, dd, hbd]
  by_cases hbe : b = e
  · left; simp [ddp5, dd, hbe]
  by_cases hcd : c = d
  · left; simp [ddp5, dd, hcd]
  by_cases hce : c = e
  · left; simp [ddp5, dd, hce]
  by_cases hde : d = e
  · left; simp [ddp5, dd, hde]
  exact Or.inr ⟨hab, hac, had, hae, hbc, hbd, hbe, hcd, hce, hde⟩

omit [Fintype V] in
/-- The condition "the new position is free" for a vector with four nonzero entries. -/
theorem ite_upd4 {a b c d x : V} {e1 e2 e3 e4 : ℤ} (h1 : e1 ≠ 0) (h2 : e2 ≠ 0) (h3 : e3 ≠ 0)
    (h4 : e4 ≠ 0) (X : ℝ) :
    (if upd4 a b c d e1 e2 e3 e4 x = 0 then X else 0) =
      dd x d * (dd x c * (dd x b * (dd x a * X))) := by
  unfold upd4
  rw [ite_upd h4, ite_upd h3, ite_upd h2, ite_upd h1, ite_eq_left (Pi.zero_apply _)]

omit [Fintype V] in
/-- The vector with five nonzero entries at pairwise distinct positions. -/
theorem upd5_eq {a b c d e : V} (hab : a ≠ b) (hac : a ≠ c) (had : a ≠ d) (hae : a ≠ e)
    (hbc : b ≠ c) (hbd : b ≠ d) (hbe : b ≠ e) (hcd : c ≠ d) (hce : c ≠ e) (hde : d ≠ e)
    (e1 e2 e3 e4 e5 : ℤ) :
    Function.update (upd4 a b c d e1 e2 e3 e4) e e5 =
      Pi.single a e1 + Pi.single b e2 + Pi.single c e3 + Pi.single d e4 + Pi.single e e5 := by
  rw [upd4_eq hab hac had hbc hbd hcd]
  funext w
  simp only [Function.update_apply, Pi.add_apply, Pi.single_apply]
  by_cases h : w = e
  · subst h
    simp [Ne.symm hae, Ne.symm hbe, Ne.symm hce, Ne.symm hde]
  · simp [h]

variable {A : Matrix V V ℤ}

/-- The value of the quadratic form on a vector with five nonzero entries. -/
theorem qf_upd5 (hA : Conway99.IsTarget A) {a b c d e : V} (hab : a ≠ b) (hac : a ≠ c)
    (had : a ≠ d) (hae : a ≠ e) (hbc : b ≠ c) (hbd : b ≠ d) (hbe : b ≠ e) (hcd : c ≠ d)
    (hce : c ≠ e) (hde : d ≠ e) (e1 e2 e3 e4 e5 : ℤ) :
    qf A (Function.update (upd4 a b c d e1 e2 e3 e4) e e5) =
      27 * (e1 * e1 + e2 * e2 + e3 * e3 + e4 * e4 + e5 * e5) -
        18 * (e1 * e2 * A a b + e1 * e3 * A a c + e1 * e4 * A a d + e1 * e5 * A a e +
          e2 * e3 * A b c + e2 * e4 * A b d + e2 * e5 * A b e + e3 * e4 * A c d +
          e3 * e5 * A c e + e4 * e5 * A d e) + (e1 + e2 + e3 + e4 + e5) ^ 2 ∧
    ∑ u, Function.update (upd4 a b c d e1 e2 e3 e4) e e5 u = e1 + e2 + e3 + e4 + e5 := by
  rw [upd5_eq hab hac had hae hbc hbd hbe hcd hce hde]
  have hba := Ne.symm hab
  have hca := Ne.symm hac
  have hda := Ne.symm had
  have hea := Ne.symm hae
  have hcb := Ne.symm hbc
  have hdb := Ne.symm hbd
  have heb := Ne.symm hbe
  have hdc := Ne.symm hcd
  have hec := Ne.symm hce
  have hed := Ne.symm hde
  have h1 : (Pi.single a e1 + Pi.single b e2 + Pi.single c e3 + Pi.single d e4 +
        Pi.single e e5 : V → ℤ) ⬝ᵥ
      (Pi.single a e1 + Pi.single b e2 + Pi.single c e3 + Pi.single d e4 + Pi.single e e5) =
      e1 * e1 + e2 * e2 + e3 * e3 + e4 * e4 + e5 * e5 := by
    simp [hab, hac, had, hae, hbc, hbd, hbe, hcd, hce, hde, hba, hca, hda, hea, hcb, hdb, heb,
      hdc, hec, hed]
  have h2 : (Pi.single a e1 + Pi.single b e2 + Pi.single c e3 + Pi.single d e4 +
        Pi.single e e5 : V → ℤ) ⬝ᵥ
      A.mulVec (Pi.single a e1 + Pi.single b e2 + Pi.single c e3 + Pi.single d e4 +
        Pi.single e e5) =
      2 * (e1 * e2 * A a b + e1 * e3 * A a c + e1 * e4 * A a d + e1 * e5 * A a e +
          e2 * e3 * A b c + e2 * e4 * A b d + e2 * e5 * A b e + e3 * e4 * A c d +
          e3 * e5 * A c e + e4 * e5 * A d e) := by
    simp only [add_dotProduct, single_dotProduct, Matrix.mulVec_add, Matrix.mulVec_single,
      Pi.add_apply, Pi.smul_apply, Matrix.col_apply, MulOpposite.smul_eq_mul_unop,
      MulOpposite.unop_op, hA.diag]
    rw [Conway99.apply_comm hA b a, Conway99.apply_comm hA c a, Conway99.apply_comm hA d a,
      Conway99.apply_comm hA e a, Conway99.apply_comm hA c b, Conway99.apply_comm hA d b,
      Conway99.apply_comm hA e b, Conway99.apply_comm hA d c, Conway99.apply_comm hA e c,
      Conway99.apply_comm hA e d]
    ring
  have h3 : ∑ u, (Pi.single a e1 + Pi.single b e2 + Pi.single c e3 + Pi.single d e4 +
      Pi.single e e5 : V → ℤ) u = e1 + e2 + e3 + e4 + e5 := by
    simp [Finset.sum_add_distrib]
  refine ⟨?_, h3⟩
  rw [qf, h1, h2, h3]
  ring

/-- The value of `qf` on a vector with five entries `±1`, in terms of the adjacency bits. -/
def val5 (e1 e2 e3 e4 e5 x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 : ℤ) : ℤ :=
  135 - 18 * (e1 * e2 * x1 + e1 * e3 * x2 + e1 * e4 * x3 + e1 * e5 * x4 + e2 * e3 * x5 +
    e2 * e4 * x6 + e2 * e5 * x7 + e3 * e4 * x8 + e3 * e5 * x9 + e4 * e5 * x10) +
    (e1 + e2 + e3 + e4 + e5) ^ 2

/-- The sum of `g ∘ qf` over the 30 non-constant sign patterns on a support with adjacency
bits `x`. -/
def Phi5 (g : ℤ → ℝ) (x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 : ℤ) : ℝ :=
  ∑ e1 ∈ pm, ∑ e2 ∈ pm, ∑ e3 ∈ pm, ∑ e4 ∈ pm, ∑ e5 ∈ pm,
    if |e1 + e2 + e3 + e4 + e5| ≤ 4 then g (val5 e1 e2 e3 e4 e5 x1 x2 x3 x4 x5 x6 x7 x8 x9 x10)
    else 0

/-- The summand of the layer sum. -/
def G5 (A : Matrix V V ℤ) (g : ℤ → ℝ) (z : V → ℤ) : ℝ :=
  if |∑ u, z u| ≤ 4 then g (qf A z) else 0

theorem sum_mixedLayer5 (A : Matrix V V ℤ) (g : ℤ → ℝ) :
    ∑ z ∈ mixedLayer5 V, g (qf A z) = ∑ z ∈ signedLayer V 5, G5 A g z := by
  unfold mixedLayer5 G5
  rw [Finset.sum_filter]

/-- Five-fold peeling. -/
theorem layer5_peel (G : (V → ℤ) → ℝ) :
    120 * ∑ z ∈ signedLayer V 5, G z =
      ∑ a, ∑ e1 ∈ pm, ∑ b, ∑ e2 ∈ pm, ∑ c, ∑ e3 ∈ pm, ∑ d, ∑ e4 ∈ pm,
        ddp a b c d * peel G (upd4 a b c d e1 e2 e3 e4) := by
  have s5 : (((4 : ℕ) : ℝ) + 1) * ∑ z ∈ signedLayer V 5, G z = ∑ z ∈ signedLayer V 4, peel G z :=
    layer_succ' 4 G
  rw [← peel4_eq, ← layer4_peel, ← s5]
  push_cast
  ring

/-- The last peeling step, pointwise. -/
theorem peel_upd4 (hA : Conway99.IsTarget A) (g : ℤ → ℝ) (a b c d : V) {e1 e2 e3 e4 : ℤ}
    (he1 : e1 ∈ pm) (he2 : e2 ∈ pm) (he3 : e3 ∈ pm) (he4 : e4 ∈ pm) :
    ddp a b c d * peel (G5 A g) (upd4 a b c d e1 e2 e3 e4) =
      ∑ e, ∑ e5 ∈ pm, ddp5 a b c d e *
        (if |e1 + e2 + e3 + e4 + e5| ≤ 4 then
          g (val5 e1 e2 e3 e4 e5 (A a b) (A a c) (A a d) (A a e) (A b c) (A b d) (A b e) (A c d)
            (A c e) (A d e))
        else 0) := by
  unfold peel
  rw [Finset.mul_sum]
  refine Finset.sum_congr rfl fun e _ => ?_
  rw [Finset.mul_sum]
  refine Finset.sum_congr rfl fun e5 he5 => ?_
  rw [ite_upd4 (pm_ne_zero he1) (pm_ne_zero he2) (pm_ne_zero he3) (pm_ne_zero he4)]
  have hd : ddp a b c d * (dd e d * (dd e c * (dd e b * (dd e a *
      G5 A g (Function.update (upd4 a b c d e1 e2 e3 e4) e e5))))) =
      ddp5 a b c d e * G5 A g (Function.update (upd4 a b c d e1 e2 e3 e4) e e5) := by
    unfold ddp ddp5
    rw [dd_comm e d, dd_comm e c, dd_comm e b, dd_comm e a]
    ring
  rw [hd]
  rcases ddp5_eq_zero_or a b c d e with h0 | ⟨hab, hac, had, hae, hbc, hbd, hbe, hcd, hce, hde⟩
  · rw [h0, zero_mul, zero_mul]
  · obtain ⟨hq, hs⟩ := qf_upd5 hA hab hac had hae hbc hbd hbe hcd hce hde e1 e2 e3 e4 e5
    unfold G5
    rw [hq, hs]
    have q1 : e1 * e1 = 1 := by rcases mem_pm.mp he1 with h | h <;> rw [h] <;> rfl
    have q2 : e2 * e2 = 1 := by rcases mem_pm.mp he2 with h | h <;> rw [h] <;> rfl
    have q3 : e3 * e3 = 1 := by rcases mem_pm.mp he3 with h | h <;> rw [h] <;> rfl
    have q4 : e4 * e4 = 1 := by rcases mem_pm.mp he4 with h | h <;> rw [h] <;> rfl
    have q5 : e5 * e5 = 1 := by rcases mem_pm.mp he5 with h | h <;> rw [h] <;> rfl
    rw [q1, q2, q3, q4, q5]
    rfl

omit [DecidableEq V] in
/-- Commuting a vertex sum past four sign sums. -/
theorem comm_sign4 (s : Finset ℤ) (F : ℤ → ℤ → ℤ → ℤ → V → ℝ) :
    ∑ e1 ∈ s, ∑ e2 ∈ s, ∑ e3 ∈ s, ∑ e4 ∈ s, ∑ x, F e1 e2 e3 e4 x =
      ∑ x, ∑ e1 ∈ s, ∑ e2 ∈ s, ∑ e3 ∈ s, ∑ e4 ∈ s, F e1 e2 e3 e4 x := by
  have h1 : ∀ e1 e2 e3, ∑ e4 ∈ s, ∑ x, F e1 e2 e3 e4 x = ∑ x, ∑ e4 ∈ s, F e1 e2 e3 e4 x :=
    fun e1 e2 e3 => Finset.sum_comm
  have h2 : ∀ e1 e2, ∑ e3 ∈ s, ∑ x, ∑ e4 ∈ s, F e1 e2 e3 e4 x =
      ∑ x, ∑ e3 ∈ s, ∑ e4 ∈ s, F e1 e2 e3 e4 x := fun e1 e2 => Finset.sum_comm
  have h3 : ∀ e1, ∑ e2 ∈ s, ∑ x, ∑ e3 ∈ s, ∑ e4 ∈ s, F e1 e2 e3 e4 x =
      ∑ x, ∑ e2 ∈ s, ∑ e3 ∈ s, ∑ e4 ∈ s, F e1 e2 e3 e4 x := fun e1 => Finset.sum_comm
  simp only [h1, h2, h3]
  exact Finset.sum_comm

/-- Part (a): the layer sum as a sum over ordered 5-tuples of distinct vertices. -/
theorem layer5_qf (hA : Conway99.IsTarget A) (g : ℤ → ℝ) :
    120 * ∑ z ∈ mixedLayer5 V, g (qf A z) =
      ∑ a, ∑ b, ∑ c, ∑ d, ∑ e,
        ddp5 a b c d e * Phi5 g (A a b) (A a c) (A a d) (A a e) (A b c) (A b d) (A b e) (A c d)
          (A c e) (A d e) := by
  rw [sum_mixedLayer5, layer5_peel]
  rw [Finset.sum_congr rfl fun a _ => Finset.sum_congr rfl fun e1 he1 =>
      Finset.sum_congr rfl fun b _ => Finset.sum_congr rfl fun e2 he2 =>
      Finset.sum_congr rfl fun c _ => Finset.sum_congr rfl fun e3 he3 =>
      Finset.sum_congr rfl fun d _ => Finset.sum_congr rfl fun e4 he4 =>
        peel_upd4 hA g a b c d he1 he2 he3 he4]
  rw [sum_reorder pm
    (fun a e1 b e2 c e3 d e4 => ∑ e, ∑ e5 ∈ pm, ddp5 a b c d e *
        (if |e1 + e2 + e3 + e4 + e5| ≤ 4 then
          g (val5 e1 e2 e3 e4 e5 (A a b) (A a c) (A a d) (A a e) (A b c) (A b d) (A b e) (A c d)
            (A c e) (A d e))
        else 0))]
  refine Finset.sum_congr rfl fun a _ => Finset.sum_congr rfl fun b _ =>
    Finset.sum_congr rfl fun c _ => Finset.sum_congr rfl fun d _ => ?_
  rw [comm_sign4 pm
    (fun e1 e2 e3 e4 e => ∑ e5 ∈ pm, ddp5 a b c d e *
        (if |e1 + e2 + e3 + e4 + e5| ≤ 4 then
          g (val5 e1 e2 e3 e4 e5 (A a b) (A a c) (A a d) (A a e) (A b c) (A b d) (A b e) (A c d)
            (A c e) (A d e))
        else 0))]
  refine Finset.sum_congr rfl fun e _ => ?_
  simp only [Phi5, Finset.mul_sum]

end Conway99LP.L5
