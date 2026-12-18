import Mathlib.Algebra.BigOperators.Ring.Finset
import Mathlib.Data.Finset.Powerset
import Mathlib.Data.Fintype.Pi
import Mathlib.Algebra.Order.Group.Abs
import Mathlib.Algebra.Order.Group.Int
import Mathlib.Algebra.Order.BigOperators.Ring.Finset
import Mathlib.Algebra.Order.Ring.Nat
import Mathlib.Data.Fintype.BigOperators

/-! The precise block-exception argument for Qiu v11 coarse keys. No
per-position predictor, spectral assumption, or arithmetic estimate is used.
The single local interface is the implication from block agreement to equal
next key, for representatives belonging to the same parent. -/

namespace Dot3AC.SlopesBlockNear
open Finset
open scoped BigOperators

variable {X I Key : Type*} [DecidableEq I]

def slopeVal (h k : X → I → ℤ) (x : X) (i : I) : ℤ :=
  h x i - k x i

def exceptional (block : Finset I) (h k : X → I → ℤ) (width : I → ℤ)
    (ref x : X) : Finset I :=
  block.filter fun i =>
    2 * (width i - 1) < |slopeVal h k x i - slopeVal h k ref i|

def near (U : Finset X) (block : Finset I) (h k : X → I → ℤ) (width : I → ℤ)
    (q : ℕ) (ref : X) : Finset X :=
  U.filter fun x => (exceptional block h k width ref x).card ≤ q

def exactCode (h k : X → I → ℤ) (L : Finset I) (x : X) :
    (↑L : Type _) → ℤ × ℤ :=
  fun i => (h x i, k x i)

