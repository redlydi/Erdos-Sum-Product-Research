import Mathlib.NumberTheory.NumberField.Basic
import Mathlib.Analysis.SpecialFunctions.Pow.Real
import Mathlib.Algebra.Group.Pointwise.Finset.Basic
import Mathlib.Data.Fintype.Pi
import Mathlib.Tactic

/-! Compatibility check against the published comparator interface
ErdosSzemeredi.Corollaries.SumProduct.ExplicitConstantsForm at
https://math.mit.edu/~drew/alpoge-anon-claude/projects/03-effective-mordell-skolem-ridout/logs/ErdosSzemeredi.lean .
This standalone module copies the mathematical INTERFACES ONLY (fresh namespace,
no theorem declaring that either interface holds), then proves the integer
specializations as implications. No external conclusion is imported or axiomatized.
The two inputs use the same piFinset/images, exponents, quantifiers and strictness.
-/
namespace DirectIntegerBridge
noncomputable section
open scoped Pointwise Classical BigOperators

def sums {F : Type} [AddCommMonoid F] (h : ℕ) (A : Finset F) : Finset F :=
  (Fintype.piFinset (fun _ : Fin h => A)).image fun x => ∑ i, x i
def prods {F : Type} [CommMonoid F] (h : ℕ) (A : Finset F) : Finset F :=
  (Fintype.piFinset (fun _ : Fin h => A)).image fun x => ∏ i, x i

def ManyFoldWith (c : ℕ → ℕ → ℕ → ℕ) : Prop :=
  ∀ h d n : ℕ, 2 ≤ h → ∀ (F : Type) [Field F] [NumberField F],
    Module.finrank ℚ F ≤ d → ∀ A : Finset F, A.Nonempty →
    (A.card : ℝ) ^ ((h : ℝ) - 1 / (n+1)) ≤ c h d n *
      max ((sums h A).card : ℝ) ((prods h A).card : ℝ)

def SumProductWith (N₀ : ℕ → ℕ → ℕ) : Prop :=
  ∀ (d n : ℕ) (F : Type) [Field F] [NumberField F], Module.finrank ℚ F ≤ d →
    ∀ (A B C : Finset F) (N : ℕ), A.Nonempty → B.Nonempty → C.Nonempty →
    (0:F) ∉ A → (0:F) ∉ C → A.card ≤ N → B.card ≤ N → C.card ≤ N → N₀ d n ≤ N →
    ((A.card:ℝ) * B.card) * (N:ℝ) ^ (-(1/(n+1):ℝ)) < (A+B).card ∨
    ((A.card:ℝ) * C.card) * (N:ℝ) ^ (-(1/(n+1):ℝ)) < (A*C).card

theorem sums_two {F : Type} [AddCommMonoid F] (A : Finset F) :
    sums 2 A = A + A := by
  ext z
  constructor
  · intro h
    obtain ⟨f,hf,rfl⟩ := Finset.mem_image.mp h
    have hf' := Fintype.mem_piFinset.mp hf
    rw [Fin.sum_univ_two]
    exact Finset.add_mem_add (hf' 0) (hf' 1)
  · intro h
    obtain ⟨x,hx,y,hy,rfl⟩ := Finset.mem_add.mp h
    apply Finset.mem_image.mpr
    refine ⟨![x,y], Fintype.mem_piFinset.mpr ?_, ?_⟩
    · intro i; fin_cases i <;> simp [hx,hy]
    · simp [Fin.sum_univ_two]

theorem prods_two {F : Type} [CommMonoid F] (A : Finset F) :
    prods 2 A = A * A := by
  ext z
  constructor
  · intro h
    obtain ⟨f,hf,rfl⟩ := Finset.mem_image.mp h
    have hf' := Fintype.mem_piFinset.mp hf
    rw [Fin.prod_univ_two]
    exact Finset.mul_mem_mul (hf' 0) (hf' 1)
  · intro h
    obtain ⟨x,hx,y,hy,rfl⟩ := Finset.mem_mul.mp h
    apply Finset.mem_image.mpr
    refine ⟨![x,y], Fintype.mem_piFinset.mpr ?_, ?_⟩
    · intro i; fin_cases i <;> simp [hx,hy]
    · simp [Fin.prod_univ_two]

def inRat (A : Finset ℕ) : Finset ℚ := A.image ((Nat.castRingHom ℚ) : ℕ → ℚ)

@[simp] theorem card_inRat (A : Finset ℕ) : (inRat A).card = A.card :=
  Finset.card_image_of_injective _ Nat.cast_injective

theorem inRat_add (A B : Finset ℕ) : inRat (A+B) = inRat A + inRat B :=
  Finset.image_add (Nat.castRingHom ℚ)

theorem inRat_mul (A B : Finset ℕ) : inRat (A*B) = inRat A * inRat B :=
  Finset.image_mul (Nat.castRingHom ℚ)

theorem inRat_nonempty {A : Finset ℕ} (hA : A.Nonempty) : (inRat A).Nonempty :=
  hA.image _

theorem zero_not_inRat {A : Finset ℕ} (hz : 0 ∉ A) : (0:ℚ) ∉ inRat A := by
  intro h; obtain ⟨k,hk,h⟩ := Finset.mem_image.mp h
  change (k : ℚ) = 0 at h
  have : k = 0 := by exact_mod_cast h
  exact hz (this ▸ hk)

