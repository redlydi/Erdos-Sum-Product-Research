import SumProduct.Reduction.SmoothingPosterior

/-! Average increment for actual shifts in an arbitrary (possibly infinite)
numerical group. Both past and next supports are finite; no ambient finite
group model or rounding is used. -/
noncomputable section
namespace AffineCollision.Smoothing
open Finset
open scoped BigOperators

def actualAfterOutput {E Y G : Type*} [DecidableEq Y] (A : Finset E)
    (out : E → Y) (y : Y) (p : G → ℝ) (T : E → G ≃ G) (x : G) : ℝ :=
  mixture (currentFiber A out y) (fun _ => ((currentFiber A out y).card : ℝ)⁻¹)
    (fun e x' => p (T e x')) x

theorem finite_edge_average_increment {E Y G : Type*} [DecidableEq Y] [DecidableEq G]
    (A : Finset E) (Z : Finset Y) (out : E → Y) (hA : A.Nonempty)
    (ho : ∀ e ∈ A, out e ∈ Z) (X S : Finset G)
    (p : G → ℝ) (T : E → G ≃ G)
    (hcover : ∀ a ∈ A, S.map (T a).symm.toEmbedding ⊆ X)
    (hzero : ∀ x ∉ S, p x=0) :
    edgeMean A (fun e => kl X (fun x => p (T e x)) (actualAfterOutput A out (out e) p T)) =
    edgeMean A (fun e => entropy X (actualAfterOutput A out (out e) p T)) - entropy S p := by
  classical
  let f := currentFiber A out
  let Q := fun y => actualAfterOutput A out y p T
  let n : ℝ := A.card
  have hn : n≠0 := by
    change (A.card : ℝ) ≠ 0
    exact_mod_cast (Nat.ne_of_gt hA.card_pos)
  have heach (y : Y) : (∑ e ∈ f y, kl X (fun x => p (T e x)) (Q y)) =
      ∑ e ∈ f y, (entropy X (Q y) - entropy S p) := by
    by_cases h0 : (f y).card=0
    · have hEmpty : f y=∅ := Finset.card_eq_zero.mp h0
      simp [hEmpty]
    have hn' : (((f y).card : ℝ))≠0 := by exact_mod_cast h0
    have hweights : (∑ _e ∈ f y, ((f y).card : ℝ)⁻¹)=1 := by simp [h0]
    have hm := finite_support_translate_kl_increment (f y) X S
      (fun _ => ((f y).card : ℝ)⁻¹) p T
      (fun a ha => hcover a (Finset.mem_filter.mp ha).1) hzero hweights
    change (∑ e ∈ f y, ((f y).card : ℝ)⁻¹ * kl X (fun x => p (T e x)) (Q y)) = entropy X (Q y) - entropy S p at hm
    rw [← Finset.mul_sum] at hm
    have hmul := congrArg (fun u : ℝ => ((f y).card : ℝ) * u) hm
    simpa [← mul_assoc, mul_inv_cancel₀ hn', nsmul_eq_mul, mul_sub] using hmul
  have hlhs : (∑ e ∈ A, kl X (fun x => p (T e x)) (Q (out e))) =
      ∑ e ∈ A, (entropy X (Q (out e)) - entropy S p) := by
    calc
      _ = ∑ y ∈ Z, ∑ e ∈ f y, kl X (fun x => p (T e x)) (Q (out e)) :=
        (Finset.sum_fiberwise_of_maps_to ho _).symm
      _ = ∑ y ∈ Z, ∑ e ∈ f y, kl X (fun x => p (T e x)) (Q y) := by
        apply Finset.sum_congr rfl
        intro y _
        apply Finset.sum_congr rfl
        intro e he
        rw [(Finset.mem_filter.mp he).2]
      _ = ∑ y ∈ Z, ∑ e ∈ f y, (entropy X (Q y) - entropy S p) :=
        Finset.sum_congr rfl fun y _ => heach y
      _ = ∑ y ∈ Z, ∑ e ∈ f y, (entropy X (Q (out e)) - entropy S p) := by
        apply Finset.sum_congr rfl
        intro y _
        apply Finset.sum_congr rfl
        intro e he
        rw [(Finset.mem_filter.mp he).2]
      _ = _ := Finset.sum_fiberwise_of_maps_to ho _
  change (∑ e ∈ A, kl X (fun x => p (T e x)) (Q (out e)))/n =
    (∑ e ∈ A, entropy X (Q (out e)))/n - entropy S p
  rw [hlhs, Finset.sum_sub_distrib, sub_div]
  have hc : (∑ _e ∈ A, entropy S p)=n*entropy S p := by
    simp [n,nsmul_eq_mul]
  rw [hc]
  have hcancel : (n * entropy S p)/n = entropy S p := by field_simp
  rw [hcancel]

end AffineCollision.Smoothing
#print axioms AffineCollision.Smoothing.finite_edge_average_increment

