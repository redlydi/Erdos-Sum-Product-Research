import Mathlib.Analysis.SpecialFunctions.Pow.Real
import Mathlib.Data.Finset.Prod
import Mathlib.Data.Int.Cast.Lemmas
import Mathlib.Tactic

/-! Independent Mathlib-only sum–product endpoints and a sign-transfer lemma.
    No finished sum–product theorem is imported or used. -/

namespace Dot3ES

def pairset {α : Type*} [DecidableEq α] (op : α → α → α) (A : Finset α) :
    Finset α := (A ×ˢ A).image fun p => op p.1 p.2

def sumset {α : Type*} [DecidableEq α] [Add α] (A : Finset α) : Finset α :=
  pairset (· + ·) A

def prodset {α : Type*} [DecidableEq α] [Mul α] (A : Finset α) : Finset α :=
  pairset (· * ·) A

def IntegerTarget : Prop :=
  ∀ ε : ℝ, 0 < ε →
    ∃ c : ℝ, 0 < c ∧ ∀ A : Finset ℤ, A.Nonempty →
      c * (A.card : ℝ) ^ (2 - ε) ≤
        max ((sumset A).card : ℝ) ((prodset A).card : ℝ)

def PositiveRationalTarget : Prop :=
  ∀ ε : ℝ, 0 < ε →
    ∃ c : ℝ, 0 < c ∧ ∀ A : Finset ℚ, A.Nonempty →
      (∀ a ∈ A, 0 < a) →
      c * (A.card : ℝ) ^ (2 - ε) ≤
        max ((sumset A).card : ℝ) ((prodset A).card : ℝ)

theorem pairset_mono {α : Type*} [DecidableEq α] (op : α → α → α)
    {A B : Finset α} (h : A ⊆ B) : pairset op A ⊆ pairset op B := by
  intro z hz
  obtain ⟨p, hp, rfl⟩ := Finset.mem_image.mp hz
  obtain ⟨h₁, h₂⟩ := Finset.mem_product.mp hp
  exact Finset.mem_image.mpr ⟨p, Finset.mem_product.mpr ⟨h h₁, h h₂⟩, rfl⟩

