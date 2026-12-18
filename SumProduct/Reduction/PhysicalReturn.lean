import SumProduct.AffineCollision.CollisionGroup
import SumProduct.AffineCollision.CommonMovesWord
import SumProduct.Reduction.Scale

/-! A concrete, finite mixed-group return board on an actual physical layout
    suffices for the calibrated obstruction. No arithmetic estimate,
    smoothing theorem, or large-input layout extraction is assumed here. -/

namespace AffineCollision
open Filter CommonMoves
open scoped BigOperators

section BoardCount

variable {ι G : Type*} [AddCommGroup G] [DecidableEq G]

theorem returns_subtype_eq (W : Finset G) (v : ι → G) (i : ι) :
    CommonMoves.returns ((↑) : W → G) v i =
      ((W.filter fun a => a + v i ∈ W).card : ℝ) := by
  classical
  unfold CommonMoves.returns
  have he (a : W) : (∃ b : W, (b : G) = (a : G) + v i) ↔ (a : G) + v i ∈ W := by
    constructor
    · rintro ⟨b, hb⟩
      rw [← hb]
      exact b.property
    · intro ha
      exact ⟨⟨(a : G) + v i, ha⟩, rfl⟩
  simp_rw [he]
  rw [← Finset.sum_subtype W (fun _ => Iff.rfl) (fun a =>
    if a+v i ∈ W then (1:ℝ) else 0)]
  rw [← Finset.sum_filter _ (fun _ => (1:ℝ))]
  simp

end BoardCount

