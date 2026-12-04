import Mathlib
import ShortVector
import ShortVector2
import LPDefs

/-!
# Small integer vectors and the form `63 ‖P z‖²` for an `srg(99,14,1,2)`

`A` is the adjacency matrix of an `srg(99,14,1,2)` (`Conway99.IsTarget A`), and
`Qv A z = (27 I - 9 A + J) z`, so that `z ⬝ᵥ Qv A z = qf A z`.

* Part A (`Qv_injOn_small`): `Qv A` is injective on the vectors with entries in `{-1,0,1}` and at
  most four nonzero entries; in particular `Qv A z ≠ 0` for such `z ≠ 0` (`Qv_ne_zero_of_small`).
* Part B (`sum_layer1`, `sum_layer2`, `sum_layer3`): the value distribution of `qf A` on the
  vectors with entries in `{-1,0,1}` and exactly `1`, `2`, `3` nonzero entries is given by the
  tables `layerTable1`, `layerTable2`, `layerTable3` of `LPDefs`.
-/

open Matrix Finset

namespace Conway99LP

variable {V : Type*} [Fintype V] [DecidableEq V] {A : Matrix V V ℤ}

/-! ## Part A: injectivity of `27 I - 9 A + J` on small vectors -/

/-- `Qv A z = (27 I - 9 A + J) z`. -/
def Qv (A : Matrix V V ℤ) (z : V → ℤ) : V → ℤ :=
  fun u => 27 * z u - 9 * (A *ᵥ z) u + ∑ v, z v

omit [DecidableEq V] in
theorem dotProduct_Qv (A : Matrix V V ℤ) (z : V → ℤ) : z ⬝ᵥ Qv A z = qf A z := by
  have h1 : z ⬝ᵥ Qv A z =
      ∑ u, (27 * (z u * z u) - 9 * (z u * (A *ᵥ z) u) + z u * ∑ v, z v) :=
    Finset.sum_congr rfl fun u _ => by simp only [Qv]; ring
  rw [h1, Finset.sum_add_distrib, Finset.sum_sub_distrib, ← Finset.mul_sum, ← Finset.mul_sum,
    ← Finset.sum_mul, qf, sq]
  rfl

omit [DecidableEq V] in
theorem Qv_sub (A : Matrix V V ℤ) (z z' : V → ℤ) : Qv A (z - z') = Qv A z - Qv A z' := by
  funext u
  simp only [Qv, Pi.sub_apply, Matrix.mulVec_sub, Finset.sum_sub_distrib]
  ring

omit [DecidableEq V] in
theorem Qv_zero (A : Matrix V V ℤ) : Qv A 0 = 0 := by
  funext u
  simp [Qv]

omit [DecidableEq V] in
theorem sum_abs_eq_card {z : V → ℤ} (hz : ∀ u, z u = -1 ∨ z u = 0 ∨ z u = 1) :
    ∑ u, |z u| = ((Finset.univ.filter fun u => z u ≠ 0).card : ℤ) := by
  rw [← Finset.sum_boole]
  refine Finset.sum_congr rfl fun u _ => ?_
  rcases hz u with h | h | h <;> simp [h]

/-- A vector with entries of absolute value at most `2`, `ℓ¹`-norm at most `8` and
`(27 I - 9 A + J) v = 0` vanishes. -/
theorem eq_zero_of_Qv_eq_zero (hA : Conway99.IsTarget A) {v : V → ℤ}
    (h2 : ∀ u, |v u| ≤ 2) (h8 : ∑ u, |v u| ≤ 8) (h : Qv A v = 0) : v = 0 := by
  have hs : |∑ u, v u| ≤ 8 := (Finset.abs_sum_le_sum_abs _ _).trans h8
  have hQ : ∀ u, 27 * v u - 9 * (A *ᵥ v) u + ∑ w, v w = 0 := fun u => congrFun h u
  have hs0 : ∀ _ : V, ∑ w, v w = 0 := fun u => by
    have h1 := hQ u
    have h3 := abs_le.mp hs
    omega
  have hx : A *ᵥ v = (3 : ℤ) • v := by
    funext u
    have h1 := hQ u
    rw [hs0 u] at h1
    simp only [Pi.smul_apply, smul_eq_mul]
    omega
  by_contra hne
  have hB : Conway99b.IsTarget A := ⟨hA.entries, hA.symm, hA.diag, hA.sq⟩
  have h12 := Conway99b.twelve_le_norm_three hB hx hne
  have h16 : v ⬝ᵥ v ≤ 16 := by
    calc v ⬝ᵥ v = ∑ u, v u * v u := rfl
      _ ≤ ∑ u, 2 * |v u| := Finset.sum_le_sum fun u _ => by
          rw [← abs_mul_abs_self]
          nlinarith [abs_nonneg (v u), h2 u]
      _ = 2 * ∑ u, |v u| := by rw [Finset.mul_sum]
      _ ≤ 16 := by linarith
  have hcase := Conway99b.entries_small (Conway99b.sq_add_seven_abs_le_three hB hx)
    (by linarith)
  have h8' : v ⬝ᵥ v ≤ 8 := by
    calc v ⬝ᵥ v = ∑ u, v u * v u := rfl
      _ = ∑ u, |v u| := Finset.sum_congr rfl fun u _ => by
          rcases hcase u with h | h | h <;> simp [h]
      _ ≤ 8 := h8
  linarith

