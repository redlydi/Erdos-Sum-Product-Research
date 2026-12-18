import SumProduct.Reduction.Adapter
import SumProduct.Reduction.FixedMomentReal

/-! Common fixed moment and the actual size floor used by the finite
    reduction. It selects a scale for the two local endpoints, and makes
    no assertion that a large input produces a physical layout. -/
namespace AffineCollision
open Filter

theorem eventually_no_obstruction_at_floor {B m : ℕ} (h : FixedMomentAC B m)
    {c : ℝ} (hc : 0 < c) :
    ∀ᶠ n : ℝ in atTop, ¬ AffineObstructionAt B m ⌊n ^ c⌋₊ := by
  obtain ⟨K, _, never⟩ := no_obstruction_of_fixed h
  filter_upwards [(tendsto_rpow_atTop hc).eventually (eventually_ge_atTop (K : ℝ))] with n hn
  exact never _ (Nat.le_floor hn)

/-- AC chooses m once, before any cardinality tends to infinity. The first
    conjunct forbids a concrete bad physical layout; the second says the
    specified polynomial return budget is already too strong for that AC
    threshold. No production of such a layout is assumed. -/
theorem exists_common_calibrated_moment (h : CollisionEstimate) (a b J B : ℕ)
    (ha : 0 < a) (hab : a < b) (hB : 1 ≤ B) :
    let δ : ℝ := (a : ℝ) / b
    let lam : ℝ := δ/16
    let γ : ℝ := δ^2/100000000
    let k : ℕ := AffineCollision.FixedMoment.rounds a b
    ∃ m : ℕ, 1 ≤ m ∧ FixedMomentAC B m ∧
      ∀ᶠ n : ℝ in atTop,
        (¬ AffineObstructionAt B m ⌊n ^ (3*lam)⌋₊) ∧
        ∀ {p W : ℝ}, n ^ (-(6*((k+1:ℕ):ℝ)*γ)) ≤ p → 0 < W →
          W ≤ n ^ (((k+1)*J:ℕ):ℝ) →
          threshold ⌊n ^ (3*lam)⌋₊ m < p^(2*m)/W := by
  dsimp only
  let k := AffineCollision.FixedMoment.rounds a b
  obtain ⟨m, hm, hnum, hAC⟩ := h B hB (4000000*b*(k+1)*J)
  have har : (0 : ℝ) < a := by exact_mod_cast ha
  have hbr : (0 : ℝ) < b := by exact_mod_cast ha.trans hab
  have hdecay : (0 : ℝ) < 3 * ((a : ℝ) / b / 16) := by positivity
  refine ⟨m, hm, hAC, ?_⟩
  have ht := AffineCollision.FixedMomentReal.calibrated_eventually a b J m ha hab hm hnum
  exact (eventually_no_obstruction_at_floor hAC hdecay).and ht

end AffineCollision

#print axioms AffineCollision.eventually_no_obstruction_at_floor
#print axioms AffineCollision.exists_common_calibrated_moment
