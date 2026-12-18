import Mathlib.Algebra.Order.BigOperators.Ring.Finset
import Mathlib.Basic.Real.Basic
import Mathlib.Tactic

open scoped BigOperators
namespace AffineCollision
namespace CommonMoves

variable {ι G : Type*} [Fintype ι] [DecidableEq G]

/-- Every address contributes its own weight, even for equal outputs. -/
noncomputable def pairMatch (w : ι → ℝ) (f g : ι → G) : ℝ :=
  ∑ i, ∑ j, if f i = g j then w i * w j else 0

noncomputable def push (w : ι → ℝ) (f : ι → G) (z : G) : ℝ :=
  ∑ i, if f i = z then w i else 0

lemma pairMatch_push (w : ι → ℝ) (f g : ι → G) (S : Finset G)
    (hf : ∀ i, f i ∈ S) :
    pairMatch w f g = ∑ z ∈ S, push w f z * push w g z := by
  classical
  unfold pairMatch push
  simp_rw [Finset.sum_mul, Finset.mul_sum]
  rw [Finset.sum_comm (s := S)]
  apply Finset.sum_congr rfl
  intro i hi
  rw [Finset.sum_comm (s := S)]
  apply Finset.sum_congr rfl
  intro j hj
  by_cases h : f i = g j
  · simp [← h, hf i, ite_mul, mul_ite, eq_comm (a := f i)]
  · have hh (z : G) : (if f i = z then w i else 0) *
          (if g j = z then w j else 0) = 0 := by
      by_cases h₁ : f i = z
      · have h₂ : g j ≠ z := fun hv => h (h₁.trans hv.symm)
        simp [h₂]
      · simp [h₁]
    simp [h,hh]

/-- Cauchy–Schwarz bounds an equality of translates by the collision atom. -/
theorem translated_match_le [AddRightCancelSemigroup G] (w : ι → ℝ)
    (hw : ∀ i, 0 ≤ w i) (f : ι → G) (d : G) :
    pairMatch w f (fun i => f i + d) ≤ pairMatch w f f := by
  classical
  let g : ι → G := fun i => f i + d
  let S := (Finset.univ.image f) ∪ (Finset.univ.image g)
  have hf : ∀ i, f i ∈ S := fun i => Finset.mem_union.mpr
    (Or.inl (Finset.mem_image.mpr ⟨i,Finset.mem_univ _,rfl⟩))
  have hg : ∀ i, g i ∈ S := fun i => Finset.mem_union.mpr
    (Or.inr (Finset.mem_image.mpr ⟨i,Finset.mem_univ _,rfl⟩))
  have hgg : pairMatch w g g = pairMatch w f f := by
    unfold pairMatch
    simp [g]
  have hcs := Finset.sum_mul_sq_le_sq_mul_sq S (push w f) (push w g)
  have hrewrite (q : ι → G) (hq : ∀ i, q i ∈ S) :
      ∑ z ∈ S, push w q z ^ 2 = pairMatch w q q := by
    rw [pairMatch_push w q q S hq]; simp_rw [pow_two]
  rw [← pairMatch_push w f g S hf, hrewrite f hf, hrewrite g hg, hgg,
    ← pow_two] at hcs
  have hn (q : ι → G) : 0 ≤ pairMatch w f q := by
    unfold pairMatch
    exact Finset.sum_nonneg fun i _ => Finset.sum_nonneg fun j _ => by
      split_ifs
      · exact mul_nonneg (hw _) (hw _)
      · exact le_rfl
  exact (sq_le_sq₀ (hn _) (hn _)).mp hcs

#print axioms translated_match_le

end CommonMoves
end AffineCollision

