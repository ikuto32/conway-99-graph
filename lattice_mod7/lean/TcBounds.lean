import Mathlib
import TcDet
import TcNonSplit3
import TcBlichfeldt
import TcModSevenKernel
import Screen

/-!
# Bounds on `a = rank_{F_7}(A - 3I + 3J)` and on the minima of the eigenlattices

Consequences of the determinant formulas (`TcDet.lean`), of `a ≠ 44` (`TcNonSplit3.lean`) and of
Blichfeldt's bound (`TcBlichfeldt.lean`) for the adjacency matrix `A` of an `srg(99,14,1,2)`,
`K = eigenLattice A (-4)`, `K'' = eigenLattice A 3`:

* `rankSeven_le_fortytwo`, `sixteen_le_rankSeven`: `16 ≤ a ≤ 42` (and `a` is even), i.e. (R4);
* `minimum_neg_four_le_table`, `minimum_three_le_table`: the table of §5 of the note, bounding
  `min K` and `min K''` in terms of `a`;
* `ladder_neg_four`: the contrapositive ("ladder" of §6): if `K` has no vector of norm `≤ b` then
  `a` is larger than the corresponding row; `false_of_fortyfour_lt_minimum`: no vector of norm
  `≤ 44` is impossible;
* `exists_eigenvector_neg_four`, `exists_eigenvector_three`: (R5), existence of short integer
  eigenvectors; `abs_le_four_of_norm_le`: their entries are at most `4` in absolute value;
* `exists_norm_fourteen_of_rankSeven_le`: Corollary 5.2, `a ≤ 18` forces a vector of norm `14`;
* `induced_rank_N_le`, `induced_rank_M_le`: (R6), the mod `7` screen for induced subgraphs with
  the bounds `42` and `43`;
