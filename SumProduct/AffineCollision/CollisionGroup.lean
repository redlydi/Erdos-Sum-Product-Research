import SumProduct.AffineCollision.Definitions
import Mathlib.Algebra.Group.TypeTags.Basic

set_option linter.unusedSimpArgs false

/-! Exact group realizations of the two physical label laws. The groups impose no
arithmetic hypotheses; positivity merely licenses the rational unit coordinate. -/

namespace AffineCollision
open scoped BigOperators

abbrev SlopeGroup := ℚ × ℚ × Additive ℚˣ
abbrev ShiftGroup := ℚ × Additive ℚˣ × Additive ℚˣ

noncomputable def slopeGroupLabel {N : ℕ} (X : SlopesLayout N)
    (a : Addr N (N^2)) : SlopeGroup :=
  (X.x a, X.y a, Additive.ofMul (Units.mk0 (X.slope a.1) (X.slope_pos a.1).ne'))

noncomputable def shiftGroupLabel {N b : ℕ} (X : ShiftsLayout N b)
    (a : ShiftAddr N b) : ShiftGroup :=
  (X.shift a.1,
    Additive.ofMul (Units.mk0 (X.x a / X.gauge (X.leftGauge a))
      (div_pos (X.x_pos a) (X.gauge_pos _)).ne'),
    Additive.ofMul (Units.mk0 (X.y a / X.gauge (X.rightGauge a))
      (div_pos (X.y_pos a) (X.gauge_pos _)).ne'))

def eraseSlopeGroup (x : SlopeGroup) : ℚ × ℚ × ℚ :=
  (x.1, x.2.1, (x.2.2.toMul : ℚ))

def eraseShiftGroup (x : ShiftGroup) : ℚ × ℚ × ℚ :=
  (x.1, (x.2.1.toMul : ℚ), (x.2.2.toMul : ℚ))

theorem eraseSlopeGroup_inj : Function.Injective eraseSlopeGroup := by
  rintro ⟨x₁, y₁, r₁⟩ ⟨x₂, y₂, r₂⟩ h
  have hx : x₁ = x₂ := congrArg Prod.fst h
  have hy : y₁ = y₂ := congrArg (fun t : ℚ × ℚ × ℚ => t.2.1) h
  have hr := congrArg (fun t : ℚ × ℚ × ℚ => t.2.2) h
  have hr' : r₁.toMul = r₂.toMul := Units.ext hr
  have hr'' : r₁ = r₂ := congrArg Additive.ofMul hr'
  subst x₂
  subst y₂
  subst r₂
  rfl

theorem eraseShiftGroup_inj : Function.Injective eraseShiftGroup := by
  rintro ⟨h₁, x₁, y₁⟩ ⟨h₂, x₂, y₂⟩ h
  have hh : h₁ = h₂ := congrArg Prod.fst h
  have hx : x₁.toMul = x₂.toMul := Units.ext (congrArg (fun t : ℚ × ℚ × ℚ => t.2.1) h)
  have hy : y₁.toMul = y₂.toMul := Units.ext (congrArg (fun t : ℚ × ℚ × ℚ => t.2.2) h)
  have hx' : x₁ = x₂ := congrArg Additive.ofMul hx
  have hy' : y₁ = y₂ := congrArg Additive.ofMul hy
  subst h₂
  subst x₂
  subst y₂
  rfl

@[simp] theorem erase_slopeSum {N m : ℕ} (X : SlopesLayout N)
    (u : Word (Addr N (N^2)) m) :
    eraseSlopeGroup (∑ i, slopeGroupLabel X (u i)) = slopesWord X u := by
  simp [eraseSlopeGroup, slopeGroupLabel, slopesWord, Prod.fst_sum, Prod.snd_sum]

@[simp] theorem erase_shiftSum {N b m : ℕ} (X : ShiftsLayout N b)
    (u : Word (ShiftAddr N b) m) :
    eraseShiftGroup (∑ i, shiftGroupLabel X (u i)) = shiftsWord X u := by
  simp [eraseShiftGroup, shiftGroupLabel, shiftsWord, Prod.fst_sum, Prod.snd_sum]

theorem collision_congr {α β γ : Type*} [Fintype α] {m : ℕ} (μ : Law α)
    (f : Word α m → β) {g : β → γ} (hg : Function.Injective g) :
    collision μ (g ∘ f) = collision μ f := by
  classical
  simp [collision, hg.eq_iff]

theorem physicalSlope_collision {N m : ℕ} (X : SlopesLayout N)
    (μ : Law (Addr N (N^2))) :
    collision μ (slopesWord (m := m) X) =
    collision μ (fun u : Word (Addr N (N^2)) m => ∑ i, slopeGroupLabel X (u i)) := by
  rw [← collision_congr μ _ eraseSlopeGroup_inj]
  simp [Function.comp_def]

theorem physicalShift_collision {N b m : ℕ} (X : ShiftsLayout N b)
    (μ : Law (ShiftAddr N b)) :
    collision μ (shiftsWord (m := m) X) =
    collision μ (fun u : Word (ShiftAddr N b) m => ∑ i, shiftGroupLabel X (u i)) := by
  rw [← collision_congr μ _ eraseShiftGroup_inj]
  simp [Function.comp_def]

section ProductMoves

variable {G H : Type*} [Add G] [Add H] [DecidableEq G] [DecidableEq H]

/-- Every jointly returning move on a Cartesian box is counted coordinatewise. -/
theorem product_return_card (W : Finset G) (Z : Finset H) (g : G) (h : H) :
    ((W.product Z).filter fun z => z + (g,h) ∈ W.product Z).card =
      (W.filter fun x => x+g ∈ W).card * (Z.filter fun y => y+h ∈ Z).card := by
  have he : (W.product Z).filter (fun z => z + (g,h) ∈ W.product Z) =
      (W.filter fun x => x+g ∈ W).product (Z.filter fun y => y+h ∈ Z) := by
    ext z
    simp [Finset.mem_product, Finset.mem_filter, and_assoc, and_left_comm, and_comm]
  rw [he]
  exact Finset.card_product _ _

/-- The arithmetic return budget therefore multiplies without any independence
assumption on the labels themselves. -/
theorem product_return_lower (W : Finset G) (Z : Finset H) (g : G) (h : H)
    (p q : ℝ) (hq : 0 ≤ q)
    (hg : p * W.card ≤ ((W.filter fun x => x+g ∈ W).card : ℝ))
    (hh : q * Z.card ≤ ((Z.filter fun y => y+h ∈ Z).card : ℝ)) :
    p*q*(W.product Z).card ≤
      (((W.product Z).filter fun z => z+(g,h) ∈ W.product Z).card : ℝ) := by
  have hcard : (W.product Z).card = W.card * Z.card := Finset.card_product W Z
  rw [product_return_card, hcard, Nat.cast_mul, Nat.cast_mul]
  calc
    _ = (p * W.card) * (q * Z.card) := by ring
    _ ≤ _ := mul_le_mul hg hh (mul_nonneg hq (Nat.cast_nonneg _)) (Nat.cast_nonneg _)

end ProductMoves

#print axioms physicalSlope_collision
#print axioms physicalShift_collision
#print axioms product_return_lower

end AffineCollision
