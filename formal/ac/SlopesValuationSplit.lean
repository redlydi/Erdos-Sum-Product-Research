import SlopesValuationPartition
import SlopesValuationTree

/-! Equip the tree with the actual heavy fibers and single-level rare
children. This file supplies the deterministic split, not its harmonic cost. -/

namespace Dot3AC.SlopesValuationTree

open scoped BigOperators

variable {X : Type*} [DecidableEq X]

/-- At K=0 nonempty rare fibers still have one level, so the tree interface
requires K≥1 rather than inserting nonexistent empty rare children. -/
def canonicalSplit (K : ℕ) (hK : 1 ≤ K) (U : Finset X) (f : X → ℤ) :
    Split K U f where
  heavy := SlopesValuationPartition.heavyPart K U f
  rare := SlopesValuationPartition.rareParts K U f
  heavy_subset := SlopesValuationPartition.heavy_subset K U f
  rare_subset := fun _ hV => SlopesValuationPartition.rare_subset K U f hV
  heavy_levels := by
    rw [SlopesValuationPartition.heavy_image]
    exact SlopesValuationPartition.heavyLevels_card K U f
  rare_levels := by
    intro V hV
    obtain ⟨j, hj⟩ := SlopesValuationPartition.rare_singleton_level K U f hV
    simpa only [hj, Finset.card_singleton] using hK
  rare_shrink := fun _ hV => SlopesValuationPartition.rare_shrink K U f hV
  card_eq := SlopesValuationPartition.card_eq K U f

theorem canonicalSplit_disjoint (K : ℕ) (hK : 1 ≤ K) (U : Finset X) (f : X → ℤ) :
    (∀ V ∈ (canonicalSplit K hK U f).rare, Disjoint (canonicalSplit K hK U f).heavy V) ∧
    (↑(canonicalSplit K hK U f).rare : Set (Finset X)).PairwiseDisjoint id :=
  ⟨fun _ hV => SlopesValuationPartition.heavy_disjoint_rare K U f hV,
    SlopesValuationPartition.rare_pairwise_disjoint K U f⟩

#print axioms canonicalSplit
#print axioms canonicalSplit_disjoint

end Dot3AC.SlopesValuationTree
