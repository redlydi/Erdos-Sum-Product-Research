import Mathlib.Algebra.BigOperators.Field
import Mathlib.Basic.Real.Basic
import Mathlib.Tactic

/-! The sum/product resampling kernel for arbitrary physical edge classes.
Rows are weighted by their actual incidence masses. Zero-mass rows and
deleted classes are handled without an irreducibility hypothesis. -/

namespace AffineCollision.GroupedKernel
open scoped BigOperators

variable {E V G : Type*} [Fintype E] [Fintype V] [DecidableEq V] [DecidableEq G]

noncomputable def bulk (w : E → ℝ) (label : E → G) (g : G) : ℝ :=
  ∑ e, if label e = g then w e else 0
noncomputable def marginal (w : E → ℝ) (owner : E → V) (x : V) : ℝ :=
  ∑ e, if owner e = x then w e else 0

noncomputable def pair (w : E → ℝ) (label : E → G) (keep : G → Bool) (e f : E) : ℝ :=
  if label f = label e ∧ keep (label e) = true then w e * w f / bulk w label (label e) else 0

theorem bulk_nonneg (w : E → ℝ) (hw : ∀ e, 0 ≤ w e) (label : E → G) (g : G) :
    0 ≤ bulk w label g := by
  exact Finset.sum_nonneg fun e _ => by split_ifs <;> first | exact hw e | exact le_rfl

omit [Fintype V] in
theorem marginal_nonneg (w : E → ℝ) (hw : ∀ e, 0 ≤ w e) (owner : E → V) (x : V) :
    0 ≤ marginal w owner x := by
  exact Finset.sum_nonneg fun e _ => by split_ifs <;> first | exact hw e | exact le_rfl

theorem pair_nonneg (w : E → ℝ) (hw : ∀ e, 0 ≤ w e) (label : E → G) (keep : G → Bool)
    (e f : E) : 0 ≤ pair w label keep e f := by
  unfold pair
  split_ifs with h
  · exact div_nonneg (mul_nonneg (hw e) (hw f)) (bulk_nonneg w hw label _)
  · exact le_rfl

theorem pair_symm (w : E → ℝ) (label : E → G) (keep : G → Bool) (e f : E) :
    pair w label keep e f = pair w label keep f e := by
  by_cases h : label f = label e
  · simp [pair, h, mul_comm]
  · simp [pair, h, Ne.symm h]

theorem pair_le (w : E → ℝ) (hw : ∀ e, 0 ≤ w e) (label : E → G) (keep : G → Bool)
    (e : E) : ∑ f, pair w label keep e f ≤ w e := by
  by_cases h : keep (label e) = true
  · have heq : ∑ f, pair w label keep e f =
        (w e / bulk w label (label e)) * bulk w label (label e) := by
      rw [mul_comm, bulk, Finset.sum_mul]
      apply Finset.sum_congr rfl
      intro f _
      simp only [pair, h, and_true]
      split_ifs
      · unfold bulk; ring
      · ring
    rw [heq]
    by_cases hz : bulk w label (label e) = 0
    · simpa [hz] using hw e
    · rw [div_mul_cancel₀ _ hz]
  · simpa [pair, h] using hw e

noncomputable def flow (w : E → ℝ) (owner : E → V) (label : E → G)
    (keep : G → Bool) (x y : V) : ℝ :=
  ∑ e, ∑ f, if owner e = x ∧ owner f = y then pair w label keep e f else 0

omit [Fintype V] in
theorem flow_nonneg (w : E → ℝ) (hw : ∀ e, 0 ≤ w e) (owner : E → V)
    (label : E → G) (keep : G → Bool) (x y : V) : 0 ≤ flow w owner label keep x y :=
  Finset.sum_nonneg fun e _ => Finset.sum_nonneg fun f _ => by
    split_ifs <;> first | exact pair_nonneg w hw label keep e f | exact le_rfl

omit [Fintype V] in
theorem flow_symm (w : E → ℝ) (owner : E → V) (label : E → G)
    (keep : G → Bool) (x y : V) : flow w owner label keep x y = flow w owner label keep y x := by
  unfold flow
  rw [Finset.sum_comm]
  apply Finset.sum_congr rfl
  intro e _
  apply Finset.sum_congr rfl
  intro f _
  rw [pair_symm w label keep f e]
  simp only [and_comm]

theorem flow_row_le (w : E → ℝ) (hw : ∀ e, 0 ≤ w e) (owner : E → V) (label : E → G)
    (keep : G → Bool) (x : V) : ∑ y, flow w owner label keep x y ≤ marginal w owner x := by
  unfold flow marginal
  rw [Finset.sum_comm]
  apply Finset.sum_le_sum
  intro e _
  rw [Finset.sum_comm]
  by_cases hx : owner e = x
  · simp only [hx, true_and]
    have hsum (f : E) :
        (∑ y : V, if owner f = y then pair w label keep e f else 0) = pair w label keep e f := by
      simp [eq_comm (a := owner f)]
    simp_rw [hsum]
    exact pair_le w hw label keep e
  · simp [hx]

noncomputable def kernel (w : E → ℝ) (owner : E → V) (label : E → G)
    (keep : G → Bool) (x y : V) : ℝ :=
  flow w owner label keep x y / marginal w owner x

omit [Fintype V] in
theorem kernel_nonneg (w : E → ℝ) (hw : ∀ e, 0 ≤ w e) (owner : E → V)
    (label : E → G) (keep : G → Bool) (x y : V) : 0 ≤ kernel w owner label keep x y :=
  div_nonneg (flow_nonneg w hw owner label keep x y) (marginal_nonneg w hw owner x)

theorem kernel_rows (w : E → ℝ) (hw : ∀ e, 0 ≤ w e) (owner : E → V)
    (label : E → G) (keep : G → Bool) (x : V) : ∑ y, kernel w owner label keep x y ≤ 1 := by
  unfold kernel
  rw [← Finset.sum_div]
  have hr := flow_row_le w hw owner label keep x
  rcases (marginal_nonneg w hw owner x).eq_or_lt with he | hp
  · simp [← he]
  · apply (div_le_iff₀ hp).mpr
    simpa using hr

theorem marginal_kernel (w : E → ℝ) (hw : ∀ e, 0 ≤ w e) (owner : E → V) (label : E → G)
    (keep : G → Bool) (x y : V) :
    marginal w owner x * kernel w owner label keep x y = flow w owner label keep x y := by
  unfold kernel
  by_cases hz : marginal w owner x = 0
  · have hu : flow w owner label keep x y ≤ ∑ z, flow w owner label keep x z :=
      Finset.single_le_sum (fun z _ => flow_nonneg w hw owner label keep x z) (Finset.mem_univ y)
    have h0 := hu.trans (flow_row_le w hw owner label keep x)
    rw [hz] at h0
    rw [le_antisymm h0 (flow_nonneg w hw owner label keep x y), hz]
    simp
  · rw [mul_comm, div_mul_cancel₀ _ hz]

/-- Detailed balance with the actual incidence marginal, not the uniform row law. -/
theorem detailed_balance (w : E → ℝ) (hw : ∀ e, 0 ≤ w e) (owner : E → V) (label : E → G)
    (keep : G → Bool) (x y : V) :
    marginal w owner x * kernel w owner label keep x y =
      marginal w owner y * kernel w owner label keep y x := by
  simp only [marginal_kernel w hw owner label keep]
  exact flow_symm w owner label keep x y

#print axioms kernel_nonneg
#print axioms kernel_rows
#print axioms detailed_balance

end AffineCollision.GroupedKernel
