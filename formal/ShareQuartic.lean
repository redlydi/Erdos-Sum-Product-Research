import Mathlib.Tactic

namespace ShareQuartic

/-- An elementary map from an even quartic model to a rational elliptic cubic
(off degenerate coefficients). Only the algebraic identity is asserted here. -/
theorem quartic_to_cubic {K : Type*} [Field K] (a b z v : K)
    (h : v^2 = a*z^4+b) :
    (a*z*v)^2 = (a*z^2)^3 + (a*b)*(a*z^2) := by
  linear_combination a^2*z^2*h

/-- Both model equations on the Fermat quartic. -/
theorem two_models {K : Type*} [Field K] (c d t w : K)
    (hc : c ≠ 0) (hd : d ≠ 0) (h : c*t^4+d*w^4=1) :
    (t^2)^2 = (-d/c)*w^4+1/c ∧
    (w^2)^2 = (-c/d)*t^4+1/d := by
  constructor
  · field_simp [hc]
    linear_combination c*h
  · field_simp [hd]
    linear_combination d*h

/-- The nonzero affine locus is recovered by the two actual projection
coordinates, independent of the ambient heights and isogeny degrees. -/
theorem two_coordinate_inverse {K : Type*} [Field K] (c d t w : K)
    (hc : c ≠ 0) (hd : d ≠ 0) (ht : t ≠ 0) (hw : w ≠ 0) :
    (c^2/d^2)*(((-d/c)*w*t^2)/((-c/d)*t^2))=w ∧
    (d^2/c^2)*(((-c/d)*t*w^2)/((-d/c)*w^2))=t := by
  constructor <;> field_simp [hc, hd, ht, hw] <;> ring

#print axioms quartic_to_cubic
#print axioms two_models
#print axioms two_coordinate_inverse
end ShareQuartic