/-- **Part A.** `27 I - 9 A + J` is injective on the vectors with entries in `{-1,0,1}` and at
most four nonzero entries. -/
theorem Qv_injOn_small (hA : Conway99.IsTarget A) {z z' : V → ℤ}
    (hz : ∀ u, z u = -1 ∨ z u = 0 ∨ z u = 1) (hz' : ∀ u, z' u = -1 ∨ z' u = 0 ∨ z' u = 1)
    (hk : (Finset.univ.filter fun u => z u ≠ 0).card ≤ 4)
    (hk' : (Finset.univ.filter fun u => z' u ≠ 0).card ≤ 4)
    (h : Qv A z = Qv A z') : z = z' := by
  have h2 : ∀ u, |(z - z') u| ≤ 2 := fun u => by
    have h1 := hz u
    have h3 := hz' u
    rw [Pi.sub_apply, abs_le]
    omega
  have h8 : ∑ u, |(z - z') u| ≤ 8 := by
    have hc : (((Finset.univ.filter fun u => z u ≠ 0).card : ℤ)) ≤ 4 := by exact_mod_cast hk
    have hc' : (((Finset.univ.filter fun u => z' u ≠ 0).card : ℤ)) ≤ 4 := by exact_mod_cast hk'
    calc ∑ u, |(z - z') u| ≤ ∑ u, (|z u| + |z' u|) :=
          Finset.sum_le_sum fun u _ => abs_sub (z u) (z' u)
      _ = ∑ u, |z u| + ∑ u, |z' u| := Finset.sum_add_distrib
      _ ≤ 8 := by rw [sum_abs_eq_card hz, sum_abs_eq_card hz']; linarith
  have h0 : Qv A (z - z') = 0 := by rw [Qv_sub, h, sub_self]
  exact sub_eq_zero.mp (eq_zero_of_Qv_eq_zero hA h2 h8 h0)

/-- `27 I - 9 A + J` does not kill a nonzero vector with entries in `{-1,0,1}` and at most four
nonzero entries. -/
theorem Qv_ne_zero_of_small (hA : Conway99.IsTarget A) {z : V → ℤ}
    (hz : ∀ u, z u = -1 ∨ z u = 0 ∨ z u = 1)
    (hk : (Finset.univ.filter fun u => z u ≠ 0).card ≤ 4) (hne : z ≠ 0) : Qv A z ≠ 0 := by
  intro h
  refine hne (Qv_injOn_small hA hz (z' := 0) (fun _ => Or.inr (Or.inl rfl)) hk (by simp) ?_)
  rw [h, Qv_zero]

/-! ## Part B: the layers -/

/-! ### The layer recursion -/

theorem mem_signedLayer {k : ℕ} {z : V → ℤ} :
    z ∈ signedLayer V k ↔ (∀ u, z u = -1 ∨ z u = 0 ∨ z u = 1) ∧
      (Finset.univ.filter fun u => z u ≠ 0).card = k := by
  simp only [signedLayer, Finset.mem_filter, Fintype.mem_piFinset, Finset.mem_insert,
    Finset.mem_singleton]

theorem card_supp_add_single {z : V → ℤ} {u : V} (hu : z u = 0) {e : ℤ} (he : e ≠ 0) :
    (Finset.univ.filter fun w => (z + Pi.single u e : V → ℤ) w ≠ 0).card =
      (Finset.univ.filter fun w => z w ≠ 0).card + 1 := by
  have h : (Finset.univ.filter fun w => (z + Pi.single u e : V → ℤ) w ≠ 0) =
      insert u (Finset.univ.filter fun w => z w ≠ 0) := by
    ext w
    simp only [Finset.mem_filter, Finset.mem_univ, true_and, Finset.mem_insert, Pi.add_apply]
    by_cases hw : w = u
    · subst hw
      simp [hu, he]
    · simp [hw]
  rw [h, Finset.card_insert_of_notMem (by simp [hu])]

theorem add_single_mem {k : ℕ} {z : V → ℤ} {u : V} {e : ℤ} (he : e = 1 ∨ e = -1)
    (hz : z ∈ signedLayer V k) (hzu : z u = 0) : z + Pi.single u e ∈ signedLayer V (k + 1) := by
  have he0 : e ≠ 0 := by rcases he with h | h <;> rw [h] <;> norm_num
  rw [mem_signedLayer] at hz ⊢
  refine ⟨fun w => ?_, ?_⟩
  · by_cases hw : w = u
    · have h1 : (z + Pi.single u e : V → ℤ) w = e := by rw [hw]; simp [hzu]
      rw [h1]
      rcases he with h | h <;> simp [h]
    · have h1 : (z + Pi.single u e : V → ℤ) w = z w := by simp [Pi.single_eq_of_ne hw]
      rw [h1]
      exact hz.1 w
  · rw [card_supp_add_single hzu he0, hz.2]

theorem sub_single_mem {k : ℕ} {z : V → ℤ} {u : V} {e : ℤ} (he0 : e ≠ 0)
    (hz : z ∈ signedLayer V (k + 1)) (hzu : z u = e) : z - Pi.single u e ∈ signedLayer V k := by
  rw [mem_signedLayer] at hz ⊢
  have h0 : (z - Pi.single u e : V → ℤ) u = 0 := by simp [hzu]
  refine ⟨fun w => ?_, ?_⟩
  · by_cases hw : w = u
    · rw [hw, h0]
      exact Or.inr (Or.inl rfl)
    · have h1 : (z - Pi.single u e : V → ℤ) w = z w := by simp [Pi.single_eq_of_ne hw]
      rw [h1]
      exact hz.1 w
  · have h := card_supp_add_single h0 he0
    rw [sub_add_cancel, hz.2] at h
    omega

theorem sum_layer_shift (k : ℕ) (F : (V → ℤ) → ℝ) {e : ℤ} (he : e = 1 ∨ e = -1) :
    ∑ z ∈ signedLayer V (k + 1), ∑ u, (if z u = e then F z else 0) =
      ∑ z ∈ signedLayer V k, ∑ u, (if z u = 0 then F (z + Pi.single u e) else 0) := by
  have he0 : e ≠ 0 := by rcases he with h | h <;> rw [h] <;> norm_num
  have hL : ∑ z ∈ signedLayer V (k + 1), ∑ u, (if z u = e then F z else 0) =
      ∑ p ∈ (signedLayer V (k + 1) ×ˢ (Finset.univ : Finset V)).filter (fun p => p.1 p.2 = e),
        F p.1 := by
    rw [Finset.sum_filter, Finset.sum_product]
  have hR : ∑ z ∈ signedLayer V k, ∑ u, (if z u = 0 then F (z + Pi.single u e) else 0) =
      ∑ p ∈ (signedLayer V k ×ˢ (Finset.univ : Finset V)).filter (fun p => p.1 p.2 = 0),
        F (p.1 + Pi.single p.2 e) := by
    rw [Finset.sum_filter, Finset.sum_product]
  rw [hL, hR]
  refine Finset.sum_nbij' (fun p => (p.1 - Pi.single p.2 e, p.2))
    (fun p => (p.1 + Pi.single p.2 e, p.2)) ?_ ?_ ?_ ?_ ?_
  · rintro ⟨z, u⟩ hp
    simp only [Finset.mem_filter, Finset.mem_product, Finset.mem_univ, and_true] at hp ⊢
    exact ⟨sub_single_mem he0 hp.1 hp.2, by simp [hp.2]⟩
  · rintro ⟨z, u⟩ hp
    simp only [Finset.mem_filter, Finset.mem_product, Finset.mem_univ, and_true] at hp ⊢
    exact ⟨add_single_mem he hp.1 hp.2, by simp [hp.2]⟩
  · rintro ⟨z, u⟩ _
    simp
  · rintro ⟨z, u⟩ _
    simp
  · rintro ⟨z, u⟩ _
    simp

/-- One step of the layer recursion: sum over the ways of adding one signed unit vector outside
the support. -/
def step (F : (V → ℤ) → ℝ) (z : V → ℤ) : ℝ :=
  ∑ u, if z u = 0 then F (z + Pi.single u 1) + F (z + Pi.single u (-1)) else 0

theorem sum_layer_succ (k : ℕ) (F : (V → ℤ) → ℝ) :
    ((k : ℝ) + 1) * ∑ z ∈ signedLayer V (k + 1), F z = ∑ z ∈ signedLayer V k, step F z := by
  have h1 := sum_layer_shift k F (e := 1) (Or.inl rfl)
  have h2 := sum_layer_shift k F (e := -1) (Or.inr rfl)
  have hR : ∑ z ∈ signedLayer V k, step F z =
      (∑ z ∈ signedLayer V k, ∑ u, if z u = 0 then F (z + Pi.single u 1) else 0) +
        ∑ z ∈ signedLayer V k, ∑ u, if z u = 0 then F (z + Pi.single u (-1)) else 0 := by
    rw [← Finset.sum_add_distrib]
    refine Finset.sum_congr rfl fun z _ => ?_
    rw [step, ← Finset.sum_add_distrib]
    refine Finset.sum_congr rfl fun u _ => ?_
    split_ifs <;> simp
  rw [hR, ← h1, ← h2, ← Finset.sum_add_distrib, Finset.mul_sum]
  refine Finset.sum_congr rfl fun z hz => ?_
  rw [mem_signedLayer] at hz
  rw [← Finset.sum_add_distrib]
  have h3 : ∀ u, ((if z u = 1 then F z else 0) + (if z u = -1 then F z else 0)) =
      (if z u ≠ 0 then 1 else 0) * F z := by
    intro u
    rcases hz.1 u with h | h | h <;> simp [h]
  have h4 : (∑ u, if z u ≠ 0 then (1 : ℝ) else 0) = (k : ℝ) + 1 := by
    rw [Finset.sum_boole, hz.2]
    push_cast
    ring
  rw [Finset.sum_congr rfl fun u _ => h3 u, ← Finset.sum_mul, h4]

theorem sum_layer_zero (F : (V → ℤ) → ℝ) : ∑ z ∈ signedLayer V 0, F z = F 0 := by
  have h : signedLayer V 0 = {0} := by
    ext z
    rw [mem_signedLayer, Finset.mem_singleton]
    constructor
    · rintro ⟨-, h⟩
      rw [Finset.card_eq_zero, Finset.filter_eq_empty_iff] at h
      funext u
      have h1 := h (Finset.mem_univ u)
      simpa using h1
    · rintro rfl
      simp
  rw [h, Finset.sum_singleton]

theorem layer1_eq (F : (V → ℤ) → ℝ) : ∑ z ∈ signedLayer V 1, F z = step F 0 := by
  have h : (((0 : ℕ) : ℝ) + 1) * ∑ z ∈ signedLayer V 1, F z = ∑ z ∈ signedLayer V 0, step F z :=
    sum_layer_succ 0 F
  rw [sum_layer_zero, Nat.cast_zero, zero_add, one_mul] at h
  exact h

theorem layer2_eq (F : (V → ℤ) → ℝ) :
    2 * ∑ z ∈ signedLayer V 2, F z = step (step F) 0 := by
  have h : (((1 : ℕ) : ℝ) + 1) * ∑ z ∈ signedLayer V 2, F z = ∑ z ∈ signedLayer V 1, step F z :=
    sum_layer_succ 1 F
  rw [layer1_eq] at h
  rw [← h]
  norm_num

theorem layer3_eq (F : (V → ℤ) → ℝ) :
    6 * ∑ z ∈ signedLayer V 3, F z = step (step (step F)) 0 := by
  have h : (((2 : ℕ) : ℝ) + 1) * ∑ z ∈ signedLayer V 3, F z = ∑ z ∈ signedLayer V 2, step F z :=
    sum_layer_succ 2 F
  have h2 := layer2_eq (step F)
  rw [← h2, ← h]
  push_cast
  ring

/-! ### Evaluating the recursion at `0` -/

theorem step_zero (F : (V → ℤ) → ℝ) :
    step F 0 = ∑ a, (F (Pi.single a 1) + F (Pi.single a (-1))) := by
  simp [step]

theorem step_single (F : (V → ℤ) → ℝ) (a : V) {x : ℤ} (hx : x ≠ 0) :
    step F (Pi.single a x) = ∑ b, if b = a then 0 else
      (F (Pi.single a x + Pi.single b 1) + F (Pi.single a x + Pi.single b (-1))) := by
  unfold step
  refine Finset.sum_congr rfl fun b _ => ?_
  by_cases hb : b = a
  · subst hb
    simp [hx]
  · simp [hb]

theorem step_pair (F : (V → ℤ) → ℝ) {a b : V} (hab : a ≠ b) {x y : ℤ} (hx : x ≠ 0)
    (hy : y ≠ 0) :
    step F (Pi.single a x + Pi.single b y) = ∑ c, if c = a ∨ c = b then 0 else
      (F (Pi.single a x + Pi.single b y + Pi.single c 1) +
        F (Pi.single a x + Pi.single b y + Pi.single c (-1))) := by
  unfold step
  refine Finset.sum_congr rfl fun c _ => ?_
  by_cases hca : c = a
  · have h1 : (Pi.single a x + Pi.single b y : V → ℤ) c ≠ 0 := by
      rw [hca]
      simp [hx, Pi.single_eq_of_ne hab]
    rw [ite_eq_right h1, ite_eq_left (Or.inl hca)]
  · by_cases hcb : c = b
    · have h1 : (Pi.single a x + Pi.single b y : V → ℤ) c ≠ 0 := by
        rw [hcb]
        simp [hy, Pi.single_eq_of_ne (Ne.symm hab)]
      rw [ite_eq_right h1, ite_eq_left (Or.inr hcb)]
    · have h1 : (Pi.single a x + Pi.single b y : V → ℤ) c = 0 := by
        simp [Pi.single_eq_of_ne hca, Pi.single_eq_of_ne hcb]
      rw [ite_eq_left h1, ite_eq_right (by tauto)]

/-- The four signed vectors supported on `{a, b}`. -/
def sgn2 (F : (V → ℤ) → ℝ) (a b : V) : ℝ :=
  F (Pi.single a 1 + Pi.single b 1) + F (Pi.single a 1 + Pi.single b (-1)) +
    F (Pi.single a (-1) + Pi.single b 1) + F (Pi.single a (-1) + Pi.single b (-1))

/-- The eight signed vectors supported on `{a, b, c}`. -/
def sgn3 (F : (V → ℤ) → ℝ) (a b c : V) : ℝ :=
  F (Pi.single a 1 + Pi.single b 1 + Pi.single c 1) +
    F (Pi.single a 1 + Pi.single b 1 + Pi.single c (-1)) +
    F (Pi.single a 1 + Pi.single b (-1) + Pi.single c 1) +
    F (Pi.single a 1 + Pi.single b (-1) + Pi.single c (-1)) +
    F (Pi.single a (-1) + Pi.single b 1 + Pi.single c 1) +
    F (Pi.single a (-1) + Pi.single b 1 + Pi.single c (-1)) +
    F (Pi.single a (-1) + Pi.single b (-1) + Pi.single c 1) +
    F (Pi.single a (-1) + Pi.single b (-1) + Pi.single c (-1))

theorem step2_zero (F : (V → ℤ) → ℝ) :
    step (step F) 0 = ∑ a, ∑ b, if a = b then 0 else sgn2 F a b := by
  have hm : (-1 : ℤ) ≠ 0 := by norm_num
  rw [step_zero]
  refine Finset.sum_congr rfl fun a _ => ?_
  rw [step_single F a one_ne_zero, step_single F a hm, ← Finset.sum_add_distrib]
  refine Finset.sum_congr rfl fun b _ => ?_
  by_cases hab : a = b
  · rw [ite_eq_left hab.symm, ite_eq_left hab.symm, ite_eq_left hab, add_zero]
  · rw [ite_eq_right (Ne.symm hab), ite_eq_right (Ne.symm hab), ite_eq_right hab, sgn2]
    ring

theorem step3_zero (F : (V → ℤ) → ℝ) :
    step (step (step F)) 0 =
      ∑ a, ∑ b, ∑ c, if a = b ∨ c = a ∨ c = b then 0 else sgn3 F a b c := by
  have hm : (-1 : ℤ) ≠ 0 := by norm_num
  rw [step2_zero]
  refine Finset.sum_congr rfl fun a _ => ?_
  refine Finset.sum_congr rfl fun b _ => ?_
  by_cases hab : a = b
  · rw [ite_eq_left hab]
    simp [hab]
  · rw [ite_eq_right hab, sgn2, step_pair F hab one_ne_zero one_ne_zero,
      step_pair F hab one_ne_zero hm, step_pair F hab hm one_ne_zero, step_pair F hab hm hm,
      ← Finset.sum_add_distrib, ← Finset.sum_add_distrib, ← Finset.sum_add_distrib]
    refine Finset.sum_congr rfl fun c _ => ?_
    by_cases hc : c = a ∨ c = b
    · rw [ite_eq_left hc, ite_eq_left hc, ite_eq_left hc, ite_eq_left hc, ite_eq_left (Or.inr hc)]
      norm_num
    · rw [ite_eq_right hc, ite_eq_right hc, ite_eq_right hc, ite_eq_right hc, ite_eq_right (by tauto), sgn3]
      ring

/-! ### The form on sums of unit vectors -/

/-- The bilinear form of `27 I - 9 A + J`. -/
def bl (A : Matrix V V ℤ) (z w : V → ℤ) : ℤ :=
  27 * (z ⬝ᵥ w) - 9 * (z ⬝ᵥ A *ᵥ w) + (∑ u, z u) * ∑ u, w u

omit [DecidableEq V] in
theorem qf_eq_bl (A : Matrix V V ℤ) (z : V → ℤ) : qf A z = bl A z z := by
  unfold qf bl
  rw [sq]

omit [DecidableEq V] in
theorem bl_add_left (A : Matrix V V ℤ) (z z' w : V → ℤ) :
    bl A (z + z') w = bl A z w + bl A z' w := by
  simp only [bl, add_dotProduct, Pi.add_apply, Finset.sum_add_distrib]
  ring

omit [DecidableEq V] in
theorem bl_add_right (A : Matrix V V ℤ) (z w w' : V → ℤ) :
    bl A z (w + w') = bl A z w + bl A z w' := by
  simp only [bl, dotProduct_add, Matrix.mulVec_add, Pi.add_apply, Finset.sum_add_distrib]
  ring

theorem bl_single (A : Matrix V V ℤ) (a b : V) (x y : ℤ) :
    bl A (Pi.single a x) (Pi.single b y) =
      x * y * (27 * (if a = b then 1 else 0) - 9 * A a b + 1) := by
  have h1 : (Pi.single a x : V → ℤ) ⬝ᵥ Pi.single b y = x * (if a = b then y else 0) := by
    rw [single_dotProduct, Pi.single_apply]
  have h2 : (Pi.single a x : V → ℤ) ⬝ᵥ A *ᵥ Pi.single b y = x * (A a b * y) := by
    rw [single_dotProduct]
    simp only [Matrix.mulVec, dotProduct_single]
  have h3 : ∀ (c : V) (t : ℤ), ∑ u, (Pi.single c t : V → ℤ) u = t := fun c t => by simp
  rw [bl, h1, h2, h3, h3]
  split_ifs <;> ring

theorem qf_single (hA : Conway99.IsTarget A) (a : V) (x : ℤ) :
    qf A (Pi.single a x) = 28 * x ^ 2 := by
  rw [qf_eq_bl, bl_single, hA.diag, ite_eq_left rfl]
  ring

theorem qf_pair (hA : Conway99.IsTarget A) {a b : V} (hab : a ≠ b) (x y : ℤ) :
    qf A (Pi.single a x + Pi.single b y) =
      27 * (x ^ 2 + y ^ 2) - 18 * (x * y * A a b) + (x + y) ^ 2 := by
  rw [qf_eq_bl]
  simp only [bl_add_left, bl_add_right, bl_single, hA.diag, Conway99.apply_comm hA b a,
    hab, hab.symm, ↓reduceIte]
  ring

theorem qf_triple (hA : Conway99.IsTarget A) {a b c : V} (hab : a ≠ b) (hac : a ≠ c)
    (hbc : b ≠ c) (x y w : ℤ) :
    qf A (Pi.single a x + Pi.single b y + Pi.single c w) =
      27 * (x ^ 2 + y ^ 2 + w ^ 2) - 18 * (x * y * A a b + x * w * A a c + y * w * A b c) +
        (x + y + w) ^ 2 := by
  rw [qf_eq_bl]
  simp only [bl_add_left, bl_add_right, bl_single, hA.diag, Conway99.apply_comm hA b a,
    Conway99.apply_comm hA c a, Conway99.apply_comm hA c b,
    hab, hac, hbc, hab.symm, hac.symm, hbc.symm, ↓reduceIte]
  ring

/-! ### Counting pairs and triples by adjacency pattern -/

/-- The adjacency matrix `J - I - A` of the complement. -/
def Bm (A : Matrix V V ℤ) : Matrix V V ℤ :=
  fun a b => 1 - (if a = b then 1 else 0) - A a b

omit [Fintype V] in
theorem Bm_apply (A : Matrix V V ℤ) (a b : V) :
    Bm A a b = 1 - (if a = b then 1 else 0) - A a b := rfl

theorem Bm_self (hA : Conway99.IsTarget A) (a : V) : Bm A a a = 0 := by
  rw [Bm_apply, ite_eq_left rfl, hA.diag]
  norm_num

theorem adj_or (hA : Conway99.IsTarget A) {a b : V} (h : a ≠ b) :
    (A a b = 1 ∧ Bm A a b = 0) ∨ (A a b = 0 ∧ Bm A a b = 1) := by
  rw [Bm_apply, ite_eq_right h]
  rcases hA.entries a b with h1 | h1
  · right
    rw [h1]
    exact ⟨rfl, by norm_num⟩
  · left
    rw [h1]
    exact ⟨rfl, by norm_num⟩

theorem rowB (hA : Conway99.IsTarget A) (hcard : Fintype.card V = 99) (a : V) :
    ∑ b, Bm A a b = 84 := by
  simp only [Bm_apply, Finset.sum_sub_distrib, Finset.sum_const, Finset.card_univ, hcard,
    Finset.sum_ite_eq, Finset.mem_univ, ite_true, Conway99.row_sum hA]
  norm_num

theorem sumA_lin (hA : Conway99.IsTarget A) (hcard : Fintype.card V = 99) (c0 c1 c2 : ℤ) :
    ∑ a, ∑ b, A a b * (c0 + (if a = b then c1 else 0) + c2 * A a b) = (c0 + c2) * 1386 := by
  have h : ∀ a b, A a b * (c0 + (if a = b then c1 else 0) + c2 * A a b) =
      (c0 + c2) * A a b := by
    intro a b
    by_cases hab : a = b
    · subst hab
      rw [hA.diag]
      ring
    · rw [ite_eq_right hab]
      rcases hA.entries a b with h1 | h1 <;> rw [h1] <;> ring
  simp only [h, ← Finset.mul_sum, Conway99.row_sum hA, Finset.sum_const, Finset.card_univ,
    hcard]
  norm_num

theorem sumB_lin (hA : Conway99.IsTarget A) (hcard : Fintype.card V = 99) (c0 c1 c2 : ℤ) :
    ∑ a, ∑ b, Bm A a b * (c0 + (if a = b then c1 else 0) + c2 * A a b) = c0 * 8316 := by
  have h : ∀ a b, Bm A a b * (c0 + (if a = b then c1 else 0) + c2 * A a b) =
      c0 * Bm A a b := by
    intro a b
    by_cases hab : a = b
    · subst hab
      rw [Bm_self hA]
      ring
    · rw [ite_eq_right hab]
      rcases adj_or hA hab with ⟨h1, h2⟩ | ⟨h1, h2⟩ <;> rw [h2, h1] <;> ring
  simp only [h, ← Finset.mul_sum, rowB hA hcard, Finset.sum_const, Finset.card_univ, hcard]
  norm_num

theorem sum_AA (hA : Conway99.IsTarget A) (a b : V) :
    ∑ c, A a c * A b c = 2 + (if a = b then 12 else 0) + (-1) * A a b := by
  have h := Conway99.sq_apply hA a b
  calc ∑ c, A a c * A b c = ∑ k, A a k * A k b :=
        Finset.sum_congr rfl fun c _ => by rw [Conway99.apply_comm hA b c]
    _ = 2 + (if a = b then 12 else 0) + (-1) * A a b := by rw [h]; ring

theorem sum_AB (hA : Conway99.IsTarget A) (a b : V) :
    ∑ c, A a c * Bm A b c = 12 + (if a = b then -12 else 0) + 0 * A a b := by
  have h1 : ∑ c, A a c * Bm A b c =
      ∑ c, A a c - ∑ c, A a c * (if b = c then 1 else 0) - ∑ c, A a c * A b c := by
    rw [← Finset.sum_sub_distrib, ← Finset.sum_sub_distrib]
    exact Finset.sum_congr rfl fun c _ => by rw [Bm_apply]; ring
  rw [h1, Conway99.row_sum hA, sum_AA hA]
  simp only [mul_ite, mul_one, mul_zero, Finset.sum_ite_eq, Finset.mem_univ, ite_true]
  split_ifs <;> ring

theorem sum_BA (hA : Conway99.IsTarget A) (a b : V) :
    ∑ c, Bm A a c * A b c = 12 + (if a = b then -12 else 0) + 0 * A a b := by
  calc ∑ c, Bm A a c * A b c = ∑ c, A b c * Bm A a c :=
        Finset.sum_congr rfl fun c _ => mul_comm _ _
    _ = 12 + (if b = a then -12 else 0) + 0 * A b a := sum_AB hA b a
    _ = 12 + (if a = b then -12 else 0) + 0 * A a b := by
        by_cases h : a = b
        · subst h
          rfl
        · rw [ite_eq_right h, ite_eq_right (Ne.symm h)]
          ring

theorem sum_BB (hA : Conway99.IsTarget A) (hcard : Fintype.card V = 99) (a b : V) :
    ∑ c, Bm A a c * Bm A b c = 71 + (if a = b then 13 else 0) + 1 * A a b := by
  have h1 : ∑ c, Bm A a c * Bm A b c =
      ∑ c, Bm A b c - ∑ c, (if a = c then 1 else 0) * Bm A b c - ∑ c, A a c * Bm A b c := by
    rw [← Finset.sum_sub_distrib, ← Finset.sum_sub_distrib]
    exact Finset.sum_congr rfl fun c _ => by rw [Bm_apply A a c]; ring
  rw [h1, rowB hA hcard, sum_AB hA]
  simp only [ite_mul, one_mul, zero_mul, Finset.sum_ite_eq, Finset.mem_univ, ite_true]
  by_cases h : a = b
  · subst h
    rw [Bm_self hA, ite_eq_left rfl, ite_eq_left rfl, hA.diag]
    norm_num
  · rw [Bm_apply, ite_eq_right h, ite_eq_right h, ite_eq_right (Ne.symm h), Conway99.apply_comm hA b a]
    ring

omit [DecidableEq V] in
theorem T_gen (X Y Z : Matrix V V ℤ) :
    ∑ a, ∑ b, ∑ c, X a b * Y a c * Z b c = ∑ a, ∑ b, X a b * ∑ c, Y a c * Z b c := by
  simp only [Finset.mul_sum, mul_assoc]

theorem T_AAA (hA : Conway99.IsTarget A) (hcard : Fintype.card V = 99) :
    ∑ a, ∑ b, ∑ c, A a b * A a c * A b c = 1386 := by
  rw [T_gen A A A]
  simp only [sum_AA hA]
  rw [sumA_lin hA hcard]
  norm_num

theorem T_AAB (hA : Conway99.IsTarget A) (hcard : Fintype.card V = 99) :
    ∑ a, ∑ b, ∑ c, A a b * A a c * Bm A b c = 16632 := by
  rw [T_gen A A (Bm A)]
  simp only [sum_AB hA]
  rw [sumA_lin hA hcard]
  norm_num

theorem T_ABA (hA : Conway99.IsTarget A) (hcard : Fintype.card V = 99) :
    ∑ a, ∑ b, ∑ c, A a b * Bm A a c * A b c = 16632 := by
  rw [T_gen A (Bm A) A]
  simp only [sum_BA hA]
  rw [sumA_lin hA hcard]
  norm_num

theorem T_ABB (hA : Conway99.IsTarget A) (hcard : Fintype.card V = 99) :
    ∑ a, ∑ b, ∑ c, A a b * Bm A a c * Bm A b c = 99792 := by
  rw [T_gen A (Bm A) (Bm A)]
  simp only [sum_BB hA hcard]
  rw [sumA_lin hA hcard]
  norm_num

theorem T_BAA (hA : Conway99.IsTarget A) (hcard : Fintype.card V = 99) :
    ∑ a, ∑ b, ∑ c, Bm A a b * A a c * A b c = 16632 := by
  rw [T_gen (Bm A) A A]
  simp only [sum_AA hA]
  rw [sumB_lin hA hcard]
  norm_num

theorem T_BAB (hA : Conway99.IsTarget A) (hcard : Fintype.card V = 99) :
    ∑ a, ∑ b, ∑ c, Bm A a b * A a c * Bm A b c = 99792 := by
  rw [T_gen (Bm A) A (Bm A)]
  simp only [sum_AB hA]
  rw [sumB_lin hA hcard]
  norm_num

theorem T_BBA (hA : Conway99.IsTarget A) (hcard : Fintype.card V = 99) :
    ∑ a, ∑ b, ∑ c, Bm A a b * Bm A a c * A b c = 99792 := by
  rw [T_gen (Bm A) (Bm A) A]
  simp only [sum_BA hA]
  rw [sumB_lin hA hcard]
  norm_num

theorem T_BBB (hA : Conway99.IsTarget A) (hcard : Fintype.card V = 99) :
    ∑ a, ∑ b, ∑ c, Bm A a b * Bm A a c * Bm A b c = 590436 := by
  rw [T_gen (Bm A) (Bm A) (Bm A)]
  simp only [sum_BB hA hcard]
  rw [sumB_lin hA hcard]
  norm_num

/-! ### Layer 1 -/

/-- **Layer 1.** -/
theorem sum_layer1 (hA : Conway99.IsTarget A) (hcard : Fintype.card V = 99) (g : ℤ → ℝ) :
    ∑ z ∈ signedLayer V 1, g (qf A z) = tableSum layerTable1 g := by
  have h := layer1_eq (V := V) (fun z => g (qf A z))
  rw [step_zero] at h
  simp only [qf_single hA] at h
  rw [h]
  simp only [tableSum, layerTable1, List.map_cons, List.map_nil, List.sum_cons, List.sum_nil,
    Finset.sum_const, Finset.card_univ, hcard]
  norm_num
  ring

/-! ### Layer 2 -/

/-- The contribution of an ordered pair, by adjacency. -/
def pat2 (A : Matrix V V ℤ) (g : ℤ → ℝ) (a b : V) : ℝ :=
  ((A a b : ℤ) : ℝ) * (2 * g 40 + 2 * g 72) + ((Bm A a b : ℤ) : ℝ) * (2 * g 58 + 2 * g 54)

theorem sgn2_eq_of_ne (hA : Conway99.IsTarget A) (g : ℤ → ℝ) {a b : V} (h1 : a ≠ b) :
    sgn2 (fun z => g (qf A z)) a b = pat2 A g a b := by
  rcases adj_or hA h1 with ⟨p1, q1⟩ | ⟨p1, q1⟩ <;>
    simp only [sgn2, pat2, qf_pair hA h1, p1, q1] <;> norm_num <;> ring

theorem sgn2_ite_eq (hA : Conway99.IsTarget A) (g : ℤ → ℝ) (a b : V) :
    (if a = b then 0 else sgn2 (fun z => g (qf A z)) a b) = pat2 A g a b := by
  by_cases h1 : a = b
  · subst h1
    simp [pat2, hA.diag, Bm_self hA]
  · rw [ite_eq_right h1, sgn2_eq_of_ne hA g h1]

/-- **Layer 2.** -/
theorem sum_layer2 (hA : Conway99.IsTarget A) (hcard : Fintype.card V = 99) (g : ℤ → ℝ) :
    ∑ z ∈ signedLayer V 2, g (qf A z) = tableSum layerTable2 g := by
  have h := layer2_eq (V := V) (fun z => g (qf A z))
  rw [step2_zero] at h
  simp only [sgn2_ite_eq hA g, pat2, Finset.sum_add_distrib, ← Finset.sum_mul,
    ← Int.cast_sum] at h
  have hA1 := sumA_lin hA hcard 1 0 0
  have hB1 := sumB_lin hA hcard 1 0 0
  simp only [ite_self, add_zero, zero_mul, mul_one] at hA1 hB1
  rw [hA1, hB1] at h
  simp only [tableSum, layerTable2, List.map_cons, List.map_nil, List.sum_cons, List.sum_nil]
  push_cast at h ⊢
  linarith

/-! ### Layer 3 -/

/-- The contribution of an ordered triple, by adjacency pattern. -/
def pat3 (A : Matrix V V ℤ) (g : ℤ → ℝ) (a b c : V) : ℝ :=
  ((A a b * A a c * A b c : ℤ) : ℝ) * (2 * g 36 + 6 * g 100) +
    ((A a b * A a c * Bm A b c : ℤ) : ℝ) * (2 * g 54 + 2 * g 118 + 4 * g 82) +
    ((A a b * Bm A a c * A b c : ℤ) : ℝ) * (2 * g 54 + 2 * g 118 + 4 * g 82) +
    ((Bm A a b * A a c * A b c : ℤ) : ℝ) * (2 * g 54 + 2 * g 118 + 4 * g 82) +
    ((A a b * Bm A a c * Bm A b c : ℤ) : ℝ) * (2 * g 72 + 2 * g 64 + 4 * g 100) +
    ((Bm A a b * A a c * Bm A b c : ℤ) : ℝ) * (2 * g 72 + 2 * g 64 + 4 * g 100) +
    ((Bm A a b * Bm A a c * A b c : ℤ) : ℝ) * (2 * g 72 + 2 * g 64 + 4 * g 100) +
    ((Bm A a b * Bm A a c * Bm A b c : ℤ) : ℝ) * (2 * g 90 + 6 * g 82)

theorem sgn3_eq_of_ne (hA : Conway99.IsTarget A) (g : ℤ → ℝ) {a b c : V} (h1 : a ≠ b)
    (h2 : a ≠ c) (h3 : b ≠ c) :
    sgn3 (fun z => g (qf A z)) a b c = pat3 A g a b c := by
  rcases adj_or hA h1 with ⟨p1, q1⟩ | ⟨p1, q1⟩ <;>
    rcases adj_or hA h2 with ⟨p2, q2⟩ | ⟨p2, q2⟩ <;>
    rcases adj_or hA h3 with ⟨p3, q3⟩ | ⟨p3, q3⟩ <;>
    simp only [sgn3, pat3, qf_triple hA h1 h2 h3, p1, q1, p2, q2, p3, q3] <;>
    norm_num <;> ring

theorem sgn3_ite_eq (hA : Conway99.IsTarget A) (g : ℤ → ℝ) (a b c : V) :
    (if a = b ∨ c = a ∨ c = b then 0 else sgn3 (fun z => g (qf A z)) a b c) =
      pat3 A g a b c := by
  by_cases h1 : a = b
  · subst h1
    simp [pat3, hA.diag, Bm_self hA]
  by_cases h2 : a = c
  · subst h2
    simp [pat3, hA.diag, Bm_self hA]
  by_cases h3 : b = c
  · subst h3
    simp [pat3, hA.diag, Bm_self hA]
  rw [ite_eq_right (by rintro (h | h | h); exacts [h1 h, h2 h.symm, h3 h.symm]),
    sgn3_eq_of_ne hA g h1 h2 h3]

/-- **Layer 3.** -/
theorem sum_layer3 (hA : Conway99.IsTarget A) (hcard : Fintype.card V = 99) (g : ℤ → ℝ) :
    ∑ z ∈ signedLayer V 3, g (qf A z) = tableSum layerTable3 g := by
  have h := layer3_eq (V := V) (fun z => g (qf A z))
  rw [step3_zero] at h
  simp only [sgn3_ite_eq hA g, pat3, Finset.sum_add_distrib, ← Finset.sum_mul,
    ← Int.cast_sum] at h
  rw [T_AAA hA hcard, T_AAB hA hcard, T_ABA hA hcard, T_BAA hA hcard, T_ABB hA hcard,
    T_BAB hA hcard, T_BBA hA hcard, T_BBB hA hcard] at h
  simp only [tableSum, layerTable3, List.map_cons, List.map_nil, List.sum_cons, List.sum_nil]
  push_cast at h ⊢
  linarith

end Conway99LP

#print axioms Conway99LP.dotProduct_Qv
#print axioms Conway99LP.Qv_injOn_small
#print axioms Conway99LP.Qv_ne_zero_of_small
#print axioms Conway99LP.sum_layer1
#print axioms Conway99LP.sum_layer2
#print axioms Conway99LP.sum_layer3
