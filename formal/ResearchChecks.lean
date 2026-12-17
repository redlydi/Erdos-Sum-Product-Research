import Lean

namespace SumProduct

/-- Truncating a collision to indices with equal total digits leaves this
    factorization. The common doubly-used factors may be multiplied outside. -/
theorem truncated_cross_factor (a b c d : Int) :
    a * b + c * d - a * c - b * d = (a - d) * (b - c) := by
  simp only [Int.mul_sub, Int.sub_mul, Int.mul_comm]
  omega

/-- If the sum and product of two integer pairs agree, one cannot have a
    non-permutation equality. The p-adic application first forces equal products. -/
theorem sum_product_roots (x y u v : Int)
    (hs : x + y = u + v) (hp : x * y = u * v) :
    (x = u ∧ y = v) ∨ (x = v ∧ y = u) := by
  have hh : x * (u + v) = x * (x + y) := congrArg (fun z : Int => x * z) hs.symm
  have hz : (x - u) * (x - v) = 0 := by
    simp only [Int.mul_add] at hh
    simp only [Int.mul_sub, Int.sub_mul, Int.mul_comm] at *
    omega
  rcases Int.mul_eq_zero.mp hz with h | h
  · left; omega
  · right; omega

#print axioms truncated_cross_factor
#print axioms sum_product_roots

end SumProduct

-- Verified with Lean 4.19.0; only standard Lean axioms are reported above.
