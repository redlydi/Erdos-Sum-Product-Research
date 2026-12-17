import Mathlib.Algebra.Order.BigOperators.Ring.Finset
import Mathlib.Data.Finset.Prod

open Finset
namespace SumProduct
variable {α ι : Type*} [DecidableEq α] [Add α] [Mul α]

def addMap (p : α × α) : α := p.1 + p.2
def mulMap (p : α × α) : α := p.1 * p.2

/-- Number of ordered collisions of products on a finite set of pairs. -/
def energy (B : Finset (α × α)) : ℕ :=
  ∑ t ∈ B.image mulMap, ((B.filter fun p => mulMap p = t).card)^2

omit [Add α] in
lemma image_bound (B : Finset (α × α)) (D : ℕ) (h : energy B ≤ D * B.card) :
    B.card ≤ D * (B.image mulMap).card := by
  by_cases hb : B.Nonempty
  · have hs : B.card = ∑ t ∈ B.image mulMap, (B.filter fun p => mulMap p = t).card :=
      card_eq_sum_card_fiberwise (f := mulMap) (fun _ hx => mem_image_of_mem _ hx)
    have cs := sum_mul_sq_le_sq_mul_sq (B.image mulMap)
      (fun t => (B.filter fun p => mulMap p = t).card) (fun _ => (1 : ℕ))
    simp [← hs] at cs
    apply Nat.le_of_mul_le_mul_left _ (card_pos.mpr hb)
    calc
      B.card * B.card = B.card ^ 2 := (sq _).symm
      _ ≤ energy B * (B.image mulMap).card := cs
      _ ≤ (D * B.card) * (B.image mulMap).card := Nat.mul_le_mul_right _ h
      _ = B.card * (D * (B.image mulMap).card) := by rw [Nat.mul_comm D, Nat.mul_assoc]
  · simp [not_nonempty_iff_eq_empty.mp hb]

omit [Add α] in
private lemma cover_count (A : Finset α) (I : Finset ι) (B : ι → Finset (α × α))
    (D K : ℕ) (hB : ∀ i ∈ I, B i ⊆ A ×ˢ A)
    (hE : ∀ i ∈ I, energy (B i) ≤ D * (B i).card)
    (hK : ∀ t ∈ (A ×ˢ A).image mulMap, (I.filter fun i => t ∈ (B i).image mulMap).card ≤ K) :
    (I.biUnion B).card ≤ D * K * ((A ×ˢ A).image mulMap).card := by
  let T := (A ×ˢ A).image mulMap
  have count : (∑ i ∈ I, ((B i).image mulMap).card) ≤ K * T.card := by
    calc
      _ = ∑ i ∈ I, ∑ t ∈ T, if t ∈ (B i).image mulMap then 1 else 0 := by
        refine sum_congr rfl fun i hi => ?_
        rw [← card_filter]
        have sub : (B i).image mulMap ⊆ T := image_subset_image (hB i hi)
        exact congrArg Finset.card (by ext t; rw [mem_filter]; exact ⟨fun ht => ⟨sub ht, ht⟩, And.right⟩)
      _ = ∑ t ∈ T, (I.filter fun i => t ∈ (B i).image mulMap).card := by
        rw [sum_comm]
        simp_rw [card_filter]
      _ ≤ ∑ _ ∈ T, K := sum_le_sum hK
      _ = K * T.card := by simp [Nat.mul_comm]
  calc
    _ ≤ ∑ i ∈ I, (B i).card := card_biUnion_le
    _ ≤ ∑ i ∈ I, D * ((B i).image mulMap).card :=
      sum_le_sum fun i hi => image_bound _ _ (hE i hi)
    _ = D * ∑ i ∈ I, ((B i).image mulMap).card := (mul_sum ..).symm
    _ ≤ D * (K * T.card) := Nat.mul_le_mul_left _ count
    _ = _ := (Nat.mul_assoc ..).symm

/-- Boxes cover the ordered pairs that admit a nontrivial second representation
of their sum. Each has product energy at most D times its size. A product occurs
in at most K boxes. The boxes may overlap and need not be Cartesian products. -/
theorem sum_product_cover (A : Finset α) (I : Finset ι) (B : ι → Finset (α × α))
    (D K : ℕ) (hB : ∀ i ∈ I, B i ⊆ A ×ˢ A)
    (hE : ∀ i ∈ I, energy (B i) ≤ D * (B i).card)
    (hK : ∀ t ∈ (A ×ˢ A).image mulMap, (I.filter fun i => t ∈ (B i).image mulMap).card ≤ K)
    (hC : ∀ p ∈ A ×ˢ A, ∀ q ∈ A ×ˢ A, addMap p = addMap q →
      q ≠ p → q ≠ p.swap → p ∈ I.biUnion B) :
    A.card ^ 2 ≤ 2 * ((A ×ˢ A).image addMap).card + D * K * ((A ×ˢ A).image mulMap).card := by
  let G := (A ×ˢ A) \ I.biUnion B
  have good : G.card ≤ 2 * ((A ×ˢ A).image addMap).card := by
    refine card_le_mul_card_image_of_maps_to (f := addMap)
      (fun _ hp => mem_image_of_mem _ (mem_sdiff.mp hp).1) 2 ?_
    intro t _
    by_cases h : (G.filter fun p => addMap p = t).Nonempty
    · obtain ⟨p,hp⟩ := h
      obtain ⟨hpG,hpt⟩ := mem_filter.mp hp
      obtain ⟨hpA,hpC⟩ := mem_sdiff.mp hpG
      refine le_trans (card_le_card ?_) (card_le_two (a := p) (b := p.swap))
      intro q hq
      obtain ⟨hqG,hqt⟩ := mem_filter.mp hq
      simp only [mem_insert, mem_singleton]
      by_contra! hne
      exact hpC (hC p hpA q (mem_sdiff.mp hqG).1 (hpt.trans hqt.symm) hne.1 hne.2)
    · change (G.filter fun p => addMap p = t).card ≤ 2
      rw [not_nonempty_iff_eq_empty.mp h, card_empty]
      exact Nat.zero_le _
  have sub : A ×ˢ A ⊆ G ∪ I.biUnion B := by
    intro p hp
    by_cases h : p ∈ I.biUnion B
    · exact mem_union_right _ h
    · exact mem_union_left _ (mem_sdiff.mpr ⟨hp,h⟩)
  rw [sq, ← card_product]
  exact (card_le_card sub).trans ((card_union_le _ _).trans
    (Nat.add_le_add good (cover_count A I B D K hB hE hK)))

#print axioms sum_product_cover
end SumProduct
