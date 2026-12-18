import SumProduct.Reduction.SmoothingActual

noncomputable section
namespace AffineCollision.Smoothing
open Finset
open scoped BigOperators

/-- Extend an actual finite earlier sample space by an independent uniform
current edge. Pushforward can be computed by conditioning on each edge. -/
theorem push_uniform_extension {Ω E Z : Type*} [DecidableEq Z]
    (S : Finset Ω) (A : Finset E) (μ : Ω → ℝ)
    (F : Ω × E → Z) (z : Z) :
    push (S ×ˢ A) F (fun a => μ a.1 * (A.card : ℝ)⁻¹) z =
      ∑ e ∈ A, push S (fun s => F (s,e)) μ z * (A.card : ℝ)⁻¹ := by
  classical
  unfold push
  simp_rw [Finset.sum_filter,Finset.sum_product]
  rw [Finset.sum_comm]
  apply Finset.sum_congr rfl
  intro e he
  rw [Finset.sum_mul]
  apply Finset.sum_congr rfl
  intro s hs
  by_cases h : F (s,e)=z <;> simp [h]

/-- On the original product sampling space (past, fresh uniform edge),
conditioning on the old observed context and the fresh output gives
exactly the uniform mixture of genuine translations over the output fiber.
No relation between the two posterior distributions is a hypothesis.
This is the actual-law bridge for the finite KL entropy increment. -/
theorem actual_uniform_current_posterior {Ω E R Y G : Type*}
    [DecidableEq R] [DecidableEq Y] [DecidableEq G]
    (S : Finset Ω) (A : Finset E) (μ : Ω → ℝ)
    (r : Ω → R) (x : Ω → G) (out : E → Y) (T : E → G ≃ G)
    (fallback : G → ℝ) (a : R) (y : Y) (z : G)
    (hA : A.Nonempty) (hFiber : (currentFiber A out y).Nonempty)
    (hPast : 0 < push S r μ a) :
    let m := fun q : Ω × E => μ q.1*(A.card : ℝ)⁻¹
    observedRows (S ×ˢ A) m (fun q => (r q.1,out q.2))
      (fun q => (T q.2).symm (x q.1)) fallback (a,y) z =
    mixture (currentFiber A out y) (fun _ => ((currentFiber A out y).card : ℝ)⁻¹)
      (fun e b => observedRows S μ r x fallback a (T e b)) z := by
  classical
  dsimp only
  let B := currentFiber A out y
  let n : ℝ := A.card
  let k : ℝ := B.card
  let w := push S r μ a
  let J := fun e => push S (fun s => (r s,x s)) μ (a,T e z)
  have hn : 0<n := by
    change 0<(A.card : ℝ)
    exact_mod_cast hA.card_pos
  have hk : 0<k := by
    change 0<(B.card : ℝ)
    exact_mod_cast hFiber.card_pos
  have hw : 0<w := hPast
  have hden :
      push (S ×ˢ A) (fun q => (r q.1,out q.2)) (fun q => μ q.1*n⁻¹) (a,y) =
        k*(w*n⁻¹) := by
    rw [push_uniform_extension]
    have hp (e : E) : push S (fun s => (r s,out e)) μ (a,y) =
        if out e=y then w else 0 := by
      unfold w
      by_cases h : out e=y <;> simp [push,Finset.sum_filter,h,Prod.mk.injEq]
    simp_rw [hp]
    change (∑ e ∈ A, (if out e=y then w else 0)*n⁻¹) = k*(w*n⁻¹)
    simp_rw [ite_mul,zero_mul,← Finset.sum_filter]
    simp [B,k,currentFiber]
  have hnum :
      push (S ×ˢ A) (fun q => ((r q.1,out q.2),(T q.2).symm (x q.1)))
        (fun q => μ q.1*n⁻¹) ((a,y),z) = (∑ e ∈ B, J e)*n⁻¹ := by
    rw [push_uniform_extension]
    have hp (e : E) :
        push S (fun s => ((r s,out e),(T e).symm (x s))) μ ((a,y),z) =
          if out e=y then J e else 0 := by
      unfold J
      have hT (s : Ω) : (T e).symm (x s)=z ↔ x s=T e z := by
        constructor
        · intro h
          simpa using congrArg (T e) h
        · intro h
          simp [h]
      by_cases h : out e=y <;> simp [push,Finset.sum_filter,h,Prod.mk.injEq,hT]
    simp_rw [hp]
    change (∑ e ∈ A, (if out e=y then J e else 0)*n⁻¹) = _
    simp_rw [ite_mul,zero_mul,← Finset.sum_filter]
    rw [← Finset.sum_mul]
    rfl
  unfold observedRows at *
  change (if push (S ×ˢ A) (fun q => (r q.1,out q.2)) (fun q => μ q.1*n⁻¹) (a,y)=0 then _
    else _) = _
  rw [hden, ite_eq_right (ne_of_gt (by positivity : 0<k*(w*n⁻¹))), hnum]
  unfold mixture
  change _ = ∑ e ∈ B, k⁻¹ * (if w=0 then fallback (T e z) else J e/w)
  simp_rw [ite_eq_right hw.ne', ← Finset.mul_sum, ← Finset.sum_div]
  field_simp [hn.ne',hw.ne',hk.ne']

end AffineCollision.Smoothing
#print axioms AffineCollision.Smoothing.actual_uniform_current_posterior

