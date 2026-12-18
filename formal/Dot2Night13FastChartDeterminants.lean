import Mathlib.Algebra.Field.Rat
import Mathlib.Tactic.Ring
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.NormNum

-- Each equality uses unscaled centered effective order rows.
theorem general_fast_04_24_034_det (A B D u : ℚ) :
    (-A*D)*(-(u+B)*D) - ((2*A-u)*D)*(-A*D) =
      A*(B+2*A)*D^2 := by ring

theorem general_fast_02_24_04_identity (A B D u y : ℚ) :
    (-(u*D+y)/2)*((u-B-2*A)*D) - y*(-u*D) =
      (B+2*A)*u*D^2 + D*(u+B+2*A)*(y-u*D)/2 := by ring

theorem general_fast_12_15_25_det (p L D z : ℚ)
    (hp : 0 < p) (hL : 0 < L) (hD : 0 < D) (hz : z < 0)
    (hx : 1 ≤ p*D) (hy : 1 ≤ L*D) :
    1 < (p*D)*(L*D-2*z) - ((L-p)*D)*z := by
  have H := mul_le_mul hx hy (by norm_num : (0:ℚ) ≤ 1) (le_of_lt (mul_pos hp hD))
  have J := mul_neg_of_pos_of_neg (mul_pos (add_pos hL hp) hD) hz
  nlinarith only [H,J]

theorem general_fast_15_15_245_det (A B D r s : ℚ) :
    (-(r+A)*D)*((B-2*A-s)*D) - ((-A-s)*D)*(-(r+B)*D) =
      (B-A)*(-2*A-r-s)*D^2 := by ring

#print axioms general_fast_04_24_034_det
#print axioms general_fast_02_24_04_identity
#print axioms general_fast_12_15_25_det
#print axioms general_fast_15_15_245_det
