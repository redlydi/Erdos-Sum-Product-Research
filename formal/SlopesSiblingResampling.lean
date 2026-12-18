import Std
/-! Global posterior bound for adaptive sibling sampling on finite retained fibers.
    The list C contains all prior complement cells with equal prior weight, including empty cells.
    Given a cell with n actual completions, it is selected with weight n, then all siblings
    inside it are drawn independently with replacement. This is not a uniform draw of cells.
    All arithmetic is exact on natural numbers with a common denominator. -/
namespace Dot3

private theorem sumMap_le {α : Type} (xs : List α) (f : α → Nat) (b : Nat)
    (h : ∀ x ∈ xs, f x ≤ b) : (xs.map f).sum ≤ xs.length * b := by
  induction xs with
  | nil => simp
  | cons x xs ih =>
    simp only [List.map_cons, List.sum_cons, List.length_cons, Nat.succ_mul]
    rw [Nat.add_comm (xs.length * b)]
    exact Nat.add_le_add (h x (by simp)) (ih (fun y hy => h y (by simp [hy])))

/-- Count accepted histories: after q preliminary fills the acceptance counter may depend
    arbitrarily on the whole history (stored newest first). -/
def accepted {α : Type} (F : List α) (test : List α → Nat) :
    Nat → List α → Nat
  | 0, hist => test hist
  | q+1, hist => (F.map (fun x => accepted F test q (x :: hist))).sum

theorem adaptive_per_cell {α : Type} (F : List α) (test : List α → Nat)
    (b : Nat) (h : ∀ hist, test hist ≤ b) (q : Nat) (hist : List α) :
    accepted F test q hist ≤ F.length ^ q * b := by
  induction q generalizing hist with
  | zero => simpa [accepted] using h hist
  | succ q ih =>
    have e := sumMap_le F (fun x => accepted F test q (x :: hist))
      (F.length ^ q * b) (fun x _ => ih (x :: hist))
    simpa [accepted, Nat.pow_succ, Nat.mul_assoc, Nat.mul_left_comm, Nat.mul_comm] using e

/-- All sample histories are replicated with integer weights w z to clear denominators.
    Occupied cells use w z * |F z|^q = D. Empty cells receive weight zero (a weak
    inequality below suffices). The bad numerator is at most |C| * D * b. -/
theorem adaptive_global_numerator {ι α : Type} (C : List ι) (F : ι → List α)
    (test : ι → List α → Nat) (q D b : Nat) (w : ι → Nat)
    (weight : ∀ z ∈ C, w z * (F z).length ^ q ≤ D)
    (cap : ∀ z ∈ C, ∀ hist, test z hist ≤ b) :
    (C.map (fun z => w z * accepted (F z) (test z) q [])).sum
      ≤ C.length * (D * b) := by
  apply sumMap_le
  intro z hz
  calc w z * accepted (F z) (test z) q []
       ≤ w z * ((F z).length ^ q * b) :=
           Nat.mul_le_mul_left _ (adaptive_per_cell _ _ _ (cap z hz) _ _)
     _ = (w z * (F z).length ^ q) * b := (Nat.mul_assoc _ _ _).symm
     _ ≤ D * b := Nat.mul_le_mul_right _ (weight z hz)

/-- The total numerator is D times the number of retained original words,
    not D times the number of occupied cells. The hypothesis only needs to hold
    on occupied cells. -/
theorem global_denominator {ι : Type} (C : List ι) (n w : ι → Nat) (q D : Nat)
    (h : ∀ z ∈ C, n z ≠ 0 → w z * n z ^ q = D) :
    (C.map (fun z => w z * n z ^ (q + 1))).sum = D * (C.map n).sum := by
  induction C with
  | nil => simp
  | cons z zs ih =>
    simp only [List.map_cons, List.sum_cons, Nat.mul_add]
    have htail := ih (fun y hy => h y (by simp [hy]))
    rw [htail, Nat.pow_succ, ← Nat.mul_assoc]
    by_cases hz : n z = 0
    · simp [hz]
    · rw [h z (by simp) hz]

#print axioms adaptive_per_cell
#print axioms adaptive_global_numerator
#print axioms global_denominator
end Dot3
