import Mathlib.Algebra.Field.Rat
import Mathlib.Algebra.Order.Ring.Int
import Mathlib.Tactic.Ring
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.NormNum

-- Denominators in the second residual mask divide the common divisor of n+1 and 4.
theorem norm_seven_gcd_square (a g : ℕ) (ha : 0 < a) (hga : g ∣ a)
    (hg4 : g ∣ 4) : g * g ≤ 4 * a := by
  exact Nat.mul_le_mul (Nat.le_of_dvd (by decide : 0 < 4) hg4) (Nat.le_of_dvd ha hga)

-- The first residual mask has determinant four times the square of its positive rate ratio.
theorem norm_seven_first_residual (n D : ℚ) :
    (-D) * (D * (-n - 3)) - (D * (1 - n)) * (-D) = 4 * D ^ 2 := by
  ring

-- The strict omitted minimum gives the moment of determinant loss in the second mask.
theorem norm_seven_second_residual (n D y : ℚ) (hn : 0 ≤ n) (hD : 0 < D)
    (hy : D * (n + 1) < y) :
    4 * (n + 1) * D ^ 2 <
      (-(D * (n + 1) + y) / 2) * (D * (n - 3)) - y * (-D * (n + 1)) := by
  have H := mul_pos (mul_pos hD (by linarith : 0 < n + 5)) (sub_pos.mpr hy)
  nlinarith only [H]

#print axioms norm_seven_gcd_square
#print axioms norm_seven_first_residual
#print axioms norm_seven_second_residual
