import ACDependencyGuard
import ACDefinitions
import ESStatement

/-! Exact contracts for the current paper-to-kernel boundary. This file checks
the statements and conditional composition, not the proof of the conditions.
The repository-local `QiuFixedDifference` module is a finite list/walk kernel,
not Qiu’s Estimate II or an import from the external Qiu package. -/

#dot3_guard_imports [Init, Lean, Std, Mathlib, Aesop, Batteries, Cli, ImportGraph,
  LeanSearchClient, Plausible, ProofWidgets, Qq]
  [ACDependencyGuard, ACDefinitions, ESStatement]

namespace Dot3DependencyAudit

open scoped BigOperators

/-- Pin ES to both two-fold Cartesian images over **all** nonempty integer sets. -/
theorem integer_target_exact :
    Dot3ES.IntegerTarget =
      (∀ ε : ℝ, 0 < ε → ∃ c : ℝ, 0 < c ∧
        ∀ A : Finset ℤ, A.Nonempty →
          c * (A.card : ℝ) ^ (2 - ε) ≤
            max
              (((A ×ˢ A).image (fun xy => xy.1 + xy.2)).card : ℝ)
              (((A ×ˢ A).image (fun xy => xy.1 * xy.2)).card : ℝ)) := rfl

/-- Pin the large positive-rational endpoint, including strict exclusions and
the uniformity of the cardinal threshold over the input set. -/
theorem no_joint_target_exact :
    Dot3ES.PositiveRationalNoJoint =
      (∀ δ : ℝ, 0 < δ → δ < 1 → ∃ K : ℕ, ∀ A : Finset ℚ, A.Nonempty →
        (∀ a ∈ A, 0 < a) → K ≤ A.card →
        ¬ ((((A ×ˢ A).image (fun xy => xy.1 + xy.2)).card : ℝ) ≤
              (A.card : ℝ) ^ (2 - δ) ∧
           (((A ×ˢ A).image (fun xy => xy.1 * xy.2)).card : ℝ) ≤
              (A.card : ℝ) ^ (2 - δ))) := rfl

open Dot3AC

/-- Pin the common fixed-m quantifiers and strict physical law inequalities. -/
theorem affine_collision_exact :
    AffineCollision =
      (∀ B : ℕ, 1 ≤ B → ∀ m₀ : ℕ, ∃ m : ℕ, 1 ≤ m ∧ m₀ ≤ m ∧
        ∃ N₀ : ℕ, 1 ≤ N₀ ∧ ∀ N ≥ N₀,
          (∀ X : SlopesLayout N, ∃ μ : Law (Fin N × Fin (N ^ 2)),
            collision μ (slopesWord (m := m) X) <
              (N : ℝ) ^ (-(2 * (m : ℝ) / 300000))) ∧
          (∀ b : ℕ, b ≤ N ^ B → ∀ X : ShiftsLayout N b,
            ∃ μ : Law (Fin N × Fin (b * N ^ 2)),
              collision μ (shiftsWord (m := m) X) <
                (N : ℝ) ^ (-(2 * (m : ℝ) / 300000)))) := rfl

/-- No substitution of numerical image labels for independent physical draws. -/
theorem collision_exact {α β : Type} [Fintype α] {m : ℕ} (μ : Law α)
    (value : (Fin m → α) → β) [DecidableEq β] :
    collision μ value = ∑ u : Fin m → α, ∑ v : Fin m → α,
      if value u = value v then (∏ i, μ.mass (u i)) * (∏ i, μ.mass (v i)) else 0 := by
  unfold collision
  apply Finset.sum_congr rfl
  intro u _
  apply Finset.sum_congr rfl
  intro v _
  by_cases he : value u = value v <;> simp [he, wordWeight]

theorem slopes_records_exact {m N : ℕ} (X : SlopesLayout N)
    (u : Fin m → Fin N × Fin (N ^ 2)) :
    slopesWord X u =
      (∑ i, X.x (u i), ∑ i, X.y (u i), ∏ i, X.slope (u i).1) := rfl

theorem shifts_records_exact {m N b : ℕ} (X : ShiftsLayout N b)
    (u : Fin m → Fin N × Fin (b * N ^ 2)) :
    shiftsWord X u =
      (∑ i, X.shift (u i).1,
       ∏ i, X.x (u i) / X.gauge (X.leftGauge (u i)),
       ∏ i, X.y (u i) / X.gauge (X.rightGauge (u i))) := rfl

#dot3_guard_theorem Dot3ES.integerTarget_of_noJoint :
  Dot3ES.PositiveRationalNoJoint → Dot3ES.IntegerTarget

end Dot3DependencyAudit
