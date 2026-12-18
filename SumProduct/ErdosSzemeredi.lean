import SumProduct.AffineCollision.Main
import SumProduct.Reduction.ToInteger

/-! The integer result from the repository's own AC reduction, with no
remaining standalone arithmetic or collision hypothesis. -/

namespace SumProduct

theorem erdos_szemeredi_integers : SumProduct.IntegerTarget :=
  AffineCollision.integerTarget_of_affineCollision AffineCollision.affineCollision_closed

theorem erdos_szemeredi_positive_integers :
    ∀ ε : ℝ, 0 < ε → ∃ C : ℝ, 0 < C ∧
      ∀ A : Finset ℤ, A.Nonempty → (∀ a ∈ A, 0 < a) →
        C * (A.card : ℝ) ^ (2 - ε) ≤
          max ((SumProduct.sumset A).card : ℝ) ((SumProduct.prodset A).card : ℝ) := by
  intro ε hε
  obtain ⟨C,hC,H⟩ := erdos_szemeredi_integers ε hε
  exact ⟨C,hC,fun A hA _ => H A hA⟩

end SumProduct

#print axioms SumProduct.erdos_szemeredi_integers
#print axioms SumProduct.erdos_szemeredi_positive_integers
