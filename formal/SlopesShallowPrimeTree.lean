import Mathlib.Tactic

/-! The finite tree step in adaptive shallow-prime avoidance.
This formalizes the combinatorics only, not Vojta or the p-adic reduction. -/
namespace SlopeTree
open scoped BigOperators

inductive Tree (ι : Type) where
  | leaf : Tree ι
  | branch : ι → Tree ι → Tree ι → Tree ι

variable {ι : Type} [Fintype ι] [DecidableEq ι]

def leaves : Tree ι → ℕ
  | .leaf => 1
  | .branch _ x y => leaves x + leaves y

def cap (i : ι) : Tree ι → ℕ
  | .leaf => 1
  | .branch j x y => if i = j then cap i x + cap i y else max (cap i x) (cap i y)

theorem product_step (u v : ι → ℕ) (j : ι) :
    (∏ i, u i) + (∏ i, v i) ≤
      ∏ i, if i = j then u i + v i else max (u i) (v i) := by
  let R := (Finset.univ : Finset ι).erase j
  let w := fun i => max (u i) (v i)
  have hU : (∏ i ∈ R, u i) ≤ ∏ i ∈ R, w i :=
    Finset.prod_le_prod' (fun i _ => le_max_left _ _)
  have hV : (∏ i ∈ R, v i) ≤ ∏ i ∈ R, w i :=
    Finset.prod_le_prod' (fun i _ => le_max_right _ _)
  let f := fun i => if i = j then u i + v i else w i
  have hf : (∏ i ∈ R, f i) = ∏ i ∈ R, w i := by
    apply Finset.prod_congr rfl
    intro i hi
    have hij := (Finset.mem_erase.mp hi).1
    simp [f, hij]
  change _ ≤ ∏ i, f i
  rw [← Finset.mul_prod_erase Finset.univ u (Finset.mem_univ j),
      ← Finset.mul_prod_erase Finset.univ v (Finset.mem_univ j),
      ← Finset.mul_prod_erase Finset.univ f (Finset.mem_univ j)]
  change u j * (∏ i ∈ R, u i) + v j * (∏ i ∈ R, v i) ≤ f j * (∏ i ∈ R, f i)
  rw [hf]
  simp only [f, if_pos rfl, add_mul]
  exact Nat.add_le_add (Nat.mul_le_mul_left _ hU) (Nat.mul_le_mul_left _ hV)

theorem leaf_product (t : Tree ι) : leaves t ≤ ∏ i, cap i t := by
  induction t with
  | leaf => simp [leaves, cap]
  | branch j x y hx hy =>
    exact (Nat.add_le_add hx hy).trans (product_step (fun i => cap i x) (fun i => cap i y) j)

theorem exists_color [Nonempty ι] (t : Tree ι) :
    ∃ i : ι, leaves t ≤ cap i t ^ Fintype.card ι := by
  obtain ⟨i, _, hi⟩ := Finset.exists_max_image (Finset.univ : Finset ι) (fun j => cap j t) Finset.univ_nonempty
  refine ⟨i, (leaf_product t).trans ?_⟩
  simpa using Finset.prod_le_pow_card Finset.univ (fun j => cap j t) (cap i t) hi

#print axioms leaf_product
#print axioms exists_color
end SlopeTree
