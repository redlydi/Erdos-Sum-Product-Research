
import ACFiniteFourierMass

/-! Exact cancellation of the one-low-slot terms in the finite cyclic
spectral valuation recursion. No valuation-preserving embedding is used:
the arithmetic subgroup is in the real label group, and finite probes
only have to separate the bounded word sums. -/

noncomputable section
namespace Dot3AC.FiniteProbe
open scoped BigOperators

theorem finite_cross_cells {M : ℕ} [NeZero M]
    {I J : Type*} [Fintype I] [Fintype J] [DecidableEq I] [DecidableEq J]
    {E : I → Type*} {F : J → Type*} [∀ i, Fintype (E i)] [∀ j, Fintype (F j)]
    (a : ∀ i, E i → ℂ) (b : ∀ j, F j → ℂ)
    (v : ∀ i, E i → ZMod M) (u : ∀ j, F j → ZMod M) :
    (M : ℂ)⁻¹ * (∑ w : ZMod M, poly a v w * (starRingEnd ℂ) (poly b u w)) =
       ∑ x : ∀ i, E i, ∑ y : ∀ j, F j,
        if wordTag v x = wordTag u y then
          wordWeight a x * (starRingEnd ℂ) (wordWeight b y) else 0 := by
  classical
  have hex (w : ZMod M) :
      poly a v w * (starRingEnd ℂ) (poly b u w) =
        ∑ x : ∀ i, E i, ∑ y : ∀ j, F j,
          (wordWeight a x * (starRingEnd ℂ) (wordWeight b y)) *
            phase (wordTag v x - wordTag u y) w := by
    simp_rw [poly_expand, map_sum, map_mul, phase_conj,
      Finset.sum_mul, Finset.mul_sum]
    apply Finset.sum_congr rfl
    intro x _
    apply Finset.sum_congr rfl
    intro y _
    rw [sub_eq_add_neg, phase_add]
    ring
  simp_rw [hex]
  rw [Finset.sum_comm]
  simp_rw [Finset.mul_sum]
  apply Finset.sum_congr rfl
  intro x _
  rw [Finset.sum_comm]
  apply Finset.sum_congr rfl
  intro y _
  let c := wordWeight a x * (starRingEnd ℂ) (wordWeight b y)
  let d := wordTag v x - wordTag u y
  have hc : (∑ w : ZMod M, (M:ℂ)⁻¹ * (c*phase d w)) =
      c * ((M:ℂ)⁻¹*∑ w : ZMod M, phase d w) := by
    rw [Finset.mul_sum, Finset.mul_sum]
    apply Finset.sum_congr rfl
    intro w _
    ring
  change (∑ w : ZMod M, (M:ℂ)⁻¹ * (c*phase d w)) = _
  rw [hc,phase_orthogonal]
  dsimp [c,d]
  by_cases he : wordTag v x = wordTag u y <;> simp [he,sub_eq_zero]

theorem unique_outside_sum_ne {I X G : Type*} [Fintype I] [DecidableEq I]
    [AddCommGroup G] (H : AddSubgroup G) (value : X → G) (i : I) (x y : I → X)
    (hx : value (x i)∉H) (hrest : ∀ j≠i, value (x j)∈H) (hy : ∀ j, value (y j)∈H) :
    (∑ j, value (x j)) ≠ (∑ j, value (y j)) := by
  intro heq
  have h₀ : (∑ j ∈ (Finset.univ : Finset I).erase i, value (x j))∈H :=
    AddSubgroup.sum_mem H (fun j hj => hrest j (Finset.ne_of_mem_erase hj))
  have h₁ : (∑ j, value (y j))∈H := AddSubgroup.sum_mem H (fun j _ => hy j)
  have he := Finset.sum_erase_add (Finset.univ : Finset I) (fun j => value (x j))
    (Finset.mem_univ i)
  rw [heq] at he
  apply hx
  have hh := H.sub_mem h₁ h₀
  have ht := eq_sub_of_add_eq (by simpa only [add_comm] using he :
    value (x i) + (∑ j ∈ (Finset.univ : Finset I).erase i, value (x j)) = ∑ j, value (y j))
  rwa [ht]

