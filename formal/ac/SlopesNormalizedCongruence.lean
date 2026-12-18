import SlopesBlockQuotients
import Mathlib.Tactic.Ring
import Mathlib.Tactic.FieldSimp

/-! Arithmetic identities at one actual good prime: a genuine opposite-coordinate
balance becomes the signed normalized-slope congruence. This does not assume
Qiu's upper count or a collection of good primes. -/

namespace Dot3AC.SlopesNormalizedCongruence

open Finset
open SlopesBlockQuotients
open scoped BigOperators

theorem unit_multiple_of_deep (p : ℕ) (hp : p.Prime) (b : ℤ)
    (z z₀ g : ℚ) (hz₀ : z₀ ≠ 0) (hg : g ≠ 0) (hunit : padicValRat p g = 0)
    (hz : z-z₀ ∈ deep p hp (padicValRat p z₀+b)) :
    g*(z/z₀)-g ∈ deep p hp b := by
  letI : Fact p.Prime := ⟨hp⟩
  have he : g*(z/z₀)-g = g*((z-z₀)/z₀) := by
    rw [sub_div,div_self hz₀]
    ring
  rw [mem_deep] at hz ⊢
  rw [he]
  rcases hz with hzero | hdeep
  · exact Or.inl (by simp [hzero])
  by_cases hn : z-z₀ = 0
  · exact Or.inl (by simp [hn])
  right
  rw [padicValRat.mul hg (div_ne_zero hn hz₀), padicValRat.div hn hz₀, hunit]
  omega

def signed (s : Bool) (x : ℚ) : ℚ := if s then x else -x

theorem signed_sum_mem_deep {ι : Type*} (p : ℕ) (hp : p.Prime) (b : ℤ)
    (S : Finset ι) (sign : ι → Bool) (g v : ι → ℚ)
    (hclose : ∀ i ∈ S, v i - g i ∈ deep p hp b)
    (hbalance : ∑ i ∈ S, signed (sign i) (v i) = 0) :
    (∑ i ∈ S, signed (sign i) (g i)) ∈ deep p hp b := by
  have hsum : (∑ i ∈ S, (signed (sign i) (g i) - signed (sign i) (v i))) ∈ deep p hp b := by
    apply (QuotientAddGroup.eq_zero_iff _).mp
    change QuotientAddGroup.mk' (deep p hp b) (∑ i ∈ S, (signed (sign i) (g i) - signed (sign i) (v i))) = 0
    rw [map_sum]
    apply Finset.sum_eq_zero
    intro i hi
    apply (QuotientAddGroup.eq_zero_iff _).mpr
    cases hs : sign i
    · simpa [signed, hs, sub_eq_add_neg, add_comm] using hclose i hi
    · have hneg := (deep p hp b).neg_mem (hclose i hi)
      simpa [signed, hs, neg_sub] using hneg
  rwa [Finset.sum_sub_distrib,hbalance,sub_zero] at hsum

theorem k_reading_opposite_h_congruence {ι : Type*}
    (p : ℕ) (hp : p.Prime) (b : ℤ) (S : Finset ι) (sign : ι → Bool)
    (r h k : ι → ℚ) (e k₀ : ℚ) (he : e ≠ 0) (hk₀ : k₀ ≠ 0)
    (hr : ∀ i ∈ S, r i ≠ 0)
    (hline : ∀ i ∈ S, h i = r i * k i)
    (hval : ∀ i ∈ S, padicValRat p (r i) = padicValRat p e)
    (hdeep : ∀ i ∈ S, k i-k₀ ∈ deep p hp (padicValRat p k₀+b))
    (hbalance : ∑ i ∈ S, signed (sign i) (h i) = 0) :
    (∀ i ∈ S, padicValRat p (r i/e) = 0) ∧
      (∑ i ∈ S, signed (sign i) (r i/e)) ∈ deep p hp b := by
  letI : Fact p.Prime := ⟨hp⟩
  have hu (i : ι) (hi : i ∈ S) : padicValRat p (r i/e) = 0 := by
    rw [padicValRat.div (hr i hi) he, hval i hi, sub_self]
  refine ⟨hu, signed_sum_mem_deep p hp b S sign (fun i => r i/e)
    (fun i => h i/(e*k₀)) ?_ ?_⟩
  · intro i hi
    have hid : h i/(e*k₀) = (r i/e)*(k i/k₀) := by
      rw [hline i hi]
      ring
    change h i/(e*k₀) - r i/e ∈ deep p hp b
    rw [hid]
    exact unit_multiple_of_deep p hp b (k i) k₀ (r i/e) hk₀
      (div_ne_zero (hr i hi) he) (hu i hi) (hdeep i hi)
  · have hs (i : ι) : signed (sign i) (h i/(e*k₀)) =
        signed (sign i) (h i)/(e*k₀) := by
      cases sign i <;> simp [signed, neg_div]
    simp_rw [hs]
    simp only [div_eq_mul_inv]
    rw [← Finset.sum_mul, hbalance, zero_mul]

theorem h_reading_opposite_k_congruence {ι : Type*}
    (p : ℕ) (hp : p.Prime) (b : ℤ) (S : Finset ι) (sign : ι → Bool)
    (r h k : ι → ℚ) (e h₀ : ℚ) (he : e ≠ 0) (hh₀ : h₀ ≠ 0)
    (hr : ∀ i ∈ S, r i ≠ 0)
    (hline : ∀ i ∈ S, h i = r i * k i)
    (hval : ∀ i ∈ S, padicValRat p (r i) = padicValRat p e)
    (hdeep : ∀ i ∈ S, h i-h₀ ∈ deep p hp (padicValRat p h₀+b))
    (hbalance : ∑ i ∈ S, signed (sign i) (k i) = 0) :
    (∀ i ∈ S, padicValRat p (e/(r i)) = 0) ∧
      (∑ i ∈ S, signed (sign i) (e/(r i))) ∈ deep p hp b := by
  letI : Fact p.Prime := ⟨hp⟩
  have hu (i : ι) (hi : i ∈ S) : padicValRat p (e/(r i)) = 0 := by
    rw [padicValRat.div he (hr i hi), hval i hi, sub_self]
  refine ⟨hu, signed_sum_mem_deep p hp b S sign (fun i => e/(r i))
    (fun i => k i/(h₀/e)) ?_ ?_⟩
  · intro i hi
    have hid : k i/(h₀/e) = (e/(r i))*(h i/h₀) := by
      rw [hline i hi]
      field_simp [he, hh₀, hr i hi]
      ring
    change k i/(h₀/e) - e/(r i) ∈ deep p hp b
    rw [hid]
    exact unit_multiple_of_deep p hp b (h i) h₀ (e/(r i)) hh₀
      (div_ne_zero he (hr i hi)) (hu i hi) (hdeep i hi)
  · have hs (i : ι) : signed (sign i) (k i/(h₀/e)) =
        signed (sign i) (k i)/(h₀/e) := by
      cases sign i <;> simp [signed, neg_div]
    simp_rw [hs]
    simp only [div_eq_mul_inv]
    rw [← Finset.sum_mul, hbalance, zero_mul]

end Dot3AC.SlopesNormalizedCongruence

#print axioms Dot3AC.SlopesNormalizedCongruence.unit_multiple_of_deep
#print axioms Dot3AC.SlopesNormalizedCongruence.signed_sum_mem_deep
#print axioms Dot3AC.SlopesNormalizedCongruence.k_reading_opposite_h_congruence
#print axioms Dot3AC.SlopesNormalizedCongruence.h_reading_opposite_k_congruence
