import ACClosedNative
import ACToInteger

/-! The integer result from the repository's own AC reduction, with no
remaining standalone arithmetic or collision hypothesis. -/

namespace Dot3AC

theorem integer_sum_product_closed : Dot3ES.IntegerTarget :=
  integerTarget_of_affineCollision affineCollision_closed

theorem positive_integer_sum_product_closed :
    ∀ ε : ℝ, 0 < ε → ∃ C : ℝ, 0 < C ∧
      ∀ A : Finset ℤ, A.Nonempty → (∀ a ∈ A, 0 < a) →
        C * (A.card : ℝ) ^ (2 - ε) ≤
          max ((Dot3ES.sumset A).card : ℝ) ((Dot3ES.prodset A).card : ℝ) := by
  intro ε hε
  obtain ⟨C,hC,H⟩ := integer_sum_product_closed ε hε
  exact ⟨C,hC,fun A hA _ => H A hA⟩

end Dot3AC

#print axioms Dot3AC.integer_sum_product_closed
#print axioms Dot3AC.positive_integer_sum_product_closed
