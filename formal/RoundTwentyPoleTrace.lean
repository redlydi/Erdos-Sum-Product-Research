import Mathlib.Algebra.BigOperators.Group.Finset.Basic
import Mathlib.Algebra.BigOperators.Ring.Finset
import Mathlib.Algebra.Polynomial.Roots

/-! Local combinatorial and linear-algebra checks for the moving-trace pole test.
No arithmetic specialization or monodromy result is assumed formalized here. -/
namespace RoundTwentyTrace
open scoped BigOperators

/-- Equal weight on every transversal forces constant weights inside each block. -/
theorem flat_of_transversals {ι κ : Type*} [Fintype ι]
    (a : ι → κ → ℤ)
    (h : ∀ f g : ι → κ, (∑ i, a i (f i)) = ∑ i, a i (g i))
    (i : ι) (u v : κ) : a i u = a i v := by
  classical
  let f : ι → κ := fun _ => u
  let g : ι → κ := fun j => if j = i then v else u
  have off : (∑ j ∈ Finset.univ.erase i, a j (f j)) =
      ∑ j ∈ Finset.univ.erase i, a j (g j) := by
    apply Finset.sum_congr rfl
    intro j hj
    have ne := (Finset.mem_erase.mp hj).1
    simp [f, g, ne]
  have hfg := h f g
  rw [← Finset.sum_erase_add _ (fun j => a j (f j)) (Finset.mem_univ i),
      ← Finset.sum_erase_add _ (fun j => a j (g j)) (Finset.mem_univ i), off] at hfg
  simpa [f, g] using add_left_cancel hfg

/-- For block-constant masks and centered inner roots of trace zero,
there is no centered trace in the union, for arbitrary finite index sets. -/
theorem center_trace_mask {ι κ K : Type*} [Fintype ι] [Fintype κ] [Ring K]
    (z mask : ι → κ → K) (w : ι → K) (c : K)
    (hm : ∀ i j, mask i j = w i) (hz : ∀ i, ∑ j, (z i j - c) = 0) :
    (∑ i, ∑ j, mask i j * (z i j - c)) = 0 := by
  simp_rw [hm, ← Finset.mul_sum, hz, mul_zero, Finset.sum_const_zero]

/-- Polynomial engine for the orbit distance: distinct normalized subset
forms agreeing at all poles and vanishing at all common roots must have high degree. -/
theorem pole_overlap_le_degree {K : Type*} [Field K] [DecidableEq K]
    (F G : Polynomial K) (P T : Finset K) (d : ℕ)
    (hneq : F ≠ G) (hdF : F.natDegree ≤ d) (hdG : G.natDegree ≤ d)
    (disj : Disjoint P T) (hp : ∀ p ∈ P, F.eval p = G.eval p)
    (ht : ∀ x ∈ T, F.eval x = 0 ∧ G.eval x = 0) : P.card + T.card ≤ d := by
  by_contra! h
  have heval : ∀ x ∈ P ∪ T, (F-G).eval x = 0 := by
    intro x hx
    rcases Finset.mem_union.mp hx with hx | hx
    · simp [hp x hx]
    · simp [(ht x hx).1, (ht x hx).2]
  apply hneq
  apply sub_eq_zero.mp
  apply Polynomial.eq_zero_of_natDegree_lt_card_of_eval_eq_zero' _ _ heval
  rw [Finset.card_union_of_disjoint disj]
  exact lt_of_le_of_lt (le_trans (Polynomial.natDegree_sub_le _ _) (max_le hdF hdG)) h

#print axioms pole_overlap_le_degree
#print axioms flat_of_transversals
#print axioms center_trace_mask
end RoundTwentyTrace
