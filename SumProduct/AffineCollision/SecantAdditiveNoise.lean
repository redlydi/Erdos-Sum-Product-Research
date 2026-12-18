import SumProduct.AffineCollision.UniformNoise
import SumProduct.AffineCollision.MultiplicityCounts
import SumProduct.AffineCollision.CollisionGroup
import SumProduct.AffineCollision.LawTransport
import Mathlib.Analysis.SpecialFunctions.Pow.Asymptotics

set_option linter.style.haveILetI false

/-! Common additive palettes for genuine secants. This records the square of
the **same** normalized convolution vector used for the spectral law. In the
uniform physical case all projective marginals have one exact integer
denominator, with no rounding and no new spectral or collision law. -/

namespace AffineCollision.SecantAdditiveNoise

open scoped BigOperators
open ConvolutionRatio UniformNoise Filter

variable {α G : Type*} [Fintype α] [AddCommGroup G] [DecidableEq G]

/-- Correlation of the original normalized convolution vector with its
actual translate by an arbitrary group displacement. -/
noncomputable def selfCorr (μ : Law α) (L : α → G) (j : ℕ) (d : G) : ℝ :=
  ∑ z ∈ supp L j, f μ L j (z-d) * f μ L j z

theorem selfCorr_nonneg (μ : Law α) (L : α → G) (j : ℕ) (d : G) :
    0 ≤ selfCorr μ L j d :=
  Finset.sum_nonneg fun _ _ => mul_nonneg (f_nonneg _ _ _ _) (f_nonneg _ _ _ _)

/-- Both orientations of the covariance are computed on the same support. -/
theorem selfCorr_eq_sum_plus (μ : Law α) (L : α → G) (j : ℕ) (d : G) :
    selfCorr μ L j d = ∑ z ∈ supp L j, f μ L j z * f μ L j (z+d) := by
  let S := supp L j
  let T := S.image (fun z : G => z-d)
  let k := fun z : G => f μ L j z * f μ L j (z+d)
  have he : ∑ z ∈ T, k z = selfCorr μ L j d := by
    unfold T
    rw [Finset.sum_image (fun _ _ _ _ h => sub_left_inj.mp h)]
    simp [k, S, selfCorr]
  have hT : ∑ z ∈ T, k z = ∑ z ∈ T ∪ S, k z := by
    apply Finset.sum_subset Finset.subset_union_left
    intro z _ hnot
    have hz : z+d ∉ S := by
      intro h
      exact hnot (Finset.mem_image.mpr ⟨z+d, h, add_sub_cancel_right z d⟩)
    simp [k, f_zero_of_not_mem μ L j hz]
  have hS : ∑ z ∈ S, k z = ∑ z ∈ T ∪ S, k z := by
    apply Finset.sum_subset Finset.subset_union_right
    intro z _ hnot
    simp [k, f_zero_of_not_mem μ L j hnot]
  exact he.symm.trans (hT.trans hS.symm)

/-- Hellinger squared overlap bound with constant 1/2 for the one common
probability law `f²`. A second vector or a mixing cost is not needed. -/
theorem self_square_overlap (μ : Law α) (L : α → G) (j : ℕ) (d : G) :
    (selfCorr μ L j d)^2 / 2 ≤
      ∑ z ∈ supp L j, min ((f μ L j (z-d))^2) ((f μ L j z)^2) := by
  let S := supp L j
  let A (z : G) := (f μ L j (z-d))^2
  let B (z : G) := (f μ L j z)^2
  have hc : (selfCorr μ L j d)^2 ≤
      (∑ z ∈ S, min (A z) (B z)) * ∑ z ∈ S, max (A z) (B z) := by
    apply Finset.sum_sq_le_sum_mul_sum_of_sq_le_mul
    · exact fun _ _ => le_min (sq_nonneg _) (sq_nonneg _)
    · exact fun _ _ => (sq_nonneg _).trans (le_max_left _ _)
    · intro z _
      rw [min_mul_max, mul_pow]
  have hmax : ∑ z ∈ S, max (A z) (B z) ≤ 2 := by
    calc
      _ ≤ ∑ z ∈ S, (A z+B z) := Finset.sum_le_sum fun z _ =>
        max_le (le_add_of_nonneg_right (sq_nonneg _)) (le_add_of_nonneg_left (sq_nonneg _))
      _ = (∑ z ∈ S, A z) + ∑ z ∈ S, B z := Finset.sum_add_distrib
      _ ≤ 2 := by
        have ha := f_shift_square_sum_le_one μ L j S d
        have hb := f_square_sum_le_one μ L j S
        dsimp only [A, B]
        linarith
  have hnn : 0 ≤ ∑ z ∈ S, min (A z) (B z) :=
    Finset.sum_nonneg fun _ _ => le_min (sq_nonneg _) (sq_nonneg _)
  have hh := hc.trans (mul_le_mul_of_nonneg_left hmax hnn)
  change _ ≤ ∑ z ∈ S, min (A z) (B z)
  linarith

