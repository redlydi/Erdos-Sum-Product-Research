import Mathlib.Algebra.Field.Rat
import Mathlib.Tactic.Ring
import Mathlib.Tactic.NormNum

namespace Dot2Night10

def determinant (a b c d : ℚ) : ℚ := a*d-b*c

def witness (x₀ y₀ x₁ y₁ x₂ y₂ x₃ y₃ : ℚ) : ℚ :=
  4 * determinant x₀ y₀ x₁ y₁ * determinant x₂ y₂ x₃ y₃
    - determinant x₀ y₀ x₂ y₂ * determinant x₁ y₁ x₃ y₃

theorem witness_covariant (a b c d x₀ y₀ x₁ y₁ x₂ y₂ x₃ y₃ : ℚ) :
  witness (a*x₀+b*y₀) (c*x₀+d*y₀) (a*x₁+b*y₁) (c*x₁+d*y₁)
    (a*x₂+b*y₂) (c*x₂+d*y₂) (a*x₃+b*y₃) (c*x₃+d*y₃) =
      (determinant a b c d)^2 * witness x₀ y₀ x₁ y₁ x₂ y₂ x₃ y₃ := by
  unfold witness determinant
  ring

theorem witness_fixture : witness 3 1 10 3 17 5 24 7 = 0 := by
  norm_num [witness, determinant]

theorem witness_fixture_transformed (a b c d : ℚ) :
  witness (a*3+b*1) (c*3+d*1) (a*10+b*3) (c*10+d*3)
    (a*17+b*5) (c*17+d*5) (a*24+b*7) (c*24+d*7) = 0 := by
  rw [witness_covariant, witness_fixture, mul_zero]

theorem log_derivative_numerator (x h a c : ℚ) :
    a*(x+h)+c*x=(a+c)*x+a*h := by ring

theorem shear_cot_recurrence {x : ℚ} (hx : x ≠ 0) :
    4*x*(1+(x-1)^2/(4*x))=(1+x)^2 := by
  have hn : 4*x ≠ 0 := mul_ne_zero (by norm_num) hx
  calc
    4*x*(1+(x-1)^2/(4*x)) = 4*x + 4*x*((x-1)^2/(4*x)) := by ring
    _ = 4*x+(x-1)^2 := by rw [mul_div_cancel₀ _ hn]
    _ = (1+x)^2 := by ring

def poleMass (orders : List ℤ) : ℤ :=
  (orders.map (fun v => max (-v) 0)).sum

theorem pole_gap_direct :
    poleMass [6,-3,-3] = 6 ∧ poleMass [3,-3,0] = 3 := by decide

theorem pole_gap_inverse :
    poleMass [-6,3,3] = 6 ∧ poleMass [-3,3,0] = 3 := by decide

#print axioms pole_gap_direct
#print axioms pole_gap_inverse
#print axioms witness_covariant
#print axioms witness_fixture
#print axioms witness_fixture_transformed
#print axioms log_derivative_numerator
#print axioms shear_cot_recurrence

end Dot2Night10
