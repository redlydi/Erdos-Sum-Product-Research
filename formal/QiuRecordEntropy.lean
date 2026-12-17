import Mathlib.Analysis.SpecialFunctions.Log.NegMulLog
import Mathlib.Tactic
/-! Exact real-valued conditional entropy identities and combinatorial
bookkeeping. These are local results, not Theorem 6.1 or Proposition 7.1. -/
noncomputable section
namespace QiuRecords
open Finset Real
local notation "f" => Real.negMulLog

/-- A single row of an arbitrary finite probability table. A zero-mass
row contributes zero by Lean's 0/0 = 0 convention. The equality does not
require global normalization. -/
theorem row_chain {α : Type*} (s : Finset α) (w : α → ℝ)
    (hw : ∀ i ∈ s, 0 ≤ w i) :
    ∑ i ∈ s, f (w i) =
      f (∑ i ∈ s, w i) +
      (∑ i ∈ s, w i) * ∑ i ∈ s, f (w i / ∑ j ∈ s, w j) := by
  let m := ∑ i ∈ s, w i
  change _ = f m + m * ∑ i ∈ s, f (w i / m)
  by_cases h : m = 0
  · have all0 : ∀ i ∈ s, w i = 0 := (sum_eq_zero_iff_of_nonneg hw).1 h
    rw [h]; simp only [Real.negMulLog_zero, zero_mul, add_zero]
    exact sum_eq_zero fun i hi => by simp [all0 i hi]
  have htotal : ∑ i ∈ s, (w i / m) = 1 := by rw [← sum_div]; exact div_self h
  calc
    _ = ∑ i ∈ s, ((w i/m)*f m + m*f (w i/m)) := by
      apply sum_congr rfl
      intro i _
      rw [← Real.negMulLog_mul, show m * (w i / m) = w i by field_simp]
    _ = _ := by rw [sum_add_distrib, ← sum_mul, ← mul_sum, htotal, one_mul]

/-- Chain rule for joint entropy of two finite real-valued histograms,
including zero rows and zero atoms. -/
theorem finite_chain_rule {α β : Type*} (s : Finset α) (t : Finset β)
    (w : α → β → ℝ) (hw : ∀ i ∈ s, ∀ j ∈ t, 0 ≤ w i j) :
    (∑ i ∈ s, ∑ j ∈ t, f (w i j)) =
      (∑ i ∈ s, f (∑ j ∈ t, w i j)) +
      ∑ i ∈ s, (∑ j ∈ t, w i j) * ∑ j ∈ t, f (w i j / ∑ k ∈ t, w i k) := by
  rw [← sum_add_distrib]
  exact sum_congr rfl fun i hi => row_chain t (w i) (hw i hi)

/-- §3, inequality (3.1): from the one-level bounds b(2^i) ≤
2 h(2^i) - h(2^(i+1)), the entire dyadic budget telescopes. -/
theorem dyadic_budget (h b : ℕ → ℝ) (s : ℕ)
    (step : ∀ i, b (2^i) ≤ 2*h (2^i) - h (2^(i+1))) :
    (∑ i ∈ range s, b (2^i) / 2^i) ≤ 2*h 1 - 2*h (2^s) / 2^s := by
  induction s with
  | zero => simp
  | succ s ih =>
    rw [sum_range_succ]
    have hpos : (0 : ℝ) < 2^s := by positivity
    calc
      _ ≤ (2*h 1 - 2*h (2^s) / 2^s) + ((2*h (2^s)-h (2^(s+1))) / 2^s) :=
        add_le_add ih (div_le_div_of_nonneg_right (step s) hpos.le)
      _ = _ := by rw [pow_succ (2:ℝ)]; field_simp; ring

/-- §7.1 bookkeeping, **conditional on the local Theorem 6.1 bounds and
the indicated finite conditional-entropy comparisons**. Symbols:
p=product block entropy given its past; u,v=local conditional input
entropies; cost=local error. The two mutual-information budgets and
product cancellation identify the net bound before absorption of constants. -/
theorem record_accounting {α : Type*} (s : Finset α) (p u v cost : α → ℝ)
    (HU HV HP HUV IUV IUP B₁ B₂ C : ℝ)
    (hstep : ∀ j ∈ s, u j+v j-cost j ≤ p j)
    (hp : (∑ j ∈ s, p j) ≤ HP)
    (hu : HUV-HV ≤ ∑ j ∈ s, u j)
    (hv : HUV-HU ≤ ∑ j ∈ s, v j)
    (herr : (∑ j ∈ s, cost j) ≤ C)
    (hIuv : IUV = HU+HV-HUV) (hIup : IUP = HU+HP-HUV)
    (budget₁ : IUV ≤ B₁) (budget₂ : IUP ≤ B₂) :
    HU ≤ B₁+B₂+C := by
  have hh := sum_le_sum hstep
  simp only [sum_sub_distrib, sum_add_distrib] at hh
  linarith

end QiuRecords
#print axioms QiuRecords.finite_chain_rule
#print axioms QiuRecords.dyadic_budget
#print axioms QiuRecords.record_accounting
