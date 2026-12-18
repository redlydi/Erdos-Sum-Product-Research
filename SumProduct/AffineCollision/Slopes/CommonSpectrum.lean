import SumProduct.AffineCollision.Slopes.OriginalLawBridge
import Mathlib.Analysis.Convex.Integral
import Mathlib.Analysis.Convex.Mul
import Mathlib.MeasureTheory.Integral.Bochner.ContinuousLinearMap
import Mathlib.Analysis.InnerProductSpace.l2Space
import Mathlib.Tactic

set_option linter.style.haveILetI false
noncomputable section
set_option linter.unusedSectionVars false
open scoped BigOperators ComplexConjugate InnerProductSpace ENNReal lp
open MeasureTheory
namespace SlopesSpectrumBridge
variable {G Ω : Type*} [AddCommGroup G] [DecidableEq G] [MeasurableSpace Ω]

/-- Character orthogonality data only. It contains no collision, secant, or moment inequality.
Ordinary Haar characters have exactly these identities. -/
structure PhaseFrame (G Ω : Type*) [AddCommGroup G] [DecidableEq G] [MeasurableSpace Ω] where
  haar : Measure Ω
  prob : IsProbabilityMeasure haar
  phase : G → Ω → ℂ
  meas : ∀ d, Measurable (phase d)
  unit : ∀ d w, ‖phase d w‖ = 1
  comp : ∀ x y d w, phase x w * conj (phase y w) * phase d w = phase (x-y+d) w
  zero : ∀ w, phase 0 w = 1
  orth : ∀ d, ∫ w, phase d w ∂haar = if d=0 then (1:ℂ) else 0
attribute [instance] PhaseFrame.prob

def poly (K : PhaseFrame G Ω) (s : Finset G) (f : G → ℝ) (w : Ω) : ℂ :=
  ∑ x ∈ s, (f x : ℂ)*K.phase x w

theorem poly_expand (K : PhaseFrame G Ω) (s : Finset G) (f : G → ℝ) (w : Ω) (d : G) :
    (‖poly K s f w‖^2 : ℝ) * K.phase d w =
      ∑ x ∈ s, ∑ y ∈ s, ((f x*f y : ℝ):ℂ)*K.phase (x-y+d) w := by
  calc
    _ = poly K s f w * conj (poly K s f w) * K.phase d w := by
      rw [Complex.mul_conj, Complex.normSq_eq_norm_sq]
    _ = _ := by
      simp only [poly, map_sum, map_mul, Complex.conj_ofReal, Finset.sum_mul, Finset.mul_sum,
        Complex.ofReal_mul]
      rw [Finset.sum_comm]
      apply Finset.sum_congr rfl; intro x hx
      apply Finset.sum_congr rfl; intro y hy
      rw [← K.comp]; ring

theorem phase_int (K : PhaseFrame G Ω) (d : G) : Integrable (K.phase d) K.haar := by
  apply (integrable_const (1 : ℝ)).mono' (K.meas d).aestronglyMeasurable
  exact Filter.Eventually.of_forall (fun w => (K.unit d w).le)

theorem weighted_phase (K : PhaseFrame G Ω) (s : Finset G) (f : G → ℝ) (d : G)
    (hs : ∀ x ∉ s, f x = 0) :
    ∫ w, (‖poly K s f w‖^2 : ℝ) * K.phase d w ∂K.haar =
      ((∑ x ∈ s, f x*f (x+d) : ℝ):ℂ) := by
  simp only [poly_expand, Complex.ofReal_sum]
  rw [integral_finsetSum]
  · apply Finset.sum_congr rfl; intro x hx
    rw [integral_finsetSum]
    · simp_rw [integral_const_mul, K.orth]
      push_cast
      have hh : ∀ y : G, (x-y+d=0) ↔ x+d=y := by
        intro y; rw [show x-y+d=x+d-y by abel, sub_eq_zero]
      simp_rw [hh, mul_ite, mul_one, mul_zero, Finset.sum_ite_eq]
      by_cases h : x+d ∈ s
      · simp [h]
      · simp [h, hs _ h]
    · intro y hy; exact (phase_int K _).const_mul _
  · intro x hx; exact integrable_finsetSum _ (fun y hy => (phase_int K _).const_mul _)

def density (K : PhaseFrame G Ω) (s : Finset G) (f : G → ℝ) (w : Ω) : NNReal :=
  ⟨‖poly K s f w‖^2,sq_nonneg _⟩

def law (K : PhaseFrame G Ω) (s : Finset G) (f : G → ℝ) : Measure Ω :=
  K.haar.withDensity (fun w => (density K s f w : ℝ≥0∞))

