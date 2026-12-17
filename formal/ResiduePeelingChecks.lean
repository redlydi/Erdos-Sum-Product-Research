import Lean

namespace SumProduct

/-- Shifted products with inputs in prescribed multiple classes force a
    congruence for the first coordinates. -/
theorem shifted_product_divisibility (m t x u a b : Int)
    (h : (x + t) * (m * a + t) = (u + t) * (m * b + t)) :
    m ∣ t * (x - u) := by
  have hexp (v w : Int) :
      (v + t) * (m * w + t) = m * ((v + t) * w) + (t * v + t * t) := by
    rw [Int.mul_add, ← Int.mul_assoc, Int.mul_comm (v + t) m, Int.mul_assoc]
    simp only [Int.add_mul]
    rw [Int.mul_comm v t]
  rw [hexp x a, hexp u b] at h
  refine ⟨(u + t) * b - (x + t) * a, ?_⟩
  rw [Int.mul_sub, Int.mul_sub]
  omega

/-- The two-factor cross term has two powers of the modulus parameter. -/
theorem peel_two_factor_identity (q a b : Int) :
    (1 + q * a) * (1 + q * b) =
      1 + q * (a + b) + q * q * (a * b) := by
  simp only [Int.mul_add, Int.add_mul, Int.one_mul, Int.mul_one]
  rw [show q * a * (q * b) = q * q * (a * b) by ac_rfl]
  ac_rfl

/-- Recover two binary digits from a modular singleton signature.
    The hypotheses state that the three differences t,t+1,t-1 are nonzero. -/
theorem peel_binary_signature (p t : Int) (hp : 1 < p)
    (ht : t % p ≠ 0) (htp : (t + 1) % p ≠ 0)
    (htm : (t - 1) % p ≠ 0)
    (a b a' b' : Bool)
    (h : ((if a then 1 else 0) + t * (if b then 1 else 0)) % p =
         ((if a' then 1 else 0) + t * (if b' then 1 else 0)) % p) :
    a = a' ∧ b = b' := by
  have hone : (1 : Int) % p = 1 := Int.emod_eq_of_lt (by decide) hp
  have sub0 (x y : Int) (hxy : x % p = y % p) : (x-y) % p = 0 := by
    rw [Int.sub_emod, hxy, Int.sub_self, Int.zero_emod]
  have hnext : (t+1) % p ≠ t % p := by
    intro he
    have hh := sub0 (t+1) t he
    rw [show t+1-t = 1 by omega, hone] at hh
    omega
  have ht1 : t % p ≠ 1 := by
    intro he
    apply htm
    exact sub0 t 1 (he.trans hone.symm)
  have htpp : (t+1) % p ≠ 1 := by
    intro he
    apply ht
    have hh := sub0 (t+1) 1 (he.trans hone.symm)
    rwa [show t+1-1 = t by omega] at hh
  cases a <;> cases b <;> cases a' <;> cases b' <;>
    simp only [Bool.false_eq_true, Bool.true_eq_false, if_false, if_true,
      Int.mul_zero, Int.mul_one, Int.zero_add, Int.add_zero, Int.add_comm 1 t,
      Int.zero_emod, hone] at h ⊢ <;> (first | exact ⟨True.intro, True.intro⟩ | omega)

#print axioms shifted_product_divisibility
#print axioms peel_two_factor_identity
#print axioms peel_binary_signature

end SumProduct
