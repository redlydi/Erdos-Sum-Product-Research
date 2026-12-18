import Mathlib.Analysis.Complex.Basic
import Mathlib.Analysis.SpecialFunctions.Pow.Real
import Mathlib.Tactic

/-! Spectral bias gives an actual event and a lower even moment. The same
probability law is kept for every subset; there is no conditional law here. -/

namespace AffineCollision.SlopesSpectralBias

open scoped BigOperators

theorem good_mass_of_bias {W : Type*} (Ω : Finset W) (v score : W → ℝ)
    (η M : ℝ) (hM : 0 < M) (hη : 0 ≤ η)
    (hv : ∀ w ∈ Ω, 0 ≤ v w) (hnorm : ∑ w ∈ Ω, v w = 1)
    (hcap : ∀ w ∈ Ω, score w ≤ M)
    (hbias : η * M ≤ ∑ w ∈ Ω, v w * score w) :
    η / 2 ≤ ∑ w ∈ Ω.filter (fun w => η * M / 2 ≤ score w), v w := by
  classical
  let G := Ω.filter (fun w => η * M / 2 ≤ score w)
  let B := Ω.filter (fun w => ¬ η * M / 2 ≤ score w)
  have heq : (∑ w ∈ G, v w * score w) + ∑ w ∈ B, v w * score w =
      ∑ w ∈ Ω, v w * score w := by
    exact Finset.sum_filter_add_sum_filter_not Ω (fun w => η * M / 2 ≤ score w) _
  have hB : ∑ w ∈ B, v w ≤ 1 := by
    have hBsub : B ⊆ Ω := Finset.filter_subset _ _
    rw [← hnorm]
    exact Finset.sum_le_sum_of_subset_of_nonneg hBsub (fun w hw _ => hv w hw)
  have hGood : (∑ w ∈ G, v w * score w) ≤ (∑ w ∈ G, v w) * M := by
    rw [Finset.sum_mul]
    exact Finset.sum_le_sum (fun w hw =>
      mul_le_mul_of_nonneg_left (hcap w (Finset.mem_filter.mp hw).1)
        (hv w (Finset.mem_filter.mp hw).1))
  have hBad : (∑ w ∈ B, v w * score w) ≤ η * M / 2 := by
    calc
      _ ≤ ∑ w ∈ B, v w * (η * M / 2) := by
        apply Finset.sum_le_sum
        intro w hw
        obtain ⟨hΩ, hscore⟩ := Finset.mem_filter.mp hw
        exact mul_le_mul_of_nonneg_left (lt_of_not_ge hscore).le (hv w hΩ)
      _ = (∑ w ∈ B, v w) * (η * M / 2) := by rw [Finset.sum_mul]
      _ ≤ _ := by
        simpa using mul_le_mul_of_nonneg_right hB (by positivity : 0 ≤ η * M / 2)
  apply le_of_mul_le_mul_right _ hM
  change (η / 2) * M ≤ (∑ w ∈ G, v w) * M
  linarith

theorem finite_moment_of_good_mass {W : Type*} (Ω G : Finset W)
    (u v score : W → ℝ) (p : ℕ) (R c t : ℝ)
    (hG : G ⊆ Ω) (hu : ∀ w ∈ Ω, 0 ≤ u w) (hs : ∀ w ∈ Ω, 0 ≤ score w)
    (hR : 0 < R) (ht : 0 ≤ t) (hdense : ∀ w ∈ Ω, v w ≤ R * u w)
    (hgood : ∀ w ∈ G, t ≤ score w) (hmass : c ≤ ∑ w ∈ G, v w) :
    (c / R) * t^p ≤ ∑ w ∈ Ω, u w * score w ^ p := by
  have hmass' : c / R ≤ ∑ w ∈ G, u w := by
    apply (div_le_iff₀ hR).mpr
    calc
      c ≤ ∑ w ∈ G, v w := hmass
      _ ≤ ∑ w ∈ G, R * u w := Finset.sum_le_sum (fun w hw => hdense w (hG hw))
      _ = _ := by rw [← Finset.mul_sum, mul_comm]
  calc
    _ ≤ (∑ w ∈ G, u w) * t^p := mul_le_mul_of_nonneg_right hmass' (pow_nonneg ht _)
    _ = ∑ w ∈ G, u w * t^p := by rw [Finset.sum_mul]
    _ ≤ ∑ w ∈ G, u w * score w^p := Finset.sum_le_sum (fun w hw =>
      mul_le_mul_of_nonneg_left (pow_le_pow_left₀ ht (hgood w hw) _) (hu w (hG hw)))
    _ ≤ _ := Finset.sum_le_sum_of_subset_of_nonneg hG (fun w hw _ =>
      mul_nonneg (hu w hw) (pow_nonneg (hs w hw) _))

end AffineCollision.SlopesSpectralBias

#print axioms AffineCollision.SlopesSpectralBias.good_mass_of_bias
#print axioms AffineCollision.SlopesSpectralBias.finite_moment_of_good_mass
