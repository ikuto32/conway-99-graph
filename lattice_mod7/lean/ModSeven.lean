import Mathlib

/-!
# A matrix identity mod 7 for a putative srg(99, 14, 1, 2)

With `A` the adjacency matrix, `J` the all-ones matrix and `N = A - 3 • 1 + 3 • J`:

* `Conway99Mod7.N_mul_N` : `N * N = 21 • 1 - 7 • A + 959 • J` over `ℤ`;
* `Conway99Mod7.N_map_mul_N_map` : `N * N = 0` over `ZMod 7`;
* `Conway99Mod7.two_mul_rank_le` : `2 * rank (N mod 7) ≤ 99`.

The structure `IsTarget` is a verbatim copy of the one in `ShortVector.lean`
(namespace `Conway99`); it is duplicated here, in a different namespace, because the
two files are compiled stand-alone with `lake env lean` and cannot import each other.
-/

open Matrix Finset

namespace Conway99Mod7

/-- Adjacency matrix of a strongly regular graph with parameters `(v, 14, 1, 2)`. -/
structure IsTarget {V : Type*} [Fintype V] [DecidableEq V] (A : Matrix V V ℤ) : Prop where
  entries : ∀ i j, A i j = 0 ∨ A i j = 1
  symm : A.IsSymm
  diag : ∀ i, A i i = 0
  sq : A * A = (12 : ℤ) • (1 : Matrix V V ℤ) - A + (2 : ℤ) • Matrix.of (fun _ _ => (1 : ℤ))

variable {V : Type*} [Fintype V] [DecidableEq V]

/-- The all-ones matrix. -/
def J (V : Type*) : Matrix V V ℤ := Matrix.of (fun _ _ => (1 : ℤ))

/-- `N = A - 3 • 1 + 3 • J`. -/
def N (A : Matrix V V ℤ) : Matrix V V ℤ :=
  A - (3 : ℤ) • (1 : Matrix V V ℤ) + (3 : ℤ) • J V

omit [Fintype V] in
/-- `N` and `J` unfold definitionally to the explicit expression. -/
theorem N_def (A : Matrix V V ℤ) :
    N A = A - (3 : ℤ) • (1 : Matrix V V ℤ) + (3 : ℤ) • Matrix.of (fun _ _ => (1 : ℤ)) :=
  rfl

variable {A : Matrix V V ℤ}

theorem sq_apply (hA : IsTarget A) (i j : V) :
    ∑ k, A i k * A k j = (if i = j then 12 else 0) - A i j + 2 := by
  have h := congrFun (congrFun hA.sq i) j
  simp only [Matrix.mul_apply, Matrix.sub_apply, Matrix.add_apply, Matrix.smul_apply,
    Matrix.one_apply, Matrix.of_apply, smul_eq_mul] at h
  rw [h]
  split_ifs <;> ring

theorem apply_comm (hA : IsTarget A) (i j : V) : A i j = A j i :=
  hA.symm.apply j i

theorem entry_mul_self (hA : IsTarget A) (i j : V) : A i j * A i j = A i j := by
  rcases hA.entries i j with h | h <;> simp [h]

theorem row_sum (hA : IsTarget A) (i : V) : ∑ j, A i j = 14 := by
  have h := sq_apply hA i i
  simp only [↓reduceIte, hA.diag i] at h
  calc ∑ j, A i j = ∑ k, A i k * A k i := by
        refine Finset.sum_congr rfl fun k _ => ?_
        rw [apply_comm hA k i, entry_mul_self hA]
    _ = 14 := by rw [h]; norm_num

theorem col_sum (hA : IsTarget A) (j : V) : ∑ i, A i j = 14 := by
  rw [← row_sum hA j]
  exact Finset.sum_congr rfl fun i _ => apply_comm hA i j

theorem A_mul_J (hA : IsTarget A) : A * J V = (14 : ℤ) • J V := by
  ext i j
  simp only [Matrix.mul_apply, J, Matrix.of_apply, mul_one, Matrix.smul_apply, smul_eq_mul]
  exact row_sum hA i

theorem J_mul_A (hA : IsTarget A) : J V * A = (14 : ℤ) • J V := by
  ext i j
  simp only [Matrix.mul_apply, J, Matrix.of_apply, one_mul, mul_one, Matrix.smul_apply,
    smul_eq_mul]
  exact col_sum hA j

omit [DecidableEq V] in
theorem J_mul_J (hcard : Fintype.card V = 99) : J V * J V = (99 : ℤ) • J V := by
  ext i j
  simp [Matrix.mul_apply, J, hcard]

/-- (a) The identity over `ℤ`. -/
theorem N_mul_N (hA : IsTarget A) (hcard : Fintype.card V = 99) :
    N A * N A = (21 : ℤ) • (1 : Matrix V V ℤ) - (7 : ℤ) • A + (959 : ℤ) • J V := by
  have hsq : A * A = (12 : ℤ) • (1 : Matrix V V ℤ) - A + (2 : ℤ) • J V := hA.sq
  unfold N
  simp only [add_mul, sub_mul, mul_add, mul_sub, smul_mul_assoc, mul_smul_comm, one_mul,
    mul_one, hsq, A_mul_J hA, J_mul_A hA, J_mul_J hcard]
  module

/-- Entrywise, `N * N` is divisible by `7`. -/
theorem N_mul_N_apply (hA : IsTarget A) (hcard : Fintype.card V = 99) (i j : V) :
    (N A * N A) i j = 7 * (3 * (1 : Matrix V V ℤ) i j - A i j + 137) := by
  rw [N_mul_N hA hcard]
  simp only [Matrix.add_apply, Matrix.sub_apply, Matrix.smul_apply, smul_eq_mul, J,
    Matrix.of_apply]
  ring

/-- (b) The identity over `ZMod 7`: `N * N = 0`. -/
theorem N_map_mul_N_map (hA : IsTarget A) (hcard : Fintype.card V = 99) :
    (N A).map (Int.cast : ℤ → ZMod 7) * (N A).map (Int.cast : ℤ → ZMod 7) = 0 := by
  have hmap : (N A).map (Int.cast : ℤ → ZMod 7) * (N A).map (Int.cast : ℤ → ZMod 7)
      = (N A * N A).map (Int.cast : ℤ → ZMod 7) :=
    (Matrix.map_mul (L := N A) (M := N A) (f := Int.castRingHom (ZMod 7))).symm
  rw [hmap]
  ext i j
  rw [Matrix.map_apply, N_mul_N_apply hA hcard i j, Matrix.zero_apply]
  rw [ZMod.intCast_zmod_eq_zero_iff_dvd]
  exact ⟨_, by push_cast; rfl⟩

/-- (c) Consequently the rank of `N` mod `7` is at most `99 / 2`. -/
theorem two_mul_rank_le (hA : IsTarget A) (hcard : Fintype.card V = 99) :
    2 * ((N A).map (Int.cast : ℤ → ZMod 7)).rank ≤ 99 := by
  have : Fact (Nat.Prime 7) := ⟨by norm_num⟩
  have h := Matrix.rank_add_rank_le_card_of_mul_eq_zero (N_map_mul_N_map hA hcard)
  rw [hcard] at h
  omega

end Conway99Mod7

#print axioms Conway99Mod7.N_mul_N
#print axioms Conway99Mod7.N_map_mul_N_map
#print axioms Conway99Mod7.two_mul_rank_le
