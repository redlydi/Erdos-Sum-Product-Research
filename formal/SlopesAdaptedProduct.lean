import Std
/-! Multiplicative accounting for causal tests on fresh independent row slots.
    The local sum cap is required after every revealed history, not merely on
    average over one history distribution. All weights have been cleared to
    natural numerators; dividing by the common denominators gives the finite
    probabilistic version. -/
namespace Dot3Causal
def pathWeight {α : Type} (rows : List α) (w : List α → α → Nat) :
    Nat → List α → Nat
  | 0, _ => 1
  | n+1, hist =>
      (rows.map (fun r => w hist r * pathWeight rows w n (r :: hist))).sum

private theorem list_cap {α : Type} (xs : List α) (f g : α → Nat) (b : Nat)
    (h : ∀ x ∈ xs, f x ≤ g x * b) :
    (xs.map f).sum ≤ (xs.map g).sum * b := by
  induction xs with
  | nil => simp
  | cons x xs ih =>
    simp only [List.map_cons, List.sum_cons, Nat.add_mul]
    exact Nat.add_le_add (h x (by simp)) (ih (fun y hy => h y (by simp [hy])))

/-- For every actual prefix, if fresh conditional row factors have local sum at
    most B, then the whole k-slot product has unnormalized sum at most B^k. -/
theorem adapted_product_cap {α : Type} (rows : List α) (w : List α → α → Nat)
    (B : Nat) (bound : ∀ hist, (rows.map (w hist)).sum ≤ B)
    (k : Nat) (hist : List α) :
    pathWeight rows w k hist ≤ B ^ k := by
  induction k generalizing hist with
  | zero => simp [pathWeight]
  | succ k ih =>
    calc pathWeight rows w (k+1) hist
         ≤ (rows.map (w hist)).sum * B ^ k :=
           list_cap rows _ _ _ (fun x _ => Nat.mul_le_mul_left _ (ih _))
       _ ≤ B * B ^ k := Nat.mul_le_mul_right _ (bound _)
       _ = B ^ (k+1) := by rw [Nat.pow_succ, Nat.mul_comm]

#print axioms adapted_product_cap
end Dot3Causal
