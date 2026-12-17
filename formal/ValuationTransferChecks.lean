import Lean

namespace SumProduct

/-- Subtracting two outputs of a fixed affine map removes the translation
    and isolates the digit shift and unit multiplier. -/
theorem affine_shift_difference (d u c x y : Int) :
    (d * u * x + c) - (d * u * y + c) = d * (u * (x - y)) := by
  rw [Int.mul_sub, Int.mul_sub, ← Int.mul_assoc d u x, ← Int.mul_assoc d u y]
  omega

/-- Multiplication by a unit preserves and reflects congruence. A Bézout
    witness exhibits the inverse unit at the given modulus. -/
theorem unit_mul_congruence_iff (m u r s x y : Int)
    (hu : r * u + s * m = 1) :
    m ∣ u * (x - y) ↔ m ∣ x - y := by
  constructor
  · rintro ⟨k, hk⟩
    refine ⟨r * k + s * (x - y), ?_⟩
    calc
      x - y = (r * u + s * m) * (x - y) := by rw [hu, Int.one_mul]
      _ = r * (u * (x - y)) + m * (s * (x - y)) := by
        rw [Int.add_mul, Int.mul_assoc, Int.mul_comm s m, Int.mul_assoc]
      _ = m * (r * k + s * (x - y)) := by
        rw [hk, ← Int.mul_assoc r m k, Int.mul_comm r m, Int.mul_assoc m r k, ← Int.mul_add]
  · rintro ⟨k, hk⟩
    refine ⟨u * k, ?_⟩
    rw [hk, ← Int.mul_assoc, Int.mul_comm u m, Int.mul_assoc]

/-- At a zero product-valuation residual, one wrongly predicted factor
    forces the other to be wrongly predicted too. -/
theorem centered_error_iff (x y bx cy : Int) (h : x + y = bx + cy) :
    (x ≠ bx) ↔ (y ≠ cy) := by omega

#print axioms affine_shift_difference
#print axioms unit_mul_congruence_iff
#print axioms centered_error_iff

/-- Two distinct residues cannot collide after adding multiples of the modulus. -/
theorem selector_residue (m a b x y : Int) (h : a + m * x = b + m * y) :
    a % m = b % m := by
  have hc : (a + m * x) % m = (b + m * y) % m := congrArg (fun z : Int => z % m) h
  have hmod (v w : Int) : (v + m * w) % m = v % m := by
    rw [Int.add_emod, Int.mul_emod, Int.emod_self, Int.zero_mul,
        Int.zero_emod, Int.add_zero, Int.emod_emod]
  rwa [hmod a x, hmod b y] at hc

/-- Bounded representatives of the selector modulus give pair injectivity. -/
theorem selector_pair (m a b x y : Int) (hm : 0 < m)
    (ha : 0 ≤ a) (ha' : a < m) (hb : 0 ≤ b) (hb' : b < m)
    (h : a + m * x = b + m * y) : a = b ∧ x = y := by
  have hab := selector_residue m a b x y h
  rw [Int.emod_eq_of_lt ha ha', Int.emod_eq_of_lt hb hb'] at hab
  refine ⟨hab, Int.eq_of_mul_eq_mul_left (by omega : m ≠ 0) ?_⟩
  omega

#print axioms selector_residue
#print axioms selector_pair

end SumProduct
