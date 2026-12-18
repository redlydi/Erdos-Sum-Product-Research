
import SumProduct.Reduction.SmoothingGroupMoves
import SumProduct.Statements
import Mathlib.Algebra.Group.Subgroup.Basic

/-! Arithmetic specialization of the two common counted groups. The
positive multiplication law lives in a genuine subgroup of rational
units, so every retained noise atom has positive rational value. -/
noncomputable section
namespace AffineCollision.Smoothing.IID
open Finset
open scoped BigOperators

def posQUnits : Subgroup ℚˣ where
  carrier := {u | 0 < (u : ℚ)}
  one_mem' := by change (0:ℚ)<1; norm_num
  mul_mem' := by
    intro x y hx hy
    change (0:ℚ)<(x:ℚ) at hx
    change (0:ℚ)<(y:ℚ) at hy
    change (0:ℚ)<(x:ℚ)*(y:ℚ)
    exact mul_pos hx hy
  inv_mem' := by
    intro x hx
    change 0<((x⁻¹ : ℚˣ) : ℚ)
    rw [Units.val_inv_eq_inv_val]
    exact inv_pos.mpr hx

abbrev PQ := Additive posQUnits

def posQValue (a : PQ) : ℚ := ((a.toMul : ℚˣ) : ℚ)

theorem posQValue_inj : Function.Injective posQValue := by
  intro a b h
  exact congrArg Additive.ofMul (Subtype.ext (Units.ext h))

theorem posQValue_pos (a : PQ) : 0<posQValue a := a.toMul.2

@[simp] theorem posQValue_add (a b : PQ) :
    posQValue (a+b)=posQValue a*posQValue b := rfl

@[simp] theorem posQValue_sub (a b : PQ) :
    posQValue (a-b)=posQValue a/posQValue b := by
  rw [sub_eq_add_neg,posQValue_add,div_eq_mul_inv]
  congr 1
  exact Units.val_inv_eq_inv_val (b.toMul : ℚˣ)

def posQ (x : ℚ) (hx : 0<x) : PQ :=
  Additive.ofMul ⟨Units.mk0 x hx.ne',hx⟩

@[simp] theorem posQValue_posQ (x : ℚ) (hx : 0<x) : posQValue (posQ x hx)=x := rfl

def positiveRatCount (c : PQ → ℕ) (x : ℚ) : ℕ :=
  if h : 0<x then c (posQ x h) else 0

@[simp] theorem positiveRatCount_value (c : PQ → ℕ) (x : PQ) :
    positiveRatCount c (posQValue x)=c x := by
  rw [positiveRatCount,dite_eq_left (posQValue_pos x)]
  congr 1
  exact posQValue_inj (posQValue_posQ _ _)

/-- Convert a genuine common counted positive-unit law to one genuine
positive rational board. Its simultaneous support and total are exact. -/
theorem exists_positive_count_board (U : Finset PQ) (c : PQ → ℕ)
    (hz : ∀ z∉U, c z=0) :
    ∃ Z : Finset ℚ, Z.card=(∑ z ∈ U, c z) ∧ (∀ z∈Z, 0<z) ∧
      ∀ a : PQ, (∑ z ∈ U, min (c z) (c (z+a))) ≤
        (Z.filter fun z => z*posQValue a∈Z).card := by
  classical
  let V := U.image posQValue
  let C := positiveRatCount c
  have hp (z) (hz : z∈V) : 0<z := by
    obtain ⟨u,_,rfl⟩ := Finset.mem_image.mp hz
    exact posQValue_pos u
  have hC (z) (hV : z∉V) : C z=0 := by
    unfold C positiveRatCount
    split_ifs with h
    · apply hz
      intro hh
      exact hV (Finset.mem_image.mpr ⟨posQ z h,hh,rfl⟩)
    · rfl
  obtain ⟨D,_,hD,hDpos,hret⟩ := AffineCollision.MultiplicityCounts.exists_mul_count_noise V C hp hC
  let Z := AffineCollision.MultiplicityCounts.countEncode V C (fun q => q.1*D^q.2)
  have he (f : ℚ → ℕ) : ∑ z ∈ V, f z=∑ u ∈ U, f (posQValue u) :=
    Finset.sum_image (fun _ _ _ _ h => posQValue_inj h)
  have hZ : Z.card=(∑ z∈U,c z) := by
    rw [show Z.card=_ from hD,he C]
    simp [C]
  refine ⟨Z,hZ,hDpos,?_⟩
  intro a
  have h := hret (posQValue a)
  change (∑ z ∈ V, min (C z) (C (z*posQValue a))) ≤ _ at h
  rw [he] at h
  simpa only [C,← posQValue_add,positiveRatCount_value] using h

