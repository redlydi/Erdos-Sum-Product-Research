import Mathlib.Tactic

namespace ShareSextic

/-- On a true product fiber, a sixth-power-class share makes the complementary
share an explicit square in the same representative class. -/
theorem complementary_square {K : Type*} [Field K]
    (x y c t P : K) (hx : x ≠ 0) (hxy : x + y ≠ 0)
    (hz : x*y=P) (hu : x/(x+y)=c*t^6) :
    c*t^6 + c*P*(t^3/x)^2 = 1 := by
  subst P
  have hh := (div_eq_iff hxy).mp hu
  field_simp [hx]
  linear_combination -x * hh

/-- Images on the two cubic equations. These identities do not assert
that uniform Mordell--Lang, the genus or the degree have been formalized. -/
theorem double_cubic {K : Type*} [Field K]
    (c P t w : K) (ht : t ≠ 0) (h : c*t^6+c*P*w^2=1) :
    c*P*w^2=1-c*(t^2)^3 ∧ c*P*(w/t^3)^2=(1/t^2)^3-c := by
  constructor
  · linear_combination h
  · field_simp [ht]
    linear_combination t^6*h

/-- The two projections jointly recover the signed parameter away from
t*w=0, so no undetermined geometric isogeny degree occurs in the inversion. -/
theorem recover_parameter {K : Type*} [Field K] (t w : K) (ht : t ≠ 0) (hw : w ≠ 0) :
    (w/(w/t^3))/(t^2)=t := by
  field_simp [ht, hw]
  ring

#print axioms complementary_square
#print axioms double_cubic
#print axioms recover_parameter
end ShareSextic
