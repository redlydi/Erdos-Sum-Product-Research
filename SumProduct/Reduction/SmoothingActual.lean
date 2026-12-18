import SumProduct.Reduction.SmoothingUniform

noncomputable section
namespace AffineCollision.Smoothing
open Finset
open scoped BigOperators

theorem expect_push {α β : Type*} [DecidableEq β] (A : Finset α) (B : Finset β)
    (u : α → β) (p : α → ℝ) (g : β → ℝ)
    (hu : ∀ a ∈ A, u a ∈ B) :
    (∑ b ∈ B, push A u p b * g b) = ∑ a ∈ A, p a * g (u a) := by
  classical
  unfold push
  simp_rw [Finset.sum_mul]
  calc
    _ = ∑ b ∈ B, ∑ a ∈ A.filter (u · = b), p a * g (u a) := by
      exact Finset.sum_congr rfl fun b _ =>
        Finset.sum_congr rfl fun a ha => by rw [(Finset.mem_filter.mp ha).2]
    _ = _ := Finset.sum_fiberwise_of_maps_to hu _

theorem push_probability {α β : Type*} [DecidableEq β] (A : Finset α) (B : Finset β)
    (u : α → β) (p : α → ℝ)
    (hu : ∀ a ∈ A, u a ∈ B) (hp : ∑ a ∈ A, p a=1) :
    ∑ b ∈ B, push A u p b=1 := by
  simpa using (expect_push A B u p (fun _ => 1) hu).trans (by simpa using hp)

theorem push_independent {α β U V Y : Type*}
    [DecidableEq U] [DecidableEq V] [DecidableEq Y]
    (A : Finset α) (B : Finset β) (U₀ : Finset U) (V₀ : Finset V)
    (u : α → U) (v : β → V) (f : U × V → Y)
    (p : α → ℝ) (q : β → ℝ)
    (hu : ∀ a ∈ A, u a ∈ U₀) (hv : ∀ b ∈ B, v b ∈ V₀)
    (y : Y) :
    push (A ×ˢ B) (fun x => f (u x.1,v x.2)) (fun x => p x.1*q x.2) y =
      push (U₀ ×ˢ V₀) f (fun x => push A u p x.1 * push B v q x.2) y := by
  classical
  let W := fun (i : U) (j : V) => if f (i,j)=y then (1:ℝ) else 0
  have hsum :
      (∑ i ∈ U₀, ∑ j ∈ V₀, push A u p i * push B v q j * W i j) =
        ∑ a ∈ A, ∑ b ∈ B, p a*q b*W (u a) (v b) := by
    simp_rw [mul_assoc, ← Finset.mul_sum]
    rw [expect_push A U₀ u p (fun i => ∑ j ∈ V₀, push B v q j * W i j) hu]
    exact Finset.sum_congr rfl fun a _ => by
      rw [expect_push B V₀ v q (W (u a)) hv]
  change (∑ x ∈ (A ×ˢ B).filter (fun x => f (u x.1,v x.2)=y), p x.1*q x.2) =
    ∑ x ∈ (U₀ ×ˢ V₀).filter (fun x => f x=y), push A u p x.1*push B v q x.2
  simp_rw [Finset.sum_filter, Finset.sum_product]
  simpa [W,mul_ite] using hsum.symm

theorem observedRows_norm {Ω R X : Type*} [DecidableEq R] [DecidableEq X]
    (S : Finset Ω) (X₀ : Finset X) (μ : Ω → ℝ)
    (r : Ω → R) (x : Ω → X) (fallback : X → ℝ)
    (hx : ∀ s ∈ S, x s ∈ X₀)
    (hm : ∑ x ∈ X₀, fallback x=1) (a : R) :
    ∑ b ∈ X₀, observedRows S μ r x fallback a b=1 := by
  classical
  by_cases hw : push S r μ a=0
  · simpa [observedRows,hw] using hm
  have hsum : (∑ b ∈ X₀, push S (fun s => (r s,x s)) μ (a,b))=push S r μ a := by
    unfold push
    simp_rw [Finset.sum_filter]
    rw [Finset.sum_comm]
    exact Finset.sum_congr rfl fun s hs => by
      by_cases h : r s=a <;> simp [h,Prod.mk.injEq,hx s hs]
  simp_rw [observedRows,ite_eq_right hw, ← Finset.sum_div, hsum, div_self hw]

