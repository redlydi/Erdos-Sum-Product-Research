import Mathlib.Tactic.Ring
import Mathlib.Tactic.FieldSimp

namespace RoundSixteenProjective

/-- Coincidence between two distinct complementary preimages of an index is
a single linear condition in that index, after clearing the Mobius denominators. -/
theorem complementary_dyad {K : Type*} [Field K] (a b c d P Q x : K) (hx : x ≠ 0) :
    (a*x+b)*(a*(P/x)+b) - Q*((c*x+d)*(c*(P/x)+d)) =
      (a*b-Q*c*d)*(x+P/x) + a^2*P+b^2-Q*(c^2*P+d^2) := by
  field_simp
  ring

/-- A nonzero index polynomial of degree at most one cannot give two
different doubled source indices. This statement includes constant polynomials. -/
theorem unique_double_index {K : Type*} [Field K] (u v t s : K)
    (hne : u ≠ 0 ∨ v ≠ 0) (ht : u*t+v = 0) (hs : u*s+v = 0) : t = s := by
  have h : u*(t-s)=0 := by
    calc u*(t-s) = (u*t+v)-(u*s+v) := by ring
         _ = 0 := by rw [ht,hs,sub_self]
  rcases mul_eq_zero.mp h with hu | hh
  · rcases hne with hn | hn
    · exact (hn hu).elim
    · exact (hn (by simpa [hu] using ht)).elim
  · exact sub_eq_zero.mp hh

#print axioms complementary_dyad
#print axioms unique_double_index

end RoundSixteenProjective
