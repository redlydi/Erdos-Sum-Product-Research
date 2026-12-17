import Mathlib.Tactic

namespace DigitCompressionAudit

/-- Base evaluation for an indexed vector written least significant digit first. -/
def pack (T : ℤ) {d : ℕ} (a : Fin d → ℤ) : ℤ :=
  ∑ j : Fin d, a j * T ^ (j : ℕ)

/-- Signed bounded digit coefficients cannot cancel at a large base.
    This is formulated directly for signed relations, not just for positive digits. -/
theorem pack_zero_of_small {T : ℤ} (hT : 0 < T) {d : ℕ}
    (a : Fin d → ℤ) (ha : ∀ j, |a j| < T) (hz : pack T a = 0) :
    ∀ j, a j = 0 := by
  induction d with
  | zero => intro j; exact Fin.elim0 j
  | succ d ih =>
    have hp : pack T a = a 0 + T * pack T (fun j : Fin d => a j.succ) := by
      unfold pack
      rw [Fin.sum_univ_succ]
      simp only [Fin.val_zero, pow_zero, mul_one, Fin.val_succ, pow_succ]
      rw [Finset.mul_sum]
      congr 1
      apply Finset.sum_congr rfl
      intro i _
      ring
    have hd : T ∣ a 0 := by
      refine ⟨-pack T (fun j : Fin d => a j.succ), ?_⟩
      rw [hp] at hz
      linarith
    have h0 : a 0 = 0 := Int.eq_zero_of_abs_lt_dvd hd (ha 0)
    have hrest : pack T (fun j : Fin d => a j.succ) = 0 := by
      rw [hp, h0, zero_add] at hz
      exact (mul_eq_zero.mp hz).resolve_left (ne_of_gt hT)
    exact Fin.cases h0 (ih _ (fun j => ha j.succ) hrest)

/-- Any bounded integer affine dependence between translated physical points
    lifts coordinatewise. The affine offset is arbitrary and unrestricted. -/
theorem affine_relation_lifts {T offset : ℤ} (hT : 0 < T) {d k : ℕ}
    (v : Fin k → Fin d → ℤ) (c : Fin k → ℤ)
    (hs : ∑ i, c i = 0)
    (hb : ∀ j, |∑ i, c i * v i j| < T)
    (hrel : ∑ i, c i * (offset + pack T (v i)) = 0) :
    ∀ j, ∑ i, c i * v i j = 0 := by
  apply pack_zero_of_small hT _ hb
  calc
    pack T (fun j => ∑ i, c i * v i j) =
        ∑ i, c i * pack T (v i) := by
      unfold pack
      simp only [Finset.sum_mul, Finset.mul_sum, mul_assoc]
      rw [Finset.sum_comm]
    _ = ∑ i, c i * (offset + pack T (v i)) := by
      simp only [mul_add, Finset.sum_add_distrib, ← Finset.sum_mul, hs,
        zero_mul, zero_add]
    _ = 0 := hrel

#print axioms pack_zero_of_small
#print axioms affine_relation_lifts
end DigitCompressionAudit
