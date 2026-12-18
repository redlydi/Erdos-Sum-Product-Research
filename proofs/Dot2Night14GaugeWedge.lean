import Mathlib.Algebra.Field.Rat
import Mathlib.Tactic.Ring
import Mathlib.Tactic.Linarith

namespace Dot2Night14

theorem wedge_identity {y Y h z : ℚ} (H : y - h = (Y - h) * z) :
    y - Y*z - h + h*z = 0 := by
  ring_nf at H ⊢
  linarith only [H]

theorem wedge_pairing_degeneracy {y Y h z : ℚ}
    (hh : h ≠ 0) (hy : 0 < y) (hz : 0 < z) (hz1 : z ≠ 1)
    (hx : 0 < y - h)
    (H : (y - Y*z = 0 ∧ -h + h*z = 0) ∨
         (y - h = 0 ∧ -Y*z + h*z = 0) ∨
         (y + h*z = 0 ∧ -Y*z - h = 0)) :
    h < 0 ∧ y*Y = h^2 := by
  rcases H with H | H | H
  · have H0 : h * (z - 1) = 0 := by
      ring_nf at H ⊢
      linarith only [H.2]
    rcases mul_eq_zero.mp H0 with h0 | z0
    · exact (hh h0).elim
    · exact (hz1 (by linarith only [z0])).elim
  · exfalso
    linarith only [H.1, hx]
  · have hyp : y = -(h*z) := by linarith only [H.1]
    have hYP : Y*z = -h := by linarith only [H.2]
    refine ⟨?_, ?_⟩
    · by_contra! hnon
      have hnon_prod : 0 ≤ h*z := mul_nonneg hnon hz.le
      linarith only [hyp, hnon_prod, hy]
    · calc
        y*Y = -(h*z)*Y := congrArg (fun t : ℚ => t*Y) hyp
        _ = -h*(Y*z) := by ring
        _ = h^2 := by rw [hYP]; ring

theorem wedge_regular_of_positive_shift {y Y h z : ℚ}
    (hh : 0 < h) (hy : 0 < y) (hz : 0 < z) (hz1 : z ≠ 1)
    (hx : 0 < y - h) :
    ¬ ((y - Y*z = 0 ∧ -h + h*z = 0) ∨
       (y - h = 0 ∧ -Y*z + h*z = 0) ∨
       (y + h*z = 0 ∧ -Y*z - h = 0)) := by
  intro H
  linarith only [hh, (wedge_pairing_degeneracy (ne_of_gt hh) hy hz hz1 hx H).1]

theorem wedge_exception_unique {y Y Z h : ℚ}
    (hy : 0 < y) (H : y*Y = h^2) (H' : y*Z = h^2) : Y = Z := by
  have H0 : y*(Y-Z) = 0 := by
    ring_nf
    linarith only [H, H']
  rcases mul_eq_zero.mp H0 with h0 | d0
  · linarith only [hy, h0]
  · linarith only [d0]

#print axioms wedge_identity
#print axioms wedge_pairing_degeneracy
#print axioms wedge_regular_of_positive_shift
#print axioms wedge_exception_unique
end Dot2Night14
