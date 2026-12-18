import Mathlib.Tactic
import Mathlib.NumberTheory.Padics.PadicVal.Basic
import Mathlib.Data.Finset.Prod
import Mathlib.MeasureTheory.Integral.MeanInequalities

/-! A positive-coefficient even-moment replacement for the valuation-layer
square-function argument: every balanced word contains two slots in one
layer, because a p-adic minimum cannot occur uniquely. -/
namespace SlopesValuationLayer
open Finset

/-- Zero partial sums are essential: Mathlib defines padicValRat p 0 = 0,
not infinity. All nonzero partial sums retain the strict lower bound. -/
theorem sum_level {α : Type*} (p : ℕ) [Fact p.Prime] (s : Finset α)
    (f : α → ℚ) (b : ℤ)
    (levels : ∀ i ∈ s, b < padicValRat p (f i)) (nonzero : ∑ i ∈ s, f i ≠ 0) :
    b < padicValRat p (∑ i ∈ s, f i) := by
  classical
  induction s using Finset.induction_on with
  | empty => simp at nonzero
  | @insert a s ha ih =>
    rw [sum_insert ha] at nonzero ⊢
    by_cases hz : ∑ i ∈ s, f i = 0
    · simpa [hz] using levels a (mem_insert_self _ _)
    · apply lt_of_lt_of_le _ (padicValRat.min_le_padicValRat_add nonzero)
      exact lt_min (levels a (mem_insert_self _ _))
        (ih (fun i hi => levels i (mem_insert_of_mem hi)) hz)