theorem projected_self_overlap (μ : Law α) (L : α → G) (j : ℕ)
    (π : G →+ ℚ) (d : G) :
    (selfCorr μ L j d)^2 / 2 ≤
      ∑ y ∈ (supp L j).image π,
        min (project (supp L j) π (fun z => (f μ L j z)^2) (y-π d))
          (project (supp L j) π (fun z => (f μ L j z)^2) y) := by
  apply (self_square_overlap μ L j d).trans
  exact project_overlap (supp L j) (supp L j) Finset.Subset.rfl π
    (fun z => (f μ L j z)^2) (fun _ => sq_nonneg _)
    (fun _ h => by simp [f_zero_of_not_mem μ L j h]) d

/-- Aggregate integer occurrence counts before encoding any coordinate. -/
def squareProjectCount (L : α → G) (j : ℕ) (π : G → ℚ) (y : ℚ) : ℕ :=
  ∑ z ∈ (supp L j).filter (fun z => π z = y), (fiberCount L j z)^2

theorem squareProjectCount_total (L : α → G) (j : ℕ) (π : G → ℚ) :
    ∑ y ∈ (supp L j).image π, squareProjectCount L j π y = countEnergy L j := by
  unfold squareProjectCount countEnergy
  exact Finset.sum_fiberwise_of_maps_to (fun _ hz => Finset.mem_image_of_mem π hz) _

theorem squareProjectCount_zero (L : α → G) (j : ℕ) (π : G → ℚ) {y : ℚ}
    (hy : y ∉ (supp L j).image π) : squareProjectCount L j π y = 0 := by
  unfold squareProjectCount
  apply Finset.sum_eq_zero
  intro z hz
  obtain ⟨hz, hzy⟩ := Finset.mem_filter.mp hz
  exact (hy (Finset.mem_image.mpr ⟨z,hz,hzy⟩)).elim

variable [Nonempty α]

theorem projected_square_count_exact (L : α → G) (j : ℕ) (π : G → ℚ) (y : ℚ) :
    project (supp L j) π (fun z => (f (Law.uniform α) L j z)^2) y =
      (squareProjectCount L j π y : ℝ) / (countEnergy L j : ℝ) := by
  simp only [project, squareProjectCount, square_f_uniform, Nat.cast_sum, Nat.cast_pow,
    Finset.sum_div]

theorem integer_self_overlap (L : α → G) (j : ℕ) (π : G →+ ℚ) (d : G) :
    ((selfCorr (Law.uniform α) L j d)^2 / 2) * (countEnergy L j : ℝ) ≤
      ((∑ y ∈ (supp L j).image π,
        min (squareProjectCount L j π (y-π d)) (squareProjectCount L j π y) : ℕ) : ℝ) := by
  have hD : 0 < (countEnergy L j : ℝ) := by exact_mod_cast countEnergy_pos L j
  have h := projected_self_overlap (Law.uniform α) L j π d
  simp_rw [projected_square_count_exact] at h
  have hmin (x y : ℕ) :
      min ((x : ℝ)/countEnergy L j) ((y : ℝ)/countEnergy L j) =
        ((min x y : ℕ) : ℝ)/countEnergy L j := by
    rcases le_total x y with hxy | hyx
    · have hxyR : (x : ℝ) ≤ y := by exact_mod_cast hxy
      rw [min_eq_left hxy, min_eq_left (div_le_div_of_nonneg_right hxyR hD.le)]
    · have hyxR : (y : ℝ) ≤ x := by exact_mod_cast hyx
      rw [min_eq_right hyx, min_eq_right (div_le_div_of_nonneg_right hyxR hD.le)]
  simp_rw [hmin] at h
  rw [← Finset.sum_div, ← Nat.cast_sum] at h
  exact (le_div_iff₀ hD).mp h

/-- Return counts of actual translates of an unweighted rational board. -/
def returns (W : Finset ℚ) (d : ℚ) : ℕ :=
  (W.filter fun w => w+d ∈ W).card

omit [Fintype α] [Nonempty α] [AddCommGroup G] [DecidableEq G] in
theorem returns_neg_le (W : Finset ℚ) (d : ℚ) : returns W (-d) ≤ returns W d := by
  unfold returns
  apply Finset.card_le_card_of_injOn (fun z : ℚ => z + -d)
  · intro z hz
    obtain ⟨hz, hm⟩ := Finset.mem_filter.mp hz
    exact Finset.mem_filter.mpr ⟨hm, by simpa [add_assoc] using hz⟩
  · intro x _ y _ he
    exact add_right_cancel he

