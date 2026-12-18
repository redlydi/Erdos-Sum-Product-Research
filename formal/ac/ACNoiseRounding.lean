import Mathlib.Algebra.BigOperators.Ring.Finset
import Mathlib.Algebra.Order.Floor.Ring
import Mathlib.Data.Real.Basic
import Mathlib.Tactic

/-! Rounding a finite common noise law without losing its total population.
Rounding down and placing the remainder at one existing atom is enough. -/

namespace Dot3AC.NoiseRounding
open scoped BigOperators

theorem finite_rounding {X : Type*} [Fintype X] [DecidableEq X] (x₀ : X)
    (w : X → ℝ) (hw : ∀ x, 0 ≤ w x) (ht : ∑ x, w x = 1)
    (H : ℕ) (hH : 0 < H) :
    ∃ c : X → ℕ, (∑ x, c x = H) ∧
      (∑ x, |w x - (c x : ℝ) / H|) ≤ 2 * (Fintype.card X : ℝ) / H := by
  let base : X → ℕ := fun x => ⌊(H : ℝ) * w x⌋₊
  let B : ℕ := ∑ x, base x
  have H0 : 0 < (H : ℝ) := by exact_mod_cast hH
  have hb (x : X) : (base x : ℝ) ≤ H*w x :=
    Nat.floor_le (mul_nonneg H0.le (hw x))
  have hb1 (x : X) : H*w x < (base x : ℝ)+1 := Nat.lt_floor_add_one _
  have hB : B ≤ H := by
    have hr : (B : ℝ) ≤ H := by
      calc
        (B : ℝ) = ∑ x, (base x : ℝ) := by simp [B]
        _ ≤ ∑ x, H*w x := Finset.sum_le_sum fun x _ => hb x
        _ = _ := by rw [← Finset.mul_sum, ht, mul_one]
    exact_mod_cast hr
  let rem : ℕ := H-B
  let c : X → ℕ := fun x => base x + if x=x₀ then rem else 0
  have hc : ∑ x, c x = H := by
    simp [c, Finset.sum_add_distrib, show (∑ x, base x)=B from rfl, rem, Nat.add_sub_of_le hB]
  have hrem : (rem : ℝ) = H - B := Nat.cast_sub hB
  have hbase (x : X) : 0 ≤ w x - (base x : ℝ)/H := by
    have h := (div_le_iff₀ H0).mpr (by simpa [mul_comm] using hb x)
    exact sub_nonneg.mpr h
  have herr (x : X) : w x - (base x : ℝ)/H ≤ 1 / H := by
    apply (le_div_iff₀ H0).mpr
    have h : (w x - (base x : ℝ)/H)*H = w x*H - base x := by
      rw [sub_mul, div_mul_cancel₀ _ H0.ne']
    rw [h]
    linarith [hb1 x]
  have hsum : ∑ x, (w x - (base x : ℝ)/H) = rem / (H : ℝ) := by
    rw [Finset.sum_sub_distrib, ht, ← Finset.sum_div, hrem, sub_div]
    simp [B, H0.ne']
  have hrem_le : (rem : ℝ)/(H : ℝ) ≤ (Fintype.card X : ℝ)/H := by
    rw [← hsum]
    calc
      _ ≤ ∑ _ : X, (1 : ℝ)/H := Finset.sum_le_sum fun x _ => herr x
      _ = _ := by simp [div_eq_mul_inv]
  refine ⟨c, hc, ?_⟩
  have hpoint (x : X) : |w x - (c x : ℝ)/H| ≤
      (w x - (base x : ℝ)/H) + (if x=x₀ then (rem : ℝ)/H else 0) := by
    have HN : 0 ≤ (rem : ℝ)/H := div_nonneg (Nat.cast_nonneg _) H0.le
    have he : w x - (c x : ℝ)/H =
        (w x - (base x : ℝ)/H) - (if x=x₀ then (rem : ℝ)/H else 0) := by
      by_cases hx : x=x₀ <;> simp [c, hx, add_div, sub_sub]
    rw [he]
    calc
      _ ≤ |w x - (base x : ℝ)/H| + |if x=x₀ then (rem : ℝ)/H else 0| :=
        abs_sub _ _
      _ = _ := by
        rw [abs_of_nonneg (hbase x)]
        by_cases hx : x=x₀ <;> simp [hx, abs_of_nonneg HN]
  calc
    _ ≤ ∑ x, ((w x - (base x : ℝ)/H) + (if x=x₀ then (rem : ℝ)/H else 0)) :=
      Finset.sum_le_sum fun x _ => hpoint x
    _ = 2*((rem : ℝ)/H) := by rw [Finset.sum_add_distrib, hsum]; simp; ring
    _ ≤ _ := by simpa [mul_div_assoc] using mul_le_mul_of_nonneg_left hrem_le (by norm_num : (0 : ℝ) ≤ 2)

theorem min_stability (a b c d : ℝ) : min a b ≤ min c d + |a-c| + |b-d| := by
  rcases le_total c d with h | h
  · rw [min_eq_left h]
    linarith [min_le_left a b, le_abs_self (a-c), abs_nonneg (b-d)]
  · rw [min_eq_right h]
    linarith [min_le_right a b, le_abs_self (b-d), abs_nonneg (a-c)]

theorem finite_overlap_stability {X : Type*} (S : Finset X) (p q p' q' : X → ℝ) :
    ∑ x ∈ S, min (p x) (q x) ≤ (∑ x ∈ S, min (p' x) (q' x)) +
      (∑ x ∈ S, |p x - p' x|) + ∑ x ∈ S, |q x - q' x| := by
  simpa only [Finset.sum_add_distrib] using
    Finset.sum_le_sum (s := S) (fun x _ => min_stability (p x) (q x) (p' x) (q' x))

#print axioms finite_rounding
#print axioms finite_overlap_stability

end Dot3AC.NoiseRounding
