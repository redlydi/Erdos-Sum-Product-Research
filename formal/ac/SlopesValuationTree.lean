import Mathlib.Analysis.SpecialFunctions.Pow.Real
import Mathlib.Tactic

/-! Quantitative deterministic heavy/rare iteration. Rather than counting
the possible paths, charge each rare shrink by a single cardinal potential.
The result holds unchanged for the genuine finite Fourier moment energy. -/

namespace Dot3AC.SlopesValuationTree

open scoped BigOperators

variable {X : Type*}

def boundedLevels (K : ℕ) (fs : List (X → ℤ)) (U : Finset X) : Prop :=
  ∀ f ∈ fs, (U.image f).card ≤ K

/-- The subfamilies returned by one level filter. Their cardinal sum is the
physical parent cardinal, not a resampling or union of model populations. -/
structure Split [DecidableEq X] (K : ℕ) (U : Finset X) (f : X → ℤ) where
  heavy : Finset X
  rare : Finset (Finset X)
  heavy_subset : heavy ⊆ U
  rare_subset : ∀ V ∈ rare, V ⊆ U
  heavy_levels : (heavy.image f).card ≤ K
  rare_levels : ∀ V ∈ rare, (V.image f).card ≤ K
  rare_shrink : ∀ V ∈ rare, V.card * K ≤ U.card
  card_eq : heavy.card + (∑ V ∈ rare, V.card) = U.card