/-- One board for all actual displacements in one rational coordinate. The
board is chosen before the displacement, even if it is picked adaptively. -/
theorem exists_coordinate_palette (L : α → G) (j : ℕ) (π : G →+ ℚ) :
    ∃ W : Finset ℚ, W.card = countEnergy L j ∧ W.Nonempty ∧
      ∀ d : G, ((selfCorr (Law.uniform α) L j d)^2/2) * (W.card : ℝ) ≤
        (returns W (π d) : ℝ) := by
  let U := (supp L j).image π
  let c := squareProjectCount L j π
  obtain ⟨D, _, hcard, hret⟩ := MultiplicityCounts.exists_add_count_noise U c
    (fun _ h => squareProjectCount_zero L j π h)
  let W := MultiplicityCounts.countEncode U c (fun p => p.1 + (p.2 : ℚ)*D)
  have hE : W.card = countEnergy L j :=
    hcard.trans (squareProjectCount_total L j π)
  refine ⟨W, hE, Finset.card_pos.mp (by rw [hE]; exact countEnergy_pos L j), ?_⟩
  intro d
  have hc : (∑ y ∈ U, min (c y) (c (y + -π d))) ≤ returns W (-π d) := hret (-π d)
  have hcr : ((∑ y ∈ U, min (c y) (c (y + -π d)) : ℕ) : ℝ) ≤
      (returns W (-π d) : ℝ) := by exact_mod_cast hc
  have hh := integer_self_overlap L j π d
  change _ ≤ ((∑ y ∈ U, min (c (y-π d)) (c y) : ℕ) : ℝ) at hh
  rw [hE]
  calc
    _ ≤ ((∑ y ∈ U, min (c y) (c (y + -π d)) : ℕ) : ℝ) := by
      simpa only [sub_eq_add_neg, min_comm] using hh
    _ ≤ (returns W (-π d) : ℝ) := hcr
    _ ≤ _ := by exact_mod_cast returns_neg_le W (π d)

/-- Both coordinate palettes share the normalization and underlying f, but
there is no demand that the two one-dimensional boards coincide. -/
theorem exists_two_palettes (L : α → G) (j : ℕ) (π₁ π₂ : G →+ ℚ) :
    ∃ U V : Finset ℚ, U.card = countEnergy L j ∧ V.card = countEnergy L j ∧
      U.Nonempty ∧ V.Nonempty ∧
      ∀ d : G, ((selfCorr (Law.uniform α) L j d)^2/2) * (U.card : ℝ) ≤
          (returns U (π₁ d) : ℝ) ∧
        ((selfCorr (Law.uniform α) L j d)^2/2) * (V.card : ℝ) ≤
          (returns V (π₂ d) : ℝ) := by
  obtain ⟨U, hU, hUne, hUr⟩ := exists_coordinate_palette L j π₁
  obtain ⟨V, hV, hVne, hVr⟩ := exists_coordinate_palette L j π₂
  exact ⟨U,V,hU,hV,hUne,hVne,fun d => ⟨hUr d,hVr d⟩⟩

/-- Exact conversion of the actual common-spectrum bias threshold to both
arithmetic popularity costs, without assuming p depends on the secant. -/
theorem sixth_power_le_square_cost {p c : ℝ} (hsmall : p^2 ≤ 1/2048)
    (hc : p^2/32 ≤ c) : p^6 ≤ c^2/2 := by
  have hn : 0 ≤ p^2/32 := by positivity
  calc
    p^6 = p^4*p^2 := by ring
    _ ≤ p^4*(1/2048) := mul_le_mul_of_nonneg_left hsmall (by positivity)
    _ = (p^2/32)^2/2 := by ring
    _ ≤ c^2/2 := div_le_div_of_nonneg_right ((sq_le_sq₀ hn (hn.trans hc)).mpr hc) (by norm_num)

/-- A positive base scale growing with N gives the exact threshold needed
to absorb the constant 2048 in the sixth-power popularity. -/
theorem eventually_square_small {ρ : ℝ} (hρ : 0 < ρ) :
    ∀ᶠ N : ℕ in Filter.atTop, ((N : ℝ)^(-ρ))^2 ≤ 1/2048 := by
  have ht := (tendsto_rpow_atTop hρ).comp
    (tendsto_natCast_atTop_atTop : Tendsto (fun n : ℕ => (n:ℝ)) atTop atTop)
  filter_upwards [ht.eventually_gt_atTop 2048] with N hN
  change 2048 < (N:ℝ)^ρ at hN
  have hN0 : (0:ℝ) ≤ N := Nat.cast_nonneg _
  have hpN : 0 < (N:ℝ)^ρ := (by norm_num : (0:ℝ)<2048).trans hN
  have hInv : ((N:ℝ)^ρ)⁻¹ ≤ 1/2048 := by
    simpa [one_div] using (inv_le_inv₀ hpN (by norm_num : (0:ℝ)<2048)).2 hN.le
  rw [Real.rpow_neg hN0]
  have hnn : 0 ≤ ((N:ℝ)^ρ)⁻¹ := inv_nonneg.mpr (Real.rpow_nonneg hN0 _)
  have hsq := (sq_le_sq₀ hnn (by norm_num : (0:ℝ)≤1/2048)).mpr hInv
  exact hsq.trans (by norm_num)

#print axioms selfCorr_eq_sum_plus
#print axioms self_square_overlap
#print axioms integer_self_overlap
#print axioms exists_two_palettes
#print axioms sixth_power_le_square_cost
#print axioms eventually_square_small

end AffineCollision.SecantAdditiveNoise
