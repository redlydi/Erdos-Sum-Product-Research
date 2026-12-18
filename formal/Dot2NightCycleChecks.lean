import Mathlib.Algebra.Field.Rat
import Mathlib.Tactic.Ring
import Mathlib.Data.Finset.Card
import Mathlib.Data.List.Rotate

namespace Dot2Night9

theorem newton5 (x y : ℚ) :
    x^5 + y^5 = (x+y)^5 - 5*(x+y)^3*(x*y) + 5*(x+y)*(x*y)^2 := by ring

theorem newton6 (x y : ℚ) :
    x^6 + y^6 = (x+y)^6 - 6*(x+y)^4*(x*y) +
      9*(x+y)^2*(x*y)^2 - 2*(x*y)^3 := by ring

theorem newton7 (x y : ℚ) :
    x^7 + y^7 = (x+y)^7 - 7*(x+y)^5*(x*y) +
      14*(x+y)^3*(x*y)^2 - 7*(x+y)*(x*y)^3 := by ring

def plusPairs : List (ℕ × ℕ) :=
  [(102,120),(112,121),(110,132),(88,153),(80,154)]

def minusPairs : List (ℕ × ℕ) :=
  [(80,153),(88,154),(120,121),(102,132),(110,112)]

def plusOperands : List ℕ := plusPairs.flatMap (fun p => [p.1,p.2])
def minusOperands : List ℕ := minusPairs.flatMap (fun p => [p.1,p.2])

theorem equal_products :
    plusPairs.map (fun p => p.1*p.2) = minusPairs.map (fun p => p.1*p.2) := by decide

theorem cyclic_sums :
    (plusPairs.map (fun p => p.1+p.2)).rotate 1 =
      minusPairs.map (fun p => p.1+p.2) := by decide

theorem distinct_cycle_vertices :
    (plusPairs.map (fun p => p.1+p.2)).Nodup ∧
      (plusPairs.map (fun p => p.1*p.2)).Nodup := by decide

theorem same_distinct_operands :
    plusOperands.toFinset = minusOperands.toFinset ∧
      plusOperands.Nodup ∧ minusOperands.Nodup := by decide

theorem operands_in_disjoint_sum_band (x : ℕ) (hx : x ∈ plusOperands.toFinset) :
    80 ≤ x ∧ x ≤ 154 := by
  simp [plusOperands, plusPairs] at hx
  omega

theorem sum_free_fixture (a b : ℕ)
    (ha : a ∈ plusOperands.toFinset) (hb : b ∈ plusOperands.toFinset) :
    a + b ∉ plusOperands.toFinset := by
  intro hc
  have ha' := (operands_in_disjoint_sum_band a ha).1
  have hb' := (operands_in_disjoint_sum_band b hb).1
  have hc' := (operands_in_disjoint_sum_band (a+b) hc).2
  omega

#print axioms newton5
#print axioms newton6
#print axioms newton7
#print axioms equal_products
#print axioms cyclic_sums
#print axioms distinct_cycle_vertices
#print axioms same_distinct_operands
#print axioms sum_free_fixture

end Dot2Night9
