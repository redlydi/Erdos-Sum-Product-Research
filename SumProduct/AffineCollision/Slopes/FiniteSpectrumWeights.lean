
import SumProduct.AffineCollision.Slopes.FiniteSpectrum
import Mathlib.MeasureTheory.Measure.Count
set_option linter.style.haveILetI false

/-! Exact finite coefficients of the single physical cyclic spectrum.
No second probability or choice of frequencies is made. -/

noncomputable section
namespace AffineCollision
open MeasureTheory SlopesSpectrumBridge
open scoped BigOperators ENNReal

local instance zmodCoefficientMeasurableSpace (M : ℕ) : MeasurableSpace (ZMod M) := ⊤

local instance zmodCoefficientMeasurableSingleton (M : ℕ) :
    MeasurableSingletonClass (ZMod M) where
  measurableSet_singleton _ := by trivial

variable (M : ℕ) [NeZero M]

def cyclicHaarWeight (_ : ZMod M) : ℝ := (M : ℝ)⁻¹

def cyclicSpectrumWeight (S : Finset (ZMod M)) (f : ZMod M → ℝ)
    (w : ZMod M) : ℝ :=
  (density (cyclicFrame M) S f w : ℝ) / (M : ℝ)

omit [NeZero M] in
theorem cyclicHaarWeight_nonneg (w : ZMod M) : 0 ≤ cyclicHaarWeight M w := by
  unfold cyclicHaarWeight
  positivity

theorem cyclicSpectrumWeight_nonneg (S : Finset (ZMod M)) (f : ZMod M → ℝ)
    (w : ZMod M) : 0 ≤ cyclicSpectrumWeight M S f w := by
  unfold cyclicSpectrumWeight
  positivity

theorem integral_cyclicHaar_eq_finite_sum (g : ZMod M → ℝ) :
    (∫ w, g w ∂cyclicHaar M) = ∑ w, cyclicHaarWeight M w * g w := by
  simp only [cyclicHaar,integral_smul_measure,integral_count,ENNReal.toReal_inv,
    ENNReal.toReal_natCast,smul_eq_mul,Finset.mul_sum,cyclicHaarWeight]

theorem integral_cyclicSpectrum_eq_finite_sum (S : Finset (ZMod M))
    (f g : ZMod M → ℝ) :
    (∫ w, g w ∂law (cyclicFrame M) S f) =
      ∑ w, cyclicSpectrumWeight M S f w * g w := by
  rw [law, integral_withDensity_eq_integral_smul (density_meas _ _ _)]
  change (∫ w, (density (cyclicFrame M) S f w : ℝ) * g w ∂cyclicHaar M) = _
  rw [integral_cyclicHaar_eq_finite_sum]
  apply Finset.sum_congr rfl
  intro w _
  unfold cyclicHaarWeight cyclicSpectrumWeight
  ring

theorem cyclicHaarWeight_total : (∑ w, cyclicHaarWeight M w) = 1 := by
  haveI : IsProbabilityMeasure (cyclicHaar M) := (cyclicFrame M).prob
  simpa only [integral_const,Measure.real,measure_univ,ENNReal.toReal_one,one_smul,mul_one] using
    (integral_cyclicHaar_eq_finite_sum M (fun _ => 1)).symm

theorem cyclicSpectrumWeight_total (S : Finset (ZMod M)) (f : ZMod M → ℝ)
    (h : IsProbabilityMeasure (law (cyclicFrame M) S f)) :
    (∑ w, cyclicSpectrumWeight M S f w) = 1 := by
  letI := h
  simpa only [integral_const,Measure.real,measure_univ,ENNReal.toReal_one,one_smul,mul_one] using
    (integral_cyclicSpectrum_eq_finite_sum M S f (fun _ => 1)).symm

theorem cyclicSpectrumWeight_exact_density (S : Finset (ZMod M)) (f : ZMod M → ℝ)
    (w : ZMod M) :
    cyclicSpectrumWeight M S f w =
      (density (cyclicFrame M) S f w : ℝ) * cyclicHaarWeight M w := by
  rfl

theorem cyclicSpectrumWeight_density_bound (S : Finset (ZMod M)) (f : ZMod M → ℝ)
    (K : ℝ) (h : ∀ w, (density (cyclicFrame M) S f w : ℝ) ≤ K) (w : ZMod M) :
    cyclicSpectrumWeight M S f w ≤ K * cyclicHaarWeight M w := by
  rw [cyclicSpectrumWeight_exact_density]
  exact mul_le_mul_of_nonneg_right (h w) (cyclicHaarWeight_nonneg M w)

/-- The data needed by the finite Jensen/orthogonality interface. -/
theorem finite_coefficients_of_cyclicSpectrum (S : Finset (ZMod M)) (f : ZMod M → ℝ)
    (K : ℝ) (hp : IsProbabilityMeasure (law (cyclicFrame M) S f))
    (hK : ∀ w, (density (cyclicFrame M) S f w : ℝ) ≤ K) :
    (∀ w, 0 ≤ cyclicHaarWeight M w) ∧ (∑ w, cyclicHaarWeight M w) = 1 ∧
    (∀ w, 0 ≤ cyclicSpectrumWeight M S f w) ∧ (∑ w, cyclicSpectrumWeight M S f w) = 1 ∧
    (∀ w, cyclicSpectrumWeight M S f w ≤ K*cyclicHaarWeight M w) ∧
    (∀ g : ZMod M → ℝ, (∫ w, g w ∂cyclicHaar M) =
      ∑ w, cyclicHaarWeight M w * g w) ∧
    (∀ g : ZMod M → ℝ, (∫ w, g w ∂law (cyclicFrame M) S f) =
      ∑ w, cyclicSpectrumWeight M S f w * g w) :=
  ⟨cyclicHaarWeight_nonneg M,cyclicHaarWeight_total M,
    cyclicSpectrumWeight_nonneg M S f,cyclicSpectrumWeight_total M S f hp,
    cyclicSpectrumWeight_density_bound M S f K hK,integral_cyclicHaar_eq_finite_sum M,
    integral_cyclicSpectrum_eq_finite_sum M S f⟩


theorem cyclicHaarWeight_phase (a : ZMod M) :
    (∑ w, (cyclicHaarWeight M w : ℂ) * FiniteProbe.phase a w) =
      if a=0 then (1:ℂ) else 0 := by
  simpa only [cyclicHaarWeight,Complex.ofReal_inv,Complex.ofReal_natCast,Finset.mul_sum] using
    FiniteProbe.phase_orthogonal a

theorem finite_cyclicSpectrum_phase_mean (S : Finset (ZMod M)) (f : ZMod M → ℝ)
    (a : ZMod M) :
    (∫ w, (FiniteProbe.phase a w).re ∂law (cyclicFrame M) S f) =
      ∑ w, cyclicSpectrumWeight M S f w * (FiniteProbe.phase a w).re :=
  integral_cyclicSpectrum_eq_finite_sum M S f _

#print axioms cyclicHaarWeight_phase

#print axioms integral_cyclicSpectrum_eq_finite_sum
#print axioms cyclicSpectrumWeight_total
#print axioms finite_coefficients_of_cyclicSpectrum
end AffineCollision

