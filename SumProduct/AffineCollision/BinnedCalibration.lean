import SumProduct.AffineCollision.BinnedReturn
import SumProduct.Reduction.PhysicalReturn
import Mathlib.Tactic

/-! Exact finite cardinalities and return exponents from the layout
dichotomy become the repository's calibrated AC obstruction input. -/
namespace AffineCollision.BinnedReturn

theorem finite_board_of_exact {N b B k : ℕ} (T Z : Finset ℚ)
    (p M : ℝ) (hp : 0 ≤ p) (hp1 : p ≤ 1) (hM : 1 ≤ M)
    (hT : (T.card : ℝ) ≤ M) (hZ : (Z.card : ℝ) ≤ M)
    (hk : 4 ≤ k) (hb : b ≤ N^B)
    (hboards :
      (∃ X : ShiftsLayout N b, ∃ W : Finset ShiftGroup,
        W.Nonempty ∧ W.card = T.card*Z.card^4 ∧
          ∀ a, p^5*W.card ≤ ((W.filter fun z => z+shiftGroupLabel X a ∈ W).card : ℝ)) ∨
      (∃ j < k, ∃ X : SlopesLayout N, ∃ W : Finset SlopeGroup,
        W.Nonempty ∧ W.card = T.card^(j+1)*Z.card ∧
          ∀ a, p^(j+2)*W.card ≤ ((W.filter fun z => z+slopeGroupLabel X a ∈ W).card : ℝ))) :
    FiniteBoardAt B N (p^(k+1)) (M^(k+1)) := by
  rcases hboards with ⟨X,W,hW,hC,hret⟩ | ⟨j,hj,X,W,hW,hC,hret⟩
  · right
    refine ⟨b,hb,X,W,hW,?_,?_⟩
    · calc
        (W.card:ℝ) = (T.card:ℝ)*(Z.card:ℝ)^4 := by exact_mod_cast hC
        _ ≤ M*M^4 := mul_le_mul hT (pow_le_pow_left₀ (Nat.cast_nonneg _) hZ _)
          (pow_nonneg (Nat.cast_nonneg _) _) (zero_le_one.trans hM)
        _ = M^5 := by ring
        _ ≤ _ := pow_le_pow_right₀ hM (by omega)
    · intro a
      exact (mul_le_mul_of_nonneg_right (pow_le_pow_of_le_one hp hp1 (by omega))
        (Nat.cast_nonneg W.card)).trans (hret a)
  · left
    refine ⟨X,W,hW,?_,?_⟩
    · calc
        (W.card:ℝ) = (T.card:ℝ)^(j+1)*(Z.card:ℝ) := by exact_mod_cast hC
        _ ≤ M^(j+1)*M := mul_le_mul (pow_le_pow_left₀ (Nat.cast_nonneg _) hT _) hZ
          (Nat.cast_nonneg _) (pow_nonneg (zero_le_one.trans hM) _)
        _ = M^(j+2) := (pow_succ M (j+1)).symm
        _ ≤ _ := pow_le_pow_right₀ hM (by omega)
    · intro a
      exact (mul_le_mul_of_nonneg_right (pow_le_pow_of_le_one hp hp1 (by omega))
        (Nat.cast_nonneg W.card)).trans (hret a)

theorem finite_board_rescale {N B k J : ℕ} (n γ : ℝ) (hn : 0 < n)
    (h : FiniteBoardAt B N ((n^(-6*γ))^(k+1)) ((n^(J:ℝ))^(k+1))) :
    FiniteBoardAt B N (n^(-(6*((k+1:ℕ):ℝ)*γ))) (n^(((k+1)*J:ℕ):ℝ)) := by
  rw [← Real.rpow_mul_natCast hn.le,← Real.rpow_mul_natCast hn.le] at h
  convert h using 2 <;> push_cast <;> ring

#print axioms finite_board_of_exact
#print axioms finite_board_rescale
end AffineCollision.BinnedReturn

