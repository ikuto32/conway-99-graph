import Mathlib
import TcDefs
import TcRank
import TcExponent
import TcDual
import TcIndex
import TcDet

/-!
# The kernels and images modulo `7` of `A - 3 I` and `A - 3 I + 3 J`

Let `A` be the adjacency matrix of an `srg(99,14,1,2)`, `K = eigenModule A (-4)` and
`K'' = eigenModule A 3` the integer eigenlattices, `K̄ = eigenRed A (-4)` and `K̄'' = eigenRed A 3`
their reductions modulo `7` (subspaces of `F_7^V`), `M̄ = Mbar A` the reduction of `A - 3 I` and
`N̄ = Nbar A` the reduction of `N = A - 3 I + 3 J`, and `a = rankSeven A = rank N̄`.

* `Conway99T.finrank_redSubmodule` : the reduction modulo `7` of a saturated submodule of `ℤ^V`
  has dimension its rank; hence `dim K̄ = 44` and `dim K̄'' = 54`
  (`finrank_eigenRed_neg_four`, `finrank_eigenRed_three`);
* **Lemma 2.1** `rank_Mbar`, `ker_Mbar` : `rank M̄ = a + 1` and `ker M̄ = K̄ + K̄''`;
* **Lemma 2.2** `ker_Nbar` : `ker N̄ = K̄ + K̄'' + F_7 · 1`;
* **Lemma 2.3** `range_Nbar`, `finrank_eigenRed_inf` : `im N̄ = K̄ ∩ K̄''`, of dimension `a`;
* `dotProduct_eq_zero_of_mem_range_Nbar` : the code `im N̄` is self-orthogonal.
-/

open Matrix

namespace Conway99T

/-! ## Reduction modulo `7` of integer vectors and of submodules of `ℤ^V` -/

section Reduction

variable {V : Type*}

/-- Reduction modulo `7` of integer vectors, as a `ℤ`-linear map. -/
def redLin (V : Type*) : (V → ℤ) →ₗ[ℤ] (V → ZMod 7) where
  toFun x := fun i => ((x i : ℤ) : ZMod 7)
  map_add' x y := by funext i; simp
  map_smul' d x := by funext i; simp

theorem redLin_apply (x : V → ℤ) : redLin V x = fun i => ((x i : ℤ) : ZMod 7) := rfl

theorem redLin_apply_apply (x : V → ℤ) (i : V) : redLin V x i = ((x i : ℤ) : ZMod 7) := rfl

/-- Reduction turns integer multiples into multiples by the reduced scalar. -/
theorem redLin_zsmul (d : ℤ) (x : V → ℤ) : redLin V (d • x) = (d : ZMod 7) • redLin V x := by
  rw [map_zsmul, Int.cast_smul_eq_zsmul]

/-- Every vector of `F_7^V` is the reduction of an integer vector. -/
theorem redLin_surjective : Function.Surjective (redLin V) := fun y =>
  ⟨fun i => ((y i).cast : ℤ), funext fun i => ZMod.intCast_zmod_cast (y i)⟩

