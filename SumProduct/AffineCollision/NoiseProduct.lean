import SumProduct.AffineCollision.MultiplicityLift
import Mathlib.Data.Finset.Prod

set_option linter.unusedSimpArgs false

namespace AffineCollision
open Finset
open scoped Finset

/-- A common positive multiplicative noise set for translations witnessed in
either of two separate coordinate laws. The same set is fixed for all moves. -/
theorem mergePositiveNoise (A B : Finset ℚ)
    (hA : ∀ a ∈ A, 0 < a) (hB : ∀ b ∈ B, 0 < b) :
    ∃ Z : Finset ℚ, Z.card = A.card*B.card ∧ (∀ z ∈ Z, 0 < z) ∧
      ∀ d : ℚ, d ≠ 0 →
        (A.filter fun a => a*d ∈ A).card * B.card ≤
            (Z.filter fun z => z*d ∈ Z).card ∧
        A.card * (B.filter fun b => b*d ∈ B).card ≤
            (Z.filter fun z => z*d ∈ Z).card := by
  let f : ℚ × ℚ → ℚ := fun p => p.1*p.2
  obtain ⟨Z,hcard,hpos,h⟩ :=
    MultiplicityLift.exists_mul_noise (A ×ˢ B) f (by
      intro p hp
      exact mul_pos (hA _ (Finset.mem_product.mp hp).1) (hB _ (Finset.mem_product.mp hp).2))
  refine ⟨Z, hcard.trans (Finset.card_product A B), hpos, ?_⟩
  intro d hd
  constructor
  · let T := (A.filter fun a => a*d ∈ A) ×ˢ B
    let g : ℚ × ℚ → ℚ × ℚ := fun p => (p.1*d,p.2)
    have hT : T ⊆ A ×ˢ B := by
      intro p hp
      obtain ⟨ha,hb⟩ := Finset.mem_product.mp hp
      exact Finset.mem_product.mpr ⟨(Finset.mem_filter.mp ha).1,hb⟩
    have hg : Set.InjOn g (T : Set (ℚ × ℚ)) := by
      intro p _ q _ he
      have h1 := congrArg (fun z : ℚ × ℚ => z.1) he
      have h2 := congrArg (fun z : ℚ × ℚ => z.2) he
      exact Prod.ext (mul_right_cancel₀ hd h1) h2
    have hm : ∀ p ∈ T, g p ∈ A ×ˢ B := by
      intro p hp
      obtain ⟨ha,hb⟩ := Finset.mem_product.mp hp
      exact Finset.mem_product.mpr ⟨(Finset.mem_filter.mp ha).2,hb⟩
    have hf : ∀ p ∈ T, f (g p) = f p*d := by
      intro p _
      dsimp [f,g]
      ring
    have ht := h T hT g hg hm d hf
    exact (le_of_eq (Finset.card_product _ _).symm).trans ht
  · let T := A ×ˢ (B.filter fun b => b*d ∈ B)
    let g : ℚ × ℚ → ℚ × ℚ := fun p => (p.1,p.2*d)
    have hT : T ⊆ A ×ˢ B := by
      intro p hp
      obtain ⟨ha,hb⟩ := Finset.mem_product.mp hp
      exact Finset.mem_product.mpr ⟨ha,(Finset.mem_filter.mp hb).1⟩
    have hg : Set.InjOn g (T : Set (ℚ × ℚ)) := by
      intro p _ q _ he
      have h1 := congrArg (fun z : ℚ × ℚ => z.1) he
      have h2 := congrArg (fun z : ℚ × ℚ => z.2) he
      exact Prod.ext h1 (mul_right_cancel₀ hd h2)
    have hm : ∀ p ∈ T, g p ∈ A ×ˢ B := by
      intro p hp
      obtain ⟨ha,hb⟩ := Finset.mem_product.mp hp
      exact Finset.mem_product.mpr ⟨ha,(Finset.mem_filter.mp hb).2⟩
    have hf : ∀ p ∈ T, f (g p) = f p*d := by
      intro p _
      dsimp [f,g]
      ring
    have ht := h T hT g hg hm d hf
    exact (le_of_eq (Finset.card_product _ _).symm).trans ht

#print axioms mergePositiveNoise
end AffineCollision
