import Mathlib
import TcDivSubgroup
import TcExponent
import ModSeven

/-!
# The index of the subgroups `divSubgroup (Q₁ A) 63` and `divSubgroup (Q₂ A) 77`

For an arbitrary integer matrix `A` indexed by a nonempty finite type `V`, with
`Q₁ A = 27 I - 9 A + J`, `Q₂ A = 11 (A + 4 I) - 2 J` and `N A = A - 3 I + 3 J`:

* `Conway99T.index_divSubgroup_Q₁` : the index of `divSubgroup (Q₁ A) 63` in `V → ℤ` is
  `9 * 7 ^ a`;
* `Conway99T.index_divSubgroup_Q₂` : the index of `divSubgroup (Q₂ A) 77` in `V → ℤ` is
  `11 * 7 ^ a`,

where `a` is the rank of `N A` over `ZMod 7`.

Sketch of the proof.  Divisibility by `63 = 9 * 7` (resp. `77 = 11 * 7`) splits into divisibility
by the two coprime factors, so the subgroup is an intersection of two subgroups.

* Modulo `9`, `Q₁ A *ᵥ v` is the constant vector `∑ i, v i`, so `divSubgroup (Q₁ A) 9` is the
  kernel of the surjection `v ↦ ∑ i, v i` onto `ZMod 9`, of index `9`
  (`Conway99T.index_divSubgroup_Q₁_nine`); similarly modulo `11` for `Q₂ A`
  (`Conway99T.index_divSubgroup_Q₂_eleven`).
* For any integer matrix `Q`, `divSubgroup Q 7` is the kernel of `v ↦ Q̄ *ᵥ v̄`, whose range is
  the column space of the reduction `Q̄` of `Q` modulo `7`, so its index is `7 ^ rank Q̄`
  (`Conway99T.index_divSubgroup_seven`).
* Modulo `7`, `Q₁ A = -2 N A` and `Q₂ A = 4 N A`, so the three matrices have the same rank.
* Two subgroups of coprime indices intersect in a subgroup whose index is the product of the
  indices (`Conway99T.index_inf_of_coprime`).
-/

open Matrix

namespace Conway99T

/-! ## Intersection of subgroups of coprime indices -/

