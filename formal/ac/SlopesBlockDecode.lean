import SlopesBlockQuotients
import SlopesTriangularMass
import Mathlib.Data.Countable.Basic
import Mathlib.Data.Finset.Dedup
import Mathlib.Logic.Encodable.Basic
import Mathlib.Data.Rat.Encodable

set_option autoImplicit false

/-! Plug actual additive quotient characters into the checked finite
left-to-right decoder. Only the arithmetic per-cell residue-fiber bound
remains a premise here; the actual reading and its vanishing are supplied. -/
namespace Dot3AC.SlopesBlockDecode
open Finset
open scoped Classical
open SlopesBlockRecords SlopesBlockQuotients

variable {X I Y : Type} [DecidableEq Y]

/-- Every prime quotient of the rationals, and every finite product of them,
is countable. Thus the original decoder's natural codes are faithful. -/
theorem readTarget_countable (p : I → ℕ) (hp : ∀ i, (p i).Prime)
    (width : I → ℤ) (r : Record I) :
    Countable (ReadTarget p hp width r) := by
  letI : ∀ i : r.2.1, Countable (ℚ ⧸ deep (p i) (hp i) (r.2.2 i + width i)) :=
    fun i => (QuotientAddGroup.mk'_surjective (deep (p i) (hp i) (r.2.2 i + width i))).countable
  infer_instance

private theorem toList_count_filter (S : Finset Y) (P : Y → Prop) [DecidablePred P] :
    S.toList.countP (fun x => decide (P x)) = (S.filter P).card := by
  rw [List.countP_eq_length_filter,
    ← List.toFinset_card_of_nodup (S.nodup_toList.filter (fun x => decide (P x)))]
  congr 1
  ext x
  simp

/-- Convert the already constructed high-cell vanishing into the original
decoder's residual equations on actual planar point sums. -/
theorem triangular_of_actual_readings
    (p : I → ℕ) (hp : ∀ i, (p i).Prime) (width : I → ℤ)
    (cell : X → Finset Y) (v : Y → ℚ × ℚ) (xs : List (X × Record I)) (C : ℕ)
    (later : ReadsLaterZero p hp width cell v xs)
    (fiber : ∀ xr ∈ xs, ∀ q : ReadTarget p hp width xr.2,
      ((cell xr.1).filter (fun a => read p hp width xr.2 (v a) = q)).card ≤ C) :
    SlopesTriangularMass.triangular (0 : ℚ × ℚ) (fun t a => t-v a) C
      (xs.map fun xr => (cell xr.1).toList) := by
  classical
  induction xs with
  | nil => trivial
  | cons xr tail ih =>
    obtain ⟨x,r⟩ := xr
    obtain ⟨hzero,htail⟩ := later
    have hc := fiber (x,r) (by simp)
    letI : Countable (ReadTarget p hp width r) := readTarget_countable p hp width r
    letI : Encodable (ReadTarget p hp width r) := Encodable.ofCountable _
    let reader : ℚ × ℚ → ℕ := fun t => Encodable.encode (read p hp width r t)
    let code : Y → ℕ := fun a => reader (v a)
    refine ⟨⟨reader,code,?_,?_,?_⟩, ih htail (fun yr hyr => fiber yr (by simp [hyr]))⟩
    · intro t a he
      have h' : read p hp width r (t-v a) = read p hp width r 0 :=
        Encodable.encode_injective he
      rw [map_sub,map_zero,sub_eq_zero] at h'
      exact congrArg Encodable.encode h'
    · intro L hL a ha t
      obtain ⟨yr,hyr,rfl⟩ := List.mem_map.mp hL
      have ha' : a ∈ cell yr.1 := Finset.mem_toList.mp ha
      change Encodable.encode (read p hp width r (t-v a)) =
        Encodable.encode (read p hp width r t)
      rw [map_sub,hzero yr hyr a ha',sub_zero]
    · intro n
      change (cell x).toList.countP (fun a => decide (code a = n)) ≤ C
      rw [toList_count_filter]
      by_cases h : ∃ q : ReadTarget p hp width r, Encodable.encode q = n
      · obtain ⟨q,rfl⟩ := h
        have H : ((cell x).filter fun a => code a = Encodable.encode q) =
            (cell x).filter fun a => read p hp width r (v a) = q := by
          ext a
          simp [code,reader,Encodable.encode_injective.eq_iff]
        rw [H]
        exact hc q
      · have hall (a : Y) : code a ≠ n := fun he => h ⟨read p hp width r (v a),he⟩
        simp [hall]

/-- Actual selected cells with bounded arithmetic fibers satisfy the
paper's left-to-right multiplicity cap for every rational planar target. -/
theorem actual_decoder_cap
    (p : I → ℕ) (hp : ∀ i, (p i).Prime) (width : I → ℤ)
    (cell : X → Finset Y) (v : Y → ℚ × ℚ) (xs : List (X × Record I)) (C : ℕ)
    (later : ReadsLaterZero p hp width cell v xs)
    (fiber : ∀ xr ∈ xs, ∀ q : ReadTarget p hp width xr.2,
      ((cell xr.1).filter (fun a => read p hp width xr.2 (v a) = q)).card ≤ C)
    (t : ℚ × ℚ) :
    SlopesTriangularMass.ways (0 : ℚ × ℚ) (fun u a => u-v a)
      (xs.map fun xr => (cell xr.1).toList) t ≤ C^xs.length := by
  have H := SlopesTriangularMass.fiberCap (0 : ℚ × ℚ) (fun u a => u-v a) C
    (xs.map fun xr => (cell xr.1).toList)
    (triangular_of_actual_readings p hp width cell v xs C later fiber) t
  simpa using H

end Dot3AC.SlopesBlockDecode

#print axioms Dot3AC.SlopesBlockDecode.readTarget_countable
#print axioms Dot3AC.SlopesBlockDecode.triangular_of_actual_readings
#print axioms Dot3AC.SlopesBlockDecode.actual_decoder_cap
