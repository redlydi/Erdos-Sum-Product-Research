import Mathlib.LinearAlgebra.Matrix.Determinant.Basic
import Mathlib.Algebra.MonoidAlgebra.Defs
import Mathlib.Tactic
/-! Genuine nonvanishing of the formal Laurent determinant (9.3), for any
finite number of representatives, by extracting its identity coefficient. -/
namespace Qiu.Alternant
open scoped BigOperators
variable {n E : Type*} [Fintype n] [DecidableEq n] [AddCommGroup E]

/-- Column j uses its own disjoint block of variables. This is the transpose
of the matrix in (9.3); its determinant is the same. Take E = Fin h → ℤ
for a Laurent polynomial in h variables per block. -/
noncomputable def mat (b : n → E) : Matrix n n (AddMonoidAlgebra ℤ (n → E)) :=
  Matrix.of fun i j => AddMonoidAlgebra.single (Pi.single j (b i)) 1

theorem term (b : n → E) (σ : Equiv.Perm n) :
    (∏ i, mat b (σ i) i) = AddMonoidAlgebra.single (b ∘ σ) 1 := by
  classical
  simp only [mat, Matrix.of_apply, AddMonoidAlgebra.prod_single, Finset.prod_const_one]
  have hx : (∑ i, Pi.single i (b (σ i))) = b ∘ σ := by
    funext j
    rw [Finset.sum_apply]
    exact Fintype.sum_pi_single j _
  rw [hx]

theorem identity_coefficient (b : n → E) (hb : Function.Injective b) :
    (mat b).det b = 1 := by
  classical
  have hoff (σ : Equiv.Perm n) (hσ : σ ≠ 1) : b ∘ σ ≠ b := by
    intro h
    apply hσ
    ext i
    exact hb (congrFun h i)
  rw [Matrix.det_apply]
  simp only [term, Units.smul_def, Finsupp.finset_sum_apply, Finsupp.smul_apply]
  change (∑ x : Equiv.Perm n, ((Equiv.Perm.sign x : ℤ) • (Finsupp.single (b ∘ x) (1 : ℤ)))) b = 1
  simp only [Finsupp.finset_sum_apply, Finsupp.smul_apply]
  rw [Finset.sum_eq_single (1 : Equiv.Perm n)]
  · simp [Finsupp.single_apply]
  · intro σ _ hσ
    simp [Finsupp.single_apply, hoff σ hσ]
  · simp

theorem det_ne_zero (b : n → E) (hb : Function.Injective b) : (mat b).det ≠ 0 := by
  intro h
  have h1 := identity_coefficient b hb
  rw [h] at h1
  norm_num at h1

#print axioms identity_coefficient
#print axioms det_ne_zero
end Qiu.Alternant
