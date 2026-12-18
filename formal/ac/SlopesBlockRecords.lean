import SlopesBlockNear
import Mathlib.Data.Finset.Sigma

/-! Exact finite catalogue of high/low block records.  In each record only the
chosen positions, a single coordinate, and the low valuation levels are
stored. The two orientations of a pair are not additional hidden data. -/

namespace Dot3AC.SlopesBlockRecords
open Finset
open scoped BigOperators
open SlopesBlockNear

variable {X I : Type*} [DecidableEq I]

def coord (h k : X → I → ℤ) (b : Bool) (x : X) (i : I) : ℤ :=
  if b then h x i else k x i

def pr (b : Bool) (v : ℤ × ℤ) : ℤ :=
  if b then v.1 else v.2

abbrev Record (I : Type*) := Σ _b : Bool, Σ L : Finset I, (↑L : Type _) → ℤ

noncomputable def records (block : Finset I) (V : I → Finset (ℤ × ℤ)) (q : ℕ) :
    Finset (Record I) :=
  Finset.univ.sigma fun b : Bool =>
    (block.powersetCard q).sigma fun L =>
      Fintype.piFinset fun i : L => (V i).image (pr b)

noncomputable def low (U : Finset X) (h k : X → I → ℤ) (r : Record I) :
    Finset X := by
  classical
  exact U.filter fun x => ∀ i : r.2.1, coord h k r.1 x i = r.2.2 i

noncomputable def high (U : Finset X) (h k : X → I → ℤ) (width : I → ℤ)
    (r : Record I) : Finset X := by
  classical
  exact U.filter fun x => ∀ i : r.2.1, r.2.2 i + width i ≤ coord h k r.1 x i

theorem records_card_le (block : Finset I) (V : I → Finset (ℤ × ℤ))
    (q K : ℕ) (hK : ∀ i ∈ block, (V i).card ≤ K) :
    (records block V q).card ≤ 2 * block.card.choose q * K^q := by
  classical
  unfold records
  rw [Finset.card_sigma]
  calc
    _ ≤ ∑ _b : Bool, block.card.choose q * K^q := by
      apply Finset.sum_le_sum
      intro b _
      rw [Finset.card_sigma]
      calc
        _ ≤ ∑ _L ∈ block.powersetCard q, K^q := by
          apply Finset.sum_le_sum
          intro L hL
          obtain ⟨hsub,hcard⟩ := Finset.mem_powersetCard.mp hL
          rw [Fintype.card_piFinset, ← hcard]
          calc
            _ ≤ ∏ _i : L, K := by
              apply Finset.prod_le_prod (fun _ _ => Nat.zero_le _)
              intro i _
              exact Finset.card_image_le.trans (hK i (hsub i.property))
            _ = K^L.card := by simp
        _ = _ := by simp [nsmul_eq_mul]
    _ = _ := by simp [nsmul_eq_mul, Nat.mul_assoc]

theorem low_high_disjoint (U : Finset X) (block : Finset I)
    (h k : X → I → ℤ) (width : I → ℤ) (q : ℕ) (hq : 0 < q)
    (hw : ∀ i ∈ block, 1 ≤ width i) (V : I → Finset (ℤ × ℤ))
    (r : Record I) (hr : r ∈ records block V q) :
    Disjoint (low U h k r) (high U h k width r) := by
  classical
  have hL : r.2.1 ∈ block.powersetCard q := by
    exact (Finset.mem_sigma.mp (Finset.mem_sigma.mp hr).2).1
  obtain ⟨hsub,hcard⟩ := Finset.mem_powersetCard.mp hL
  have hLpos : 0 < r.2.1.card := by omega
  obtain ⟨i,hi⟩ := Finset.card_pos.mp hLpos
  apply Finset.disjoint_left.mpr
  intro x hx hy
  have lo := (Finset.mem_filter.mp hx).2 (⟨i,hi⟩ : r.2.1)
  have he := (Finset.mem_filter.mp hy).2 (⟨i,hi⟩ : r.2.1)
  have hw' := hw i (hsub hi)
  change 1 ≤ width (⟨i,hi⟩ : r.2.1) at hw'
  omega

private theorem ordered_record
    (U : Finset X) (block : Finset I) (h k : X → I → ℤ) (width : I → ℤ)
    (V : I → Finset (ℤ × ℤ)) (hV : ∀ x ∈ U, ∀ i ∈ block, (h x i,k x i) ∈ V i)
    (q : ℕ) (x y : X) (hx : x ∈ U) (hy : y ∈ U)
    (L : Finset I) (hL : L ⊆ block) (hcard : L.card = q) (b : Bool)
    (hgap : ∀ i ∈ L, coord h k b x i + width i ≤ coord h k b y i) :
    ∃ r ∈ records block V q, x ∈ low U h k r ∧ y ∈ high U h k width r := by
  classical
  let r : Record I := ⟨b, L, fun i => coord h k b x i⟩
  refine ⟨r, ?_, ?_, ?_⟩
  · apply Finset.mem_sigma.mpr
    refine ⟨Finset.mem_univ _, Finset.mem_sigma.mpr
      ⟨Finset.mem_powersetCard.mpr ⟨hL,hcard⟩, ?_⟩⟩
    apply Fintype.mem_piFinset.mpr
    intro i
    exact Finset.mem_image.mpr
      ⟨(h x i,k x i),hV x hx i (hL i.property), by simp [pr,coord,r]⟩
  · exact Finset.mem_filter.mpr ⟨hx,fun _ => rfl⟩
  · exact Finset.mem_filter.mpr ⟨hy,fun i => hgap i i.property⟩

