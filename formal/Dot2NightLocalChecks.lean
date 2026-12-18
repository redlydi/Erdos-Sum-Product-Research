import Mathlib.Algebra.Field.Rat
import Mathlib.Tactic.Ring
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.NormNum

namespace Dot2Night

/-- Only the unordered pair can satisfy both products at a fixed nonzero shift. -/
theorem shifted_products_pin_pair {x y u v h : ℚ} (hh : h ≠ 0)
    (hp : x * y = u * v)
    (hs : (x + h) * (y + h) = (u + h) * (v + h)) :
    (x = u ∧ y = v) ∨ (x = v ∧ y = u) := by
  have hhx : h * ((x + y) - (u + v)) = 0 := by
    calc
      _ = ((x + h) * (y + h) - (u + h) * (v + h)) - (x * y - u * v) := by ring
      _ = 0 := by rw [hs, hp]; ring
  have hsum : x + y = u + v := sub_eq_zero.mp ((mul_eq_zero.mp hhx).resolve_left hh)
  have hz : (x - u) * (x - v) = 0 := by
    calc
      _ = x * ((x + y) - (u + v)) - (x * y - u * v) := by ring
      _ = 0 := by rw [hsum, hp]; ring
  rcases mul_eq_zero.mp hz with hxu | hxv
  · have hx : x = u := sub_eq_zero.mp hxu
    exact Or.inl ⟨hx, by linarith⟩
  · have hx : x = v := sub_eq_zero.mp hxv
    exact Or.inr ⟨hx, by linarith⟩

/-- Two nonzero repeated centered cusp triples cannot have norm gap six.
The integer amplitudes below are measured after dividing by the pole rate. -/
theorem no_unit_square_gap {a b : ℤ} (hb : b ≠ 0) :
    a ^ 2 - b ^ 2 ≠ 1 := by
  intro h
  have fa : (a - b) * (a + b) = 1 := by nlinarith
  rcases le_or_gt 0 (a - b) with h₁ | h₁ <;>
    rcases le_or_gt 0 (a + b) with h₂ | h₂
  · have i₁ : 1 ≤ a-b := by
      by_contra hn
      have : a-b = 0 := by omega
      simp [this] at fa
    have i₂ : 1 ≤ a+b := by
      by_contra hn
      have : a+b = 0 := by omega
      simp [this] at fa
    have u₁ : a-b ≤ 1 := by nlinarith [mul_nonneg h₁ (show 0 ≤ a+b-1 by omega)]
    have u₂ : a+b ≤ 1 := by nlinarith [mul_nonneg h₂ (show 0 ≤ a-b-1 by omega)]
    exact hb (by omega)
  · have := mul_nonpos_of_nonneg_of_nonpos h₁ (le_of_lt h₂)
    linarith
  · have := mul_nonpos_of_nonpos_of_nonneg (le_of_lt h₁) h₂
    linarith
  · have i₁ : 1 ≤ -(a-b) := by omega
    have i₂ : 1 ≤ -(a+b) := by omega
    have fn : (-(a-b)) * (-(a+b)) = 1 := by nlinarith
    have u₁ : -(a-b) ≤ 1 := by
      nlinarith [mul_nonneg (show 0 ≤ -(a-b) by omega)
        (show 0 ≤ -(a+b)-1 by omega)]
    have u₂ : -(a+b) ≤ 1 := by
      nlinarith [mul_nonneg (show 0 ≤ -(a+b) by omega)
        (show 0 ≤ -(a-b)-1 by omega)]
    exact hb (by omega)

theorem no_two_repeated_cusp_norms {a b : ℤ} (ha : a ≠ 0) (hb : b ≠ 0) :
    6 * a ^ 2 - 6 * b ^ 2 ≠ 6 ∧ 6 * a ^ 2 - 6 * b ^ 2 ≠ -6 := by
  constructor <;> intro H
  · exact (no_unit_square_gap (a := a) (b := b) hb) (by linarith)
  · exact (no_unit_square_gap (a := b) (b := a) ha) (by linarith)

