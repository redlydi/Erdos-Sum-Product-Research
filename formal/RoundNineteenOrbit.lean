/-
Round XIX local algebra checks, Lean 4.19 / mathlib.
The covering-space, coloring, root specialization and asymptotic arguments
are conventional proofs; only the four displayed implications are formalized.
-/
import Mathlib.Algebra.BigOperators.Ring.Finset
import Mathlib.Data.Nat.Prime.Basic
import Mathlib.Tactic.Ring
import Mathlib.Tactic.FieldSimp

open scoped BigOperators
namespace RoundNineteenOrbit

/-- Bézout's integer witness for gcd(e_j)=1 forbids a proper balanced subset. -/
theorem balanced_implies_divisible {J : Type*} (T : Finset J)
    (e m c : J → ℤ) (k r : ℤ)
    (hbez : ∑ j ∈ T, c j * e j = 1)
    (hbal : ∀ j ∈ T, k * m j = r * e j) : k ∣ r := by
  refine ⟨∑ j ∈ T, c j * m j, ?_⟩
  calc
    r = r * ∑ j ∈ T, c j * e j := by rw [hbez, mul_one]
    _ = ∑ j ∈ T, r * (c j * e j) := by rw [Finset.mul_sum]
    _ = ∑ j ∈ T, k * (c j * m j) := by
      apply Finset.sum_congr rfl
      intro j hj
      calc
        r * (c j * e j) = c j * (r * e j) := by ring
        _ = c j * (k * m j) := by rw [hbal j hj]
        _ = k * (c j * m j) := by ring
    _ = k * ∑ j ∈ T, c j * m j := (Finset.mul_sum ..).symm

/-- The non-transitive orbit of a name kernel is singleton in prime degree. -/
theorem proper_prime_orbit {r l : ℕ} (hp : l.Prime) (hd : r ∣ l)
    (hne : r ≠ l) : r = 1 := ((Nat.dvd_prime hp).1 hd).resolve_right hne

/-- Trace parameters for reciprocal quadratic units yield the two-index quartic. -/
theorem quartic_grid {K : Type*} [Field K] (a b : K) (ha : a ≠ 0) (hb : b ≠ 0) :
    let s := a + 1 / a
    let t := b + 1 / b
    let z := a*b
    z^4 - s*t*z^3 + (s^2+t^2-2)*z^2 - s*t*z + 1 = 0 := by
  dsimp
  field_simp
  ring

/-- Every monochromatic rectangle creates a balanced multiplicative relation. -/
theorem rectangle_identity {K : Type*} [CommMonoid K] (a b c d : K) :
    (a*c)*(b*d) = (a*d)*(b*c) := by ac_rfl

#print axioms balanced_implies_divisible
#print axioms proper_prime_orbit
#print axioms quartic_grid
#print axioms rectangle_identity
end RoundNineteenOrbit
