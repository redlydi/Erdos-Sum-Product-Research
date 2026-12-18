import V9
import Mathlib.Data.Fintype.BigOperators

/-! Native cumulative block-prefixKey tree and exact valuation fibers.
The tree uses only the actual Qiu table certificate; no Markov or
probabilistic independence assumption is placed on its signal. -/

open scoped BigOperators Classical
open Finset
open Erdos52 Erdos52.Refine Erdos52.Congruence Erdos52.Sample Erdos52.Digits

namespace AffineCollision.QiuV11.NativeTree

noncomputable section

def fiber {A B : Type*} (X : Finset A) (f : A → B) (v : B) : Finset A :=
  X.filter (fun x => f x = v)

def pieces {A B : Type*} (X : Finset A) (f : A → B) : Finset (Finset A) :=
  (X.image f).image (fiber X f)

lemma mem_fiber {A B : Type*} {X : Finset A} {f : A → B} {x : A} {v : B} :
    x ∈ fiber X f v ↔ x ∈ X ∧ f x = v := Finset.mem_filter

lemma mem_pieces {A B : Type*} {X : Finset A} {f : A → B} {Y : Finset A} :
    Y ∈ pieces X f ↔ ∃ x ∈ X, fiber X f (f x) = Y := by
  constructor
  · intro hY
    obtain ⟨v,hv,rfl⟩ := Finset.mem_image.mp hY
    obtain ⟨x,hx,rfl⟩ := Finset.mem_image.mp hv
    exact ⟨x,hx,rfl⟩
  · rintro ⟨x,hx,rfl⟩
    exact Finset.mem_image.mpr ⟨f x,Finset.mem_image_of_mem f hx,rfl⟩

lemma pieces_subset {A B : Type*} {X Y : Finset A} {f : A → B}
    (hY : Y ∈ pieces X f) : Y ⊆ X := by
  obtain ⟨x,hx,rfl⟩ := mem_pieces.mp hY
  exact Finset.filter_subset _ _

lemma pieces_nonempty {A B : Type*} {X Y : Finset A} {f : A → B}
    (hY : Y ∈ pieces X f) : Y.Nonempty := by
  obtain ⟨x,hx,rfl⟩ := mem_pieces.mp hY
  exact ⟨x,mem_fiber.mpr ⟨hx,rfl⟩⟩

lemma pieces_sum {A B M : Type*} [AddCommMonoid M] (X : Finset A) (f : A → B)
    (z : A → M) : (∑ Y ∈ pieces X f, ∑ x ∈ Y, z x) = ∑ x ∈ X, z x := by
  unfold pieces
  rw [Finset.sum_image]
  · exact Finset.sum_fiberwise_of_maps_to (fun x hx => Finset.mem_image_of_mem f hx) z
  · intro u hu v _hv h
    obtain ⟨x,hx,rfl⟩ := Finset.mem_image.mp hu
    have hh : x ∈ fiber X f v := h ▸ (mem_fiber.mpr ⟨hx,rfl⟩)
    exact (mem_fiber.mp hh).2

lemma pieces_card {A B : Type*} (X : Finset A) (f : A → B) :
    (pieces X f).card ≤ (X.image f).card := Finset.card_image_le

