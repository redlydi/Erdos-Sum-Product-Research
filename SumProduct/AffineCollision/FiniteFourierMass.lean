import SumProduct.AffineCollision.FiniteProbe
import Mathlib.Algebra.BigOperators.Ring.Finset
import Mathlib.Data.Fintype.Pi

/-! Finite Plancherel for products of different cell sums, with arbitrary
weights and repeated labels. The right-hand side counts actual tuples with
their weights, not a deduplicated label set. -/

namespace AffineCollision.FiniteProbe
open scoped BigOperators

theorem phase_sum {M : ℕ} [NeZero M] {ι : Type*} (S : Finset ι)
    (v : ι → ZMod M) (w : ZMod M) :
    phase (∑ i ∈ S, v i) w = ∏ i ∈ S, phase (v i) w := by
  classical
  induction S using Finset.induction_on with
  | empty => simp
  | insert x s hx ih => rw [Finset.sum_insert hx, Finset.prod_insert hx, phase_add, ih]

variable {M : ℕ} [NeZero M]
variable {I : Type*} [Fintype I] [DecidableEq I] {E : I → Type*} [∀ i, Fintype (E i)]

noncomputable def poly (wgt : ∀ i, E i → ℂ) (v : ∀ i, E i → ZMod M) (w : ZMod M) : ℂ :=
  ∏ i, ∑ e, wgt i e * phase (v i e) w

noncomputable def wordWeight (wgt : ∀ i, E i → ℂ) (x : ∀ i, E i) : ℂ :=
  ∏ i, wgt i (x i)

def wordTag (v : ∀ i, E i → ZMod M) (x : ∀ i, E i) : ZMod M :=
  ∑ i, v i (x i)

theorem poly_expand (wgt : ∀ i, E i → ℂ) (v : ∀ i, E i → ZMod M) (w : ZMod M) :
    poly wgt v w = ∑ x : ∀ i, E i, wordWeight wgt x * phase (wordTag v x) w := by
  classical
  unfold poly
  rw [Fintype.prod_sum]
  apply Finset.sum_congr rfl
  intro x _
  rw [Finset.prod_mul_distrib, wordWeight, wordTag, phase_sum]

theorem finite_plancherel_cells (wgt : ∀ i, E i → ℂ) (v : ∀ i, E i → ZMod M) :
    (M : ℂ)⁻¹ * (∑ w : ZMod M, ((‖poly wgt v w‖^2 : ℝ):ℂ)) =
    ∑ x : ∀ i, E i, ∑ y : ∀ i, E i,
      if wordTag v x = wordTag v y then
        wordWeight wgt x * (starRingEnd ℂ) (wordWeight wgt y) else 0 := by
  classical
  have hex (w : ZMod M) :
      ((‖poly wgt v w‖^2 : ℝ):ℂ) =
        ∑ x : ∀ i, E i, ∑ y : ∀ i, E i,
          (wordWeight wgt x * (starRingEnd ℂ) (wordWeight wgt y)) *
            phase (wordTag v x - wordTag v y) w := by
    calc
      _ = poly wgt v w * (starRingEnd ℂ) (poly wgt v w) := by
        rw [Complex.mul_conj, Complex.normSq_eq_norm_sq]
      _ = _ := by
        simp_rw [poly_expand, map_sum, map_mul, phase_conj,
          Finset.sum_mul, Finset.mul_sum]
        apply Finset.sum_congr rfl
        intro x _
        apply Finset.sum_congr rfl
        intro y _
        rw [sub_eq_add_neg, phase_add]
        ring
  simp_rw [hex]
  rw [Finset.sum_comm]
  simp_rw [Finset.mul_sum]
  apply Finset.sum_congr rfl
  intro x _
  rw [Finset.sum_comm]
  apply Finset.sum_congr rfl
  intro y _
  let c := wordWeight wgt x * (starRingEnd ℂ) (wordWeight wgt y)
  let d := wordTag v x - wordTag v y
  have hc : (∑ w : ZMod M, (M:ℂ)⁻¹ * (c*phase d w)) =
      c * ((M:ℂ)⁻¹*∑ w : ZMod M, phase d w) := by
    rw [Finset.mul_sum, Finset.mul_sum]
    apply Finset.sum_congr rfl
    intro w _
    ring
  change (∑ w : ZMod M, (M:ℂ)⁻¹ * (c*phase d w)) = _
  rw [hc, phase_orthogonal]
  dsimp [c,d]
  by_cases h : wordTag v x = wordTag v y
  · simp [h]
  · simp [h, sub_eq_zero]

#print axioms poly_expand
#print axioms finite_plancherel_cells
end AffineCollision.FiniteProbe
