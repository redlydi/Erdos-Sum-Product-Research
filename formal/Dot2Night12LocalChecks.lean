import Mathlib.Algebra.Field.Rat
import Mathlib.Tactic.Ring
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.NormNum

-- Actual physical left-coordinate injectivity gives a gauge injection on a normalized fibre.
theorem equal_left_of_equal_gauge {x₁ x₂ c₁ c₂ u₁ u₂ : ℚ}
    (h₁ : x₁ = c₁ * u₁) (h₂ : x₂ = c₂ * u₂)
    (hc : c₁ = c₂) (hu : u₁ = u₂) : x₁ = x₂ := by
  rw [h₁, h₂, hc, hu]

-- Shared two-shore product of the three cyclic adjacent ratios.
theorem cyclic_ratio_telescope {a b c : ℚ} (ha : a ≠ 0) (hb : b ≠ 0) (hc : c ≠ 0) :
    (b / c) * (c / a) * (a / b) = 1 := by
  field_simp

theorem two_agreeing_cyclic_ratios {a b c : ℚ} (_ha : a ≠ 0) (hb : b ≠ 0) (hc : c ≠ 0)
    (h : b / c = a / b) : b ^ 3 = a * b * c := by
  have H := (div_eq_div_iff hc hb).mp h
  calc b ^ 3 = b * (b * b) := by ring
       _ = b * (a * c) := by rw [H]
       _ = a * b * c := by ring

-- The two principal gauges can be modeled without imposing any relation on their signs in this identity.
theorem affine_elimination {h c d u v : ℚ} (hd : d ≠ 0) :
    d * v - c * u = h ↔ v = (h + c * u) / d := by
  rw [eq_div_iff hd]
  constructor <;> intro H <;> linarith

#print axioms equal_left_of_equal_gauge
#print axioms cyclic_ratio_telescope
#print axioms two_agreeing_cyclic_ratios
#print axioms affine_elimination