theorem poly_meas (K : PhaseFrame G Ω) (s : Finset G) (f : G → ℝ) :
    Measurable (poly K s f) := by
  apply Finset.measurable_sum; intro i hi; exact measurable_const.mul (K.meas i)

theorem density_meas (K : PhaseFrame G Ω) (s : Finset G) (f : G → ℝ) :
    Measurable (density K s f) := ((poly_meas K s f).norm.pow_const 2).subtype_mk

theorem poly_bound (K : PhaseFrame G Ω) (s : Finset G) (f : G → ℝ)
    (h2 : ∑ x ∈ s, (f x)^2 = 1) (w : Ω) : (density K s f w : ℝ) ≤ s.card := by
  have H := norm_sum_le s (fun x => (f x : ℂ)*K.phase x w)
  simp only [norm_mul, K.unit, mul_one, Complex.norm_real, Real.norm_eq_abs] at H
  have H2 := Finset.sum_mul_sq_le_sq_mul_sq s (fun _ => (1:ℝ)) (fun x => |f x|)
  simp only [one_mul, one_pow, Finset.sum_const, nsmul_eq_mul, mul_one, sq_abs, h2] at H2
  exact le_trans (pow_le_pow_left₀ (norm_nonneg _) H 2) H2

theorem covar (K : PhaseFrame G Ω) (s : Finset G) (f : G → ℝ) (d : G)
    (hs : ∀ x ∉ s, f x = 0) :
    ∫ w, (K.phase d w).re ∂law K s f = ∑ x ∈ s, f x*f (x+d) := by
  have hi : Integrable (fun w => ((‖poly K s f w‖^2 : ℝ):ℂ) * K.phase d w) K.haar := by
    simp_rw [poly_expand]
    exact integrable_finsetSum _ (fun x hx =>
      integrable_finsetSum _ (fun y hy => (phase_int K _).const_mul _))
  have H := congrArg Complex.re (weighted_phase K s f d hs)
  have Hr := integral_re (𝕜 := ℂ) hi
  change (∫ w, (((‖poly K s f w‖^2 : ℝ):ℂ)*K.phase d w).re ∂K.haar) = _ at Hr
  have HR := Hr.trans H
  rw [law, integral_withDensity_eq_integral_smul (density_meas _ _ _)]
  change (∫ w, ‖poly K s f w‖^2 * (K.phase d w).re ∂K.haar) = _
  simpa only [Complex.mul_re, Complex.ofReal_re, Complex.ofReal_im, zero_mul, sub_zero] using HR

theorem law_prob (K : PhaseFrame G Ω) (s : Finset G) (f : G → ℝ)
    (hs : ∀ x ∉ s, f x = 0) (h2 : ∑ x ∈ s, (f x)^2 = 1) :
    IsProbabilityMeasure (law K s f) := by
  have hd : Integrable (fun w => (density K s f w : ℝ)) K.haar := by
    apply (integrable_const (s.card : ℝ)).mono' ((density_meas _ _ _).subtype_val.aestronglyMeasurable)
    exact Filter.Eventually.of_forall (fun w => by
      change ‖(density K s f w : ℝ)‖ ≤ (s.card : ℝ)
      rw [Real.norm_of_nonneg (show 0 ≤ (density K s f w : ℝ) from (density K s f w).property)]
      exact poly_bound K s f h2 w)
  have he : ∫ w, (density K s f w : ℝ) ∂K.haar = 1 := by
    have H := weighted_phase K s f 0 hs
    simp only [K.zero, mul_one, add_zero, ← pow_two, h2, integral_complex_ofReal, Complex.ofReal_inj] at H
    exact H
  constructor
  rw [law, withDensity_apply _ MeasurableSet.univ, Measure.restrict_univ, lintegral_coe_eq_integral _ hd, he]
  exact ENNReal.ofReal_one

