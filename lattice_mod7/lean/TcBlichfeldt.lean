import Mathlib
import Blichfeldt
import TcDefs
import TcEigenLattice
import TauCeti.LinearAlgebra.IntegralLattice.PosDef.Minkowski

/-!
# Blichfeldt's bound for positive definite integral lattices and for the eigenlattices

Blichfeldt's theorem (`Blichfeldt.lean`) is transported to Tau Ceti's positive definite integral
lattices through a realization in Euclidean space, in the same form as Minkowski's bound
`TauCeti.IntegralLattice.IsPosDef.minimum_pow_mul_pi_pow_le`
(`(min L)ⁿ · πⁿ ≤ 4ⁿ · Γ(n/2 + 1)² · det L`):

* `TauCeti.IntegralLattice.IsPosDef.minimum_pow_mul_pi_pow_le_blichfeldt`:
  `(min L)ⁿ · πⁿ ≤ 2ⁿ · Γ(n/2 + 2)² · det L`.

It is then specialised to the eigenlattices of `TcDefs.lean`:

* `Conway99T.blichfeldt_neg_four`: in rank `44`,
  `(min K)⁴⁴ · π⁴⁴ ≤ 2⁴⁴ · (23!)² · det K` for the `(-4)`-eigenlattice `K`;
* `Conway99T.blichfeldt_three`: in rank `54`,
  `(min K'')⁵⁴ · π⁵⁴ ≤ 2⁵⁴ · (28!)² · det K''` for the `3`-eigenlattice `K''`;
* `Conway99T.blichfeldt_neg_four_fourteen`, `Conway99T.blichfeldt_three_twelve`: the same with the
  lower bounds `14` and `12` for the minima, for the adjacency matrix of an `srg(99,14,1,2)`;
* `Conway99T.determinant_neg_four_lower_bound_blichfeldt`: in rank `44`,
  `det K ≥ 171363886086281` (`(14π/2)⁴⁴ / (23!)² = 171363886086280.44…`; Minkowski's bound gives
  `5153`);
* `Conway99T.determinant_three_lower_bound_blichfeldt`: in rank `54`,
  `det K'' ≥ 7906403992` (`(12π/2)⁵⁴ / (28!)² = 7906403991.098…`).

Compile with `bash build_tauceti.sh Blichfeldt TcBlichfeldt`.
-/

open Module MeasureTheory
open scoped InnerProductSpace

namespace TauCeti.IntegralLattice

universe u

variable {V : Type u} [AddCommGroup V] [Module ℚ V] {L : IntegralLattice V}

/-- **Blichfeldt's bound for the minimum of a positive definite integral lattice.** A positive
definite integral lattice of rank `n` satisfies `(min L)ⁿ · πⁿ ≤ 2ⁿ · Γ(n/2 + 2)² · det L`. -/
theorem IsPosDef.minimum_pow_mul_pi_pow_le_blichfeldt (hL : L.IsPosDef) :
    (L.minimum : ℝ) ^ finrank ℤ L * Real.pi ^ finrank ℤ L ≤
      2 ^ finrank ℤ L * Real.Gamma (finrank ℤ L / 2 + 2) ^ 2 * L.determinant := by
  rcases subsingleton_or_nontrivial L with hL0 | hL0
  · have hn : finrank ℤ L = 0 := finrank_zero_of_subsingleton
    rw [hn]
    simpa [Real.Gamma_two] using (Int.cast_le (R := ℝ)).mpr hL.determinant_pos
  have : L.IsNondegenerate := ⟨(L.isPosDef_iff_isPosSemidef_and_nondegenerate.mp hL).2⟩
  obtain ⟨φ, hφ, hspan⟩ := hL.exists_realization
  have := discreteTopology_range hφ
  have : IsZLattice ℝ (LinearMap.range φ) := ⟨by rw [LinearMap.coe_range, hspan]⟩
  have hm : (0 : ℝ) < L.minimum := by exact_mod_cast hL.minimum_pos
  -- Every nonzero vector of the realized lattice has squared norm at least `min L`.
  have hmin : ∀ x ∈ LinearMap.range φ, x ≠ 0 → (L.minimum : ℝ) ≤ ‖x‖ ^ 2 := by
    rintro _ ⟨y, rfl⟩ hy
    have hy0 : y ≠ 0 := fun h => hy (by rw [h, map_zero])
    rw [← real_inner_self_eq_norm_sq, hφ, ← integralNorm_apply]
    exact_mod_cast hL.isPosSemidef.minimum_le_integralNorm hy0
  have h := Conway99T.Blichfeldt.pow_mul_pi_pow_le_two_pow_mul_gamma_sq_mul_covolume_sq
    (LinearMap.range φ) hm hmin
  rw [covolume_range_sq_eq_determinant hφ hspan] at h
  simpa using h