* `eighteen_le_rankSeven_of_hermite`, `minimum_neg_four_le_fortytwo_of_hermite`: (R4'), the
  improvement that would follow from the bound `γ₄₄ ≤ 6.335` on the Hermite constant.  That bound
  is **a hypothesis** here; it is not proved.  `minimum_neg_four_le_lpTable` and
  `ladder_neg_four_of_hermite` are the corresponding table and ladder, under the same hypothesis.
-/

open Matrix

namespace Conway99T

variable {V : Type*} [Fintype V] [DecidableEq V]

section Matrix

variable {A : Matrix V V ℤ}

/-! ## `a ≤ 42` -/

/-- `a ≤ 42`: `a` is even, at most `44` and different from `44`. -/
theorem rankSeven_le_fortytwo (hA : Conway99.IsTarget A) (hcard : Fintype.card V = 99) :
    rankSeven A ≤ 42 := by
  have h1 := rankSeven_le hA hcard
  have h2 := rankSeven_ne_fortyfour hA hcard
  obtain ⟨k, hk⟩ := even_rankSeven hA hcard
  omega

/-! ## Evenness of the minima -/

theorem nontrivial_eigenModule_neg_four (hA : Conway99.IsTarget A)
    (hcard : Fintype.card V = 99) : Nontrivial (eigenModule A (-4)) :=
  Module.nontrivial_of_finrank_pos (R := ℤ)
    (by rw [finrank_eigenModule_neg_four hA hcard]; norm_num)

theorem nontrivial_eigenModule_three (hA : Conway99.IsTarget A)
    (hcard : Fintype.card V = 99) : Nontrivial (eigenModule A 3) :=
  Module.nontrivial_of_finrank_pos (R := ℤ)
    (by rw [finrank_eigenModule_three hA hcard]; norm_num)

omit [DecidableEq V] in
/-- The minimum of a nontrivial eigenlattice is attained by an integer eigenvector. -/
theorem exists_eigenvector_norm_eq_minimum (A : Matrix V V ℤ) (c : ℤ)
    [Nontrivial (eigenModule A c)] :
    ∃ x : V → ℤ, A *ᵥ x = c • x ∧ x ≠ 0 ∧ x ⬝ᵥ x = ((eigenLattice A c).minimum : ℤ) := by
  have := nontrivial_eigenLattice A c
  obtain ⟨y, hy, hmin⟩ :=
    (isPosDef_eigenLattice A c).isPosSemidef.exists_ne_zero_integralNorm_eq_minimum
  obtain ⟨x, rfl⟩ := (eigenEquiv A c).surjective y
  refine ⟨x, mem_eigenModule.mp x.2, ?_, ?_⟩
  · intro h0
    apply hy
    have hx0 : x = 0 := Subtype.ext h0
    subst hx0
    exact (eigenEquiv A c).map_zero
  · rw [← integralNorm_eigenEquiv]
    exact_mod_cast hmin

/-- The minimum of the eigenlattice for an eigenvalue other than `14` is even. -/
theorem even_minimum (hA : Conway99.IsTarget A) {c : ℤ} (hc : c ≠ 14)
    [Nontrivial (eigenModule A c)] : Even (eigenLattice A c).minimum := by
  obtain ⟨x, hx, -, hnorm⟩ := exists_eigenvector_norm_eq_minimum A c
  have h := Conway99b.even_norm ⟨hA.entries, hA.symm, hA.diag, hA.sq⟩ hx hc
  rw [hnorm] at h
  exact_mod_cast h

/-! ## Blichfeldt's bound in integer form -/

theorem pi_gt_frac : (3141592 / 10 ^ 6 : ℝ) < Real.pi := by
  have := Real.pi_gt_d6
  norm_num at this ⊢
  linarith

/-- Blichfeldt's bound for `K`, integer form: if `a ≤ a₀` and
`2^44 (23!)^2 · 9 · 7^a₀ < ((b+2) · 3.141592)^44` for an even `b`, then `min K ≤ b`. -/
theorem minimum_neg_four_le_of (hA : Conway99.IsTarget A) (hcard : Fintype.card V = 99)
    {a₀ b : ℕ} (ha : rankSeven A ≤ a₀) (hbe : Even b)
    (hb : 2 ^ 44 * (Nat.factorial 23) ^ 2 * (9 * 7 ^ a₀) * (10 ^ 6) ^ 44 <
      (b + 2) ^ 44 * 3141592 ^ 44) :
    (eigenLattice A (-4)).minimum ≤ b := by
  have := nontrivial_eigenModule_neg_four hA hcard
  have hev := even_minimum hA (c := -4) (by norm_num)
  by_contra hlt
  have hlt' : b + 2 ≤ (eigenLattice A (-4)).minimum := by
    obtain ⟨k, hk⟩ := hbe
    obtain ⟨l, hl⟩ := hev
    omega
  have hB := blichfeldt_neg_four (A := A) (finrank_eigenModule_neg_four hA hcard)
  rw [determinant_neg_four_eq hA hcard] at hB
  have h1 : ((b + 2 : ℕ) : ℝ) ≤ ((eigenLattice A (-4)).minimum : ℝ) := by exact_mod_cast hlt'
  have h2 : ((b + 2 : ℕ) : ℝ) ^ 44 * (3141592 / 10 ^ 6 : ℝ) ^ 44 ≤
      ((eigenLattice A (-4)).minimum : ℝ) ^ 44 * Real.pi ^ 44 :=
    mul_le_mul (pow_le_pow_left₀ (by positivity) h1 44)
      (pow_le_pow_left₀ (by norm_num) pi_gt_frac.le 44) (by positivity) (by positivity)
  have h3 : (7 : ℝ) ^ rankSeven A ≤ 7 ^ a₀ := pow_le_pow_right₀ (by norm_num) ha
  have h4 : ((b + 2 : ℕ) : ℝ) ^ 44 * (3141592 / 10 ^ 6 : ℝ) ^ 44 ≤
      2 ^ 44 * ((Nat.factorial 23 : ℕ) : ℝ) ^ 2 * (9 * 7 ^ a₀) := by
    refine h2.trans (hB.trans ?_)
    push_cast
    gcongr
  rw [div_pow, ← mul_div_assoc, div_le_iff₀ (by positivity)] at h4
  have h5 : (b + 2) ^ 44 * 3141592 ^ 44 ≤
      2 ^ 44 * (Nat.factorial 23) ^ 2 * (9 * 7 ^ a₀) * (10 ^ 6) ^ 44 := by
    exact_mod_cast h4
  exact absurd h5 (not_le.mpr hb)

/-- Blichfeldt's bound for `K''`, integer form. -/
theorem minimum_three_le_of (hA : Conway99.IsTarget A) (hcard : Fintype.card V = 99)
    {a₀ b : ℕ} (ha : rankSeven A ≤ a₀) (hbe : Even b)
    (hb : 2 ^ 54 * (Nat.factorial 28) ^ 2 * (11 * 7 ^ a₀) * (10 ^ 6) ^ 54 <
      (b + 2) ^ 54 * 3141592 ^ 54) :
    (eigenLattice A 3).minimum ≤ b := by
  have := nontrivial_eigenModule_three hA hcard
  have hev := even_minimum hA (c := 3) (by norm_num)
  by_contra hlt
  have hlt' : b + 2 ≤ (eigenLattice A 3).minimum := by
    obtain ⟨k, hk⟩ := hbe
    obtain ⟨l, hl⟩ := hev
    omega
  have hB := blichfeldt_three (A := A) (finrank_eigenModule_three hA hcard)
  rw [determinant_three_eq hA hcard] at hB
  have h1 : ((b + 2 : ℕ) : ℝ) ≤ ((eigenLattice A 3).minimum : ℝ) := by exact_mod_cast hlt'
  have h2 : ((b + 2 : ℕ) : ℝ) ^ 54 * (3141592 / 10 ^ 6 : ℝ) ^ 54 ≤
      ((eigenLattice A 3).minimum : ℝ) ^ 54 * Real.pi ^ 54 :=
    mul_le_mul (pow_le_pow_left₀ (by positivity) h1 54)
      (pow_le_pow_left₀ (by norm_num) pi_gt_frac.le 54) (by positivity) (by positivity)
  have h3 : (7 : ℝ) ^ rankSeven A ≤ 7 ^ a₀ := pow_le_pow_right₀ (by norm_num) ha
  have h4 : ((b + 2 : ℕ) : ℝ) ^ 54 * (3141592 / 10 ^ 6 : ℝ) ^ 54 ≤
      2 ^ 54 * ((Nat.factorial 28 : ℕ) : ℝ) ^ 2 * (11 * 7 ^ a₀) := by
    refine h2.trans (hB.trans ?_)
    push_cast
    gcongr
  rw [div_pow, ← mul_div_assoc, div_le_iff₀ (by positivity)] at h4
  have h5 : (b + 2) ^ 54 * 3141592 ^ 54 ≤
      2 ^ 54 * (Nat.factorial 28) ^ 2 * (11 * 7 ^ a₀) * (10 ^ 6) ^ 54 := by
    exact_mod_cast h4
  exact absurd h5 (not_le.mpr hb)

/-! ## (R4): `16 ≤ a` -/

/-- **(R4)** `16 ≤ a`: Blichfeldt's bound and `min K ≥ 14`. -/
theorem sixteen_le_rankSeven (hA : Conway99.IsTarget A) (hcard : Fintype.card V = 99) :
    16 ≤ rankSeven A := by
  have := nontrivial_eigenModule_neg_four hA hcard
  by_contra hlt
  have h := minimum_neg_four_le_of hA hcard (a₀ := 15) (b := 12) (by omega) (by decide)
    (by decide +kernel)
  have h14 := fourteen_le_minimum hA
  omega

/-! ## The table of §5 -/

/-- The rows `(a, bound for min K, bound for min K'')` of the table of §5 of the note. -/
def blichfeldtTable : List (ℕ × ℕ × ℕ) :=
  [(16, 14, 14), (18, 14, 14), (20, 16, 16), (22, 18, 18), (24, 20, 18), (26, 22, 20),
   (28, 24, 22), (30, 26, 24), (32, 28, 26), (34, 30, 28), (36, 34, 30), (38, 36, 32),
   (40, 40, 34), (42, 44, 36)]

/-- **The table for `K`**: if `a ≤ a₀` for a row `(a₀, b, _)` then `min K ≤ b`. -/
theorem minimum_neg_four_le_table (hA : Conway99.IsTarget A) (hcard : Fintype.card V = 99) :
    ∀ r ∈ blichfeldtTable, rankSeven A ≤ r.1 → (eigenLattice A (-4)).minimum ≤ r.2.1 := by
  intro r hr ha
  simp only [blichfeldtTable, List.mem_cons, List.not_mem_nil, or_false] at hr
  rcases hr with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl <;>
    exact minimum_neg_four_le_of hA hcard ha (by decide) (by decide +kernel)

/-- **The table for `K''`**: if `a ≤ a₀` for a row `(a₀, _, b)` then `min K'' ≤ b`. -/
theorem minimum_three_le_table (hA : Conway99.IsTarget A) (hcard : Fintype.card V = 99) :
    ∀ r ∈ blichfeldtTable, rankSeven A ≤ r.1 → (eigenLattice A 3).minimum ≤ r.2.2 := by
  intro r hr ha
  simp only [blichfeldtTable, List.mem_cons, List.not_mem_nil, or_false] at hr
  rcases hr with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl <;>
    exact minimum_three_le_of hA hcard ha (by decide) (by decide +kernel)

/-- **The ladder** (§6.3 of the note): if `K` has no vector of norm at most `b`, for a row
`(a₀, b, _)` of the table, then `a ≥ a₀ + 2`. -/
theorem ladder_neg_four (hA : Conway99.IsTarget A) (hcard : Fintype.card V = 99) :
    ∀ r ∈ blichfeldtTable, r.2.1 < (eigenLattice A (-4)).minimum → r.1 + 2 ≤ rankSeven A := by
  intro r hr hmin
  have hlt : r.1 < rankSeven A := by
    by_contra h
    exact absurd (minimum_neg_four_le_table hA hcard r hr (not_lt.mp h)) (not_le.mpr hmin)
  have hreven : Even r.1 := by
    simp only [blichfeldtTable, List.mem_cons, List.not_mem_nil, or_false] at hr
    rcases hr with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl <;>
      decide
  obtain ⟨k, hk⟩ := even_rankSeven hA hcard
  obtain ⟨l, hl⟩ := hreven
  omega

/-- `min K ≤ 44`. -/
theorem minimum_neg_four_le_fortyfour (hA : Conway99.IsTarget A)
    (hcard : Fintype.card V = 99) : (eigenLattice A (-4)).minimum ≤ 44 :=
  minimum_neg_four_le_table hA hcard (42, 44, 36) (by simp [blichfeldtTable])
    (rankSeven_le_fortytwo hA hcard)

/-- `min K'' ≤ 36`. -/
theorem minimum_three_le_thirtysix (hA : Conway99.IsTarget A)
    (hcard : Fintype.card V = 99) : (eigenLattice A 3).minimum ≤ 36 :=
  minimum_three_le_table hA hcard (42, 44, 36) (by simp [blichfeldtTable])
    (rankSeven_le_fortytwo hA hcard)

/-- The top of the ladder: an `srg(99,14,1,2)` cannot have `min K > 44`. -/
theorem false_of_fortyfour_lt_minimum (hA : Conway99.IsTarget A) (hcard : Fintype.card V = 99)
    (h : 44 < (eigenLattice A (-4)).minimum) : False :=
  absurd (minimum_neg_four_le_fortyfour hA hcard) (not_le.mpr h)

/-! ## (R5): short eigenvectors -/

/-- **(R5)** There is an integer `(-4)`-eigenvector of squared norm between `14` and `44`. -/
theorem exists_eigenvector_neg_four (hA : Conway99.IsTarget A) (hcard : Fintype.card V = 99) :
    ∃ x : V → ℤ, A *ᵥ x = (-4 : ℤ) • x ∧ x ≠ 0 ∧ 14 ≤ x ⬝ᵥ x ∧ x ⬝ᵥ x ≤ 44 := by
  have := nontrivial_eigenModule_neg_four hA hcard
  obtain ⟨x, hx, hne, hnorm⟩ := exists_eigenvector_norm_eq_minimum A (-4)
  refine ⟨x, hx, hne, Conway99.fourteen_le_norm hA hx hne, ?_⟩
  rw [hnorm]
  exact_mod_cast minimum_neg_four_le_fortyfour hA hcard

/-- **(R5)** There is a nonzero integer `3`-eigenvector of squared norm between `12` and `36`. -/
theorem exists_eigenvector_three (hA : Conway99.IsTarget A) (hcard : Fintype.card V = 99) :
    ∃ x : V → ℤ, A *ᵥ x = (3 : ℤ) • x ∧ x ≠ 0 ∧ 12 ≤ x ⬝ᵥ x ∧ x ⬝ᵥ x ≤ 36 := by
  have := nontrivial_eigenModule_three hA hcard
  obtain ⟨x, hx, hne, hnorm⟩ := exists_eigenvector_norm_eq_minimum A 3
  refine ⟨x, hx, hne,
    Conway99b.twelve_le_norm_three ⟨hA.entries, hA.symm, hA.diag, hA.sq⟩ hx hne, ?_⟩
  rw [hnorm]
  exact_mod_cast minimum_three_le_thirtysix hA hcard

/-- The entries of a `(-4)`-eigenvector of squared norm at most `44` are at most `4` in absolute
value (§6.2 of the note; the note only uses the weaker bound `6`). -/
theorem abs_le_four_of_norm_le (hA : Conway99.IsTarget A) {x : V → ℤ}
    (hx : A *ᵥ x = (-4 : ℤ) • x) (hnorm : x ⬝ᵥ x ≤ 44) (u : V) : |x u| ≤ 4 := by
  have h := Conway99.sq_add_seven_abs_le hA hx u
  have h0 : 0 ≤ |x u| := abs_nonneg _
  have hsq : x u ^ 2 = |x u| ^ 2 := (sq_abs (x u)).symm
  by_contra hlt
  have h5 : 5 ≤ |x u| := by omega
  nlinarith

/-- **Corollary 5.2** of the note: if `a ≤ 18` then there is a `(-4)`-eigenvector of squared
norm `14` (so the graph contains the biplane configuration). -/
theorem exists_norm_fourteen_of_rankSeven_le (hA : Conway99.IsTarget A)
    (hcard : Fintype.card V = 99) (ha : rankSeven A ≤ 18) :
    ∃ x : V → ℤ, A *ᵥ x = (-4 : ℤ) • x ∧ x ⬝ᵥ x = 14 := by
  have := nontrivial_eigenModule_neg_four hA hcard
  obtain ⟨x, hx, hne, hnorm⟩ := exists_eigenvector_norm_eq_minimum A (-4)
  have h1 := minimum_neg_four_le_table hA hcard (18, 14, 14) (by simp [blichfeldtTable]) ha
  have h2 := fourteen_le_minimum hA
  refine ⟨x, hx, ?_⟩
  rw [hnorm]
  have : (eigenLattice A (-4)).minimum = 14 := le_antisymm h1 h2
  rw [this]
  rfl

/-! ## (R6): the screen for induced subgraphs -/

/-- **(R6)** If `H = A.submatrix e e` is an induced subgraph (`e` injective) then
`rank_{F_7}(H - 3I + 3J) ≤ 42`. -/
theorem induced_rank_N_le (hA : Conway99.IsTarget A) (hcard : Fintype.card V = 99)
    {ι : Type*} [Fintype ι] [DecidableEq ι] (e : ι → V) (he : Function.Injective e) :
    ((A.submatrix e e - (3 : ℤ) • (1 : Matrix ι ι ℤ)
      + (3 : ℤ) • Matrix.of (fun _ _ : ι => (1 : ℤ))).map (Int.cast : ℤ → ZMod 7)).rank ≤ 42 := by
  have : Fact (Nat.Prime 7) := ⟨by norm_num⟩
  have h2 := Matrix.rank_submatrix_le ((Conway99Screen.N A).map (Int.cast : ℤ → ZMod 7)) e e
  rw [Matrix.submatrix_map, Conway99Screen.N_submatrix A e he] at h2
  exact h2.trans (rankSeven_le_fortytwo hA hcard)

/-- **(R6)** If `H = A.submatrix e e` is an induced subgraph (`e` injective) then
`rank_{F_7}(H - 3I) ≤ 43`. -/
theorem induced_rank_M_le (hA : Conway99.IsTarget A) (hcard : Fintype.card V = 99)
    {ι : Type*} [Fintype ι] [DecidableEq ι] (e : ι → V) (he : Function.Injective e) :
    ((A.submatrix e e - (3 : ℤ) • (1 : Matrix ι ι ℤ)).map (Int.cast : ℤ → ZMod 7)).rank ≤ 43 := by
  have : Fact (Nat.Prime 7) := ⟨by norm_num⟩
  have h2 := Matrix.rank_submatrix_le
    ((A - (3 : ℤ) • (1 : Matrix V V ℤ)).map (Int.cast : ℤ → ZMod 7)) e e
  have hsub : ((A - (3 : ℤ) • (1 : Matrix V V ℤ)).map (Int.cast : ℤ → ZMod 7)).submatrix e e =
      (A.submatrix e e - (3 : ℤ) • (1 : Matrix ι ι ℤ)).map (Int.cast : ℤ → ZMod 7) := by
    ext i j
    simp only [Matrix.submatrix_apply, Matrix.map_apply, Matrix.sub_apply, Matrix.smul_apply,
      Matrix.one_apply, he.eq_iff]
  rw [hsub] at h2
  have h3 := rank_Mbar hA hcard
  have h4 := rankSeven_le_fortytwo hA hcard
  exact h2.trans (by rw [h3]; omega)

/-! ## (R4'): what the linear programming bound would give -/

/-- **(R4'), conditional.** If `K` satisfies `min K ≤ 6.335 · (det K)^(1/44)` (as would follow
from the numerical linear programming bound `γ₄₄ ≤ 6.335`, which is NOT proved here), then
`18 ≤ a`. -/
theorem eighteen_le_rankSeven_of_hermite (hA : Conway99.IsTarget A)
    (hcard : Fintype.card V = 99)
    (hγ : ((eigenLattice A (-4)).minimum : ℝ) ^ 44 ≤
      (6335 / 1000 : ℝ) ^ 44 * (eigenLattice A (-4)).determinant) :
    18 ≤ rankSeven A := by
  have := nontrivial_eigenModule_neg_four hA hcard
  have h16 := sixteen_le_rankSeven hA hcard
  obtain ⟨k, hk⟩ := even_rankSeven hA hcard
  by_contra hlt
  have ha : rankSeven A = 16 := by omega
  rw [determinant_neg_four_eq hA hcard, ha] at hγ
  have h14 : (14 : ℝ) ≤ ((eigenLattice A (-4)).minimum : ℝ) := by
    exact_mod_cast fourteen_le_minimum hA
  have h1 : (14 : ℝ) ^ 44 ≤ ((eigenLattice A (-4)).minimum : ℝ) ^ 44 :=
    pow_le_pow_left₀ (by norm_num) h14 44
  have h2 := h1.trans hγ
  norm_num at h2

/-- **(R4'), conditional.** Under the same hypothesis, `min K ≤ 42`. -/
theorem minimum_neg_four_le_fortytwo_of_hermite (hA : Conway99.IsTarget A)
    (hcard : Fintype.card V = 99)
    (hγ : ((eigenLattice A (-4)).minimum : ℝ) ^ 44 ≤
      (6335 / 1000 : ℝ) ^ 44 * (eigenLattice A (-4)).determinant) :
    (eigenLattice A (-4)).minimum ≤ 42 := by
  have := nontrivial_eigenModule_neg_four hA hcard
  have hev := even_minimum hA (c := -4) (by norm_num)
  have h42 := rankSeven_le_fortytwo hA hcard
  rw [determinant_neg_four_eq hA hcard] at hγ
  by_contra hlt
  have h44 : (44 : ℝ) ≤ ((eigenLattice A (-4)).minimum : ℝ) := by
    obtain ⟨l, hl⟩ := hev
    have : 44 ≤ (eigenLattice A (-4)).minimum := by omega
    exact_mod_cast this
  have h1 : (44 : ℝ) ^ 44 ≤ ((eigenLattice A (-4)).minimum : ℝ) ^ 44 :=
    pow_le_pow_left₀ (by norm_num) h44 44
  have h3 : (7 : ℝ) ^ rankSeven A ≤ 7 ^ 42 := pow_le_pow_right₀ (by norm_num) h42
  have h2 : (44 : ℝ) ^ 44 ≤ (6335 / 1000 : ℝ) ^ 44 * (9 * 7 ^ 42) := by
    refine (h1.trans hγ).trans ?_
    push_cast
    gcongr
  norm_num at h2

/-- Conditional bound, integer form: under the hypothesis `min K ≤ 6.335 · (det K)^(1/44)`, if
`a ≤ a₀` and `6.335^44 · 9 · 7^a₀ < (b+2)^44` for an even `b`, then `min K ≤ b`. -/
theorem minimum_neg_four_le_of_hermite (hA : Conway99.IsTarget A)
    (hcard : Fintype.card V = 99)
    (hγ : ((eigenLattice A (-4)).minimum : ℝ) ^ 44 ≤
      (6335 / 1000 : ℝ) ^ 44 * (eigenLattice A (-4)).determinant)
    {a₀ b : ℕ} (ha : rankSeven A ≤ a₀) (hbe : Even b)
    (hb : 6335 ^ 44 * (9 * 7 ^ a₀) < (b + 2) ^ 44 * 1000 ^ 44) :
    (eigenLattice A (-4)).minimum ≤ b := by
  have := nontrivial_eigenModule_neg_four hA hcard
  have hev := even_minimum hA (c := -4) (by norm_num)
  rw [determinant_neg_four_eq hA hcard] at hγ
  by_contra hlt
  have hlt' : b + 2 ≤ (eigenLattice A (-4)).minimum := by
    obtain ⟨k, hk⟩ := hbe
    obtain ⟨l, hl⟩ := hev
    omega
  have h1 : ((b + 2 : ℕ) : ℝ) ≤ ((eigenLattice A (-4)).minimum : ℝ) := by exact_mod_cast hlt'
  have h2 : ((b + 2 : ℕ) : ℝ) ^ 44 ≤ ((eigenLattice A (-4)).minimum : ℝ) ^ 44 :=
    pow_le_pow_left₀ (by positivity) h1 44
  have h3 : (7 : ℝ) ^ rankSeven A ≤ 7 ^ a₀ := pow_le_pow_right₀ (by norm_num) ha
  have h4 : ((b + 2 : ℕ) : ℝ) ^ 44 ≤ (6335 / 1000 : ℝ) ^ 44 * (9 * 7 ^ a₀) := by
    refine (h2.trans hγ).trans ?_
    push_cast
    gcongr
  rw [div_pow, div_mul_eq_mul_div, le_div_iff₀ (by positivity)] at h4
  have h5 : (b + 2) ^ 44 * 1000 ^ 44 ≤ 6335 ^ 44 * (9 * 7 ^ a₀) := by
    exact_mod_cast h4
  exact absurd h5 (not_le.mpr hb)

/-- The rows `(a, bound for min K)` of the second table of §5 of the note (linear programming
bound `γ₄₄ ≤ 6.335`). -/
def lpTable : List (ℕ × ℕ) :=
  [(16, 12), (18, 14), (20, 16), (22, 16), (24, 18), (26, 20), (28, 22), (30, 24), (32, 26),
   (34, 28), (36, 32), (38, 34), (40, 38), (42, 42)]

/-- **The second table of §5, conditional**: under the hypothesis `min K ≤ 6.335 · (det K)^(1/44)`
(NOT proved here), if `a ≤ a₀` for a row `(a₀, b)` then `min K ≤ b`. -/
theorem minimum_neg_four_le_lpTable (hA : Conway99.IsTarget A) (hcard : Fintype.card V = 99)
    (hγ : ((eigenLattice A (-4)).minimum : ℝ) ^ 44 ≤
      (6335 / 1000 : ℝ) ^ 44 * (eigenLattice A (-4)).determinant) :
    ∀ r ∈ lpTable, rankSeven A ≤ r.1 → (eigenLattice A (-4)).minimum ≤ r.2 := by
  intro r hr ha
  simp only [lpTable, List.mem_cons, List.not_mem_nil, or_false] at hr
  rcases hr with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl <;>
    exact minimum_neg_four_le_of_hermite hA hcard hγ ha (by decide) (by decide +kernel)

/-- **The ladder, conditional version**: under the same hypothesis, if `K` has no nonzero vector
of squared norm `≤ b` for a row `(a₀, b)`, then `a₀ + 2 ≤ a`. -/
theorem ladder_neg_four_of_hermite (hA : Conway99.IsTarget A) (hcard : Fintype.card V = 99)
    (hγ : ((eigenLattice A (-4)).minimum : ℝ) ^ 44 ≤
      (6335 / 1000 : ℝ) ^ 44 * (eigenLattice A (-4)).determinant) :
    ∀ r ∈ lpTable, r.2 < (eigenLattice A (-4)).minimum → r.1 + 2 ≤ rankSeven A := by
  intro r hr hmin
  have hlt : r.1 < rankSeven A := by
    by_contra h
    exact absurd (minimum_neg_four_le_lpTable hA hcard hγ r hr (not_lt.mp h)) (not_le.mpr hmin)
  have hreven : Even r.1 := by
    simp only [lpTable, List.mem_cons, List.not_mem_nil, or_false] at hr
    rcases hr with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl <;>
      decide
  obtain ⟨k, hk⟩ := even_rankSeven hA hcard
  obtain ⟨l, hl⟩ := hreven
  omega

end Matrix

section Graph

variable (G : SimpleGraph V) [DecidableRel G.Adj]

/-- **Summary for a graph.**  For an `srg(99,14,1,2)` with adjacency matrix `A` and
`a = rank_{F_7}(A - 3I + 3J)`: `a` is even, `16 ≤ a ≤ 42`, `det K = 9 · 7^a`,
`det K'' = 11 · 7^a`, `14 ≤ min K ≤ 44` and `12 ≤ min K'' ≤ 36`. -/
theorem rankSeven_and_minima (h : G.IsSRGWith 99 14 1 2) :
    Even (rankSeven (G.adjMatrix ℤ)) ∧
    16 ≤ rankSeven (G.adjMatrix ℤ) ∧ rankSeven (G.adjMatrix ℤ) ≤ 42 ∧
    (eigenLattice (G.adjMatrix ℤ) (-4)).determinant = 9 * 7 ^ rankSeven (G.adjMatrix ℤ) ∧
    (eigenLattice (G.adjMatrix ℤ) 3).determinant = 11 * 7 ^ rankSeven (G.adjMatrix ℤ) ∧
    14 ≤ (eigenLattice (G.adjMatrix ℤ) (-4)).minimum ∧
    (eigenLattice (G.adjMatrix ℤ) (-4)).minimum ≤ 44 ∧
    12 ≤ (eigenLattice (G.adjMatrix ℤ) 3).minimum ∧
    (eigenLattice (G.adjMatrix ℤ) 3).minimum ≤ 36 := by
  have hA := isTarget G h
  have := nontrivial_eigenModule_neg_four hA h.card
  have := nontrivial_eigenModule_three hA h.card
  exact ⟨even_rankSeven hA h.card, sixteen_le_rankSeven hA h.card,
    rankSeven_le_fortytwo hA h.card, determinant_neg_four_eq hA h.card,
    determinant_three_eq hA h.card, fourteen_le_minimum hA,
    minimum_neg_four_le_fortyfour hA h.card, twelve_le_minimum_three hA,
    minimum_three_le_thirtysix hA h.card⟩

end Graph

end Conway99T

#print axioms Conway99T.rankSeven_le_fortytwo
#print axioms Conway99T.sixteen_le_rankSeven
#print axioms Conway99T.minimum_neg_four_le_table
#print axioms Conway99T.minimum_three_le_table
#print axioms Conway99T.ladder_neg_four
#print axioms Conway99T.exists_eigenvector_neg_four
#print axioms Conway99T.exists_eigenvector_three
#print axioms Conway99T.abs_le_four_of_norm_le
#print axioms Conway99T.exists_norm_fourteen_of_rankSeven_le
#print axioms Conway99T.induced_rank_N_le
#print axioms Conway99T.induced_rank_M_le
#print axioms Conway99T.eighteen_le_rankSeven_of_hermite
#print axioms Conway99T.minimum_neg_four_le_fortytwo_of_hermite
#print axioms Conway99T.minimum_neg_four_le_lpTable
#print axioms Conway99T.ladder_neg_four_of_hermite
#print axioms Conway99T.rankSeven_and_minima
