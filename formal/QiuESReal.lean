import Mathlib.Analysis.SpecialFunctions.Pow.Real
import Mathlib.Data.Finset.Card
import Mathlib.Data.Finset.Prod
import Mathlib.Tactic
/-! Final real-exponent formulation of the integer sum–product bound.
The large-cardinality input is not proved in this file. -/
namespace QiuES

def sumset (A : Finset ℕ) : Finset ℕ := (A ×ˢ A).image (fun ab => ab.1 + ab.2)
def prodset (A : Finset ℕ) : Finset ℕ := (A ×ˢ A).image (fun ab => ab.1 * ab.2)
def growth (A : Finset ℕ) : ℝ := (max (sumset A).card (prodset A).card : ℕ)

theorem one_le_growth {A : Finset ℕ} (h : A.Nonempty) : 1 ≤ growth A := by
  obtain ⟨a, ha⟩ := h
  have hm : a+a ∈ sumset A := Finset.mem_image.mpr ⟨(a,a), Finset.mem_product.mpr ⟨ha,ha⟩, rfl⟩
  have hc : 1 ≤ (sumset A).card := Finset.card_pos.mpr ⟨a+a,hm⟩
  unfold growth
  exact_mod_cast hc.trans (le_max_left _ _)

/-- The large-set consequence needed from Qiu's arithmetic and walk sections. -/
def LargeES : Prop :=
  ∀ δ : ℝ, 0 < δ → δ < 1 → ∃ N : ℕ, ∀ A : Finset ℕ,
    A.Nonempty → (∀ a ∈ A, 0 < a) → N ≤ A.card →
    (A.card : ℝ) ^ (2 - δ) ≤ growth A

/-- Exact positive-integer Erdős–Szemerédi statement. -/
def ESch : Prop :=
  ∀ ε : ℝ, 0 < ε → ∃ c : ℝ, 0 < c ∧ ∀ A : Finset ℕ,
    A.Nonempty → (∀ a ∈ A, 0 < a) →
    c * (A.card : ℝ) ^ (2 - ε) ≤ growth A

/-- Fully checked implication, but does not assert LargeES. -/
theorem global_from_large (large : LargeES) : ESch := by
  intro ε hε
  let δ : ℝ := min ε (1/2)
  have hδ : 0 < δ := lt_min hε (by norm_num)
  have hδ1 : δ < 1 := lt_of_le_of_lt (min_le_right _ _) (by norm_num)
  have hδε : δ ≤ ε := min_le_left _ _
  obtain ⟨N,hN⟩ := large δ hδ hδ1
  let B : ℝ := (N:ℝ)+1
  have hB : 1 ≤ B := by
    dsimp [B]
    have hn0 : 0 ≤ (N:ℝ) := by positivity
    linarith
  have hBp : 0 < B := by linarith
  let D : ℝ := B^2
  have hD : 1 ≤ D := by dsimp [D]; nlinarith
  have hDp : 0 < D := by linarith
  let c : ℝ := 1/D
  have hc : 0 < c := by dsimp [c]; positivity
  have hc1 : c ≤ 1 := by dsimp [c]; exact (div_le_iff₀ hDp).2 (by simpa using hD)
  refine ⟨c,hc,?_⟩
  intro A hne hpos
  have hn : 1 ≤ (A.card:ℝ) := by exact_mod_cast Finset.card_pos.mpr hne
  have hp : (A.card:ℝ)^(2-ε) ≤ (A.card:ℝ)^(2-δ) :=
    Real.rpow_le_rpow_of_exponent_le hn (by linarith)
  apply le_trans (mul_le_mul_of_nonneg_left hp hc.le)
  by_cases h : N ≤ A.card
  · apply le_trans _ (hN A hne hpos h)
    exact mul_le_of_le_one_left (Real.rpow_nonneg (by positivity) _) hc1
  · have hsmall : (A.card:ℝ) ≤ B := by
      dsimp [B]
      exact_mod_cast (show A.card ≤ N+1 by omega)
    have hpow : (A.card:ℝ)^(2-δ) ≤ D := by
      refine le_trans (Real.rpow_le_rpow (by positivity) hsmall (by linarith)) ?_
      dsimp [D]
      rw [← Real.rpow_natCast]
      exact Real.rpow_le_rpow_of_exponent_le hB (by push_cast; linarith)
    apply le_trans (mul_le_mul_of_nonneg_left hpow hc.le)
    have heq : c * D = 1 := by dsimp [c]; field_simp
    rw [heq]
    exact one_le_growth hne
-- The complete joint hypothesis, with the two inequalities under one negation.
def NoJointDeficit : Prop :=
  ∀ α β : ℝ, 0 < α → α < 1 → 0 < β → β < 1 →
    ∃ N : ℕ, ∀ A : Finset ℕ, A.Nonempty → (∀ a ∈ A, 0 < a) →
    N ≤ A.card →
    ¬ (((sumset A).card : ℝ) ≤ (A.card : ℝ)^(2-α) ∧
       ((prodset A).card : ℝ) ≤ (A.card : ℝ)^(2-β))

theorem global_from_no_joint (h : NoJointDeficit) : ESch := by
  apply global_from_large
  intro δ hp h1
  obtain ⟨N,hN⟩ := h δ δ hp h1 hp h1
  refine ⟨N,?_⟩
  intro A hne hpos hcard
  by_contra hn
  have hsmall : growth A < (A.card:ℝ)^(2-δ) := lt_of_not_ge hn
  have hs : ((sumset A).card:ℝ) ≤ growth A := by
    unfold growth
    exact_mod_cast (le_max_left (sumset A).card (prodset A).card)
  have ht : ((prodset A).card:ℝ) ≤ growth A := by
    unfold growth
    exact_mod_cast (le_max_right (sumset A).card (prodset A).card)
  exact (hN A hne hpos hcard) ⟨hs.trans hsmall.le, ht.trans hsmall.le⟩

#print axioms one_le_growth
#print axioms global_from_large
#print axioms global_from_no_joint
end QiuES
