import SumProduct.AffineCollision.Slopes.NativeSpectrum
import SumProduct.AffineCollision.Slopes.PhysicalNames
import SumProduct.AffineCollision.Slopes.FiniteSpectrumWeights
import SumProduct.AffineCollision.Slopes.ProbeCorrelation
import SumProduct.AffineCollision.Slopes.ProbeSelfCorrelation
import SumProduct.AffineCollision.Slopes.PhysicalCutoffs

/-! One original failed uniform physical moment supplies the actual
bounded probe, secants and all three popularity palettes consumed by
the native table. None of the three palettes reselects the rows. -/

namespace AffineCollision.NativeSlopes

open Finset MeasureTheory SlopesSpectrumBridge SlopesOriginalLawBridge
open scoped BigOperators Classical InnerProductSpace
open Erdos52 Erdos52.Congruence
open AffineCollision.FiniteProbe AffineCollision.SlopesPhysicalNames

noncomputable section

private theorem return_count_eq_inter (U : Finset ℚ) (f : ℚ → ℚ)
    (hf : Function.Injective f) :
    (U.filter (fun x => f x ∈ U)).card = (U ∩ U.image f).card := by
  have he : (U.filter (fun x => f x ∈ U)).image f = U ∩ U.image f := by
    ext x
    rw [Finset.mem_image, Finset.mem_inter, Finset.mem_image]
    constructor
    · rintro ⟨a, ha, rfl⟩
      exact ⟨(Finset.mem_filter.mp ha).2, a, (Finset.mem_filter.mp ha).1, rfl⟩
    · rintro ⟨hx, a, ha, rfl⟩
      exact ⟨a, Finset.mem_filter.mpr ⟨ha,hx⟩, rfl⟩
  rw [← he, Finset.card_image_of_injective _ hf]

