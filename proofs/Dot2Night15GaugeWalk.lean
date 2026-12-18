import Mathlib.Algebra.Field.Rat
import Mathlib.Tactic.Ring
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp

namespace Dot2Night15

theorem closing_calibration
    {g c d P_c P_d T_c T_d r h v : ℚ}
    (hc : c = P_c*g + T_c) (hd : d = P_d*g + T_d)
    (he : d = r*c + h/v) :
    (P_d - r*P_c)*g = r*T_c + h/v - T_d := by
  rw [hc, hd] at he
  ring_nf at he ⊢
  linarith only [he]

theorem physical_diagonal_chart
    {h u v c d P_c P_d : ℚ}
    (hu : u ≠ 0) (hv : v ≠ 0)
    (hc : P_c ≠ 0) (hd : P_d ≠ 0)
    (he : d*v-c*u = h) (ha : P_d = (u/v)*P_c) :
    u*P_c = v*P_d ∧ h/(u*P_c) = d/P_d-c/P_c := by
  have ht : u*P_c = v*P_d := by
    rw [ha]
    field_simp [hv]
  refine ⟨ht, ?_⟩
  rw [← he, sub_div]
  congr 1
  · rw [ht]
    field_simp [hv, hd]; ring
  · field_simp [hu, hc]; ring

#print axioms closing_calibration
#print axioms physical_diagonal_chart
end Dot2Night15
