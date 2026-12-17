import ComparatorSignature
import DirectIntegerBridge
/-! An actual type-conversion check against the public comparator's definitions.
The companion ComparatorSignature is the declaration-only part of the published
file (changed import prelude for the older mathlib; external theorem omitted).
On a build importing the real external proof, replace the first import with
that verified Solution module; no locally asserted proof occurs here. -/
namespace ComparatorSignatureBridge
open scoped Pointwise
open ErdosSzemeredi.Corollaries.SumProduct.ExplicitConstantsForm

example (c : ℕ → ℕ → ℕ → ℕ) : ManyFoldWith c = DirectIntegerBridge.ManyFoldWith c := rfl
example (N : ℕ → ℕ → ℕ) : SumProductWith N = DirectIntegerBridge.SumProductWith N := rfl

theorem integer_ES (H : ErdosSzemeredi.Statement) :
    ∀ ε : ℝ, 0 < ε → ∃ k : ℝ, 0 < k ∧ ∀ A : Finset ℕ, A.Nonempty →
      k * (A.card : ℝ) ^ (2 - ε) ≤ max ((A+A).card:ℝ) ((A*A).card:ℝ) :=
  DirectIntegerBridge.integer_ES_of_manyfold (c := fun h d n =>
    ErdosSzemeredi.AbcStatement.tower 9 (10^9 * h^4 * (n+1)^2 + d + 1)) H.2

theorem integer_ES_large (H : ErdosSzemeredi.Statement) :
    ∀ ε : ℝ, 0 < ε → ∃ cutoff : ℕ, ∀ A : Finset ℕ, A.Nonempty → 0 ∉ A →
      cutoff ≤ A.card →
      (A.card : ℝ) ^ (2 - ε) < max ((A+A).card:ℝ) ((A*A).card:ℝ) :=
  DirectIntegerBridge.integer_ES_eventually_of_three_sets (N₀ := fun d n =>
    ErdosSzemeredi.AbcStatement.tower 9 (10^9 * (n+1)^2 + d)) H.1

#print axioms integer_ES
#print axioms integer_ES_large
end ComparatorSignatureBridge