theorem physicalSpectrumData_of_uniform_collision_failure {n m : ℕ} (hm : 0 < m)
    (hN : 0 < n) (X : SlopesLayout n) (L : ℕ) (cut : SlopesNumericCutoffs n)
    (hbad : threshold n m ≤ collision (uniformSlopeLaw hN) (slopesWord (m := m) X)) :
    ∃ (M : ℕ) (hM : NeZero M), letI := hM; Nonempty (ActualSpectrumData n (20*(m+1)) L M) := by
  let p := slopesP n
  let J := 20*(m+1)
  have he : p^(2*m) ≤ collision (uniformSlopeLaw hN) (slopesWord (m := m) X) := by
    rw [← threshold_eq_slopesP_power]
    exact hbad
  obtain ⟨M,hM,z,j,f,g,R,pair,hj,hR,hpair,hf,hg,_,_,hcor,hself,htest,_,hσ,hden,hbias,_,htag⟩ :=
    actual_cyclic_spectral_secants hN X m L hm p cut.p_pos he cut.physical_secants
  let _ : NeZero M := hM
  have ht (xs ys : List (Addr n (n^2))) (hx : xs.length ≤ j+1) (hy : ys.length ≤ j+1) :=
    htest xs ys (hx.trans (Nat.succ_le_iff.mpr hj)) (hy.trans (Nat.succ_le_iff.mpr hj))
  obtain ⟨Z,hZn,hZp,hZs,hZret⟩ := real_slopes_multiplier_palette hN X z hj p cut.p_pos.le
    ht R pair f g hf hg (fun r hr => (hcor r hr).1)
  obtain ⟨U,T,hUn,hTn,hUT,hUs,hadd⟩ := SecantAdditiveNoise.physical_secant_palettes
    hN X j cut.additive_rate
  let E := R.image X.slope
  let Δ := fun a => planar X pair (row hN X a)
  let tag := fun a => z (row hN X a,(pair (row hN X a)).1) -
      z (row hN X a,(pair (row hN X a)).2)
  let S := endpoints (fun r i => z (r,i)) j
  let σ := cyclicSpectrumWeight M S f
  have hEc : E.card = R.card := Finset.card_image_of_injective _ X.slope_injective
  have hn2 := cut.size_two
  have hn1 : (1:ℝ) ≤ n := by exact_mod_cast (show 1 ≤ n by omega)
  have hUs' : U.card ≤ n^J := hUs.trans (Nat.pow_le_pow_right (by omega) (by dsimp [J]; omega))
  have hbound (w : ZMod M) : (density (cyclicFrame M) S f w : ℝ) ≤ (n:ℝ)^J := by
    refine (hden w).trans ?_
    have h := slopesSpectral_size_le (by omega : 1 ≤ n) hj
    exact_mod_cast h
  have hrate : (n:ℝ)^(-tableEta) ≤ p^6 := by
    rw [slopesP_six]
    exact Real.rpow_le_rpow_of_exponent_le hn1 (by norm_num [tableEta,slopesTheta])
  refine ⟨M,hM,⟨{
    E := E, Z := Z, T := T, U := U, Δ := Δ, tag := tag, weight := σ
    Z_nonempty := hZn, Z_positive := hZp
    Z_size := hZs.trans (slopesPalette_size_le cut.size_two m)
    T_nonempty := hTn, U_nonempty := hUn
    T_size := hUT ▸ hUs', U_size := hUs'
    size_lower := ?_, size_upper := ?_, popular := ?_, fits := ?_, adds := ?_
    nonnegative := cyclicSpectrumWeight_nonneg M S f
    probability := cyclicSpectrumWeight_total M S f hσ
    density := cyclicSpectrumWeight_density_bound M S f _ hbound
    bias := ?_, tag_exact := ?_ }⟩⟩
  · rw [hEc]
    exact (Real.rpow_le_rpow_of_exponent_le hn1 (by norm_num [slopesRho])).trans
      (cut.row_population.trans hR)
  · rw [hEc]
    simpa using Finset.card_le_univ R
  · intro a ha
    obtain ⟨r, hr, rfl⟩ := Finset.mem_image.mp ha
    refine ⟨X.slope_pos r, ?_⟩
    have H := (hZret r hr).1
    have hc (u : ℚ) : u * X.slope r = X.slope r * u := mul_comm _ _
    simp only [hc] at H
    rw [return_count_eq_inter Z (fun u => X.slope r * u)
      (fun x y h => mul_left_cancel₀ (ne_of_gt (X.slope_pos r)) h)] at H
    exact (mul_le_mul_of_nonneg_right cut.multiplicative_rate (by positivity)).trans H
  · intro a ha
    exact (planar_fit hN X R pair hpair ha).2.2
  · intro a ha
    obtain ⟨r, hr, rfl⟩ := Finset.mem_image.mp ha
    have HP := physical_selfCorr_of_cyclic_selected hN X z j p r
      (pair r).1 (pair r).2 f ht hf (hself r hr)
    obtain ⟨hUx,hTy⟩ := hadd r (pair r).1 (pair r).2 HP.le
    change addOverlap T n tableEta ((Δ (X.slope r)).1) ∧
      addOverlap U n tableEta ((Δ (X.slope r)).2)
    simp only [Δ,row_slope,planar,addOverlap]
    constructor
    · rw [← return_count_eq_inter T (fun x => x + (X.y (r,(pair r).1)-X.y (r,(pair r).2)))
        (fun _ _ h => add_right_cancel h)]
      exact (mul_le_mul_of_nonneg_right hrate (by positivity)).trans hTy
    · rw [← return_count_eq_inter U (fun x => x + (X.x (r,(pair r).1)-X.x (r,(pair r).2)))
        (fun _ _ h => add_right_cancel h)]
      exact (mul_le_mul_of_nonneg_right hrate (by positivity)).trans hUx
  · intro a ha
    obtain ⟨r, hr, rfl⟩ := Finset.mem_image.mp ha
    have H := hbias r hr
    rw [finite_cyclicSpectrum_phase_mean] at H
    have hb' : (n:ℝ)^(-3/300000:ℝ) ≤ p^2/32 := by
      rw [show (-3/300000:ℝ) = -(3*slopesRho) by norm_num [slopesRho]]
      exact cut.spectral_bias
    simpa [tag,row_slope,σ,S] using hb'.trans H.le
  · intro xs ys hxs hys _ _
    exact reindexed_exact hN X z pair L htag xs ys hxs hys

end
end AffineCollision.NativeSlopes

#print axioms AffineCollision.NativeSlopes.physicalSpectrumData_of_uniform_collision_failure