/-- If two subgroups have coprime indices, the index of their intersection is the product of the
indices. -/
theorem index_inf_of_coprime {G : Type*} [AddGroup G] (H K : AddSubgroup G)
    (h : Nat.Coprime H.index K.index) : (H ⊓ K).index = H.index * K.index := by
  rcases eq_or_ne H.index 0 with hH | hH
  · have hK : K.index = 1 := by simpa [hH] using h
    rw [AddSubgroup.index_eq_one.mp hK, inf_top_eq, AddSubgroup.index_top, mul_one]
  rcases eq_or_ne K.index 0 with hK | hK
  · have hH' : H.index = 1 := by simpa [hK] using h
    rw [AddSubgroup.index_eq_one.mp hH', top_inf_eq, AddSubgroup.index_top, one_mul]
  refine Nat.le_antisymm AddSubgroup.index_inf_le (Nat.le_of_dvd ?_ ?_)
  · exact Nat.pos_of_ne_zero (AddSubgroup.index_inf_ne_zero hH hK)
  · exact h.mul_dvd_of_dvd_of_dvd (AddSubgroup.index_dvd_of_le inf_le_left)
      (AddSubgroup.index_dvd_of_le inf_le_right)

variable {V : Type*} [Fintype V]

/-! ## The sum of the coordinates modulo `p` -/

/-- The sum of the coordinates, reduced modulo `p`. -/
def sumHom (V : Type*) [Fintype V] (p : ℕ) : (V → ℤ) →+ ZMod p where
  toFun v := ((∑ i, v i : ℤ) : ZMod p)
  map_zero' := by simp
  map_add' v w := by simp [Finset.sum_add_distrib]

theorem sumHom_apply (p : ℕ) (v : V → ℤ) : sumHom V p v = ((∑ i, v i : ℤ) : ZMod p) := rfl

theorem mem_ker_sumHom {p : ℕ} {v : V → ℤ} : v ∈ (sumHom V p).ker ↔ (p : ℤ) ∣ ∑ i, v i := by
  rw [AddMonoidHom.mem_ker, sumHom_apply, ZMod.intCast_zmod_eq_zero_iff_dvd]

theorem sumHom_surjective [DecidableEq V] [Nonempty V] (p : ℕ) :
    Function.Surjective (sumHom V p) := by
  intro x
  obtain ⟨k, rfl⟩ := ZMod.intCast_surjective x
  obtain ⟨i⟩ := ‹Nonempty V›
  exact ⟨Pi.single i k, by rw [sumHom_apply, Finset.sum_pi_single']; simp⟩

/-- The subgroup of the vectors whose coordinates sum to a multiple of `p` has index `p`. -/
theorem index_ker_sumHom [DecidableEq V] [Nonempty V] (p : ℕ) : (sumHom V p).ker.index = p := by
  rw [AddSubgroup.index_ker, AddMonoidHom.range_eq_top.mpr (sumHom_surjective p),
    AddSubgroup.card_top, Nat.card_zmod]

/-! ## Reduction modulo `7` -/

/-- The additive map `v ↦ Q̄ *ᵥ v̄`, where the bar is the reduction modulo `7`. -/
def redHom (Q : Matrix V V ℤ) : (V → ℤ) →+ (V → ZMod 7) where
  toFun v := Q.map (Int.cast : ℤ → ZMod 7) *ᵥ fun i => (v i : ZMod 7)
  map_zero' := by
    have h : (fun i : V => (((0 : V → ℤ) i : ℤ) : ZMod 7)) = 0 := by funext i; simp
    rw [h, Matrix.mulVec_zero]
  map_add' v w := by
    have h : (fun i : V => (((v + w) i : ℤ) : ZMod 7)) =
        (fun i => (v i : ZMod 7)) + fun i => (w i : ZMod 7) := by funext i; simp
    rw [h, Matrix.mulVec_add]

theorem redHom_apply (Q : Matrix V V ℤ) (v : V → ℤ) :
    redHom Q v = Q.map (Int.cast : ℤ → ZMod 7) *ᵥ fun i => (v i : ZMod 7) := rfl

/-- `redHom Q v` is the reduction modulo `7` of `Q *ᵥ v`. -/
theorem redHom_apply_apply (Q : Matrix V V ℤ) (v : V → ℤ) (i : V) :
    redHom Q v i = (((Q *ᵥ v) i : ℤ) : ZMod 7) :=
  (RingHom.map_mulVec (Int.castRingHom (ZMod 7)) Q v i).symm

/-- `divSubgroup Q 7` is the kernel of the reduction `v ↦ Q̄ *ᵥ v̄`. -/
theorem divSubgroup_seven_eq_ker (Q : Matrix V V ℤ) : divSubgroup Q 7 = (redHom Q).ker := by
  ext v
  rw [mem_divSubgroup_iff_dvd, AddMonoidHom.mem_ker, funext_iff]
  refine forall_congr' fun i => ?_
  rw [redHom_apply_apply, Pi.zero_apply, ZMod.intCast_zmod_eq_zero_iff_dvd]
  rfl

/-- The range of `redHom Q` is the column space of the reduction of `Q` modulo `7`. -/
theorem mem_range_redHom (Q : Matrix V V ℤ) (x : V → ZMod 7) :
    x ∈ (redHom Q).range ↔
      x ∈ LinearMap.range (Q.map (Int.cast : ℤ → ZMod 7)).mulVecLin := by
  rw [AddMonoidHom.mem_range, LinearMap.mem_range]
  constructor
  · rintro ⟨v, rfl⟩
    exact ⟨fun i => (v i : ZMod 7), rfl⟩
  · rintro ⟨w, rfl⟩
    refine ⟨fun i => ((w i).cast : ℤ), ?_⟩
    rw [redHom_apply, Matrix.mulVecLin_apply]
    congr 1
    funext i
    exact ZMod.intCast_zmod_cast (w i)

/-- The index of `divSubgroup Q 7` is `7` to the rank of `Q` modulo `7`. -/
theorem index_divSubgroup_seven (Q : Matrix V V ℤ) :
    (divSubgroup Q 7).index = 7 ^ (Q.map (Int.cast : ℤ → ZMod 7)).rank := by
  have : Fact (Nat.Prime 7) := ⟨by norm_num⟩
  rw [divSubgroup_seven_eq_ker, AddSubgroup.index_ker,
    Nat.card_congr (Equiv.subtypeEquivRight (mem_range_redHom Q)),
    Module.natCard_eq_pow_finrank (K := ZMod 7), Nat.card_zmod, Matrix.finrank_range_mulVecLin]

/-! ## The matrices `Q₁`, `Q₂` and `N` modulo `7` -/

section Target

variable [DecidableEq V]

omit [Fintype V] in
/-- Modulo `7`, `Q₁ = -2 N`. -/
theorem Q₁_map (A : Matrix V V ℤ) :
    (Q₁ A).map (Int.cast : ℤ → ZMod 7) =
      (-2 : ZMod 7) • (Conway99Mod7.N A).map (Int.cast : ℤ → ZMod 7) := by
  have h7 : (7 : ZMod 7) = 0 := by decide
  ext i j
  simp only [Q₁, Conway99Mod7.N_def, Matrix.map_apply, Matrix.add_apply, Matrix.sub_apply,
    Matrix.smul_apply, Matrix.of_apply, smul_eq_mul]
  push_cast
  linear_combination (3 * (((1 : Matrix V V ℤ) i j : ℤ) : ZMod 7) - (A i j : ZMod 7) + 1) * h7

omit [Fintype V] in
/-- Modulo `7`, `Q₂ = 4 N`. -/
theorem Q₂_map (A : Matrix V V ℤ) :
    (Q₂ A).map (Int.cast : ℤ → ZMod 7) =
      (4 : ZMod 7) • (Conway99Mod7.N A).map (Int.cast : ℤ → ZMod 7) := by
  have h7 : (7 : ZMod 7) = 0 := by decide
  ext i j
  simp only [Q₂, Conway99Mod7.N_def, Matrix.map_apply, Matrix.add_apply, Matrix.sub_apply,
    Matrix.smul_apply, Matrix.of_apply, smul_eq_mul]
  push_cast
  linear_combination ((A i j : ZMod 7) + 8 * (((1 : Matrix V V ℤ) i j : ℤ) : ZMod 7) - 2) * h7

/-- `Q₁` and `N` have the same rank modulo `7`. -/
theorem rank_Q₁_map (A : Matrix V V ℤ) :
    ((Q₁ A).map (Int.cast : ℤ → ZMod 7)).rank =
      ((Conway99Mod7.N A).map (Int.cast : ℤ → ZMod 7)).rank := by
  have : Fact (Nat.Prime 7) := ⟨by norm_num⟩
  rw [Q₁_map]
  exact Matrix.rank_smul_of_mem_nonZeroDivisors _ (mem_nonZeroDivisors_of_ne_zero (by decide))

/-- `Q₂` and `N` have the same rank modulo `7`. -/
theorem rank_Q₂_map (A : Matrix V V ℤ) :
    ((Q₂ A).map (Int.cast : ℤ → ZMod 7)).rank =
      ((Conway99Mod7.N A).map (Int.cast : ℤ → ZMod 7)).rank := by
  have : Fact (Nat.Prime 7) := ⟨by norm_num⟩
  rw [Q₂_map]
  exact Matrix.rank_smul_of_mem_nonZeroDivisors _ (mem_nonZeroDivisors_of_ne_zero (by decide))

/-! ## The coordinates of `Q₁ *ᵥ v` and `Q₂ *ᵥ v` -/

theorem Q₁_mulVec_apply (A : Matrix V V ℤ) (v : V → ℤ) (i : V) :
    (Q₁ A *ᵥ v) i = 27 * v i - 9 * (A *ᵥ v) i + ∑ j, v j := by
  simp only [Q₁, Matrix.add_mulVec, Matrix.sub_mulVec, Matrix.smul_mulVec, Matrix.one_mulVec,
    ones_mulVec, Pi.add_apply, Pi.sub_apply, Pi.smul_apply, smul_eq_mul]

theorem Q₂_mulVec_apply (A : Matrix V V ℤ) (v : V → ℤ) (i : V) :
    (Q₂ A *ᵥ v) i = 11 * (A *ᵥ v) i + 44 * v i - 2 * ∑ j, v j := by
  simp only [Q₂, Matrix.add_mulVec, Matrix.sub_mulVec, Matrix.smul_mulVec, Matrix.one_mulVec,
    ones_mulVec, Pi.add_apply, Pi.sub_apply, Pi.smul_apply, smul_eq_mul]
  ring

/-! ## The prime-to-`7` parts -/

/-- `Q₁ *ᵥ v` is divisible by `9` if and only if the sum of the coordinates of `v` is. -/
theorem divSubgroup_Q₁_nine [Nonempty V] (A : Matrix V V ℤ) :
    divSubgroup (Q₁ A) 9 = (sumHom V 9).ker := by
  ext v
  rw [mem_divSubgroup_iff_dvd, mem_ker_sumHom]
  simp only [Q₁_mulVec_apply, Nat.cast_ofNat]
  constructor
  · intro h
    obtain ⟨i⟩ := ‹Nonempty V›
    have := h i
    omega
  · intro h i
    omega

/-- `Q₂ *ᵥ v` is divisible by `11` if and only if the sum of the coordinates of `v` is. -/
theorem divSubgroup_Q₂_eleven [Nonempty V] (A : Matrix V V ℤ) :
    divSubgroup (Q₂ A) 11 = (sumHom V 11).ker := by
  ext v
  rw [mem_divSubgroup_iff_dvd, mem_ker_sumHom]
  simp only [Q₂_mulVec_apply, Nat.cast_ofNat]
  constructor
  · intro h
    obtain ⟨i⟩ := ‹Nonempty V›
    have := h i
    omega
  · intro h i
    omega

theorem index_divSubgroup_Q₁_nine [Nonempty V] (A : Matrix V V ℤ) :
    (divSubgroup (Q₁ A) 9).index = 9 := by
  rw [divSubgroup_Q₁_nine, index_ker_sumHom]

theorem index_divSubgroup_Q₂_eleven [Nonempty V] (A : Matrix V V ℤ) :
    (divSubgroup (Q₂ A) 11).index = 11 := by
  rw [divSubgroup_Q₂_eleven, index_ker_sumHom]

end Target

/-! ## Splitting the modulus -/

/-- Divisibility by `63` is divisibility by `9` and by `7`. -/
theorem divSubgroup_sixtythree (Q : Matrix V V ℤ) :
    divSubgroup Q 63 = divSubgroup Q 9 ⊓ divSubgroup Q 7 := by
  ext v
  simp only [AddSubgroup.mem_inf, mem_divSubgroup_iff_dvd, ← forall_and]
  refine forall_congr' fun i => ?_
  omega

/-- Divisibility by `77` is divisibility by `11` and by `7`. -/
theorem divSubgroup_seventyseven (Q : Matrix V V ℤ) :
    divSubgroup Q 77 = divSubgroup Q 11 ⊓ divSubgroup Q 7 := by
  ext v
  simp only [AddSubgroup.mem_inf, mem_divSubgroup_iff_dvd, ← forall_and]
  refine forall_congr' fun i => ?_
  omega

/-! ## Main statements -/

variable [DecidableEq V] [Nonempty V]

/-- The index of `divSubgroup (Q₁ A) 63` is `9 * 7 ^ a`, with `a` the rank of `N A` modulo `7`. -/
theorem index_divSubgroup_Q₁ (A : Matrix V V ℤ) :
    (divSubgroup (Q₁ A) 63).index =
      9 * 7 ^ ((Conway99Mod7.N A).map (Int.cast : ℤ → ZMod 7)).rank := by
  have h9 := index_divSubgroup_Q₁_nine A
  have h7 := index_divSubgroup_seven (Q₁ A)
  rw [divSubgroup_sixtythree, index_inf_of_coprime, h9, h7, rank_Q₁_map]
  rw [h9, h7]
  exact Nat.Coprime.pow_right _ (by norm_num)

/-- The index of `divSubgroup (Q₂ A) 77` is `11 * 7 ^ a`, with `a` the rank of `N A` modulo
`7`. -/
theorem index_divSubgroup_Q₂ (A : Matrix V V ℤ) :
    (divSubgroup (Q₂ A) 77).index =
      11 * 7 ^ ((Conway99Mod7.N A).map (Int.cast : ℤ → ZMod 7)).rank := by
  have h11 := index_divSubgroup_Q₂_eleven A
  have h7 := index_divSubgroup_seven (Q₂ A)
  rw [divSubgroup_seventyseven, index_inf_of_coprime, h11, h7, rank_Q₂_map]
  rw [h11, h7]
  exact Nat.Coprime.pow_right _ (by norm_num)

end Conway99T

#print axioms Conway99T.index_divSubgroup_Q₁
#print axioms Conway99T.index_divSubgroup_Q₂
