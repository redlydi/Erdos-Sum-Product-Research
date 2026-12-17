import Mathlib.Tactic

namespace CollisionRepair
/-- A single nonmodal deviation in a balanced integer coordinate is forced.
The other (already queried or modal) coordinates are represented by forecast. -/
theorem signed_singleton {ι : Type*} [Fintype ι] [DecidableEq ι]
    (sgn actual forecast : ι → ℤ) (i : ι)
    (hs : sgn i = 1 ∨ sgn i = -1)
    (he : ∀ j, j ≠ i → actual j = forecast j)
    (hb : ∑ j, sgn j * actual j = 0) :
    actual i = forecast i - sgn i * (∑ j, sgn j * forecast j) := by
  classical
  have hd : (∑ j, sgn j * (actual j - forecast j)) =
      -(∑ j, sgn j * forecast j) := by
    simp [mul_sub, Finset.sum_sub_distrib, hb]
  have hsingle : (∑ j, sgn j * (actual j - forecast j)) =
      sgn i * (actual i - forecast i) := by
    apply Finset.sum_eq_single i
    · intro j _ hj
      rw [he j hj, sub_self, mul_zero]
    · simp
  rw [hsingle] at hd
  rcases hs with hs | hs
  · rw [hs, one_mul] at hd
    rw [hs, one_mul]
    linarith
  · rw [hs] at hd ⊢
    linarith

/-- In particular, a forecast whose signed total is zero cannot hide a
single nonmodal departure. -/
theorem balanced_forecast_unique {ι : Type*} [Fintype ι] [DecidableEq ι]
    (sgn actual forecast : ι → ℤ) (i : ι)
    (hs : sgn i = 1 ∨ sgn i = -1)
    (he : ∀ j, j ≠ i → actual j = forecast j)
    (hb : ∑ j, sgn j * actual j = 0)
    (hf : ∑ j, sgn j * forecast j = 0) : actual = forecast := by
  funext j
  by_cases hj : j = i
  · subst j
    rw [signed_singleton sgn actual forecast i hs he hb, hf, mul_zero, sub_zero]
  · exact he j hj

/-- Product exponents are added with a known carry. If their parity agrees
with the heavy pair and both cannot depart, both bits are determined. -/
theorem parity_heavy_unique (x y hx hy : Bool)
    (h : Bool.xor x y = Bool.xor hx hy)
    (hn : ¬ (x ≠ hx ∧ y ≠ hy)) : x = hx ∧ y = hy := by
  cases x <;> cases y <;> cases hx <;> cases hy <;> simp_all +decide

/-- Given parity, one operand's bit determines the other. -/
theorem parity_one_determines (x y x' : Bool)
    (h : Bool.xor x y = Bool.xor x' y) : x = x' := by
  cases x <;> cases y <;> cases x' <;> simp_all +decide

#print axioms signed_singleton
#print axioms balanced_forecast_unique
#print axioms parity_heavy_unique
#print axioms parity_one_determines
end CollisionRepair
