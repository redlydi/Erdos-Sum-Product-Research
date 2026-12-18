import Mathlib.LinearAlgebra.Matrix.Determinant.Basic
import Mathlib.Tactic
/-! Filtration step of the modular polynomial conductor. All exponents are
natural numbers, with truncated subtraction; no primality is needed. -/
namespace ModularConductor
open scoped BigOperators
variable {ι J : Type} [Fintype ι] [DecidableEq ι]

theorem overlap (R C : Finset ι) :
    R.card + C.card - Fintype.card ι ≤ (R ∩ C).card := by
  have h := Finset.card_inter_add_card_union R C
  have hu : (R ∪ C).card ≤ Fintype.card ι := Finset.card_le_univ _
  omega

theorem det_filtration (A : Matrix ι ι ℤ) (p : ℤ)
    (R : Finset ι) (I : Finset J) (C : J → Finset ι)
    (hd : ∀ a ∈ R, ∀ b, p ^ (∑ j ∈ I, if b ∈ C j then 1 else 0 : ℕ) ∣ A a b) :
    p ^ (∑ j ∈ I, (R.card + (C j).card - Fintype.card ι)) ∣ A.det := by
  classical
  rw [Matrix.det_apply]
  apply Finset.dvd_sum
  intro σ _
  let R' := R.map σ.symm.toEmbedding
  have hr : R'.card = R.card := Finset.card_map _
  have hm (i : ι) : i ∈ R' ↔ σ i ∈ R := by simp [R']
  let c : ι → ℕ := fun i => ∑ j ∈ I, if i ∈ R' ∩ C j then 1 else 0
  have hc : (∑ j ∈ I, (R.card + (C j).card - Fintype.card ι)) ≤ ∑ i, c i := by
    change _ ≤ ∑ i, ∑ j ∈ I, if i ∈ R' ∩ C j then 1 else 0
    rw [Finset.sum_comm]
    apply Finset.sum_le_sum
    intro j _
    have heq : Finset.univ.filter (fun x => x ∈ R' ∩ C j) = R' ∩ C j := by ext x; simp
    rw [Finset.sum_boole, heq, ←hr]
    exact overlap R' (C j)
  have he (i : ι) : p ^ c i ∣ A (σ i) i := by
    by_cases h : i ∈ R'
    · simpa [c,h] using hd (σ i) ((hm i).1 h) i
    · simp [c,h]
  have hprod := Finset.prod_dvd_prod_of_dvd (fun i => p ^ c i) (fun i => A (σ i) i) (s := Finset.univ) (fun i _ => he i)
  rw [Finset.prod_pow_eq_pow_sum] at hprod
  have hp := dvd_trans (pow_dvd_pow p hc) hprod
  rcases hp with ⟨z,hz⟩
  refine ⟨(Equiv.Perm.sign σ : ℤ) * z, ?_⟩
  simp [Units.smul_def, hz, mul_left_comm, mul_assoc]
#print axioms det_filtration
end ModularConductor
