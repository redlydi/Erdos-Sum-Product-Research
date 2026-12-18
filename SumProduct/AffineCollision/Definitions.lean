import Mathlib.Algebra.BigOperators.Ring.Finset
import Mathlib.Analysis.SpecialFunctions.Pow.Real
import Mathlib.Data.Finset.Pi
import Mathlib.Data.Fintype.Pi
import V9

/-! Independent physical-address statements for the rational AC route.
    No arithmetic estimate or terminal sum–product theorem is imported. -/

namespace AffineCollision
open scoped BigOperators

/-- Distinct physical addresses, even if numerical labels later coincide. -/
abbrev Addr (N Q : ℕ) := Fin N × Fin Q

structure SlopesLayout (N : ℕ) where
  slope : Fin N → ℚ
  intercept : Fin N → ℚ
  x : Addr N (N ^ 2) → ℚ
  y : Addr N (N ^ 2) → ℚ
  slope_pos : ∀ i, 0 < slope i
  slope_injective : Function.Injective slope
  x_injective : Function.Injective x
  y_injective : Function.Injective y
  on_line : ∀ a, y a = slope a.1 * x a + intercept a.1

abbrev ShiftAddr (N b : ℕ) := Addr N (b * N ^ 2)

structure ShiftsLayout (N b : ℕ) where
  shift : Fin N → ℚ
  x : ShiftAddr N b → ℚ
  y : ShiftAddr N b → ℚ
  gauge : Fin b → ℚ
  leftGauge : ShiftAddr N b → Fin b
  rightGauge : ShiftAddr N b → Fin b
  gauges_nonempty : 1 ≤ b
  shift_ne_zero : ∀ i, shift i ≠ 0
  shift_injective : Function.Injective shift
  x_pos : ∀ a, 0 < x a
  y_pos : ∀ a, 0 < y a
  gauge_pos : ∀ j, 0 < gauge j
  endpoints_injective :
    Function.Injective (Sum.elim x y : ShiftAddr N b ⊕ ShiftAddr N b → ℚ)
  on_shift : ∀ a, y a = x a + shift a.1

/-- The assigned normalized base coordinates, retaining no duplicate values as set. -/
noncomputable def ShiftsLayout.normalizedBase {N b : ℕ} (X : ShiftsLayout N b) :
    Finset ℚ :=
  (Finset.univ.image fun a : ShiftAddr N b => X.x a / X.gauge (X.leftGauge a)) ∪
  (Finset.univ.image fun a : ShiftAddr N b => X.y a / X.gauge (X.rightGauge a))

/-- A probability mass function on the finite physical address type. -/
structure Law (α : Type*) [Fintype α] where
  mass : α → ℝ
  nonneg : ∀ a, 0 ≤ mass a
  total : ∑ a, mass a = 1

noncomputable def Law.uniform (α : Type*) [Fintype α] [Nonempty α] : Law α where
  mass := fun _ => (Fintype.card α : ℝ)⁻¹
  nonneg := fun _ => inv_nonneg.mpr (Nat.cast_nonneg _)
  total := by
    have h : (Fintype.card α : ℝ) ≠ 0 := by
      exact_mod_cast Fintype.card_ne_zero
    simp [Finset.sum_const, nsmul_eq_mul, h]

/-- Pushforward by summing weights, not by counting distinct image labels. -/
noncomputable def Law.pushMass {α β : Type*} [Fintype α]
    (μ : Law α) (label : α → β) (z : β) : ℝ := by
  classical
  exact ∑ a, if label a = z then μ.mass a else 0

theorem Law.pushMass_total {α β : Type*} [Fintype α] [DecidableEq β]
    (μ : Law α) (label : α → β) :
    ∑ z ∈ (Finset.univ.image label), μ.pushMass label z = 1 := by
  classical
  unfold Law.pushMass
  rw [Finset.sum_comm]
  rw [← μ.total]
  apply Finset.sum_congr rfl
  intro a ha
  have haz : label a ∈ Finset.univ.image label := Finset.mem_image.mpr ⟨a, ha, rfl⟩
  rw [Finset.sum_eq_single (label a)]
  · simp
  · intro z _ hne
    exact ite_eq_right (Ne.symm hne)
  · intro hn
    exact (hn haz).elim

abbrev Word (α : Type*) (m : ℕ) := Fin m → α

noncomputable def wordWeight {α : Type*} [Fintype α] (μ : Law α)
    {m : ℕ} (u : Word α m) : ℝ :=
  ∏ i, μ.mass (u i)

theorem wordWeight_nonneg {α : Type*} [Fintype α] (μ : Law α)
    {m : ℕ} (u : Word α m) : 0 ≤ wordWeight μ u :=
  Finset.prod_nonneg fun _ _ => μ.nonneg _

theorem wordWeight_total {α : Type*} [Fintype α] (μ : Law α) (m : ℕ) :
    ∑ u : Word α m, wordWeight μ u = 1 := by
  unfold wordWeight
  rw [← Fintype.sum_pow, μ.total, one_pow]

noncomputable def wordLaw {α : Type*} [Fintype α] (μ : Law α) (m : ℕ) :
    Law (Word α m) where
  mass := wordWeight μ
  nonneg := wordWeight_nonneg μ
  total := wordWeight_total μ m

