import Mathlib.Algebra.BigOperators.Ring.Finset
import Mathlib.Algebra.Order.BigOperators.Group.Finset
import Mathlib.Data.Int.Basic

/-! The canonical finite heavy/rare split of one physical level map. Only
levels actually present are indexed, and no copies or dummy fibers are used. -/

namespace Dot3AC.SlopesValuationPartition

open scoped BigOperators

variable {X I : Type*} [DecidableEq I]

def fiber (U : Finset X) (f : X → I) (j : I) : Finset X :=
  U.filter fun x => f x = j

def heavyLevels (K : ℕ) (U : Finset X) (f : X → I) : Finset I :=
  (U.image f).filter fun j => U.card < (fiber U f j).card * K

def rareLevels (K : ℕ) (U : Finset X) (f : X → I) : Finset I :=
  (U.image f).filter fun j => (fiber U f j).card * K ≤ U.card

def heavyPart (K : ℕ) (U : Finset X) (f : X → I) : Finset X :=
  U.filter fun x => f x ∈ heavyLevels K U f

def rareParts [DecidableEq X] (K : ℕ) (U : Finset X) (f : X → I) : Finset (Finset X) :=
  (rareLevels K U f).image (fiber U f)

theorem fiber_image (U : Finset X) (f : X → I) {j : I}
    (hj : j ∈ U.image f) : (fiber U f j).image f = {j} := by
  ext i
  constructor
  · intro hi
    obtain ⟨x, hx, rfl⟩ := Finset.mem_image.mp hi
    exact Finset.mem_singleton.mpr (Finset.mem_filter.mp hx).2
  · intro hi
    have he := Finset.mem_singleton.mp hi
    subst i
    obtain ⟨x, hx, he⟩ := Finset.mem_image.mp hj
    exact Finset.mem_image.mpr ⟨x, Finset.mem_filter.mpr ⟨hx, he⟩, he⟩

