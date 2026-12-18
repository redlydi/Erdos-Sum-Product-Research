import Mathlib.Tactic
import Mathlib.MeasureTheory.Integral.Bochner.Basic
import Mathlib.MeasureTheory.Group.Measure
import Mathlib.MeasureTheory.Group.MeasurableEquiv

/-! Indexed Fourier collision identity, including arbitrary signs and two
different marked-slot classes. The only separation input is that full dual
frequencies distinguish the zero native group element from a nonzero one.
Character orthogonality and the count are proved, not taken as axioms. -/

namespace SlopesIndexedOrthogonality
open MeasureTheory Finset

variable {G Ω : Type*} [AddCommGroup G] [DecidableEq G]
    [AddGroup Ω] [MeasurableSpace Ω] [MeasurableAdd Ω]
    (μ : Measure Ω) [IsProbabilityMeasure μ] [μ.IsAddRightInvariant]
    (χ : G → Ω → ℂ)

/-- Orthogonality on any normalized translation-invariant frequency law. -/
theorem orthogonal (h0 : ∀ w, χ 0 w = 1)
    (ht : ∀ g w t, χ g (w+t)=χ g w * χ g t)
    (separate : ∀ g ≠ 0, ∃ t, χ g t ≠ 1) (g : G) :
    (∫ w, χ g w ∂μ) = if g=0 then 1 else 0 := by
  by_cases hg : g=0
  · subst g
    simp [h0]
  · rw [if_neg hg]
    obtain ⟨t,hn⟩ := separate g hg
    have emb : MeasurableEmbedding (fun w : Ω => w+t) :=
      (MeasurableEquiv.addRight t).measurableEmbedding
    have h : (∫ w, χ g w ∂μ)*χ g t = ∫ w, χ g w ∂μ := by
      calc
        _ = ∫ w, χ g w * χ g t ∂μ := (integral_mul_const _ _).symm
        _ = ∫ w, χ g (w+t) ∂μ := by simp_rw [ht]
        _ = _ := by rw [← emb.integral_map,map_add_right_eq_self]
    exact (mul_right_eq_self₀.mp h).resolve_left hn

omit [DecidableEq G] [AddGroup Ω] [MeasurableSpace Ω] [MeasurableAdd Ω] in
theorem character_sum {ι : Type*} (I : Finset ι) (f : ι → G) (ω : Ω)
    (h0 : χ 0 ω = 1) (ha : ∀ x y, χ (x+y) ω=χ x ω*χ y ω) :
    χ (∑ i ∈ I,f i) ω = ∏ i ∈ I,χ (f i) ω := by
  classical
  induction I using Finset.induction_on with
  | empty => simp [h0]
  | insert i s hi ih => simp [hi,ha,ih]

/-- Every slot supplies its ORIGINAL finite set of addresses and signed
native frequency. Distinct slots may have different signs, different cell
restrictions, or repeat the same list. Equal numeric labels retain their
distinct multiplicity because the sums are over the actual addresses. -/
theorem integral_product_count {ι X : Type*} [DecidableEq ι] [Fintype ι]
    (S : ι → Finset X) (v : ι → X → G)
    (h0 : ∀ w, χ 0 w=1) (ha : ∀ x y w, χ (x+y) w=χ x w * χ y w)
    (ht : ∀ g w t, χ g (w+t)=χ g w*χ g t)
    (sep : ∀ g ≠ 0, ∃ t, χ g t≠1) (hint : ∀ g, Integrable (χ g) μ) :
    (∫ w, ∏ i, (∑ x ∈ S i, χ (v i x) w) ∂μ) =
      (((Fintype.piFinset S).filter (fun word => ∑ i, v i (word i) = 0)).card : ℂ) := by
  classical
  have P (w : Ω) : (∏ i, ∑ x ∈ S i, χ (v i x) w) =
      ∑ z ∈ Fintype.piFinset S, χ (∑ i, v i (z i)) w := by
    rw [prod_univ_sum]
    apply sum_congr rfl
    intro z _
    exact (character_sum χ _ _ _ (h0 w) (fun x y => ha x y w)).symm
  simp_rw [P]
  rw [integral_finset_sum _ (fun z _ => hint _)]
  simp_rw [orthogonal μ χ h0 ht sep]
  exact sum_boole _ _

/-- The raw number of marked collisions is bounded by the positive
mixed absolute moment, for any signed slot restriction whatsoever. -/
theorem count_le_norm_product {ι X : Type*} [DecidableEq ι] [Fintype ι]
    (S : ι → Finset X) (v : ι → X → G)
    (h0 : ∀ w, χ 0 w=1) (ha : ∀ x y w, χ (x+y) w=χ x w * χ y w)
    (ht : ∀ g w t, χ g (w+t)=χ g w*χ g t)
    (sep : ∀ g ≠ 0, ∃ t, χ g t≠1) (hint : ∀ g, Integrable (χ g) μ) :
    (((Fintype.piFinset S).filter (fun word => ∑ i, v i (word i) = 0)).card : ℝ) ≤
      ∫ w, ∏ i, ‖(∑ x ∈ S i, χ (v i x) w)‖ ∂μ := by
  have h := norm_integral_le_integral_norm (μ := μ)
    (f := fun w => ∏ i, (∑ x ∈ S i, χ (v i x) w))
  rw [integral_product_count μ χ S v h0 ha ht sep hint] at h
  simpa only [Complex.norm_natCast, norm_prod] using h

#print axioms orthogonal
#print axioms integral_product_count
#print axioms count_le_norm_product
end SlopesIndexedOrthogonality