theorem slopes_last_uniform_rung_strict :
    ((899999 : ℚ) / 150000) < 6 - 1 / (4 ^ (9 : ℕ)) := by norm_num

theorem shifts_one_center_last_strict :
    ((1049999 : ℚ) / 150000) < 7 - 1 / (2 ^ (27 : ℕ)) := by norm_num

theorem slopes_weak_arithmetic_rung_strict :
    ((900022 : ℚ) / 150000) <
      6 + (19 : ℚ)/125000 - (1 + (19 : ℚ)/125000)/(4 ^ (9 : ℕ)) := by
  norm_num

theorem strong_branch_log_base_check : (169 : ℕ)^16 < 2^119 := by norm_num

theorem strong_branch_strict_at_log_upper_bound :
    ((900022 : ℚ) / 150000) <
      (85 : ℚ)/2 * (1 - (19 : ℚ)/125000 * (1761/2 + 640 * (119/16))) := by
  norm_num


/-- Two centered minimum-gap lists sharing their smallest gap cannot have
Eisenstein norm difference nine, as required for effective unimodular cusps. -/
theorem shared_gap_forbidden {d a b : ℤ} (hd : 1 ≤ d) (ha : d ≤ a)
    (hb : d ≤ b) (hdiv : 3 ∣ a - b) :
    (a - b) * (a + b - d) ≠ 9 ∧ (a - b) * (a + b - d) ≠ -9 := by
  obtain ⟨k, hk⟩ := hdiv
  rcases lt_trichotomy k 0 with hn | hz | hp
  · have hb3 : a + 3 ≤ b := by omega
    have d1 : 3 ≤ b-a := by omega
    have d2 : 4 ≤ a+b-d := by omega
    have hprod : 12 ≤ (b-a)*(a+b-d) := by
      nlinarith [mul_nonneg (show 0 ≤ b-a-3 by omega)
        (show 0 ≤ a+b-d-4 by omega)]
    constructor <;> intro H <;> nlinarith
  · have hab : a=b := by omega
    simp [hab]
  · have ha3 : b + 3 ≤ a := by omega
    have d1 : 3 ≤ a-b := by omega
    have d2 : 4 ≤ a+b-d := by omega
    have hprod : 12 ≤ (a-b)*(a+b-d) := by
      nlinarith [mul_nonneg (show 0 ≤ a-b-3 by omega)
        (show 0 ≤ a+b-d-4 by omega)]
    constructor <;> intro H <;> linarith

/-- If one minimum-gap list repeats its smallest gap, a strictly higher
second centered list differs in its Eisenstein norm by more than nine. -/
theorem double_gap_forbidden {d a b : ℤ} (hd : 1 ≤ d) (ha : d < a)
    (hb : d < b) (hdiv : 3 ∣ d) (hcenter : 3 ∣ a + b) :
    9 < a^2 - a*b + b^2 - d^2 := by
  have hd3 : 3 ≤ d := by omega
  have hs : 3 ≤ (a-d)+(b-d) := by omega
  have hlin : 9 ≤ d*((a-d)+(b-d)) := by
    nlinarith [mul_nonneg (show 0 ≤ d-3 by omega)
      (show 0 ≤ (a-d)+(b-d)-3 by omega)]
  have hpos : 1 ≤ (a-d)*(b-d) := by
    nlinarith [mul_nonneg (show 0 ≤ a-d-1 by omega)
      (show 0 ≤ b-d-1 by omega)]
  nlinarith [sq_nonneg (a-b)]

#print axioms shared_gap_forbidden
#print axioms double_gap_forbidden
#print axioms strong_branch_log_base_check
#print axioms strong_branch_strict_at_log_upper_bound
#print axioms shifted_products_pin_pair
#print axioms no_two_repeated_cusp_norms
#print axioms slopes_last_uniform_rung_strict
#print axioms shifts_one_center_last_strict
#print axioms slopes_weak_arithmetic_rung_strict

end Dot2Night
