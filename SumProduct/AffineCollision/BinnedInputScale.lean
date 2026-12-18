import SumProduct.AffineCollision.BinnedMargin
import SumProduct.AffineCollision.BinnedReturn
import SumProduct.AffineCollision.GraphBinPrune
import Mathlib.Tactic

/-! Scale interfaces for actual retained bin: count losses, ceiling
thresholds and size of the full-ball palette. -/
namespace AffineCollision.BinnedInputScale
open Filter

theorem ceil_bounds {x : ℝ} (hx : 1 ≤ x) :
    x ≤ (⌈x⌉₊ : ℝ) ∧ (⌈x⌉₊ : ℝ) ≤ 2*x :=
  ⟨Nat.le_ceil _,(Nat.ceil_lt_add_one (zero_le_one.trans hx)).le.trans (by linarith)⟩

theorem palette_power_bound {n mu b L a : ℝ} (hn : 0 < n)
    (hL : n^mu ≤ L) (hb : 0 ≤ b) (ha : b*L ≤ a) (han : a ≤ n) :
    b ≤ n^(1-mu) := by
  calc
    b ≤ n/n^mu := (le_div_iff₀ (Real.rpow_pos_of_pos hn _)).mpr <|
      (mul_le_mul_of_nonneg_left hL hb).trans (ha.trans han)
    _ = _ := by rw [Real.rpow_sub hn,Real.rpow_one]

theorem groups_power_bound {n lam outputs names G : ℝ} (hn : 0 < n)
    (hnames : 0 ≤ names) (hG : G ≤ outputs*names)
    (hout : outputs ≤ n^(2-16*lam)) (hname : names ≤ n^lam) : G ≤ n^(2-15*lam) := by
  calc
    _ ≤ outputs*names := hG
    _ ≤ n^(2-16*lam)*n^lam := mul_le_mul hout hname hnames (Real.rpow_nonneg hn.le _)
    _ = _ := by rw [← Real.rpow_add hn]; congr 1; ring

/-- After a fixed finite partner-bin partition and the whole-row trim,
a genuine positive fraction of the original ordered pairs remains. -/
theorem eventual_positive_density (t : ℕ) (ht : 0 < t) (lam : ℝ) (hlam : 0 < lam) :
    ∀ᶠ n : ℝ in atTop, ∀ E F a d : ℝ,
      n^(2:ℝ)/2 ≤ E → E ≤ (t:ℝ)*(F+a*d) →
      a ≤ n → 0 ≤ d → d ≤ 2*n^(1-lam) → (1/(4*(t:ℝ)))*n^(2:ℝ) ≤ F := by
  have hp : (0:ℝ) < t := by exact_mod_cast ht
  have hlim : Tendsto (fun n : ℝ => (2*(t:ℝ))*n^(-lam)) atTop (nhds 0) := by
    simpa only [mul_zero] using (tendsto_rpow_neg_atTop hlam).const_mul (2*(t:ℝ))
  filter_upwards [eventually_gt_atTop (0:ℝ),
    hlim.eventually_lt_const (show (0:ℝ)<1/4 by norm_num)] with n hn hsmall
  intro E F a d hE htrim ha hd0 hd
  have hbase : a*d ≤ 2*n^(2-lam) := calc
    _ ≤ n*(2*n^(1-lam)) := mul_le_mul ha hd hd0 hn.le
    _ = 2*(n*n^(1-lam)) := by ring
    _ = _ := by
      conv_lhs => rhs; lhs; rw [← Real.rpow_one n]
      rw [← Real.rpow_add hn]
      congr 2; ring
  have hloss : (t:ℝ)*(a*d) ≤ n^(2:ℝ)/4 := calc
    _ ≤ (2*(t:ℝ))*n^(2-lam) := by
      have hh := mul_le_mul_of_nonneg_left hbase hp.le
      linarith
    _ = ((2*(t:ℝ))*n^(-lam))*n^(2:ℝ) := by
      rw [mul_assoc (2*(t:ℝ)), ← Real.rpow_add hn]
      congr 2; ring
    _ ≤ _ := by
      have hh := mul_le_mul_of_nonneg_right hsmall.le (Real.rpow_nonneg hn.le (2:ℝ))
      linarith
  have hf : n^(2:ℝ)/4 ≤ (t:ℝ)*F := by linarith
  apply le_of_mul_le_mul_right _ hp
  have hp' : (t:ℝ) ≠ 0 := hp.ne'
  calc
    _ * (t:ℝ) = n^(2:ℝ)/4 := by field_simp [hp']
    _ ≤ F*(t:ℝ) := by simpa [mul_comm] using hf

#print axioms eventual_positive_density
#print axioms palette_power_bound
end AffineCollision.BinnedInputScale

