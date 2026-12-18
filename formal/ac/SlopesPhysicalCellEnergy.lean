import ACFiniteFourierMass
import Mathlib.Analysis.SpecialFunctions.Pow.Real

/-! Transport the finite Plancherel identity to the count of *actual* equal
planar sums, and only then apply the per-sum ordered triangular cap. -/

namespace Dot3AC.SlopesPhysicalCellEnergy

open scoped BigOperators
open Dot3AC.FiniteProbe

variable {M : ℕ} [NeZero M]
variable {I : Type*} [Fintype I] [DecidableEq I]
variable {E : I → Type*} [∀ i, Fintype (E i)]

noncomputable def score (v : ∀ i, E i → ZMod M) (w : ZMod M) : ℝ :=
  ∏ i, ‖∑ x : E i, phase (v i x) w‖ ^ 2

def physicalSum {G : Type*} [AddCommMonoid G] (u : ∀ i, E i → G)
    (x : ∀ i, E i) : G := ∑ i, u i (x i)

/-- The normalized complete finite frequency sum counts ordered pairs
of genuine cell tuples with equal physical sum. -/
theorem finite_average_eq_actual {G : Type*} [AddCommMonoid G] [DecidableEq G]
    (v : ∀ i, E i → ZMod M) (u : ∀ i, E i → G)
    (hexact : ∀ (x y : ∀ i, E i), wordTag v x = wordTag v y ↔
      physicalSum u x = physicalSum u y) :
    (M : ℝ)⁻¹ * (∑ w : ZMod M, score v w) =
      ∑ y : ∀ i, E i, ((Finset.univ.filter
        (fun x => physicalSum u x = physicalSum u y)).card : ℝ) := by
  classical
  have hnorm (w : ZMod M) : ‖poly (fun _ _ => 1) v w‖ ^ 2 = score v w := by
    simp [poly, score, norm_prod, Finset.prod_pow]
  have h := finite_plancherel_cells (fun _ _ => 1) v
  simp only [hnorm, wordWeight, Finset.prod_const_one, map_one, mul_one, hexact] at h
  have h' := congrArg Complex.re h
  change (((M : ℂ)⁻¹ * ∑ w : ZMod M, (score v w : ℂ))).re =
    (∑ x : ∀ i, E i, ∑ y : ∀ i, E i,
       (if physicalSum u x = physicalSum u y then (1:ℂ) else 0)).re at h'
  rw [Finset.sum_comm] at h'
  have hind (x y : ∀ i, E i) :
      (if physicalSum u x = physicalSum u y then (1:ℂ) else 0).re =
        (if physicalSum u x = physicalSum u y then (1:ℝ) else 0) := by
    split <;> simp
  simp only [← Complex.ofReal_natCast, ← Complex.ofReal_inv, ← Complex.ofReal_sum,
    ← Complex.ofReal_mul, Complex.ofReal_re, Complex.re_sum, hind, ← Finset.sum_filter] at h'
  simpa using h'

theorem finite_average_le_actual_fibers {G : Type*} [AddCommMonoid G] [DecidableEq G]
    (v : ∀ i, E i → ZMod M) (u : ∀ i, E i → G)
    (hexact : ∀ (x y : ∀ i, E i), wordTag v x = wordTag v y ↔
      physicalSum u x = physicalSum u y)
    (B : ℕ) (hcap : ∀ t : G, (Finset.univ.filter
      (fun x => physicalSum u x = t)).card ≤ B) :
    (M : ℝ)⁻¹ * (∑ w : ZMod M, score v w) ≤
      (∏ i, (Fintype.card (E i) : ℝ)) * B := by
  classical
  rw [finite_average_eq_actual v u hexact]
  calc
    _ ≤ ∑ _y : ∀ i, E i, (B : ℝ) := Finset.sum_le_sum
      (fun y _ => Nat.cast_le.mpr (hcap (physicalSum u y)))
    _ = _ := by simp [Fintype.card_pi]

end Dot3AC.SlopesPhysicalCellEnergy

#print axioms Dot3AC.SlopesPhysicalCellEnergy.finite_average_eq_actual
#print axioms Dot3AC.SlopesPhysicalCellEnergy.finite_average_le_actual_fibers
