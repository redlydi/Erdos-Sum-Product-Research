import Mathlib.Analysis.SpecialFunctions.Pow.Asymptotics
import Mathlib.Analysis.SpecialFunctions.Log.Basic
import Mathlib.Tactic

/-! Exact eventual smoothing parameters for the genuine complete-pair graph.
The logarithm is natural because the counted KL cover is formulated in nats. -/

namespace AffineCollision
open Filter

theorem eventual_smoothing_parameters {lam gamma : ℝ}
    (hg : 0 < gamma) (hgl : gamma < lam) :
    ∃ s : ℕ, 0 < s ∧ ∀ᶠ n : ℝ in atTop,
      let T := gamma * Real.log n
      let K := T/4
      0 < K ∧ 4*Real.log n/(s:ℝ) ≤ K/2 ∧
        0 < T ∧ 8 ≤ Real.exp T ∧ K+1 ≤ T/2 ∧
        8*Real.exp T ≤ n^lam ∧
        n^(-6*gamma) ≤ (((Real.exp T)^2)⁻¹)^2 := by
  obtain ⟨s,hs⟩ := exists_nat_gt (32/gamma)
  have hs0 : 0 < (s:ℝ) := (div_pos (by norm_num) hg).trans hs
  have hs1 : 0 < s := by exact_mod_cast hs0
  have hsMul : (32:ℝ) < (s:ℝ)*gamma := (div_lt_iff₀ hg).mp hs
  refine ⟨s,hs1,?_⟩
  have hpow := tendsto_rpow_atTop hg
  have hsep := tendsto_rpow_atTop (sub_pos.mpr hgl)
  filter_upwards [eventually_gt_atTop (1:ℝ),
    Real.tendsto_log_atTop.eventually_gt_atTop (4/gamma),
    hpow.eventually_ge_atTop (8:ℝ),hsep.eventually_ge_atTop (8:ℝ)]
    with n hn hlog hlarge hlarge'
  let T := gamma * Real.log n
  let K := T/4
  change 0 < K ∧ _ ≤ K/2 ∧ 0 < T ∧ _ ≤ Real.exp T ∧ K+1 ≤ T/2 ∧
    8*Real.exp T ≤ n^lam ∧ n^(-6*gamma) ≤ (((Real.exp T)^2)⁻¹)^2
  have hn0 : 0 < n := zero_lt_one.trans hn
  have he : Real.exp T = n^gamma := by rw [Real.rpow_def_of_pos hn0]; dsimp [T]; ring_nf
  have hT : 4 < T := by
    have hh := (div_lt_iff₀ hg).mp hlog
    simpa [T,mul_comm] using hh
  refine ⟨by dsimp [K]; linarith,?_,by linarith,?_,by dsimp [K]; linarith,?_,?_⟩
  · have hrate : (4:ℝ)/(s:ℝ) ≤ gamma/8 := by
      apply (div_le_iff₀ hs0).mpr
      linarith
    have h := mul_le_mul_of_nonneg_right hrate (Real.log_nonneg hn.le)
    dsimp [K,T]
    calc
      _ = (4/(s:ℝ))*Real.log n := by ring
      _ ≤ (gamma/8)*Real.log n := h
      _ = _ := by ring
  · rw [he]; exact hlarge
  · rw [he]
    calc
      _ ≤ n^(lam-gamma)*n^gamma :=
        mul_le_mul_of_nonneg_right hlarge' (Real.rpow_nonneg hn0.le _)
      _ = _ := by rw [← Real.rpow_add hn0]; congr 1; ring
  · rw [he, ← Real.rpow_mul_natCast hn0.le, ← Real.rpow_neg hn0.le,
      ← Real.rpow_mul_natCast hn0.le]
    apply Real.rpow_le_rpow_of_exponent_le hn.le
    push_cast
    linarith
#print axioms eventual_smoothing_parameters
end AffineCollision
