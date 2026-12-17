import Mathlib.Algebra.BigOperators.Group.List.Basic
import Mathlib.Algebra.Polynomial.Roots
import Mathlib.Tactic

/-! Local certificate for the sparse-twist / high center incidence example.
All finite combinatorial and average-prime estimates are proved separately on paper.
-/
namespace CenterCancellation

theorem normalized_right (a : ℚ) (ha : a ≠ 0) (hy : 1 + a ≠ 0) :
    (1 + a) / (a * (1 + a)) = a⁻¹ := by
  field_simp
  ring

theorem charts_differ_by_fourth (t : ℚ) (ht : t ≠ 0) :
    (1 + t^4) / (t^4)^2 * (t^3)^4 = t^4 * (1 + t^4) := by
  field_simp
  ring

theorem both_classes_represented (t : ℚ) (ht : t ≠ 0) :
    (t^4 * (1 + t^4) = (1 + t^4) * t^4) ∧
    ((1 + t^4) / (t^4)^2 = (1 + t^4) * ((t^2)⁻¹)^4) := by
  constructor
  · ring
  · field_simp
    ring_nf
    simp

theorem inverse_product (l : List ℚ) : (l.map Inv.inv).prod = l.prod⁻¹ := by
  induction l with
  | nil => simp
  | cons a l ih => simp [ih, mul_comm]

theorem normalized_balance (l r : List ℚ) :
    (l.prod = r.prod ∧ (l.map Inv.inv).prod = (r.map Inv.inv).prod) ↔
      l.prod = r.prod := by
  constructor
  · exact And.left
  · intro h
    exact ⟨h, by rw [inverse_product, inverse_product, h]⟩


open Polynomial in
theorem finite_field_residue_count {K : Type*} [Field K] [Fintype K] [DecidableEq K]
    (u : K) {D : ℕ} (hD : 0 < D) :
    (Finset.univ.filter (fun c : K => (u*c)^D + 1 = 0)).card ≤ D := by
  classical
  let f : K[X] := (C u * X)^D + 1
  have hf : f ≠ 0 := by
    intro h
    have hh := congrArg (eval (0 : K)) h
    simp [f, Nat.ne_of_gt hD] at hh
  have hroot :
      (Finset.univ.filter (fun c : K => (u*c)^D + 1 = 0)).val ⊆ f.roots := by
    intro a ha
    rw [mem_roots hf]
    simpa [f, IsRoot] using (Finset.mem_filter.mp ha).2
  refine (card_le_degree_of_subset_roots hroot).trans ?_
  calc
    f.natDegree ≤ max ((C u * X : K[X])^D).natDegree (1 : K[X]).natDegree :=
      natDegree_add_le _ _
    _ ≤ D := by
      by_cases hu : u = 0
      · simp [hu, Nat.ne_of_gt hD]
      · simp [natDegree_pow, natDegree_mul, hu]

#print axioms finite_field_residue_count
#print axioms normalized_right
#print axioms charts_differ_by_fourth
#print axioms both_classes_represented
#print axioms inverse_product
#print axioms normalized_balance
end CenterCancellation
