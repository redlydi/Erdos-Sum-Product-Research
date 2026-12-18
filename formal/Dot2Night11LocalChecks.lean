import Mathlib.Algebra.Field.Rat
import Mathlib.Tactic.Ring
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.NormNum

namespace Dot2Night11

def det3 (a b c d e f g h i : ℤ) : ℤ :=
  a*(e*i-f*h) - b*(d*i-f*g) + c*(d*h-e*g)

def rawCuspMinor : ℤ :=
  (-2) * det3 (-1) (-2) 1 (-1) 1 (-2) 1 (-1) 2
  - 1 * det3 (-1) (-2) 1 2 1 (-2) 1 (-1) 2
  + (-1) * det3 (-1) (-1) 1 2 (-1) (-2) 1 1 2
  - (-1) * det3 (-1) (-1) (-2) 2 (-1) 1 1 1 (-1)

/-- Laplace expansion for the four raw cusp-order rows used in the rank test. -/
theorem raw_cusp_minor_nonzero : rawCuspMinor = -27 := by decide

/-- The arithmetic exclusion for the 025 two-Y minimum mask. -/
theorem mask025_bound {g d r : ℤ} (hg : 1 ≤ g) (hd : 1 ≤ d) (hr : 1 ≤ r) :
    (g-3)*d*(-r)-3*(-r)^2-d^2 ≤ -((d-r)^2+2*r^2) := by
  have H := mul_nonneg (show 0 ≤ g-1 by omega)
    (mul_nonneg (show 0 ≤ d by omega) (show 0 ≤ r by omega))
  linarith only [show (g-3)*d*(-r)-3*(-r)^2-d^2 =
    -((d-r)^2+2*r^2) - (g-1)*(d*r) by ring, H]

theorem mask025_not_unimodular {g d r : ℤ} (hg : 1 ≤ g) (hd : 1 ≤ d) (hr : 1 ≤ r) :
    ((g-3)*d*(-r)-3*(-r)^2-d^2 ≠ 1) ∧
    ((g-3)*d*(-r)-3*(-r)^2-d^2 ≠ -1) := by
  have H := mask025_bound hg hd hr
  have Hr : 1 ≤ r^2 := by nlinarith
  constructor <;> intro Hbad <;> nlinarith [sq_nonneg (d-r)]

/-- Same-Y active pair's determinant is too negative under integer order bounds. -/
theorem same_Y_not_unimodular {x y z t : ℤ}
    (hx : x ≤ -1) (hxy : 1 ≤ x+y) (ht : t ≤ 0) (hzt : 1 ≤ z+t) :
    (x*t-y*z ≠ 1) ∧ (x*t-y*z ≠ -1) := by
  have hy : 2 ≤ y := by omega
  have H₁ := mul_nonneg (show 0 ≤ y-2 by omega) (show 0 ≤ z+t-1 by omega)
  have H₂ := mul_nonneg (show 0 ≤ x+y by omega) (show 0 ≤ -t by omega)
  constructor <;> intro bad <;> nlinarith

#print axioms raw_cusp_minor_nonzero
#print axioms mask025_not_unimodular
#print axioms same_Y_not_unimodular

end Dot2Night11
