import Mathlib.Data.ZMod.Basic
import Mathlib.Tactic.Ring
import Mathlib.Algebra.Order.Ring.Int

abbrev Phase := ZMod 3

def forwardShore (X Z : Phase → ℚ) (i : Phase) := X i * Z (i + 1)
def backwardShore (X Z : Phase → ℚ) (i : Phase) := X i * Z (i - 1)

theorem swap_fast_Y (X Z : Phase → ℚ) (i : Phase) :
    forwardShore Z X i = backwardShore X Z (i + 1) := by
  simp [forwardShore, backwardShore, mul_comm]

theorem swap_fast_U (X Z : Phase → ℚ) (i : Phase) :
    backwardShore Z X i = forwardShore X Z (i - 1) := by
  simp [forwardShore, backwardShore, mul_comm]

theorem positive_wall (A B r s : ℤ)
    (hA : 0 < A) (hB : 0 < B) (hr : 0 < r)
    (hwall : s - r = 2*A+B) :
    (A-s = -r-A-B) ∧
    (-s-A-B < B-r) ∧ (-s-A-B < r+s+A) ∧
    (r+s+B > A-s) ∧ ((A-s)-(-s-A-B)=2*A+B) := by
  omega

theorem actual_minimum_normalization (A r : ℤ)
    (_hA : 0 < A) (hr : |r| ≥ A) (hr2 : |r+A| ≥ A) :
    r ≥ A ∨ r ≤ -2*A := by
  by_cases hn : 0 ≤ r
  · rw [abs_of_nonneg hn] at hr
    omega
  · rw [abs_of_neg (by omega : r < 0)] at hr
    by_cases hn2 : 0 ≤ r+A
    · rw [abs_of_nonneg hn2] at hr2
      omega
    · rw [abs_of_neg (by omega : r + A < 0)] at hr2
      omega

theorem positive_min_entry_expansion (A Q P r s d : ℤ)
    (hP : r = A+P) (hd : r*(A+Q)-s*A=d) :
    A*(s-r-Q)=P*Q-d := by
  rw [← hd, hP]
  ring

theorem negative_min_entry_expansion (A Q P r s d : ℤ)
    (hP : r = -2*A-P) (hd : r*(A+Q)-s*A=d) :
    A*(r-2*Q-s)=P*Q+d := by
  rw [← hd, hP]
  ring

#print axioms swap_fast_Y
#print axioms swap_fast_U
#print axioms positive_wall
#print axioms actual_minimum_normalization
#print axioms positive_min_entry_expansion
#print axioms negative_min_entry_expansion
