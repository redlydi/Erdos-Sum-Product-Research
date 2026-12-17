import Mathlib.Algebra.Polynomial.Div
import Mathlib.Tactic.Ring
import Mathlib.Tactic.FieldSimp

namespace RoundSixteenPins

open Polynomial

/-- Two monic rational words, represented with equal numerator/denominator
degrees and value one at infinity, are distinguished by a finite jet at zero.
Here the input is the cross numerator after clearing the unit denominators. -/
theorem monic_cross_jet {K : Type*} [Field K] (p q : K[X]) (k : ℕ)
    (hp : p.Monic) (hq : q.Monic) (dp : p.natDegree = k) (dq : q.natDegree = k)
    (hjet : X ^ k ∣ p - q) : p = q := by
  have ep : p.degree = (k : WithBot ℕ) := (degree_eq_natDegree hp.ne_zero).trans (congrArg (fun n : ℕ => (n : WithBot ℕ)) dp)
  have eqd : q.degree = (k : WithBot ℕ) := (degree_eq_natDegree hq.ne_zero).trans (congrArg (fun n : ℕ => (n : WithBot ℕ)) dq)
  have dl := degree_sub_lt (ep.trans eqd.symm) hp.ne_zero (hp.trans hq.symm)
  apply sub_eq_zero.mp
  apply eq_zero_of_dvd_of_degree_lt hjet
  simpa only [degree_X_pow, ep] using dl

/-- Forward implication from actual equality of the first d+e coefficients
of the cross products for a pair of words of degrees d and e. -/
theorem two_word_axis {K : Type*} [Field K] (p q u v : K[X])
    (hp : p.Monic) (hq : q.Monic) (hu : u.Monic) (hv : v.Monic)
    (hd : q.natDegree = p.natDegree) (he : u.natDegree = v.natDegree)
    (hjet : ∀ i < p.natDegree + v.natDegree, (p*v).coeff i = (q*u).coeff i) :
    p*v = q*u := by
  apply monic_cross_jet _ _ (p.natDegree + v.natDegree) (hp.mul hv) (hq.mul hu)
  · exact natDegree_mul hp.ne_zero hv.ne_zero
  · rw [natDegree_mul hq.ne_zero hu.ne_zero, hd, he]
  · apply X_pow_dvd_iff.mpr
    intro i hi
    rw [coeff_sub, hjet i hi, sub_self]

/-- Exact factorization of the fixed-index conic. -/
theorem index_conic {K : Type*} [Field K] (X Y r : K) (hr : r ≠ 0) :
    (r*X+r⁻¹*Y)^2+(X+Y)^2-(r+r⁻¹)*(r*X+r⁻¹*Y)*(X+Y)
      = -(r-r⁻¹)^2*(X*Y) := by
  field_simp
  ring

/-- Clearing a rational ratio recovers both chart coordinates linearly. -/
theorem chart_operands {K : Type*} [Field K] (X Y A B : K)
    (hA : A ≠ 0) (hB : B ≠ 0) :
    ((A^2-B^2)*X = A*B*((A/B)*X+(B/A)*Y)-B^2*(X+Y)) ∧
    ((A^2-B^2)*Y = A^2*(X+Y)-A*B*((A/B)*X+(B/A)*Y)) := by
  constructor <;> field_simp <;> ring

#print axioms monic_cross_jet
#print axioms two_word_axis
#print axioms index_conic
#print axioms chart_operands

end RoundSixteenPins
