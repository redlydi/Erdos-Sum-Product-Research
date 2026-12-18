import SumProduct.Arithmetic.NativeBlockPool
import SumProduct.Arithmetic.RelativeDigits
import SumProduct.AffineCollision.Slopes.StopCalibration

open scoped BigOperators Classical
open Finset
open Erdos52 Erdos52.Refine Erdos52.Congruence Erdos52.Sample Erdos52.Digits

namespace AffineCollision.QiuV11.NativeTree

noncomputable section

def signal (z : ℚ → ℂ) (X : Finset ℚ) : ℝ := ‖∑ x ∈ X, z x‖

lemma signal_le_card {z : ℚ → ℂ} {F X : Finset ℚ} (hX : X ⊆ F)
    (hz : ∀ x ∈ F, ‖z x‖ ≤ 1) : signal z X ≤ (X.card : ℝ) :=
  (norm_sum_le _ _).trans (by
    simpa using (Finset.sum_le_sum (s := X) (fun x hx => hz x (hX hx))))

theorem calibrated_native_stop {H : Sample.Table} {F : Finset ℚ} {Δ : ℚ → Plane}
    {d t : ℕ} {C c N : ℝ} (hv : H.Valid Δ F d t C c) (hd : 0 < d)
    (hn : 1 < N) (hF : F.Nonempty) (z : ℚ → ℂ) (hz : ∀ x ∈ F, ‖z x‖ ≤ 1)
    (hs : N ^ (519/1000 : ℝ) ≤ signal z F) :
    ∃ j < d, ∃ X, Good H F j X ∧ N ^ (514/1000 : ℝ) ≤ signal z X ∧
      ∀ Y ∈ children H j X, signal z Y < N ^ (-(1/(200*(d : ℝ)))) * signal z X :=
  AffineCollision.SlopesStopCalibration.calibrated_stop (signal z) (children H) (Good H F)
    d F N hd hn hs (root_good hv hF) (fun _ _ _ => child_good)
    (fun _ hX => norm_end_le_one hv hX z hz)

theorem calibrated_native_children {H : Sample.Table} {F X : Finset ℚ} {Δ : ℚ → Plane}
    {d t j K : ℕ} {C c N γ : ℝ} (hv : H.Valid Δ F d t C c) (hj : j < d)
    (hX : Good H F j X) (hpos : Positive F) (hfit : ∀ x ∈ F, Fit Δ x)
    (hl : H.Limited Δ F d K) (hn : 1 < N)
    (hk : ((K ^ (H.block j).card : ℕ) : ℝ) ≤ N ^ (2/1000 : ℝ))
    (hgap : (2 : ℝ) ≤ N ^ (7/1000 : ℝ)) (z : ℚ → ℂ)
    (hs : N ^ (514/1000 : ℝ) ≤ signal z X)
    (hstop : ∀ Y ∈ children H j X, signal z Y ≤ N ^ (-γ) * signal z X) :
    ∃ D ⊆ children H j X,
      (∀ Y ∈ D, N ^ (505/1000 : ℝ) ≤ signal z Y) ∧ N ^ γ / 2 ≤ D.card := by
  apply AffineCollision.SlopesStopCalibration.calibrated_children
    (children H j X) (signal z) N γ (signal z X) hn hs _ hgap (norm_children j X z) hstop
  exact (Nat.cast_le.mpr ((child_arity hv hj hX hpos hfit).trans
    (exact_cell_arity hj (pieces_subset hX) hl))).trans hk

