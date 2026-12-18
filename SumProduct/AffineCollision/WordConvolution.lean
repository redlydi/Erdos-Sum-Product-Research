import SumProduct.AffineCollision.Definitions
import Mathlib.Algebra.BigOperators.Fin
import Mathlib.Data.Fin.Tuple.Basic

set_option linter.unusedSimpArgs false

/-! Exact finite convolutionary interpretation of the original iid physical
    records. The mixed rational group realization is a separate module. -/

namespace AffineCollision
open scoped BigOperators

def wordGroupValue {α G : Type*} [AddCommMonoid G] {m : ℕ}
    (label : α → G) (u : Word α m) : G :=
  ∑ i, label (u i)

noncomputable def wordValueMass {α G : Type*} [Fintype α] [AddCommMonoid G]
    (μ : Law α) (label : α → G) (m : ℕ) (z : G) : ℝ :=
  (wordLaw μ m).pushMass (wordGroupValue label) z

@[simp] theorem wordValueMass_zero {α G : Type*} [Fintype α] [AddCommMonoid G] [DecidableEq G]
    (μ : Law α) (label : α → G) (z : G) :
    wordValueMass μ label 0 z = (if 0 = z then 1 else 0) := by
  classical
  simp [wordValueMass, wordGroupValue, Law.pushMass, wordLaw, wordWeight]

theorem wordValueMass_succ {α G : Type*} [Fintype α] [AddCommGroup G]
    (μ : Law α) (label : α → G) (m : ℕ) (z : G) :
    wordValueMass μ label (m+1) z = ∑ a, μ.mass a * wordValueMass μ label m (z - label a) := by
  classical
  simp only [wordValueMass, wordGroupValue, Law.pushMass, wordLaw, wordWeight]
  rw [← Fintype.sum_equiv (Fin.consEquiv (fun _ : Fin (m+1) => α)) _ _ (fun _ => rfl)]
  rw [Fintype.sum_prod_type]
  apply Finset.sum_congr rfl
  intro a _
  rw [Finset.mul_sum]
  apply Finset.sum_congr rfl
  intro u _
  simp only [Fin.consEquiv_apply, Fin.sum_univ_succ, Fin.prod_univ_succ,
    Fin.cons_zero, Fin.cons_succ]
  by_cases h : (∑ i : Fin m, label (u i)) = z - label a
  · have h' : label a + ∑ i : Fin m, label (u i) = z := by
      rwa [add_comm, ← eq_sub_iff_add_eq]
    simp [h, h']
  · have h' : label a + ∑ i : Fin m, label (u i) ≠ z := by
      intro he
      exact h (eq_sub_iff_add_eq.mpr (by simpa [add_comm] using he))
    simp [h, h']

/-- Recursive convolution on the possibly infinite numerical group, using
    finite sums over the original finite bank and its weighted physical law. -/
noncomputable def convolutionMass {α G : Type*} [Fintype α] [AddCommGroup G]
    (μ : Law α) (label : α → G) : ℕ → G → ℝ
  | 0, z => by
      classical
      exact if 0 = z then 1 else 0
  | m+1, z => ∑ a, μ.mass a * convolutionMass μ label m (z - label a)

theorem wordValueMass_eq_convolutionMass {α G : Type*} [Fintype α] [AddCommGroup G]
    (μ : Law α) (label : α → G) (m : ℕ) (z : G) :
    wordValueMass μ label m z = convolutionMass μ label m z := by
  classical
  induction m generalizing z with
  | zero => simp [convolutionMass]
  | succ m ih => simp [wordValueMass_succ, convolutionMass, ih]

/-- Every mixed-address collision has the same value as the squared
    convolution mass sum on the finite image of actual word values. -/
theorem collision_eq_convolutionSquares {α G : Type*} [Fintype α] [AddCommGroup G]
    [DecidableEq G] (μ : Law α) (label : α → G) (m : ℕ) :
    collision μ (wordGroupValue (m := m) label) =
      ∑ z ∈ (Finset.univ.image (wordGroupValue (m := m) label)),
        (convolutionMass μ label m z)^2 := by
  rw [collision_eq_pushMass_sq]
  change (∑ z ∈ (Finset.univ.image (wordGroupValue (m := m) label)),
    (wordValueMass μ label m z)^2) = _
  simp only [wordValueMass_eq_convolutionMass]

theorem convolutionMass_total {α G : Type*} [Fintype α] [AddCommGroup G] [DecidableEq G]
    (μ : Law α) (label : α → G) (m : ℕ) :
    ∑ z ∈ (Finset.univ.image (wordGroupValue (m := m) label)),
      convolutionMass μ label m z = 1 := by
  simp only [← wordValueMass_eq_convolutionMass, wordValueMass, Law.pushMass_total]

end AffineCollision

#print axioms AffineCollision.wordValueMass_zero
#print axioms AffineCollision.wordValueMass_succ
#print axioms AffineCollision.wordValueMass_eq_convolutionMass
#print axioms AffineCollision.collision_eq_convolutionSquares
#print axioms AffineCollision.convolutionMass_total
