import Mathlib.Tactic
import Mathlib.Data.Finset.Prod

/-! The finite orientation and common-high-cell selection in Astra §3.
A record fixes the coordinate, positions, and *low* valuation levels;
low and high populations thus need not form a graph of consistent pairs. -/

namespace SlopesRecordSelection
open Finset

variable {X R : Type*} [DecidableEq X]

/-- Every pair that is not near has a separating record in one of two
orientations. A single record then has a genuine low representative and
more than T simultaneous high representatives (all for the same record). -/
theorem exists_split (U : Finset X) (records : Finset R) (lo hi : R → Finset X)
    (near : X → Finset X) (B T : ℕ)
    (hnear : ∀ x ∈ U, (near x).card ≤ B)
    (cover : ∀ x ∈ U, ∀ y ∈ U, y ∉ near x →
       ∃ r ∈ records, (x ∈ lo r ∧ y ∈ hi r) ∨ (y ∈ lo r ∧ x ∈ hi r))
    (big : B+2*records.card*T < U.card) :
    ∃ r ∈ records, (U ∩ lo r).Nonempty ∧ T < (U ∩ hi r).card := by
  classical
  by_contra! deny
  let bad := U.biUnion (fun x => ({x} : Finset X) ×ˢ (U ∩ near x))
  let fw := records.biUnion (fun r => (U ∩ lo r) ×ˢ (U ∩ hi r))
  let bw := records.biUnion (fun r => (U ∩ hi r) ×ˢ (U ∩ lo r))
  have sub : U ×ˢ U ⊆ (bad ∪ fw) ∪ bw := by
    rintro ⟨x,y⟩ hxy
    obtain ⟨hx,hy⟩ := Finset.mem_product.mp hxy
    by_cases hn : y ∈ near x
    · exact mem_union_left _ (mem_union_left _ (mem_biUnion.mpr
        ⟨x,hx,mem_product.mpr ⟨by simp,mem_inter.mpr ⟨hy,hn⟩⟩⟩))
    · obtain ⟨r,hr,h|h⟩ := cover x hx y hy hn
      · exact mem_union_left _ (mem_union_right _ (mem_biUnion.mpr
          ⟨r,hr,mem_product.mpr ⟨mem_inter.mpr ⟨hx,h.1⟩,mem_inter.mpr ⟨hy,h.2⟩⟩⟩))
      · exact mem_union_right _ (mem_biUnion.mpr
          ⟨r,hr,mem_product.mpr ⟨mem_inter.mpr ⟨hx,h.2⟩,mem_inter.mpr ⟨hy,h.1⟩⟩⟩)
  have bd : bad.card ≤ U.card*B := by
    refine le_trans card_biUnion_le ?_
    apply le_trans (sum_le_sum (g := fun _ => B) ?_)
    · simp
    · intro x hx
      simp only [card_product,card_singleton,one_mul]
      exact (card_le_card inter_subset_right).trans (hnear x hx)
  have one : ∀ r ∈ records, (U ∩ lo r).card*(U ∩ hi r).card ≤ U.card*T := by
    intro r hr
    by_cases h : (U ∩ lo r).Nonempty
    · exact Nat.mul_le_mul (card_le_card inter_subset_left) (deny r hr h)
    · simp [not_nonempty_iff_eq_empty.mp h]
  have fd : fw.card ≤ records.card*(U.card*T) := by
    refine le_trans card_biUnion_le ?_
    simpa [card_product] using (sum_le_card_nsmul records
      (fun r => (U ∩ lo r).card*(U ∩ hi r).card) (U.card*T) one)
  have rd : bw.card ≤ records.card*(U.card*T) := by
    refine le_trans card_biUnion_le ?_
    simpa [card_product,Nat.mul_comm] using (sum_le_card_nsmul records
      (fun r => (U ∩ lo r).card*(U ∩ hi r).card) (U.card*T) one)
  have sz := (card_le_card sub).trans
    ((card_union_le _ _).trans (Nat.add_le_add_right (card_union_le _ _) _))
  rw [card_product] at sz
  have wrong : U.card*U.card ≤ U.card*(B+2*records.card*T) := by
    calc U.card*U.card ≤ bad.card+fw.card+bw.card := sz
         _ ≤ U.card*B+records.card*(U.card*T)+records.card*(U.card*T) :=
            Nat.add_le_add (Nat.add_le_add bd fd) rd
         _ = _ := by ring
  exact (not_lt_of_ge wrong) (Nat.mul_lt_mul_of_pos_left big (by omega))

/-- The selected sequence spells out the triangular property: every later
cell is in the high set of this precise earlier record. -/
def Tri (lo hi : R → Finset X) : List (X × R) → Prop
  | [] => True
  | (x,r)::tail => x ∈ lo r ∧ (∀ yr ∈ tail, yr.1 ∈ hi r) ∧ Tri lo hi tail

def need (B C : ℕ) : ℕ → ℕ
  | 0 => 0
  | d+1 => B+2*C*need B C d

/-- Iterate on the ENTIRE surviving high population. The relation cover
and near-ball bound are ambient; inputs do not supply a selected chain. -/
theorem select (W : Finset X) (records : Finset R) (lo hi : R → Finset X)
    (near : X → Finset X) (B : ℕ)
    (hnear : ∀ x ∈ W, (near x).card ≤ B)
    (cover : ∀ x ∈ W, ∀ y ∈ W, y ∉ near x →
       ∃ r ∈ records, (x ∈ lo r ∧ y ∈ hi r) ∨ (y ∈ lo r ∧ x ∈ hi r))
    (disj : ∀ r ∈ records, Disjoint (lo r) (hi r))
    (U : Finset X) (sub : U ⊆ W) (d : ℕ)
    (big : need B records.card d < U.card) :
    ∃ xs : List (X × R), xs.length=d ∧ Tri lo hi xs ∧
      (∀ xr ∈ xs, xr.1 ∈ U ∧ xr.2 ∈ records) ∧ (xs.map Prod.fst).Nodup := by
  induction d generalizing U with
  | zero => exact ⟨[],rfl,trivial,by simp,by simp⟩
  | succ d ih =>
    obtain ⟨r,hr,⟨x,hx⟩,hh⟩ := exists_split U records lo hi near B (need B records.card d)
      (fun v hv => hnear v (sub hv))
      (fun v hv u hu => cover v (sub hv) u (sub hu)) big
    obtain ⟨xs,hn,ht,hin,hd⟩ := ih (U ∩ hi r) (Finset.inter_subset_left.trans sub) hh
    have H : ∀ z ∈ xs, z.1 ∈ U ∩ hi r := fun z hz => (hin z hz).1
    refine ⟨(x,r)::xs, by simp [hn], ⟨(mem_inter.mp hx).2,
      fun z hz => (mem_inter.mp (H z hz)).2,ht⟩, ?_, ?_⟩
    · intro z hz
      rcases List.mem_cons.mp hz with he|he
      · subst z; exact ⟨(mem_inter.mp hx).1,hr⟩
      · exact ⟨(mem_inter.mp (H z he)).1,(hin z he).2⟩
    · simp only [List.map_cons,List.nodup_cons]
      refine ⟨?_,hd⟩
      intro hxmap
      obtain ⟨z,hz,he⟩ := List.mem_map.mp hxmap
      exact Finset.disjoint_left.mp (disj r hr) (mem_inter.mp hx).2
        (he ▸ (mem_inter.mp (H z hz)).2)

#print axioms exists_split
#print axioms select
end SlopesRecordSelection

