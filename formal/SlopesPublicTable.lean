import Std
/-! Exact numerator and low-cell-mass bound for the public-table experiment.
    A cell freezes the complement and hidden row names. Its equally likely
    point-fill labels are recorded as a list; the acceptance test can read the
    entire set of public-table fills. -/
namespace Dot3PublicTable

private theorem sum_const {α : Type} (l : List α) (c : Nat) :
    (l.map (fun _ => c)).sum = l.length * c := by
  induction l with
  | nil => simp
  | cons a l ih =>
    simp [ih, Nat.succ_mul, Nat.add_comm]

/-- Every table independently runs through the actual accepted fills of the same
    cell. Iterating over K new tables multiplies the unnormalized mass of any
    independent transcript weight by the K-th power of the cell size. -/
def tables {α : Type} (F : List α) (K : Nat) (w : List α → Nat) (H : List α) : Nat :=
  match K with
  | 0 => w H
  | k+1 => (F.map (fun x => tables F k w (x :: H))).sum

theorem independent_tables {α : Type} (F : List α) (K c : Nat) (H : List α) :
    tables F K (fun _ => c) H = F.length ^ K * c := by
  induction K generalizing H with
  | zero => simp [tables]
  | succ k ih =>
    simp [tables, ih, sum_const, Nat.pow_succ, Nat.mul_left_comm, Nat.mul_comm]

private theorem sum_nat_le {α : Type} (xs : List α) (a b : α → Nat)
    (h : ∀ x ∈ xs, a x ≤ b x) : (xs.map a).sum ≤ (xs.map b).sum := by
  induction xs with
  | nil => simp
  | cons x xs ih =>
    simp only [List.map_cons, List.sum_cons]
    exact Nat.add_le_add (h x (by simp)) (ih fun y hy => h y (by simp [hy]))

/-- After weighting cells by their number of true fills, low-occupancy cells
    have mass at most their absolute cell occupancy cutoff, times the original
    number of cells. To use rational masses, first clear their denominators. -/
theorem size_biased_low_mass {α : Type} (C : List α) (b n : α → Nat) (s : Nat) :
    (C.map (fun z => if n z ≤ s then b z * n z else 0)).sum ≤
      (C.map b).sum * s := by
  have he : (C.map (fun z => b z * s)).sum = (C.map b).sum * s := by
    induction C with
    | nil => simp
    | cons z zs ih =>
      simp only [List.map_cons, List.sum_cons, Nat.add_mul]
      rw [ih]
  rw [← he]
  apply sum_nat_le
  intro z hz
  split
  next h => exact Nat.mul_le_mul_left _ h
  next _ => exact Nat.zero_le _

/-- Statewise numerator recovery after a floor on the true completion counts.
    c carries an arbitrary transcript-specific success contribution, which may
    depend on the cell and all samples. It need not factor across tables. -/
theorem paid_transfer {α : Type} (C : List α) (r c : α → Nat) (s K : Nat)
    (floor : ∀ z ∈ C, c z ≠ 0 → s ≤ r z) :
    s ^ K * (C.map c).sum ≤ (C.map (fun z => r z ^ K * c z)).sum := by
  have he : (C.map (fun z => s ^ K * c z)).sum = s ^ K * (C.map c).sum := by
    induction C with
    | nil => simp
    | cons z zs ih =>
      simp only [List.map_cons, List.sum_cons, Nat.mul_add]
      rw [ih (fun y hy => floor y (by simp [hy]))]
  rw [← he]
  apply sum_nat_le
  intro z hz
  by_cases h : c z = 0
  · simp [h]
  · exact Nat.mul_le_mul_right _ (Nat.pow_le_pow_left (floor z hz h) _)

#print axioms independent_tables
#print axioms size_biased_low_mass
#print axioms paid_transfer
end Dot3PublicTable
