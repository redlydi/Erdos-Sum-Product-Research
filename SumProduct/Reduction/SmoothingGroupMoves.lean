
import SumProduct.Reduction.SmoothingIIDGlue
import SumProduct.AffineCollision.DoubledCountLaw

/-! The two matched center labels now certify actual grouped moves on a
single integer-count law, rather than only moves from each edge to its own
center. -/
noncomputable section
namespace AffineCollision.Smoothing.IID
open Finset
open scoped BigOperators

theorem actual_cover_group_moves {A G : Type*} [Fintype A] [DecidableEq G]
    [AddCommGroup G] (f : A → G) {n : ℕ} (w : PairWord A n)
    (E : Finset (Edge A)) (T : ℝ) (h : CountedCover f w E T) :
    ∃ (center : {e // e∈E} → Edge A) (labels : Finset (G × Edge A))
      (V : Finset G) (c : G → ℕ),
      ((labels.card : ℕ) : ℝ) ≤ 8*Real.exp T * ((E.image (edgeOut f)).card : ℝ) ∧
      (∀ e : {e // e∈E}, (edgeOut f e.1,center e) ∈ labels) ∧
      (∀ z∉V, c z=0) ∧ (∑ z ∈ V, c z) = (matchingPast f w).card^2 ∧
      ∀ e e' : {e // e∈E}, (edgeOut f e.1,center e)=(edgeOut f e'.1,center e') →
        (((Real.exp T)^2)⁻¹)^2 * ((∑ z ∈ V, c z : ℕ) : ℝ) ≤
          ∑ z ∈ V, (min (c z) (c (z+(f e.1.1-f e'.1.1))) : ℝ) := by
  classical
  obtain ⟨C,hC,hCout,hCov⟩ := h
  have hchoice (e : {e // e∈E}) := hCov e.1 e.2
  choose center hcenter hpop using hchoice
  obtain ⟨L,hL,hLe⟩ := finite_label_cover E (edgeOut f) C (8*Real.exp T) hC center hcenter
  obtain ⟨V,c,hzc,hM,hret⟩ :=
    AffineCollision.MultiplicityCounts.exists_doubled_count_law (aggSupport f n) (pastCount f w)
      (pastCount_zero f w)
  rw [pastCount_total f w] at hM
  refine ⟨center,L,V,c,hL,hLe,hzc,hM,?_⟩
  intro e e' he
  let a := f e.1.1-f (center e).1
  let b := f e'.1.1-f (center e').1
  have hcen : center e=center e' := congrArg Prod.snd he
  have hm : a-b=f e.1.1-f e'.1.1 := by
    dsimp [a,b]
    rw [hcen]
    abel
  let lam : ℝ := ((Real.exp T)^2)⁻¹
  let M : ℝ := (matchingPast f w).card
  have hp := mul_le_mul (hpop e) (hpop e') (by positivity : 0 ≤ lam*M)
    (Finset.sum_nonneg fun _ _ => le_min (Nat.cast_nonneg _) (Nat.cast_nonneg _))
  have hr : ((↑(∑ z ∈ aggSupport f n, min (pastCount f w z) (pastCount f w (z+a))) : ℝ) *
      (↑(∑ z ∈ aggSupport f n, min (pastCount f w z) (pastCount f w (z+b))) : ℝ)) ≤
      (↑(∑ z ∈ V, min (c z) (c (z+(a-b)))) : ℝ) := by
    exact_mod_cast hret a b
  push_cast at hr
  rw [hm] at hr
  calc
    _ = (lam*M)*(lam*M) := by
      rw [hM,Nat.cast_pow]
      change lam^2*M^2=_
      ring
    _ ≤ _ := hp.trans hr

end AffineCollision.Smoothing.IID
#print axioms AffineCollision.Smoothing.IID.actual_cover_group_moves

