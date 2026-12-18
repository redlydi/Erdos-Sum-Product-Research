import Mathlib.Algebra.Field.Rat
import Mathlib.Tactic.Ring
import Mathlib.Tactic.FieldSimp

namespace Dot2Night14

theorem chart_move_line
    {c d u v x y h U V S T : ℚ}
    (hh : h ≠ 0) (hU : U ≠ 0) (hV : V ≠ 0)
    (hx : x = c*u) (hy : y = d*v) (hhv : h = y-x)
    (hS : S = U*u) (hT : T = V*v) :
    -(c/(h*U))*S + (d/(h*V))*T = 1 := by
  rw [hS, hT]
  field_simp [hh, hU, hV]
  rw [hhv, hx, hy]
  ring

theorem chart_move_reciprocal
    {c d u v x y h U V S T : ℚ}
    (hh : h ≠ 0) (hU : U ≠ 0) (hV : V ≠ 0)
    (hx : x = c*u) (hy : y = d*v) (hhv : h = y-x)
    (hS : S = U*u) (hT : T = V*v) :
    -(c*S/h)/U + (d*T/h)/V = 1 := by
  rw [hS, hT]
  field_simp [hh, hU, hV]
  rw [hhv, hx, hy]
  ring

theorem chart_readout_forward
    {c d u v h U V S T A B : ℚ}
    (hh : h ≠ 0) (hU : U ≠ 0) (hV : V ≠ 0)
    (hS : S = U*u) (hT : T = V*v)
    (ha : A = c/(h*U)) (hb : B = d/(h*V)) :
    c*u = h*A*S ∧ d*v = h*B*T := by
  rw [ha, hb, hS, hT]
  constructor <;> field_simp [hh, hU, hV] <;> ring

theorem chart_readout_reverse
    {c d u v h U V S T A B : ℚ}
    (hh : h ≠ 0) (hU : U ≠ 0) (hV : V ≠ 0)
    (hS : S = U*u) (hT : T = V*v)
    (ha : A = c*S/h) (hb : B = d*T/h) :
    c*u = h*A/U ∧ d*v = h*B/V := by
  rw [ha, hb, hS, hT]
  constructor <;> field_simp [hh, hU, hV] <;> ring

#print axioms chart_move_line
#print axioms chart_move_reciprocal
#print axioms chart_readout_forward
#print axioms chart_readout_reverse
end Dot2Night14
