
import SumProduct.AffineCollision.Definitions
import Mathlib.Analysis.SpecialFunctions.Pow.Asymptotics
import Mathlib.Tactic

/-! Exact original-AC and arithmetic cutoffs for the physical Slopes
input. The selected N is after all fixed-m constants. -/
noncomputable section
namespace AffineCollision
open Filter

def slopesRho : ℝ := 1/300000
def slopesTheta : ℝ := 1/100000
def slopesP (N : ℕ) : ℝ := (N:ℝ)^(-slopesRho)

theorem threshold_eq_slopesP_power (N m : ℕ) :
    threshold N m = (slopesP N)^(2*m) := by
  rw [threshold,slopesP,← Real.rpow_mul_natCast (Nat.cast_nonneg N)]
  push_cast
  norm_num [slopesRho]
  ring

theorem slopesP_pos {N : ℕ} (hN : 0<N) : 0<slopesP N :=
  Real.rpow_pos_of_pos (by exact_mod_cast hN) _

theorem slopesP_le_one {N : ℕ} (hN : 1≤N) : slopesP N≤1 :=
  Real.rpow_le_one_of_one_le_of_nonpos (by exact_mod_cast hN) (by norm_num [slopesRho])

theorem slopesP_six (N : ℕ) : (slopesP N)^6=(N:ℝ)^(-(2*slopesTheta)) := by
  rw [slopesP,← Real.rpow_mul_natCast (Nat.cast_nonneg N)]
  norm_num [slopesRho,slopesTheta]

theorem slopesPalette_size_le {N : ℕ} (hN : 2≤N) (m : ℕ) :
    2*(N*N^2)^(4*m-2) ≤ N^(20*(m+1)) := by
  have he : N*N^2=N^3 := by ring
  calc
    _ ≤ N*(N^3)^(4*m-2) := by rw [he]; exact Nat.mul_le_mul_right _ hN
    _ = N^(1+3*(4*m-2)) := by rw [← pow_mul,pow_add,pow_one]
    _ ≤ _ := Nat.pow_le_pow_right (by omega) (by omega)

theorem slopesSpectral_size_le {N j m : ℕ} (hN : 1≤N) (hj : j<m) :
    (N*N^2)^j≤N^(20*(m+1)) := by
  have he : N*N^2=N^3 := by ring
  rw [he,← pow_mul]
  exact Nat.pow_le_pow_right hN (by omega)

structure SlopesNumericCutoffs (N : ℕ) : Prop where
  size_two : 2≤N
  p_pos : 0<slopesP N
  p_le_one : slopesP N≤1
  physical_secants : 128 < (N:ℝ)^2*(slopesP N)^3
  additive_rate : (slopesP N)^2≤1/2048
  multiplicative_rate : (N:ℝ)^(-slopesTheta)≤(slopesP N)^2/64
  spectral_bias : (N:ℝ)^(-(3*slopesRho))≤(slopesP N)^2/32
  row_population : (N:ℝ)^(1-2*slopesRho)≤(N:ℝ)*(slopesP N/2)

theorem eventually_slopes_numeric_cutoffs : ∀ᶠ N : ℕ in atTop, SlopesNumericCutoffs N := by
  have tN : Tendsto (fun n : ℕ => (n:ℝ)) atTop atTop := tendsto_natCast_atTop_atTop
  have t1 := (tendsto_rpow_atTop (show 0<2-3*slopesRho by norm_num [slopesRho])).comp tN
  have t2 := (tendsto_rpow_atTop (show 0<2*slopesRho by norm_num [slopesRho])).comp tN
  have t3 := (tendsto_rpow_atTop (show 0<slopesTheta-2*slopesRho by norm_num [slopesRho,slopesTheta])).comp tN
  have t4 := (tendsto_rpow_atTop (show 0<slopesRho by norm_num [slopesRho])).comp tN
  filter_upwards [eventually_ge_atTop (2:ℕ),t1.eventually_gt_atTop 128,
    t2.eventually_gt_atTop 2048,t3.eventually_gt_atTop 64,t4.eventually_gt_atTop 32]
    with N hN h1 h2 h3 h4
  have hN0 : (0:ℝ)<N := by exact_mod_cast (show 0<N from by omega)
  change 128 < (N:ℝ)^(2-3*slopesRho) at h1
  change 2048 < (N:ℝ)^(2*slopesRho) at h2
  change 64 < (N:ℝ)^(slopesTheta-2*slopesRho) at h3
  change 32 < (N:ℝ)^slopesRho at h4
  have hp2 : (slopesP N)^2=(N:ℝ)^(-(2*slopesRho)) := by
    rw [slopesP,← Real.rpow_mul_natCast hN0.le]
    congr 1
    push_cast
    ring
  have hp3 : (slopesP N)^3=(N:ℝ)^(-(3*slopesRho)) := by
    rw [slopesP,← Real.rpow_mul_natCast hN0.le]
    congr 1
    push_cast
    ring
  refine ⟨hN,slopesP_pos (by omega),slopesP_le_one (by omega),?_,?_,?_,?_,?_⟩
  · rw [hp3,← Real.rpow_natCast (N:ℝ) 2,← Real.rpow_add hN0]
    simpa only [Nat.cast_ofNat,sub_eq_add_neg] using h1
  · rw [hp2,Real.rpow_neg hN0.le,one_div]
    exact (inv_le_inv₀ (Real.rpow_pos_of_pos hN0 _) (by norm_num : (0:ℝ)<2048)).mpr h2.le
  · rw [hp2]
    apply (le_div_iff₀ (by norm_num : (0:ℝ)<64)).mpr
    calc
      _ ≤ (N:ℝ)^(-slopesTheta)*(N:ℝ)^(slopesTheta-2*slopesRho) :=
        mul_le_mul_of_nonneg_left h3.le (Real.rpow_nonneg hN0.le _)
      _ = _ := by
        rw [← Real.rpow_add hN0]
        congr 1
        ring
  · rw [hp2]
    apply (le_div_iff₀ (by norm_num : (0:ℝ)<32)).mpr
    calc
      _ ≤ (N:ℝ)^(-(3*slopesRho))*(N:ℝ)^slopesRho :=
        mul_le_mul_of_nonneg_left h4.le (Real.rpow_nonneg hN0.le _)
      _ = _ := by
        rw [← Real.rpow_add hN0]
        congr 1
        ring
  · rw [← mul_div_assoc]
    apply (le_div_iff₀ (by norm_num : (0:ℝ)<2)).mpr
    calc
      _ ≤ (N:ℝ)^(1-2*slopesRho)*(N:ℝ)^slopesRho :=
        mul_le_mul_of_nonneg_left (le_trans (by norm_num : (2:ℝ)≤32) h4.le)
          (Real.rpow_nonneg hN0.le _)
      _ = (N:ℝ)^(1-slopesRho) := by
        rw [← Real.rpow_add hN0]
        congr 1
        ring
      _ = _ := by rw [sub_eq_add_neg,Real.rpow_add hN0,Real.rpow_one,slopesP]

#print axioms threshold_eq_slopesP_power
#print axioms slopesPalette_size_le
#print axioms eventually_slopes_numeric_cutoffs
end AffineCollision

