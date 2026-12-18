
import SumProduct.AffineCollision.MultiplicityCounts

/-! Composition of two actual center moves by a common doubled slot law.
Aggregate collisions are allowed and counted as multiplicities. -/
namespace AffineCollision.MultiplicityCounts
open scoped BigOperators
open Finset

section
variable {X G : Type*} [DecidableEq X] [DecidableEq G] [AddCommGroup G]

def fiberCount (W : Finset X) (p : X → G) (z : G) : ℕ :=
  (W.filter (fun x => p x=z)).card

omit [DecidableEq X] [AddCommGroup G] in
theorem fiberCount_total (W : Finset X) (p : X → G) :
    ∑ z ∈ W.image p, fiberCount W p z = W.card := by
  unfold fiberCount
  rw [Finset.sum_card_fiberwise_eq_card_filter]
  congr 1
  ext x
  exact ⟨fun h => (Finset.mem_filter.mp h).1,
    fun h => Finset.mem_filter.mpr ⟨h,Finset.mem_image_of_mem p h⟩⟩

omit [DecidableEq X] [AddCommGroup G] in
theorem fiberCount_zero {W : Finset X} {p : X → G} {z : G} (h : z ∉ W.image p) :
    fiberCount W p z=0 := by
  unfold fiberCount
  apply Finset.card_eq_zero.mpr
  rw [Finset.filter_eq_empty_iff]
  exact fun x hx he => h (he ▸ Finset.mem_image_of_mem p hx)

theorem return_le_fiber_overlap (W : Finset X) (p : X → G) (move : X → X) (d : G)
    (hi : Function.Injective move) (hm : ∀ x, p (move x)=p x+d) :
    (W.filter (fun x => move x ∈ W)).card ≤
      ∑ z ∈ W.image p, min (fiberCount W p z) (fiberCount W p (z+d)) := by
  let R := W.filter (fun x => move x ∈ W)
  have he : R.card = ∑ z ∈ W.image p, fiberCount R p z := by
    unfold fiberCount
    rw [Finset.sum_card_fiberwise_eq_card_filter]
    congr 1
    ext x
    exact ⟨fun h => Finset.mem_filter.mpr ⟨h,Finset.mem_image_of_mem p (Finset.mem_filter.mp h).1⟩,
      fun h => (Finset.mem_filter.mp h).1⟩
  change R.card ≤ _
  rw [he]
  apply Finset.sum_le_sum
  intro z _
  apply le_min
  · exact Finset.card_le_card (Finset.filter_subset_filter _ (Finset.filter_subset _ _))
  · unfold fiberCount
    apply Finset.card_le_card_of_injOn move _ hi.injOn
    intro x hx
    obtain ⟨hxR,hxz⟩ := Finset.mem_filter.mp hx
    exact Finset.mem_filter.mpr ⟨(Finset.mem_filter.mp hxR).2,by rw [hm,hxz]⟩
end

section
variable {G : Type*} [DecidableEq G] [AddCommGroup G]

def slotMove (d : G) (x : G × ℕ) : G × ℕ := (x.1+d,x.2)

omit [DecidableEq G] in
theorem slotMove_inj (d : G) : Function.Injective (slotMove d) := by
  intro a b h
  have h₁ := congrArg (fun x : G × ℕ => x.1) h
  have h₂ := congrArg (fun x : G × ℕ => x.2) h
  change a.1+d=b.1+d at h₁
  exact Prod.ext (add_right_cancel h₁) h₂