/-- Two ordered independently drawn words; no deduplication by their values. -/
noncomputable def collision {α β : Type*} [Fintype α] {m : ℕ}
    (μ : Law α) (value : Word α m → β) : ℝ := by
  classical
  exact ∑ u, ∑ v, if value u = value v then wordWeight μ u * wordWeight μ v else 0

theorem collision_nonneg {α β : Type*} [Fintype α] {m : ℕ}
    (μ : Law α) (value : Word α m → β) : 0 ≤ collision μ value := by
  classical
  unfold collision
  exact Finset.sum_nonneg fun u _ => Finset.sum_nonneg fun v _ => by
    split_ifs
    · exact mul_nonneg (wordWeight_nonneg μ u) (wordWeight_nonneg μ v)
    · exact le_rfl

/-- Squared pushforward masses give exactly the independent word collision. -/
theorem collision_eq_pushMass_sq {α β : Type*} [Fintype α] [DecidableEq β] {m : ℕ}
    (μ : Law α) (value : Word α m → β) :
    collision μ value =
      ∑ z ∈ (Finset.univ.image value), ((wordLaw μ m).pushMass value z)^2 := by
  classical
  simp only [collision, Law.pushMass, wordLaw]
  let Z := Finset.univ.image value
  simp only [pow_two, Finset.sum_mul, Finset.mul_sum]
  rw [Finset.sum_comm (s := Z)]
  apply Finset.sum_congr rfl
  intro u _
  rw [Finset.sum_comm (s := Z)]
  apply Finset.sum_congr rfl
  intro v _
  by_cases he : value u = value v
  · rw [ite_eq_left he]
    symm
    rw [Finset.sum_eq_single (value v)]
    · simp [he, mul_comm]
    · intro z _ hne
      simp [ite_eq_right (Ne.symm hne)]
    · intro hn
      exact (hn (Finset.mem_image_of_mem value (Finset.mem_univ v))).elim
  · rw [ite_eq_right he]
    symm
    apply Finset.sum_eq_zero
    intro z _
    by_cases hz : value u = z
    · have hnot : value v ≠ z := fun hv => he (hz.trans hv.symm)
      simp [hz, hnot]
    · simp [hz]

/-- Two genuine planar sums and one slope product. -/
def slopesWord {N m : ℕ} (X : SlopesLayout N) (u : Word (Addr N (N^2)) m) :
    ℚ × ℚ × ℚ :=
  (∑ i, X.x (u i), ∑ i, X.y (u i), ∏ i, X.slope (u i).1)

/-- One genuine shift sum and the two products after assigned positive normalization. -/
def shiftsWord {N b m : ℕ} (X : ShiftsLayout N b) (u : Word (ShiftAddr N b) m) :
    ℚ × ℚ × ℚ :=
  (∑ i, X.shift (u i).1,
   ∏ i, X.x (u i) / X.gauge (X.leftGauge (u i)),
   ∏ i, X.y (u i) / X.gauge (X.rightGauge (u i)))

def shiftsRowWord {N b m : ℕ} (X : ShiftsLayout N b) (row : Fin N)
    (u : Word (Fin (b * N^2)) m) : ℚ × ℚ × ℚ :=
  shiftsWord X (fun i => (row, u i))

noncomputable def threshold (N m : ℕ) : ℝ :=
  (N : ℝ) ^ (-(2 * (m : ℝ) / 300000))

/-- Strict two-layout AC at a single moment, as an eventual-in-size statement. -/
def FixedMomentAC (B m : ℕ) : Prop :=
  ∃ N₀ : ℕ, 1 ≤ N₀ ∧ ∀ N ≥ N₀,
    (∀ X : SlopesLayout N, ∃ μ : Law (Addr N (N^2)),
      collision μ (slopesWord (m := m) X) < threshold N m) ∧
    (∀ b : ℕ, b ≤ N ^ B → ∀ X : ShiftsLayout N b, ∃ μ : Law (ShiftAddr N b),
      collision μ (shiftsWord (m := m) X) < threshold N m)

/-- The original AC premise: for each positive B, arbitrarily large fixed moments. -/
def CollisionEstimate : Prop :=
  ∀ B : ℕ, 1 ≤ B → ∀ m₀ : ℕ, ∃ m : ℕ, 1 ≤ m ∧ m₀ ≤ m ∧ FixedMomentAC B m

/-- The stronger common-moment version claimed by this paper route. -/
def AllFixedMomentAC : Prop :=
  ∀ B m : ℕ, 1 ≤ B → 1 ≤ m → FixedMomentAC B m

theorem affineCollision_of_allFixed (h : AllFixedMomentAC) : CollisionEstimate := by
  intro B hB m₀
  refine ⟨max 1 m₀, le_max_left _ _, le_max_right _ _, ?_⟩
  exact h B _ hB (le_max_left _ _)

end AffineCollision

#print axioms AffineCollision.Law.uniform
#print axioms AffineCollision.Law.pushMass_total
#print axioms AffineCollision.wordWeight_total
#print axioms AffineCollision.collision_nonneg
#print axioms AffineCollision.collision_eq_pushMass_sq
#print axioms AffineCollision.affineCollision_of_allFixed
