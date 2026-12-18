import V9

/-! The exact eventual native signed-congruence hypothesis consumed by the
Slopes residue decoder. Constants C,c are fixed by sampling before the
uniform size threshold is taken. -/
namespace AffineCollision.NativeSlopes
open scoped BigOperators Classical
open Erdos52 Erdos52.Congruence

theorem eventualUniformCount
    (gp : Erdos52.CommonPrimeSupportGeneralPosition)
    (lc : LaurentCancellation)
    (k J : ℕ) {a θ C c : ℝ} (ha : 0 < a) (hθ : 0 ≤ θ)
    (hC : 0 < C) (hc : 0 < c) :
    ∃ n₀ : ℕ, ∀ n ≥ n₀, UniformCount n J (2^(k+1)) θ (a/4) C c :=
  simultaneous_of_laurent gp lc _ J θ (a/4) C c hθ (by positivity) hC hc

/-- Literal .1 cutoff, allowing the wider actual V9 table parameters. -/
theorem exponent_margin {k J : ℕ} {a θ η : ℝ}
    (ha : a ≤ 1/100) (hθ : θ ≤ 1/100000) (hη : η ≤ 1/10000)
    (hk : 100*(J+1) ≤ 2^k) :
    (J:ℝ)+(2*(2:ℝ)^(k+1)*θ+a/2)+(2:ℝ)^(k+1)*η ≤ (2:ℝ)^k*(1/10) := by
  let R : ℝ := (2:ℝ)^k
  have hp : 0 ≤ R := by unfold R; positivity
  have hj : 100*((J:ℝ)+1) ≤ R := by
    dsimp only [R]
    exact_mod_cast hk
  have hu := mul_le_mul_of_nonneg_left hθ hp
  have hv := mul_le_mul_of_nonneg_left hη hp
  rw [pow_succ (2:ℝ) k]
  change (J:ℝ)+(2*(R*2)*θ+a/2)+(R*2)*η ≤ R*(1/10)
  nlinarith

#print axioms eventualUniformCount
#print axioms exponent_margin
end AffineCollision.NativeSlopes

