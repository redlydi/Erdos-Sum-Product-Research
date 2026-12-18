import SumProduct.AffineCollision.Slopes.NativeSelect
import SumProduct.AffineCollision.Slopes.TriangularMass
import Mathlib.Basic.Countable.Basic
import Mathlib.Data.Finset.Dedup
import Mathlib.Logic.Encodable.Basic
import Mathlib.Data.Rat.Encodable

/-! Native selection consumes the very same certificate at the decoder.
The coordinate quotient varies by selected exact cell, but all candidate
choices are original physical row labels. -/
namespace AffineCollision.NativeSlopes
open Finset
open scoped BigOperators Classical
open Erdos52 Erdos52.Refine Erdos52.Sample Erdos52.Sample.Table Erdos52.Congruence

noncomputable section

theorem nativeTarget_countable (H : Table) (Δ : ℚ → Plane) (e : ℚ)
    (I : Finset ℕ) (s : Bool) : Countable (NativeTarget H Δ e I s) := by
  exact (QuotientAddGroup.mk'_surjective (ker H.row I s (baseLevel H Δ e s))).countable

private theorem toList_count_filter (S : Finset ℚ) (P : ℚ → Prop) [DecidablePred P] :
    S.toList.countP (fun x => decide (P x)) = (S.filter P).card := by
  rw [List.countP_eq_length_filter,
    ← List.toFinset_card_of_nodup (S.nodup_toList.filter (fun x => decide (P x)))]
  congr 1
  ext x
  simp

set_option linter.style.haveILetI false in
/-- Turn native quotient fibers (already proved bounded from arithmetic)
and the selected live high relations into the actual physical decoder. -/
theorem native_triangular {H : Table} {Δ : ℚ → Plane} {F A : Finset ℚ} {j C : ℕ}
    (W : ℚ → Finset ℚ) (rs : List (ℚ × NativeCode))
    (htri : SlopesRecordSelection.Tri (nativeLow H Δ A) (nativeHigh H Δ A) rs)
    (hall : ∀ er ∈ rs, er.2 ∈ nativeCatalogue H Δ F j)
    (hW : ∀ er ∈ rs, ∀ i ∈ W er.1, H.serial Δ j i = H.serial Δ j er.1)
    (hcap : ∀ er ∈ rs, ∀ z : NativeTarget H Δ er.1 (domain er.2.1) er.2.2,
      ((W er.1).filter (fun i => nativeRead H Δ er.1 (domain er.2.1) er.2.2 (Δ i) = z)).card ≤ C) :
    SlopesTriangularMass.triangular (0:Plane) (fun u i => u-Δ i) C
      (rs.map fun er => (W er.1).toList) := by
  induction rs with
  | nil => trivial
  | cons er rs ih =>
    obtain ⟨e,r⟩ := er
    obtain ⟨hlo,hhi,htr⟩ := htri
    let I := domain r.1
    let s := r.2
    letI : Countable (NativeTarget H Δ e I s) := nativeTarget_countable H Δ e I s
    letI : Encodable (NativeTarget H Δ e I s) := Encodable.ofCountable _
    let readQ : Plane →+ NativeTarget H Δ e I s := nativeRead H Δ e I s
    let reader : Plane → ℕ := fun t => Encodable.encode (readQ t)
    let code : ℚ → ℕ := fun i => reader (Δ i)
    refine ⟨⟨reader,code,?_,?_,?_⟩, ih htr (fun er her => hall er (by simp [her]))
      (fun er her => hW er (by simp [her])) (fun er her => hcap er (by simp [her]))⟩
    · intro t i he
      have hh : readQ (t-Δ i) = readQ 0 := Encodable.encode_injective he
      rw [map_sub,map_zero,sub_eq_zero] at hh
      exact congrArg Encodable.encode hh
    · intro row hrow i hi t
      obtain ⟨br,hbr,rfl⟩ := List.mem_map.mp hrow
      have hk : readQ (Δ i) = 0 :=
        native_select_kills_cell (hall (e,r) (by simp)) hlo (hhi br hbr)
          (hW br (by simp [hbr])) i (mem_toList.mp hi)
      change Encodable.encode (readQ (t-Δ i)) = Encodable.encode (readQ t)
      rw [map_sub,hk,sub_zero]
    · intro q
      change (W e).toList.countP (fun i => decide (code i = q)) ≤ C
      rw [toList_count_filter]
      by_cases he : ∃ z : NativeTarget H Δ e I s, Encodable.encode z = q
      · obtain ⟨z,rfl⟩ := he
        have hEq : ((W e).filter fun i => code i = Encodable.encode z) =
            (W e).filter fun i => readQ (Δ i) = z := by
          ext i
          simp [code,reader,Encodable.encode_injective.eq_iff]
        rw [hEq]
        exact hcap (e,r) (by simp) z
      · have hall' (i : ℚ) : code i ≠ q := fun hh => he ⟨readQ (Δ i),hh⟩
        simp [hall']

/-- Fully linked native block theorem, from weighted congruences and the
actual lower planar moment to the physical triangular decoder. -/
theorem native_congruence_triangular {H : Table} {Δ : ℚ → Plane}
    {F A Z : Finset ℚ} {d j n k J : ℕ} {a B β C c θ η cap : ℝ}
    (hv : H.Valid Δ F d (2^(k+1)) C c) (hb : H.Budget d n B a β)
    (hcount : UniformCount n J (2^(k+1)) θ (a/4) C c)
    (hn : 1 ≤ (n:ℝ)) (hz : Z.Nonempty) (hpZ : Positive Z) (hZ : Z.card ≤ n^J)
    (hmul : ∀ i ∈ F, mulOverlap Z n θ i) (hfit : ∀ i ∈ F, Fit Δ i)
    (hAF : A ⊆ F) (hj : j < d)
    (W : ℚ → Finset ℚ) (rs : List (ℚ × NativeCode))
    (htri : SlopesRecordSelection.Tri (nativeLow H Δ A) (nativeHigh H Δ A) rs)
    (hall : ∀ er ∈ rs, er.1 ∈ A ∧ er.2 ∈ nativeCatalogue H Δ F j)
    (hWF : ∀ er ∈ rs, W er.1 ⊆ F)
    (hW : ∀ er ∈ rs, ∀ i ∈ W er.1, H.serial Δ j i = H.serial Δ j er.1)
    (hgap : (J:ℝ)+(2*(2:ℝ)^(k+1)*θ+a/2)+(2:ℝ)^(k+1)*η ≤ (2:ℝ)^k*cap)
    (hM : LowerPlanarMoment Δ F n k J η) :
    SlopesTriangularMass.triangular (0:Plane) (fun u i => u-Δ i) ⌊(n:ℝ)^cap⌋₊
      (rs.map fun er => (W er.1).toList) := by
  refine native_triangular W rs htri (fun er her => (hall er her).2) hW ?_
  intro er her z
  have he := hall er her
  have hI := nativeCatalogue_spec he.2
  exact Nat.le_floor (nativeRead_cell_fiber_cap hv hb hcount hn hz hpZ hZ hmul hfit
    (hAF he.1) (hWF er her) hj (domain er.2.1) hI.1 hI.2 er.2.2 z (hW er her) hgap hM)

/-- Starting from the actual high-peak representatives of one stopped
block, select a triangular chain on the original cells and discharge the
decoder's fiber premise with native arithmetic and the same spectrum. -/
theorem native_congruence_select {H : Table} {Δ : ℚ → Plane}
    {F A Z : Finset ℚ} {d j D n k J : ℕ} {a B β C c θ η cap γ ν Q : ℝ}
    (hv : H.Valid Δ F d (2^(k+1)) C c) (hb : H.Budget d n B a β)
    (hcount : UniformCount n J (2^(k+1)) θ (a/4) C c)
    (hn : 1 < (n:ℝ)) (hz : Z.Nonempty) (hpZ : Positive Z) (hZ : Z.card ≤ n^J)
    (hmul : ∀ i ∈ F, mulOverlap Z n θ i) (hfit : ∀ i ∈ F, Fit Δ i)
    (hAF : A ⊆ F) (hj : j < d) (hkey : H.Fixed A j)
    (hinj : Set.InjOn (H.key (j+1)) (A : Set ℚ))
    (hν : 0 ≤ ν) (hγ : ν*(2*(D:ℝ)+1) ≤ γ/2)
    (hc : H.Cheap Δ F d Q ((n:ℝ)^ν))
    (hconst : 5 ≤ (n:ℝ)^ν) (hlarge : 2 < (n:ℝ)^(γ/2))
    (hA : (n:ℝ)^γ/2 ≤ (A.card:ℝ))
    (W : ℚ → Finset ℚ) (hWF : ∀ e ∈ A, W e ⊆ F)
    (hW : ∀ e ∈ A, ∀ i ∈ W e, H.serial Δ j i = H.serial Δ j e)
    (hgap : (J:ℝ)+(2*(2:ℝ)^(k+1)*θ+a/2)+(2:ℝ)^(k+1)*η ≤ (2:ℝ)^k*cap)
    (hM : LowerPlanarMoment Δ F n k J η) :
    ∃ rs : List (ℚ × NativeCode), rs.length = D ∧
      (∀ er ∈ rs, er.1 ∈ A ∧ er.2 ∈ nativeCatalogue H Δ F j) ∧
      (rs.map Prod.fst).Nodup ∧
      SlopesTriangularMass.triangular (0:Plane) (fun u i => u-Δ i) ⌊(n:ℝ)^cap⌋₊
        (rs.map fun er => (W er.1).toList) := by
  have hbig := native_need_lt hn hν hγ hc hj hconst hlarge hA
  obtain ⟨rs,hlen,htri,hall,hnodup⟩ :=
    select_native_representatives hv hj hb.pos (fun i hi => (hmul i hi).1)
      hfit hAF hkey hinj hbig
  refine ⟨rs,hlen,hall,hnodup,?_⟩
  exact native_congruence_triangular hv hb hcount hn.le hz hpZ hZ hmul hfit hAF hj W rs htri hall
    (fun er her => hWF er.1 (hall er her).1) (fun er her => hW er.1 (hall er her).1) hgap hM

end

#print axioms native_triangular
#print axioms native_congruence_triangular
#print axioms native_congruence_select
end AffineCollision.NativeSlopes