theorem calibrated_native_exact_cell {H : Sample.Table} {F X Y : Finset ℚ} {Δ : ℚ → Plane}
    {d t j K : ℕ} {C c N : ℝ} (hv : H.Valid Δ F d t C c) (hj : j < d)
    (hX : Good H F j X) (hY : Y ∈ children H j X) (hpos : Positive F)
    (hfit : ∀ x ∈ F, Fit Δ x) (hl : H.Limited Δ F d K) (hn : 1 < N)
    (hk : ((K ^ (H.block j).card : ℕ) : ℝ) ≤ N ^ (2/1000 : ℝ))
    (z : ℚ → ℂ) (hs : N ^ (505/1000 : ℝ) ≤ signal z Y)
    (hx : N ^ (514/1000 : ℝ) ≤ signal z X) (hz : ∀ x ∈ F, ‖z x‖ ≤ 1) :
    ∃ Z ∈ exactCells H Δ j Y, Z ∈ blockCandidatePool H Δ F j (N ^ (514/1000 : ℝ)) ∧
      N ^ (503/1000 : ℝ) ≤ signal z Z := by
  have hYsub := (pieces_subset hY).trans (pieces_subset hX)
  have hc := (Nat.cast_le.mpr (exact_cell_arity hj hYsub hl)).trans hk
  let f (W : Finset ℚ) := ∑ x ∈ W, z x
  have hsum : (∑ W ∈ exactCells H Δ j Y, f W) = ∑ x ∈ Y, z x := pieces_sum Y _ z
  have hstart : N ^ (505/1000 : ℝ) ≤ ‖∑ W ∈ exactCells H Δ j Y, f W‖ := by
    rw [hsum]
    exact hs
  obtain ⟨Z,hZ,hz'⟩ := AffineCollision.SlopesStopCalibration.calibrated_exact_cell
    (exactCells H Δ j Y) f N hn hc hstart
  exact ⟨Z,hZ,exact_child_cell_in_pool hv hj hX
    (hx.trans (signal_le_card (pieces_subset hX) hz)) hpos hfit hY hZ,hz'⟩

/-- Clip at the literal floor after sampling, without using a frequency. -/
theorem spectral_size_clip {H : Sample.Table} {F : Finset ℚ} {Δ : ℚ → Plane}
    {d t n K : ℕ} {C c : ℝ} (hn : 1 < (n:ℝ))
    (hsmall : 2 ≤ (n:ℝ)^(52/100 : ℝ)) (hbig : (n:ℝ)^(52/100 : ℝ) ≤ F.card)
    (hv : H.Valid Δ F d t C c) (hl : H.Limited Δ F d K) :
    ∃ G ⊆ F, G.card = ⌊(n:ℝ)^(52/100 : ℝ)⌋₊ ∧
      (n:ℝ)^(52/100 : ℝ) / 2 ≤ G.card ∧
      (G.card:ℝ) ≤ (n:ℝ)^(52/100 : ℝ) ∧ H.Valid Δ G d t C c ∧ H.Limited Δ G d K := by
  let k := (n:ℝ)^(52/100 : ℝ)
  have hk : 0 ≤ k := Real.rpow_nonneg (by linarith) _
  have hcard : ⌊k⌋₊ ≤ F.card := Nat.floor_le_of_le hbig
  obtain ⟨G,hG,hGcard⟩ := Finset.exists_subset_card_eq hcard
  refine ⟨G,hG,hGcard,?_,?_,hv.restrict hG,fun i hi =>
    (Finset.card_le_card (Finset.image_mono _ hG)).trans (hl i hi)⟩
  · rw [hGcard]
    have hlow := Nat.lt_floor_add_one k
    change 2 ≤ k at hsmall
    change k / 2 ≤ (⌊k⌋₊ : ℝ)
    linarith
  · rw [hGcard]
    exact Nat.floor_le hk

theorem relative_size_enough_for_clip {n : ℕ} {E F : Finset ℚ} (hn : 1 < (n:ℝ))
    (hE : (n:ℝ)^(1-2/300000 : ℝ) ≤ E.card)
    (hF : (E.card:ℝ) / (n:ℝ)^(4*(1/100)+4*(1/100000) : ℝ) ≤ F.card) :
    (n:ℝ)^(52/100 : ℝ) ≤ F.card := by
  have hn0 := zero_lt_one.trans hn
  calc
    _ ≤ (n:ℝ)^((1-2/300000)-(4*(1/100)+4*(1/100000)) : ℝ) :=
      Real.rpow_le_rpow_of_exponent_le hn.le (by norm_num)
    _ = (n:ℝ)^(1-2/300000 : ℝ) / (n:ℝ)^(4*(1/100)+4*(1/100000) : ℝ) :=
      Real.rpow_sub hn0 _ _
    _ ≤ _ := (div_le_div_of_nonneg_right hE (Real.rpow_nonneg hn0.le _)).trans hF

#print axioms calibrated_native_stop
#print axioms calibrated_native_children
#print axioms calibrated_native_exact_cell
#print axioms spectral_size_clip
#print axioms relative_size_enough_for_clip

end
end AffineCollision.QiuV11.NativeTree
