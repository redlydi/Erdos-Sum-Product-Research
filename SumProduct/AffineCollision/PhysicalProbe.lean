import SumProduct.AffineCollision.FiniteProbe
import SumProduct.AffineCollision.CollisionGroup
import Mathlib.Algebra.Ring.Subring.Units
import Mathlib.LinearAlgebra.FreeModule.PID

set_option linter.style.haveILetI false

/-! A cyclic Fourier probe for genuine physical Slopes labels. Positive rational
units are torsion-free; the finite-rank model is built from the labels, not
assumed for the whole configuration. Only the prechosen finite word envelope
is separated, which is the form needed for fixed-moment orthogonality. -/

namespace AffineCollision
open scoped BigOperators

abbrev PositiveSlopeGroup := ℚ × ℚ × Additive (Units.posSubgroup ℚ)

theorem posUnits_noZeroSMulDivisors :
    NoZeroSMulDivisors ℤ (Additive (Units.posSubgroup ℚ)) := by
  constructor
  intro c u hu
  by_cases hc : c = 0
  · exact Or.inl hc
  by_cases h0 : u = 0
  · exact Or.inr h0
  have he := congrArg (fun z : Additive (Units.posSubgroup ℚ) =>
      ((((z.toMul) : ℚˣ) : ℚ))) hu
  have hn : (((u.toMul : ℚˣ) : ℚ)) ≠ 1 := by
    intro h
    apply h0
    exact congrArg Additive.ofMul
      (Subtype.ext (show (u.toMul : ℚˣ) = (1:ℚˣ) from Units.ext h))
  have hr : (((u.toMul : ℚˣ) : ℚ)) ^ c = 1 := by
    simpa using he
  have hp : (0:ℚ) < ((u.toMul : ℚˣ) : ℚ) := u.toMul.property
  exact False.elim (hc ((zpow_eq_one_iff_right₀ hp.le hn).mp hr))

instance : NoZeroSMulDivisors ℤ (Additive (Units.posSubgroup ℚ)) :=
  posUnits_noZeroSMulDivisors

instance : NoZeroSMulDivisors ℤ PositiveSlopeGroup := by
  constructor
  intro c x h
  by_cases hc : c = 0
  · exact Or.inl hc
  right
  have hQ (u : ℚ) (hu : c • u = 0) : u = 0 := by
    rw [zsmul_eq_mul] at hu
    exact (mul_eq_zero.mp hu).resolve_left (Int.cast_ne_zero.mpr hc)
  have ha : c • x.1 = 0 := congrArg Prod.fst h
  have hb : c • x.2.1 = 0 := congrArg (fun y : PositiveSlopeGroup => y.2.1) h
  have hd : c • x.2.2 = 0 := congrArg (fun y : PositiveSlopeGroup => y.2.2) h
  exact Prod.ext (hQ _ ha) (Prod.ext (hQ _ hb)
    ((eq_zero_or_eq_zero_of_smul_eq_zero hd).resolve_left hc))

noncomputable def positiveSlopeLabel {N : ℕ} (X : SlopesLayout N)
    (a : Addr N (N^2)) : PositiveSlopeGroup :=
  (X.x a, X.y a, Additive.ofMul ⟨Units.mk0 (X.slope a.1) (X.slope_pos a.1).ne',
    X.slope_pos a.1⟩)

def positiveForget : PositiveSlopeGroup →+ SlopeGroup where
  toFun x := (x.1,x.2.1,Additive.ofMul (x.2.2.toMul : ℚˣ))
  map_zero' := rfl
  map_add' _ _ := rfl

theorem positiveForget_injective : Function.Injective positiveForget := by
  rintro ⟨u,v,x⟩ ⟨a,b,y⟩ h
  have hu : u = a := congrArg Prod.fst h
  have hv : v = b := congrArg (fun t : SlopeGroup => t.2.1) h
  have hz : (x.toMul : ℚˣ) = (y.toMul : ℚˣ) :=
    congrArg (fun t : SlopeGroup => t.2.2.toMul) h
  have hz' : x = y := congrArg Additive.ofMul (Subtype.ext hz)
  subst a
  subst b
  subst y
  rfl

@[simp] theorem positiveForget_label {N : ℕ} (X : SlopesLayout N)
    (a : Addr N (N^2)) : positiveForget (positiveSlopeLabel X a) = slopeGroupLabel X a := rfl

