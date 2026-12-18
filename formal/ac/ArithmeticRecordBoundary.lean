import ACDependencyGuard
import PhysicalShiftWalk

#dot3_guard_imports [Init, Lean, Std, Mathlib, Aesop, Batteries, Cli, ImportGraph,
  LeanSearchClient, Plausible, ProofWidgets, Qq]
  [ACDependencyGuard, PhysicalShiftWalk, QiuFixedDifference]

namespace Dot3DependencyAudit

open Filter Dot3AC.PhysicalShifts Qiu.FixedDifference

/-- Pin the remaining external input to a cardinality bound for nondegenerate
rational records, not a physical Shifts or sum–product assertion. -/
theorem one_block_cardinality_exact (k L cap : ℕ) (Θ : ℚ → Prop) :
    Row.OneBlockMonomialCap k L cap Θ =
      (∀ (T : Finset (List (ℚ × ℚ))) (_hsize : T.card ≤ L),
        (∀ qs ∈ T, qs.length = k ∧
          ∀ p ∈ qs, 0 < p.1 ∧ 0 < p.2 ∧ Θ p.1 ∧ Θ p.2) →
        ∀ C D : ℚ, 0 < C → 0 < D →
        ∀ δ : Bool → ℚ, (∀ b, δ b ≠ 0) →
        (∀ qs ∈ T, let rs := Row.stamp δ false (Row.monTerms 1 qs)
          total (rs.reverse ++ [C]) = D * Row.endScale 1 qs ∧
          ∀ a b, Split ((-(D * Row.endScale 1 qs)) :: (rs.reverse ++ [C])) a b →
            total a = 0 → a = [] ∨ b = []) →
        (T.image (fun qs => (Row.monTerms 1 qs, Row.endScale 1 qs))).card ≤ cap) := rfl

#print axioms one_block_cardinality_exact
end Dot3DependencyAudit
