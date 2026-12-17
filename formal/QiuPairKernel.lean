import Mathlib.Algebra.BigOperators.Field
import Mathlib.Data.Fintype.BigOperators
import Mathlib.Tactic

/-! §4.2. The actual partner-resampling kernel, constructed from ANY
partition of selected ordered pairs. `none` is the discarded part of the
square. Only used labels should be indexed. No row or column assumption. -/
namespace QiuPairs
variable {V L : Type*} [Fintype V] [Fintype L] [DecidableEq L]

/-- How many partners of `x` are in label `l`? Rational to allow division. -/
def count (g : V × V → Option L) (x : V) (l : L) : ℚ :=
  ∑ y : V, if g (x,y) = some l then 1 else 0

def size (g : V × V → Option L) (l : L) : ℚ := ∑ x : V, count g x l

/-- First choose partner uniformly, then choose a uniform representation
inside its group. The resulting transition is marginalized over all partners. -/
def kernel (g : V × V → Option L) (x y : V) : ℚ :=
  (∑ l : L, count g x l * count g y l / size g l) / Fintype.card V

omit [Fintype L] in
private theorem count_nonneg (g : V × V → Option L) (x l) : 0 ≤ count g x l := by
  unfold count; apply Finset.sum_nonneg; intro i _; split <;> norm_num

theorem kernel_nonneg (g : V × V → Option L) (x y : V) : 0 ≤ kernel g x y := by
  unfold kernel; apply div_nonneg _ (by positivity); apply Finset.sum_nonneg; intro l _
  exact div_nonneg (mul_nonneg (count_nonneg _ _ _) (count_nonneg _ _ _))
    (Finset.sum_nonneg fun _ _ => count_nonneg _ _ _)

theorem kernel_symm (g : V × V → Option L) (x y : V) : kernel g x y = kernel g y x := by
  unfold kernel; simp_rw [mul_comm (count g x _) (count g y _)]

/-- Sum of row entries equals the proportion of retained partners. -/
theorem row_identity (g : V × V → Option L) (x : V) (hu : ∀ l, size g l ≠ 0) :
    ∑ y : V, kernel g x y = (∑ z : V, if (g (x,z)).isSome then (1:ℚ) else 0) / Fintype.card V := by
  simp only [kernel, ← Finset.sum_div]; rw [Finset.sum_comm]
  have h : ∀ l : L, (∑ y : V, count g x l * count g y l / size g l) = count g x l := by
    intro l; rw [← Finset.sum_div, ← Finset.mul_sum]; change _ * size g l / size g l = _
    exact mul_div_cancel_right₀ _ (hu l)
  simp_rw [h]; unfold count; rw [Finset.sum_comm]; congr 1; apply Finset.sum_congr rfl
  intro z _; cases hz : g (x,z) with
  | none => simp
  | some l => simp

/-- Selecting some pairs, regrouping, and resampling cannot add mass. -/
theorem row_substochastic [Nonempty V] (g : V × V → Option L) (x : V)
    (hu : ∀ l, size g l ≠ 0) : ∑ y : V, kernel g x y ≤ 1 := by
  rw [row_identity g x hu]; apply (div_le_iff₀ (by exact_mod_cast Fintype.card_pos : 0 < (Fintype.card V : ℚ))).2
  simp only [one_mul]; calc _ ≤ ∑ _z : V, (1:ℚ) := Finset.sum_le_sum fun z _ => by split <;> norm_num
                            _ = _ := by simp

theorem column_substochastic [Nonempty V] (g : V × V → Option L) (y : V)
    (hu : ∀ l, size g l ≠ 0) : ∑ x : V, kernel g x y ≤ 1 := by
  simp_rw [kernel_symm g _ y]; exact row_substochastic g y hu

#print axioms row_identity
#print axioms row_substochastic
#print axioms column_substochastic
end QiuPairs