lemma pieces_card_refine {A B C : Type*} (X : Finset A) (f : A → B) (g : A → C)
    (href : ∀ x ∈ X, ∀ y ∈ X, f x = f y → g x = g y) :
    (pieces X g).card ≤ (pieces X f).card := by
  let F (A' : Finset A) := if h : A'.Nonempty then fiber X g (g h.choose) else ∅
  apply Finset.card_le_card_of_surjOn F
  intro Y hY
  obtain ⟨x,hx,rfl⟩ := mem_pieces.mp hY
  let Z := fiber X f (f x)
  have hZ : Z ∈ pieces X f := mem_pieces.mpr ⟨x,hx,rfl⟩
  have hn := pieces_nonempty hZ
  have hc : hn.choose ∈ X ∧ f hn.choose = f x := mem_fiber.mp hn.choose_spec
  refine ⟨Z,hZ,?_⟩
  rw [show F Z = fiber X g (g hn.choose) by simp only [F,dite_eq_left hn]]
  rw [href _ hc.1 x hx hc.2]

lemma piece_of_piece {A B C : Type*} {X Y Z : Finset A} {f : A → B} {g : A → C}
    (href : ∀ x ∈ X, ∀ y ∈ X, f x = f y → g x = g y)
    (hY : Y ∈ pieces X g) (hZ : Z ∈ pieces Y f) : Z ∈ pieces X f := by
  obtain ⟨y,hy,rfl⟩ := mem_pieces.mp hY
  obtain ⟨z,hz,rfl⟩ := mem_pieces.mp hZ
  have hzf := mem_fiber.mp hz
  refine mem_pieces.mpr ⟨z,hzf.1,?_⟩
  ext x
  simp only [mem_fiber]
  exact ⟨fun h => ⟨⟨h.1,(href x h.1 z hzf.1 h.2).trans hzf.2⟩,h.2⟩,
    fun h => ⟨h.1.1,h.2⟩⟩

def prefixKey (H : Sample.Table) (j : ℕ) (x : ℚ) : Fin (j+1) → ℕ :=
  fun i => H.key i x

lemma prefix_last {H : Sample.Table} {j : ℕ} {x y : ℚ}
    (h : prefixKey H j x = prefixKey H j y) : H.key j x = H.key j y :=
  congrFun h ⟨j, by omega⟩

lemma prefix_prev {H : Sample.Table} {j : ℕ} {x y : ℚ}
    (h : prefixKey H (j+1) x = prefixKey H (j+1) y) : prefixKey H j x = prefixKey H j y := by
  funext k
  exact congrFun h ⟨k,by omega⟩

lemma prefix_next {H : Sample.Table} {j : ℕ} {x y : ℚ}
    (h : prefixKey H j x = prefixKey H j y) (hk : H.key (j+1) x = H.key (j+1) y) :
    prefixKey H (j+1) x = prefixKey H (j+1) y := by
  funext k
  by_cases hk' : (k : ℕ) ≤ j
  · exact congrFun h ⟨k,by omega⟩
  · have hlast : (k : ℕ) = j+1 := by omega
    simpa only [prefixKey,hlast] using hk

def Good (H : Sample.Table) (F : Finset ℚ) (j : ℕ) (X : Finset ℚ) : Prop :=
  X ∈ pieces F (prefixKey H j)

def children (H : Sample.Table) (j : ℕ) (X : Finset ℚ) : Finset (Finset ℚ) :=
  pieces X (prefixKey H (j+1))

lemma root_good {H : Sample.Table} {F : Finset ℚ} {Δ : ℚ → Plane}
    {d t : ℕ} {C c : ℝ} (hv : H.Valid Δ F d t C c) (hF : F.Nonempty) : Good H F 0 F := by
  obtain ⟨x,hx⟩ := hF
  refine mem_pieces.mpr ⟨x,hx,?_⟩
  ext y
  refine ⟨fun hy => (mem_fiber.mp hy).1,fun hy => mem_fiber.mpr ⟨hy,?_⟩⟩
  funext i
  have hi : (i : ℕ) = 0 := by omega
  simpa only [prefixKey,hi] using hv.start y hy x hx

lemma child_good {H : Sample.Table} {F X Y : Finset ℚ} {j : ℕ}
    (hX : Good H F j X) (hY : Y ∈ children H j X) : Good H F (j+1) Y :=
  piece_of_piece (fun _ _ _ _ h => prefix_prev h) hX hY

lemma norm_end_le_one {H : Sample.Table} {F X : Finset ℚ} {Δ : ℚ → Plane}
    {d t : ℕ} {C c : ℝ} (hv : H.Valid Δ F d t C c) (hX : Good H F d X)
    (z : ℚ → ℂ) (hz : ∀ x ∈ F, ‖z x‖ ≤ 1) : ‖∑ x ∈ X, z x‖ ≤ 1 := by
  obtain ⟨x,hx,rfl⟩ := mem_pieces.mp hX
  have he : fiber F (prefixKey H d) (prefixKey H d x) = {x} := by
    ext y
    rw [mem_fiber,Finset.mem_singleton]
    exact ⟨fun hy => hv.finish hy.1 hx (prefix_last hy.2),fun h => by subst y; exact ⟨hx,rfl⟩⟩
  simpa only [he,Finset.sum_singleton] using hz x hx

lemma norm_children {H : Sample.Table} (j : ℕ) (X : Finset ℚ) (z : ℚ → ℂ) :
    ‖∑ x ∈ X, z x‖ ≤ ∑ Y ∈ children H j X, ‖∑ y ∈ Y, z y‖ := by
  rw [← pieces_sum X (prefixKey H (j+1)) z]
  exact norm_sum_le _ _

def profile (H : Sample.Table) (Δ : ℚ → Plane) (j : ℕ) (x : ℚ) :
    ↥(H.block j) → ℤ × ℤ := fun i => reading Δ (H.row i).p x

def exactCells (H : Sample.Table) (Δ : ℚ → Plane) (j : ℕ) (X : Finset ℚ) :
    Finset (Finset ℚ) := pieces X (profile H Δ j)

lemma exact_refines_child {H : Sample.Table} {F X : Finset ℚ} {Δ : ℚ → Plane}
    {d t j : ℕ} {C c : ℝ} (hv : H.Valid Δ F d t C c) (hj : j < d)
    (hX : Good H F j X) (hpos : Positive F) (hfit : ∀ x ∈ F, Fit Δ x) :
    ∀ x ∈ X, ∀ y ∈ X, profile H Δ j x = profile H Δ j y →
      prefixKey H (j+1) x = prefixKey H (j+1) y := by
  intro x hx y hy he
  obtain ⟨r,hr,rfl⟩ := mem_pieces.mp hX
  have hx' := mem_fiber.mp hx
  have hy' := mem_fiber.mp hy
  have hxy := hx'.2.trans hy'.2.symm
  refine prefix_next hxy (hv.step j hj x hx'.1 y hy'.1 (prefix_last hxy) ?_)
  intro l hl
  have he' : reading Δ (H.row l).p x = reading Δ (H.row l).p y :=
    congrFun he ⟨l,hl⟩
  have hentry := Sample.Table.equal_entry (H := H) (hpos x hx'.1) (hfit x hx'.1)
    (hpos y hy'.1) (hfit y hy'.1) he'
  rw [hentry,sub_self,abs_zero]
  have hwidth := Sample.Table.width_pos (H.row l)
  omega

lemma child_arity {H : Sample.Table} {F X : Finset ℚ} {Δ : ℚ → Plane}
    {d t j : ℕ} {C c : ℝ} (hv : H.Valid Δ F d t C c) (hj : j < d)
    (hX : Good H F j X) (hpos : Positive F) (hfit : ∀ x ∈ F, Fit Δ x) :
    (children H j X).card ≤ (exactCells H Δ j X).card :=
  pieces_card_refine X (profile H Δ j) (prefixKey H (j+1)) (exact_refines_child hv hj hX hpos hfit)

lemma child_cell_is_parent_cell {H : Sample.Table} {F X Y Z : Finset ℚ} {Δ : ℚ → Plane}
    {d t j : ℕ} {C c : ℝ} (hv : H.Valid Δ F d t C c) (hj : j < d)
    (hX : Good H F j X) (hpos : Positive F) (hfit : ∀ x ∈ F, Fit Δ x)
    (hY : Y ∈ children H j X) (hZ : Z ∈ exactCells H Δ j Y) :
    Z ∈ exactCells H Δ j X :=
  piece_of_piece (exact_refines_child hv hj hX hpos hfit) hY hZ

set_option maxHeartbeats 600000 in
lemma exact_cell_arity {H : Sample.Table} {F X : Finset ℚ} {Δ : ℚ → Plane}
    {d j K : ℕ} (hj : j < d) (hX : X ⊆ F) (hl : H.Limited Δ F d K) :
    (exactCells H Δ j X).card ≤ K ^ (H.block j).card := by
  let _ : DecidableEq (↥(H.block j) → ℤ × ℤ) := Classical.decEq _
  let V (i : ↥(H.block j)) := F.image (reading Δ (H.row i).p)
  have hine : X.image (profile H Δ j) ⊆ Fintype.piFinset V := by
    intro f hf
    obtain ⟨x,hx,rfl⟩ := Finset.mem_image.mp hf
    exact Fintype.mem_piFinset.mpr (fun i => Finset.mem_image_of_mem _ (hX hx))
  have hcap (i : ↥(H.block j)) : (V i).card ≤ K := by
    exact hl i (Finset.mem_biUnion.mpr ⟨j, Finset.mem_range.mpr hj, i.property⟩)
  have hc : (Fintype.piFinset V).card ≤ K ^ (H.block j).card := by
    rw [Fintype.card_piFinset]
    calc
      _ ≤ ∏ _i : ↥(H.block j), K := Finset.prod_le_prod (fun i _ => hcap i)
      _ = _ := by simp
  exact (pieces_card X (profile H Δ j)).trans ((Finset.card_le_card hine).trans hc)

lemma exact_cell_member_reading {H : Sample.Table} {X Z : Finset ℚ} {Δ : ℚ → Plane} {j : ℕ}
    (hZ : Z ∈ exactCells H Δ j X) :
    ∃ r ∈ Z, ∀ x ∈ Z, ∀ i ∈ H.block j, reading Δ (H.row i).p x = reading Δ (H.row i).p r := by
  obtain ⟨r,hr,rfl⟩ := mem_pieces.mp hZ
  refine ⟨r,mem_fiber.mpr ⟨hr,rfl⟩,?_⟩
  intro x hx i hi
  exact congrFun (mem_fiber.mp hx).2 ⟨i,hi⟩

#print axioms root_good
#print axioms child_good
#print axioms norm_end_le_one
#print axioms exact_refines_child
#print axioms exact_cell_arity

end
end AffineCollision.QiuV11.NativeTree