theorem agree_of_same_exception_code
    (block : Finset I) (h k : X → I → ℤ) (width : I → ℤ)
    (hw : ∀ i ∈ block, 1 ≤ width i) (ref x y : X) (L : Finset I)
    (hx : exceptional block h k width ref x = L)
    (hy : exceptional block h k width ref y = L)
    (hcode : exactCode h k L x = exactCode h k L y) :
    ∀ i ∈ block, |slopeVal h k x i - slopeVal h k y i| ≤ 4 * (width i - 1) := by
  intro i hi
  by_cases hL : i ∈ L
  · have hc := congrFun hcode ⟨i,hL⟩
    have hh : h x i = h y i := congrArg Prod.fst hc
    have hk : k x i = k y i := congrArg Prod.snd hc
    have hn := hw i hi
    simp [slopeVal, hh, hk]
    omega
  · have ax : |slopeVal h k x i - slopeVal h k ref i| ≤ 2 * (width i - 1) := by
      apply le_of_not_gt
      intro hx'
      exact hL (hx ▸ Finset.mem_filter.mpr ⟨hi,hx'⟩)
    have ay : |slopeVal h k y i - slopeVal h k ref i| ≤ 2 * (width i - 1) := by
      apply le_of_not_gt
      intro hy'
      exact hL (hy ▸ Finset.mem_filter.mpr ⟨hi,hy'⟩)
    have H := abs_sub_le (slopeVal h k x i) (slopeVal h k ref i) (slopeVal h k y i)
    rw [abs_sub_comm (slopeVal h k ref i) (slopeVal h k y i)] at H
    omega

/-- Fixed exceptional positions carry only their exact valuation pairs.
No codes are allocated to the remaining positions. -/
theorem exception_fiber_card
    (U : Finset X) (block : Finset I) (h k : X → I → ℤ) (width : I → ℤ)
    (hw : ∀ i ∈ block, 1 ≤ width i) (ref : X) (L : Finset I) (hL : L ⊆ block)
    (key : X → Key) (hkey : Set.InjOn key (U : Set X))
    (hstep : ∀ x ∈ U, ∀ y ∈ U,
      (∀ i ∈ block, |slopeVal h k x i - slopeVal h k y i| ≤ 4 * (width i - 1)) →
      key x = key y)
    (V : I → Finset (ℤ × ℤ)) (K : ℕ)
    (hV : ∀ x ∈ U, ∀ i ∈ block, (h x i, k x i) ∈ V i)
    (hK : ∀ i ∈ block, (V i).card ≤ K) :
    (U.filter fun x => exceptional block h k width ref x = L).card ≤ K^L.card := by
  classical
  let W := U.filter fun x => exceptional block h k width ref x = L
  have hi : Set.InjOn (exactCode h k L) (W : Set X) := by
    intro x hx y hy he
    obtain ⟨hx',he₁⟩ := Finset.mem_filter.mp hx
    obtain ⟨hy',he₂⟩ := Finset.mem_filter.mp hy
    exact hkey hx' hy' (hstep x hx' y hy'
      (agree_of_same_exception_code block h k width hw ref x y L he₁ he₂ he))
  calc
    W.card = (W.image (exactCode h k L)).card := (Finset.card_image_of_injOn hi).symm
    _ ≤ (Fintype.piFinset (fun i : L => V i)).card := by
      apply Finset.card_le_card
      intro code hcode
      obtain ⟨x,hx,rfl⟩ := Finset.mem_image.mp hcode
      apply Fintype.mem_piFinset.mpr
      intro i
      exact hV x (Finset.mem_filter.mp hx).1 i (hL i.property)
    _ = ∏ i : L, (V i).card := Fintype.card_piFinset _
    _ ≤ K^L.card := by
      calc
        (∏ i : L, (V i).card) ≤ ∏ _i : L, K := by
          exact Finset.prod_le_prod (fun _ _ => Nat.zero_le _) (fun i _ => hK i (hL i.property))
        _ = K^L.card := by simp

/-- Exact near-ball count, including (w_i=1). This removes the
near-ball premise of the existing finite record-selection module. -/
theorem near_card_le
    (U : Finset X) (block : Finset I) (h k : X → I → ℤ) (width : I → ℤ)
    (hw : ∀ i ∈ block, 1 ≤ width i) (ref : X) (q : ℕ)
    (key : X → Key) (hkey : Set.InjOn key (U : Set X))
    (hstep : ∀ x ∈ U, ∀ y ∈ U,
      (∀ i ∈ block, |slopeVal h k x i - slopeVal h k y i| ≤ 4 * (width i - 1)) →
      key x = key y)
    (V : I → Finset (ℤ × ℤ)) (K : ℕ)
    (hV : ∀ x ∈ U, ∀ i ∈ block, (h x i, k x i) ∈ V i)
    (hK : ∀ i ∈ block, (V i).card ≤ K) :
    (near U block h k width q ref).card ≤
      ∑ j ∈ Finset.range (q+1), (block.card.choose j) * K^j := by
  classical
  let fiber := fun L : Finset I => U.filter fun x => exceptional block h k width ref x = L
  let cover := (Finset.range (q+1)).biUnion fun j =>
    (block.powersetCard j).biUnion fiber
  have sub : near U block h k width q ref ⊆ cover := by
    intro x hx
    obtain ⟨hx',hxq⟩ := Finset.mem_filter.mp hx
    let L := exceptional block h k width ref x
    have hL : L ⊆ block := Finset.filter_subset _ _
    apply Finset.mem_biUnion.mpr
    refine ⟨L.card, Finset.mem_range.mpr (Nat.lt_succ_iff.mpr hxq), ?_⟩
    exact Finset.mem_biUnion.mpr
      ⟨L, Finset.mem_powersetCard.mpr ⟨hL,rfl⟩, Finset.mem_filter.mpr ⟨hx',rfl⟩⟩
  apply (Finset.card_le_card sub).trans
  apply Finset.card_biUnion_le.trans
  apply Finset.sum_le_sum
  intro j _
  apply Finset.card_biUnion_le.trans
  calc
    (∑ L ∈ block.powersetCard j, (fiber L).card) ≤ ∑ _L ∈ block.powersetCard j, K^j := by
      apply Finset.sum_le_sum
      intro L hL
      obtain ⟨hsub,hcard⟩ := Finset.mem_powersetCard.mp hL
      rw [← hcard]
      exact exception_fiber_card U block h k width hw ref L hsub key hkey hstep V K hV hK
    _ = block.card.choose j * K^j := by simp [nsmul_eq_mul]

end Dot3AC.SlopesBlockNear

#print axioms Dot3AC.SlopesBlockNear.agree_of_same_exception_code
#print axioms Dot3AC.SlopesBlockNear.exception_fiber_card
#print axioms Dot3AC.SlopesBlockNear.near_card_le
