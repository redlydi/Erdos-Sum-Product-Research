import SumProduct.AffineCollision.Definitions

/-! Composition at the original quantifiers. This file does not import Qiu's
    complete sum-product theorem or assume a global extraction statement. -/
namespace AffineCollision

/-- Separate output of the physical slope proof, valid for each fixed m. -/
def SlopesAllFixed : Prop :=
  ∀ m : ℕ, 1 ≤ m → ∃ N₀ : ℕ, 1 ≤ N₀ ∧ ∀ N ≥ N₀,
    ∀ X : SlopesLayout N, ∃ μ : Law (Addr N (N^2)),
      collision μ (slopesWord (m := m) X) < threshold N m

/-- Separate output of the physical shift proof, with one common threshold
    over every b satisfying b ≤ N ^ B at the already-fixed B and m. -/
def ShiftsAllFixed : Prop :=
  ∀ B m : ℕ, 1 ≤ B → 1 ≤ m → ∃ N₀ : ℕ, 1 ≤ N₀ ∧ ∀ N ≥ N₀,
    ∀ b : ℕ, b ≤ N ^ B → ∀ X : ShiftsLayout N b, ∃ μ : Law (ShiftAddr N b),
      collision μ (shiftsWord (m := m) X) < threshold N m

theorem allFixed_of_layouts (hS : SlopesAllFixed) (hH : ShiftsAllFixed) :
    AllFixedMomentAC := by
  intro B m hB hm
  obtain ⟨S, hS₀, hS'⟩ := hS m hm
  obtain ⟨H, _, hH'⟩ := hH B m hB hm
  exact ⟨max S H, hS₀.trans (le_max_left S H),
    fun N hN => ⟨hS' N ((le_max_left S H).trans hN),
      hH' N ((le_max_right S H).trans hN)⟩⟩

/-- A real obstruction produced by the reduction is one exact physical
    layout whose EVERY law violates the strict collision requirement. -/
def AffineObstructionAt (B m N : ℕ) : Prop :=
  (∃ X : SlopesLayout N, ∀ μ : Law (Addr N (N^2)),
      threshold N m ≤ collision μ (slopesWord (m := m) X)) ∨
  (∃ b : ℕ, b ≤ N ^ B ∧ ∃ X : ShiftsLayout N b, ∀ μ : Law (ShiftAddr N b),
      threshold N m ≤ collision μ (shiftsWord (m := m) X))

theorem no_obstruction_of_fixed {B m : ℕ} (h : FixedMomentAC B m) :
    ∃ K : ℕ, 1 ≤ K ∧ ∀ N ≥ K, ¬ AffineObstructionAt B m N := by
  obtain ⟨K, hK, good⟩ := h
  refine ⟨K, hK, ?_⟩
  intro N hN obs
  rcases obs with ⟨X, obs⟩ | ⟨b, hb, X, obs⟩
  · obtain ⟨μ, hμ⟩ := (good N hN).1 X
    exact (not_lt_of_ge (obs μ)) hμ
  · obtain ⟨μ, hμ⟩ := (good N hN).2 b hb X
    exact (not_lt_of_ge (obs μ)) hμ

end AffineCollision

#print axioms AffineCollision.allFixed_of_layouts
#print axioms AffineCollision.no_obstruction_of_fixed
