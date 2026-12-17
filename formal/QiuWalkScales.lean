import QiuWalk
import Mathlib.Analysis.SpecialFunctions.Pow.Asymptotics
import Mathlib.Tactic

/-! Numeric passage from the actual exponents in Qiu §§4.2–4.4 to the two
finite inequalities used in `QiuWalk.no_walk`. No arithmetic estimate or
partition is introduced as a global axiom. -/
namespace QiuWalk
open Filter

/-- The opposite signs of the class-size exponent μ cancel. -/
theorem class_exponent_cancellation {n N p w α β μ lam : ℝ} (k : ℕ)
    (hn : 0 < n) (hNn : N ≤ n) (hp : 0 ≤ p) (hw : 0 ≤ w)
    (hP : p ≤ n^(-α-μ+3*lam)) (hW : w ≤ n^(μ-β+3*lam)) :
    N*p^k*w^k ≤ n^(1-(k:ℝ)*(α+β-6*lam)) := by
  calc N*p^k*w^k = N*(p*w)^k := by ring
       _ ≤ n*(n^(-α-μ+3*lam)*n^(μ-β+3*lam))^k := by gcongr
       _ = n^(1-(k:ℝ)*(α+β-6*lam)) := by
         rw [← Real.rpow_add hn, ← Real.rpow_mul_natCast hn.le]
         conv_lhs => lhs; rw [← Real.rpow_one n]
         rw [← Real.rpow_add hn]; congr 1; ring

/-- Uniform in the bin exponent μ. `f` is the row-deficit sum and `g`
 bounds additional path pruning. We allow the forbidden-dilation loss on
 BOTH half-steps (factor 2k rather than k), which does not change the limit. -/
theorem eventually_no_walk {α β lam : ℝ} (k : ℕ)
    (hsmall : 4*(k:ℝ)*lam < 1/2) (hforbid : 3*lam < β)
    (hdecay : 1 < (k:ℝ)*(α+β-6*lam)) :
    ∀ᶠ n : ℝ in atTop, ∀ (s : RoundData), Admissible s → s.rounds = k →
      (s.vertices.length:ℝ) ≤ n → ∀ μ : ℝ,
      (s.transCap:ℝ)/s.denominator ≤ n^(-α-μ+3*lam) →
      (tot s.multipliers s.weight:ℝ)/s.denominator ≤ n^(μ-β+3*lam) →
      (s.rowBudget:ℝ) ≤ 2*lam*s.vertices.length*s.denominator →
      (s.pruneBudget:ℝ) ≤ n^(-β+3*lam)*s.vertices.length*s.denominator → False := by
  have t₁ : Tendsto (fun n : ℝ => n^(-β+3*lam)) atTop (nhds 0) := by
    convert tendsto_rpow_neg_atTop (sub_pos.mpr hforbid) using 2; ring
  have t₂ : Tendsto (fun n : ℝ => n^(1-(k:ℝ)*(α+β-6*lam))) atTop (nhds 0) := by
    convert tendsto_rpow_neg_atTop (sub_pos.mpr hdecay) using 2; ring
  have hlim : Tendsto (fun n : ℝ => 4*(k:ℝ)*lam+2*k*n^(-β+3*lam)) atTop (nhds (4*(k:ℝ)*lam)) := by
    simpa using (tendsto_const_nhds (x:=4*(k:ℝ)*lam)).add ((tendsto_const_nhds (x:=2*(k:ℝ))).mul t₁)
  filter_upwards [eventually_gt_atTop (0:ℝ),hlim.eventually_lt_const hsmall,
      t₂.eventually_lt_const (show (0:ℝ)<1/2 by norm_num)] with n hn hlow hupper
  intro s a hk hN μ hP hW hf hg
  apply no_walk s a
  · have hb : (s.rowBudget:ℝ)+s.pruneBudget ≤
        (2*lam+n^(-β+3*lam))*s.vertices.length*s.denominator := by linarith
    have hl : 2*(2*(k:ℝ))*(2*lam+n^(-β+3*lam)) ≤ 1 := by linarith
    rw [hk]; exact_mod_cast (calc 2*(2*(k:ℝ))*((s.rowBudget:ℝ)+s.pruneBudget)
        ≤ 2*(2*(k:ℝ))*((2*lam+n^(-β+3*lam))*s.vertices.length*s.denominator) := by gcongr
      _ = (2*(2*(k:ℝ))*(2*lam+n^(-β+3*lam)))*s.vertices.length*s.denominator := by ring
      _ ≤ (1:ℝ)*s.vertices.length*s.denominator := by gcongr
      _ = (s.vertices.length:ℝ)*s.denominator := by ring)
  · have hq : (0:ℝ)<s.denominator := by exact_mod_cast a.den_pos
    have hu := class_exponent_cancellation k hn hN (div_nonneg (Nat.cast_nonneg _) hq.le)
      (div_nonneg (Nat.cast_nonneg _) hq.le) hP hW
    have hhalf := hu.trans_lt hupper
    rw [hk]; push_cast at hhalf
    have hd : (0:ℝ)<(s.denominator:ℝ)^k*(s.denominator:ℝ)^k := by positivity
    rw [div_pow,div_pow] at hhalf
    have s1 : (s.vertices.length:ℝ)*((s.transCap:ℝ)^k/(s.denominator:ℝ)^k)*
        ((tot s.multipliers s.weight:ℝ)^k/(s.denominator:ℝ)^k) =
        ((s.vertices.length:ℝ)*(s.transCap:ℝ)^k*(tot s.multipliers s.weight:ℝ)^k) /
        ((s.denominator:ℝ)^k*(s.denominator:ℝ)^k) := by ring
    rw [s1] at hhalf; have he := (div_lt_iff₀ hd).mp hhalf
    have last : (2:ℝ)*((s.vertices.length:ℝ)*(s.transCap:ℝ)^k*(tot s.multipliers s.weight:ℝ)^k)
        < (s.denominator:ℝ)^(2*k) := by rw [two_mul k,pow_add]; linarith
    exact_mod_cast last

#print axioms class_exponent_cancellation
#print axioms eventually_no_walk
end QiuWalk