/-- An integer vector reduces to `0` if and only if it is `7` times an integer vector. -/
theorem redLin_eq_zero_iff {x : V → ℤ} : redLin V x = 0 ↔ ∃ w : V → ℤ, x = (7 : ℤ) • w := by
  constructor
  · intro h
    have hd : ∀ i, (7 : ℤ) ∣ x i := fun i => by
      have h1 : ((x i : ℤ) : ZMod 7) = 0 := congrFun h i
      exact_mod_cast (ZMod.intCast_zmod_eq_zero_iff_dvd (x i) 7).mp h1
    exact ⟨fun i => x i / 7, funext fun i => by
      simp only [Pi.smul_apply, smul_eq_mul]
      exact (Int.mul_ediv_cancel' (hd i)).symm⟩
  · rintro ⟨w, rfl⟩
    have h7 : ((7 : ℤ) : ZMod 7) = 0 := by decide
    rw [redLin_zsmul, h7, zero_smul]

/-- Reduction commutes with the action of matrices. -/
theorem redLin_mulVec [Fintype V] (Q : Matrix V V ℤ) (x : V → ℤ) :
    redLin V (Q *ᵥ x) = Q.map (Int.cast : ℤ → ZMod 7) *ᵥ redLin V x :=
  funext fun i => RingHom.map_mulVec (Int.castRingHom (ZMod 7)) Q x i

/-- The sum of the coordinates of a reduction. -/
theorem sum_redLin [Fintype V] (x : V → ℤ) :
    ∑ i, redLin V x i = ((∑ i, x i : ℤ) : ZMod 7) := by
  simp only [redLin_apply_apply, Int.cast_sum]

/-- The reduction modulo `7` of a submodule of `ℤ^V`, a subspace of `F_7^V`. -/
def redSubmodule (S : Submodule ℤ (V → ℤ)) : Submodule (ZMod 7) (V → ZMod 7) where
  carrier := {y | ∃ m ∈ S, (fun i => ((m i : ℤ) : ZMod 7)) = y}
  add_mem' := by
    rintro _ _ ⟨m, hm, rfl⟩ ⟨m', hm', rfl⟩
    exact ⟨m + m', S.add_mem hm hm', map_add (redLin V) m m'⟩
  zero_mem' := ⟨0, S.zero_mem, map_zero (redLin V)⟩
  smul_mem' := by
    rintro t _ ⟨m, hm, rfl⟩
    refine ⟨(t.cast : ℤ) • m, S.smul_mem _ hm, ?_⟩
    change redLin V ((t.cast : ℤ) • m) = t • redLin V m
    rw [redLin_zsmul, ZMod.intCast_zmod_cast]

theorem mem_redSubmodule {S : Submodule ℤ (V → ℤ)} {y : V → ZMod 7} :
    y ∈ redSubmodule S ↔ ∃ m ∈ S, (fun i => ((m i : ℤ) : ZMod 7)) = y := Iff.rfl

theorem redLin_mem_redSubmodule {S : Submodule ℤ (V → ℤ)} {m : V → ℤ} (hm : m ∈ S) :
    redLin V m ∈ redSubmodule S := ⟨m, hm, rfl⟩

/-- **Dimension of the reduction.** If `S` is a saturated submodule of `ℤ^V`, the dimension over
`F_7` of its reduction modulo `7` is the rank of `S`. -/
theorem finrank_redSubmodule [Fintype V] (S : Submodule ℤ (V → ℤ))
    (hS : ∀ (d : ℤ) (x : V → ℤ), d ≠ 0 → d • x ∈ S → x ∈ S) :
    Module.finrank (ZMod 7) (redSubmodule S) = Module.finrank ℤ S := by
  classical
  let b := Module.Free.chooseBasis ℤ S
  let v : Module.Free.ChooseBasisIndex ℤ S → (V → ZMod 7) := fun i => redLin V (b i : V → ℤ)
  have hspan : Submodule.span (ZMod 7) (Set.range v) = redSubmodule S := by
    apply le_antisymm
    · rw [Submodule.span_le]
      rintro _ ⟨i, rfl⟩
      exact redLin_mem_redSubmodule (b i).2
    · rintro _ ⟨m, hm, rfl⟩
      have h : m = ∑ i, b.repr ⟨m, hm⟩ i • (b i : V → ℤ) := by
        have h1 : ((∑ i, b.repr ⟨m, hm⟩ i • b i : S) : V → ℤ) = m :=
          congrArg Subtype.val (b.sum_repr ⟨m, hm⟩)
        refine h1.symm.trans ?_
        simp only [Submodule.coe_sum, Submodule.coe_smul]
      change redLin V m ∈ _
      rw [h, map_sum]
      refine Submodule.sum_mem _ fun i _ => ?_
      rw [redLin_zsmul]
      exact Submodule.smul_mem _ _ (Submodule.subset_span ⟨i, rfl⟩)
  have hli : LinearIndependent (ZMod 7) v := by
    rw [Fintype.linearIndependent_iff]
    intro g hg i
    let t : Module.Free.ChooseBasisIndex ℤ S → ℤ := fun j => (g j).cast
    have ht : ∀ j, ((t j : ℤ) : ZMod 7) = g j := fun j => ZMod.intCast_zmod_cast (g j)
    let x : S := ∑ j, t j • b j
    have hx : redLin V (x : V → ℤ) = 0 := by
      rw [← hg]
      simp only [x, v, Submodule.coe_sum, Submodule.coe_smul, map_sum, redLin_zsmul, ht]
    obtain ⟨w, hw⟩ := redLin_eq_zero_iff.mp hx
    have hwS : w ∈ S := hS 7 w (by norm_num) (hw ▸ x.2)
    have hxw : x = (7 : ℤ) • (⟨w, hwS⟩ : S) := Subtype.ext hw
    have hrepr : b.repr x i = t i := by
      have := b.repr_sum_self t
      exact congrFun this i
    have h7 : t i = 7 * b.repr ⟨w, hwS⟩ i := by
      rw [← hrepr, hxw, map_smul]
      simp
    have h70 : (7 : ZMod 7) = 0 := by decide
    rw [← ht i, h7]
    push_cast
    rw [h70, zero_mul]
  have : Fact (Nat.Prime 7) := ⟨by norm_num⟩
  rw [← hspan, finrank_span_eq_card hli, Module.finrank_eq_card_chooseBasisIndex]

end Reduction

/-! ## The reduced eigenspaces and the matrices `M̄`, `N̄` -/

section Target

variable {V : Type*} [Fintype V] [DecidableEq V]

/-- `N̄`: the reduction modulo `7` of `N = A - 3 I + 3 J`. -/
abbrev Nbar (A : Matrix V V ℤ) : Matrix V V (ZMod 7) :=
  (Conway99Mod7.N A).map (Int.cast : ℤ → ZMod 7)

/-- `M̄`: the reduction modulo `7` of `A - 3 I`. -/
abbrev Mbar (A : Matrix V V ℤ) : Matrix V V (ZMod 7) :=
  (A - (3 : ℤ) • (1 : Matrix V V ℤ)).map (Int.cast : ℤ → ZMod 7)

/-- The reduction modulo 7 of the integer `c`-eigenvectors, a subspace of `V → ZMod 7`. -/
def eigenRed (A : Matrix V V ℤ) (c : ℤ) : Submodule (ZMod 7) (V → ZMod 7) :=
  redSubmodule (eigenModule A c)

omit [DecidableEq V] in
theorem mem_eigenRed {A : Matrix V V ℤ} {c : ℤ} {y : V → ZMod 7} :
    y ∈ eigenRed A c ↔ ∃ m ∈ eigenModule A c, (fun i => ((m i : ℤ) : ZMod 7)) = y := Iff.rfl

omit [DecidableEq V] in
theorem redLin_mem_eigenRed {A : Matrix V V ℤ} {c : ℤ} {m : V → ℤ} (hm : m ∈ eigenModule A c) :
    redLin V m ∈ eigenRed A c := ⟨m, hm, rfl⟩

variable {A : Matrix V V ℤ}

private theorem fact_prime_seven : Fact (Nat.Prime 7) := ⟨by norm_num⟩

attribute [local instance] fact_prime_seven

/-! ### Dimensions of the reduced eigenspaces -/

/-- The reduction modulo `7` of the `(-4)`-eigenlattice has dimension `44`. -/
theorem finrank_eigenRed_neg_four (hA : Conway99.IsTarget A) (hcard : Fintype.card V = 99) :
    Module.finrank (ZMod 7) (eigenRed A (-4)) = 44 := by
  rw [eigenRed, finrank_redSubmodule _ (fun _ _ hd hx => mem_eigenModule_of_smul_mem hd hx),
    finrank_eigenModule_neg_four hA hcard]

/-- The reduction modulo `7` of the `3`-eigenlattice has dimension `54`. -/
theorem finrank_eigenRed_three (hA : Conway99.IsTarget A) (hcard : Fintype.card V = 99) :
    Module.finrank (ZMod 7) (eigenRed A 3) = 54 := by
  rw [eigenRed, finrank_redSubmodule _ (fun _ _ hd hx => mem_eigenModule_of_smul_mem hd hx),
    finrank_eigenModule_three hA hcard]

/-! ### Sums of coordinates -/

/-- The coordinates of a vector of a reduced eigenspace (eigenvalue `≠ 14`) sum to `0`. -/
theorem sum_eq_zero_of_mem_eigenRed (hA : Conway99.IsTarget A) {c : ℤ} (hc : c ≠ 14)
    {y : V → ZMod 7} (hy : y ∈ eigenRed A c) : ∑ i, y i = 0 := by
  obtain ⟨m, hm, rfl⟩ := hy
  rw [← Int.cast_sum, sum_eq_zero_of_mem_eigenModule hA hc hm, Int.cast_zero]

/-- The coordinates of a vector of `K̄ + K̄''` sum to `0`. -/
theorem sum_eq_zero_of_mem_eigenRed_sup (hA : Conway99.IsTarget A) {y : V → ZMod 7}
    (hy : y ∈ eigenRed A (-4) ⊔ eigenRed A 3) : ∑ i, y i = 0 := by
  obtain ⟨y₁, h₁, y₂, h₂, rfl⟩ := Submodule.mem_sup.mp hy
  simp only [Pi.add_apply, Finset.sum_add_distrib,
    sum_eq_zero_of_mem_eigenRed hA (by norm_num) h₁,
    sum_eq_zero_of_mem_eigenRed hA (by norm_num) h₂, add_zero]

/-- The all-ones vector is not in `K̄ + K̄''`. -/
theorem ones_notMem_eigenRed_sup (hA : Conway99.IsTarget A) (hcard : Fintype.card V = 99) :
    (fun _ : V => (1 : ZMod 7)) ∉ eigenRed A (-4) ⊔ eigenRed A 3 := by
  intro h
  have h0 := sum_eq_zero_of_mem_eigenRed_sup hA h
  rw [Finset.sum_const, Finset.card_univ, hcard, nsmul_eq_mul, mul_one] at h0
  revert h0
  decide

/-! ### The matrices `M̄` and `N̄` -/

omit [Fintype V] in
/-- `N̄ = M̄ + 3 J̄`. -/
theorem Nbar_eq (A : Matrix V V ℤ) :
    Nbar A = Mbar A + (3 : ZMod 7) • Matrix.of (fun _ _ : V => (1 : ZMod 7)) := by
  ext i j
  simp only [Nbar, Mbar, Conway99Mod7.N_def, Matrix.map_apply, Matrix.add_apply,
    Matrix.sub_apply, Matrix.smul_apply, Matrix.of_apply, smul_eq_mul]
  push_cast
  ring

/-- `N̄ x = M̄ x + 3 s(x) 1`. -/
theorem Nbar_mulVec (A : Matrix V V ℤ) (x : V → ZMod 7) :
    Nbar A *ᵥ x = Mbar A *ᵥ x + (3 * ∑ i, x i) • (fun _ : V => (1 : ZMod 7)) := by
  rw [Nbar_eq, Matrix.add_mulVec, Matrix.smul_mulVec]
  congr 1
  funext i
  simp [Matrix.mulVec, dotProduct]

/-- `N̄` is symmetric. -/
theorem Nbar_transpose (hA : Conway99.IsTarget A) : (Nbar A)ᵀ = Nbar A := by
  ext i j
  simp only [Nbar, Conway99Mod7.N_def, Matrix.transpose_apply, Matrix.map_apply,
    Matrix.add_apply, Matrix.sub_apply, Matrix.smul_apply, Matrix.of_apply, Matrix.one_apply,
    Conway99.apply_comm hA j i, eq_comm (a := j) (b := i)]

/-- `N̄ N̄ = 0`. -/
theorem Nbar_mul_Nbar (hA : Conway99.IsTarget A) (hcard : Fintype.card V = 99) :
    Nbar A * Nbar A = 0 :=
  Conway99Mod7.N_map_mul_N_map ⟨hA.entries, hA.symm, hA.diag, hA.sq⟩ hcard

/-- `(A - 3 I) m = -7 m` for `m` in the `(-4)`-eigenlattice. -/
theorem sub_three_mulVec_neg_four {m : V → ℤ} (hm : m ∈ eigenModule A (-4)) :
    (A - (3 : ℤ) • (1 : Matrix V V ℤ)) *ᵥ m = (-7 : ℤ) • m := by
  rw [mem_eigenModule] at hm
  rw [Matrix.sub_mulVec, Matrix.smul_mulVec, Matrix.one_mulVec, hm]
  module

/-- `(A - 3 I) m = 0` for `m` in the `3`-eigenlattice. -/
theorem sub_three_mulVec_three {m : V → ℤ} (hm : m ∈ eigenModule A 3) :
    (A - (3 : ℤ) • (1 : Matrix V V ℤ)) *ᵥ m = 0 := by
  rw [mem_eigenModule] at hm
  rw [Matrix.sub_mulVec, Matrix.smul_mulVec, Matrix.one_mulVec, hm, sub_self]

/-- `M̄ 1 = 4 · 1`. -/
theorem Mbar_mulVec_ones (hA : Conway99.IsTarget A) :
    Mbar A *ᵥ (fun _ : V => (1 : ZMod 7)) = (4 : ZMod 7) • fun _ : V => (1 : ZMod 7) := by
  have h1 : (fun _ : V => (1 : ZMod 7)) = redLin V (fun _ => 1) := by
    funext i
    simp [redLin_apply_apply]
  have h2 : (A - (3 : ℤ) • (1 : Matrix V V ℤ)) *ᵥ (fun _ : V => (1 : ℤ)) = fun _ => 11 := by
    funext i
    rw [Matrix.sub_mulVec, Matrix.smul_mulVec, Matrix.one_mulVec]
    simp only [Pi.sub_apply, Pi.smul_apply, smul_eq_mul, Matrix.mulVec, dotProduct, mul_one,
      Conway99.row_sum hA i]
    norm_num
  rw [h1, ← redLin_mulVec, h2]
  funext i
  simp only [redLin_apply_apply, Pi.smul_apply, smul_eq_mul]
  decide

/-- `N̄ 1 = 0`. -/
theorem Nbar_mulVec_ones (hA : Conway99.IsTarget A) (hcard : Fintype.card V = 99) :
    Nbar A *ᵥ (fun _ : V => (1 : ZMod 7)) = 0 := by
  have h : ((4 : ZMod 7) + 3 * ((99 : ℕ) : ZMod 7)) = 0 := by decide
  rw [Nbar_mulVec, Mbar_mulVec_ones hA, Finset.sum_const, Finset.card_univ, hcard, nsmul_eq_mul,
    mul_one, ← add_smul, h, zero_smul]

/-! ### The easy inclusions -/

/-- `K̄ + K̄'' ≤ ker M̄`. -/
theorem eigenRed_sup_le_ker_Mbar (A : Matrix V V ℤ) :
    eigenRed A (-4) ⊔ eigenRed A 3 ≤ LinearMap.ker (Mbar A).mulVecLin := by
  refine sup_le ?_ ?_
  · rintro _ ⟨m, hm, rfl⟩
    rw [LinearMap.mem_ker, Matrix.mulVecLin_apply]
    change Mbar A *ᵥ redLin V m = 0
    have h7 : ((-7 : ℤ) : ZMod 7) = 0 := by decide
    rw [← redLin_mulVec, sub_three_mulVec_neg_four hm, redLin_zsmul, h7, zero_smul]
  · rintro _ ⟨m, hm, rfl⟩
    rw [LinearMap.mem_ker, Matrix.mulVecLin_apply]
    change Mbar A *ᵥ redLin V m = 0
    rw [← redLin_mulVec, sub_three_mulVec_three hm, map_zero]

/-- `K̄ + K̄'' + F_7 · 1 ≤ ker N̄`. -/
theorem eigenRed_sup_span_le_ker_Nbar (hA : Conway99.IsTarget A) (hcard : Fintype.card V = 99) :
    eigenRed A (-4) ⊔ eigenRed A 3 ⊔ Submodule.span (ZMod 7) {fun _ => 1} ≤
      LinearMap.ker (Nbar A).mulVecLin := by
  refine sup_le ?_ ?_
  · intro y hy
    have hM := eigenRed_sup_le_ker_Mbar A hy
    rw [LinearMap.mem_ker, Matrix.mulVecLin_apply] at hM
    rw [LinearMap.mem_ker, Matrix.mulVecLin_apply, Nbar_mulVec,
      sum_eq_zero_of_mem_eigenRed_sup hA hy, mul_zero, zero_smul, add_zero, hM]
  · rw [Submodule.span_singleton_le_iff_mem, LinearMap.mem_ker, Matrix.mulVecLin_apply]
    exact Nbar_mulVec_ones hA hcard

/-! ### Lemma 2.3: the image of `N̄` -/

/-- `N̄ x̄ = 3 (Q₁ x)‾`. -/
theorem Nbar_mulVec_redLin_eq_Q₁ (A : Matrix V V ℤ) (x : V → ℤ) :
    Nbar A *ᵥ redLin V x = redLin V ((3 : ℤ) • (Q₁ A *ᵥ x)) := by
  have h : ((3 : ℤ) : ZMod 7) * (-2) = 1 := by decide
  rw [redLin_zsmul, redLin_mulVec, Q₁_map, Matrix.smul_mulVec, smul_smul, h, one_smul]

/-- `N̄ x̄ = 2 (Q₂ x)‾`. -/
theorem Nbar_mulVec_redLin_eq_Q₂ (A : Matrix V V ℤ) (x : V → ℤ) :
    Nbar A *ᵥ redLin V x = redLin V ((2 : ℤ) • (Q₂ A *ᵥ x)) := by
  have h : ((2 : ℤ) : ZMod 7) * 4 = 1 := by decide
  rw [redLin_zsmul, redLin_mulVec, Q₂_map, Matrix.smul_mulVec, smul_smul, h, one_smul]

/-- `im N̄ ≤ K̄ ∩ K̄''`. -/
theorem range_Nbar_le (hA : Conway99.IsTarget A) :
    LinearMap.range (Nbar A).mulVecLin ≤ eigenRed A (-4) ⊓ eigenRed A 3 := by
  rintro _ ⟨y, rfl⟩
  obtain ⟨x, rfl⟩ := redLin_surjective y
  rw [Matrix.mulVecLin_apply]
  refine Submodule.mem_inf.mpr ⟨?_, ?_⟩
  · rw [Nbar_mulVec_redLin_eq_Q₁]
    exact redLin_mem_eigenRed
      ((eigenModule A (-4)).smul_mem _ (mulVec_mem_eigenModule (mul_Q₁ hA) x))
  · rw [Nbar_mulVec_redLin_eq_Q₂]
    exact redLin_mem_eigenRed
      ((eigenModule A 3).smul_mem _ (mulVec_mem_eigenModule (mul_Q₂ hA) x))

/-- `K̄ ∩ K̄'' ≤ im N̄`. -/
theorem eigenRed_inf_le_range_Nbar (hA : Conway99.IsTarget A) :
    eigenRed A (-4) ⊓ eigenRed A 3 ≤ LinearMap.range (Nbar A).mulVecLin := by
  intro y hy
  obtain ⟨⟨m, hm, rfl⟩, ⟨m', hm', h⟩⟩ := Submodule.mem_inf.mp hy
  change redLin V m' = redLin V m at h
  change redLin V m ∈ _
  have h0 : redLin V (m - m') = 0 := by rw [map_sub, h, sub_self]
  obtain ⟨z, hz⟩ := redLin_eq_zero_iff.mp h0
  -- `Q₁` kills the `3`-eigenlattice
  have hQ' : Q₁ A *ᵥ m' = 0 := by
    funext i
    rw [Q₁_mulVec_apply, mem_eigenModule.mp hm',
      sum_eq_zero_of_mem_eigenModule hA (by norm_num) hm']
    simp only [Pi.smul_apply, smul_eq_mul, Pi.zero_apply]
    ring
  have h1 : (7 : ℤ) • (Q₁ A *ᵥ z) = (7 : ℤ) • ((9 : ℤ) • m) := by
    rw [← Matrix.mulVec_smul, ← hz, Matrix.mulVec_sub, hQ', sub_zero, Q₁_mulVec hA hm, smul_smul]
    norm_num
  have h2 : Q₁ A *ᵥ z = (9 : ℤ) • m := smul_right_injective _ (by norm_num : (7 : ℤ) ≠ 0) h1
  have h3 := congrArg (redLin V) h2
  rw [redLin_mulVec, Q₁_map, redLin_zsmul, Matrix.smul_mulVec] at h3
  have h49 : (4 : ZMod 7) * ((9 : ℤ) : ZMod 7) = 1 := by decide
  have h42 : (4 : ZMod 7) * (-2) = -1 := by decide
  have h4 : redLin V m = (4 : ZMod 7) • (((9 : ℤ) : ZMod 7) • redLin V m) := by
    rw [smul_smul, h49, one_smul]
  refine ⟨(-1 : ZMod 7) • redLin V z, ?_⟩
  rw [map_smul, Matrix.mulVecLin_apply, h4, ← h3, smul_smul, h42]

/-- **Lemma 2.3**: the image of `N̄` is the intersection `K̄ ∩ K̄''` of the reduced
eigenlattices. -/
theorem range_Nbar (hA : Conway99.IsTarget A) (hcard : Fintype.card V = 99) :
    LinearMap.range (Nbar A).mulVecLin = eigenRed A (-4) ⊓ eigenRed A 3 :=
  have _ := hcard
  le_antisymm (range_Nbar_le hA) (eigenRed_inf_le_range_Nbar hA)

/-- **Lemma 2.3**: `dim (K̄ ∩ K̄'') = a`. -/
theorem finrank_eigenRed_inf (hA : Conway99.IsTarget A) (hcard : Fintype.card V = 99) :
    Module.finrank (ZMod 7) ↥(eigenRed A (-4) ⊓ eigenRed A 3) = rankSeven A := by
  rw [← range_Nbar hA hcard, Matrix.finrank_range_mulVecLin, rankSeven_eq]

/-- `dim (K̄ + K̄'') + a = 98`. -/
theorem finrank_eigenRed_sup_add (hA : Conway99.IsTarget A) (hcard : Fintype.card V = 99) :
    Module.finrank (ZMod 7) ↥(eigenRed A (-4) ⊔ eigenRed A 3) + rankSeven A = 98 := by
  have h := Submodule.finrank_sup_add_finrank_inf_eq (eigenRed A (-4)) (eigenRed A 3)
  rw [finrank_eigenRed_inf hA hcard, finrank_eigenRed_neg_four hA hcard,
    finrank_eigenRed_three hA hcard] at h
  exact h

/-! ### Lemma 2.1: the rank and the kernel of `M̄` -/

/-- The all-ones vector is not in the image of `N̄`. -/
theorem ones_notMem_range_Nbar (hA : Conway99.IsTarget A) (hcard : Fintype.card V = 99) :
    (fun _ : V => (1 : ZMod 7)) ∉ LinearMap.range (Nbar A).mulVecLin := fun h =>
  ones_notMem_eigenRed_sup hA hcard
    (Submodule.mem_sup_left (Submodule.mem_inf.mp (range_Nbar_le hA h)).1)

/-- `im M̄ = im N̄ + F_7 · 1`. -/
theorem range_Mbar (hA : Conway99.IsTarget A) :
    LinearMap.range (Mbar A).mulVecLin =
      LinearMap.range (Nbar A).mulVecLin ⊔ Submodule.span (ZMod 7) {fun _ => 1} := by
  have hone : (fun _ : V => (1 : ZMod 7)) ∈ LinearMap.range (Mbar A).mulVecLin := by
    have h24 : (2 : ZMod 7) * 4 = 1 := by decide
    refine ⟨(2 : ZMod 7) • fun _ => 1, ?_⟩
    rw [map_smul, Matrix.mulVecLin_apply, Mbar_mulVec_ones hA, smul_smul, h24, one_smul]
  apply le_antisymm
  · rintro _ ⟨x, rfl⟩
    have h : (Mbar A).mulVecLin x =
        (Nbar A).mulVecLin x - (3 * ∑ i, x i) • fun _ : V => (1 : ZMod 7) := by
      rw [Matrix.mulVecLin_apply, Matrix.mulVecLin_apply, Nbar_mulVec, add_sub_cancel_right]
    rw [h]
    exact Submodule.sub_mem _ (Submodule.mem_sup_left ⟨x, rfl⟩)
      (Submodule.mem_sup_right (Submodule.smul_mem _ _ (Submodule.mem_span_singleton_self _)))
  · refine sup_le ?_ ((Submodule.span_singleton_le_iff_mem _ _).mpr hone)
    rintro _ ⟨x, rfl⟩
    rw [Matrix.mulVecLin_apply, Nbar_mulVec]
    exact Submodule.add_mem _ ⟨x, rfl⟩ (Submodule.smul_mem _ _ hone)

/-- **Lemma 2.1**: `rank M̄ = a + 1`. -/
theorem rank_Mbar (hA : Conway99.IsTarget A) (hcard : Fintype.card V = 99) :
    (Mbar A).rank = rankSeven A + 1 := by
  rw [← Matrix.finrank_range_mulVecLin, range_Mbar hA,
    Submodule.finrank_sup_span_singleton (ones_notMem_range_Nbar hA hcard),
    Matrix.finrank_range_mulVecLin, rankSeven_eq]

/-- **Lemma 2.1**: the kernel of `M̄` is the sum `K̄ + K̄''` of the reduced eigenlattices. -/
theorem ker_Mbar (hA : Conway99.IsTarget A) (hcard : Fintype.card V = 99) :
    LinearMap.ker (Mbar A).mulVecLin = eigenRed A (-4) ⊔ eigenRed A 3 := by
  symm
  apply Submodule.eq_of_le_of_finrank_eq (eigenRed_sup_le_ker_Mbar A)
  have h1 := LinearMap.finrank_range_add_finrank_ker (Mbar A).mulVecLin
  have h2 : Module.finrank (ZMod 7) (LinearMap.range (Mbar A).mulVecLin) = rankSeven A + 1 :=
    (Matrix.finrank_range_mulVecLin _).trans (rank_Mbar hA hcard)
  have h3 := finrank_eigenRed_sup_add hA hcard
  rw [Module.finrank_fintype_fun_eq_card, hcard, h2] at h1
  omega

/-! ### Lemma 2.2: the kernel of `N̄` -/

/-- **Lemma 2.2**: the kernel of `N̄` is `K̄ + K̄'' + F_7 · 1`. -/
theorem ker_Nbar (hA : Conway99.IsTarget A) (hcard : Fintype.card V = 99) :
    LinearMap.ker (Nbar A).mulVecLin =
      eigenRed A (-4) ⊔ eigenRed A 3 ⊔ Submodule.span (ZMod 7) {fun _ => 1} := by
  symm
  apply Submodule.eq_of_le_of_finrank_eq (eigenRed_sup_span_le_ker_Nbar hA hcard)
  have h1 := LinearMap.finrank_range_add_finrank_ker (Nbar A).mulVecLin
  have h2 : Module.finrank (ZMod 7) (LinearMap.range (Nbar A).mulVecLin) = rankSeven A :=
    Matrix.finrank_range_mulVecLin _
  have h3 := finrank_eigenRed_sup_add hA hcard
  rw [Module.finrank_fintype_fun_eq_card, hcard, h2] at h1
  rw [Submodule.finrank_sup_span_singleton (ones_notMem_eigenRed_sup hA hcard)]
  omega

/-! ### Self-orthogonality of `im N̄` -/

/-- The code `im N̄` is self-orthogonal. -/
theorem dotProduct_eq_zero_of_mem_range_Nbar (hA : Conway99.IsTarget A)
    (hcard : Fintype.card V = 99) {x y : V → ZMod 7}
    (hx : x ∈ LinearMap.range (Nbar A).mulVecLin)
    (hy : y ∈ LinearMap.range (Nbar A).mulVecLin) : x ⬝ᵥ y = 0 := by
  obtain ⟨u, rfl⟩ := hx
  obtain ⟨w, rfl⟩ := hy
  rw [Matrix.mulVecLin_apply, Matrix.mulVecLin_apply, Matrix.dotProduct_mulVec,
    ← Matrix.mulVec_transpose, Nbar_transpose hA, Matrix.mulVec_mulVec, Nbar_mul_Nbar hA hcard,
    Matrix.zero_mulVec, zero_dotProduct]

end Target

end Conway99T

#print axioms Conway99T.finrank_redSubmodule
#print axioms Conway99T.finrank_eigenRed_neg_four
#print axioms Conway99T.finrank_eigenRed_three
#print axioms Conway99T.rank_Mbar
#print axioms Conway99T.ker_Mbar
#print axioms Conway99T.ker_Nbar
#print axioms Conway99T.range_Nbar
#print axioms Conway99T.finrank_eigenRed_inf
#print axioms Conway99T.dotProduct_eq_zero_of_mem_range_Nbar
