import SumProduct.AffineCollision.Shifts.PhysicalWalk

/-! Explicit normalization to the arithmetic one-block monomial equation.
Multiplicative normalization preserves positional nondegeneracy and the
numeric output is exactly invertible, with no numerical coefficient menu. -/

namespace AffineCollision.PhysicalShifts.ArithmeticNormalization

open Qiu.FixedDifference

theorem total_div (d : ℚ) (xs : List ℚ) :
    total (xs.map (fun x => x/d)) = total xs / d := by
  induction xs with
  | nil => simp [total]
  | cons x xs ih => simp [total, ih, add_div]

theorem split_div_lift (d : ℚ) {xs l r : List ℚ}
    (h : Split (xs.map (fun x => x/d)) l r) :
    ∃ a b, Split xs a b ∧ a.map (fun x => x/d) = l ∧
      b.map (fun x => x/d) = r := by
  induction xs generalizing l r with
  | nil =>
    cases h
    exact ⟨[],[],Split.nil,rfl,rfl⟩
  | cons x xs ih =>
    cases h with
    | left h =>
      obtain ⟨a,b,hab,ha,hb⟩ := ih h
      exact ⟨x::a,b,Split.left hab,by simp [ha],hb⟩
    | right h =>
      obtain ⟨a,b,hab,ha,hb⟩ := ih h
      exact ⟨a,x::b,Split.right hab,ha,by simp [hb]⟩

/-- After division by the nonzero terminal gauge times the accumulated gain,
the new constant is -1 and the complete split criterion remains exact. -/
theorem normalize_nondegenerate {R : ℚ} {xs : List ℚ} (hR : R ≠ 0)
    (ht : total xs = R)
    (hnd : ∀ a b, Split ((-R)::xs) a b → total a = 0 → a = [] ∨ b = []) :
    total (xs.map (fun x => x/R)) = 1 ∧
      ∀ a b, Split ((-1)::xs.map (fun x => x/R)) a b →
        total a = 0 → a = [] ∨ b = [] := by
  constructor
  · rw [total_div,ht,div_self hR]
  · intro a b hab hz
    have he : (-1 : ℚ)::xs.map (fun x => x/R) =
        ((-R)::xs).map (fun x => x/R) := by
      simp [neg_div,div_self hR]
    rw [he] at hab
    obtain ⟨l,r,hs,hl,hr⟩ := split_div_lift R hab
    have hz' : total l = 0 := by
      rw [← hl,total_div] at hz
      exact (div_eq_zero_iff.mp hz).resolve_right hR
    rcases hnd l r hs hz' with h | h
    · left
      simpa [h] using hl.symm
    · right
      simpa [h] using hr.symm

def normalizedOutput (p : List ℚ × ℚ) : List ℚ × ℚ :=
  (p.1.map (fun x => x / p.2), p.2⁻¹)

theorem normalizedOutput_involutive_on {p : List ℚ × ℚ} (hp : p.2 ≠ 0) :
    normalizedOutput (normalizedOutput p) = p := by
  apply Prod.ext
  · simp only [normalizedOutput,List.map_map,Function.comp_def,div_inv_eq_mul]
    have hh (x : ℚ) : x/p.2*p.2 = x := div_mul_cancel₀ _ hp
    simp [hh]
  · exact inv_inv p.2

theorem cardinal_normalizedOutput (T : Finset (List ℚ × ℚ))
    (hT : ∀ p ∈ T, p.2 ≠ 0) :
    (T.image normalizedOutput).card = T.card := by
  apply Finset.card_image_of_injOn
  intro p hp q hq h
  have hh := congrArg normalizedOutput h
  rw [normalizedOutput_involutive_on (hT p hp),
    normalizedOutput_involutive_on (hT q hq)] at hh
  exact hh

end AffineCollision.PhysicalShifts.ArithmeticNormalization

#print axioms AffineCollision.PhysicalShifts.ArithmeticNormalization.normalize_nondegenerate
#print axioms AffineCollision.PhysicalShifts.ArithmeticNormalization.cardinal_normalizedOutput
