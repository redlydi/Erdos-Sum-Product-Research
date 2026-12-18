import Mathlib.Algebra.BigOperators.Group.Finset.Basic
import Mathlib.Algebra.Order.GroupWithZero.Unbundled.Basic
import Mathlib.Algebra.Order.Field.Rat
import Mathlib.Tactic

/-! Indexed multiplicity lifts used by the common-noise part of the AC reduction.
A physical witness is counted before projecting. The packed set is fixed for all moves. -/

namespace Dot3AC.MultiplicityLift

open Finset
open scoped BigOperators

variable {α β γ : Type*} [DecidableEq β] [DecidableEq γ]

def fiber (A : Finset α) (f : α → β) (u : β) : Finset α :=
  A.filter fun x => f x = u

def packed (A : Finset α) (f : α → β) : Finset (β × ℕ) :=
  (A.image f).biUnion fun u =>
    (Finset.range (fiber A f u).card).image fun j => (u,j)

theorem mem_packed {A : Finset α} {f : α → β} {u : β} {j : ℕ} :
    (u,j) ∈ packed A f ↔ u ∈ A.image f ∧ j < (fiber A f u).card := by
  simp only [packed, mem_biUnion, mem_image, mem_range, Prod.mk.injEq]
  constructor
  · rintro ⟨v, hv, i, hi, rfl, rfl⟩
    exact ⟨hv, hi⟩
  · rintro ⟨⟨x, hx, rfl⟩, hj⟩
    exact ⟨f x, ⟨x, hx, rfl⟩, j, hj, rfl, rfl⟩

theorem packed_card (A : Finset α) (f : α → β) :
    (packed A f).card = A.card := by
  classical
  have hd : (A.image f : Set β).PairwiseDisjoint
      (fun u => (Finset.range (fiber A f u).card).image fun j => (u,j)) := by
    intro u _ v _ h
    apply Finset.disjoint_left.mpr
    intro p hu hv
    obtain ⟨i, _, rfl⟩ := Finset.mem_image.mp hu
    obtain ⟨j, _, he⟩ := Finset.mem_image.mp hv
    exact h (congrArg Prod.fst he).symm
  rw [packed, Finset.card_biUnion hd]
  have hcard (u : β) :
      ((Finset.range (fiber A f u).card).image (fun j => (u,j))).card =
        (fiber A f u).card := by
    rw [Finset.card_image_of_injective _ (show Function.Injective (fun j : ℕ => (u,j)) from
      fun _ _ h => congrArg Prod.snd h), Finset.card_range]
  calc
    _ = ∑ u ∈ A.image f, (fiber A f u).card := Finset.sum_congr rfl fun u _ => hcard u
    _ = _ := by
      unfold fiber
      rw [Finset.sum_card_fiberwise_eq_card_filter]
      congr 1
      ext x
      simp only [Finset.mem_filter]
      exact ⟨And.left, fun hx => ⟨hx, Finset.mem_image_of_mem f hx⟩⟩

theorem mem_image_of_index_lt {A : Finset α} {f : α → β} {u : β} {j : ℕ}
    (hj : j < (fiber A f u).card) : u ∈ A.image f := by
  have hp : 0 < (fiber A f u).card := by omega
  obtain ⟨x, hx⟩ := Finset.card_pos.mp hp
  obtain ⟨hx', he⟩ := Finset.mem_filter.mp hx
  exact Finset.mem_image.mpr ⟨x, hx', he⟩

def encode (A : Finset α) (f : α → β) (e : β × ℕ → γ) : Finset γ :=
  (packed A f).image e

theorem packed_mono {T A : Finset α} {f : α → β} (hs : T ⊆ A) :
    packed T f ⊆ packed A f := by
  rintro ⟨u,i⟩ hi
  obtain ⟨_, hlt⟩ := mem_packed.mp hi
  have hc : (fiber T f u).card ≤ (fiber A f u).card := by
    apply Finset.card_le_card
    intro x hx
    obtain ⟨hx, hfx⟩ := Finset.mem_filter.mp hx
    exact Finset.mem_filter.mpr ⟨hs hx, hfx⟩
  exact mem_packed.mpr ⟨mem_image_of_index_lt (hlt.trans_le hc), hlt.trans_le hc⟩

theorem encode_card {A : Finset α} {f : α → β} {e : β × ℕ → γ}
    (he : Set.InjOn e (packed A f : Set (β × ℕ))) :
    (encode A f e).card = A.card := by
  rw [encode, Finset.card_image_of_injOn he, packed_card]