/-- All nonempty finite subsets of the natural numbers, even allowing zero;
constant uniform in A, depending only on ε and the external coefficient. -/
theorem integer_ES_of_manyfold {c : ℕ → ℕ → ℕ → ℕ} (hm : ManyFoldWith c) :
    ∀ ε : ℝ, 0 < ε → ∃ k : ℝ, 0 < k ∧ ∀ A : Finset ℕ, A.Nonempty →
      k * (A.card : ℝ) ^ (2 - ε) ≤ max ((A+A).card:ℝ) ((A*A).card:ℝ) := by
  intro ε he
  obtain ⟨n,hn⟩ := exists_nat_one_div_lt he
  let C : ℝ := c 2 1 n
  have hc : 0 < C+1 := by dsimp [C]; positivity
  refine ⟨1/(C+1), one_div_pos.mpr hc, ?_⟩
  intro A hA
  have H := hm 2 1 n (by decide) ℚ (by simp) (inRat A) (inRat_nonempty hA)
  rw [sums_two, prods_two] at H
  have Hadd : (inRat A + inRat A).card = (A+A).card :=
    (congrArg Finset.card (inRat_add A A).symm).trans (card_inRat _)
  have Hmul : (inRat A * inRat A).card = (A*A).card :=
    (congrArg Finset.card (inRat_mul A A).symm).trans (card_inRat _)
  have hd : (fun x y : ℚ => Classical.propDecidable (x = y)) = instDecidableEqRat := Subsingleton.elim _ _
  rw [hd] at H
  simp only [Hadd, Hmul, card_inRat] at H
  simp only [card_inRat, Nat.cast_ofNat] at H
  have hbase : 1 ≤ (A.card:ℝ) := by exact_mod_cast hA.card_pos
  have hexp : (A.card:ℝ)^(2-ε) ≤ (A.card:ℝ)^(2-1/(n+1:ℝ)) :=
    Real.rpow_le_rpow_of_exponent_le hbase (by linarith)
  have HM : 0 ≤ max ((A + A).card:ℝ) ((A * A).card:ℝ) :=
    le_trans (Nat.cast_nonneg _) (le_max_left _ _)
  rw [one_div, ← div_eq_inv_mul, div_le_iff₀ hc, mul_comm]
  apply hexp.trans
  exact le_trans H (mul_le_mul_of_nonneg_right (show (c 2 1 n : ℝ) ≤ C+1 by dsimp [C]; linarith) HM)

/-- The other published comparator yields constant 1 once A is large.
Unlike ManyFoldWith this comparator requires exclusion of zero. -/
theorem integer_ES_eventually_of_three_sets {N₀ : ℕ → ℕ → ℕ}
    (ht : SumProductWith N₀) :
    ∀ ε : ℝ, 0 < ε → ∃ cutoff : ℕ, ∀ A : Finset ℕ, A.Nonempty → 0 ∉ A →
      cutoff ≤ A.card →
      (A.card : ℝ) ^ (2 - ε) < max ((A+A).card:ℝ) ((A*A).card:ℝ) := by
  intro ε he
  obtain ⟨n,hn⟩ := exists_nat_one_div_lt he
  refine ⟨N₀ 1 n, ?_⟩
  intro A hA hz hlarge
  let B := inRat A
  have hB := inRat_nonempty hA
  have h0 := zero_not_inRat hz
  have hcard : B.card ≤ A.card := (card_inRat A).le
  have H := ht 1 n ℚ (by simp) B B B A.card hB hB hB h0 h0 hcard hcard hcard hlarge
  dsimp only [B] at H
  have Hadd : (inRat A + inRat A).card = (A+A).card :=
    (congrArg Finset.card (inRat_add A A).symm).trans (card_inRat _)
  have Hmul : (inRat A * inRat A).card = (A*A).card :=
    (congrArg Finset.card (inRat_mul A A).symm).trans (card_inRat _)
  have hd : (fun x y : ℚ => Classical.propDecidable (x = y)) = instDecidableEqRat := Subsingleton.elim _ _
  rw [hd] at H
  simp only [Hadd, Hmul, card_inRat] at H
  have hbase : 1 ≤ (A.card:ℝ) := by exact_mod_cast hA.card_pos
  have hpos : 0 < (A.card:ℝ) := by positivity
  have hexp : (A.card:ℝ)^(2-ε) ≤ (A.card:ℝ)^(2-1/(n+1:ℝ)) :=
    Real.rpow_le_rpow_of_exponent_le hbase (by linarith)
  have hpow : (A.card:ℝ)^(2-1/(n+1:ℝ)) =
      (A.card:ℝ)*A.card * (A.card:ℝ)^(-(1/(n+1):ℝ)) := by
    rw [sub_eq_add_neg, Real.rpow_add hpos]
    norm_num [pow_two]
  rw [hpow] at hexp
  rcases H with H|H
  · exact lt_of_le_of_lt hexp (lt_of_lt_of_le H (le_max_left _ _))
  · exact lt_of_le_of_lt hexp (lt_of_lt_of_le H (le_max_right _ _))

#print axioms sums_two
#print axioms prods_two
#print axioms integer_ES_of_manyfold
#print axioms integer_ES_eventually_of_three_sets
end
end DirectIntegerBridge
