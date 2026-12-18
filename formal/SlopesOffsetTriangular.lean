import Std
/-! An integer triangular readout of physical secants. For rational instances
    one can clear all coefficient denominators rowwise and the finitely many
    record denominators simultaneously. -/
namespace Dot3Offset

def prefixRead (a : Nat → Nat → Int) (x : Nat → Int) (i : Nat) : Nat → Int
  | 0 => 0
  | j + 1 => prefixRead a x i j + a i j * x j

def readout (a : Nat → Nat → Int) (x : Nat → Int) (i : Nat) : Int :=
  prefixRead a x i (i + 1)

private theorem prefix_eq (a : Nat → Nat → Int) (x y : Nat → Int) (i n : Nat)
    (hx : ∀ j < n, x j = y j) :
    prefixRead a x i n = prefixRead a y i n := by
  induction n with
  | zero => rfl
  | succ n ih =>
    have hn : n < n + 1 := by omega
    have ep := ih (fun j hj => hx j (by omega))
    simp only [prefixRead, ep, hx n hn]

/-- A fixed active row/donor transverse schedule gives a nonzero diagonal and
    therefore cannot collapse distinct actual masked gap vectors. -/
theorem transverse_readout_injective (a : Nat → Nat → Int) (x y : Nat → Int)
    (n : Nat) (diag : ∀ i < n, a i i ≠ 0)
    (out : ∀ i < n, readout a x i = readout a y i) :
    ∀ i < n, x i = y i := by
  intro i
  induction i using Nat.strongRecOn with
  | ind i ih =>
    intro hin
    have pre := prefix_eq a x y i i
      (fun j hji => ih j hji (Nat.lt_trans hji hin))
    have ev := out i hin
    simp only [readout, prefixRead, pre] at ev
    exact Int.eq_of_mul_eq_mul_left (diag i hin) (by omega)

#print axioms transverse_readout_injective
end Dot3Offset
