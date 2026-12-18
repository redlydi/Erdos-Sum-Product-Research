import SumProduct.Reduction.PhysicalReturn
import SumProduct.Reduction.GaugeBudget

/-! Numerical reduction parameter order: choose a rational loss below an
arbitrary real loss, then choose J, then one fixed AC moment. The eventual
conclusion applies only to actual physical return boards with the specified
budgets. Nothing here assumes their existence. -/
namespace AffineCollision
open Filter

theorem exists_rational_calibrated_plan (h : CollisionEstimate) (ε : ℝ) (he : 0 < ε) :
    ∃ b : ℕ, 1 < b ∧ (1 : ℝ)/b < ε ∧
      let δ : ℝ := (1 : ℝ)/b
      let lam : ℝ := δ/16
      let γ : ℝ := δ^2/100000000
      let k : ℕ := AffineCollision.FixedMoment.rounds 1 b
      let B : ℕ := AffineCollision.GaugeBudget.gaugeExponent 1 b
      1 ≤ B ∧ ∀ J : ℕ,
        ∃ m : ℕ, 1 ≤ m ∧ FixedMomentAC B m ∧ ∀ᶠ n : ℝ in atTop,
          n ≤ ((⌊n ^ (3*lam)⌋₊ : ℕ) : ℝ)^B ∧
          ¬ FiniteBoardAt B ⌊n ^ (3*lam)⌋₊
            (n ^ (-(6*((k+1:ℕ):ℝ)*γ))) (n ^ (((k+1)*J:ℕ):ℝ)) := by
  obtain ⟨q,hq⟩ := exists_nat_one_div_lt he
  let b := q+2
  have hb : 1 < b := by dsimp [b]; omega
  have hd : (1:ℝ)/b < ε := by
    refine lt_of_le_of_lt ?_ hq
    have hc : (q:ℝ)+1 ≤ (b:ℝ) := by dsimp [b]; push_cast; linarith
    exact div_le_div_of_nonneg_left zero_le_one (by positivity) hc
  let B := AffineCollision.GaugeBudget.gaugeExponent 1 b
  have hB : 1 ≤ B := by
    have hn := AffineCollision.GaugeBudget.gaugeExponent_lower 1 b (by omega)
    change 8*b ≤ B*1 at hn
    omega
  refine ⟨b,hb,hd,hB,?_⟩
  intro J
  obtain ⟨m,hm,hfix,hevent⟩ :=
    exists_common_moment_no_calibrated_board h 1 b J B (by omega) hb hB
  have hbudget := AffineCollision.GaugeBudget.calibrated_gauge_budget 1 b (by omega) hb
  dsimp only at hbudget
  simp only [Nat.cast_one] at hbudget hevent
  have heq : 3 * ((1:ℝ)/b) / 16 = 3 * ((1:ℝ)/b/16) := by ring
  rw [heq] at hbudget
  exact ⟨m,hm,hfix,hbudget.and hevent⟩

end AffineCollision

#print axioms AffineCollision.exists_rational_calibrated_plan
