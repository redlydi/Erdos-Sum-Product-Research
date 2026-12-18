import SumProduct.AffineCollision.Slopes.NativeFiber

/-! A selected exact serial cell with its literal lower valuation levels has
one native additive quotient. The same homomorphism caps each genuine cell
fiber and kills every later point whose recorded level is high enough. -/
namespace AffineCollision.NativeSlopes
open Finset
open scoped BigOperators Classical
open Erdos52 Erdos52.Refine Erdos52.Sample Erdos52.Sample.Table Erdos52.Congruence

noncomputable section

def baseLevel (H : Table) (Δ : ℚ → Plane) (e : ℚ) (s : Bool) (l : ℕ) : ℤ :=
  padicValRat (H.row l).p (witness Δ s e) + (H.row l).width

abbrev NativeTarget (H : Table) (Δ : ℚ → Plane) (e : ℚ) (I : Finset ℕ) (s : Bool) :=
  Plane ⧸ ker H.row I s (baseLevel H Δ e s)

def nativeRead (H : Table) (Δ : ℚ → Plane) (e : ℚ) (I : Finset ℕ) (s : Bool) :
    Plane →+ NativeTarget H Δ e I s :=
  QuotientAddGroup.mk' _

theorem serial_valuation_eq {H : Table} {Δ : ℚ → Plane} {j l : ℕ} {e i : ℚ}
    (hs : H.serial Δ j i = H.serial Δ j e) (hl : l ∈ H.block j) (s : Bool) :
    padicValRat (H.row l).p (witness Δ s i) = padicValRat (H.row l).p (witness Δ s e) := by
  have he := (code_eq (Prod.mk.inj hs).2).2 l hl
  cases s
  · exact congrArg Prod.snd he
  · exact congrArg Prod.fst he

theorem nativeRead_kills {H : Table} {Δ : ℚ → Plane} {e i : ℚ} {I : Finset ℕ} {s : Bool}
    (hval : ∀ l ∈ I, baseLevel H Δ e s l ≤ padicValRat (H.row l).p (witness Δ s i)) :
    nativeRead H Δ e I s (Δ i) = 0 := by
  apply (QuotientAddGroup.eq_zero_iff _).mpr
  intro l hl
  exact Or.inr (hval l hl)

theorem nativeRead_kills_cell {H : Table} {Δ : ℚ → Plane} {j : ℕ} {e b : ℚ}
    {I : Finset ℕ} {s : Bool} {V : Finset ℚ}
    (hI : I ⊆ H.block j)
    (hval : ∀ l ∈ I, baseLevel H Δ e s l ≤ padicValRat (H.row l).p (witness Δ s b))
    (hV : ∀ i ∈ V, H.serial Δ j i = H.serial Δ j b) :
    ∀ i ∈ V, nativeRead H Δ e I s (Δ i) = 0 := by
  intro i hi
  apply nativeRead_kills
  intro l hl
  rw [serial_valuation_eq (hV i hi) (hI hl) s]
  exact hval l hl

theorem nativeRead_cell_fiber_cap {H : Table} {Δ : ℚ → Plane}
    {F W Z : Finset ℚ} {d j n k J : ℕ} {a B β C c θ η cap : ℝ} {e : ℚ}
    (hv : H.Valid Δ F d (2^(k+1)) C c) (hb : H.Budget d n B a β)
    (hcount : UniformCount n J (2^(k+1)) θ (a/4) C c)
    (hn : 1 ≤ (n:ℝ)) (hz : Z.Nonempty) (hpZ : Positive Z) (hZ : Z.card ≤ n^J)
    (hmul : ∀ i ∈ F, mulOverlap Z n θ i) (hfit : ∀ i ∈ F, Fit Δ i)
    (he : e ∈ F) (hWF : W ⊆ F)
    (hj : j < d) (I : Finset ℕ) (hI : I ⊆ H.block j) (hq : H.q ≤ I.card)
    (s : Bool) (z : NativeTarget H Δ e I s)
    (hW : ∀ i ∈ W, H.serial Δ j i = H.serial Δ j e)
    (hgap : (J:ℝ)+(2*(2:ℝ)^(k+1)*θ+a/2)+(2:ℝ)^(k+1)*η ≤ (2:ℝ)^k*cap)
    (hM : LowerPlanarMoment Δ F n k J η) :
    (((W.filter fun i => nativeRead H Δ e I s (Δ i) = z).card):ℝ) ≤ (n:ℝ)^cap := by
  let U := W.filter fun i => nativeRead H Δ e I s (Δ i) = z
  have hUW : U ⊆ W := filter_subset _ _
  apply serial_reading_fiber_cap hv hb hcount hn hz hpZ hZ hmul hfit he
    (hUW.trans hWF) hj I hI hq s (baseLevel H Δ e s) z
    (fun i hi => hW i (hUW hi)) _ (fun i hi => (mem_filter.mp hi).2) hgap hM
  intro i hi l hl
  rw [serial_valuation_eq (hW i (hUW hi)) (hI hl) s]
  exact le_rfl

end

#print axioms nativeRead_kills_cell
#print axioms nativeRead_cell_fiber_cap
end AffineCollision.NativeSlopes

