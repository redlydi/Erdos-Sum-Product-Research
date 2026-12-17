import Mathlib.Algebra.Order.BigOperators.Ring.Finset
import Mathlib.Tactic
/-! Unconditional finite incidence estimate in Qiu, last paragraph of the
proof of Lemma 3.1. For sets C_i inside X take w i x = 1_{C_i}(x).
The off-diagonal hypothesis is the small-intersection property of an
independent family. This does not construct the preliminary set X=F_t. -/
namespace QiuPacking
open Finset
theorem packing {α β : Type*} (I : Finset α) (X : Finset β)
    (w : α → β → ℝ) (T g : ℝ) (hT : 0<T) (hg : 32 ≤ g)
    (hX : (X.card : ℝ) ≤ T*g)
    (mass : ∀ i ∈ I, T/4 ≤ ∑ x ∈ X, w i x)
    (diag : ∀ i ∈ I, (∑ x ∈ X, w i x*w i x) ≤ T)
    (off : ∀ i ∈ I, ∀ j ∈ I, i ≠ j → (∑ x ∈ X, w i x*w j x) ≤ T/g^2) :
    (I.card : ℝ) ≤ 32*g := by
  classical
  let q : ℝ := I.card
  have hq : 0≤q := Nat.cast_nonneg _
  have gpos : 0<g := by linarith
  have hg2 : 0≤T/g^2 := by positivity
  have hmass : q*T/4 ≤ ∑ x ∈ X, ∑ i ∈ I, w i x := by
    rw [sum_comm]
    calc
      _ = ∑ _i ∈ I, T/4 := by simp [q]; ring
      _ ≤ _ := sum_le_sum mass
  have hrow (i) (hi : i∈I) :
      (∑ j ∈ I, ∑ x ∈ X, w i x*w j x) ≤ T + q*(T/g^2) := by
    calc
      _ ≤ ∑ j ∈ I, ((if j=i then T else 0) + T/g^2) := by
        apply sum_le_sum
        intro j hj
        by_cases hij : j=i
        · subst j; simpa only [if_true] using (diag i hi).trans (le_add_of_nonneg_right hg2)
        · simpa only [if_neg hij,zero_add] using off i hi j hj (Ne.symm hij)
      _ = _ := by simp [sum_add_distrib,hi,q]

  have hsec : (∑ x ∈ X, (∑ i ∈ I, w i x)^2) ≤ q*T+q^2*(T/g^2) := by
    calc
      _ = ∑ i ∈ I, ∑ j ∈ I, ∑ x ∈ X, w i x*w j x := by
        simp_rw [pow_two, sum_mul, mul_sum]
        rw [sum_comm]
        exact sum_congr rfl fun _ _ => sum_comm
      _ ≤ ∑ _i ∈ I, (T+q*(T/g^2)) := sum_le_sum hrow
      _ = _ := by simp [q]; ring
  have hcs : (∑ x ∈ X, ∑ i ∈ I, w i x)^2 ≤ (X.card:ℝ) * ∑ x ∈ X, (∑ i ∈ I, w i x)^2 := by
    simpa using sum_mul_sq_le_sq_mul_sq (R := ℝ) X (fun _ => 1) (fun x => ∑ i ∈ I, w i x)
  have hh : (q^2/16)*T^2 ≤ (g*q + q^2/g)*T^2 := by
    calc
      _ = (q*T/4)^2 := by ring
      _ ≤ (∑ x ∈ X, ∑ i ∈ I, w i x)^2 := by
        exact pow_le_pow_left₀ (by positivity) hmass 2
      _ ≤ _ := hcs
      _ ≤ (T*g)*(q*T+q^2*(T/g^2)) :=
        mul_le_mul hX hsec (sum_nonneg fun _ _ => sq_nonneg _) (by positivity)
      _ = _ := by field_simp; ring
  have hs : q^2/16 ≤ g*q + q^2/g := (mul_le_mul_right (sq_pos_of_pos hT)).mp hh
  have hdiv : q^2/g ≤ q^2/32 :=
    div_le_div_of_nonneg_left (sq_nonneg _) (by norm_num) hg
  change q ≤ 32*g
  by_contra! hcon
  nlinarith [mul_pos (show 0<q by linarith) (show 0<q-32*g by linarith)]
end QiuPacking
#print axioms QiuPacking.packing
