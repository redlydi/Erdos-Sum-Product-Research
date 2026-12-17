import Mathlib.Algebra.Order.BigOperators.Ring.Finset
import Mathlib.Data.Finset.Prod

open Finset
namespace SumProduct

/-- Squared norm of a nonnegative integer tensor on a finite cube. -/
def mass {α : Type*} (S : Finset α) (F : α → α → α → ℕ) : ℕ :=
  ∑ a ∈ S, ∑ b ∈ S, ∑ y ∈ S, F a b y ^ 2

/-- Sum over the edge labels of K₄.
The edges 13, 14, 23, 24, 12, 34 carry labels a,b,c,d,y,z respectively. -/
def network {α : Type*} (S : Finset α) (F G H K : α → α → α → ℕ) : ℕ :=
  ∑ a ∈ S, ∑ b ∈ S, ∑ c ∈ S, ∑ d ∈ S, ∑ y ∈ S, ∑ z ∈ S,
    (F a b y * G c d y) * (H a c z * K b d z)

private lemma contract {α : Type*} (S : Finset α) (F G : α → α → α → ℕ) :
    (∑ a ∈ S, ∑ b ∈ S, ∑ c ∈ S, ∑ d ∈ S,
      (∑ y ∈ S, F a b y * G c d y) ^ 2) ≤ mass S F * mass S G := by
  unfold mass
  rw [sum_mul]
  refine sum_le_sum fun a _ => ?_
  rw [sum_mul]
  refine sum_le_sum fun b _ => ?_
  rw [mul_sum]
  refine sum_le_sum fun c _ => ?_
  rw [mul_sum]
  exact sum_le_sum fun d _ => sum_mul_sq_le_sq_mul_sq S (F a b) (G c d)

/-- Graphical Cauchy–Schwarz for the edge-labelling count, including arbitrary
integer weights. Indicators suffice in the signed exponent application. -/
theorem network_sq_le {α : Type*} (S : Finset α) (F G H K : α → α → α → ℕ) :
    network S F G H K ^ 2 ≤ (mass S F * mass S G) * (mass S H * mass S K) := by
  have bound := sum_mul_sq_le_sq_mul_sq ((S ×ˢ S) ×ˢ (S ×ˢ S))
    (fun p => ∑ y ∈ S, F p.1.1 p.1.2 y * G p.2.1 p.2.2 y)
    (fun p => ∑ z ∈ S, H p.1.1 p.2.1 z * K p.1.2 p.2.2 z)
  simp only [sum_product] at bound
  unfold network
  simp_rw [← mul_sum, ← sum_mul]
  refine bound.trans (Nat.mul_le_mul (contract S F G) ?_)
  refine le_trans (le_of_eq ?_) (contract S H K)
  exact sum_congr rfl fun a _ => sum_comm

#print axioms network_sq_le
end SumProduct