theorem physicalSlope_commonReturn {N m : ℕ} (X : SlopesLayout N)
    (μ : Law (Addr N (N^2))) (W : Finset SlopeGroup) (hn : W.Nonempty)
    (p : ℝ) (hp : 0 ≤ p)
    (hret : ∀ a, p * W.card ≤
      ((W.filter fun z => z + slopeGroupLabel X a ∈ W).card : ℝ)) :
    p^(2*m) ≤ (W.card : ℝ) * collision μ (slopesWord (m := m) X) := by
  classical
  let _ : Nonempty W := by
    obtain ⟨z,hz⟩ := hn
    exact ⟨⟨z,hz⟩⟩
  rw [physicalSlope_collision]
  have hi : Function.Injective ((↑) : W → SlopeGroup) := Subtype.coe_injective
  have hret' (a : Addr N (N^2)) :
      p * (Fintype.card W : ℝ) ≤ returns ((↑) : W → SlopeGroup) (slopeGroupLabel X) a := by
    rw [Fintype.card_coe, returns_subtype_eq]
    exact hret a
  simpa only [Fintype.card_coe] using
    (common_moves_collision ((↑) : W → SlopeGroup) hi (slopeGroupLabel X)
      μ p hp hret' m)

theorem physicalShift_commonReturn {N b m : ℕ} (X : ShiftsLayout N b)
    (μ : Law (ShiftAddr N b)) (W : Finset ShiftGroup) (hn : W.Nonempty)
    (p : ℝ) (hp : 0 ≤ p)
    (hret : ∀ a, p * W.card ≤
      ((W.filter fun z => z + shiftGroupLabel X a ∈ W).card : ℝ)) :
    p^(2*m) ≤ (W.card : ℝ) * collision μ (shiftsWord (m := m) X) := by
  classical
  let _ : Nonempty W := by
    obtain ⟨z,hz⟩ := hn
    exact ⟨⟨z,hz⟩⟩
  rw [physicalShift_collision]
  have hi : Function.Injective ((↑) : W → ShiftGroup) := Subtype.coe_injective
  have hret' (a : ShiftAddr N b) :
      p * (Fintype.card W : ℝ) ≤ returns ((↑) : W → ShiftGroup) (shiftGroupLabel X) a := by
    rw [Fintype.card_coe, returns_subtype_eq]
    exact hret a
  simpa only [Fintype.card_coe] using
    (common_moves_collision ((↑) : W → ShiftGroup) hi (shiftGroupLabel X)
      μ p hp hret' m)

/-- Data from a single concrete constructed layout at a prechosen N. -/
def FiniteBoardAt (B N : ℕ) (p sizeCap : ℝ) : Prop :=
  (∃ X : SlopesLayout N, ∃ W : Finset SlopeGroup, W.Nonempty ∧
    (W.card : ℝ) ≤ sizeCap ∧ ∀ a, p * W.card ≤
      ((W.filter fun z => z + slopeGroupLabel X a ∈ W).card : ℝ)) ∨
  (∃ b : ℕ, b ≤ N ^ B ∧ ∃ X : ShiftsLayout N b, ∃ W : Finset ShiftGroup, W.Nonempty ∧
    (W.card : ℝ) ≤ sizeCap ∧ ∀ a, p * W.card ≤
      ((W.filter fun z => z + shiftGroupLabel X a ∈ W).card : ℝ))

theorem finiteBoard_obstructs {B m N : ℕ} {p sizeCap : ℝ} (hp : 0 ≤ p)
    (hgap : threshold N m ≤ p^(2*m) / sizeCap)
    (board : FiniteBoardAt B N p sizeCap) : AffineObstructionAt B m N := by
  have localLe (s E : ℝ) (hs : 0 < s) (hsize : s ≤ sizeCap)
      (hlow : p^(2*m) ≤ s * E) : threshold N m ≤ E := by
    have hg : threshold N m ≤ p^(2*m) / s :=
      hgap.trans (div_le_div_of_nonneg_left (pow_nonneg hp _) hs hsize)
    have hmul := (le_div_iff₀ hs).mp hg
    apply le_of_mul_le_mul_left _ hs
    rw [mul_comm s (threshold N m)]
    exact hmul.trans hlow
  rcases board with ⟨X, W, hW, hsize, hret⟩ | ⟨b, hb, X, W, hW, hsize, hret⟩
  · refine Or.inl ⟨X, fun μ => localLe _ _ ?_ hsize
      (physicalSlope_commonReturn X μ W hW p hp hret (m := m))⟩
    exact_mod_cast hW.card_pos
  · refine Or.inr ⟨b, hb, X, fun μ => localLe _ _ ?_ hsize
      (physicalShift_commonReturn X μ W hW p hp hret (m := m))⟩
    exact_mod_cast hW.card_pos

/-- AC at its true quantifiers rules out any already constructed finite board
    of the specified return and size, at the exact floor scale. This does
    not claim that a pair of small sum/product sets constructs the board. -/
theorem exists_common_moment_no_calibrated_board
    (h : CollisionEstimate) (a b J B : ℕ) (ha : 0 < a) (hab : a < b) (hB : 1 ≤ B) :
    let δ : ℝ := (a : ℝ) / b
    let lam : ℝ := δ/16
    let γ : ℝ := δ^2/100000000
    let k : ℕ := AffineCollision.FixedMoment.rounds a b
    ∃ m : ℕ, 1 ≤ m ∧ FixedMomentAC B m ∧ ∀ᶠ n : ℝ in atTop,
      ¬ FiniteBoardAt B ⌊n ^ (3*lam)⌋₊
        (n ^ (-(6*((k+1:ℕ):ℝ)*γ))) (n ^ (((k+1)*J:ℕ):ℝ)) := by
  dsimp only
  obtain ⟨m, hm, hfix, he⟩ := exists_common_calibrated_moment h a b J B ha hab hB
  refine ⟨m, hm, hfix, ?_⟩
  filter_upwards [he, eventually_gt_atTop (0 : ℝ)] with n en hn
  intro board
  have hsize : 0 < n ^ ((((AffineCollision.FixedMoment.rounds a b+1)*J):ℕ):ℝ) :=
    Real.rpow_pos_of_pos hn _
  have gap := en.2 (p := n ^ (-(6*((AffineCollision.FixedMoment.rounds a b+1:ℕ):ℝ)*(((a:ℝ)/b)^2/100000000))))
    le_rfl hsize le_rfl
  exact en.1 (finiteBoard_obstructs (Real.rpow_nonneg hn.le _) gap.le board)

end AffineCollision

#print axioms AffineCollision.returns_subtype_eq
#print axioms AffineCollision.physicalSlope_commonReturn
#print axioms AffineCollision.physicalShift_commonReturn
#print axioms AffineCollision.finiteBoard_obstructs
#print axioms AffineCollision.exists_common_moment_no_calibrated_board
