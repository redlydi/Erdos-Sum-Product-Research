import Mathlib.Algebra.Order.BigOperators.Group.Finset
import Mathlib.Data.Finset.Powerset

namespace SlopesAudit
open Finset

/-- Exact, finite chart sieve. Every D-sample sees q points in some chart.
If every chart has at most b points, the displayed cardinal inequality is necessary. -/
theorem finiteChartSieve {α ι : Type*} [DecidableEq α]
    (X : Finset α) (M : Finset ι) (C : ι → Finset α) (D q b : ℕ)
    (small : ∀ i ∈ M, (C i).card ≤ b)
    (cover : ∀ Z ∈ X.powersetCard D, ∃ i ∈ M, q ≤ (Z ∩ C i).card) :
    X.card.choose D ≤ M.card * (b.choose q * (X.card - q).choose (D - q)) := by
  classical
  let ext := fun T : Finset α =>
    ((X \ T).powersetCard (D - q)).image (fun V => T ∪ V)
  let layer := fun i : ι => ((X ∩ C i).powersetCard q).biUnion ext
  have sub : X.powersetCard D ⊆ M.biUnion layer := by
    intro Z hZ
    obtain ⟨i, hi, hq⟩ := cover Z hZ
    obtain ⟨T, hT, hc⟩ := exists_subset_card_eq hq
    have hTZ : T ⊆ Z := hT.trans inter_subset_left
    have hTC : T ⊆ C i := hT.trans inter_subset_right
    obtain ⟨hZX, hZD⟩ := mem_powersetCard.mp hZ
    apply mem_biUnion.mpr
    refine ⟨i, hi, mem_biUnion.mpr ⟨T, ?_, ?_⟩⟩
    · exact mem_powersetCard.mpr ⟨subset_inter (hTZ.trans hZX) hTC, hc⟩
    · apply mem_image.mpr
      refine ⟨Z \ T, mem_powersetCard.mpr ⟨sdiff_subset_sdiff hZX (by rfl), ?_⟩,
        union_sdiff_of_subset hTZ⟩
      rw [card_sdiff hTZ, hZD, hc]
  have budget (i : ι) (hi : i ∈ M) :
      (layer i).card ≤ b.choose q * (X.card - q).choose (D - q) := by
    calc
      _ ≤ ((X ∩ C i).powersetCard q).card * (X.card - q).choose (D - q) := by
        apply card_biUnion_le_card_mul
        intro T hT
        obtain ⟨hT', hc⟩ := mem_powersetCard.mp hT
        have hTX : T ⊆ X := hT'.trans inter_subset_left
        calc
          _ ≤ ((X \ T).powersetCard (D - q)).card := card_image_le
          _ = _ := by rw [card_powersetCard, card_sdiff hTX, hc]
      _ ≤ _ := by
        rw [card_powersetCard]
        exact Nat.mul_le_mul_right _ (Nat.choose_le_choose _
          ((card_le_card inter_subset_right).trans (small i hi)))
  calc
    X.card.choose D = (X.powersetCard D).card := (card_powersetCard D X).symm
    _ ≤ _ := card_le_card sub
    _ ≤ _ := card_biUnion_le_card_mul M layer _ budget

#print axioms finiteChartSieve
end SlopesAudit
