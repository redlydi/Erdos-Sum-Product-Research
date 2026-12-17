import Mathlib.Algebra.Polynomial.Eval.Subring
import Mathlib.Algebra.BigOperators.Group.Finset.Basic
import Mathlib.Tactic.Ring

namespace RoundEighteenPrimeCover
open scoped BigOperators

/-- In a multiplicative collision, membership in a fixed local unit subgroup
cannot fail at only one slot. Absorb the negative slots by inversion. -/
theorem multiplicative_no_singleton {ι G : Type*} [CommGroup G]
    (H : Subgroup G) (s : Finset ι) (f : ι → G) {i : ι} (hi : i ∈ s)
    (ht : (∏ j ∈ s, f j) ∈ H)
    (hf : ∀ j ∈ s, j ≠ i → f j ∈ H) : f i ∈ H := by
  classical
  have he : (∏ j ∈ s.erase i, f j) ∈ H :=
    H.toSubmonoid.prod_mem fun j hj => hf j (Finset.mem_erase.mp hj).2 (Finset.mem_erase.mp hj).1
  have h := H.div_mem ht he
  rw [← s.mul_prod_erase f hi] at h
  simpa using h

/-- For sums, take the additive subgroup of integral elements at a place.
An isolated nonintegral slot is impossible, with no bound on the others. -/
theorem additive_no_singleton {ι G : Type*} [AddCommGroup G]
    (H : AddSubgroup G) (s : Finset ι) (f : ι → G) {i : ι} (hi : i ∈ s)
    (ht : (∑ j ∈ s, f j) ∈ H)
    (hf : ∀ j ∈ s, j ≠ i → f j ∈ H) : f i ∈ H := by
  classical
  have he : (∑ j ∈ s.erase i, f j) ∈ H :=
    H.toAddSubmonoid.sum_mem fun j hj => hf j (Finset.mem_erase.mp hj).2 (Finset.mem_erase.mp hj).1
  have h := H.sub_mem ht he
  rw [← s.add_sum_erase f hi] at h
  simpa using h

/-- At a good residue place, any integral point of A(z)=s B(z) avoids a finite
pole p after reduction. Thus outside the bad primes a positive valuation of
z-p is impossible. The coefficient ring may be the valuation ring itself. -/
theorem integral_fiber_avoids_pole {R k : Type*} [CommRing R] [Field k]
    (r : R →+* k) (A B : Polynomial R) (z p s : R)
    (hf : A.eval z = s * B.eval z) (hp : r (B.eval p) = 0)
    (hg : r (A.eval p) ≠ 0) : r z ≠ r p := by
  intro he
  have ev (C : Polynomial R) : r (C.eval z) = r (C.eval p) := by
    rw [← Polynomial.eval₂_hom r z, ← Polynomial.eval₂_hom r p, he]
  apply hg
  rw [← ev A, hf, map_mul, ev B, hp, mul_zero]

/-- A fixed list of Galois names forces all torsion-free components to be
fixed by the intersection of their kernels. The elementary power step is
independent of how many other fields are present. -/
theorem power_fixes_torsion_class {K : Type*} [Field K]
    (g : K ≃+* K) (z : Kˣ) (W : ℕ)
    (hz : (g (z : K) / z) ^ W = 1) : g ((z : K)^W) = (z : K)^W := by
  rw [map_pow]
  rw [div_pow] at hz
  exact (div_eq_one_iff_eq (pow_ne_zero _ z.ne_zero)).mp hz

#print axioms multiplicative_no_singleton
#print axioms additive_no_singleton
#print axioms integral_fiber_avoids_pole
#print axioms power_fixes_torsion_class
end RoundEighteenPrimeCover