theorem image_pairset {α β : Type*} [DecidableEq α] [DecidableEq β]
    (op : α → α → α) (op' : β → β → β) (f g : α → β) (A : Finset α)
    (h : ∀ a b, op' (f a) (f b) = g (op a b)) :
    pairset op' (A.image f) = (pairset op A).image g := by
  ext z
  constructor
  · intro hz
    obtain ⟨p, hp, hpz⟩ := Finset.mem_image.mp hz
    obtain ⟨hp₁, hp₂⟩ := Finset.mem_product.mp hp
    obtain ⟨a, ha, hpa⟩ := Finset.mem_image.mp hp₁
    obtain ⟨b, hb, hpb⟩ := Finset.mem_image.mp hp₂
    refine Finset.mem_image.mpr ⟨op a b, ?_, ?_⟩
    · exact Finset.mem_image.mpr ⟨(a,b), Finset.mem_product.mpr ⟨ha,hb⟩, rfl⟩
    · rw [← h, hpa, hpb, hpz]
  · intro hz
    obtain ⟨z', hz', rfl⟩ := Finset.mem_image.mp hz
    obtain ⟨p, hp, rfl⟩ := Finset.mem_image.mp hz'
    obtain ⟨h₁, h₂⟩ := Finset.mem_product.mp hp
    exact Finset.mem_image.mpr
      ⟨(f p.1, f p.2), Finset.mem_product.mpr
        ⟨Finset.mem_image_of_mem f h₁, Finset.mem_image_of_mem f h₂⟩, h _ _⟩

theorem card_le_sumset_int (A : Finset ℤ) (hA : A.Nonempty) :
    A.card ≤ (sumset A).card := by
  obtain ⟨a, ha⟩ := hA
  have hi : Function.Injective (fun b : ℤ => a + b) := fun _ _ hab => add_left_cancel hab
  rw [← Finset.card_image_of_injective A hi]
  apply Finset.card_le_card
  intro z hz
  obtain ⟨b, hb, rfl⟩ := Finset.mem_image.mp hz
  exact Finset.mem_image.mpr ⟨(a,b), Finset.mem_product.mpr ⟨ha,hb⟩, rfl⟩

private theorem scale_three (ε c : ℝ) (hε₀ : 0 < ε) (hε₁ : ε < 1)
    (hc : 0 < c) (n k : ℕ) (hsize : n ≤ 3 * k) :
    min 1 (c / 9) * (n : ℝ) ^ (2 - ε) ≤ c * (k : ℝ) ^ (2 - ε) := by
  have hn : (0 : ℝ) ≤ n := Nat.cast_nonneg _
  have hk : (0 : ℝ) ≤ k := Nat.cast_nonneg _
  have hs : (n : ℝ) ≤ 3 * (k : ℝ) := by exact_mod_cast hsize
  have ht : 0 ≤ 2 - ε := by linarith
  have h3 : (3 : ℝ) ^ (2 - ε) ≤ 9 := by
    calc
      (3 : ℝ) ^ (2 - ε) ≤ (3 : ℝ) ^ (2 : ℝ) :=
        Real.rpow_le_rpow_of_exponent_le (by norm_num) (by linarith)
      _ = 9 := by norm_num
  have hpower : (n : ℝ) ^ (2 - ε) ≤ 9 * (k : ℝ) ^ (2 - ε) := by
    calc
      (n : ℝ) ^ (2 - ε) ≤ (3 * (k : ℝ)) ^ (2 - ε) := Real.rpow_le_rpow hn hs ht
      _ = (3 : ℝ) ^ (2 - ε) * (k : ℝ) ^ (2 - ε) :=
        Real.mul_rpow (by norm_num : (0 : ℝ) ≤ 3) hk
      _ ≤ 9 * (k : ℝ) ^ (2 - ε) :=
        mul_le_mul_of_nonneg_right h3 (Real.rpow_nonneg hk _)
  calc
    min 1 (c / 9) * (n : ℝ) ^ (2 - ε) ≤ (c / 9) * (n : ℝ) ^ (2 - ε) :=
      mul_le_mul_of_nonneg_right (min_le_right _ _) (Real.rpow_nonneg hn _)
    _ ≤ (c / 9) * (9 * (k : ℝ) ^ (2 - ε)) :=
      mul_le_mul_of_nonneg_left hpower (by positivity)
    _ = c * (k : ℝ) ^ (2 - ε) := by ring

/-- Precisely the eventual joint-deficit exclusion proved by the long reduction. -/
def PositiveRationalNoJoint : Prop :=
  ∀ δ : ℝ, 0 < δ → δ < 1 → ∃ N : ℕ, ∀ A : Finset ℚ, A.Nonempty →
    (∀ a ∈ A, 0 < a) → N ≤ A.card →
    ¬ (((sumset A).card : ℝ) ≤ (A.card : ℝ) ^ (2 - δ) ∧
       ((prodset A).card : ℝ) ≤ (A.card : ℝ) ^ (2 - δ))

def PositiveRationalLarge : Prop :=
  ∀ δ : ℝ, 0 < δ → δ < 1 → ∃ N : ℕ, ∀ A : Finset ℚ, A.Nonempty →
    (∀ a ∈ A, 0 < a) → N ≤ A.card →
    (A.card : ℝ) ^ (2 - δ) ≤ max ((sumset A).card : ℝ) ((prodset A).card : ℝ)

theorem positiveRationalLarge_of_noJoint (h : PositiveRationalNoJoint) :
    PositiveRationalLarge := by
  intro δ hδ hδ₁
  obtain ⟨N, hN⟩ := h δ hδ hδ₁
  refine ⟨N, ?_⟩
  intro A hne hpos hsize
  by_contra hb
  have H := lt_of_not_ge hb
  exact hN A hne hpos hsize
    ⟨le_of_lt (lt_of_le_of_lt (le_max_left _ _) H),
     le_of_lt (lt_of_le_of_lt (le_max_right _ _) H)⟩

private theorem one_le_rational_growth {A : Finset ℚ} (hA : A.Nonempty) :
    (1 : ℝ) ≤ max ((sumset A).card : ℝ) ((prodset A).card : ℝ) := by
  obtain ⟨a, ha⟩ := hA
  have hm : a + a ∈ sumset A := Finset.mem_image.mpr
    ⟨(a,a), Finset.mem_product.mpr ⟨ha, ha⟩, rfl⟩
  have hcard : (1 : ℝ) ≤ (sumset A).card := by
    exact_mod_cast Finset.card_pos.mpr ⟨a + a, hm⟩
  exact le_trans hcard (le_max_left _ _)

/-- Finite exceptions are absorbed without an assumption about the size of A. -/
theorem positiveRationalTarget_of_large (h : PositiveRationalLarge) :
    PositiveRationalTarget := by
  intro ε hε
  let δ : ℝ := min ε (1/2)
  have hδ : 0 < δ := lt_min hε (by norm_num)
  have hδ₁ : δ < 1 := lt_of_le_of_lt (min_le_right _ _) (by norm_num)
  have hδε : δ ≤ ε := min_le_left _ _
  obtain ⟨N, hN⟩ := h δ hδ hδ₁
  let B : ℝ := (N : ℝ) + 1
  have hB : 1 ≤ B := by
    dsimp [B]
    have hNnonneg : (0 : ℝ) ≤ N := by positivity
    linarith
  have hBpos : 0 < B := by linarith
  let D : ℝ := B^2
  have hD : 1 ≤ D := by dsimp [D]; nlinarith
  have hDpos : 0 < D := by linarith
  let c : ℝ := 1 / D
  have hc : 0 < c := by dsimp [c]; positivity
  have hc₁ : c ≤ 1 := by
    dsimp [c]
    apply (div_le_iff₀ hDpos).2
    simpa using hD
  refine ⟨c, hc, ?_⟩
  intro A hne hpos
  have hn : (1 : ℝ) ≤ A.card := by exact_mod_cast Finset.card_pos.mpr hne
  have hp : (A.card : ℝ) ^ (2 - ε) ≤ (A.card : ℝ) ^ (2 - δ) :=
    Real.rpow_le_rpow_of_exponent_le hn (by linarith)
  apply le_trans (mul_le_mul_of_nonneg_left hp hc.le)
  by_cases hs : N ≤ A.card
  · apply le_trans _ (hN A hne hpos hs)
    exact mul_le_of_le_one_left (Real.rpow_nonneg (by positivity) _) hc₁
  · have hsmall : (A.card : ℝ) ≤ B := by
      dsimp [B]
      exact_mod_cast (show A.card ≤ N + 1 by omega)
    have hpow : (A.card : ℝ) ^ (2 - δ) ≤ D := by
      refine le_trans (Real.rpow_le_rpow (by positivity) hsmall (by linarith)) ?_
      dsimp [D]
      rw [← Real.rpow_natCast]
      exact Real.rpow_le_rpow_of_exponent_le hB (by push_cast; linarith)
    apply le_trans (mul_le_mul_of_nonneg_left hpow hc.le)
    have hcancel : c * D = 1 := by dsimp [c]; field_simp
    rw [hcancel]
    exact one_le_rational_growth hne

/-- A positive-rational bound implies the target for nonempty sets of signed integers. -/
theorem integerTarget_of_positiveRational (h : PositiveRationalTarget) : IntegerTarget := by
  intro ε hε
  by_cases hlarge : 1 ≤ ε
  · refine ⟨1, zero_lt_one, ?_⟩
    intro A hA
    have hcA : (1 : ℝ) ≤ A.card := by
      exact_mod_cast Finset.card_pos.mpr hA
    have hs : (A.card : ℝ) ≤ (sumset A).card := by exact_mod_cast card_le_sumset_int A hA
    calc
      1 * (A.card : ℝ) ^ (2 - ε) = (A.card : ℝ) ^ (2 - ε) := one_mul _
      _ ≤ (A.card : ℝ) ^ (1 : ℝ) := Real.rpow_le_rpow_of_exponent_le hcA (by linarith)
      _ = (A.card : ℝ) := Real.rpow_one _
      _ ≤ max ((sumset A).card : ℝ) ((prodset A).card : ℝ) := le_trans hs (le_max_left _ _)
  have he1 : ε < 1 := lt_of_not_ge hlarge
  obtain ⟨c, hc, hcA⟩ := h ε hε
  refine ⟨min 1 (c / 9), lt_min zero_lt_one (by positivity), ?_⟩
  intro A hA
  have hn : 1 ≤ A.card := Finset.card_pos.mpr hA
  by_cases hsmall : A.card ≤ 1
  · have hcard : A.card = 1 := le_antisymm hsmall hn
    have hsum : (1 : ℝ) ≤ (sumset A).card := by
      exact_mod_cast le_trans hn (card_le_sumset_int A hA)
    simpa [hcard] using
      (le_trans (min_le_left (1 : ℝ) (c / 9)) (le_trans hsum (le_max_left
        ((sumset A).card : ℝ) ((prodset A).card : ℝ))))
  let P := A.filter fun a => 0 < a
  let M := A.filter fun a => a < 0
  have hcover : A ⊆ (P ∪ M) ∪ ({0} : Finset ℤ) := by
    intro a ha
    rcases lt_trichotomy a 0 with hneg | heq | hpos
    · exact Finset.mem_union.mpr (Or.inl (Finset.mem_union.mpr
        (Or.inr (Finset.mem_filter.mpr ⟨ha, hneg⟩))))
    · exact Finset.mem_union.mpr (Or.inr (Finset.mem_singleton.mpr heq))
    · exact Finset.mem_union.mpr (Or.inl (Finset.mem_union.mpr
        (Or.inl (Finset.mem_filter.mpr ⟨ha, hpos⟩))))
  have hcards : A.card ≤ P.card + M.card + 1 := by
    calc
      A.card ≤ ((P ∪ M) ∪ ({0} : Finset ℤ)).card := Finset.card_le_card hcover
      _ ≤ (P ∪ M).card + ({0} : Finset ℤ).card := Finset.card_union_le _ _
      _ ≤ P.card + M.card + 1 := by
        simpa using Nat.add_le_add_right (Finset.card_union_le P M) 1
  have H (S : Finset ℤ) (f g₁ g₂ : ℤ → ℚ)
      (hf : Function.Injective f) (hg₁ : Function.Injective g₁)
      (hg₂ : Function.Injective g₂) (hS : S ⊆ A) (hs : A.card ≤ 3 * S.card)
      (hpos : ∀ z ∈ S, 0 < f z)
      (hadd : ∀ x y, f x + f y = g₁ (x + y))
      (hmul : ∀ x y, f x * f y = g₂ (x * y)) :
      min 1 (c / 9) * (A.card : ℝ) ^ (2 - ε) ≤
          max ((sumset A).card : ℝ) ((prodset A).card : ℝ) := by
    have hnp : S.Nonempty := Finset.card_pos.mp (by omega)
    have hB : (S.image f).card = S.card := Finset.card_image_of_injective _ hf
    have hsB : (sumset (S.image f)).card = (sumset S).card := by
      unfold sumset
      rw [image_pairset _ _ f g₁ S hadd, Finset.card_image_of_injective _ hg₁]
    have hpB : (prodset (S.image f)).card = (prodset S).card := by
      unfold prodset
      rw [image_pairset _ _ f g₂ S hmul, Finset.card_image_of_injective _ hg₂]
    have H₁ := hcA (S.image f) (hnp.image f) (by
      intro z hz
      obtain ⟨a, ha, rfl⟩ := Finset.mem_image.mp hz
      exact hpos a ha)
    rw [hB, hsB, hpB] at H₁
    have H₂ : ((sumset S).card : ℝ) ≤ ((sumset A).card : ℝ) := by
      exact_mod_cast Finset.card_le_card (pairset_mono (· + ·) hS)
    have H₃ : ((prodset S).card : ℝ) ≤ ((prodset A).card : ℝ) := by
      exact_mod_cast Finset.card_le_card (pairset_mono (· * ·) hS)
    exact le_trans (scale_three ε c hε he1 hc _ _ hs) (le_trans H₁ (max_le_max H₂ H₃))
  have hcast : Function.Injective (fun z : ℤ => (z : ℚ)) := by
    intro x y he
    change (x : ℚ) = (y : ℚ) at he
    exact_mod_cast he
  by_cases hP : A.card ≤ 3 * P.card
  · exact H P (fun z => (z : ℚ)) (fun z => (z : ℚ)) (fun z => (z : ℚ))
      hcast hcast hcast (Finset.filter_subset _ _) hP
      (fun z hz => by
        change (0 : ℚ) < (z : ℚ)
        exact_mod_cast (Finset.mem_filter.mp hz).2)
      (fun a b => by push_cast; rfl) (fun a b => by push_cast; rfl)
  · have hM : A.card ≤ 3 * M.card := by omega
    have hnegcast : Function.Injective (fun z : ℤ => -(z : ℚ)) := by
      intro x y he
      apply hcast
      exact neg_injective he
    apply H M (fun z => -(z : ℚ)) (fun z => -(z : ℚ)) (fun z => (z : ℚ))
      hnegcast hnegcast hcast (Finset.filter_subset _ _) hM
    · intro z hz
      have hh : (z : ℚ) < 0 := by exact_mod_cast (Finset.mem_filter.mp hz).2
      exact neg_pos.mpr hh
    · intro a b
      push_cast
      ring
    · intro a b
      push_cast
      ring

theorem integerTarget_of_noJoint (h : PositiveRationalNoJoint) : IntegerTarget :=
  integerTarget_of_positiveRational (positiveRationalTarget_of_large
    (positiveRationalLarge_of_noJoint h))

end Dot3ES

#print axioms Dot3ES.IntegerTarget
#print axioms Dot3ES.PositiveRationalTarget
#print axioms Dot3ES.positiveRationalLarge_of_noJoint
#print axioms Dot3ES.positiveRationalTarget_of_large
#print axioms Dot3ES.integerTarget_of_positiveRational
#print axioms Dot3ES.integerTarget_of_noJoint