/-- On an actual Cartesian product of independent halves, the first-half
conditional entropy after observing a refinement of the total is bounded
by the true two-half entropy loss. No joint-law compatibility hypothesis is
accepted: it is proved from the original Cartesian sampling and the pointwise
fact that the total is a function of the observed outputs. -/
theorem actual_independent_half_budget {α β U V R Y : Type*}
    [DecidableEq U] [DecidableEq V] [DecidableEq R] [DecidableEq Y]
    (A : Finset α) (B : Finset β) (U₀ : Finset U) (V₀ : Finset V)
    (R₀ : Finset R) (Y₀ : Finset Y)
    (μ : α → ℝ) (ν : β → ℝ)
    (u : α → U) (v : β → V) (r : α × β → R) (c : R → Y) (f : U × V → Y)
    (hμ : ∀ a ∈ A, 0≤μ a) (hν : ∀ b ∈ B, 0≤ν b)
    (hm : ∑ a ∈ A, μ a=1) (hn : ∑ b ∈ B, ν b=1)
    (hu : ∀ a ∈ A, u a ∈ U₀) (hv : ∀ b ∈ B, v b ∈ V₀)
    (hr : ∀ x ∈ A ×ˢ B, r x ∈ R₀) (hc : ∀ a ∈ R₀, c a ∈ Y₀)
    (hf : ∀ x ∈ U₀ ×ˢ V₀, f x ∈ Y₀)
    (hcoarse : ∀ x ∈ A ×ˢ B, c (r x)=f (u x.1,v x.2))
    (hcancel : ∀ x ∈ U₀ ×ˢ V₀, ∀ y ∈ U₀ ×ˢ V₀, f x=f y → x.1=y.1 → x=y) :
    let S := A ×ˢ B
    let m := fun x : α × β => μ x.1*ν x.2
    let p := push A u μ
    let q := push B v ν
    (∑ a ∈ R₀, push S r m a * entropy U₀
      (observedRows S m r (fun x => u x.1) p a)) ≤
        entropy U₀ p + entropy V₀ q - entropy Y₀
          (push (U₀ ×ˢ V₀) f (fun x => p x.1*q x.2)) := by
  classical
  dsimp only
  let S := A ×ˢ B
  let m := fun x : α × β => μ x.1*ν x.2
  let p := push A u μ
  let q := push B v ν
  let w := push S r m
  let P := observedRows S m r (fun x => u x.1) p
  have hmass (x) (hx : x ∈ S) : 0 ≤ m x := mul_nonneg (hμ x.1 (Finset.mem_product.mp hx).1)
    (hν x.2 (Finset.mem_product.mp hx).2)
  have hp (x : U) : 0≤p x := Finset.sum_nonneg fun a ha => hμ a (Finset.mem_filter.mp ha).1
  have hq (x : V) : 0≤q x := Finset.sum_nonneg fun b hb => hν b (Finset.mem_filter.mp hb).1
  have hpm := push_probability A U₀ u μ hu hm
  have hqm := push_probability B V₀ v ν hv hn
  change (∑ a ∈ R₀, w a*entropy U₀ (P a)) ≤
    entropy U₀ p + entropy V₀ q - entropy Y₀ (push (U₀ ×ˢ V₀) f (fun x => p x.1*q x.2))
  apply observed_half_budget U₀ V₀ Y₀ R₀ p q f w P c
    (fun x _ => hp x) (fun x _ => hq x) hpm hqm hf hcancel hc
  · exact fun a _ => Finset.sum_nonneg fun x hx => hmass x (Finset.mem_filter.mp hx).1
  · intro a ha b hb
    unfold P observedRows
    split_ifs
    · exact hp b
    · apply div_nonneg
      · exact Finset.sum_nonneg fun x hx => hmass x (Finset.mem_filter.mp hx).1
      · exact Finset.sum_nonneg fun x hx => hmass x (Finset.mem_filter.mp hx).1
  · intro a ha
    exact observedRows_norm S U₀ m r (fun x => u x.1) p
      (fun x hx => hu x.1 (Finset.mem_product.mp hx).1) hpm a
  · intro y hy b hb
    change mixture (R₀.filter (c ·=y)) (push S r m)
      (observedRows S m r (fun x => u x.1) p) b = _
    rw [observedRows_coarsen_compat S R₀ m r (fun x => u x.1) c p hmass hr]
    calc
      _ = push S (fun x => (f (u x.1,v x.2),u x.1)) m (y,b) := by
        unfold push
        congr 1
        apply Finset.filter_congr
        intro x hxS
        change (c (r x),u x.1)=(y,b) ↔ (f (u x.1,v x.2),u x.1)=(y,b)
        rw [hcoarse x hxS]
      _ = _ := push_independent A B U₀ V₀ u v (fun x => (f x,x.1)) μ ν hu hv (y,b)

end AffineCollision.Smoothing
#print axioms AffineCollision.Smoothing.push_independent
#print axioms AffineCollision.Smoothing.actual_independent_half_budget

