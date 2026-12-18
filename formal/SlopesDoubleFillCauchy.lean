import Std
/-! An integer, finite weighted second-moment inequality for the double-fill
    experiment: taking b_z to be a common denominator times the admissible
    conditional success probability e_z, and a_z the fiber occupancy, gives
    (sum a_z e_z)^2 <= (sum e_z)(sum a_z^2 e_z). No independence of e_z
    and a_z is imposed. All sums below include multiplicities. -/
namespace Dot3DoubleFill

private theorem pair_square (u v : Nat) :
    u * v + v * u ≤ u * u + v * v := by
  rcases Nat.le_total u v with h | h
  · obtain ⟨d, rfl⟩ := Nat.exists_eq_add_of_le h
    simp only [Nat.mul_add, Nat.add_mul]
    omega
  · obtain ⟨d, rfl⟩ := Nat.exists_eq_add_of_le h
    simp only [Nat.mul_add, Nat.add_mul]
    omega

def S {α : Type} (xs : List α) (f : α → Nat) := (xs.map f).sum
private theorem cross {α : Type} (xs : List α) (a b : α → Nat) (u : Nat) :
    u * S xs (fun x => a x * b x) + u * S xs (fun x => a x * b x)
      ≤ (u * u) * S xs b + S xs (fun x => a x * a x * b x) := by
  induction xs with
  | nil => simp [S]
  | cons x xs ih =>
    have hp := Nat.mul_le_mul_right (b x) (pair_square u (a x))
    simp only [S, List.map_cons, List.sum_cons, Nat.mul_add, Nat.add_mul,
      Nat.mul_assoc, Nat.mul_left_comm, Nat.mul_comm] at *
    omega

/-- Finite weighted Cauchy, with no division and no positive-mass assumption. -/
theorem weighted_sibling_cauchy {α : Type} (xs : List α) (a b : α → Nat) :
    S xs (fun x => a x * b x) * S xs (fun x => a x * b x)
      ≤ S xs b * S xs (fun x => a x * a x * b x) := by
  induction xs with
  | nil => simp [S]
  | cons x xs ih =>
    have hp := Nat.mul_le_mul_right (b x) (cross xs a b (a x))
    simp only [S, List.map_cons, List.sum_cons, Nat.mul_add, Nat.add_mul,
      Nat.mul_assoc, Nat.mul_left_comm, Nat.mul_comm] at *
    omega

#print axioms weighted_sibling_cauchy
end Dot3DoubleFill