/-- Every genuinely returning physical witness contributes one distinct packed witness.
The very same encoded set works with every move satisfying the hypotheses. -/
theorem encode_return_card {T A : Finset α} {f : α → β} {e : β × ℕ → γ}
    (hs : T ⊆ A) (he : Set.InjOn e (packed A f : Set (β × ℕ)))
    {g : α → α} (hg : Set.InjOn g (T : Set α)) (hmem : ∀ x ∈ T, g x ∈ A)
    {h : β → β} (hcomm : ∀ x ∈ T, f (g x) = h (f x))
    {move : γ → γ} (hm : ∀ u j, move (e (u,j)) = e (h u,j)) :
    T.card ≤ ((encode A f e).filter fun z => move z ∈ encode A f e).card := by
  classical
  rw [← encode_card (A := T) (f := f) (e := e) (he.mono (packed_mono hs))]
  apply Finset.card_le_card
  intro z hz
  obtain ⟨⟨u,j⟩, hj, rfl⟩ := Finset.mem_image.mp hz
  apply Finset.mem_filter.mpr
  refine ⟨Finset.mem_image.mpr ⟨_, packed_mono hs hj, rfl⟩, ?_⟩
  rw [hm]
  apply Finset.mem_image.mpr
  refine ⟨(h u,j), ?_, rfl⟩
  have hc : (fiber T f u).card ≤ (fiber A f (h u)).card := by
    apply Finset.card_le_card_of_injOn g
    · intro x hx
      obtain ⟨hx', hfx⟩ := Finset.mem_filter.mp hx
      exact Finset.mem_filter.mpr ⟨hmem x hx', (hcomm x hx').trans (congrArg h hfx)⟩
    · exact hg.mono (fun _ hx => (Finset.mem_filter.mp hx).1)
  have hl := (mem_packed.mp hj).2.trans_le hc
  exact mem_packed.mpr ⟨mem_image_of_index_lt hl, hl⟩

/-- Rational additive base spacing; the hypothesis bounds the original support diameter. -/
theorem add_inj {U : Finset ℚ} {D : ℚ} (hD : 0 < D)
    (huv : ∀ u ∈ U, ∀ v ∈ U, u - v < D) :
    Set.InjOn (fun p : ℚ × ℕ => p.1 + (p.2 : ℚ) * D) {p | p.1 ∈ U} := by
  rintro ⟨u,i⟩ hu ⟨v,j⟩ hv (he : u + (i : ℚ) * D = v + (j : ℚ) * D)
  change u ∈ U at hu
  change v ∈ U at hv
  have hlt : ∀ {a b : ℚ} {k l : ℕ}, a ∈ U → b ∈ U → k < l →
      a + (k : ℚ) * D ≠ b + (l : ℚ) * D := by
    intro a b k l ha hb hkl hab
    have hc : (k : ℚ) + 1 ≤ (l : ℚ) := by exact_mod_cast hkl
    have hd := mul_le_mul_of_nonneg_right hc hD.le
    linarith [huv a ha b hb]
  have hij : i = j := by
    rcases lt_trichotomy i j with hij | hij | hij
    · exact (hlt hu hv hij he).elim
    · exact hij
    · exact (hlt hv hu hij he.symm).elim
  subst j
  have huv' : u = v := add_right_cancel he
  subst v
  rfl

/-- Rational multiplicative base spacing on a positive support. -/
theorem mul_inj {U : Finset ℚ} {D : ℚ} (hD : 1 < D)
    (hpos : ∀ u ∈ U, 0 < u) (huv : ∀ u ∈ U, ∀ v ∈ U, u < v * D) :
    Set.InjOn (fun p : ℚ × ℕ => p.1 * D ^ p.2) {p | p.1 ∈ U} := by
  rintro ⟨u,i⟩ hu ⟨v,j⟩ hv (he : u * D ^ i = v * D ^ j)
  change u ∈ U at hu
  change v ∈ U at hv
  have hD0 : 0 < D := zero_lt_one.trans hD
  have hlt : ∀ {a b : ℚ} {k l : ℕ}, a ∈ U → b ∈ U → k < l →
      a * D ^ k ≠ b * D ^ l := by
    intro a b k l ha hb hkl hab
    have hc : D ^ (k + 1) ≤ D ^ l :=
      (pow_right_strictMono₀ hD).monotone (Nat.succ_le_of_lt hkl)
    have hd : (b * D) * D ^ k ≤ b * D ^ l := by
      calc
        (b * D) * D ^ k = b * D ^ (k + 1) := by rw [pow_succ]; ring
        _ ≤ _ := mul_le_mul_of_nonneg_left hc (hpos b hb).le
    exact (ne_of_lt ((mul_lt_mul_of_pos_right (huv a ha b hb) (pow_pos hD0 k)).trans_le hd)) hab
  have hij : i = j := by
    rcases lt_trichotomy i j with hij | hij | hij
    · exact (hlt hu hv hij he).elim
    · exact hij
    · exact (hlt hv hu hij he.symm).elim
  subst j
  have huv' := mul_right_cancel₀ (pow_pos hD0 i).ne' he
  subst v
  rfl

/-- The additive lift can be fixed from the support once, before all shifts are tested. -/
theorem exists_add_encoding (U : Finset ℚ) :
    ∃ D : ℚ, 0 < D ∧ Set.InjOn (fun p : ℚ × ℕ => p.1 + (p.2 : ℚ) * D)
      {p | p.1 ∈ U} := by
  let S : ℚ := ∑ u ∈ U, |u|
  have hS : 0 ≤ S := Finset.sum_nonneg fun u _ => abs_nonneg u
  refine ⟨1 + 2*S, by linarith, add_inj (by linarith) ?_⟩
  intro u hu v hv
  have ha : |u| ≤ S := Finset.single_le_sum (fun w _ => abs_nonneg w) hu
  have hb : |v| ≤ S := Finset.single_le_sum (fun w _ => abs_nonneg w) hv
  linarith [le_abs_self u, neg_le_abs v]

