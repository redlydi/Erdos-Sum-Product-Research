import SumProduct.Arithmetic.NativePrefixTree

open scoped BigOperators Classical
open Finset
open Erdos52 Erdos52.Refine Erdos52.Congruence Erdos52.Sample Erdos52.Digits

namespace AffineCollision.QiuV11.NativeTree

noncomputable section

lemma piece_key_eq {A B : Type*} {X Y : Finset A} {f : A → B} {x y : A}
    (hY : Y ∈ pieces X f) (hx : x ∈ Y) (hy : y ∈ Y) : f x = f y := by
  obtain ⟨r,hr,rfl⟩ := mem_pieces.mp hY
  exact (mem_fiber.mp hx).2.trans (mem_fiber.mp hy).2.symm

lemma next_prefix_of_agree {H : Sample.Table} {F X : Finset ℚ} {Δ : ℚ → Plane}
    {d t j : ℕ} {C c : ℝ} (hv : H.Valid Δ F d t C c) (hj : j < d)
    (hX : Good H F j X) {x y : ℚ} (hx : x ∈ X) (hy : y ∈ X) (ha : H.Agree j x y) :
    prefixKey H (j+1) x = prefixKey H (j+1) y := by
  have hxy := piece_key_eq hX hx hy
  have hs := pieces_subset hX
  exact prefix_next hxy (hv.step j hj x (hs hx) y (hs hy) (prefix_last hxy) ha)

lemma within_exact_cell {H : Sample.Table} {F X Z : Finset ℚ} {Δ : ℚ → Plane}
    {d t j : ℕ} {C c : ℝ} (hv : H.Valid Δ F d t C c) (hj : j < d)
    (hX : Good H F j X) (hZ : Z ∈ exactCells H Δ j X)
    (hpos : Positive F) (hfit : ∀ x ∈ F, Fit Δ x)
    {x y : ℚ} (hx : x ∈ Z) (hy : y ∈ Z)
    {i : ℕ} (hi : i ∈ H.block j) : Within (H.row i).P C y x := by
  have hZX := pieces_subset hZ
  have hXF := pieces_subset hX
  have hxF := hXF (hZX hx)
  have hyF := hXF (hZX hy)
  refine hv.residual j hj x hxF y hyF
    (prefix_last (piece_key_eq hX (hZX hx) (hZX hy))) ?_ i hi
  intro l hl
  have he : reading Δ (H.row l).p x = reading Δ (H.row l).p y :=
    congrFun (piece_key_eq hZ hx hy) ⟨l,hl⟩
  exact Sample.Table.equal_entry (H := H) (hpos x hxF) (hfit x hxF)
    (hpos y hyF) (hfit y hyF) he

lemma exact_members_serial {H : Sample.Table} {F X Z : Finset ℚ} {Δ : ℚ → Plane} {j : ℕ}
    (hX : Good H F j X) (hZ : Z ∈ exactCells H Δ j X)
    {x y : ℚ} (hx : x ∈ Z) (hy : y ∈ Z) :
    H.serial Δ j x = H.serial Δ j y := by
  have hs := pieces_subset hZ
  refine Prod.ext (prefix_last (piece_key_eq hX (hs hx) (hs hy))) ?_
  change H.code Δ x (H.block j) = H.code Δ y (H.block j)
  unfold Sample.Table.code
  apply Finset.image_congr
  intro l hl
  change (l, reading Δ (H.row l).p x) = (l, reading Δ (H.row l).p y)
  rw [show reading Δ (H.row l).p x = reading Δ (H.row l).p y from
    congrFun (piece_key_eq hZ hx hy) ⟨l,hl⟩]

lemma good_fixed {H : Sample.Table} {F X : Finset ℚ} {j : ℕ} (hX : Good H F j X) :
    H.Fixed X j := by
  intro x hx y hy
  exact prefix_last (piece_key_eq hX hx hy)

def heavyPieces {A B : Type*} (F : Finset A) (f : A → B) (s : ℝ) : Finset (Finset A) :=
  (pieces F f).filter (fun X => s ≤ (X.card : ℝ))

lemma heavy_pieces_card_mul {A B : Type*} (F : Finset A) (f : A → B) (s : ℝ) :
    ((heavyPieces F f s).card : ℝ) * s ≤ F.card := by
  calc
    _ = ∑ X ∈ heavyPieces F f s, s := by simp
    _ ≤ ∑ X ∈ heavyPieces F f s, (X.card:ℝ) :=
      Finset.sum_le_sum (fun X hX => (Finset.mem_filter.mp hX).2)
    _ ≤ ∑ X ∈ pieces F f, (X.card:ℝ) :=
      Finset.sum_le_sum_of_subset_of_nonneg (Finset.filter_subset _ _)
        (fun _ _ _ => by positivity)
    _ = _ := by
      simpa using pieces_sum F f (fun _ => (1:ℝ))

def blockCandidatePool (H : Sample.Table) (Δ : ℚ → Plane) (F : Finset ℚ)
    (j : ℕ) (s : ℝ) : Finset (Finset ℚ) :=
  (heavyPieces F (prefixKey H j) s).biUnion (exactCells H Δ j)

