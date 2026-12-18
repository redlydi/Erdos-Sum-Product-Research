import SlopesBlockRecords
import Mathlib.GroupTheory.QuotientGroup.Defs
import Mathlib.NumberTheory.Padics.PadicVal.Basic

set_option autoImplicit false

/-! Actual additive quotient readings for the selected block records.
The rational convention (v_p(0)=0) in Mathlib is handled by explicitly
including zero in every deep subgroup. -/

namespace Dot3AC.SlopesBlockQuotients
open Finset
open SlopesBlockNear SlopesBlockRecords

def deep (p : ℕ) (hp : p.Prime) (b : ℤ) : AddSubgroup ℚ where
  carrier := {z | z = 0 ∨ b ≤ padicValRat p z}
  zero_mem' := Or.inl rfl
  add_mem' := by
    letI : Fact p.Prime := ⟨hp⟩
    intro x y hx hy
    change x = 0 ∨ b ≤ padicValRat p x at hx
    change y = 0 ∨ b ≤ padicValRat p y at hy
    change x+y = 0 ∨ b ≤ padicValRat p (x+y)
    rcases hx with rfl | hx
    · simpa using hy
    rcases hy with rfl | hy
    · simpa using Or.inr hx
    by_cases hxy : x+y = 0
    · exact Or.inl hxy
    · exact Or.inr ((le_min hx hy).trans (padicValRat.min_le_padicValRat_add hxy))
  neg_mem' := by
    intro x hx
    change x = 0 ∨ b ≤ padicValRat p x at hx
    change -x = 0 ∨ b ≤ padicValRat p (-x)
    simpa [padicValRat.neg] using hx

theorem mem_deep (p : ℕ) (hp : p.Prime) (b : ℤ) (z : ℚ) :
    z ∈ deep p hp b ↔ z = 0 ∨ b ≤ padicValRat p z := Iff.rfl

theorem residue_eq_iff (p : ℕ) (hp : p.Prime) (b : ℤ) (z w : ℚ) :
    QuotientAddGroup.mk' (deep p hp b) z = QuotientAddGroup.mk' (deep p hp b) w ↔
      z = w ∨ b ≤ padicValRat p (z-w) := by
  rw [← sub_eq_zero, ← map_sub]
  change ((z-w : ℚ) : ℚ ⧸ deep p hp b) = 0 ↔
    z = w ∨ b ≤ padicValRat p (z-w)
  rw [QuotientAddGroup.eq_zero_iff, mem_deep, sub_eq_zero]

def rationalCoord (b : Bool) : (ℚ × ℚ) →+ ℚ where
  toFun := fun p => if b then p.1 else p.2
  map_zero' := by cases b <;> rfl
  map_add' := by cases b <;> intros <;> rfl

variable {X I : Type*} 

abbrev ReadTarget (p : I → ℕ) (hp : ∀ i, (p i).Prime) (width : I → ℤ)
    (r : Record I) :=
  ∀ i : r.2.1, ℚ ⧸ deep (p i) (hp i) (r.2.2 i + width i)

/-- The product of genuine additive quotient homomorphisms on the chosen
positions. Changes of coordinate from one record to the next are permitted. -/
noncomputable def read (p : I → ℕ) (hp : ∀ i, (p i).Prime) (width : I → ℤ)
    (r : Record I) : (ℚ × ℚ) →+ ReadTarget p hp width r where
  toFun := fun z i => QuotientAddGroup.mk' _ (rationalCoord r.1 z)
  map_zero' := by funext i; simp
  map_add' := by intro x y; funext i; simp

/-- Two genuine points give the same reading exactly at every chosen
p-adic depth, with the exact-zero case explicitly admitted. -/
theorem read_eq_iff (p : I → ℕ) (hp : ∀ i, (p i).Prime) (width : I → ℤ)
    (r : Record I) (z w : ℚ × ℚ) :
    read p hp width r z = read p hp width r w ↔
      ∀ i : r.2.1, rationalCoord r.1 z = rationalCoord r.1 w ∨
        r.2.2 i + width i ≤ padicValRat (p i)
          (rationalCoord r.1 z - rationalCoord r.1 w) := by
  constructor
  · intro h i
    exact (residue_eq_iff _ _ _ _ _).mp (congrFun h i)
  · intro h
    funext i
    exact (residue_eq_iff _ _ _ _ _).mpr (h i)

/-- Whole later cells vanish, not just their selected representatives,
provided each cell member has the announced exact valuation pair. -/
theorem read_kills_high (U : Finset X) (h k : X → I → ℤ)
    (p : I → ℕ) (hp : ∀ i, (p i).Prime) (width : I → ℤ)
    (r : Record I) (v : X → ℚ × ℚ) {x : X} (hx : x ∈ high U h k width r)
    (hh : ∀ i : r.2.1, padicValRat (p i) (v x).1 = h x i)
    (hk : ∀ i : r.2.1, padicValRat (p i) (v x).2 = k x i) :
    read p hp width r (v x) = 0 := by
  funext i
  have H := (Finset.mem_filter.mp hx).2 i
  have hcoord : padicValRat (p i) (rationalCoord r.1 (v x)) = coord h k r.1 x i := by
    cases hb : r.1
    · simpa [rationalCoord, coord, hb] using hk i
    · simpa [rationalCoord, coord, hb] using hh i
  change ((rationalCoord r.1 (v x) : ℚ) : ℚ ⧸ deep (p i) (hp i) (r.2.2 i + width i)) = 0
  rw [QuotientAddGroup.eq_zero_iff]
  exact Or.inr (by rw [hcoord]; exact H)


/-- For each selected head, its physical additive reading vanishes on every
individual member of each later cell. This relation includes the tail with
its own (possibly different) reading. -/
def ReadsLaterZero {Y : Type*}
    (p : I → ℕ) (hp : ∀ i, (p i).Prime) (width : I → ℤ)
    (cell : X → Finset Y) (v : Y → ℚ × ℚ) : List (X × Record I) → Prop
  | [] => True
  | (_, r) :: tail =>
    (∀ yr ∈ tail, ∀ z ∈ cell yr.1, read p hp width r (v z) = 0) ∧
      ReadsLaterZero p hp width cell v tail

end Dot3AC.SlopesBlockQuotients

#print axioms Dot3AC.SlopesBlockQuotients.deep
#print axioms Dot3AC.SlopesBlockQuotients.residue_eq_iff
#print axioms Dot3AC.SlopesBlockQuotients.read_eq_iff
#print axioms Dot3AC.SlopesBlockQuotients.read_kills_high