theorem charged_filter_bound [DecidableEq X] (energy : Finset X → ℝ)
    (K : ℕ) (a C α M : ℝ) (ha : 1 ≤ a) (hC : 0 ≤ C) (hα : 0 ≤ α)
    (hM : 0 ≤ M) (hK : C ≤ (K : ℝ) ^ α)
    (hbase : ∀ U, energy U ≤ (U.card : ℝ)^2)
    (hsplit : ∀ (U : Finset X) (f : X → ℤ), ∃ P : Split K U f,
      energy U ≤ a * energy P.heavy + C * ∑ V ∈ P.rare, energy V)
    (fs : List (X → ℤ)) (U : Finset X)
    (hcap : ∀ V ⊆ U, boundedLevels K fs V → (V.card : ℝ) ≤ M) :
    energy U ≤ (a ^ fs.length * (U.card : ℝ) ^ α) * ((U.card : ℝ) * M) := by
  classical
  have ha0 : 0 ≤ a := zero_le_one.trans ha
  induction fs generalizing U with
  | nil =>
    have hcard := hcap U (Finset.Subset.rfl) (by simp [boundedLevels])
    by_cases hz : U.card = 0
    · have hzero := hbase U
      rw [hz] at hzero ⊢
      simpa using hzero
    · have hcard1 : (1 : ℝ) ≤ U.card := by exact_mod_cast Nat.one_le_iff_ne_zero.mpr hz
      have hp := Real.one_le_rpow hcard1 hα
      have hU0 : (0 : ℝ) ≤ U.card := by positivity
      have hUM : 0 ≤ (U.card : ℝ) * M := mul_nonneg hU0 hM
      calc
        energy U ≤ (U.card : ℝ)^2 := hbase U
        _ ≤ (U.card : ℝ) * M := by rw [pow_two]; exact mul_le_mul_of_nonneg_left hcard hU0
        _ = 1 * ((U.card : ℝ) * M) := by ring
        _ ≤ _ := by simpa using mul_le_mul_of_nonneg_right hp hUM
  | cons f fs ih =>
    obtain ⟨P, hp⟩ := hsplit U f
    have progress {V : Finset X} (hv : V ⊆ U) (hf : (V.image f).card ≤ K) :
        energy V ≤ (a ^ fs.length * (V.card : ℝ) ^ α) * ((V.card : ℝ) * M) := by
      apply ih V
      intro A hAV hA
      apply hcap A (hAV.trans hv)
      intro g hg
      rcases List.mem_cons.mp hg with rfl | hg
      · exact le_trans (Finset.card_le_card (Finset.image_subset_image hAV)) hf
      · exact hA g hg
    let W := a ^ fs.length
    let R := (U.card : ℝ) ^ α
    have hw : 0 ≤ W := pow_nonneg ha0 _
    have hR : 0 ≤ R := Real.rpow_nonneg (by positivity) _
    have heavy : a * energy P.heavy ≤
        (a * W * R) * ((P.heavy.card : ℝ) * M) := by
      have h := progress P.heavy_subset P.heavy_levels
      have hcard : (P.heavy.card : ℝ) ≤ U.card := by
        exact_mod_cast Finset.card_le_card P.heavy_subset
      have hpow : (P.heavy.card : ℝ) ^ α ≤ R :=
        Real.rpow_le_rpow (by positivity) hcard hα
      calc
        _ ≤ a * ((W * (P.heavy.card : ℝ) ^ α) * ((P.heavy.card : ℝ) * M)) :=
          mul_le_mul_of_nonneg_left h ha0
        _ ≤ a * ((W * R) * ((P.heavy.card : ℝ) * M)) := by gcongr
        _ = _ := by ring
    have rare (V : Finset X) (hV : V ∈ P.rare) :
        C * energy V ≤ (a * W * R) * ((V.card : ℝ) * M) := by
      have h := progress (P.rare_subset V hV) (P.rare_levels V hV)
      have hcard : (V.card : ℝ) * K ≤ U.card := by
        exact_mod_cast P.rare_shrink V hV
      have hpow : C * (V.card : ℝ) ^ α ≤ R := by
        calc
          _ ≤ (K : ℝ) ^ α * (V.card : ℝ) ^ α :=
            mul_le_mul_of_nonneg_right hK (Real.rpow_nonneg (by positivity) _)
          _ = ((V.card : ℝ) * K) ^ α := by
            rw [Real.mul_rpow (by positivity : 0 ≤ (V.card : ℝ)) (by positivity : 0 ≤ (K : ℝ)), mul_comm]
          _ ≤ R := Real.rpow_le_rpow (by positivity) hcard hα
      have hWM : 0 ≤ W * ((V.card : ℝ) * M) := by positivity
      calc
        _ ≤ C * ((W * (V.card : ℝ) ^ α) * ((V.card : ℝ) * M)) :=
          mul_le_mul_of_nonneg_left h hC
        _ = (C * (V.card : ℝ) ^ α) * (W * ((V.card : ℝ) * M)) := by ring
        _ ≤ R * (W * ((V.card : ℝ) * M)) := mul_le_mul_of_nonneg_right hpow hWM
        _ ≤ a * (R * (W * ((V.card : ℝ) * M))) := by
          exact le_mul_of_one_le_left (mul_nonneg hR hWM) ha
        _ = _ := by ring
    have hr : C * (∑ V ∈ P.rare, energy V) ≤
        (a * W * R) * ((∑ V ∈ P.rare, (V.card : ℝ)) * M) := by
      simp only [Finset.mul_sum, Finset.sum_mul]
      exact Finset.sum_le_sum rare
    have hcard : (P.heavy.card : ℝ) + (∑ V ∈ P.rare, (V.card : ℝ)) = U.card := by
      exact_mod_cast P.card_eq
    calc
      energy U ≤ a * energy P.heavy + C * ∑ V ∈ P.rare, energy V := hp
      _ ≤ (a * W * R) * ((P.heavy.card : ℝ) * M) +
          (a * W * R) * ((∑ V ∈ P.rare, (V.card : ℝ)) * M) := add_le_add heavy hr
      _ = (a * W * R) * (((P.heavy.card : ℝ) + (∑ V ∈ P.rare, (V.card : ℝ))) * M) := by ring
      _ = _ := by rw [hcard, List.length_cons, pow_succ]; dsimp [W, R]; ring

/-- A large actual Fourier energy certifies one retained subfamily with
simultaneously bounded exact valuation alphabets. -/
theorem exists_retained [DecidableEq X] (energy : Finset X → ℝ)
    (K : ℕ) (a C α M : ℝ) (ha : 1 ≤ a) (hC : 0 ≤ C) (hα : 0 ≤ α)
    (hM : 0 ≤ M) (hK : C ≤ (K : ℝ) ^ α)
    (hbase : ∀ U, energy U ≤ (U.card : ℝ)^2)
    (hsplit : ∀ (U : Finset X) (f : X → ℤ), ∃ P : Split K U f,
      energy U ≤ a * energy P.heavy + C * ∑ V ∈ P.rare, energy V)
    (fs : List (X → ℤ)) (U : Finset X)
    (hlarge : (a ^ fs.length * (U.card : ℝ) ^ α) * ((U.card : ℝ) * M) < energy U) :
    ∃ V ⊆ U, boundedLevels K fs V ∧ M < (V.card : ℝ) := by
  by_contra! h
  exact (not_le_of_gt hlarge) (charged_filter_bound energy K a C α M ha hC hα hM hK
    hbase hsplit fs U h)

end Dot3AC.SlopesValuationTree

#print axioms Dot3AC.SlopesValuationTree.charged_filter_bound
#print axioms Dot3AC.SlopesValuationTree.exists_retained
