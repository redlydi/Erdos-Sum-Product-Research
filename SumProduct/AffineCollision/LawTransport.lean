import SumProduct.AffineCollision.Definitions

set_option linter.unusedSimpArgs false

/-! Address-preserving transport of laws, with no numerical-label deduplication.
    In particular the uniform law on a shift bank transports to the full layout
    while remaining supported on that single physical row. -/

namespace AffineCollision
open scoped BigOperators

noncomputable def Law.pushFin {α β : Type*} [Fintype α] [Fintype β]
    (μ : Law α) (f : α → β) : Law β where
  mass := μ.pushMass f
  nonneg := by
    classical
    intro b
    exact Finset.sum_nonneg fun a _ => by
      split_ifs
      · exact μ.nonneg a
      · exact le_rfl
  total := by
    classical
    unfold Law.pushMass
    rw [Finset.sum_comm, ← μ.total]
    apply Finset.sum_congr rfl
    intro a _
    rw [Finset.sum_eq_single (f a)]
    · simp
    · intro b _ h
      exact ite_eq_right (Ne.symm h)
    · simp

theorem Law.pushMass_pushFin {α β γ : Type*} [Fintype α] [Fintype β]
    (μ : Law α) (f : α → β) (g : β → γ) (c : γ) :
    (μ.pushFin f).pushMass g c = μ.pushMass (g ∘ f) c := by
  classical
  simp only [Law.pushMass, Law.pushFin]
  have h (b : β) :
      (if g b = c then ∑ a, if f a = b then μ.mass a else 0 else 0) =
        ∑ a, if f a = b ∧ g b = c then μ.mass a else 0 := by
    by_cases hbc : g b = c <;> simp [hbc]
  simp_rw [h]
  rw [Finset.sum_comm]
  apply Finset.sum_congr rfl
  intro a _
  rw [Finset.sum_eq_single (f a)]
  · simp [Function.comp_def]
  · intro b _ hn
    simp [Ne.symm hn]
  · simp

def wordMap {α β : Type*} {m : ℕ} (f : α → β) (u : Word α m) : Word β m :=
  fun i => f (u i)

theorem wordWeight_pushFin {α β : Type*} [Fintype α] [Fintype β] {m : ℕ}
    (μ : Law α) (f : α → β) (v : Word β m) :
    wordWeight (μ.pushFin f) v = (wordLaw μ m).pushMass (wordMap f) v := by
  classical
  simp only [wordWeight, Law.pushFin, Law.pushMass, wordLaw]
  rw [Fintype.prod_sum]
  apply Finset.sum_congr rfl
  intro u _
  by_cases h : wordMap f u = v
  · rw [ite_eq_left h]
    apply Finset.prod_congr rfl
    intro i _
    exact ite_eq_left (congrFun h i)
  · rw [ite_eq_right h]
    have hn : ∃ i, f (u i) ≠ v i := by
      by_contra hn
      push Not at hn
      exact h (funext hn)
    obtain ⟨i, hi⟩ := hn
    exact Finset.prod_eq_zero (Finset.mem_univ i) (ite_eq_right hi)

private theorem law_eq_of_mass {α : Type*} [Fintype α] {μ ν : Law α}
    (h : μ.mass = ν.mass) : μ = ν := by
  cases μ
  cases ν
  cases h
  rfl

theorem wordLaw_pushFin {α β : Type*} [Fintype α] [Fintype β]
    (μ : Law α) (f : α → β) (m : ℕ) :
    wordLaw (μ.pushFin f) m = (wordLaw μ m).pushFin (wordMap f) := by
  apply law_eq_of_mass
  funext v
  exact wordWeight_pushFin μ f v

