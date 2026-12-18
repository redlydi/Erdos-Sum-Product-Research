import Mathlib.Algebra.Field.Rat
import Mathlib.Tactic.Ring
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.NormNum

theorem norm_seven_negative_residual (n D : ℚ) (hn : n ≤ -4) (hD : 1 ≤ D) :
    5 ≤ (-D * (n + 3)) * (-D * (2 * n + 3)) -
      (-D * (2 * n + 4)) * (-D * (n + 4)) := by
  have P : 5 ≤ -(3 * n + 7) := by linarith
  have R : 1 ≤ D ^ 2 := by nlinarith only [hD, sq_nonneg (D - 1)]
  have HP : 0 ≤ -(3 * n + 7) := by linarith
  calc
    5 = (5 : ℚ) * 1 := by norm_num
    _ ≤ -(3 * n + 7) * D ^ 2 := mul_le_mul P R (by norm_num) HP
    _ = _ := by ring

#print axioms norm_seven_negative_residual
