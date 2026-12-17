import Mathlib.Data.Rat.Defs
import Mathlib.Tactic.LinearCombination
import Mathlib.Algebra.BigOperators.Group.List.Basic

namespace Dot2Local

theorem dvd_list_sum (p : ℤ) (xs : List ℤ)
    (h : ∀ x ∈ xs, p ∣ x) : p ∣ xs.sum := by
  induction xs with
  | nil => simp
  | cons x xs ih =>
    rw [List.sum_cons]
    obtain ⟨a, ha⟩ := h x (by simp)
    obtain ⟨b, hb⟩ := ih (by
      intro y hy
      exact h y (by simp [hy]))
    exact ⟨a+b, by linear_combination ha+hb⟩

theorem one_nondivisible_term (p x : ℤ) (xs : List ℤ)
    (hx : ¬ p ∣ x) (h : ∀ y ∈ xs, p ∣ y) : x + xs.sum ≠ 0 := by
  intro he
  obtain ⟨a, ha⟩ := dvd_list_sum p xs h
  exact hx ⟨-a, by linear_combination he-ha⟩

theorem three_path_polynomial (P Q x y z : ℚ)
    (hp : P*y=x*z) (hq : Q*(1+y)=(1+x)*(1+z)) :
    (Q-P)*x*z=P*(x+z+1-Q) := by
  linear_combination P*hq - Q*hp

theorem three_path_degenerate (P Q x y z : ℚ)
    (hp : P*y=x*z) (hq : Q*(1+y)=(1+x)*(1+z)) (he : Q=P+1) :
    x=P ∨ z=P := by
  have h := three_path_polynomial P Q x y z hp hq
  rw [he] at h
  have hxz : (x-P)*(z-P)=0 := by linear_combination h
  rcases mul_eq_zero.mp hxz with hx | hz
  · exact Or.inl (sub_eq_zero.mp hx)
  · exact Or.inr (sub_eq_zero.mp hz)

theorem three_path_recovery (P Q x y z : ℚ)
    (hp : P*y=x*z) (hq : Q*(1+y)=(1+x)*(1+z))
    (h : (Q-P)*x-P ≠ 0) : z=P*(x+1-Q)/((Q-P)*x-P) := by
  apply (eq_div_iff h).2
  linear_combination three_path_polynomial P Q x y z hp hq

end Dot2Local

#print axioms Dot2Local.dvd_list_sum
#print axioms Dot2Local.one_nondivisible_term
#print axioms Dot2Local.three_path_polynomial
#print axioms Dot2Local.three_path_degenerate
#print axioms Dot2Local.three_path_recovery
