import GraphCS
import Flow
import Mathlib.Data.Fintype.BigOperators
import Mathlib.Data.Int.Interval

open Finset
open scoped Classical
noncomputable section
namespace SumProduct
variable {ι : Type*} [Fintype ι]
private abbrev Vec (ι : Type*) := ι → ℤ

/-- Ordered multiplicative energy expressed in signed prime-exponent coordinates. -/
def vectorEnergy (Q : Finset (ι → ℤ)) : ℕ :=
  (((Q ×ˢ Q) ×ˢ (Q ×ˢ Q)).filter fun p =>
    ∀ i, p.1.1 i + p.1.2 i = p.2.1 i + p.2.2 i).card

private def box (v : Vec ι) := Fintype.piFinset
  (fun i => Icc (min 0 (v i)) (max 0 (v i)))

private lemma box_card (v : Vec ι) : (box v).card = ∏ i, ((v i).natAbs + 1) := by
  rw [box, Fintype.card_piFinset]
  refine prod_congr rfl fun i _ => ?_
  rw [Int.card_Icc]
  omega

private def total (t : Bool) (a b r : Vec ι) : Vec ι :=
  fun i => a i + b i + if t then r i else - r i

private def valid (Q : Finset (Vec ι)) (t : Bool) (a b r : Vec ι) : Prop :=
  total t a b r ∈ Q ∧ a ∈ box (total t a b r) ∧ b ∈ box (total t a b r)

private def wt (Q : Finset (Vec ι)) (t : Bool) (a b r : Vec ι) : ℕ :=
  if valid Q t a b r then 1 else 0

private lemma mass_le (Q S : Finset (Vec ι)) (t : Bool) :
    mass S (wt Q t) ≤ ∑ v ∈ Q, (∏ i, ((v i).natAbs + 1)) ^ 2 := by
  let T := (S ×ˢ (S ×ˢ S)).filter fun p => valid Q t p.1 p.2.1 p.2.2
  have he : mass S (wt Q t) = T.card := by
    unfold T mass wt
    rw [card_filter]
    simp only [sum_product]
    refine sum_congr rfl fun a _ => sum_congr rfl fun b _ => sum_congr rfl fun r _ => ?_
    split <;> simp
  rw [he]
  let P := Q.sigma fun v => box v ×ˢ box v
  have hp : P.card = ∑ v ∈ Q, (∏ i, ((v i).natAbs + 1)) ^ 2 := by
    simp [P, card_sigma, box_card, sq]
  rw [← hp]
  refine card_le_card_of_injOn (fun p => (⟨total t p.1 p.2.1 p.2.2,p.1,p.2.1⟩ :
    Σ _ : Vec ι, Vec ι × Vec ι)) ?_ ?_
  · intro p h
    obtain ⟨hq,ha,hb⟩ := (mem_filter.mp h).2
    exact mem_sigma.mpr ⟨hq,mem_product.mpr ⟨ha,hb⟩⟩
  · rintro ⟨a,b,r⟩ _ ⟨a',b',r'⟩ _ h
    have hu := congrArg Sigma.fst h
    have hab := congrArg (fun p : Σ _ : Vec ι, Vec ι × Vec ι => p.2) h
    change (a,b) = (a',b') at hab
    obtain ⟨rfl,rfl⟩ := Prod.mk.inj hab
    have hr : r = r' := by
      funext i
      have hh : total t a b r i = total t a b r' i := congrFun hu i
      cases t <;> simp [total] at hh <;> exact hh
    rw [hr]

private lemma fit {Q : Finset (Vec ι)} {t : Bool} {v a b r : Vec ι} (hv : v ∈ Q)
    (ht : total t a b r = v)
    (hn : ∀ i, (v i).natAbs = (a i).natAbs + (b i).natAbs + (r i).natAbs) :
    valid Q t a b r ∧ a ∈ Q.biUnion box ∧ b ∈ Q.biUnion box ∧
    (t = true → r ∈ Q.biUnion box) := by
  have one (i : ι) : a i ∈ Icc (min 0 (v i)) (max 0 (v i)) ∧
      b i ∈ Icc (min 0 (v i)) (max 0 (v i)) ∧
      (t = true → r i ∈ Icc (min 0 (v i)) (max 0 (v i))) := by
    have hh := congrFun ht i
    have hm := hn i
    simp only [mem_Icc]
    cases t <;> simp [total] at hh ⊢ <;> omega
  have ha : a ∈ box v := Fintype.mem_piFinset.mpr fun i => (one i).1
  have hb : b ∈ box v := Fintype.mem_piFinset.mpr fun i => (one i).2.1
  refine ⟨?_,mem_biUnion.mpr ⟨v,hv,ha⟩,mem_biUnion.mpr ⟨v,hv,hb⟩,fun h => ?_⟩
  · rw [valid,ht]
    exact ⟨hv,ha,hb⟩
  · exact mem_biUnion.mpr ⟨v,hv,Fintype.mem_piFinset.mpr fun i => (one i).2.2 h⟩