def oriented (block : Finset I) (h k : X → I → ℤ) (width : I → ℤ)
    (x y : X) (o : Bool × Bool) : Finset I :=
  (exceptional block h k width x y).filter fun i =>
    if o.2 then coord h k o.1 x i + width i ≤ coord h k o.1 y i
    else coord h k o.1 y i + width i ≤ coord h k o.1 x i

omit [DecidableEq I] in
theorem ex_in_oriented (block : Finset I) (h k : X → I → ℤ) (width : I → ℤ)
    (x y : X) {i : I} (hi : i ∈ exceptional block h k width x y) :
    ∃ o : Bool × Bool, i ∈ oriented block h k width x y o := by
  have hex := (Finset.mem_filter.mp hi).2
  unfold slopeVal at hex
  by_cases a : h x i + width i ≤ h y i
  · exact ⟨(true,true), Finset.mem_filter.mpr ⟨hi,by simpa [coord] using a⟩⟩
  by_cases b : h y i + width i ≤ h x i
  · exact ⟨(true,false), Finset.mem_filter.mpr ⟨hi,by simpa [coord] using b⟩⟩
  by_cases c : k x i + width i ≤ k y i
  · exact ⟨(false,true), Finset.mem_filter.mpr ⟨hi,by simpa [coord] using c⟩⟩
  by_cases d : k y i + width i ≤ k x i
  · exact ⟨(false,false), Finset.mem_filter.mpr ⟨hi,by simpa [coord] using d⟩⟩
  exact (not_lt_of_ge ((abs_le).mpr ⟨by omega, by omega⟩) hex).elim

/-- The factor 4 is from the two coordinates and the two orientations;
it does not scale with the number of block positions. -/
theorem exists_oriented_large (block : Finset I) (h k : X → I → ℤ)
    (width : I → ℤ) (x y : X) (q : ℕ) (hq : 0 < q)
    (hfar : 4*q ≤ (exceptional block h k width x y).card) :
    ∃ o : Bool × Bool, q ≤ (oriented block h k width x y o).card := by
  classical
  by_contra! hn
  have hsub : exceptional block h k width x y ⊆
      (Finset.univ : Finset (Bool × Bool)).biUnion (oriented block h k width x y) := by
    intro i hi
    obtain ⟨o,ho⟩ := ex_in_oriented block h k width x y hi
    exact Finset.mem_biUnion.mpr ⟨o,Finset.mem_univ _,ho⟩
  have bad : 4*q ≤ 4*(q-1) := by
    calc
      4*q ≤ (exceptional block h k width x y).card := hfar
      _ ≤ _ := Finset.card_le_card hsub
      _ ≤ ∑ o : Bool × Bool, (oriented block h k width x y o).card := Finset.card_biUnion_le
      _ ≤ ∑ _o : Bool × Bool, (q-1) := Finset.sum_le_sum (fun o _ => by have := hn o; omega)
      _ = 4*(q-1) := by simp
  omega

theorem far_pair_has_record
    (U : Finset X) (block : Finset I) (h k : X → I → ℤ) (width : I → ℤ)
    (V : I → Finset (ℤ × ℤ)) (hV : ∀ x ∈ U, ∀ i ∈ block, (h x i,k x i) ∈ V i)
    (q qnear : ℕ) (hq : 0 < q) (hs : 4*q ≤ qnear+1)
    (x : X) (hx : x ∈ U) (y : X) (hy : y ∈ U)
    (hfar : y ∉ near U block h k width qnear x) :
    ∃ r ∈ records block V q,
      (x ∈ low U h k r ∧ y ∈ high U h k width r) ∨
      (y ∈ low U h k r ∧ x ∈ high U h k width r) := by
  classical
  have hbig : qnear < (exceptional block h k width x y).card := by
    apply lt_of_not_ge
    intro hsmall
    exact hfar (Finset.mem_filter.mpr ⟨hy,hsmall⟩)
  obtain ⟨o,hos⟩ := exists_oriented_large block h k width x y q hq (by omega)
  let A := oriented block h k width x y o
  have hp : 0 < (A.powersetCard q).card := by
    rw [Finset.card_powersetCard]
    exact Nat.choose_pos hos
  obtain ⟨L,hL⟩ := Finset.card_pos.mp hp
  obtain ⟨hLA,hcard⟩ := Finset.mem_powersetCard.mp hL
  have hLB : L ⊆ block := by
    intro i hi
    exact (Finset.mem_filter.mp (Finset.mem_filter.mp (hLA hi)).1).1
  cases ho : o.2
  · obtain ⟨r,hr,hyr,hxr⟩ := ordered_record U block h k width V hV q y x hy hx
      L hLB hcard o.1 (by
        intro i hi
        simpa [ho] using (Finset.mem_filter.mp (hLA hi)).2)
    exact ⟨r,hr,Or.inr ⟨hyr,hxr⟩⟩
  · obtain ⟨r,hr,hxr,hyr⟩ := ordered_record U block h k width V hV q x y hx hy
      L hLB hcard o.1 (by
        intro i hi
        simpa [ho] using (Finset.mem_filter.mp (hLA hi)).2)
    exact ⟨r,hr,Or.inl ⟨hxr,hyr⟩⟩

end Dot3AC.SlopesBlockRecords

#print axioms Dot3AC.SlopesBlockRecords.records_card_le
#print axioms Dot3AC.SlopesBlockRecords.low_high_disjoint
#print axioms Dot3AC.SlopesBlockRecords.ex_in_oriented
#print axioms Dot3AC.SlopesBlockRecords.exists_oriented_large
#print axioms Dot3AC.SlopesBlockRecords.far_pair_has_record
