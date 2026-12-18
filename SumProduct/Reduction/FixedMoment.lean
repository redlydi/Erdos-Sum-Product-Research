import Std

/-! Exact denominator-cleared checks for the fixed-moment reductions.
    All variables in these statements are natural numbers. The proof uses
    the rational delta = a / b, lambda = delta/16, gamma = delta^2/10^8,
    rho = 1/300000, and theta = 1/100000. These theorems certify the
    exponent margins, not the analytic or arithmetic estimates. -/
namespace AffineCollision.FixedMoment

/-- Ceiling for the auxiliary walk length k = ceil(4 / delta). -/
def rounds (a b : Nat) : Nat := (4*b + a - 1)/a

theorem rounds_mul (a b : Nat) (ha : 0 < a) (hab : a < b) :
    4*b ≤ rounds a b*a ∧ (rounds a b+1)*a ≤ 6*b := by
  let k := rounds a b
  have he : k = (4*b+a-1)/a := rfl
  have hi : 4*b+a-1 < (k+1)*a := by
    apply (Nat.div_lt_iff_lt_mul ha).mp
    rw [← he]
    omega
  have hj : k*a ≤ 4*b+a-1 := by
    rw [he]
    exact Nat.div_mul_le_self _ _
  have mul : (k+1)*a = k*a+a := by simp [Nat.add_mul]
  change 4*b ≤ k*a ∧ (k+1)*a ≤ 6*b
  omega

/-- Denominator 16b makes the saving 7k*lambda - 1 at least 3/4. -/
theorem walk_decay (a b : Nat) (ha : 0 < a) (hab : a < b) :
    28*b ≤ 7*(rounds a b*a) := by
  have h := (rounds_mul a b ha hab).1
  omega

/-- A sufficient explicit lower bound on m. After division by the
    positive common denominator, the conclusion is the strict inequality
      12(k+1) gamma + (k+1) J / m < 6 lambda rho. -/
theorem fixed_m_margin (a b J m : Nat) (ha : 0 < a) (hab : a < b)
    (hm0 : 0 < m) (hm : 4000000*b*(rounds a b+1)*J ≤ m) :
    12*(rounds a b+1)*a*a*m + 100000000*(rounds a b+1)*J*b*b
      < 125*(a*b*m) := by
  let k := rounds a b
  have hka : (k+1)*a ≤ 6*b := (rounds_mul a b ha hab).2
  have h₁ : 12*(k+1)*a*a*m ≤ 72*(a*b*m) := by
    calc
      12*(k+1)*a*a*m = ((k+1)*a)*(12*a*m) := by
        simp [Nat.mul_assoc, Nat.mul_left_comm, Nat.mul_comm]
      _ ≤ (6*b)*(12*a*m) := Nat.mul_le_mul_right _ hka
      _ = 72*(a*b*m) := by
        rw [show (72 : Nat) = 6*12 by decide]
        simp [Nat.mul_assoc, Nat.mul_left_comm, Nat.mul_comm]
  have h₂ : 100000000*(k+1)*J*b*b ≤ 25*(a*b*m) := by
    calc
      100000000*(k+1)*J*b*b = (4000000*b*(k+1)*J)*(25*b) := by
        rw [show (100000000 : Nat) = 4000000 * 25 by decide]
        simp [Nat.mul_assoc, Nat.mul_left_comm, Nat.mul_comm]
      _ ≤ m*(25*b) := Nat.mul_le_mul_right _ hm
      _ = 1*(25*b*m) := by simp [Nat.mul_left_comm, Nat.mul_comm]
      _ ≤ a*(25*b*m) := Nat.mul_le_mul_right _ ha
      _ = 25*(a*b*m) := by simp [Nat.mul_assoc, Nat.mul_left_comm, Nat.mul_comm]
  have hp : 0 < a*b*m := Nat.mul_pos (Nat.mul_pos ha (Nat.lt_trans ha hab)) hm0
  change 12*(k+1)*a*a*m + 100000000*(k+1)*J*b*b < 125*(a*b*m)
  omega

/-- For q = B+2, (2-rho)q-B > 4q*theta+1, denominator 300000. -/
theorem shift_entropy_margin (B : Nat) :
    12 * (B+2) + 300000 * (B+1) < 599999 * (B+2) := by omega

/-- (1/20-3rho-2theta)t > J+2, denominator 100000. -/
theorem congruence_margin (J t : Nat) (ht : 100*(J+1) < t) :
    100000*(J+2) < 4997*t := by omega

/-- J-.40D < -4rho for the final spectral union bound. -/
theorem haar_union_margin (J D : Nat) (hD : 10*(J+1) < D) :
    300000*J+4 < 120000*D := by omega

#print axioms rounds_mul
#print axioms walk_decay
#print axioms fixed_m_margin
#print axioms shift_entropy_margin
#print axioms congruence_margin
#print axioms haar_union_margin
end AffineCollision.FixedMoment