/-- Two distinct active slots realize the same least signed rational order. -/
theorem repeated_min {α : Type*} (p : ℕ) [Fact p.Prime] (s : Finset α)
    (hs : s.Nonempty) (f : α → ℚ) (hn : ∀ i ∈ s, f i ≠ 0)
    (balance : ∑ i ∈ s, f i = 0) :
    ∃ i ∈ s, ∃ j ∈ s, i ≠ j ∧ padicValRat p (f i)=padicValRat p (f j) ∧
       ∀ k ∈ s, padicValRat p (f i) ≤ padicValRat p (f k) := by
  classical
  obtain ⟨i,hi,hm⟩ := s.exists_min_image (fun z => padicValRat p (f z)) hs
  by_contra! no
  have heq : ∑ k ∈ s.erase i, f k = -f i := by
    have := (s.sum_erase_add f hi).trans balance
    linarith
  have H := sum_level p (s.erase i) f (padicValRat p (f i)) (by
    intro k hk
    obtain ⟨hne,hk'⟩ := mem_erase.mp hk
    apply lt_of_le_of_ne (hm k hk')
    intro hh
    obtain ⟨k',hk',hk''⟩ := no i hi k hk' (Ne.symm hne) hh
    exact (not_lt_of_ge (hm k' hk')) hk'')
    (by rw [heq]; simpa using hn i hi)
  rw [heq,padicValRat.neg] at H
  exact lt_irrefl _ H

/-- From actual indexed signed-sum collisions, not a surrogate model.
Every word in W has a nonzero signed scalar in every position and sum zero.
Sign changes do not affect its exact layer (padicValRat.neg). -/
theorem collision_cover {word pos : Type*} [DecidableEq word] [DecidableEq pos]
    (p : ℕ) [Fact p.Prime] (W : Finset word) (I : Finset pos) (hI : I.Nonempty)
    (val : word → pos → ℚ)
    (hn : ∀ w ∈ W, ∀ i ∈ I, val w i ≠ 0)
    (zero : ∀ w ∈ W, ∑ i ∈ I, val w i = 0)
    (layers : Finset ℤ) (inLayer : ∀ w ∈ W, ∀ i ∈ I, padicValRat p (val w i) ∈ layers) :
    W.card ≤ ∑ ij ∈ (I ×ˢ I).filter (fun ij => ij.1≠ij.2), ∑ b ∈ layers,
      (W.filter (fun w => padicValRat p (val w ij.1)=b ∧ padicValRat p (val w ij.2)=b)).card := by
  classical
  let pairs := (I ×ˢ I).filter (fun ij => ij.1≠ij.2)
  let cell (ij : pos × pos) (b : ℤ) := W.filter (fun w =>
    padicValRat p (val w ij.1)=b ∧ padicValRat p (val w ij.2)=b)
  have incl : W ⊆ pairs.biUnion (fun ij => layers.biUnion (cell ij)) := by
    intro w hw
    obtain ⟨i,hi,j,hj,hij,hval,_⟩ := repeated_min p I hI (val w) (hn w hw) (zero w hw)
    exact mem_biUnion.mpr ⟨(i,j),mem_filter.mpr ⟨mem_product.mpr ⟨hi,hj⟩,hij⟩,
      mem_biUnion.mpr ⟨_,inLayer w hw i hi,mem_filter.mpr ⟨hw,rfl,hval.symm⟩⟩⟩
  exact (card_le_card incl).trans (card_biUnion_le.trans
    (sum_le_sum (fun ij _ => card_biUnion_le)))

/-- Normalize the pair-count estimate after the genuine valuation cover.
The numeric input pairCap is the per-pair two-marked-slot Fourier/Hölder
inequality, not the combined square-function or retention estimate. -/
theorem layer_square {ι β : Type*} (pairs : Finset ι) (levels : Finset β)
    (w : ι → β → ℝ) (layer : β → ℝ) (total : ℝ) (k : ℕ)
    (ht : 0 < total)
    (count : total^(k+2) ≤ ∑ i ∈ pairs, ∑ b ∈ levels, w i b)
    (pairCap : ∀ i ∈ pairs, ∀ b ∈ levels, w i b ≤ layer b ^ 2 * total ^ k) :
    total^2 ≤ pairs.card * ∑ b ∈ levels, layer b^2 := by
  have h : total^(k+2) ≤ (pairs.card * (∑ b ∈ levels, layer b^2)) * total^k := by
    calc
      _ ≤ _ := count
      _ ≤ ∑ _i ∈ pairs, ∑ b ∈ levels, layer b ^ 2 * total ^ k :=
        sum_le_sum (fun i hi => sum_le_sum (fun b hb => pairCap i hi b hb))
      _ = _ := by simp [← sum_mul, mul_assoc]
  rw [pow_add,mul_comm (total^k)] at h
  exact le_of_mul_le_mul_right h (pow_pos ht k)

open MeasureTheory
open scoped ENNReal

/-- Actual analytic estimate for the two marked slots and all remaining slots,
valid on any Haar/spectral space, with no restriction on the two signs.
Apply after taking complex absolute values. -/
theorem two_marked_holder {Ω : Type*} [MeasurableSpace Ω] (μ : Measure Ω)
    (u v : Ω → ℝ≥0∞) (hu : AEMeasurable u μ) (hv : AEMeasurable v μ) (k : ℕ) :
    ∫⁻ x, (u x)^2 * (v x)^k ∂μ ≤
       (∫⁻ x, (u x)^(k+2) ∂μ)^(2/((k:ℝ)+2) : ℝ) *
       (∫⁻ x, (v x)^(k+2) ∂μ)^((k:ℝ)/((k:ℝ)+2) : ℝ) := by
  let a := (2/((k:ℝ)+2) : ℝ)
  let b := ((k:ℝ)/((k:ℝ)+2) : ℝ)
  have hn : (0:ℝ) < k+2 := by positivity
  have ab : a+b=1 := by dsimp [a,b]; field_simp; ring
  have f := ENNReal.lintegral_mul_norm_pow_le (hu.pow_const (k+2 : ℕ))
    (hv.pow_const (k+2 : ℕ)) (show (0:ℝ) ≤ a by dsimp [a]; positivity)
      (show (0:ℝ) ≤ b by dsimp [b]; positivity) ab
  change _ ≤ (∫⁻ x, (u x)^(k+2) ∂μ)^a * (∫⁻ x,(v x)^(k+2) ∂μ)^b
  refine le_trans (le_of_eq ?_) f
  apply lintegral_congr
  intro x
  change (u x)^2*(v x)^k=((u x)^(k+2))^a*((v x)^(k+2))^b
  have ha : ((k+2:ℕ):ℝ)*a=2 := by push_cast; dsimp [a]; field_simp
  have hb : ((k+2:ℕ):ℝ)*b=k := by push_cast; dsimp [b]; field_simp
  rw [← ENNReal.rpow_natCast_mul,← ENNReal.rpow_natCast_mul,ha,hb,
    ENNReal.rpow_natCast]
  norm_num

#print axioms two_marked_holder

#print axioms repeated_min
#print axioms collision_cover
#print axioms layer_square
end SlopesValuationLayer