theorem slot_overlap_eq (U : Finset G) (c : G → ℕ) (d : G)
    (hz : ∀ x∉U, c x=0) :
    ((countSlots U c).filter (fun x => slotMove d x ∈ countSlots U c)).card =
       ∑ z ∈ U, min (c z) (c (z+d)) := by
  rw [← countSlots_card U (fun z => min (c z) (c (z+d)))]
  congr 1
  ext ⟨z,k⟩
  simp only [Finset.mem_filter,mem_countSlots,slotMove,lt_min_iff]
  constructor
  · exact fun ⟨⟨a,b⟩,_,d⟩ => ⟨a,b,d⟩
  · rintro ⟨hU,hc,hc'⟩
    refine ⟨⟨hU,hc⟩,?_,hc'⟩
    by_contra hh
    exact (Nat.not_lt_zero k) (hz (z+d) hh ▸ hc')

theorem slot_overlap_neg_eq (U : Finset G) (c : G → ℕ) (d : G) :
    ((countSlots U c).filter (fun x => slotMove (-d) x ∈ countSlots U c)).card =
    ((countSlots U c).filter (fun x => slotMove d x ∈ countSlots U c)).card := by
  apply le_antisymm
  · apply Finset.card_le_card_of_injOn (slotMove (-d)) _ (slotMove_inj _).injOn
    intro x hx
    obtain ⟨hx₁,hx₂⟩ := Finset.mem_filter.mp hx
    exact Finset.mem_filter.mpr ⟨hx₂,by simpa [slotMove,add_assoc] using hx₁⟩
  · apply Finset.card_le_card_of_injOn (slotMove d) _ (slotMove_inj _).injOn
    intro x hx
    obtain ⟨hx₁,hx₂⟩ := Finset.mem_filter.mp hx
    exact Finset.mem_filter.mpr ⟨hx₂,by simpa [slotMove,add_assoc] using hx₁⟩

/-- A fixed doubled support and integer count work for all pairs of moves,
including differences of two popular center moves. -/
theorem exists_doubled_count_law (U : Finset G) (c : G → ℕ)
    (hz : ∀ z∉U, c z=0) :
    ∃ V : Finset G, ∃ C : G → ℕ,
      (∀ z∉V, C z=0) ∧ (∑ z ∈ V, C z) = (∑ z ∈ U, c z)^2 ∧
      ∀ a b : G,
        (∑ z ∈ U, min (c z) (c (z+a))) * (∑ z ∈ U, min (c z) (c (z+b))) ≤
          ∑ z ∈ V, min (C z) (C (z+(a-b))) := by
  let S := countSlots U c
  let W := S ×ˢ S
  let p : (G × ℕ) × (G × ℕ) → G := fun x => x.1.1 + x.2.1
  refine ⟨W.image p,fiberCount W p,fun _ => fiberCount_zero,?_ ,?_⟩
  · rw [fiberCount_total, show W.card=S.card*S.card from Finset.card_product _ _,
      show S.card=_ from countSlots_card U c, pow_two]
  · intro a b
    let move : (G × ℕ) × (G × ℕ) → (G × ℕ) × (G × ℕ) :=
      fun x => (slotMove a x.1,slotMove (-b) x.2)
    have hI : Function.Injective move := by
      intro x y he
      exact Prod.ext (slotMove_inj a (congrArg Prod.fst he))
        (slotMove_inj (-b) (congrArg Prod.snd he))
    have hm (x) : p (move x)=p x+(a-b) := by
      dsimp [p,move,slotMove]
      abel
    have hr := return_le_fiber_overlap W p move (a-b) hI hm
    have he : W.filter (fun x => move x ∈ W) =
        (S.filter (fun x => slotMove a x ∈ S)) ×ˢ
          (S.filter (fun x => slotMove (-b) x ∈ S)) := by
      ext x
      simp only [W,move,Finset.mem_filter,Finset.mem_product]
      tauto
    rw [he,Finset.card_product,show _ = _ from slot_overlap_neg_eq U c b,
      show _ = _ from slot_overlap_eq U c a hz,show _ = _ from slot_overlap_eq U c b hz] at hr
    exact hr

end
end AffineCollision.MultiplicityCounts
#print axioms AffineCollision.MultiplicityCounts.return_le_fiber_overlap
#print axioms AffineCollision.MultiplicityCounts.exists_doubled_count_law

