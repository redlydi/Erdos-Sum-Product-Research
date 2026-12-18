import SumProduct.AffineCollision.CollisionGroup
import Mathlib.Logic.Function.Basic

/-! Relabel the *same* finite family by its distinct actual rational
slopes. The slope component cancels only within the genuine secants. -/

namespace AffineCollision.SlopesPhysicalNames

open scoped BigOperators

noncomputable section

def row {N : ℕ} (hN : 0 < N) (X : SlopesLayout N) : ℚ → Fin N :=
  letI : Nonempty (Fin N) := ⟨⟨0,hN⟩⟩
  Function.invFun X.slope

theorem row_slope {N : ℕ} (hN : 0 < N) (X : SlopesLayout N) (r : Fin N) :
    row hN X (X.slope r) = r := by
  let _ : Nonempty (Fin N) := ⟨⟨0,hN⟩⟩
  exact Function.leftInverse_invFun X.slope_injective r

theorem row_mem_image {N : ℕ} (hN : 0 < N) (X : SlopesLayout N)
    (R : Finset (Fin N)) {a : ℚ} (ha : a ∈ R.image X.slope) :
    row hN X a ∈ R ∧ X.slope (row hN X a) = a := by
  obtain ⟨r, hr, rfl⟩ := Finset.mem_image.mp ha
  simpa [row_slope] using hr

def planar {N : ℕ} (X : SlopesLayout N)
    (pair : Fin N → Fin (N^2) × Fin (N^2)) (r : Fin N) : ℚ × ℚ :=
  (X.y (r,(pair r).1) - X.y (r,(pair r).2),
    X.x (r,(pair r).1) - X.x (r,(pair r).2))

def embed : (ℚ × ℚ) →+ SlopeGroup where
  toFun := fun p => (p.2, p.1, 0)
  map_zero' := rfl
  map_add' := by intro x y; simp

theorem embed_injective : Function.Injective embed := by
  intro x y he
  exact Prod.ext (congrArg (fun t : SlopeGroup => t.2.1) he)
    (congrArg (fun t : SlopeGroup => t.1) he)

theorem embed_planar {N : ℕ} (X : SlopesLayout N)
    (pair : Fin N → Fin (N^2) × Fin (N^2)) (r : Fin N) :
    embed (planar X pair r) =
      slopeGroupLabel X (r,(pair r).1) - slopeGroupLabel X (r,(pair r).2) := by
  simp [embed, planar, slopeGroupLabel, Prod.sub_def]

theorem planar_fit {N : ℕ} (hN : 0 < N) (X : SlopesLayout N)
    (R : Finset (Fin N)) (pair : Fin N → Fin (N^2) × Fin (N^2))
    (hpair : ∀ r ∈ R, (pair r).1 ≠ (pair r).2)
    {a : ℚ} (ha : a ∈ R.image X.slope) :
    let Δ := planar X pair (row hN X a)
    0 < a ∧ Δ.1 ≠ 0 ∧ Δ.2 ≠ 0 ∧ Δ.1 = a * Δ.2 := by
  obtain ⟨r, hr, rfl⟩ := Finset.mem_image.mp ha
  rw [row_slope]
  have hx : X.x (r,(pair r).1) - X.x (r,(pair r).2) ≠ 0 := by
    intro he
    exact hpair r hr (congrArg Prod.snd (X.x_injective (sub_eq_zero.mp he)))
  have hy : X.y (r,(pair r).1) - X.y (r,(pair r).2) =
      X.slope r * (X.x (r,(pair r).1) - X.x (r,(pair r).2)) := by
    rw [X.on_line, X.on_line]
    ring
  refine ⟨X.slope_pos r, ?_, hx, hy⟩
  change X.y (r,(pair r).1) - X.y (r,(pair r).2) ≠ 0
  rw [hy]
  exact mul_ne_zero (ne_of_gt (X.slope_pos r)) hx

/-- Bounded-word separation transports to rational slope names before
sampling. Repetitions are retained, and the normalizer of the source law
is unchanged. -/
theorem reindexed_exact {N M : ℕ} (hN : 0 < N) (X : SlopesLayout N)
    (z : Addr N (N^2) → ZMod M)
    (pair : Fin N → Fin (N^2) × Fin (N^2)) (L : ℕ)
    (ht : ∀ x y : List (Fin N), x.length ≤ L → y.length ≤ L →
      ((x.map (fun r => z (r,(pair r).1) - z (r,(pair r).2))).sum =
        (y.map (fun r => z (r,(pair r).1) - z (r,(pair r).2))).sum ↔
      (x.map (fun r => slopeGroupLabel X (r,(pair r).1) -
        slopeGroupLabel X (r,(pair r).2))).sum =
      (y.map (fun r => slopeGroupLabel X (r,(pair r).1) -
        slopeGroupLabel X (r,(pair r).2))).sum)) :
    let tag := fun a => z (row hN X a,(pair (row hN X a)).1) -
      z (row hN X a,(pair (row hN X a)).2)
    let Δ := fun a => planar X pair (row hN X a)
    ∀ x y : List ℚ, x.length ≤ L → y.length ≤ L →
      ((x.map tag).sum = (y.map tag).sum ↔ (x.map Δ).sum = (y.map Δ).sum) := by
  intro tag Δ x y hx hy
  have H := ht (x.map (row hN X)) (y.map (row hN X)) (by simpa) (by simpa)
  have he (u : List ℚ) : embed ((u.map Δ).sum) =
      ((u.map (row hN X)).map (fun r => slopeGroupLabel X (r,(pair r).1) -
        slopeGroupLabel X (r,(pair r).2))).sum := by
    rw [map_list_sum, List.map_map, List.map_map]
    apply congrArg List.sum
    apply List.map_congr_left
    intro a _
    exact embed_planar X pair _
  rw [← he x, ← he y, embed_injective.eq_iff] at H
  simpa [List.map_map, Function.comp_def, tag] using H

end
end AffineCollision.SlopesPhysicalNames

#print axioms AffineCollision.SlopesPhysicalNames.reindexed_exact
#print axioms AffineCollision.SlopesPhysicalNames.planar_fit