/-- Finitely many actual address labels give a finite-rank model via their
integer span. All list sums, including repeated physical addresses, are
preserved by basis coordinates. -/
theorem labelled_integer_coordinates
    {ι G : Type*} [Finite ι] [AddCommGroup G] [NoZeroSMulDivisors ℤ G] (label : ι → G) :
    ∃ (n : ℕ) (coord : ι → Fin n → ℤ),
      ∀ xs ys : List ι, (xs.map coord).sum = (ys.map coord).sum ↔
        (xs.map label).sum = (ys.map label).sum := by
  classical
  let V := Submodule.span ℤ (Set.range label)
  letI : Module.Finite ℤ V := Module.Finite.span_of_finite ℤ (Set.finite_range label)
  let b := Module.basisOfFiniteTypeTorsionFree' (R := ℤ) (M := V)
  let a : ι → V := fun i => ⟨label i, Submodule.subset_span ⟨i,rfl⟩⟩
  let e : V ≃ₗ[ℤ] (Fin b.1 → ℤ) := b.2.equivFun
  refine ⟨b.1, fun i => e (a i), ?_⟩
  intro xs ys
  have h1 (ls : List ι) : e (ls.map a).sum = (ls.map fun i => e (a i)).sum := by
    exact (e.toLinearMap.toAddMonoidHom.map_list_sum (ls.map a)).trans (by rw [List.map_map]; rfl)
  have h2 (ls : List ι) : V.subtype ((ls.map a).sum) = (ls.map label).sum := by
    exact (V.subtype.toAddMonoidHom.map_list_sum (ls.map a)).trans (by rw [List.map_map]; rfl)
  rw [← h1, ← h1, ← h2, ← h2]
  exact ⟨fun h => congrArg V.subtype (e.injective h),
    fun h => congrArg e (Subtype.ext h)⟩

theorem actualSlope_finite_fourier {N : ℕ} (X : SlopesLayout N) (k : ℕ) :
    ∃ (M : ℕ) (hM : NeZero M) (z : Addr N (N^2) → ZMod M),
      ∀ xs ys : List (Addr N (N^2)), xs.length ≤ k → ys.length ≤ k →
      letI := hM
      (M:ℂ)⁻¹*(∑ w : ZMod M, FiniteProbe.phase ((xs.map z).sum-(ys.map z).sum) w) =
        if (xs.map (slopeGroupLabel X)).sum = (ys.map (slopeGroupLabel X)).sum
        then (1:ℂ) else 0 := by
  classical
  obtain ⟨n, coord, hcoord⟩ := labelled_integer_coordinates (positiveSlopeLabel X)
  let S := Finset.univ.image coord
  obtain ⟨M, hM, z, hz⟩ := FiniteProbe.finite_fourier_word_test S k
  letI : NeZero M := hM
  refine ⟨M, hM, z ∘ coord, ?_⟩
  intro xs ys hx hy
  have hxS : ∀ x ∈ xs.map coord, x ∈ S := by
    intro x h
    obtain ⟨i, _, rfl⟩ := List.mem_map.mp h
    exact Finset.mem_image_of_mem _ (Finset.mem_univ _)
  have hyS : ∀ y ∈ ys.map coord, y ∈ S := by
    intro y h
    obtain ⟨i, _, rfl⟩ := List.mem_map.mp h
    exact Finset.mem_image_of_mem _ (Finset.mem_univ _)
  have h := hz (xs.map coord) (ys.map coord) (by simpa using hx) (by simpa using hy) hxS hyS
  have h1 (ls : List (Addr N (N^2))) :
      z (ls.map coord).sum = (ls.map (z ∘ coord)).sum := by
    exact (z.map_list_sum (ls.map coord)).trans (by rw [List.map_map])
  have h2 (ls : List (Addr N (N^2))) :
      positiveForget ((ls.map (positiveSlopeLabel X)).sum) =
        (ls.map (slopeGroupLabel X)).sum := by
    rw [positiveForget.map_list_sum, List.map_map]
    congr 1
  have hoff : (xs.map (positiveSlopeLabel X)).sum = (ys.map (positiveSlopeLabel X)).sum ↔
      (xs.map (slopeGroupLabel X)).sum = (ys.map (slopeGroupLabel X)).sum := by
    rw [← h2, ← h2, positiveForget_injective.eq_iff]
  have hiff := (hcoord xs ys).trans hoff
  simpa only [h1, hiff] using h

#print axioms posUnits_noZeroSMulDivisors
#print axioms labelled_integer_coordinates
#print axioms actualSlope_finite_fourier

end AffineCollision
