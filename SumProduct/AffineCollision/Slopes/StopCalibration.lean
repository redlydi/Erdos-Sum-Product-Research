import SumProduct.AffineCollision.Slopes.SpectralStop
import Mathlib.Analysis.SpecialFunctions.Pow.Real

/-! Original-N calibration of the stopped block and each exact cell.
The branching cost does not come from choices made after seeing a frequency. -/

namespace AffineCollision.SlopesStopCalibration

open scoped BigOperators
open SlopesSpectralStop

theorem calibrated_stop {X : Type*} (sig : X → ℝ)
    (child : ℕ → X → Finset X) (good : ℕ → X → Prop)
    (d : ℕ) (u : X) (N : ℝ)
    (hd : 0 < d) (hN : 1 < N)
    (hstart : N ^ (519/1000 : ℝ) ≤ sig u) (hu : good 0 u)
    (hgood : ∀ i x y, good i x → y ∈ child i x → good (i + 1) y)
    (hend : ∀ x, good d x → sig x ≤ 1) :
    ∃ i < d, ∃ x, good i x ∧ N ^ (514/1000 : ℝ) ≤ sig x ∧
      ∀ y ∈ child i x, sig y < N ^ (-(1/(200*(d : ℝ)))) * sig x := by
  let γ : ℝ := 1/(200*(d : ℝ))
  have hd0 : (0 : ℝ) < d := by exact_mod_cast hd
  have hN0 : 0 < N := zero_lt_one.trans hN
  have hγ : 0 < γ := by dsimp [γ]; positivity
  have hcap : (N ^ (-γ)) ^ d * N ^ (519/1000 : ℝ) = N ^ (514/1000 : ℝ) := by
    rw [← Real.rpow_mul_natCast hN0.le, ← Real.rpow_add hN0]
    congr 1
    dsimp [γ]
    field_simp; ring
  have hr₁ : N ^ (-γ) ≤ 1 := Real.rpow_le_one_of_one_le_of_nonpos hN.le (neg_nonpos.mpr hγ.le)
  have hc : 1 < N ^ (514/1000 : ℝ) := Real.one_lt_rpow hN (by norm_num)
  have result := exists_stop sig child good d u
      (N ^ (-γ)) (N ^ (519/1000 : ℝ)) 1
      (Real.rpow_pos_of_pos hN0 _) hr₁ (Real.rpow_pos_of_pos hN0 _)
      hstart hu hgood hend (by rw [hcap]; exact hc)
  rw [hcap] at result
  exact result

theorem calibrated_children {I : Type*} (D : Finset I) (a : I → ℝ)
    (N γ s : ℝ) (hN : 1 < N) (hs : N ^ (514/1000 : ℝ) ≤ s)
    (hsize : (D.card : ℝ) ≤ N ^ (2/1000 : ℝ))
    (hgap : (2 : ℝ) ≤ N ^ (7/1000 : ℝ))
    (htri : s ≤ ∑ j ∈ D, a j)
    (hstop : ∀ j ∈ D, a j ≤ N ^ (-γ) * s) :
    ∃ H ⊆ D, (∀ j ∈ H, N ^ (505/1000 : ℝ) ≤ a j) ∧ N ^ γ / 2 ≤ H.card := by
  have hN0 := zero_lt_one.trans hN
  have hr z : 0 < N ^ (z : ℝ) := Real.rpow_pos_of_pos hN0 _
  have gap : (D.card : ℝ) * N ^ (505/1000 : ℝ) ≤ s / 2 := by
    have hc : N ^ (507/1000 : ℝ) * N ^ (7/1000 : ℝ) = N ^ (514/1000 : ℝ) := by
      rw [← Real.rpow_add hN0]
      congr 1; norm_num
    have hc' : N ^ (2/1000 : ℝ) * N ^ (505/1000 : ℝ) = N ^ (507/1000 : ℝ) := by
      rw [← Real.rpow_add hN0]
      congr 1; norm_num
    calc
      _ ≤ N ^ (2/1000 : ℝ) * N ^ (505/1000 : ℝ) :=
        mul_le_mul_of_nonneg_right hsize (hr _).le
      _ = N ^ (507/1000 : ℝ) := hc'
      _ ≤ s / 2 := by
        apply (le_div_iff₀ (by norm_num : (0:ℝ) < 2)).mpr
        exact (mul_le_mul_of_nonneg_left hgap (hr _).le).trans (hc.le.trans hs)
  have hm : (1 : ℝ) / (2 * N ^ (-γ)) = N ^ γ / 2 := by
    rw [Real.rpow_neg hN0.le]
    field_simp [ne_of_gt (hr γ)]
  obtain ⟨H, hh, hv, hl⟩ := large_children D a s (N ^ (-γ)) (N ^ (505/1000 : ℝ))
    ((hr _).trans_le hs) (hr _) htri hstop gap (hr _).le
  exact ⟨H, hh, hv, hm ▸ hl⟩

theorem calibrated_exact_cell {C : Type*} (Q : Finset C) (z : C → ℂ)
    (N : ℝ) (hN : 1 < N) (hQ : (Q.card : ℝ) ≤ N ^ (2/1000 : ℝ))
    (hlarge : N ^ (505/1000 : ℝ) ≤ ‖∑ j ∈ Q, z j‖) :
    ∃ j ∈ Q, N ^ (503/1000 : ℝ) ≤ ‖z j‖ := by
  classical
  have hN0 := zero_lt_one.trans hN
  have hpos : 0 < N ^ (503/1000 : ℝ) := Real.rpow_pos_of_pos hN0 _
  have hc : 0 < Q.card := by
    by_contra! h
    have hQempty := Finset.card_eq_zero.mp (Nat.eq_zero_of_le_zero h)
    rw [hQempty, Finset.sum_empty, norm_zero] at hlarge
    exact (not_le_of_gt (Real.rpow_pos_of_pos hN0 _)) hlarge
  refine exists_large_piece Q z Q.card _ hpos hc le_rfl ?_
  calc
    _ ≤ N ^ (2/1000 : ℝ) * N ^ (503/1000 : ℝ) :=
      mul_le_mul_of_nonneg_right hQ hpos.le
    _ = N ^ (505/1000 : ℝ) := by rw [← Real.rpow_add hN0]; congr 1; norm_num
    _ ≤ _ := hlarge

end AffineCollision.SlopesStopCalibration

#print axioms AffineCollision.SlopesStopCalibration.calibrated_stop
#print axioms AffineCollision.SlopesStopCalibration.calibrated_children
#print axioms AffineCollision.SlopesStopCalibration.calibrated_exact_cell
