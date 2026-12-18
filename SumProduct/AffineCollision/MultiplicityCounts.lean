import SumProduct.AffineCollision.MultiplicityLift

set_option linter.unusedSimpArgs false

/-! Exact integer-multiplicity noise sets.  The encoding base and resulting set
are fixed before testing any translation or dilation.  Only the genuine
equal-index overlaps are counted; no converse overlap assertion is made. -/

namespace AffineCollision.MultiplicityCounts

open Finset
open scoped BigOperators

variable {β γ : Type*} [DecidableEq β] [DecidableEq γ]

/-- The physical occurrence index of each value with an assigned integer count. -/
def countSlots (U : Finset β) (c : β → ℕ) : Finset (β × ℕ) :=
  U.biUnion fun u => (Finset.range (c u)).image fun j => (u,j)

theorem mem_countSlots {U : Finset β} {c : β → ℕ} {u : β} {j : ℕ} :
    (u,j) ∈ countSlots U c ↔ u ∈ U ∧ j < c u := by
  simp only [countSlots, mem_biUnion, mem_image, mem_range, Prod.mk.injEq]
  constructor
  · rintro ⟨v, hv, i, hi, rfl, rfl⟩
    exact ⟨hv, hi⟩
  · rintro ⟨hu, hj⟩
    exact ⟨u, hu, j, hj, rfl, rfl⟩

theorem countSlots_card (U : Finset β) (c : β → ℕ) :
    (countSlots U c).card = ∑ u ∈ U, c u := by
  have hd : (U : Set β).PairwiseDisjoint
      (fun u => (Finset.range (c u)).image fun j => (u,j)) := by
    intro u _ v _ h
    apply Finset.disjoint_left.mpr
    intro p hu hv
    obtain ⟨i, _, rfl⟩ := Finset.mem_image.mp hu
    obtain ⟨j, _, he⟩ := Finset.mem_image.mp hv
    exact h (congrArg Prod.fst he).symm
  rw [countSlots, Finset.card_biUnion hd]
  apply Finset.sum_congr rfl
  intro u _
  rw [Finset.card_image_of_injective _ (show Function.Injective (fun j : ℕ => (u,j)) from
    fun _ _ h => congrArg Prod.snd h), Finset.card_range]

def countEncode (U : Finset β) (c : β → ℕ) (e : β × ℕ → γ) : Finset γ :=
  (countSlots U c).image e

theorem countEncode_card {U : Finset β} {c : β → ℕ} {e : β × ℕ → γ}
    (hi : Set.InjOn e (countSlots U c : Set (β × ℕ))) :
    (countEncode U c e).card = ∑ u ∈ U, c u := by
  rw [countEncode, Finset.card_image_of_injOn hi, countSlots_card]

/-- The equal-index overlap survives any encodable move; the move need not
be injective for this one-sided lower bound on starting witnesses. -/
theorem countEncode_return_card {U : Finset β} {c : β → ℕ} {e : β × ℕ → γ}
    (hc : ∀ u, u ∉ U → c u = 0)
    (hi : Set.InjOn e (countSlots U c : Set (β × ℕ)))
    {t : β → β} {move : γ → γ} (hm : ∀ u j, move (e (u,j)) = e (t u,j)) :
    (∑ u ∈ U, min (c u) (c (t u))) ≤
      ((countEncode U c e).filter fun z => move z ∈ countEncode U c e).card := by
  let c' : β → ℕ := fun u => min (c u) (c (t u))
  have hs : countSlots U c' ⊆ countSlots U c := by
    rintro ⟨u,j⟩ hj
    obtain ⟨hu, hlt⟩ := mem_countSlots.mp hj
    exact mem_countSlots.mpr ⟨hu, hlt.trans_le (min_le_left _ _)⟩
  change (∑ u ∈ U, c' u) ≤ _
  rw [← countEncode_card (e := e) (hi.mono hs)]
  apply Finset.card_le_card
  intro z hz
  obtain ⟨⟨u,j⟩, hj, rfl⟩ := Finset.mem_image.mp hz
  apply Finset.mem_filter.mpr
  refine ⟨Finset.mem_image.mpr ⟨_, hs hj, rfl⟩, ?_⟩
  rw [hm]
  apply Finset.mem_image.mpr
  refine ⟨(t u,j), ?_, rfl⟩
  have hl := (mem_countSlots.mp hj).2.trans_le (min_le_right (c u) (c (t u)))
  have ht : t u ∈ U := by
    by_contra hn
    rw [hc _ hn] at hl
    exact Nat.not_lt_zero _ hl
  exact mem_countSlots.mpr ⟨ht, hl⟩

/-- Exact multiplicative overlap via one common positive noise set. -/
theorem exists_mul_count_noise (U : Finset ℚ) (c : ℚ → ℕ)
    (hp : ∀ u ∈ U, 0 < u) (hc : ∀ u, u ∉ U → c u = 0) :
    ∃ D : ℚ, 1 < D ∧
      let W := countEncode U c (fun p => p.1 * D ^ p.2)
      W.card = (∑ u ∈ U, c u) ∧ (∀ w ∈ W, 0 < w) ∧
        ∀ d : ℚ, (∑ u ∈ U, min (c u) (c (u*d))) ≤
          (W.filter fun w => w*d ∈ W).card := by
  obtain ⟨D, hD, henc⟩ := MultiplicityLift.exists_mul_encoding U hp
  have he : Set.InjOn (fun p : ℚ × ℕ => p.1 * D ^ p.2) (countSlots U c : Set (ℚ × ℕ)) := by
    apply henc.mono
    rintro ⟨u,j⟩ hj
    exact (mem_countSlots.mp hj).1
  refine ⟨D, hD, countEncode_card he, ?_, ?_⟩
  · intro w hw
    obtain ⟨⟨u,j⟩, hj, rfl⟩ := Finset.mem_image.mp hw
    exact mul_pos (hp u (mem_countSlots.mp hj).1) (pow_pos (zero_lt_one.trans hD) _)
  · intro d
    exact countEncode_return_card hc he (t := fun u => u*d) (by intro u j; ring)

/-- Exact additive overlap (the same integer counts, with additive spacing). -/
theorem exists_add_count_noise (U : Finset ℚ) (c : ℚ → ℕ)
    (hc : ∀ u, u ∉ U → c u = 0) :
    ∃ D : ℚ, 0 < D ∧
      let W := countEncode U c (fun p => p.1 + (p.2 : ℚ)*D)
      W.card = (∑ u ∈ U, c u) ∧
        ∀ d : ℚ, (∑ u ∈ U, min (c u) (c (u+d))) ≤
          (W.filter fun w => w+d ∈ W).card := by
  obtain ⟨D, hD, henc⟩ := MultiplicityLift.exists_add_encoding U
  have he : Set.InjOn (fun p : ℚ × ℕ => p.1 + (p.2 : ℚ)*D)
      (countSlots U c : Set (ℚ × ℕ)) := by
    apply henc.mono
    rintro ⟨u,j⟩ hj
    exact (mem_countSlots.mp hj).1
  refine ⟨D, hD, countEncode_card he, ?_⟩
  intro d
  exact countEncode_return_card hc he (t := fun u => u+d) (by intro u j; ring)

end AffineCollision.MultiplicityCounts

#print axioms AffineCollision.MultiplicityCounts.countSlots_card
#print axioms AffineCollision.MultiplicityCounts.countEncode_return_card
#print axioms AffineCollision.MultiplicityCounts.exists_mul_count_noise
#print axioms AffineCollision.MultiplicityCounts.exists_add_count_noise
