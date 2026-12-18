import SumProduct.Arithmetic.RelativeBlockSampling

/-! The exact pinned digit/profile auxiliary applied after table sampling,
without the n^(50*a) trimming of the external final Estimate. -/

open scoped BigOperators Classical
open Finset
open Erdos52 Erdos52.Refine Erdos52.Congruence Erdos52.Sample Erdos52.Digits

namespace AffineCollision.QiuV11

theorem relativeLimitLabels {H : Sample.Table} {Δ : ℚ → Plane}
    {E F : Finset ℚ} {d n K : ℕ} {a B β : ℝ} (hd : 1 ≤ d)
    (hb : H.Budget d n B a β) (he : E ⊆ F) (hne : E.Nonempty)
    (hal : Alphabet F Δ n a B K) :
    ∃ W ⊆ E, (E.card : ℝ) ≤ W.card * (n:ℝ)^(3*a) ∧ H.Limited Δ W d K := by
  let L := (H.indices d).toList.map fun l => (H.row l).p
  have hp (p : ℕ) (h : p ∈ L) : Nat.Prime p := by
    obtain ⟨l,_,rfl⟩ := List.mem_map.mp h
    exact (H.row l).prime
  obtain ⟨V,hV,hcost,hlim⟩ := hal E he hne L hp
    (by simpa only [L,List.length_map,length_toList] using hb.length hd)
  refine ⟨V,hV,hcost,?_⟩
  intro l hl
  exact hlim (H.row l).p (List.mem_map.mpr ⟨l,mem_toList.mpr hl,rfl⟩)

theorem relativeLimitedBlockSampling (a θ η : ℝ) (J : ℕ)
    (ha : 0 < a) (ha' : a ≤ 1/100)
    (hθ : 0 < θ) (hθ' : θ ≤ a/1000) (hη' : η ≤ a/100) (hJ : 1 ≤ J) :
    ∃ B : ℝ, 0 < B ∧ ∃ K : ℕ, 2 ≤ K ∧
    ∀ d t : ℕ, 1 ≤ d → ∀ β : ℝ, 0 < β →
    ∃ C c : ℝ, 0 < C ∧ 0 < c ∧ ∃ N : ℕ,
    ∀ n ≥ N, ∀ Z T U E : Finset ℚ,
      Z.Nonempty → Positive Z → Z.card ≤ n^J →
      T.Nonempty → U.Nonempty → T.card ≤ n^J → U.card ≤ n^J →
      E.Nonempty → E.card ≤ n →
      (∀ i ∈ E, mulOverlap Z n θ i) →
      ∀ Δ : ℚ → Plane,
      (∀ i ∈ E, (Δ i).1 ≠ 0 ∧ (Δ i).2 ≠ 0 ∧
        addOverlap T n η (Δ i).1 ∧ addOverlap U n η (Δ i).2) →
      ∃ (F : Finset ℚ) (H : Sample.Table), F ⊆ E ∧
        (E.card : ℝ) / (n : ℝ)^(4*a+4*θ) ≤ (F.card : ℝ) ∧
        H.Budget d n B a β ∧ H.Valid Δ F d t C c ∧ H.Limited Δ F d K := by
  let α := a/(8*J)
  have hJ0 : (0:ℝ) < J := Nat.cast_pos.mpr hJ
  have hα : 0 < α := by unfold α; positivity
  have hgap : 4*(J*α+η) ≤ a := by
    have h : α*(8*(J:ℝ)) = a := div_mul_cancel₀ _ (by positivity)
    linarith
  have hd' : 0 < base α ^ 2 := by unfold base; have := factor_pos hα; positivity
  obtain ⟨B,hB,hBtable⟩ := relativeBlockSampling a ha ha' θ hθ hθ' J hJ
  obtain ⟨K,hK,hal⟩ := alphabet_uniform ha hB hd'
  refine ⟨B,hB,K,hK,?_⟩
  intro d t hd β hβ
  obtain ⟨C,c,hC,hc,N,hN⟩ := hBtable d t hd β hβ
  refine ⟨C,c,hC,hc,N+2,?_⟩
  intro n hn Z T U E hz hp hsize hT hU hTs hUs hE hEn hpop Δ hadd
  have hn1 : 1 ≤ (n:ℝ) := by exact_mod_cast (show 1 ≤ n by omega)
  have hn0 : 0 < (n:ℝ) := by linarith
  have hal' := hal n hn1 E Δ (profiles hα hn1 hgap hT hU hTs hUs hadd)
  obtain ⟨G,H,hG,hcard,hbudget,hvalid⟩ :=
    hN n (by omega) Z E hz hp hsize hE hEn hpop Δ
  have hpos : 0 < (n:ℝ)^(a+4*θ) := Real.rpow_pos_of_pos hn0 _
  have he0 : 0 < (E.card:ℝ) := Nat.cast_pos.mpr (card_pos.mpr hE)
  have hGn : G.Nonempty := card_pos.mp (Nat.cast_pos.mp ((div_pos he0 hpos).trans_le hcard))
  obtain ⟨F,hF,hFcard,hFlim⟩ := relativeLimitLabels hd hbudget hG hGn hal'
  have hprod : (E.card:ℝ) ≤ (F.card * (n:ℝ)^(3*a)) * (n:ℝ)^(a+4*θ) :=
    ((div_le_iff₀ hpos).mp hcard).trans (mul_le_mul_of_nonneg_right hFcard hpos.le)
  rw [mul_assoc, ← Real.rpow_add hn0, show 3*a+(a+4*θ)=4*a+4*θ by ring] at hprod
  exact ⟨F,H,hF.trans hG,(div_le_iff₀ (Real.rpow_pos_of_pos hn0 _)).2 hprod,
    hbudget,hvalid.restrict hF,hFlim⟩

#print axioms relativeLimitLabels
#print axioms relativeLimitedBlockSampling

end AffineCollision.QiuV11
