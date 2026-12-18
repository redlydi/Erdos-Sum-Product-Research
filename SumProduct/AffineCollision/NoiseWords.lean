import SumProduct.AffineCollision.MultiplicityLift
import Mathlib.Data.Fintype.BigOperators

/-! Common noise for linear combinations and products of moves.
The output noise set is fixed from the origin box, not chosen from the moves. -/

namespace AffineCollision
open Finset
open scoped BigOperators

theorem linearNoise {k : ℕ} (S : Finset ℚ) (coeff : Fin k → ℚ) :
    ∃ Z : Finset ℚ, Z.card = S.card^k ∧ ∀ d : Fin k → ℚ,
      (∏ i, (S.filter fun x => x + d i ∈ S).card) ≤
        (Z.filter fun z => z + (∑ i, coeff i*d i) ∈ Z).card := by
  let A := Fintype.piFinset (fun _ : Fin k => S)
  let f : (Fin k → ℚ) → ℚ := fun x => ∑ i, coeff i*x i
  obtain ⟨Z,hcard,h⟩ := MultiplicityLift.exists_add_noise A f
  refine ⟨Z, hcard.trans (Fintype.card_piFinset_const S k), ?_⟩
  intro d
  let T := Fintype.piFinset (fun i : Fin k => S.filter fun x => x+d i ∈ S)
  let g : (Fin k → ℚ) → (Fin k → ℚ) := fun x i => x i+d i
  have hT : T ⊆ A := Fintype.piFinset_subset _ _ (fun _ => Finset.filter_subset _ _)
  have hg : Set.InjOn g (T : Set (Fin k → ℚ)) := by
    intro x _ y _ he
    funext i
    exact add_right_cancel (congrFun he i)
  have ha : ∀ x ∈ T, g x ∈ A := by
    intro x hx
    apply Fintype.mem_piFinset.mpr
    intro i
    exact (Finset.mem_filter.mp (Fintype.mem_piFinset.mp hx i)).2
  have hf : ∀ x ∈ T, f (g x) = f x + ∑ i, coeff i*d i := by
    intro x _
    simp [f,g,mul_add,Finset.sum_add_distrib]
  have hl := h T hT g hg ha _ hf
  rw [Fintype.card_piFinset] at hl
  exact hl

theorem multiplicativeNoise {k : ℕ} (S : Finset ℚ) (hS : ∀ x ∈ S, 0 < x) :
    ∃ Z : Finset ℚ, Z.card = S.card^k ∧ (∀ z ∈ Z, 0 < z) ∧
      ∀ d : Fin k → ℚ, (∀ i, d i ≠ 0) →
      (∏ i, (S.filter fun x => x*d i ∈ S).card) ≤
        (Z.filter fun z => z*(∏ i, d i) ∈ Z).card := by
  let A := Fintype.piFinset (fun _ : Fin k => S)
  let f : (Fin k → ℚ) → ℚ := fun x => ∏ i, x i
  have hfpos : ∀ x ∈ A, 0 < f x := by
    intro x hx
    exact Finset.prod_pos fun i _ => hS _ (Fintype.mem_piFinset.mp hx i)
  obtain ⟨Z,hcard,hpos,h⟩ := MultiplicityLift.exists_mul_noise A f hfpos
  refine ⟨Z, hcard.trans (Fintype.card_piFinset_const S k), hpos, ?_⟩
  intro d hd
  let T := Fintype.piFinset (fun i : Fin k => S.filter fun x => x*d i ∈ S)
  let g : (Fin k → ℚ) → (Fin k → ℚ) := fun x i => x i*d i
  have hT : T ⊆ A := Fintype.piFinset_subset _ _ (fun _ => Finset.filter_subset _ _)
  have hg : Set.InjOn g (T : Set (Fin k → ℚ)) := by
    intro x _ y _ he
    funext i
    exact mul_right_cancel₀ (hd i) (congrFun he i)
  have ha : ∀ x ∈ T, g x ∈ A := by
    intro x hx
    apply Fintype.mem_piFinset.mpr
    intro i
    exact (Finset.mem_filter.mp (Fintype.mem_piFinset.mp hx i)).2
  have hf : ∀ x ∈ T, f (g x) = f x * ∏ i, d i := by
    intro x _
    simp [f,g,Finset.prod_mul_distrib]
  have hl := h T hT g hg ha _ hf
  rw [Fintype.card_piFinset] at hl
  exact hl

#print axioms linearNoise
#print axioms multiplicativeNoise
end AffineCollision