/-- All edge and label types are physical finite subtypes, not ambient
full products. Equal label implies equality of the original operations
and availability of the indicated real first-coordinate moves. -/
structure RationalSparseGraph (A : Finset ℚ) (T : ℝ) (i : ℕ) where
  E : Finset (Edge {a // a∈A})
  sumLabels : Finset (ℚ × Edge {a // a∈A})
  prodLabels : Finset (PQ × Edge {a // a∈A})
  sLab : {e // e∈E} → {g // g∈sumLabels}
  pLab : {e // e∈E} → {g // g∈prodLabels}
  H : Finset ℚ
  R : Finset ℚ
  dense : (A.card : ℝ)^2/2 ≤ (E.card : ℝ)
  sumBudget : (sumLabels.card : ℝ) ≤ 8*Real.exp T * ((SumProduct.sumset A).card : ℝ)
  prodBudget : (prodLabels.card : ℝ) ≤ 8*Real.exp T * ((SumProduct.prodset A).card : ℝ)
  H_nonempty : H.Nonempty
  R_nonempty : R.Nonempty
  R_pos : ∀ z∈R, 0<z
  H_size : H.card≤A.card^(2*i)
  R_size : R.card≤A.card^(2*i)
  sum_move : ∀ e e', sLab e=sLab e' →
    (e.1.1 : ℚ)+(e.1.2 : ℚ)=(e'.1.1 : ℚ)+(e'.1.2 : ℚ) ∧
    (((Real.exp T)^2)⁻¹)^2*(H.card : ℝ) ≤
      ((H.filter fun z => z+((e'.1.1 : ℚ)-(e.1.1 : ℚ))∈H).card : ℝ)
  prod_move : ∀ e e', pLab e=pLab e' →
    (e.1.1 : ℚ)*(e.1.2 : ℚ)=(e'.1.1 : ℚ)*(e'.1.2 : ℚ) ∧
    (((Real.exp T)^2)⁻¹)^2*(R.card : ℝ) ≤
      ((R.filter fun z => z*((e'.1.1 : ℚ)/(e.1.1 : ℚ))∈R).card : ℝ)

theorem actual_positive_rational_sparse_graph
    (A : Finset ℚ) (hA : A.Nonempty) (hpos : ∀ a∈A, 0<a)
    (s : ℕ) (hs : 0<s) (K T : ℝ) (hK : 0<K)
    (hbudget : 4*Real.log (A.card : ℝ)/(s : ℝ) ≤ K/2)
    (hT : 0<T) (hG : 8≤Real.exp T) (hcut : K+1≤T/2) :
    ∃ t<s, ∃ i<2^t, Nonempty (RationalSparseGraph A T i) := by
  classical
  let B := {a // a∈A}
  obtain ⟨a,ha⟩ := hA
  let : Nonempty B := ⟨⟨a,ha⟩⟩
  let f : B → ℚ := Subtype.val
  let g : B → PQ := fun b => posQ (f b) (hpos b.1 b.2)
  have hf : Function.Injective f := Subtype.val_injective
  have hg (b : B) : posQValue (g b)=f b := rfl
  have hgi : Function.Injective g := fun u v h => hf (by simpa only [hg] using congrArg posQValue h)
  have hB : Fintype.card B=A.card := Fintype.card_coe A
  obtain ⟨t,ht,i,hi,w,E,hE,hC,hD⟩ :=
    actual_iid_sparse_counted_covers f g hf hgi s hs K T hK
      (by simpa only [hB] using hbudget) hT hG hcut
  obtain ⟨sc,SL,U,c,hSL,hSc,hzc,hMc,hS⟩ := actual_cover_group_moves f w E T hC
  obtain ⟨pc,PL,V,d,hPL,hPc,hzd,hMd,hP⟩ := actual_cover_group_moves g w E T hD
  obtain ⟨Z,_,hZ,hZmove⟩ := AffineCollision.MultiplicityCounts.exists_add_count_noise U c hzc
  let H := AffineCollision.MultiplicityCounts.countEncode U c (fun p => p.1+(p.2 : ℚ)*Z)
  obtain ⟨R,hR,hRpos,hRmove⟩ := exists_positive_count_board V d hzd
  have hSbudget : (E.image (edgeOut f)).card ≤ (SumProduct.sumset A).card := by
    apply Finset.card_le_card
    intro z hz
    obtain ⟨e,he,rfl⟩ := Finset.mem_image.mp hz
    exact Finset.mem_image.mpr ⟨(e.1.1,e.2.1),Finset.mem_product.mpr ⟨e.1.2,e.2.2⟩,rfl⟩
  have hhPbudget : ((E.image (edgeOut g)).image posQValue).card ≤ (SumProduct.prodset A).card := by
    apply Finset.card_le_card
    intro z hz
    obtain ⟨u,hu,rfl⟩ := Finset.mem_image.mp hz
    obtain ⟨e,he,rfl⟩ := Finset.mem_image.mp hu
    exact Finset.mem_image.mpr ⟨(e.1.1,e.2.1),Finset.mem_product.mpr ⟨e.1.2,e.2.2⟩,
      by simp [edgeOut,hg,f]⟩
  have hPbudget : (E.image (edgeOut g)).card ≤ (SumProduct.prodset A).card := by
    simpa only [Finset.card_image_of_injective _ posQValue_inj] using hhPbudget
  have hHcard : H.card=(matchingPast f w).card^2 := hZ.trans hMc
  have hRcard : R.card=(matchingPast g w).card^2 := hR.trans hMd
  have hcap (u v : ℕ) (h : u≤v^i) : u^2≤v^(2*i) := by
    rw [Nat.mul_comm 2 i,pow_mul]
    exact Nat.pow_le_pow_left h 2
  let sLab : {e // e∈E} → {j // j∈SL} := fun e => ⟨(edgeOut f e.1, sc e),hSc e⟩
  let pLab : {e // e∈E} → {j // j∈PL} := fun e => ⟨(edgeOut g e.1, pc e),hPc e⟩
  refine ⟨t,ht,i,hi,⟨⟨E,SL,PL,sLab,pLab,H,R,?_,?_,?_,?_,?_,hRpos,?_,?_,?_,?_⟩⟩⟩
  · simpa only [hB] using hE
  · exact hSL.trans (mul_le_mul_of_nonneg_left (by exact_mod_cast hSbudget) (by positivity))
  · exact hPL.trans (mul_le_mul_of_nonneg_left (by exact_mod_cast hPbudget) (by positivity))
  · exact Finset.card_pos.mp (hHcard ▸ pow_pos (matchingPast_pos f w) 2)
  · exact Finset.card_pos.mp (hRcard ▸ pow_pos (matchingPast_pos g w) 2)
  · rw [hHcard]
    exact hcap _ _ (by simpa only [hB] using matchingPast_card_le_word f hf w)
  · rw [hRcard]
    exact hcap _ _ (by simpa only [hB] using matchingPast_card_le_word g hgi w)
  · intro e e' he
    have hh := congrArg Subtype.val he
    refine ⟨congrArg Prod.fst hh,?_⟩
    have hover := hS e' e hh.symm
    rw [← hZ] at hover
    exact hover.trans (by exact_mod_cast hZmove (f e'.1.1-f e.1.1))
  · intro e e' he
    have hh := congrArg Subtype.val he
    have hProd : posQValue (edgeOut g e.1) = posQValue (edgeOut g e'.1) :=
      congrArg (fun z : PQ × Edge B => posQValue z.1) hh
    refine ⟨by simpa only [edgeOut,posQValue_add,hg,f] using hProd,?_⟩
    have hover := hP e' e hh.symm
    rw [← hR] at hover
    have hret := hRmove (g e'.1.1-g e.1.1)
    rw [posQValue_sub,hg,hg] at hret
    exact hover.trans (by exact_mod_cast hret)

end AffineCollision.Smoothing.IID
#print axioms AffineCollision.Smoothing.IID.exists_positive_count_board
#print axioms AffineCollision.Smoothing.IID.actual_positive_rational_sparse_graph