/-- The multiplicative lift can be fixed from a positive support before testing dilations. -/
theorem exists_mul_encoding (U : Finset ℚ) (hp : ∀ u ∈ U, 0 < u) :
    ∃ D : ℚ, 1 < D ∧ Set.InjOn (fun p : ℚ × ℕ => p.1 * D ^ p.2)
      {p | p.1 ∈ U} := by
  let S : ℚ := ∑ u ∈ U, u
  let T : ℚ := ∑ u ∈ U, u⁻¹
  have hS : 0 ≤ S := Finset.sum_nonneg fun u hu => (hp u hu).le
  have hT : 0 ≤ T := Finset.sum_nonneg fun u hu => (inv_pos.mpr (hp u hu)).le
  have hST : 0 ≤ S*T := mul_nonneg hS hT
  let D : ℚ := 2+S*T
  have hD : 1 < D := by dsimp [D]; linarith
  refine ⟨D, hD, mul_inj hD hp ?_⟩
  intro u hu v hv
  have ha : u ≤ S := Finset.single_le_sum (fun w hw => (hp w hw).le) hu
  have hb : v⁻¹ ≤ T := Finset.single_le_sum (fun w hw => (inv_pos.mpr (hp w hw)).le) hv
  have hc : u / v ≤ S*T := by
    rw [div_eq_mul_inv]
    exact mul_le_mul ha hb (inv_pos.mpr (hp v hv)).le hS
  have hd : u / v < D := by dsimp [D]; linarith
  simpa [mul_comm] using (div_lt_iff₀ (hp v hv)).mp hd

/-- The same additive noise set works for all shifts with physical witnesses. -/
theorem exists_add_noise (A : Finset α) (f : α → ℚ) :
    ∃ W : Finset ℚ, W.card = A.card ∧
      ∀ (T : Finset α), T ⊆ A → ∀ (g : α → α), Set.InjOn g (T : Set α) →
        (∀ x ∈ T, g x ∈ A) → ∀ d : ℚ, (∀ x ∈ T, f (g x) = f x + d) →
          T.card ≤ (W.filter fun w => w + d ∈ W).card := by
  obtain ⟨D, _, hd⟩ := exists_add_encoding (A.image f)
  let e : ℚ × ℕ → ℚ := fun p => p.1 + (p.2 : ℚ)*D
  have he : Set.InjOn e (packed A f : Set (ℚ × ℕ)) := by
    apply hd.mono
    rintro ⟨u,i⟩ hi
    exact (mem_packed.mp hi).1
  refine ⟨encode A f e, encode_card he, ?_⟩
  intro T hs g hg ha d hf
  exact encode_return_card (h := fun u => u + d) hs he hg ha hf (by
    intro u j
    dsimp [e]
    ring)

/-- The same positive multiplicative noise set works for every dilation. -/
theorem exists_mul_noise (A : Finset α) (f : α → ℚ) (hfpos : ∀ x ∈ A, 0 < f x) :
    ∃ W : Finset ℚ, W.card = A.card ∧ (∀ w ∈ W, 0 < w) ∧
      ∀ (T : Finset α), T ⊆ A → ∀ (g : α → α), Set.InjOn g (T : Set α) →
        (∀ x ∈ T, g x ∈ A) → ∀ d : ℚ, (∀ x ∈ T, f (g x) = f x * d) →
          T.card ≤ (W.filter fun w => w * d ∈ W).card := by
  have hu : ∀ u ∈ A.image f, 0 < u := by
    intro u h
    obtain ⟨x, hx, rfl⟩ := Finset.mem_image.mp h
    exact hfpos x hx
  obtain ⟨D, hD, hd⟩ := exists_mul_encoding (A.image f) hu
  let e : ℚ × ℕ → ℚ := fun p => p.1 * D ^ p.2
  have he : Set.InjOn e (packed A f : Set (ℚ × ℕ)) := by
    apply hd.mono
    rintro ⟨u,i⟩ hi
    exact (mem_packed.mp hi).1
  refine ⟨encode A f e, encode_card he, ?_, ?_⟩
  · intro w hw
    obtain ⟨⟨u,j⟩, hj, rfl⟩ := Finset.mem_image.mp hw
    exact mul_pos (hu u (mem_packed.mp hj).1) (pow_pos (zero_lt_one.trans hD) _)
  · intro T hs g hg ha d hf
    exact encode_return_card (h := fun u => u * d) hs he hg ha hf (by
      intro u j
      dsimp [e]
      ring)

#print axioms packed_card
#print axioms encode_card
#print axioms encode_return_card
#print axioms add_inj
#print axioms mul_inj
#print axioms exists_add_encoding
#print axioms exists_mul_encoding
#print axioms exists_add_noise
#print axioms exists_mul_noise

end Dot3AC.MultiplicityLift
