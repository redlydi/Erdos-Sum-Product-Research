import Lean

namespace SumProduct

/-- At a mixed prefix, remove the known common divisor of multiplier and
modulus. A Bézout inverse then proves exact correspondence of prefixes. -/
theorem mixed_scaled_unit_prefix (d m u a b x y : Int) (hd : d ≠ 0)
    (hu : a * u + b * m = 1) :
    (d * u * x) % (d * m) = (d * u * y) % (d * m) ↔ x % m = y % m := by
  rw [Int.emod_eq_emod_iff_emod_sub_eq_zero,
      Int.emod_eq_emod_iff_emod_sub_eq_zero, ← Int.dvd_iff_emod_eq_zero,
      ← Int.dvd_iff_emod_eq_zero]
  have hxy : d * u * x - d * u * y = d * (u * (x - y)) := by
    rw [Int.mul_sub, Int.mul_sub, Int.mul_assoc d u x, Int.mul_assoc d u y]
  rw [hxy, Int.mul_dvd_mul_iff_left hd]
  constructor
  · rintro ⟨k, hk⟩
    refine ⟨a * k + b * (x - y), ?_⟩
    calc
      x - y = (a * u + b * m) * (x - y) := by rw [hu, Int.one_mul]
      _ = a * (u * (x - y)) + m * (b * (x - y)) := by
        rw [Int.add_mul, Int.mul_assoc, Int.mul_comm b m, Int.mul_assoc]
      _ = m * (a * k + b * (x - y)) := by
        rw [hk, ← Int.mul_assoc a m k, Int.mul_comm a m, Int.mul_assoc m a k,
            ← Int.mul_add]
  · rintro ⟨k, hk⟩
    exact ⟨u*k, by rw [hk, ← Int.mul_assoc, Int.mul_comm u m, Int.mul_assoc]⟩

#print axioms mixed_scaled_unit_prefix

end SumProduct
