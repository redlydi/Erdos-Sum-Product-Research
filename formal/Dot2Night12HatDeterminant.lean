import Mathlib.Algebra.Field.Rat
import Mathlib.Algebra.Order.Ring.Int
import Mathlib.Tactic.Ring
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.NormNum
theorem primitive_hat_determinant (r t : ℤ) (ht : 0 < t) (h : r * (r + 2 * t) = 1 ∨ r * (r + 2 * t) = -1) :
    r = -1 ∧ t = 1 := by
  have hr : r ∣ (1 : ℤ) := by
    rcases h with hp | hm
    · exact ⟨r + 2 * t, hp.symm⟩
    · refine ⟨-(r + 2 * t), ?_⟩
      rw [mul_neg, hm]
      norm_num
  have hrc : r = 1 ∨ r = -1 := by
    by_cases h0 : 0 ≤ r
    · exact Or.inl (Int.eq_one_of_dvd_one h0 hr)
    · obtain ⟨k, hk⟩ := hr
      have hn : (-r) ∣ (1 : ℤ) := ⟨-k, by simpa using hk⟩
      have hmm := Int.eq_one_of_dvd_one (show 0 ≤ -r by omega) hn
      right
      omega
  rcases hrc with he | he
  · subst r
    rcases h with hp | hm <;> omega
  · subst r
    rcases h with hp | hm
    · omega
    · exact ⟨rfl, by omega⟩

theorem hat_cusp_determinant_identity (r t : ℤ) :
    r * (-t) - (-r - t) * (-r) = - r * (r + 2 * t) := by
  ring

#print axioms primitive_hat_determinant
#print axioms hat_cusp_determinant_identity
