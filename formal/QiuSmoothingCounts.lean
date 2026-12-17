import Std
/-! Unconditional finite-moment kernels for §3.1, with no entropy assumptions. -/
namespace QiuSmoothing

def sumZ : List Int → Int
  | [] => 0
  | x :: xs => x + sumZ xs

def sqZ : List Int → Int
  | [] => 0
  | x :: xs => x*x + sqZ xs

private theorem two_mul_le_sq (a b : Int) : 2*(a*b) ≤ a*a+b*b := by
  have h : 0 ≤ (a-b)*(a-b) := by
    by_cases hn : 0 ≤ a-b
    · exact Int.mul_nonneg hn hn
    · exact Int.mul_nonneg_of_nonpos_of_nonpos (by omega) (by omega)
  simp only [Int.sub_mul, Int.mul_sub] at h
  rw [Int.mul_comm b a] at h
  omega

private theorem cross_bound (xs : List Int) (a : Int) :
    2*(a*sumZ xs) ≤ (xs.length : Int)*(a*a)+sqZ xs := by
  induction xs with
  | nil => simp [sumZ,sqZ]
  | cons x xs ih =>
    have h := two_mul_le_sq a x
    simp only [sumZ,sqZ,List.length_cons,Int.natCast_add,Int.cast_ofNat_Int,
      Int.add_mul,Int.one_mul,Int.mul_add]
    omega

/-- Finite unweighted Cauchy-Schwarz, on the full array of multiplicities
including zero entries. -/
theorem sum_sq_bound (xs : List Int) :
    sumZ xs * sumZ xs ≤ (xs.length : Int)*sqZ xs := by
  induction xs with
  | nil => simp [sumZ,sqZ]
  | cons x xs ih =>
    have h := cross_bound xs x
    simp only [sumZ,sqZ,List.length_cons,Int.natCast_add,Int.cast_ofNat_Int,
      Int.add_mul,Int.one_mul,Int.mul_add]
    rw [Int.mul_comm (sumZ xs) x]
    omega

end QiuSmoothing

#print axioms QiuSmoothing.sum_sq_bound
