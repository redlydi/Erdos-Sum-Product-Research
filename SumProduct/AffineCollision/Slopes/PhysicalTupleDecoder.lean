import SumProduct.AffineCollision.Slopes.TriangularMass
import Mathlib.Algebra.BigOperators.Group.Finset.Basic
import Mathlib.Algebra.BigOperators.Fin
import Mathlib.Data.List.OfFn

/-! No change from lists to sets of numeric labels: the tuple position and
its physical cell member are retained. The generic checked triangular
decoder is applied before passage to finite Fourier product coordinates. -/

namespace AffineCollision.SlopesPhysicalTupleDecoder

open scoped BigOperators

variable {X G : Type} [DecidableEq X] [DecidableEq G] [AddCommGroup G]

def physicalWords : List (Finset X) → Finset (List X)
  | [] => {[]}
  | S :: rows => S.biUnion (fun x => (physicalWords rows).image (List.cons x))

theorem mem_physicalWords {xs : List X} {rows : List (Finset X)} :
    xs ∈ physicalWords rows ↔ List.Forall₂ (fun x S => x ∈ S) xs rows := by
  induction rows generalizing xs with
  | nil => simp [physicalWords]
  | cons S rows ih =>
    cases xs with
    | nil => simp [physicalWords]
    | cons x xs =>
      simp [physicalWords, ih]

def weight (v : X → G) (xs : List X) : G := (xs.map v).sum

theorem fiber_card_eq_ways (v : X → G) (t : G) (rows : List (Finset X)) :
    ((physicalWords rows).filter (fun x => weight v x = t)).card =
      SlopesTriangularMass.ways (0:G) (fun u x => u - v x)
        (rows.map Finset.toList) t := by
  classical
  induction rows generalizing t with
  | nil =>
    by_cases h : t = 0 <;> simp [physicalWords, Finset.filter_singleton, weight, SlopesTriangularMass.ways, h, eq_comm]
  | cons S rows ih =>
    have hfilter : ((physicalWords (S :: rows)).filter (fun x => weight v x = t)) =
        S.biUnion (fun x => ((physicalWords rows).filter
          (fun y => weight v y = t - v x)).image (List.cons x)) := by
      ext w
      simp only [physicalWords, Finset.mem_filter, Finset.mem_biUnion, Finset.mem_image]
      constructor
      · rintro ⟨⟨x, hx, y, hy, rfl⟩, ht⟩
        refine ⟨x, hx, y, ⟨hy, ?_⟩, rfl⟩
        change v x + weight v y = t at ht
        exact eq_sub_iff_add_eq.mpr (by simpa [add_comm] using ht)
      · rintro ⟨x, hx, y, ⟨hy, hyt⟩, rfl⟩
        refine ⟨⟨x, hx, y, hy, rfl⟩, ?_⟩
        change v x + weight v y = t
        simpa [add_comm] using eq_sub_iff_add_eq.mp hyt
    have hdis : (↑S : Set X).PairwiseDisjoint (fun x => ((physicalWords rows).filter
          (fun y => weight v y = t - v x)).image (List.cons x)) := by
      intro x _ y _ hne
      apply Finset.disjoint_left.mpr
      intro w hwx hwy
      obtain ⟨xs, _, rfl⟩ := Finset.mem_image.mp hwx
      obtain ⟨ys, _, h⟩ := Finset.mem_image.mp hwy
      exact hne (List.cons.inj h).1.symm
    rw [hfilter, Finset.card_biUnion hdis]
    simp only [List.map_cons, SlopesTriangularMass.ways]
    rw [Finset.sum_map_toList]
    apply Finset.sum_congr rfl
    intro x _
    have hinj : Function.Injective (List.cons x) := fun _ _ h => (List.cons.inj h).2
    rw [Finset.card_image_of_injective _ hinj, ih]

theorem ofFn_mem (d : ℕ) (rows : Fin d → Finset X) (x : Fin d → X)
    (hx : ∀ i, x i ∈ rows i) : List.ofFn x ∈ physicalWords (List.ofFn rows) := by
  rw [mem_physicalWords]
  induction d with
  | zero => simp
  | succ d ih =>
    rw [List.ofFn_succ, List.ofFn_succ]
    exact .cons (hx 0) (ih (fun i => rows i.succ) (fun i => x i.succ) (fun i => hx i.succ))

omit [DecidableEq X] [DecidableEq G] in
theorem weight_ofFn (v : X → G) (d : ℕ) (x : Fin d → X) :
    weight v (List.ofFn x) = ∑ i, v (x i) := by
  induction d with
  | zero => simp [weight]
  | succ d ih =>
    rw [List.ofFn_succ, Fin.sum_univ_succ]
    change v (x 0) + weight v (List.ofFn (fun i => x i.succ)) =
      v (x 0) + ∑ i : Fin d, v (x i.succ)
    rw [ih]

theorem tuple_fiber_le_ways (v : X → G) (d : ℕ) (rows : Fin d → Finset X) (t : G) :
    ((Finset.univ : Finset (∀ i, ↑(rows i))).filter
      (fun x => (∑ i, v (x i).val) = t)).card ≤
      SlopesTriangularMass.ways (0:G) (fun u x => u - v x)
        ((List.ofFn rows).map Finset.toList) t := by
  classical
  rw [← fiber_card_eq_ways v t]
  apply Finset.card_le_card_of_injOn (fun x : ∀ i, ↑(rows i) => List.ofFn (fun i => (x i).val))
  · intro x hx
    refine Finset.mem_filter.mpr ⟨ofFn_mem d rows _ (fun i => (x i).property), ?_⟩
    rw [weight_ofFn]
    exact (Finset.mem_filter.mp hx).2
  · intro x _ y _ hxy
    funext i
    exact Subtype.ext (congrFun (List.ofFn_injective hxy) i)

end AffineCollision.SlopesPhysicalTupleDecoder

#print axioms AffineCollision.SlopesPhysicalTupleDecoder.fiber_card_eq_ways
#print axioms AffineCollision.SlopesPhysicalTupleDecoder.tuple_fiber_le_ways
