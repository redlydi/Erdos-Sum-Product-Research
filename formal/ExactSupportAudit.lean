import Mathlib.Tactic

namespace ExactSupportAudit

/-- Only atoms whose translate meets the exact support enter a convolution.
This applies to a distribution indexed by physical edges, even with repeated labels. -/
theorem convolution_cap {G ι : Type*} [AddGroup G] (I : Finset ι)
    (label : ι → G) (mass : ι → ℝ) (prev : G → ℝ) (S : Set G)
    [DecidablePred (· ∈ S)] (z : G) (cap : ℝ)
    (hn : ∀ i ∈ I, 0 ≤ mass i) (hc : ∀ x ∈ S, prev x ≤ cap)
    (hz : ∀ x ∉ S, prev x = 0) :
    (∑ i ∈ I, mass i * prev (z - label i)) ≤
      (∑ i ∈ I.filter (fun i => z - label i ∈ S), mass i) * cap := by
  classical
  rw [Finset.sum_mul, Finset.sum_filter]
  apply Finset.sum_le_sum
  intro i hi
  by_cases h : z - label i ∈ S
  · simp only [h, if_true]
    exact mul_le_mul_of_nonneg_left (hc _ h) (hn _ hi)
  · simp [h, hz _ h]

/-- Every shared-label traversal contributes two genuine dictionary letters.
No ambient linear span is taken; reversing an edge only changes the sign. -/
theorem walk_word {G : Type*} [AddCommGroup G] (t a b : ℕ → G) (n : ℕ)
    (h : ∀ i < n, t i + a i = t (i+1) + b i) :
    t n - t 0 = ∑ i ∈ Finset.range n, (a i - b i) := by
  induction n with
  | zero => simp
  | succ n ih =>
    rw [Finset.sum_range_succ, ← ih (fun i hi => h i (by omega))]
    have hs := h n (Nat.lt_succ_self n)
    have he : t (n+1) = t n + a n - b n := eq_sub_of_add_eq hs.symm
    rw [he]
    abel

#print axioms convolution_cap
#print axioms walk_word
end ExactSupportAudit