end TauCeti.IntegralLattice

namespace Conway99T

open Matrix

variable {V : Type*} [Fintype V] [DecidableEq V]

omit [DecidableEq V] in
/-- **Blichfeldt's bound for the `(-4)`-eigenlattice in rank `44`**:
`(min K)⁴⁴ · π⁴⁴ ≤ 2⁴⁴ · (23!)² · det K`. In particular, if all nonzero `(-4)`-eigenvectors have
squared length at least `m`, then `m⁴⁴ · π⁴⁴ ≤ 2⁴⁴ · (23!)² · det K`. -/
theorem blichfeldt_neg_four {A : Matrix V V ℤ}
    (hrank : Module.finrank ℤ (eigenModule A (-4)) = 44) :
    ((eigenLattice A (-4)).minimum : ℝ) ^ 44 * Real.pi ^ 44 ≤
      2 ^ 44 * ((Nat.factorial 23 : ℕ) : ℝ) ^ 2 * (eigenLattice A (-4)).determinant := by
  have h := (isPosDef_eigenLattice A (-4)).minimum_pow_mul_pi_pow_le_blichfeldt
  rw [finrank_eigenLattice, hrank] at h
  have hG : Real.Gamma (((44 : ℕ) : ℝ) / 2 + 2) = ((Nat.factorial 23 : ℕ) : ℝ) := by
    rw [← Real.Gamma_nat_eq_factorial]
    norm_num
  rw [hG] at h
  exact h

omit [DecidableEq V] in
/-- **Blichfeldt's bound for the `3`-eigenlattice in rank `54`**:
`(min K'')⁵⁴ · π⁵⁴ ≤ 2⁵⁴ · (28!)² · det K''`. In particular, if all nonzero `3`-eigenvectors have
squared length at least `m`, then `m⁵⁴ · π⁵⁴ ≤ 2⁵⁴ · (28!)² · det K''`. -/
theorem blichfeldt_three {A : Matrix V V ℤ}
    (hrank : Module.finrank ℤ (eigenModule A 3) = 54) :
    ((eigenLattice A 3).minimum : ℝ) ^ 54 * Real.pi ^ 54 ≤
      2 ^ 54 * ((Nat.factorial 28 : ℕ) : ℝ) ^ 2 * (eigenLattice A 3).determinant := by
  have h := (isPosDef_eigenLattice A 3).minimum_pow_mul_pi_pow_le_blichfeldt
  rw [finrank_eigenLattice, hrank] at h
  have hG : Real.Gamma (((54 : ℕ) : ℝ) / 2 + 2) = ((Nat.factorial 28 : ℕ) : ℝ) := by
    rw [← Real.Gamma_nat_eq_factorial]
    norm_num
  rw [hG] at h
  exact h

/-- Blichfeldt's bound for the `(-4)`-eigenlattice of an `srg(99,14,1,2)` in rank `44`, with the
minimum bounded below by `14`: `14⁴⁴ · π⁴⁴ ≤ 2⁴⁴ · (23!)² · det K`. -/
theorem blichfeldt_neg_four_fourteen {A : Matrix V V ℤ} (hA : Conway99.IsTarget A)
    (hrank : Module.finrank ℤ (eigenModule A (-4)) = 44) :
    (14 : ℝ) ^ 44 * Real.pi ^ 44 ≤
      2 ^ 44 * ((Nat.factorial 23 : ℕ) : ℝ) ^ 2 * (eigenLattice A (-4)).determinant := by
  have : Nontrivial (eigenModule A (-4)) :=
    Module.nontrivial_of_finrank_pos (R := ℤ) (by rw [hrank]; norm_num)
  refine le_trans ?_ (blichfeldt_neg_four hrank)
  have hmin : (14 : ℝ) ≤ ((eigenLattice A (-4)).minimum : ℝ) := by
    exact_mod_cast fourteen_le_minimum hA
  gcongr

/-- Blichfeldt's bound for the `3`-eigenlattice of an `srg(99,14,1,2)` in rank `54`, with the
minimum bounded below by `12`: `12⁵⁴ · π⁵⁴ ≤ 2⁵⁴ · (28!)² · det K''`. -/
theorem blichfeldt_three_twelve {A : Matrix V V ℤ} (hA : Conway99.IsTarget A)
    (hrank : Module.finrank ℤ (eigenModule A 3) = 54) :
    (12 : ℝ) ^ 54 * Real.pi ^ 54 ≤
      2 ^ 54 * ((Nat.factorial 28 : ℕ) : ℝ) ^ 2 * (eigenLattice A 3).determinant := by
  have : Nontrivial (eigenModule A 3) :=
    Module.nontrivial_of_finrank_pos (R := ℤ) (by rw [hrank]; norm_num)
  refine le_trans ?_ (blichfeldt_three hrank)
  have hmin : (12 : ℝ) ≤ ((eigenLattice A 3).minimum : ℝ) := by
    exact_mod_cast twelve_le_minimum_three hA
  gcongr