theorem one_low_slot_averages_zero {M : ℕ} [NeZero M] {X G : Type*} [Fintype X]
    [AddCommGroup G] (value : X → G) (tag : X → ZMod M)
    (q : ℕ) (j : Fin q) (H : AddSubgroup G) (hi lo : Finset X)
    (hhi : ∀ x∈hi, value x∈H) (hlo : ∀ x∈lo, value x∉H)
    (hexact : ∀ x y : Fin q → X, (∑ i, tag (x i))=(∑ i, tag (y i)) →
      (∑ i, value (x i))=(∑ i, value (y i))) :
    let high := fun w => ∑ x ∈ hi, phase (tag x) w
    let low := fun w => ∑ x ∈ lo, phase (tag x) w
    (M : ℂ)⁻¹ * (∑ w : ZMod M,
      low w * (high w)^(q-1) * (starRingEnd ℂ) ((high w)^q)) = 0 := by
  classical
  dsimp only
  let L : Fin q → Finset X := fun i => if i=j then lo else hi
  let a : Fin q → X → ℂ := fun i x => if x∈L i then 1 else 0
  let b : Fin q → X → ℂ := fun _ x => if x∈hi then 1 else 0
  let P : Fin q → X → ZMod M := fun _ => tag
  have hleft (w : ZMod M) : poly a P w =
      (∑ x ∈ lo,phase (tag x) w) * (∑ x ∈ hi,phase (tag x) w)^(q-1) := by
    unfold poly
    have hh (i : Fin q) : (∑ x, a i x * phase (P i x) w) =
        ∑ x ∈ L i, phase (tag x) w := by
      simp only [a,P,ite_mul,one_mul,zero_mul,← Finset.sum_filter]
      congr 1
      ext z
      simp
    simp_rw [hh]
    have he := Finset.prod_erase_mul (Finset.univ : Finset (Fin q))
      (fun i => ∑ x ∈ L i,phase (tag x) w) (Finset.mem_univ j)
    rw [← he,mul_comm]
    have hprod :
        (∏ i ∈ (Finset.univ : Finset (Fin q)).erase j,∑ x ∈ L i,phase (tag x) w) =
        (∑ x ∈ hi,phase (tag x) w)^(q-1) := by
      have hc : ((Finset.univ : Finset (Fin q)).erase j).card=q-1 := by simp
      rw [← hc, ← Finset.prod_const]
      apply Finset.prod_congr rfl
      intro i hi
      simp [L,Finset.ne_of_mem_erase hi]
    rw [hprod]
    simp [L]
  have hright (w : ZMod M) : poly b P w=(∑ x ∈ hi,phase (tag x) w)^q := by
    have hh : (∑ x, (if x∈hi then (1:ℂ) else 0)*phase (tag x) w) =
        ∑ x ∈ hi, phase (tag x) w := by
      simp only [ite_mul,one_mul,zero_mul,← Finset.sum_filter]
      congr 1
      ext z
      simp
    simp only [poly,b,P,hh,Finset.prod_const,Finset.card_univ,Fintype.card_fin]
  simp_rw [← hleft,← hright,finite_cross_cells]
  apply Finset.sum_eq_zero
  intro x _
  apply Finset.sum_eq_zero
  intro y _
  by_cases hx : ∀ i, x i ∈ L i
  · by_cases hy : ∀ i, y i ∈ hi
    · have hnx : wordTag P x ≠ wordTag P y := by
        intro he
        apply unique_outside_sum_ne H value j x y
        · exact hlo _ (by simpa [L] using hx j)
        · exact fun i hii => hhi _ (by simpa [L,hii] using hx i)
        · exact fun i => hhi _ (hy i)
        · exact hexact x y he
      simp [hnx]
    · push_neg at hy
      obtain ⟨i,hi'⟩ := hy
      have hw : wordWeight b y=0 := Finset.prod_eq_zero (Finset.mem_univ i) (by simp [b,hi'])
      simp [hw]
  · push_neg at hx
    obtain ⟨i,hi'⟩ := hx
    have hw : wordWeight a x=0 := Finset.prod_eq_zero (Finset.mem_univ i) (by simp [a,hi'])
    simp [hw]

#print axioms finite_cross_cells
#print axioms unique_outside_sum_ne
#print axioms one_low_slot_averages_zero
end Dot3AC.FiniteProbe