private lemma energy_le_network (Q : Finset (Vec ι)) :
    vectorEnergy Q ≤ network (Q.biUnion box) (wt Q true) (wt Q false) (wt Q false) (wt Q true) := by
  let S := Q.biUnion box
  let T := (S ×ˢ (S ×ˢ (S ×ˢ (S ×ˢ (S ×ˢ S))))).filter
    fun ⟨a,b,c,d,r,s⟩ => valid Q true a b r ∧ valid Q false c d r ∧
      valid Q false a c s ∧ valid Q true b d s
  have he : network S (wt Q true) (wt Q false) (wt Q false) (wt Q true) = T.card := by
    unfold T network wt
    rw [card_filter]
    simp only [sum_product]
    refine sum_congr rfl fun a _ => sum_congr rfl fun b _ => sum_congr rfl fun c _ =>
      sum_congr rfl fun d _ => sum_congr rfl fun r _ => sum_congr rfl fun s _ => ?_
    by_cases h₁ : valid Q true a b r <;> by_cases h₂ : valid Q false c d r <;>
      by_cases h₃ : valid Q false a c s <;> by_cases h₄ : valid Q true b d s <;>
      simp [h₁,h₂,h₃,h₄]
  change vectorEnergy Q ≤ network S _ _ _ _
  rw [he]
  unfold vectorEnergy
  refine card_le_card_of_surjOn (fun ⟨a,b,c,d,r,s⟩ =>
    ((total true a b r,total false c d r),(total false a c s,total true b d s))) ?_
  rintro ⟨⟨x,y⟩,⟨z,w⟩⟩ hp
  obtain ⟨hm,h⟩ := mem_filter.mp hp
  simp only [mem_product] at hm
  obtain ⟨a,b,c,d,r,s,hf⟩ := signed_flow x y (fun i => -z i) (fun i => -w i)
    (by intro i; have hh : x i + y i = z i + w i := h i; change x i + y i + -z i + -w i = 0; omega)
  simp only [Int.natAbs_neg] at hf
  have hx : total true a b r = x := funext fun i => (hf i).1.symm
  have hy : total false c d r = y := funext fun i => by
    simp [total]; have hh := (hf i).2.1; omega
  have hz : total false a c s = z := funext fun i => by
    simp [total]; have hh := (hf i).2.2.1; omega
  have hw : total true b d s = w := funext fun i => by
    simp [total]; have hh := (hf i).2.2.2.1; omega
  obtain ⟨vx,ha,hb,hr⟩ := fit hm.1.1 hx (fun i => (hf i).2.2.2.2.1)
  obtain ⟨vy,hc,hd,_⟩ := fit hm.1.2 hy (fun i => (hf i).2.2.2.2.2.1)
  have vz := (fit hm.2.1 hz (fun i => (hf i).2.2.2.2.2.2.1)).1
  obtain ⟨vw,_,_,hs⟩ := fit hm.2.2 hw (fun i => (hf i).2.2.2.2.2.2.2)
  refine ⟨(a,b,c,d,r,s),mem_filter.mpr ⟨?_,vx,vy,vz,vw⟩,?_⟩
  · simp only [mem_product]
    exact ⟨ha,hb,hc,hd,hr rfl,hs rfl⟩
  · simp only [hx,hy,hz,hw]

/-- Unconditional upper bound on the number of ordered collisions in a finite
set of signed prime-exponent vectors. The divisor weight includes both signs. -/
theorem vector_energy_bound (Q : Finset (ι → ℤ)) :
    vectorEnergy Q ≤ (∑ v ∈ Q, (∏ i, ((v i).natAbs + 1)) ^ 2) ^ 2 := by
  let S := Q.biUnion box
  have h := network_sq_le S (wt Q true) (wt Q false) (wt Q false) (wt Q true)
  have h₁ := mass_le Q S true
  have h₂ := mass_le Q S false
  have he := h.trans (Nat.mul_le_mul (Nat.mul_le_mul h₁ h₂) (Nat.mul_le_mul h₂ h₁))
  refine (energy_le_network Q).trans ?_
  by_contra! hlt
  have bad := Nat.mul_lt_mul_of_lt_of_lt hlt hlt
  simp only [sq] at he bad
  exact (not_lt_of_ge he) bad

#print axioms vector_energy_bound
end SumProduct