theorem fiber_injOn (U : Finset X) (f : X → I) :
    Set.InjOn (fiber U f) (↑(U.image f) : Set I) := by
  intro i hi j _ he
  obtain ⟨x, hx, hfx⟩ := Finset.mem_image.mp hi
  have hx' : x ∈ fiber U f j := he ▸ Finset.mem_filter.mpr ⟨hx, hfx⟩
  exact hfx.symm.trans (Finset.mem_filter.mp hx').2

theorem heavy_subset (K : ℕ) (U : Finset X) (f : X → I) : heavyPart K U f ⊆ U :=
  Finset.filter_subset _ _

theorem heavy_image (K : ℕ) (U : Finset X) (f : X → I) :
    (heavyPart K U f).image f = heavyLevels K U f := by
  ext j
  constructor
  · intro hj
    obtain ⟨x, hx, rfl⟩ := Finset.mem_image.mp hj
    exact (Finset.mem_filter.mp hx).2
  · intro hj
    obtain ⟨x, hx, hfx⟩ := Finset.mem_image.mp (Finset.mem_filter.mp hj).1
    refine Finset.mem_image.mpr ⟨x, Finset.mem_filter.mpr ⟨hx, ?_⟩, hfx⟩
    exact hfx.symm ▸ hj

/-- At most K realized levels exceed the strict per-level heavy threshold. -/
theorem heavyLevels_card (K : ℕ) (U : Finset X) (f : X → I) :
    (heavyLevels K U f).card ≤ K := by
  by_cases hU : U.card = 0
  · rw [Finset.card_eq_zero.mp hU]
    simp [heavyLevels]
  · have hpos : 0 < U.card := Nat.pos_of_ne_zero hU
    apply Nat.le_of_mul_le_mul_right _ hpos
    calc
      (heavyLevels K U f).card * U.card = ∑ _j ∈ heavyLevels K U f, U.card := by simp
      _ ≤ ∑ j ∈ heavyLevels K U f, (fiber U f j).card * K :=
        Finset.sum_le_sum fun _ hj => (Finset.mem_filter.mp hj).2.le
      _ = (heavyPart K U f).card * K := by
        rw [← Finset.sum_mul, heavyPart, ← Finset.sum_card_fiberwise_eq_card_filter U
          (heavyLevels K U f) f]
        rfl
      _ ≤ U.card * K := Nat.mul_le_mul_right _ (Finset.card_le_card (heavy_subset K U f))
      _ = K * U.card := Nat.mul_comm ..

variable [DecidableEq X]

theorem rare_fiber_witness (K : ℕ) (U : Finset X) (f : X → I) {V : Finset X}
    (hV : V ∈ rareParts K U f) :
    ∃ j ∈ rareLevels K U f, fiber U f j = V := Finset.mem_image.mp hV

theorem rare_subset (K : ℕ) (U : Finset X) (f : X → I) {V : Finset X}
    (hV : V ∈ rareParts K U f) : V ⊆ U := by
  obtain ⟨_, _, rfl⟩ := rare_fiber_witness K U f hV
  exact Finset.filter_subset _ _

theorem rare_singleton_level (K : ℕ) (U : Finset X) (f : X → I) {V : Finset X}
    (hV : V ∈ rareParts K U f) : ∃ j, V.image f = {j} := by
  obtain ⟨j, hj, rfl⟩ := rare_fiber_witness K U f hV
  exact ⟨j, fiber_image U f (Finset.mem_filter.mp hj).1⟩

theorem rare_shrink (K : ℕ) (U : Finset X) (f : X → I) {V : Finset X}
    (hV : V ∈ rareParts K U f) : V.card * K ≤ U.card := by
  obtain ⟨_, hj, rfl⟩ := rare_fiber_witness K U f hV
  exact (Finset.mem_filter.mp hj).2

/-- Exactly the true level-indexed sum, with no collision when the family is
represented as a Finset of Finsets. Applies to cardinalities and energies. -/
theorem rareParts_sum {A : Type*} [AddCommMonoid A]
    (K : ℕ) (U : Finset X) (f : X → I) (e : Finset X → A) :
    (∑ V ∈ rareParts K U f, e V) = ∑ j ∈ rareLevels K U f, e (fiber U f j) := by
  unfold rareParts
  apply Finset.sum_image
  intro i hi j hj
  exact fiber_injOn U f (Finset.mem_filter.mp hi).1 (Finset.mem_filter.mp hj).1

omit [DecidableEq X] in
theorem rare_filter_eq (K : ℕ) (U : Finset X) (f : X → I) :
    (U.filter fun x => f x ∈ rareLevels K U f) =
      U.filter fun x => f x ∉ heavyLevels K U f := by
  ext x
  constructor
  · intro hx
    obtain ⟨hx, hr⟩ := Finset.mem_filter.mp hx
    refine Finset.mem_filter.mpr ⟨hx, fun hh => ?_⟩
    exact (not_lt_of_ge (Finset.mem_filter.mp hr).2) (Finset.mem_filter.mp hh).2
  · intro hx
    obtain ⟨hx, hnr⟩ := Finset.mem_filter.mp hx
    have hi := Finset.mem_image_of_mem f hx
    refine Finset.mem_filter.mpr ⟨hx, Finset.mem_filter.mpr ⟨hi, le_of_not_gt fun h => ?_⟩⟩
    exact hnr (Finset.mem_filter.mpr ⟨hi, h⟩)

theorem card_eq (K : ℕ) (U : Finset X) (f : X → I) :
    (heavyPart K U f).card + (∑ V ∈ rareParts K U f, V.card) = U.card := by
  rw [rareParts_sum]
  change ((U.filter fun x => f x ∈ heavyLevels K U f).card) +
    (∑ j ∈ rareLevels K U f, (U.filter fun x => f x = j).card) = U.card
  rw [Finset.sum_card_fiberwise_eq_card_filter, rare_filter_eq]
  exact Finset.filter_card_add_filter_neg_card_eq_card (s := U) _

theorem heavy_disjoint_rare (K : ℕ) (U : Finset X) (f : X → I) {V : Finset X}
    (hV : V ∈ rareParts K U f) : Disjoint (heavyPart K U f) V := by
  obtain ⟨j, hj, rfl⟩ := rare_fiber_witness K U f hV
  apply Finset.disjoint_left.mpr
  intro x hx hy
  have hh : j ∈ heavyLevels K U f :=
    (Finset.mem_filter.mp hy).2 ▸ (Finset.mem_filter.mp hx).2
  exact (not_lt_of_ge (Finset.mem_filter.mp hj).2) (Finset.mem_filter.mp hh).2

theorem rare_pairwise_disjoint (K : ℕ) (U : Finset X) (f : X → I) :
    (↑(rareParts K U f) : Set (Finset X)).PairwiseDisjoint id := by
  intro V hV W hW hne
  obtain ⟨i, _, rfl⟩ := rare_fiber_witness K U f hV
  obtain ⟨j, _, rfl⟩ := rare_fiber_witness K U f hW
  apply Finset.disjoint_left.mpr
  intro x hx hy
  have hij := (Finset.mem_filter.mp hx).2.symm.trans (Finset.mem_filter.mp hy).2
  exact hne (congrArg (fiber U f) hij)

theorem union_eq (K : ℕ) (U : Finset X) (f : X → I) :
    heavyPart K U f ∪ (rareParts K U f).biUnion id = U := by
  ext x
  constructor
  · intro hx
    rcases Finset.mem_union.mp hx with hh | hr
    · exact heavy_subset K U f hh
    · obtain ⟨V, hV, hx⟩ := Finset.mem_biUnion.mp hr
      exact rare_subset K U f hV hx
  · intro hx
    by_cases hxh : f x ∈ heavyLevels K U f
    · exact Finset.mem_union.mpr (Or.inl (Finset.mem_filter.mpr ⟨hx, hxh⟩))
    · have hxr : f x ∈ rareLevels K U f := by
        have hmem : x ∈ (U.filter fun y => f y ∉ heavyLevels K U f) :=
          Finset.mem_filter.mpr ⟨hx, hxh⟩
        rw [← rare_filter_eq] at hmem
        exact (Finset.mem_filter.mp hmem).2
      exact Finset.mem_union.mpr (Or.inr (Finset.mem_biUnion.mpr
        ⟨fiber U f (f x), Finset.mem_image_of_mem _ hxr, Finset.mem_filter.mpr ⟨hx, rfl⟩⟩))

#print axioms heavyLevels_card
#print axioms rareParts_sum
#print axioms card_eq
#print axioms heavy_disjoint_rare
#print axioms rare_pairwise_disjoint
#print axioms union_eq

end Dot3AC.SlopesValuationPartition
