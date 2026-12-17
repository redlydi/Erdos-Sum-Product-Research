import Mathlib.Tactic.Ring
import Mathlib.Tactic.LinearCombination

namespace RoundSeventeenChartAudit

/-- Cleared logarithmic derivative on r²=s²-T. Here u,v,w are the
putative derivatives of s,r,T, with the tangency relation stated explicitly.
Using -r and -v gives the opposite sheet. No analytic derivative is assumed. -/
theorem sheet_log_numerator {K : Type*} [Field K] (s r T u v w : K)
    (hc : r^2 = s^2-T) (ht : 2*r*v = 2*s*u-w) :
    r*(2*T*(u+v)-(s+r)*w) = (s+r)*(2*T*u-s*w) := by
  linear_combination T * ht - w * hc

/-- For constant J the square of the linear base coordinate divided by
the conic parameter has zero derivative, after clearing denominators. -/
theorem constant_slope_cone {K : Type*} [Field K] (s J T u w : K)
    (h : 2*T*u = (s+J)*w) :
    2*(s+J)*u*T - (s+J)^2*w = 0 := by
  linear_combination (s+J) * h

/-- The projective inverse x=-N/L at L≠0 forces precisely the
quadratic equation that is retained by common specialization. -/
theorem inverse_eliminant {K : Type*} [Field K] (x s p L N : K)
    (h1 : x^2-s*x+p = 0) (h2 : L*x+N=0) :
    N^2+s*N*L+p*L^2=0 := by
  linear_combination L^2 * h1 + (N-L*x+s*L) * h2

/-- Fixed all-equal leg values force a repeated root on the positive triple-bin quartic.
This certifies the factorization used to exclude a fixed point of the cyclic action. -/
theorem equal_triple_double_root {K : Type*} [Field K] (z X : K) :
    (((3*z+3*z^2)*X - X^2 - z^3)^2 - 4*z^3*X*(X+1)^2) =
      (X-z)^2 * (X^2-(4*z+6*z^2+4*z^3)*X+z^4) := by
  ring

/-- Algebra behind the torsion grid for the crossed boundary pairing.
If e kills D-O-η and 3 kills η, then 3e kills D-O. -/
theorem crossed_torsion_grid {A : Type*} [AddCommGroup A] (O D eta : A) (e : ℕ)
    (h : e • (D-O-eta)=0) (ht : (3:ℕ) • eta=0) :
    (3*e) • (D-O)=0 := by
  have he : e • (D-O)=e • eta := by
    exact sub_eq_zero.mp (by simpa only [smul_sub] using h)
  calc (3*e) • (D-O) = (3:ℕ) • (e • (D-O)) := mul_smul .. 
     _ = (3:ℕ) • (e • eta) := by rw [he]
     _ = e • ((3:ℕ) • eta) := smul_comm .. 
     _ = 0 := by rw [ht, smul_zero]

#print axioms equal_triple_double_root
#print axioms crossed_torsion_grid
#print axioms sheet_log_numerator
#print axioms constant_slope_cone
#print axioms inverse_eliminant

end RoundSeventeenChartAudit