/-- The probability and density are the SAME for every subset and every auxiliary
power (in particular every even power used in Slopes). -/
theorem subset_moment {Idx : Type*} (K : PhaseFrame G Ω) (s : Finset G) (f : G → ℝ)
    (hs : ∀ x ∉ s, f x = 0) (h2 : ∑ x ∈ s, (f x)^2 = 1)
    (U : Finset Idx) (d : Idx → G) (c : ℝ) (hc : 0 ≤ c)
    (hh : ∀ i ∈ U, c ≤ ∑ x ∈ s, f x * f (x + d i)) (t : ℕ) :
    ((U.card : ℝ)*c)^t ≤ (s.card : ℝ) *
      ∫ w, ‖∑ i ∈ U, K.phase (d i) w‖^t ∂K.haar := by
  classical
  let σ := law K s f
  letI : IsProbabilityMeasure σ := law_prob K s f hs h2
  let A w := ∑ i ∈ U, K.phase (d i) w
  have hm : Measurable A := Finset.measurable_sum _ fun i _ => K.meas _
  have bound : ∀ w, ‖A w‖ ≤ (U.card : ℝ) := by
    intro w
    simpa [A, K.unit] using norm_sum_le U (fun i => K.phase (d i) w)
  have intNorm (μ : Measure Ω) [IsFiniteMeasure μ] (k : ℕ) :
      Integrable (fun w => ‖A w‖^k) μ := by
    apply (integrable_const ((U.card : ℝ)^k)).mono' (hm.norm.pow_const k).aestronglyMeasurable
    exact Filter.Eventually.of_forall (fun w => by
      simpa only [Real.norm_eq_abs, abs_of_nonneg (pow_nonneg (norm_nonneg _) _)] using
        pow_le_pow_left₀ (norm_nonneg _) (bound w) k)
  have intN : Integrable (fun w => ‖A w‖) σ := by simpa using intNorm σ 1
  have intR : ∀ i : Idx, Integrable (fun w => (K.phase (d i) w).re) σ := by
    intro i
    apply (integrable_const (1:ℝ)).mono' (Complex.measurable_re.comp (K.meas _)).aestronglyMeasurable
    exact Filter.Eventually.of_forall (fun w => by
      simpa [Real.norm_eq_abs, K.unit] using Complex.abs_re_le_norm (K.phase (d i) w))
  have hmean : (U.card : ℝ)*c ≤ ∫ w, ‖A w‖ ∂σ := by
    calc
      _ = ∑ _i ∈ U, c := by simp
      _ ≤ ∑ i ∈ U, ∫ w, (K.phase (d i) w).re ∂σ :=
        Finset.sum_le_sum (fun i hi => by rw [show σ = law K s f by rfl, covar _ _ _ _ hs]; exact hh i hi)
      _ = ∫ w, ∑ i ∈ U, (K.phase (d i) w).re ∂σ :=
        (integral_finsetSum _ (fun i _ => intR i)).symm
      _ ≤ _ := by
        apply integral_mono (integrable_finsetSum _ (fun i _ => intR i)) intN
        intro w; simpa [A, Complex.re_sum] using Complex.re_le_norm (A w)
  have HJ := (convexOn_pow (𝕜 := ℝ) t).map_integral_le
    (μ := σ) (f := fun w => ‖A w‖)
    (continuous_pow t).continuousOn isClosed_Ici
    (Filter.Eventually.of_forall (fun w => norm_nonneg (A w))) intN (intNorm σ t)
  have Hmain := (pow_le_pow_left₀ (mul_nonneg (by positivity) hc) hmean t).trans HJ
  change _ ≤ ∫ w, ‖A w‖^t ∂(K.haar.withDensity (fun w => (density K s f w : ℝ≥0∞))) at Hmain
  rw [integral_withDensity_eq_integral_smul (density_meas _ _ _)] at Hmain
  refine Hmain.trans ?_
  rw [← integral_const_mul]
  have dom : Integrable (fun w => (density K s f w : ℝ) * ‖A w‖^t) K.haar := by
    apply ((intNorm K.haar t).const_mul (s.card : ℝ)).mono'
      ((density_meas _ _ _).subtype_val.mul (hm.norm.pow_const t)).aestronglyMeasurable
    exact Filter.Eventually.of_forall (fun w => by
      change ‖(density K s f w : ℝ) * ‖A w‖^t‖ ≤ (s.card : ℝ) * ‖A w‖^t
      have hw : 0 ≤ ‖A w‖^t := pow_nonneg (norm_nonneg (A w)) t
      rw [Real.norm_of_nonneg (show 0 ≤ (density K s f w : ℝ) * ‖A w‖^t from
        mul_nonneg (density K s f w).property hw)]
      exact mul_le_mul_of_nonneg_right (poly_bound K s f h2 w) hw)
  exact integral_mono dom ((intNorm K.haar t).const_mul _)
    (fun w => mul_le_mul_of_nonneg_right (poly_bound K s f h2 w) (pow_nonneg (norm_nonneg _) t))

open SlopesOriginalLawBridge

