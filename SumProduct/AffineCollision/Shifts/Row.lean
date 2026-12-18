import SumProduct.AffineCollision.Definitions
import SumProduct.AffineCollision.Shifts.PhysicalWalk

set_option linter.unusedSimpArgs false

namespace AffineCollision
open PhysicalShifts
open scoped BigOperators

/-- The two-colored named-gauge graph runs on the original bank of physical addresses. -/
def ShiftsLayout.physicalRow {N b : ℕ} (X : ShiftsLayout N b) (row : Fin N) :
    Row (Fin (b*N^2)) (Fin b) where
  x := fun a => X.x (row,a)
  y := fun a => X.y (row,a)
  left := fun a => X.leftGauge (row,a)
  right := fun a => X.rightGauge (row,a)
  gauge := X.gauge
  h := X.shift row
  h_ne := X.shift_ne_zero row
  hx := fun a => X.x_pos (row,a)
  hy := fun a => X.y_pos (row,a)
  hg := X.gauge_pos
  xInj := by
    intro a a' h
    exact congrArg (fun z : ShiftAddr N b ⊕ ShiftAddr N b =>
      Sum.elim (fun x => x.2) (fun x => x.2) z)
      (X.endpoints_injective (show Sum.elim X.x X.y (Sum.inl (row,a)) =
        Sum.elim X.x X.y (Sum.inl (row,a')) from h))
  yInj := by
    intro a a' h
    exact congrArg (fun z : ShiftAddr N b ⊕ ShiftAddr N b =>
      Sum.elim (fun x => x.2) (fun x => x.2) z)
      (X.endpoints_injective (show Sum.elim X.x X.y (Sum.inr (row,a)) =
        Sum.elim X.x X.y (Sum.inr (row,a')) from h))
  diff := fun a => X.on_shift (row,a)

@[simp] theorem physicalRow_left {N b : ℕ} (X : ShiftsLayout N b) (row : Fin N)
    (a : Fin (b*N^2)) :
    (X.physicalRow row).u a false = X.x (row,a) / X.gauge (X.leftGauge (row,a)) := rfl

@[simp] theorem physicalRow_right {N b : ℕ} (X : ShiftsLayout N b) (row : Fin N)
    (a : Fin (b*N^2)) :
    (X.physicalRow row).u a true = X.y (row,a) / X.gauge (X.rightGauge (row,a)) := rfl

theorem physicalRow_words {N b m : ℕ} (X : ShiftsLayout N b) (row : Fin N)
    (u : Word (Fin (b*N^2)) m) :
    shiftsRowWord X row u = (∑ _ : Fin m, X.shift row,
      ∏ i, (X.physicalRow row).u (u i) false,
      ∏ i, (X.physicalRow row).u (u i) true) := by
  simp [shiftsRowWord, shiftsWord]

/-- From many physically distinct popular addresses on an actual row, one-block
arithmetic forbids the gauged graph walk when the counting margin is strict.
The arithmetic cap is explicit, not a hypothesis of Shifts or of AC. -/
theorem physicalRow_oneBlock {N b : ℕ} (X : ShiftsLayout N b) (row : Fin N)
    (good : List (Fin (b*N^2))) (hg : good.Nodup)
    (d k L cap : ℕ) (large : d * (2*b) < good.length) (Θ : ℚ → Prop)
    (hl : ∀ a ∈ good, Θ (X.x (row,a) / X.gauge (X.leftGauge (row,a))))
    (hr : ∀ a ∈ good, Θ (X.y (row,a) / X.gauge (X.rightGauge (row,a))))
    (hL : (2 * good.length)^k ≤ L) (mono : Row.OneBlockMonomialCap k L cap Θ)
    (gap : cap * (2*b) < (d - 2^(1+k))^k) : False := by
  classical
  let palette : List (Bool × Fin b) := Finset.univ.toList
  have hc : palette.length = 2*b := by
    simp [palette, Fintype.card_prod]
  apply (X.physicalRow row).physical_walk_of_one_block good hg palette
    (by intro s; simp [palette]) d k L cap (by simpa [hc] using large) Θ _ hL mono
    (by simpa [hc] using gap)
  intro a ha bit
  cases bit
  · simpa using hl a ha
  · simpa using hr a ha

#print axioms physicalRow_words
#print axioms physicalRow_oneBlock

end AffineCollision