lemma exact_child_cell_in_pool {H : Sample.Table} {Δ : ℚ → Plane} {F X Y Z : Finset ℚ}
    {d t j : ℕ} {C c s : ℝ} (hv : H.Valid Δ F d t C c) (hj : j < d)
    (hX : Good H F j X) (hs : s ≤ (X.card : ℝ))
    (hpos : Positive F) (hfit : ∀ x ∈ F, Fit Δ x)
    (hY : Y ∈ children H j X) (hZ : Z ∈ exactCells H Δ j Y) :
    Z ∈ blockCandidatePool H Δ F j s :=
  Finset.mem_biUnion.mpr ⟨X,Finset.mem_filter.mpr ⟨hX,hs⟩,
    child_cell_is_parent_cell hv hj hX hpos hfit hY hZ⟩

lemma block_candidate_card {H : Sample.Table} {Δ : ℚ → Plane} {F : Finset ℚ} {d j K : ℕ}
    (hj : j < d) (hl : H.Limited Δ F d K) (s : ℝ) :
    (blockCandidatePool H Δ F j s).card ≤
      (heavyPieces F (prefixKey H j) s).card * K ^ (H.block j).card := by
  apply Finset.card_biUnion_le.trans
  calc
    _ ≤ ∑ X ∈ heavyPieces F (prefixKey H j) s, K ^ (H.block j).card :=
      Finset.sum_le_sum (fun X hx =>
        exact_cell_arity hj (pieces_subset (Finset.mem_filter.mp hx).1) hl)
    _ = _ := by simp

lemma children_eq_of_same_key {H : Sample.Table} {F X Y W : Finset ℚ} {j : ℕ}
    (hX : Good H F j X) (hY : Y ∈ children H j X) (hW : W ∈ children H j X)
    {x y : ℚ} (hx : x ∈ Y) (hy : y ∈ W) (he : H.key (j+1) x = H.key (j+1) y) :
    Y = W := by
  have hprefix := prefix_next (piece_key_eq hX (pieces_subset hY hx) (pieces_subset hW hy)) he
  obtain ⟨u,_,rfl⟩ := mem_pieces.mp hY
  obtain ⟨v,_,rfl⟩ := mem_pieces.mp hW
  rw [← (mem_fiber.mp hx).2, hprefix, (mem_fiber.mp hy).2]

theorem select_native_representatives {H : Sample.Table} {F X : Finset ℚ}
    {Δ : ℚ → Plane} {j : ℕ} (hX : Good H F j X)
    (D : Finset (Finset ℚ)) (hD : D ⊆ children H j X)
    (P : Finset ℚ → Prop)
    (hP : ∀ Y ∈ D, ∃ Z ∈ exactCells H Δ j Y, P Z) :
    ∃ A ⊆ X, A.card = D.card ∧ H.Fixed A j ∧ Set.InjOn (H.key (j+1)) (↑A : Set ℚ) ∧
      ∀ x ∈ A, ∃ Y ∈ D, ∃ Z ∈ exactCells H Δ j Y, x ∈ Z ∧ P Z := by
  choose Z hZ hprop using hP
  let rep (Y : ↥D) := (pieces_nonempty (hZ Y Y.property)).choose
  have hrep (Y : ↥D) : rep Y ∈ Z Y Y.property := (pieces_nonempty (hZ Y Y.property)).choose_spec
  have hYr (Y : ↥D) : rep Y ∈ (Y : Finset ℚ) := pieces_subset (hZ Y Y.property) (hrep Y)
  have hinj : Function.Injective (fun Y : ↥D => H.key (j+1) (rep Y)) := by
    intro Y W he
    exact Subtype.ext (children_eq_of_same_key hX (hD Y.property) (hD W.property)
      (hYr Y) (hYr W) he)
  let A := D.attach.image rep
  have hA : A ⊆ X := by
    intro x hx
    obtain ⟨Y,_,rfl⟩ := Finset.mem_image.mp hx
    exact pieces_subset (hD Y.property) (hYr Y)
  have hAcard : A.card = D.card := by
    rw [show A = D.attach.image rep by rfl,Finset.card_image_of_injective _ (fun x y h => hinj (congrArg (H.key (j+1)) h))]
    simp
  refine ⟨A,hA,hAcard,fun x hx y hy => good_fixed hX x (hA hx) y (hA hy),?_,?_⟩
  · intro x hx y hy hxy
    obtain ⟨V,_,rfl⟩ := Finset.mem_image.mp hx
    obtain ⟨W,_,rfl⟩ := Finset.mem_image.mp hy
    exact congrArg rep (hinj hxy)
  · intro x hx
    obtain ⟨Y,_,rfl⟩ := Finset.mem_image.mp hx
    exact ⟨Y,Y.property,Z Y Y.property,hZ Y Y.property,hrep Y,hprop Y Y.property⟩

#print axioms within_exact_cell
#print axioms exact_members_serial
#print axioms exact_child_cell_in_pool
#print axioms block_candidate_card
#print axioms select_native_representatives

end
end AffineCollision.QiuV11.NativeTree
