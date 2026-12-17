import Mathlib.LinearAlgebra.Matrix.Determinant.Basic
import Mathlib.LinearAlgebra.FiniteDimensional.Lemmas
import Mathlib.Algebra.MonoidAlgebra.Defs
import Mathlib.Tactic

/-! Algebraic components of Qiu §§5,8,9. The geometric divisor and height
inequalities are not axioms of this file and are not proved here. -/
namespace Qiu.GeometricArithmetic
open scoped BigOperators
open Matrix
variable {n : Type*} [Fintype n] [DecidableEq n]

/-- §9: local entries and divisible test expressions force divisibility
of the original determinant. Other coefficients can even belong to an ambient
ring, as long as integral row values and row quotients are supplied and the
coefficient of the singleton column is ±1. Works for every matrix size. -/
theorem singleton_det_dvd {R K : Type*} [CommRing R] [CommRing K]
    (f : R →+* K) (hf : Function.Injective f) (A : Matrix n n R)
    (j : n) (c : n → K) (hunit : c j = 1 ∨ c j = -1)
    (d : R) (q : n → R)
    (hrow : ∀ k, ∑ i, c i * f (A k i) = f (d * q k)) : d ∣ A.det := by
  let M := A.map f
  have HR : (fun k => ∑ i, c i • M k i) = f d • (f ∘ q) := by
    funext k
    simpa [M, smul_eq_mul] using hrow k
  have H := M.det_updateCol_sum j c
  rw [HR, Matrix.det_updateCol_smul] at H
  have HM : M.det = f A.det := (f.map_det A).symm
  have HQ : (M.updateCol j (f ∘ q)).det = f (A.updateCol j q).det := by
    rw [f.map_det]
    exact congrArg Matrix.det (Matrix.map_updateCol (M := A) (j := j) (c := q) f).symm
  rw [HM, HQ, smul_eq_mul] at H
  rcases hunit with h | h
  · refine ⟨(A.updateCol j q).det, hf ?_⟩
    simpa [h] using H.symm
  · refine ⟨-(A.updateCol j q).det, hf ?_⟩
    simpa [h] using congrArg Neg.neg H.symm

/-- §9: column normalization shifts numerator and every Leibniz term by
the same product. No unit condition in the local ring is needed for the
reference-row values s; they only have to be nonzero in the ambient field. -/
theorem det_term_ratio_scale {K : Type*} [Field K] (A : Matrix n n K)
    (s : n → K) (hs : ∀ j, s j ≠ 0) (σ : Equiv.Perm n) :
    (Matrix.of (fun i j => s j * A i j)).det / (∏ j, (s j * A (σ j) j)) =
      A.det / ∏ j, A (σ j) j := by
  rw [Matrix.det_mul_row, Finset.prod_mul_distrib]
  exact mul_div_mul_left _ _ (Finset.prod_ne_zero_iff.mpr (fun j _ => hs j))

/-- The order inequalities on individual cofactors in §5.4 suffice to keep
all products of coordinates regular (at the single divisor being considered),
uniformly in the number of fiber factors. -/
theorem segre_order_nonneg {ι : Type*} (s : Finset ι) (D a : ι → ℤ)
    (r w : ℤ) (hr : 1 ≤ r) (hD : ∀ i ∈ s, 0 ≤ D i)
    (hw : ∑ i ∈ s, D i ≤ w)
    (ha : ∀ i ∈ s, -(2 * (r-1)^2) * D i ≤ a i) :
    0 ≤ (2 * r^2) * w + ∑ i ∈ s, a i := by
  have hp := Finset.sum_le_sum ha
  rw [← Finset.mul_sum] at hp
  have hw0 : 0 ≤ w := le_trans (Finset.sum_nonneg hD) hw
  have h1 := mul_le_mul_of_nonneg_left hw (show 0 ≤ 2*(r-1)^2 by positivity)
  have h2 := mul_le_mul_of_nonneg_right (show 2*(r-1)^2 ≤ 2*r^2 by nlinarith) hw0
  linarith

/-- §8.2, the arithmetic cancellation from (8.3)--(8.6): global coordinate
heights bound inside plus outside cancellation; outside terms cancel exactly.
Errors are explicit and owned by the hypotheses. -/
theorem two_height_bounds {M U L F B inside outside e₁ e₂ e₃ e₄ : ℝ}
    (hM : 1 ≤ M) (h1 : L ≤ U + e₁) (h2 : L+F ≤ U+outside+e₂)
    (h3 : B ≤ F+M*L+e₃) (h4 : inside+outside ≤ B+e₄) :
    inside ≤ M*U + ((M-1)*e₁ + e₂ + e₃ + e₄) := by
  nlinarith [mul_le_mul_of_nonneg_left h1 (sub_nonneg.mpr hM)]

/-- Rank progress in §9: the complement vector indexed by a nonzero exponent
difference is outside the previous record and strictly increases its rank. -/
theorem rank_progress {F V W : Type*} [Field F] [AddCommGroup V] [Module F V]
    [AddCommGroup W] [Module F W] [FiniteDimensional F V]
    (S : Submodule F V) (T : W →ₗ[F] V) (hT : ∀ u, T u ∈ S → u = 0)
    (u : W) (hu : u ≠ 0) :
    Module.finrank F S < Module.finrank F (S ⊔ Submodule.span F {T u} : Submodule F V) := by
  apply Submodule.finrank_lt_finrank_of_lt
  refine lt_of_le_of_ne le_sup_left ?_
  intro eq
  have hs : T u ∈ S ⊔ Submodule.span F {T u} :=
    (show Submodule.span F {T u} ≤ S ⊔ Submodule.span F {T u} from le_sup_right)
      (Submodule.subset_span (by simp))
  rw [← eq] at hs
  exact hu (hT u hs)

#print axioms singleton_det_dvd
#print axioms det_term_ratio_scale
#print axioms segre_order_nonneg
#print axioms two_height_bounds
#print axioms rank_progress
end Qiu.GeometricArithmetic
