import SumProduct.AffineCollision.FiniteProbe
import SumProduct.AffineCollision.Slopes.SpectralBias
import Mathlib.Analysis.SpecialFunctions.Pow.Real
import Mathlib.Tactic.Ring

/-! Obtain the large-frequency set from the bias of the *same* original
spectral probability on every retained physical secant. -/

namespace AffineCollision.SlopesPhysicalBias

open scoped BigOperators
open AffineCollision.FiniteProbe AffineCollision.SlopesSpectralBias

variable {M : ℕ} [NeZero M] {X : Type*}

noncomputable def signal (U : Finset X) (v : X → ZMod M) (w : ZMod M) : ℝ :=
  ‖∑ x ∈ U, phase (v x) w‖

theorem signal_le_card (U : Finset X) (v : X → ZMod M) (w : ZMod M) :
    signal U v w ≤ U.card := by
  calc
    _ ≤ ∑ x ∈ U, ‖phase (v x) w‖ := norm_sum_le _ _
    _ = _ := by simp [phase_norm]

theorem signal_expectation (U : Finset X) (v : X → ZMod M) (σ : ZMod M → ℝ)
    (η : ℝ) (hσ : ∀ w, 0 ≤ σ w)
    (hb : ∀ x ∈ U, η ≤ ∑ w : ZMod M, σ w * (phase (v x) w).re) :
    η * (U.card : ℝ) ≤ ∑ w : ZMod M, σ w * signal U v w := by
  calc
    _ = ∑ _x ∈ U, η := by simp [mul_comm]
    _ ≤ ∑ x ∈ U, ∑ w : ZMod M, σ w * (phase (v x) w).re := Finset.sum_le_sum hb
    _ = ∑ w : ZMod M, σ w * (∑ x ∈ U, phase (v x) w).re := by
      simp only [Complex.re_sum, Finset.mul_sum]
      exact Finset.sum_comm
    _ ≤ _ := Finset.sum_le_sum (fun w _ =>
      mul_le_mul_of_nonneg_left (Complex.re_le_norm _) (hσ w))

theorem calibrated_event (U : Finset X) (v : X → ZMod M) (σ : ZMod M → ℝ)
    (N : ℝ) (hN : 1 < N)
    (hU : (N ^ (52 / 100 : ℝ)) / 2 ≤ U.card)
    (hσ : ∀ w, 0 ≤ σ w) (hσ₁ : ∑ w : ZMod M, σ w = 1)
    (hb : ∀ x ∈ U, N ^ (-3 / 300000 : ℝ) ≤
      ∑ w : ZMod M, σ w * (phase (v x) w).re)
    (hgap : (4 : ℝ) ≤ N ^ (99 / 100000 : ℝ))
    (hgap' : (2 : ℝ) ≤ N ^ (1 / 300000 : ℝ)) :
    ∃ G : Finset (ZMod M), N ^ (-4 / 300000 : ℝ) ≤ ∑ w ∈ G, σ w ∧
      ∀ w ∈ G, N ^ (519/1000 : ℝ) ≤ signal U v w := by
  let η := N ^ (-3 / 300000 : ℝ)
  have hn := zero_lt_one.trans hN
  have he : 0 < η := Real.rpow_pos_of_pos hn _
  have hu : (0 : ℝ) < U.card := (by positivity : 0 < N ^ (52/100:ℝ) / 2).trans_le hU
  have hmean := signal_expectation U v σ η hσ hb
  let G := Finset.univ.filter (fun w => η * (U.card : ℝ) / 2 ≤ signal U v w)
  have hm := good_mass_of_bias Finset.univ σ (signal U v) η U.card hu he.le
    (fun w _ => hσ w) hσ₁ (fun w _ => signal_le_card U v w) hmean
  have hpow : N ^ (-4/300000 : ℝ) * N ^ (1/300000 : ℝ) = η := by
    rw [← Real.rpow_add hn]
    congr 1; norm_num [η]
  have hmass : N ^ (-4/300000 : ℝ) ≤ η / 2 := by
    apply (le_div_iff₀ (by norm_num : (0:ℝ) < 2)).mpr
    exact (mul_le_mul_of_nonneg_left hgap' (by positivity : 0 ≤ N ^ (-4/300000 : ℝ))).trans hpow.le
  refine ⟨G, hmass.trans hm, ?_⟩
  have hs : N ^ (519/1000 : ℝ) * N ^ (99/100000 : ℝ) =
      η * N ^ (52/100 : ℝ) := by
    dsimp [η]
    rw [← Real.rpow_add hn, ← Real.rpow_add hn]
    congr 1; norm_num
  have ht : N ^ (519/1000 : ℝ) ≤ η * (U.card : ℝ) / 2 := by
    have h1 := mul_le_mul_of_nonneg_left hgap (by positivity : 0 ≤ N ^ (519/1000 : ℝ))
    have h2 := mul_le_mul_of_nonneg_left ((div_le_iff₀ (by norm_num : (0:ℝ) < 2)).mp hU) he.le
    rw [hs] at h1
    apply (le_div_iff₀ (by norm_num : (0:ℝ) < 2)).mpr
    apply le_of_mul_le_mul_right _ (by norm_num : (0:ℝ) < 2)
    calc
      _ = N ^ (519/1000 : ℝ) * 4 := by ring
      _ ≤ η * ((U.card : ℝ) * 2) := h1.trans h2
      _ = _ := by ring
  exact fun w hw => ht.trans (Finset.mem_filter.mp hw).2

end AffineCollision.SlopesPhysicalBias

#print axioms AffineCollision.SlopesPhysicalBias.signal_expectation
#print axioms AffineCollision.SlopesPhysicalBias.calibrated_event
