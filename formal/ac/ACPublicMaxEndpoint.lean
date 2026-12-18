import ACJoin
import ACNativeShiftsEndpoint
import ACToInteger

/-! The exact original common-moment interface and the direct max bound.
Neither a pair of separately unbounded sets of good moments nor a missing
uniform Slopes result is treated as an AC theorem. -/
namespace Dot3AC

open PhysicalShifts.Monomialization

/-- At each requested cutoff, retain one and the same original moment
for both layout laws. No independently chosen moment is identified
with another. -/
theorem affineCollision_of_common_uniform_moments
    (h : ∀ B : ℕ, 1 ≤ B → ∀ m₀ : ℕ, ∃ m : ℕ, 1 ≤ m ∧ m₀ ≤ m ∧
      SlopesUniformEventually m ∧ ShiftsUniformEventually B m) :
    AffineCollision := by
  intro B hB m₀
  obtain ⟨m,hm,hm₀,hs,hx⟩ := h B hB m₀
  exact ⟨m,hm,hm₀,fixedMomentAC_of_uniform hs hx⟩

/-- The arithmetic premise is the one-block native statement, not either
standalone intersection/fixed-difference estimate. Only the original
unbounded sequence of uniform Slopes moments is needed. -/
theorem affineCollision_of_unbounded_slopes_and_native
    (slopes : ∀ m₀ : ℕ, ∃ m : ℕ, 1 ≤ m ∧ m₀ ≤ m ∧ SlopesUniformEventually m)
    (native : ∀ B m : ℕ, 1 ≤ B → 1 ≤ m →
      NativeOneBlock (B+2) (8*(B+2)*m+2) (1/100000) 1) :
    AffineCollision := by
  apply affineCollision_of_common_uniform_moments
  intro B hB m₀
  obtain ⟨m,hm,hm₀,hs⟩ := slopes m₀
  exact ⟨m,hm,hm₀,hs,physical_threshold_of_native B m hm (native B m hB hm)⟩

namespace PublicMax

open Dot3ES

private theorem natToInt_inj : Function.Injective (fun a : ℕ => (a : ℤ)) :=
  fun _ _ h => Int.ofNat.inj h

/-- Coercion to signed integers preserves the *actual* finite sumset. -/
theorem sumset_card_nat_to_int (A : Finset ℕ) :
    (sumset (A.image (fun a : ℕ => (a:ℤ)))).card = (sumset A).card := by
  have he : sumset (A.image (fun a : ℕ => (a:ℤ))) = (sumset A).image (fun a : ℕ => (a:ℤ)) :=
    image_pairset (· + ·) (· + ·) (fun a : ℕ => (a:ℤ)) (fun a : ℕ => (a:ℤ)) A
      (by intro a b; norm_cast)
  rw [he,Finset.card_image_of_injective _ natToInt_inj]

/-- Coercion to signed integers preserves the *actual* finite product set. -/
theorem prodset_card_nat_to_int (A : Finset ℕ) :
    (prodset (A.image (fun a : ℕ => (a:ℤ)))).card = (prodset A).card := by
  have he : prodset (A.image (fun a : ℕ => (a:ℤ))) = (prodset A).image (fun a : ℕ => (a:ℤ)) :=
    image_pairset (· * ·) (· * ·) (fun a : ℕ => (a:ℤ)) (fun a : ℕ => (a:ℤ)) A
      (by intro a b; norm_cast)
  rw [he,Finset.card_image_of_injective _ natToInt_inj]

/-- Exact direct max target for arbitrary nonempty finite natural sets;
in particular covers positive-integer sets, with the same constant. -/
theorem natMax_of_integerTarget (h : IntegerTarget) :
    ∀ ε : ℝ, 0 < ε → ∃ c : ℝ, 0 < c ∧ ∀ A : Finset ℕ, A.Nonempty →
      c * (A.card : ℝ) ^ (2 - ε) ≤
        max ((sumset A).card : ℝ) ((prodset A).card : ℝ) := by
  intro ε hε
  obtain ⟨c,hc,H⟩ := h ε hε
  refine ⟨c,hc,?_⟩
  intro A hA
  let I := A.image (fun a : ℕ => (a : ℤ))
  have hi : I.Nonempty := hA.image _
  have hcard : I.card = A.card := Finset.card_image_of_injective _ natToInt_inj
  have hsum : (sumset I).card = (sumset A).card := sumset_card_nat_to_int A
  have hprod : (prodset I).card = (prodset A).card := prodset_card_nat_to_int A
  simpa only [hcard,hsum,hprod] using H I hi

/-- Direct positive-integer max statement, conditional only on the exact
original AC premise. The fixed moment and finite cutoff are not supplied
as extra assumptions. -/
theorem positiveIntegerMax_of_affineCollision (hAC : AffineCollision) :
    ∀ ε : ℝ, 0 < ε → ∃ c : ℝ, 0 < c ∧ ∀ A : Finset ℕ, A.Nonempty →
      (∀ a ∈ A, 0 < a) →
      c * (A.card : ℝ) ^ (2 - ε) ≤
        max ((sumset A).card : ℝ) ((prodset A).card : ℝ) := by
  intro ε hε
  obtain ⟨c,hc,H⟩ := natMax_of_integerTarget (integerTarget_of_affineCollision hAC) ε hε
  exact ⟨c,hc,fun A hA _ => H A hA⟩

/-- The same positive-integer statement using the signed carrier. -/
theorem positiveSignedMax_of_affineCollision (hAC : AffineCollision) :
    ∀ ε : ℝ, 0 < ε → ∃ c : ℝ, 0 < c ∧ ∀ A : Finset ℤ, A.Nonempty →
      (∀ a ∈ A, 0 < a) →
      c * (A.card : ℝ) ^ (2 - ε) ≤
        max ((sumset A).card : ℝ) ((prodset A).card : ℝ) := by
  intro ε hε
  obtain ⟨c,hc,H⟩ := integerTarget_of_affineCollision hAC ε hε
  exact ⟨c,hc,fun A hA _ => H A hA⟩

end PublicMax
end Dot3AC

#print axioms Dot3AC.affineCollision_of_common_uniform_moments
#print axioms Dot3AC.affineCollision_of_unbounded_slopes_and_native
#print axioms Dot3AC.PublicMax.sumset_card_nat_to_int
#print axioms Dot3AC.PublicMax.prodset_card_nat_to_int
#print axioms Dot3AC.PublicMax.positiveIntegerMax_of_affineCollision
#print axioms Dot3AC.PublicMax.positiveSignedMax_of_affineCollision

