import SlopesBlockQuotients
import SlopesRecordSelection

set_option autoImplicit false

/-! Plug the proved coarse-key coding and record-count interfaces into Dot-1's
finite selector. The final theorem kills every actual member of every later
cell using its exact valuations, not a surrogate representative. -/

namespace Dot3AC.SlopesBlockSelection
open Finset
open scoped BigOperators
open SlopesBlockNear SlopesBlockRecords SlopesBlockQuotients

variable {X I Key : Type*} [DecidableEq X] [DecidableEq I]

def nearBudget (block : Finset I) (K qnear : ℕ) : ℕ :=
  ∑ j ∈ Finset.range (qnear+1), (block.card.choose j) * K^j

theorem select_block
    (U : Finset X) (block : Finset I) (h k : X → I → ℤ) (width : I → ℤ)
    (hw : ∀ i ∈ block, 1 ≤ width i)
    (key : X → Key) (hkey : Set.InjOn key (U : Set X))
    (hstep : ∀ x ∈ U, ∀ y ∈ U,
      (∀ i ∈ block, |slopeVal h k x i - slopeVal h k y i| ≤ 4 * (width i - 1)) →
      key x = key y)
    (V : I → Finset (ℤ × ℤ)) (K : ℕ)
    (hV : ∀ x ∈ U, ∀ i ∈ block, (h x i, k x i) ∈ V i)
    (hK : ∀ i ∈ block, (V i).card ≤ K)
    (q qnear d : ℕ) (hq : 0 < q) (hs : 4*q ≤ qnear+1)
    (big : SlopesRecordSelection.need (nearBudget block K qnear)
      (records block V q).card d < U.card) :
    ∃ xs : List (X × Record I), xs.length=d ∧
      SlopesRecordSelection.Tri (low U h k) (high U h k width) xs ∧
      (∀ xr ∈ xs, xr.1 ∈ U ∧ xr.2 ∈ records block V q) ∧
      (xs.map Prod.fst).Nodup := by
  classical
  exact SlopesRecordSelection.select U (records block V q) (low U h k) (high U h k width)
    (near U block h k width qnear) (nearBudget block K qnear)
    (fun ref _ => near_card_le U block h k width hw ref qnear key hkey hstep V K hV hK)
    (far_pair_has_record U block h k width V hV q qnear hq hs)
    (low_high_disjoint U block h k width q hq hw V)
    U (fun _ hx => hx) d big

variable {Y : Type*}

omit [DecidableEq X] [DecidableEq I] in
/-- Apply the selected record conditions to every cell member, so the
left-to-right decoder reads true planar sums modulo its own quotient. -/
theorem later_reads_zero
    (U : Finset X) (h k : X → I → ℤ) (width : I → ℤ)
    (p : I → ℕ) (hp : ∀ i, (p i).Prime)
    (cell : X → Finset Y) (v : Y → ℚ × ℚ) (xs : List (X × Record I))
    (htri : SlopesRecordSelection.Tri (low U h k) (high U h k width) xs)
    (hh : ∀ x ∈ U, ∀ z ∈ cell x, ∀ i, padicValRat (p i) (v z).1 = h x i)
    (hk : ∀ x ∈ U, ∀ z ∈ cell x, ∀ i, padicValRat (p i) (v z).2 = k x i) :
    ReadsLaterZero p hp width cell v xs := by
  induction xs with
  | nil => trivial
  | cons xr tail ih =>
    obtain ⟨x,r⟩ := xr
    obtain ⟨_, hl, ht⟩ := htri
    refine ⟨?_, ih ht⟩
    intro yr hyr z hz
    have H := hl yr hyr
    have hu := (Finset.mem_filter.mp H).1
    exact read_kills_high U h k p hp width r (fun _ => v z) H
      (fun i => hh yr.1 hu z hz i) (fun i => hk yr.1 hu z hz i)

end Dot3AC.SlopesBlockSelection

#print axioms Dot3AC.SlopesBlockSelection.select_block
#print axioms Dot3AC.SlopesBlockSelection.later_reads_zero