/-- A noninjective label map adds all physical weights before computing the collision. -/
theorem collision_pushFin {α β γ : Type*} [Fintype α] [Fintype β] {m : ℕ}
    (μ : Law α) (f : α → β) (value : Word β m → γ) :
    collision (μ.pushFin f) value = collision μ (value ∘ wordMap f) := by
  classical
  rw [collision_eq_pushMass_sq, collision_eq_pushMass_sq, wordLaw_pushFin]
  simp_rw [Law.pushMass_pushFin]
  symm
  apply Finset.sum_subset
  · intro z hz
    obtain ⟨u, _, rfl⟩ := Finset.mem_image.mp hz
    exact Finset.mem_image.mpr ⟨wordMap f u, Finset.mem_univ _, rfl⟩
  · intro z _ hnot
    have H (u : Word α m) : (value ∘ wordMap f) u ≠ z := by
      intro hu
      exact hnot (Finset.mem_image.mpr ⟨u, Finset.mem_univ _, hu⟩)
    have H' (u : Word α m) : value (wordMap f u) ≠ z := H u
    simp [Law.pushMass, H']

noncomputable def uniformSlopeLaw {N : ℕ} (hN : 0 < N) : Law (Addr N (N^2)) := by
  haveI : Nonempty (Addr N (N^2)) :=
    ⟨(⟨0, hN⟩, ⟨0, Nat.pow_pos hN⟩)⟩
  exact Law.uniform _

noncomputable def uniformShiftBank {N b : ℕ} (X : ShiftsLayout N b) (hN : 0 < N) :
    Law (Fin (b * N^2)) := by
  have hb : 0 < b := X.gauges_nonempty
  haveI : Nonempty (Fin (b * N^2)) :=
    ⟨⟨0, Nat.mul_pos hb (Nat.pow_pos hN)⟩⟩
  exact Law.uniform _

noncomputable def uniformShiftRow {N b : ℕ} (X : ShiftsLayout N b) (row : Fin N) :
    Law (ShiftAddr N b) :=
  (uniformShiftBank X (Nat.zero_lt_of_lt row.isLt)).pushFin fun a => (row, a)

theorem collision_uniformShiftRow {N b m : ℕ} (X : ShiftsLayout N b) (row : Fin N) :
    collision (uniformShiftRow X row) (shiftsWord (m := m) X) =
    collision (uniformShiftBank X (Nat.zero_lt_of_lt row.isLt)) (shiftsRowWord (m := m) X row) :=
  collision_pushFin _ _ _

/-- The uniform full-address Slopes statement, at original fixed moment m. -/
def SlopesUniformEventually (m : ℕ) : Prop :=
  ∃ N₀ : ℕ, 1 ≤ N₀ ∧ ∀ N ≥ N₀, ∀ hN : 0 < N, ∀ X : SlopesLayout N,
    collision (uniformSlopeLaw hN) (slopesWord (m := m) X) < threshold N m

/-- It is enough to find ONE physical shift row; no all-laws hypothesis. -/
def ShiftsUniformEventually (B m : ℕ) : Prop :=
  ∃ N₀ : ℕ, 1 ≤ N₀ ∧ ∀ N ≥ N₀, ∀ b : ℕ, b ≤ N^B → ∀ X : ShiftsLayout N b,
    ∃ row : Fin N, collision (uniformShiftBank X (Nat.zero_lt_of_lt row.isLt))
        (shiftsRowWord (m := m) X row) < threshold N m

theorem fixedMomentAC_of_uniform {B m : ℕ}
    (hS : SlopesUniformEventually m) (hX : ShiftsUniformEventually B m) :
    FixedMomentAC B m := by
  obtain ⟨NS, hNS, hS⟩ := hS
  obtain ⟨NX, hNX, hX⟩ := hX
  refine ⟨max NS NX, hNS.trans (le_max_left _ _), ?_⟩
  intro N hN
  have hs : NS ≤ N := (le_max_left _ _).trans hN
  have hx : NX ≤ N := (le_max_right _ _).trans hN
  constructor
  · intro X
    have hp : 0 < N := hNS.trans hs
    exact ⟨uniformSlopeLaw hp, hS N hs hp X⟩
  · intro b hb X
    obtain ⟨row, hr⟩ := hX N hx b hb X
    exact ⟨uniformShiftRow X row, (collision_uniformShiftRow X row).le.trans_lt hr⟩

end AffineCollision

#print axioms AffineCollision.Law.pushMass_pushFin
#print axioms AffineCollision.wordWeight_pushFin
#print axioms AffineCollision.collision_pushFin
#print axioms AffineCollision.collision_uniformShiftRow
#print axioms AffineCollision.fixedMomentAC_of_uniform
