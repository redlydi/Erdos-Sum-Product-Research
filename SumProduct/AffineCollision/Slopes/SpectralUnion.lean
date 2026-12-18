import Mathlib.Analysis.SpecialFunctions.Pow.Real
import Mathlib.Tactic

/-! The finite endgame for the Slopes frequency argument. A fixed catalogue
is counted once, and the density bound is paid only once, after the union
bound. The energy inputs are moments for the genuine triangular cell lists. -/

namespace AffineCollision.SlopesSpectralUnion

open scoped BigOperators

theorem finite_weighted_union {W L : Type*} (Ω : Finset W) (G : Finset W)
    (Q : Finset L) (u v : W → ℝ) (score : L → W → ℝ)
    (R T E : ℝ) (hG : G ⊆ Ω) (hu : ∀ w ∈ Ω, 0 ≤ u w)
    (hscore : ∀ l ∈ Q, ∀ w ∈ Ω, 0 ≤ score l w)
    (hR : 0 ≤ R) (hT : 0 < T)
    (hdensity : ∀ w ∈ Ω, v w ≤ R * u w)
    (hcover : ∀ w ∈ G, ∃ l ∈ Q, T ≤ score l w)
    (henergy : ∀ l ∈ Q, ∑ w ∈ Ω, u w * score l w ≤ E) :
    (∑ w ∈ G, v w) ≤ R * ((Q.card : ℝ) * (E / T)) := by
  classical
  have pointwise (w : W) (hw : w ∈ G) :
      u w ≤ ∑ l ∈ Q, (u w * score l w) / T := by
    obtain ⟨l, hl, hle⟩ := hcover w hw
    have hu' := hu w (hG hw)
    have hfirst : u w ≤ (u w * score l w) / T := by
      apply (le_div_iff₀ hT).mpr
      exact mul_le_mul_of_nonneg_left hle hu'
    have hnon (k : L) (hk : k ∈ Q) : 0 ≤ (u w * score k w) / T :=
      div_nonneg (mul_nonneg hu' (hscore k hk w (hG hw))) hT.le
    exact hfirst.trans (Finset.single_le_sum hnon hl)
  have hmass : (∑ w ∈ G, u w) ≤ (Q.card : ℝ) * (E / T) := by
    calc
      (∑ w ∈ G, u w) ≤ ∑ w ∈ G, ∑ l ∈ Q, (u w * score l w) / T :=
        Finset.sum_le_sum pointwise
      _ = ∑ l ∈ Q, ∑ w ∈ G, (u w * score l w) / T := Finset.sum_comm
      _ ≤ ∑ l ∈ Q, E / T := by
        apply Finset.sum_le_sum
        intro l hl
        rw [← Finset.sum_div]
        apply div_le_div_of_nonneg_right _ hT.le
        exact (Finset.sum_le_sum_of_subset_of_nonneg hG (fun w hw _ =>
          mul_nonneg (hu w hw) (hscore l hl w hw))).trans (henergy l hl)
      _ = (Q.card : ℝ) * (E / T) := by simp
  calc
    (∑ w ∈ G, v w) ≤ ∑ w ∈ G, R * u w :=
      Finset.sum_le_sum (fun w hw => hdensity w (hG hw))
    _ = R * ∑ w ∈ G, u w := by rw [Finset.mul_sum]
    _ ≤ R * ((Q.card : ℝ) * (E / T)) := mul_le_mul_of_nonneg_left hmass hR

/-- Literal exponent calibration from the block-key proof:
catalogue exponent .012, count exponent .52+.1 and score exponent 1.002. -/
theorem calibrated_frequency_contradiction {W L : Type*} (Ω G : Finset W)
    (Q : Finset L) (u v : W → ℝ) (score : L → W → ℝ) (N J D : ℝ)
    (hN : 1 < N) (hJ : 0 ≤ J) (hD : 10 * (J + 1) < D)
    (hG : G ⊆ Ω) (hu : ∀ w ∈ Ω, 0 ≤ u w)
    (hscore : ∀ l ∈ Q, ∀ w ∈ Ω, 0 ≤ score l w)
    (hdensity : ∀ w ∈ Ω, v w ≤ N ^ J * u w)
    (hcover : ∀ w ∈ G, ∃ l ∈ Q, N ^ ((1002 / 1000 : ℝ) * D) ≤ score l w)
    (henergy : ∀ l ∈ Q, ∑ w ∈ Ω, u w * score l w ≤ N ^ ((62 / 100 : ℝ) * D))
    (hQ : (Q.card : ℝ) ≤ N ^ ((12 / 1000 : ℝ) * D))
    (hmass : N ^ (-4 / 300000 : ℝ) ≤ ∑ w ∈ G, v w) : False := by
  have hN0 : 0 < N := zero_lt_one.trans hN
  have hn x : 0 < N ^ (x : ℝ) := Real.rpow_pos_of_pos hN0 _
  have bound := finite_weighted_union Ω G Q u v score
    (N ^ J) (N ^ ((1002 / 1000 : ℝ) * D)) (N ^ ((62 / 100 : ℝ) * D))
    hG hu hscore (hn _).le (hn _) hdensity hcover henergy
  have hupper : (∑ w ∈ G, v w) ≤ N ^ (J - (370 / 1000 : ℝ) * D) := by
    refine bound.trans ?_
    calc
      _ ≤ N ^ J * (N ^ ((12 / 1000 : ℝ) * D) *
          (N ^ ((62 / 100 : ℝ) * D) / N ^ ((1002 / 1000 : ℝ) * D))) :=
        mul_le_mul_of_nonneg_left
          (mul_le_mul_of_nonneg_right hQ (div_nonneg (hn _).le (hn _).le))
          (hn _).le
      _ = _ := by
        rw [← Real.rpow_sub hN0, ← Real.rpow_add hN0, ← Real.rpow_add hN0]
        congr 1
        ring
  have hexp : J - (370 / 1000 : ℝ) * D < (-4 / 300000 : ℝ) := by linarith
  exact (not_le_of_gt (Real.rpow_lt_rpow_of_exponent_lt hN hexp)) (hmass.trans hupper)

end AffineCollision.SlopesSpectralUnion

#print axioms AffineCollision.SlopesSpectralUnion.finite_weighted_union
#print axioms AffineCollision.SlopesSpectralUnion.calibrated_frequency_contradiction