theorem finite_covar (s : Finset G) (f : ℓ²(G,ℝ)) (d : G)
    (hs : ∀ x ∉ s, f x = 0) :
    (∑ x ∈ s, f x*f (x+d)) = ⟪f,trans (-d) f⟫_ℝ := by
  rw [lp.inner_eq_tsum, tsum_eq_sum (L := SummationFilter.unconditional G) (s := s) (fun x hx => by simp [hs _ hx])]
  apply Finset.sum_congr rfl; intro x hx
  simp [RCLike.inner_apply, mul_comm]

/-- End-to-end local bridge: the only analytic input is an orthogonal character
frame, independent of all addresses. The m-word mass is explicitly normalized over
the two named physical alphabets. The chosen power, density and genuine pair per
row are common to EVERY subsequent subset and every auxiliary integer exponent.
This theorem is not unrestricted Slopes or the subsequent arithmetic argument. -/
theorem actual_word_mass_to_all_subset_moments
    {R I : Type*} [Fintype R] [Fintype I] [Nonempty R] [Nonempty I]
    (K : PhaseFrame G Ω) (a : R → I → G) (m : ℕ) (hm : 0 < m) (p : ℝ) (hp : 0 < p)
    (hlarge : p^(2*m) ≤ ∑' z, (wordMass a m z)^2)
    (hq : 128 < (Fintype.card I : ℝ)*p^3) :
    ∃ j < m, ∃ f : ℓ²(G,ℝ), ∃ B : Finset R, ∃ pair : R → I×I,
      (Fintype.card R : ℝ)*(p/2) ≤ B.card ∧
      (∀ r ∈ B, (pair r).1 ≠ (pair r).2) ∧
      IsProbabilityMeasure (law K (endpoints a j) f) ∧
      (∀ w, (density K (endpoints a j) f w : ℝ) ≤
         ((Fintype.card R * Fintype.card I)^j : ℕ)) ∧
      (∀ r ∈ B, p^2/32 < ∫ w,
        (K.phase (a r (pair r).1-a r (pair r).2) w).re ∂law K (endpoints a j) f) ∧
      (∀ U ⊆ B, ∀ t : ℕ,
        ((U.card : ℝ)*(p^2/32))^t ≤ ((endpoints a j).card : ℝ) *
          ∫ w, ‖∑ r ∈ U, K.phase (a r (pair r).1-a r (pair r).2) w‖^t ∂K.haar) := by
  classical
  simp_rw [← mass_eq_ordered_words] at hlarge
  obtain ⟨j,hj,f,g,hf,hunit,hg,B,hB,hper⟩ :=
    physical_collision_to_common_secants a m hm p hp hlarge hq
  let S := endpoints a j
  have hoff : ∀ z ∉ S, f z = 0 := by
    intro z hz
    rw [hf]
    simp only [lp.coeFn_smul, Pi.smul_apply, smul_eq_mul, walk_eq_mass,
      mass_off_endpoints a j hz, mul_zero]
  have h2 : ∑ z ∈ S, (f z)^2 = 1 := by
    rw [← tsum_eq_sum (L := SummationFilter.unconditional G) (s := S) (f := fun z => (f z)^2) (fun z hz => by simp [hoff z hz]),
      ← normSq_ltwo f, hunit, one_pow]
  have hex : ∀ r : R, ∃ v : I × I, r ∈ B →
      v.1 ≠ v.2 ∧ p^2/32 < ⟪f,trans (a r v.2-a r v.1) f⟫_ℝ := by
    intro r
    by_cases h : r ∈ B
    · obtain ⟨i,k,hi,_,_,hh⟩ := hper r h
      exact ⟨(i,k),fun _ => ⟨hi,hh⟩⟩
    · exact ⟨Classical.choice inferInstance,fun H => False.elim (h H)⟩
  choose pair hpair using hex
  let d := fun r => a r (pair r).1-a r (pair r).2
  have hco : ∀ r ∈ B, p^2/32 < ∑ z ∈ S, f z * f (z+d r) := by
    intro r hr
    rw [finite_covar S f _ hoff]
    simpa [d, neg_sub] using (hpair r hr).2
  refine ⟨j,hj,f,B,pair,hB,fun r hr => (hpair r hr).1,law_prob K S f hoff h2,?_,?_,?_⟩
  · intro w
    exact (poly_bound K S f h2 w).trans (by exact_mod_cast endpoints_card a j)
  · intro r hr
    rw [covar _ _ _ _ hoff]; exact hco r hr
  · intro U hU t
    exact subset_moment K S f hoff h2 U d _ (by positivity) (fun r hr => (hco r (hU hr)).le) t

#print axioms weighted_phase
#print axioms law_prob
#print axioms subset_moment
#print axioms actual_word_mass_to_all_subset_moments
end SlopesSpectrumBridge