/-- **Lower bound for the determinant of the `(-4)`-eigenlattice in rank `44`** from Blichfeldt's
theorem and minimum `≥ 14`: `det ≥ 171363886086281`
(`(14π/2)⁴⁴ / (23!)² = 171363886086280.44…`). -/
theorem determinant_neg_four_lower_bound_blichfeldt {A : Matrix V V ℤ}
    (hA : Conway99.IsTarget A) (hrank : Module.finrank ℤ (eigenModule A (-4)) = 44) :
    (171363886086281 : ℤ) ≤ (eigenLattice A (-4)).determinant := by
  have h := blichfeldt_neg_four_fourteen hA hrank
  by_contra hlt
  have hle : (eigenLattice A (-4)).determinant ≤ 171363886086280 := by omega
  have hleR : (((eigenLattice A (-4)).determinant : ℤ) : ℝ) ≤ 171363886086280 := by
    exact_mod_cast hle
  have hpi : (3.14159265358979323846 : ℝ) ^ 44 ≤ Real.pi ^ 44 :=
    pow_le_pow_left₀ (by norm_num) Real.pi_gt_d20.le 44
  have hfac : ((Nat.factorial 23 : ℕ) : ℝ) = 25852016738884976640000 := by
    norm_num [Nat.factorial]
  rw [hfac] at h
  have h1 : (14 : ℝ) ^ 44 * (3.14159265358979323846 : ℝ) ^ 44 ≤
      2 ^ 44 * (25852016738884976640000 : ℝ) ^ 2 * 171363886086280 :=
    calc (14 : ℝ) ^ 44 * (3.14159265358979323846 : ℝ) ^ 44
        ≤ (14 : ℝ) ^ 44 * Real.pi ^ 44 := by gcongr
      _ ≤ 2 ^ 44 * (25852016738884976640000 : ℝ) ^ 2 * (eigenLattice A (-4)).determinant := h
      _ ≤ 2 ^ 44 * (25852016738884976640000 : ℝ) ^ 2 * 171363886086280 := by gcongr
  norm_num at h1

/-- **Lower bound for the determinant of the `3`-eigenlattice in rank `54`** from Blichfeldt's
theorem and minimum `≥ 12`: `det ≥ 7906403992` (`(12π/2)⁵⁴ / (28!)² = 7906403991.098…`). -/
theorem determinant_three_lower_bound_blichfeldt {A : Matrix V V ℤ}
    (hA : Conway99.IsTarget A) (hrank : Module.finrank ℤ (eigenModule A 3) = 54) :
    (7906403992 : ℤ) ≤ (eigenLattice A 3).determinant := by
  have h := blichfeldt_three_twelve hA hrank
  by_contra hlt
  have hle : (eigenLattice A 3).determinant ≤ 7906403991 := by omega
  have hleR : (((eigenLattice A 3).determinant : ℤ) : ℝ) ≤ 7906403991 := by
    exact_mod_cast hle
  have hpi : (3.14159265358979323846 : ℝ) ^ 54 ≤ Real.pi ^ 54 :=
    pow_le_pow_left₀ (by norm_num) Real.pi_gt_d20.le 54
  have hfac : ((Nat.factorial 28 : ℕ) : ℝ) = 304888344611713860501504000000 := by
    norm_num [Nat.factorial]
  rw [hfac] at h
  have h1 : (12 : ℝ) ^ 54 * (3.14159265358979323846 : ℝ) ^ 54 ≤
      2 ^ 54 * (304888344611713860501504000000 : ℝ) ^ 2 * 7906403991 :=
    calc (12 : ℝ) ^ 54 * (3.14159265358979323846 : ℝ) ^ 54
        ≤ (12 : ℝ) ^ 54 * Real.pi ^ 54 := by gcongr
      _ ≤ 2 ^ 54 * (304888344611713860501504000000 : ℝ) ^ 2 * (eigenLattice A 3).determinant := h
      _ ≤ 2 ^ 54 * (304888344611713860501504000000 : ℝ) ^ 2 * 7906403991 := by gcongr
  norm_num at h1

end Conway99T

#print axioms TauCeti.IntegralLattice.IsPosDef.minimum_pow_mul_pi_pow_le_blichfeldt
#print axioms Conway99T.blichfeldt_neg_four
#print axioms Conway99T.blichfeldt_three
#print axioms Conway99T.blichfeldt_neg_four_fourteen
#print axioms Conway99T.blichfeldt_three_twelve
#print axioms Conway99T.determinant_neg_four_lower_bound_blichfeldt
#print axioms Conway99T.determinant_three_lower_bound_blichfeldt
