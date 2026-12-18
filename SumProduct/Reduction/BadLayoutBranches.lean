import SumProduct.Reduction.LayoutACBridge
import SumProduct.Reduction.RationalWalkConstraints
import Mathlib.Tactic.Ring

/-! The two literal "many bad labels" branches of the physical walk. -/
namespace AffineCollision.LayoutBad
open AffineCollision AffineCollision.Residual AffineCollision.LayoutIndexed

/-- An injective choice of n original names from a finite population of size ≥n. -/
noncomputable def chooseNames (C : Finset ℚ) (n : ℕ) (h : n ≤ C.card) :
    Fin n ↪ ↥C :=
  (Fin.castLEEmb h).trans (Fintype.equivFinOfCardEq (Fintype.card_coe C)).symm.toEmbedding

def slopePoint (p : ℚ×ℚ) : ℚ×ℚ := (p.1,-p.2)

private theorem slopePoint_inj : Function.Injective slopePoint := by
  rintro ⟨x₁,h₁⟩ ⟨x₂,h₂⟩ e
  have he := Prod.mk.inj e
  exact Prod.ext he.1 (neg_inj.mp he.2)

/-- A bad multiplier supplies points (v,-h), all from the actual reachable
prefix and actual shift set, on the line with intercept -z. -/
theorem slopes_from_bad (H R : Finset ℚ) (rs : List ℚ) (N : ℕ)
    (hN : N ≤ R.card)
    (hR : ∀ r ∈ R, 0 < r ∧ ∃ z, 4*N^3 < (physicalPairs H r rs z).card) :
    ∃ X : SlopesLayout N, (∀ i, X.slope i ∈ R) ∧
      ∀ a, X.x a ∈ residuals H rs ∧ -X.y a ∈ H := by
  classical
  let e := chooseNames R N hN
  let r (i : Fin N) := (e i).val
  have hr (i : Fin N) : r i ∈ R := (e i).property
  have hrpos (i) := (hR (r i) (hr i)).1
  have hRI : Function.Injective r := fun _ _ he => e.injective (Subtype.ext he)
  choose z hz using fun i => (hR (r i) (hr i)).2
  let src (i : Fin N) := (physicalPairs H (r i) rs (z i)).image slopePoint
  have hlarge (i) : 4*N^3 < (src i).card := by
    change 4*N^3 < ((physicalPairs H (r i) rs (z i)).image slopePoint).card
    rw [Finset.card_image_of_injective _ slopePoint_inj]
    exact hz i
  have hline (i) (p : ℚ×ℚ) (hp : p ∈ src i) :
      p.2 = r i * p.1 + (-(z i)) := by
    obtain ⟨a,ha,rfl⟩ := Finset.mem_image.mp hp
    have hex := (Finset.mem_filter.mp ha).2
    change -a.2 = r i * a.1 + -(z i)
    rw [← hex]
    ring
  obtain ⟨X,hX,_,hsrc⟩ := slopes_layout r (fun i => -(z i)) src hrpos hRI hline hlarge
  refine ⟨X, by simpa [hX] using hr, ?_⟩
  intro b
  obtain ⟨a,ha,he⟩ := Finset.mem_image.mp (hsrc b)
  have hxy := Prod.mk.inj he
  obtain ⟨hx,hh⟩ := Finset.mem_product.mp (Finset.mem_filter.mp ha).1
  constructor
  · rw [← hxy.1]
    exact hx
  · rw [← hxy.2]
    simpa [slopePoint] using hh

private def shiftPair (h y : ℚ) : ℚ×ℚ := (y-h,y)

private theorem shiftPair_inj (h : ℚ) : Function.Injective (shiftPair h) :=
  fun _ _ he => congrArg Prod.snd he

def shiftsSources (D : Finset ℚ) (h : ℚ) : Finset (ℚ×ℚ) :=
  (D ∩ (D.image (fun x => x+h))).image (shiftPair h)

private theorem shiftSource_mem (D : Finset ℚ) (h : ℚ) (p : ℚ×ℚ)
    (hp : p ∈ shiftsSources D h) : p.1 ∈ D ∧ p.2 ∈ D ∧ p.2 = p.1+h := by
  obtain ⟨y,hy,rfl⟩ := Finset.mem_image.mp hp
  obtain ⟨hyD,hy'⟩ := Finset.mem_inter.mp hy
  obtain ⟨x,hx,rfl⟩ := Finset.mem_image.mp hy'
  refine ⟨?_,hyD,?_⟩
  · change x+h-h ∈ D
    simpa using hx
  · change x+h = x+h-h+h
    ring

/-- Genuine large D∩(D+h) yields the original exact Shifts layout. All
physical endpoints lie in D and retain the common assigned gauges. -/
theorem shifts_from_bad (D R : Finset ℚ) (N b : ℕ) (hN : N ≤ R.card)
    (hD : ∀ y ∈ D, 0 < y)
    (hR : ∀ h ∈ R, h ≠ 0 ∧ 8*b*N^3 < (D ∩ (D.image (fun x => x+h))).card)
    (hb : 1 ≤ b) (gauge : Fin b → ℚ) (hgauge : ∀ j, 0 < gauge j) (assign : ℚ → Fin b) :
    ∃ X : ShiftsLayout N b, (∀ i, X.shift i ∈ R) ∧ X.gauge = gauge ∧
      ∀ a, X.x a ∈ D ∧ X.y a ∈ D ∧ X.leftGauge a = assign (X.x a) ∧
        X.rightGauge a = assign (X.y a) := by
  classical
  let e := chooseNames R N hN
  let h (i : Fin N) := (e i).val
  have hr (i : Fin N) : h i ∈ R := (e i).property
  have hne (i) := (hR (h i) (hr i)).1
  have hInj : Function.Injective h := fun _ _ he => e.injective (Subtype.ext he)
  let src := fun i : Fin N => shiftsSources D (h i)
  have hlarge (i : Fin N) : 8*b*N^3 < (src i).card := by
    change 8*b*N^3 < ((D ∩ (D.image (fun x => x+h i))).image _).card
    rw [Finset.card_image_of_injective _ (shiftPair_inj (h i))]
    exact (hR (h i) (hr i)).2
  have hline (i) (a) (ha : a ∈ src i) := (shiftSource_mem D (h i) a ha).2.2
  have hpos (i) (a) (ha : a ∈ src i) : 0 < a.1 ∧ 0 < a.2 := by
    obtain ⟨h₁,h₂,_⟩ := shiftSource_mem D (h i) a ha
    exact ⟨hD a.1 h₁,hD a.2 h₂⟩
  obtain ⟨X,hX,hg,hsrc⟩ := shifts_layout h src hne hInj hline hpos hlarge hb gauge hgauge assign
  refine ⟨X,by simpa [hX] using hr,hg,?_⟩
  intro a
  obtain ⟨hm,hLeft,hRight⟩ := hsrc a
  obtain ⟨hx,hy,_⟩ := shiftSource_mem D (h a.1) (X.x a,X.y a) hm
  exact ⟨hx,hy,hLeft,hRight⟩

#print axioms slopes_from_bad
#print axioms shifts_from_bad
end AffineCollision.LayoutBad

