import SumProduct.Reduction.SmoothingIIDWords
import SumProduct.Reduction.SmoothingFiniteIncrement

noncomputable section




namespace AffineCollision.Smoothing.IID
open Finset
open scoped BigOperators

abbrev PairWord (A : Type*) (n : ℕ) := Word A n × Word A n
abbrev Edge (A : Type*) := A × A

/-- Prepending a genuine current edge to the original pair of words is
an equivalence of complete ordered IID address spaces. -/
def consPair (A : Type*) (n : ℕ) :
    (PairWord A n × Edge A) ≃ PairWord A (n+1) where
  toFun w := (Fin.cons w.2.1 w.1.1, Fin.cons w.2.2 w.1.2)
  invFun v := ((Fin.tail v.1, Fin.tail v.2),(v.1 0,v.2 0))
  left_inv := by
    rintro ⟨⟨u,v⟩,a,b⟩
    simp
  right_inv := by rintro ⟨u,v⟩; apply Prod.ext <;> simp

def consContext (G : Type*) (n : ℕ) : (Word G n × G) ≃ Word G (n+1) where
  toFun w := Fin.cons w.2 w.1
  invFun v := (Fin.tail v, v 0)
  left_inv := by intro w; simp
  right_inv := by intro w; simp

def edgeOut {A G : Type*} [Add G] (f : A → G) (e : Edge A) : G :=
  f e.1 + f e.2

def firstSum {A G : Type*} [AddCommMonoid G] {n : ℕ} (f : A → G) (w : PairWord A n) : G :=
  agg f w.1

def trans {A G : Type*} [AddCommGroup G] (f : A → G) (e : Edge A) : G ≃ G where
  toFun x := x - f e.1
  invFun x := x + f e.1
  left_inv := by intro x; simp
  right_inv := by intro x; simp

theorem cons_history {A G : Type*} [Add G] {n : ℕ}
    (f : A → G) (w : PairWord A n) (e : Edge A) :
    history f (consPair A n (w,e)) = consContext G n (history f w, edgeOut f e) := by
  funext i
  refine Fin.cases ?_ (fun j => ?_) i <;> simp [history,consPair,consContext,edgeOut]

theorem cons_firstSum {A G : Type*} [AddCommGroup G] {n : ℕ}
    (f : A → G) (w : PairWord A n) (e : Edge A) :
    firstSum f (consPair A n (w,e)) = (trans f e).symm (firstSum f w) := by
  simp [firstSum,agg,consPair,trans,Fin.sum_univ_succ,add_comm]

def priorRow {A G : Type*} [Fintype A] [DecidableEq G] [AddCommMonoid G] {n : ℕ}
    (f : A → G) (w : PairWord A n) : G → ℝ :=
  observedRows (Finset.univ : Finset (PairWord A n)) (uni (PairWord A n))
    (history f) (firstSum f) (aggLaw f n) (history f w)

def nextRow {A G : Type*} [Fintype A] [DecidableEq G] [AddCommGroup G] {n : ℕ}
    (f : A → G) (w : PairWord A n) (e : Edge A) : G → ℝ :=
  actualAfterOutput Finset.univ (edgeOut f) (edgeOut f e) (priorRow f w) (trans f)

theorem push_uniform_self_pos {A B : Type*} [Fintype A] [Nonempty A] [DecidableEq B]
    (f : A → B) (a : A) :
    0 < push (Finset.univ : Finset A) f (uni A) (f a) := by
  classical
  unfold push
  have ha : a ∈ (Finset.univ : Finset A).filter (fun x => f x=f a) := by simp
  have hp : 0 < uni A a := by
    unfold uni
    exact inv_pos.mpr (by exact_mod_cast Fintype.card_pos)
  exact hp.trans_le (Finset.single_le_sum (fun x _ => uni_nonneg A x) ha)

theorem observedRows_fallback_irrel {Ω R G : Type*} [DecidableEq R] [DecidableEq G]
    (S : Finset Ω) (μ : Ω → ℝ) (r : Ω → R) (x : Ω → G) (a : R)
    (h : push S r μ a ≠ 0) (p q : G → ℝ) :
    observedRows S μ r x p a = observedRows S μ r x q a := by
  funext y
  simp [observedRows,h]

theorem observedRows_uniform_reindex {Ω Ω' R R' G : Type*} [Fintype Ω] [Fintype Ω']
    [DecidableEq R] [DecidableEq R'] [DecidableEq G]
    (e : Ω ≃ Ω') (c : R ≃ R') (r : Ω → R) (r' : Ω' → R')
    (x : Ω → G) (x' : Ω' → G) (p : G → ℝ)
    (hr : ∀ a, r' (e a)=c (r a)) (hx : ∀ a, x' (e a)=x a) (z : R) :
    observedRows Finset.univ (uni Ω') r' x' p (c z) =
      observedRows Finset.univ (uni Ω) r x p z := by
  funext v
  have hden : push Finset.univ r' (uni Ω') (c z) = push Finset.univ r (uni Ω) z := by
    rw [← push_uniform_equiv e r']
    unfold push
    simp [hr,c.apply_eq_iff_eq]
  have hnum :
      push Finset.univ (fun s => (r' s,x' s)) (uni Ω') (c z,v) =
        push Finset.univ (fun s => (r s,x s)) (uni Ω) (z,v) := by
    rw [← push_uniform_equiv e (fun s => (r' s,x' s))]
    unfold push
    simp [hr,hx,Prod.mk.injEq,c.apply_eq_iff_eq]
  unfold observedRows
  rw [hden,hnum]

/-- At the next actual pair word, the conditional first-sum law is exactly
the mixture over the current output fiber. The old context is reindexed
by an equivalence; the prior is a genuine probability on its actual fiber. -/
theorem actual_cons_posterior {A G : Type*} [Fintype A] [Nonempty A] [DecidableEq G]
    [AddCommGroup G] (f : A → G) {n : ℕ} (w : PairWord A n) (e : Edge A) :
    priorRow f (consPair A n (w,e)) = nextRow f w e := by
  classical
  unfold priorRow
  rw [cons_history]
  let r := history (n:=n) f
  let R := fun q : PairWord A n × Edge A => (r q.1,edgeOut f q.2)
  let Y := fun q : PairWord A n × Edge A => (trans f q.2).symm (firstSum f q.1)
  have he := observedRows_uniform_reindex (consPair A n) (consContext G n)
    R (history f) Y (firstSum f) (aggLaw f (n+1))
    (fun q => cons_history f q.1 q.2) (fun q => cons_firstSum f q.1 q.2)
    (r w,edgeOut f e)
  rw [he]
  have hpos := push_uniform_self_pos R (w,e)
  rw [observedRows_fallback_irrel _ _ R Y _ hpos.ne' (aggLaw f (n+1)) (aggLaw f n)]
  unfold nextRow actualAfterOutput
  have hprod : uni (PairWord A n × Edge A) =
      fun q => uni (PairWord A n) q.1 * uni (Edge A) q.2 :=
    funext uni_prod
  rw [hprod, ← Finset.univ_product_univ]
  funext z
  exact actual_uniform_current_posterior
    (Finset.univ : Finset (PairWord A n)) (Finset.univ : Finset (Edge A))
    (uni (PairWord A n)) r (firstSum f) (edgeOut f) (trans f) (aggLaw f n)
    (r w) (edgeOut f e) z Finset.univ_nonempty
    ⟨e,Finset.mem_filter.mpr ⟨Finset.mem_univ _,rfl⟩⟩
    (push_uniform_self_pos r w)

theorem condEntropy_as_average {A G : Type*} [Fintype A] [DecidableEq G] [AddCommMonoid G]
    (f : A → G) (n : ℕ) :
    condEntropy f n =
      ∑ w : PairWord A n, uni (PairWord A n) w *
        entropy (aggSupport f n) (priorRow f w) := by
  classical
  unfold condEntropy
  have hprod : (fun q : PairWord A n => uni (Word A n) q.1 * uni (Word A n) q.2) =
       uni (PairWord A n) := funext (fun q => (uni_prod q).symm)
  simp only [Finset.univ_product_univ,hprod]
  exact expect_push Finset.univ (support (history (n:=n) f)) (history f)
    (uni (PairWord A n))
    (fun r => entropy (aggSupport f n)
      (observedRows Finset.univ (uni (PairWord A n)) (history f) (firstSum f) (aggLaw f n) r))
    (fun w _ => mem_support _ w)

theorem priorRow_zero_outside {A G : Type*} [Fintype A] [DecidableEq G] [AddCommMonoid G]
    (f : A → G) {n : ℕ} (w : PairWord A n) (z : G) (hz : z ∉ aggSupport f n) :
    priorRow f w z = 0 := by
  classical
  have hne (u : Word A n) : agg f u ≠ z :=
    fun h => hz (h ▸ mem_support (agg (n:=n) f) u)
  unfold priorRow observedRows
  split_ifs
  · simp [aggLaw,push,hne]
  · simp [push,Finset.sum_filter,firstSum,Prod.mk.injEq,hne]

theorem trans_support_cover {A G : Type*} [Fintype A] [DecidableEq G] [AddCommGroup G]
    (f : A → G) (n : ℕ) (e : Edge A) :
    (aggSupport f n).map (trans f e).symm.toEmbedding ⊆ aggSupport f (n+1) := by
  intro z hz
  obtain ⟨x,hx,rfl⟩ := Finset.mem_map.mp hz
  obtain ⟨u,_,rfl⟩ := Finset.mem_image.mp hx
  exact Finset.mem_image.mpr ⟨Fin.cons e.1 u, Finset.mem_univ _, by
    simp [agg,trans,Fin.sum_univ_succ,add_comm]⟩

def actualEdgeCost {A G : Type*} [Fintype A] [DecidableEq G] [AddCommGroup G]
    (f : A → G) {n : ℕ} (w : PairWord A n) (e : Edge A) : ℝ :=
  kl (aggSupport f (n+1)) (fun z => priorRow f w (trans f e z)) (nextRow f w e)

theorem actual_prefix_entropy_increment {A G : Type*}
    [Fintype A] [Nonempty A] [DecidableEq G] [AddCommGroup G] (f : A → G) (n : ℕ) :
    (∑ w : PairWord A n, uni (PairWord A n) w *
       edgeMean Finset.univ (actualEdgeCost f w)) =
       condEntropy f (n+1) - condEntropy f n := by
  classical
  have hlocal (w : PairWord A n) : edgeMean Finset.univ (actualEdgeCost f w) =
      edgeMean Finset.univ (fun e => entropy (aggSupport f (n+1)) (nextRow f w e)) -
      entropy (aggSupport f n) (priorRow f w) := by
    refine finite_edge_average_increment Finset.univ (support (edgeOut f)) (edgeOut f)
      Finset.univ_nonempty (fun e _ => mem_support _ e) (aggSupport f (n+1))
      (aggSupport f n) (priorRow f w) (trans f)
      (fun e _ => trans_support_cover f n e) (priorRow_zero_outside f w)
  simp_rw [hlocal, mul_sub, Finset.sum_sub_distrib]
  rw [← condEntropy_as_average f n]
  congr 1
  rw [condEntropy_as_average f (n+1)]
  rw [← Fintype.sum_equiv (consPair A n) _ _ (fun _ => rfl)]
  conv_rhs => rw [Fintype.sum_prod_type]
  apply Finset.sum_congr rfl
  intro w _
  unfold edgeMean
  rw [div_eq_mul_inv, mul_comm _ ((Finset.univ : Finset (Edge A)).card : ℝ)⁻¹,
    ← mul_assoc, Finset.mul_sum]
  apply Finset.sum_congr rfl
  intro e _
  rw [actual_cons_posterior f w e]
  have hw : uni (PairWord A n × Edge A) (w,e) =
      uni (PairWord A (n+1)) (consPair A n (w,e)) := by
    simp [uni,Fintype.card_congr (consPair A n)]
  rw [← hw,uni_prod (w,e)]
  simp only [uni,Finset.card_univ]

end AffineCollision.Smoothing.IID
#print axioms AffineCollision.Smoothing.IID.actual_cons_posterior
#print axioms AffineCollision.Smoothing.IID.actual_prefix_entropy_increment



/-! Common smoothing scale, index, physical past, and one shared retained
edge set for two operations on the same IID complete-pair source. -/

namespace AffineCollision.Smoothing.IID
open Finset
open scoped BigOperators

theorem priorRow_nonneg {A G : Type*} [Fintype A] [DecidableEq G] [AddCommMonoid G]
    (f : A → G) {n : ℕ} (w : PairWord A n) (z : G) : 0 ≤ priorRow f w z := by
  unfold priorRow observedRows
  split_ifs
  · exact Finset.sum_nonneg fun _ _ => uni_nonneg _ _
  · exact div_nonneg
      (Finset.sum_nonneg fun _ _ => uni_nonneg _ _)
      (Finset.sum_nonneg fun _ _ => uni_nonneg _ _)

theorem priorRow_total {A G : Type*} [Fintype A] [Nonempty A] [DecidableEq G]
    [AddCommMonoid G] (f : A → G) {n : ℕ} (w : PairWord A n) :
    ∑ z ∈ aggSupport f n, priorRow f w z=1 := by
  unfold priorRow
  exact observedRows_norm (Finset.univ : Finset (PairWord A n)) (aggSupport f n)
    (uni (PairWord A n)) (history f) (firstSum f) (aggLaw f n)
    (fun v _ => mem_support _ v.1)
    (push_probability _ _ _ _ (fun v _ => mem_support _ v) (uni_total _))
    (history f w)

theorem condEntropy_zero {A G : Type*} [Fintype A] [Nonempty A]
    [DecidableEq G] [AddCommMonoid G] (f : A → G) :
    condEntropy f 0=0 := by
  rw [condEntropy_as_average]
  have hsup : aggSupport f 0 = ({0}:Finset G) := by
    ext z
    constructor
    · intro hz
      obtain ⟨w,_,rfl⟩ := Finset.mem_image.mp hz
      simp [agg]
    · intro hz
      have hh : z=0 := Finset.mem_singleton.mp hz
      exact Finset.mem_image.mpr ⟨fun i => i.elim0,Finset.mem_univ _,by simp [agg,hh]⟩
  apply Finset.sum_eq_zero
  intro w _
  have hp := priorRow_total f w
  rw [hsup] at hp
  have hp' : priorRow f w 0=1 := by simpa using hp
  simp [entropy,hsup,hp']

theorem finite_translate_mass {G : Type*} [DecidableEq G]
    (X S : Finset G) (p : G → ℝ) (T : G ≃ G)
    (hcover : S.map T.symm.toEmbedding ⊆ X) (hzero : ∀ a ∉ S, p a=0) :
    (∑ x ∈ X, p (T x))=∑ x ∈ S, p x := by
  classical
  rw [← Finset.sum_subset hcover]
  · simp
  · intro x hx hmiss
    have hTx : T x ∉ S := by
      intro ha
      exact hmiss (Finset.mem_map.mpr ⟨T x,ha,T.symm_apply_apply x⟩)
    exact hzero _ hTx

theorem edgeCost_nonneg {A G : Type*} [Fintype A] [Nonempty A] [DecidableEq G]
    [AddCommGroup G] (f : A → G) {n : ℕ} (w : PairWord A n) (e : Edge A) :
    0≤actualEdgeCost f w e := by
  unfold actualEdgeCost
  refine kl_nonneg _ _ _ (fun x _ => priorRow_nonneg f w _) ?_ ?_ ?_ ?_
  · rw [← actual_cons_posterior f w e]
    exact fun x _ => priorRow_nonneg f _ _
  · intro x _ h
    exact afterOutput_support Finset.univ (edgeOut f) (priorRow f w) (trans f)
      (priorRow_nonneg f w) e (Finset.mem_univ _) x h
  · rw [finite_translate_mass (aggSupport f (n+1)) (aggSupport f n) (priorRow f w)
      (trans f e) (trans_support_cover f n e) (priorRow_zero_outside f w)]
    exact priorRow_total f w
  · rw [← actual_cons_posterior f w e]
    exact priorRow_total f _

def packPast (A : Type*) (i : ℕ) : PairWord A i ↪ (Σ j : ℕ, PairWord A j) where
  toFun w := ⟨i,w⟩
  inj' := fun x y h => by simpa using h

def pastSet (A : Type*) [Fintype A] (i : ℕ) : Finset (Σ j : ℕ, PairWord A j) :=
  Finset.univ.map (packPast A i)

/-- The actual R6 common selection. No stage entropy bound, chain
identity, or independence of hidden choices is assumed in this statement.
Each asserted divergence is evaluated on the same selected physical past. -/
theorem actual_simultaneous_iid_smoothing {A G H : Type*} [Fintype A] [Nonempty A]
    [DecidableEq G] [DecidableEq H] [AddCommGroup G] [AddCommGroup H]
    (f : A → G) (g : A → H) (hf : Function.Injective f) (hg : Function.Injective g)
    (s : ℕ) (hs : 0<s) (K : ℝ) (hK : 0<K)
    (hbudget : 4*Real.log (Fintype.card A : ℝ)/(s : ℝ) ≤ K/2) :
    ∃ t<s, ∃ i<2^t, ∃ w : PairWord A i, ∃ E : Finset (Edge A),
      ((Fintype.card A : ℝ)^2/2) ≤ (E.card : ℝ) ∧
        ∀ e ∈ E, actualEdgeCost f w e ≤ K ∧ actualEdgeCost g w e ≤ K := by
  classical
  let L : ℝ := Real.log (Fintype.card A : ℝ)
  let A₀ := (Finset.univ : Finset (Edge A))
  let ptype := Σ j : ℕ, PairWord A j
  let P : ℕ → ℕ → Finset ptype := fun _ i => pastSet A i
  let w : ℕ → ℕ → ptype → ℝ := fun _ _ z => uni (PairWord A z.1) z.2
  let d₁ : ℕ → ℕ → ptype → Edge A → ℝ := fun _ _ z e => actualEdgeCost f z.2 e
  let d₂ : ℕ → ℕ → ptype → Edge A → ℝ := fun _ _ z e => actualEdgeCost g z.2 e
  have hwm (t : ℕ) (_ : t<s) (i : ℕ) (_ : i<2^t) :
      ∑ z ∈ P t i, w t i z=1 := by
    unfold P pastSet
    rw [Finset.sum_map]
    exact uni_total _
  have hst1 (t : ℕ) (_ : t<s) (i : ℕ) (_ : i<2^t) :
      (∑ z ∈ P t i, w t i z * edgeMean A₀ (d₁ t i z)) =
        condEntropy f (i+1)-condEntropy f i := by
    unfold P pastSet
    rw [Finset.sum_map]
    exact actual_prefix_entropy_increment f i
  have hst2 (t : ℕ) (_ : t<s) (i : ℕ) (_ : i<2^t) :
      (∑ z ∈ P t i, w t i z * edgeMean A₀ (d₂ t i z)) =
        condEntropy g (i+1)-condEntropy g i := by
    unfold P pastSet
    rw [Finset.sum_map]
    exact actual_prefix_entropy_increment g i
  have hex := simultaneous_smoothing_selection s hs L K hK hbudget A₀ Finset.univ_nonempty
    (fun t => aggEntropy f (2^t)) (fun t => aggEntropy g (2^t))
    (fun _ i => condEntropy f i) (fun _ i => condEntropy g i) P w d₁ d₂
    (by simpa [L] using (aggEntropy_one f hf).le)
    (by simpa [L] using (aggEntropy_one g hg).le)
    (aggEntropy_nonneg f _) (aggEntropy_nonneg g _)
    (fun t _ => actual_dyadic_half_budget f t) (fun t _ => actual_dyadic_half_budget g t)
    (fun _ _ => condEntropy_zero f) (fun _ _ => condEntropy_zero g)
    (fun _ _ _ _ z _ => uni_nonneg _ _) hwm
    (fun _ _ _ _ z _ e _ => edgeCost_nonneg f z.2 e)
    (fun _ _ _ _ z _ e _ => edgeCost_nonneg g z.2 e)
    hst1 hst2
  obtain ⟨t,ht,i,hi,z,hz,_,E,_,hsize,hgood⟩ := hex
  obtain ⟨v,_,rfl⟩ := Finset.mem_map.mp hz
  refine ⟨t,ht,i,hi,v,E,?_,hgood⟩
  simpa [A₀, Fintype.card_prod, Nat.cast_mul, pow_two] using hsize

end AffineCollision.Smoothing.IID
#print axioms AffineCollision.Smoothing.IID.condEntropy_zero
#print axioms AffineCollision.Smoothing.IID.edgeCost_nonneg
#print axioms AffineCollision.Smoothing.IID.actual_simultaneous_iid_smoothing




/-! One common sparse edge cover per operation. There is one common
reference law per actual output fiber, not one fitted reference per edge;
one witness center is chosen on the same retained physical edge set. -/


namespace AffineCollision.Smoothing.IID
open Finset
open scoped BigOperators

theorem actual_output_sparse_cover {E Y Z : Type*} [DecidableEq Y]
    (A : Finset E) (X : Finset Z) (out : E → Y)
    (p : E → Z → ℝ) (Q : Y → Z → ℝ) (K T : ℝ)
    (hT : 0<T) (hG : 8 ≤ Real.exp T) (hcut : K+1≤T/2)
    (hp : ∀ e ∈ A, ∀ x ∈ X, 0≤p e x)
    (hpm : ∀ e ∈ A, (∑ x ∈ X, p e x)=1)
    (hq : ∀ y, ∀ x ∈ X, 0≤Q y x)
    (hqm : ∀ y, (∑ x ∈ X, Q y x)=1)
    (hS : ∀ e ∈ A, ∀ x ∈ X, 0<p e x → 0<Q (out e) x)
    (hKL : ∀ e ∈ A, kl X (p e) (Q (out e)) ≤ K) :
    ∃ C : Y → Finset E, (∀ y, (C y).card ≤ 8*Real.exp T) ∧
      (∀ y, ∀ c ∈ C y, c ∈ A ∧ out c=y) ∧
      ∀ e ∈ A, ∃ c ∈ C (out e),
        ((Real.exp T)^2)⁻¹ ≤ ∑ x ∈ X, min (p e x) (p c x) := by
  classical
  have oneOutput (y : Y) :
      ∃ B : Finset E, (B.card : ℝ) ≤ 8*Real.exp T ∧ (∀ c ∈ B, c∈A ∧ out c=y) ∧
        ∀ e ∈ A.filter (out ·=y), ∃ c ∈ B,
          ((Real.exp T)^2)⁻¹ ≤ ∑ x ∈ X, min (p e x) (p c x) := by
    let I := A.filter (out ·=y)
    let Z₀ := X.filter (fun x => 0<Q y x)
    let F := fun e => truncated (p e) (Q y) T
    have hinside (e) (he : e ∈ I) : e∈A ∧ out e=y := Finset.mem_filter.mp he
    have hQmp : ∑ x ∈ Z₀, Q y x=1 := by
      rw [Finset.sum_subset (Finset.filter_subset _ _) (fun x hx hk => ?_), hqm]
      have hnot : ¬0<Q y x := by
        intro h
        exact hk (Finset.mem_filter.mpr ⟨hx,h⟩)
      exact le_antisymm (le_of_not_gt hnot) (hq y x hx)
    have hfs (e) (he : e ∈ I) (x) (hx : x ∈ X) :
        0≤F e x ∧ F e x≤p e x ∧ F e x≤Real.exp T*Q y x := by
      refine truncated_cap (p e) (Q y) T x (hp e (hinside e he).1 x hx) (hq y x hx) ?_
      simpa only [(hinside e he).2] using hS e (hinside e he).1 x hx
    have hFm (e) (he : e ∈ I) : (1:ℝ)/2 ≤ ∑ x ∈ Z₀, F e x := by
      have hh := kl_truncation X (p e) (Q y) T hT
        (hp e (hinside e he).1) (hq y)
        (fun x hx => by simpa only [(hinside e he).2] using hS e (hinside e he).1 x hx)
        (hpm e (hinside e he).1) (hqm y)
      have hd : kl X (p e) (Q y) ≤ K := by
        simpa only [(hinside e he).2] using hKL e (hinside e he).1
      have hsmall : (kl X (p e) (Q y)+1)/T ≤ (1:ℝ)/2 := by
        apply (div_le_iff₀ hT).mpr
        linarith
      have hstay : (∑ x ∈ Z₀, F e x) = ∑ x ∈ X, F e x := by
        apply Finset.sum_subset (Finset.filter_subset _ _)
        intro x hx hmiss
        have hnot : ¬0<Q y x := fun h => hmiss (Finset.mem_filter.mpr ⟨hx,h⟩)
        have hq0 := le_antisymm (le_of_not_gt hnot) (hq y x hx)
        have hfe := hfs e he x hx
        have h0 := hfe.2.2
        rw [hq0, mul_zero] at h0
        exact le_antisymm h0 hfe.1
      rw [hstay]
      change (1:ℝ)/2 ≤ ∑ x ∈ X, truncated (p e) (Q y) T x
      linarith
    have hP (e) (he : e ∈ I) : ∑ x ∈ Z₀, p e x≤1 := by
      rw [← hpm e (hinside e he).1]
      exact Finset.sum_le_sum_of_subset_of_nonneg (Finset.filter_subset _ _)
        (fun x hx _ => hp e (hinside e he).1 x hx)
    obtain ⟨B,hBI,hBc,hBcov⟩ := weighted_reference_center_cover I Z₀ p F (Q y)
      (Real.exp T) hG (fun x hx => (Finset.mem_filter.mp hx).2) hQmp hP
      (fun e he x hx => (hfs e he x (Finset.mem_filter.mp hx).1).1)
      (fun e he x hx => (hfs e he x (Finset.mem_filter.mp hx).1).2.1)
      (fun e he x hx => (hfs e he x (Finset.mem_filter.mp hx).1).2.2)
      hFm
    refine ⟨B,hBc,fun c hc => hinside c (hBI hc),?_⟩
    intro e he
    obtain ⟨c,hc,heq|hover⟩ := hBcov e he
    · subst c
      refine ⟨e,hc,?_⟩
      simp only [min_self,hpm e (hinside e he).1]
      have hg : (1:ℝ)≤(Real.exp T)^2 := by nlinarith
      exact inv_le_one_of_one_le₀ hg
    · refine ⟨c,hc,?_⟩
      rw [← one_div]
      exact hover.trans (Finset.sum_le_sum_of_subset_of_nonneg
        (Finset.filter_subset _ _) fun x hx _ =>
          le_min (hp e (hinside e he).1 x hx) (hp c (hinside c (hBI hc)).1 x hx))
  choose C hC hlabel hcover using oneOutput
  exact ⟨C,hC,hlabel,fun e he => hcover (out e) e (Finset.mem_filter.mpr ⟨he,rfl⟩)⟩

end AffineCollision.Smoothing.IID
#print axioms AffineCollision.Smoothing.IID.actual_output_sparse_cover



/-! The selected prior is an integer multiplicity law on genuine past
addresses. Shift overlap of two current edge laws is bounded by the
genuine returning count of that one past law. -/

namespace AffineCollision.Smoothing.IID
open Finset
open scoped BigOperators

def matchingPast {A G : Type*} [Fintype A] [DecidableEq G] [AddCommMonoid G]
    (f : A → G) {n : ℕ} (w : PairWord A n) : Finset (PairWord A n) :=
  Finset.univ.filter (fun v => history f v=history f w)

def pastCount {A G : Type*} [Fintype A] [DecidableEq G] [AddCommMonoid G]
    (f : A → G) {n : ℕ} (w : PairWord A n) (z : G) : ℕ :=
  ((matchingPast f w).filter (fun v => firstSum f v=z)).card

theorem matchingPast_pos {A G : Type*} [Fintype A] [DecidableEq G] [AddCommMonoid G]
    (f : A → G) {n : ℕ} (w : PairWord A n) : 0<(matchingPast f w).card :=
  Finset.card_pos.mpr ⟨w, by simp [matchingPast]⟩

theorem matchingPast_card_le {A G : Type*} [Fintype A] [DecidableEq G] [AddCommMonoid G]
    (f : A → G) {n : ℕ} (w : PairWord A n) :
    (matchingPast f w).card ≤ Fintype.card A^(2*n) := by
  calc
    _ ≤ (Finset.univ : Finset (PairWord A n)).card := Finset.card_le_card (Finset.filter_subset _ _)
    _ = _ := by simp [Fintype.card_prod,pow_mul,pow_two,mul_pow]

theorem pastCount_zero {A G : Type*} [Fintype A] [DecidableEq G] [AddCommMonoid G]
    (f : A → G) {n : ℕ} (w : PairWord A n) (z : G) (hz : z ∉ aggSupport f n) :
    pastCount f w z=0 := by
  unfold pastCount
  apply Finset.card_eq_zero.mpr
  ext v
  have hh : firstSum f v ≠ z := fun h =>
    hz (h ▸ mem_support (agg (n:=n) f) v.1)
  simp [hh]

theorem pastCount_total {A G : Type*} [Fintype A] [DecidableEq G] [AddCommMonoid G]
    (f : A → G) {n : ℕ} (w : PairWord A n) :
    ∑ z ∈ aggSupport f n, pastCount f w z=(matchingPast f w).card := by
  unfold pastCount
  rw [Finset.sum_card_fiberwise_eq_card_filter]
  congr 1
  ext v
  simp only [Finset.mem_filter]
  exact ⟨And.left,fun hv => ⟨hv,mem_support (agg (n:=n) f) v.1⟩⟩

theorem priorRow_count {A G : Type*} [Fintype A] [Nonempty A] [DecidableEq G]
    [AddCommMonoid G] (f : A → G) {n : ℕ} (w : PairWord A n) (z : G) :
    priorRow f w z = (pastCount f w z : ℝ)/( (matchingPast f w).card : ℝ) := by
  classical
  let V := PairWord A n
  let D : ℝ := Fintype.card V
  let M : ℝ := (matchingPast f w).card
  have hD : 0<D := by
    change 0<(Fintype.card V : ℝ)
    exact_mod_cast Fintype.card_pos
  have hM : 0<M := by
    change 0<((matchingPast f w).card : ℝ)
    exact_mod_cast matchingPast_pos f w
  have hd : push Finset.univ (history f) (uni V) (history f w) = M*D⁻¹ := by
    simp [push,matchingPast,uni,M,D,nsmul_eq_mul]
  have hn : push Finset.univ (fun s : V => (history f s,firstSum f s))
      (uni V) (history f w,z) = (pastCount f w z : ℝ)*D⁻¹ := by
    simp [push,pastCount,matchingPast,Finset.filter_filter,Prod.mk.injEq,uni,D,nsmul_eq_mul]
    apply congrArg Finset.card
    ext x
    simp only [Finset.mem_filter]
  unfold priorRow observedRows
  change _ = (pastCount f w z : ℝ)/M
  rw [hd,ite_eq_right (ne_of_gt (by positivity : 0<M*D⁻¹)),hn]
  field_simp

/-- A same-output edge comparison yields an overlap on the unshifted
common prior. Any ambient positions not corresponding to legal earlier
addresses contribute exactly zero. -/
theorem shifted_overlap_le {G : Type*} [DecidableEq G] [AddCommGroup G]
    (X U : Finset G) (p : G → ℝ) (hp : ∀ x, 0≤p x)
    (hzero : ∀ x ∉ U, p x=0) (a b : G) :
    (∑ x ∈ X, min (p (x-a)) (p (x-b))) ≤
      ∑ u ∈ U, min (p u) (p (u+(a-b))) := by
  classical
  let Y := X.filter (fun x => x-a ∈ U)
  have he : (∑ x ∈ Y, min (p (x-a)) (p (x-b))) =
      ∑ x ∈ X, min (p (x-a)) (p (x-b)) := by
    apply Finset.sum_subset (Finset.filter_subset _ _)
    intro x hx hmiss
    have hu : x-a ∉ U := fun h => hmiss (Finset.mem_filter.mpr ⟨hx,h⟩)
    rw [hzero _ hu,min_eq_left (hp _)]
  rw [← he]
  let im := Y.image (·-a)
  have him : im⊆U := by
    rintro u hu
    obtain ⟨x,hx,rfl⟩ := Finset.mem_image.mp hu
    exact (Finset.mem_filter.mp hx).2
  calc
    _ = ∑ u ∈ im, min (p u) (p (u+(a-b))) := by
      unfold im
      rw [Finset.sum_image]
      · apply Finset.sum_congr rfl
        intro u hu
        have h : u-a+(a-b)=u-b := by abel
        rw [h]
      · intro x _ y _ h
        have hh := congrArg (·+a) h
        simpa using hh
    _ ≤ _ := Finset.sum_le_sum_of_subset_of_nonneg him
      (fun x _ _ => le_min (hp _) (hp _))

theorem overlap_to_past_counts {A G : Type*} [Fintype A] [Nonempty A]
    [DecidableEq G] [AddCommGroup G] (f : A → G) {n : ℕ} (w : PairWord A n)
    (X : Finset G) (a b : G) (d : ℝ)
    (h : d ≤ ∑ x ∈ X, min (priorRow f w (x-a)) (priorRow f w (x-b))) :
    d * ((matchingPast f w).card : ℝ) ≤
      ∑ u ∈ aggSupport f n, (min (pastCount f w u) (pastCount f w (u+(a-b))) : ℝ) := by
  have h₀ := h.trans (shifted_overlap_le X (aggSupport f n) (priorRow f w)
    (priorRow_nonneg f w) (priorRow_zero_outside f w) a b)
  simp_rw [priorRow_count] at h₀
  let M : ℝ := (matchingPast f w).card
  have hM : 0<M := by
    change 0<((matchingPast f w).card : ℝ)
    exact_mod_cast matchingPast_pos f w
  change d ≤ ∑ u ∈ aggSupport f n,
      min ((pastCount f w u : ℝ)/M) ((pastCount f w (u+(a-b)) : ℝ)/M) at h₀
  have hh (u : G) :
      min ((pastCount f w u : ℝ)/M) ((pastCount f w (u+(a-b)) : ℝ)/M) =
      (min (pastCount f w u) (pastCount f w (u+(a-b))) : ℝ)/M := by
    rcases le_total ((pastCount f w u : ℝ)) ((pastCount f w (u+(a-b)) : ℝ)) with h | h
    · rw [min_eq_left h,min_eq_left (div_le_div_of_nonneg_right h hM.le)]
    · rw [min_eq_right h,min_eq_right (div_le_div_of_nonneg_right h hM.le)]
  simp_rw [hh] at h₀
  rw [← Finset.sum_div] at h₀
  exact (le_div_iff₀ hM).mp h₀

end AffineCollision.Smoothing.IID
#print axioms AffineCollision.Smoothing.IID.priorRow_count
#print axioms AffineCollision.Smoothing.IID.overlap_to_past_counts




/-! The selected good edges admit actual sparse groups, with equal output
and a common center on the same physical set, and the shifts to these
centers are certified by a single genuine past multiplicity law. -/

namespace AffineCollision.Smoothing.IID
open Finset
open scoped BigOperators

theorem translate_prior_total {A G : Type*} [Fintype A] [Nonempty A] [DecidableEq G]
    [AddCommGroup G] (f : A → G) {n : ℕ} (w : PairWord A n) (e : Edge A) :
    ∑ z ∈ aggSupport f (n+1), priorRow f w (trans f e z)=1 := by
  rw [finite_translate_mass (aggSupport f (n+1)) (aggSupport f n) (priorRow f w)
    (trans f e) (trans_support_cover f n e) (priorRow_zero_outside f w), priorRow_total]

theorem actual_groups_counted_centers {A G : Type*} [Fintype A] [Nonempty A]
    [DecidableEq G] [AddCommGroup G] (f : A → G) {n : ℕ} (w : PairWord A n)
    (E : Finset (Edge A)) (K T : ℝ)
    (hT : 0<T) (hG : 8≤Real.exp T) (hK : K+1≤T/2)
    (hgood : ∀ e∈E, actualEdgeCost f w e≤K) :
    ∃ C : G → Finset (Edge A),
      (∀ y, ((C y).card : ℝ) ≤ 8*Real.exp T) ∧
      (∀ y, ∀ c ∈ C y, c ∈ E ∧ edgeOut f c=y) ∧
      ∀ e ∈ E, ∃ c ∈ C (edgeOut f e),
        ((Real.exp T)^2)⁻¹ * ((matchingPast f w).card : ℝ) ≤
          ∑ z ∈ aggSupport f n, (min (pastCount f w z)
            (pastCount f w (z+(f e.1-f c.1))) : ℝ) := by
  classical
  let X := aggSupport f (n+1)
  let A₀ := (Finset.univ : Finset (Edge A))
  let p := fun e z => priorRow f w (trans f e z)
  let e₀ : Edge A := Classical.choice (inferInstance : Nonempty (Edge A))
  let Q := fun y => if (currentFiber A₀ (edgeOut f) y).Nonempty then
      actualAfterOutput A₀ (edgeOut f) y (priorRow f w) (trans f) else p e₀
  have hp (e : Edge A) (z : G) : 0≤p e z := priorRow_nonneg f w _
  have hpm (e : Edge A) : ∑ z ∈ X, p e z=1 := translate_prior_total f w e
  have hq (y : G) (z : G) : 0≤Q y z := by
    unfold Q
    split_ifs
    · exact Finset.sum_nonneg fun e _ => mul_nonneg (inv_nonneg.mpr (Nat.cast_nonneg _)) (hp e z)
    · exact hp e₀ z
  have hqm (y : G) : ∑ z ∈ X, Q y z=1 := by
    by_cases h : (currentFiber A₀ (edgeOut f) y).Nonempty
    · let B := currentFiber A₀ (edgeOut f) y
      have hB : (B.card : ℝ) ≠ 0 := by
        exact_mod_cast (Finset.card_ne_zero.mpr h)
      simp only [Q,ite_eq_left h,actualAfterOutput,mixture]
      rw [Finset.sum_comm]
      simp_rw [← Finset.mul_sum]
      change (B.card : ℝ)⁻¹ * (∑ e ∈ B, ∑ z ∈ X, p e z)=1
      simp only [hpm]
      simp [hB,nsmul_eq_mul]
    · simpa only [Q,ite_eq_right h] using hpm e₀
  have hQ (e : Edge A) : Q (edgeOut f e)=nextRow f w e := by
    have hh : (currentFiber A₀ (edgeOut f) (edgeOut f e)).Nonempty :=
      ⟨e,Finset.mem_filter.mpr ⟨Finset.mem_univ _,rfl⟩⟩
    simp [Q,hh,nextRow,A₀]
  obtain ⟨C,hC,hCout,hCov⟩ := actual_output_sparse_cover E X (edgeOut f) p Q K T
    hT hG hK (fun e _ z _ => hp e z) (fun e _ => hpm e)
    (fun y z _ => hq y z) hqm
    (by
      intro e _ z _ hz
      rw [hQ]
      exact afterOutput_support A₀ (edgeOut f) (priorRow f w) (trans f)
        (priorRow_nonneg f w) e (Finset.mem_univ _) z hz)
    (by
      intro e he
      rw [hQ]
      exact hgood e he)
  refine ⟨C,hC,hCout,?_⟩
  intro e he
  obtain ⟨c,hc,h⟩ := hCov e he
  exact ⟨c,hc,overlap_to_past_counts f w X (f e.1) (f c.1) _ h⟩

end AffineCollision.Smoothing.IID
#print axioms AffineCollision.Smoothing.IID.actual_groups_counted_centers


/-! Exact two-operation sparse covers from one shared physical IID past.
Only output labels and their selected centers index the two alphabets. -/
namespace AffineCollision.Smoothing.IID
open Finset
open scoped BigOperators

theorem matchingPast_card_le_word {A G : Type*} [Fintype A] [DecidableEq G]
    [AddCommGroup G] (f : A → G) (hf : Function.Injective f) {n : ℕ} (w : PairWord A n) :
    (matchingPast f w).card ≤ Fintype.card A^n := by
  calc
    _ ≤ (Finset.univ : Finset (Word A n)).card := by
      apply Finset.card_le_card_of_injOn Prod.fst (fun _ _ => Finset.mem_univ _)
      intro u hu v hv h
      have hh : history f u = history f v :=
        ((Finset.mem_filter.mp hu).2).trans ((Finset.mem_filter.mp hv).2).symm
      refine Prod.ext h (funext fun j => hf ?_)
      have hj := congrFun hh j
      change f (u.1 j) + f (u.2 j) = f (v.1 j) + f (v.2 j) at hj
      rw [h] at hj
      exact add_left_cancel hj
    _ = _ := by simp [Word]

def CountedCover {A G : Type*} [Fintype A] [DecidableEq G] [AddCommGroup G]
    (f : A → G) {n : ℕ} (w : PairWord A n) (E : Finset (Edge A)) (T : ℝ) : Prop :=
  ∃ C : G → Finset (Edge A),
    (∀ y, ((C y).card : ℝ) ≤ 8*Real.exp T) ∧
    (∀ y, ∀ c ∈ C y, c ∈ E ∧ edgeOut f c=y) ∧
    ∀ e ∈ E, ∃ c ∈ C (edgeOut f e),
      ((Real.exp T)^2)⁻¹ * ((matchingPast f w).card : ℝ) ≤
        ∑ z ∈ aggSupport f n, (min (pastCount f w z)
          (pastCount f w (z+(f e.1-f c.1))) : ℝ)

theorem actual_iid_sparse_counted_covers {A G H : Type*} [Fintype A] [Nonempty A]
    [DecidableEq G] [DecidableEq H] [AddCommGroup G] [AddCommGroup H]
    (f : A → G) (g : A → H) (hf : Function.Injective f) (hg : Function.Injective g)
    (s : ℕ) (hs : 0<s) (K T : ℝ) (hK : 0<K)
    (hbudget : 4*Real.log (Fintype.card A : ℝ)/(s : ℝ) ≤ K/2)
    (hT : 0<T) (hG : 8≤Real.exp T) (hcut : K+1≤T/2) :
    ∃ t<s, ∃ i<2^t, ∃ w : PairWord A i, ∃ E : Finset (Edge A),
      ((Fintype.card A : ℝ)^2/2) ≤ (E.card : ℝ) ∧
        CountedCover f w E T ∧ CountedCover g w E T := by
  obtain ⟨t,ht,i,hi,w,E,hE,hgood⟩ :=
    actual_simultaneous_iid_smoothing f g hf hg s hs K hK hbudget
  exact ⟨t,ht,i,hi,w,E,hE,
    actual_groups_counted_centers f w E K T hT hG hcut (fun e he => (hgood e he).1),
    actual_groups_counted_centers g w E K T hT hG hcut (fun e he => (hgood e he).2)⟩

theorem finite_label_cover {E Y : Type*} [DecidableEq Y]
    (F : Finset E) (out : E → Y) (C : Y → Finset E) (m : ℝ)
    (hC : ∀ y, ((C y).card : ℝ)≤m)
    (chooseCenter : {e // e∈F} → E)
    (hchoose : ∀ e, chooseCenter e ∈ C (out e.1)) :
    ∃ labels : Finset (Y × E), ((labels.card : ℕ) : ℝ) ≤ m * ((F.image out).card : ℝ) ∧
      ∀ e : {e // e∈F}, (out e.1, chooseCenter e) ∈ labels := by
  classical
  let I := F.image out
  let L : Y → Finset (Y × E) := fun y => (C y).image (y, ·)
  let labels := I.biUnion L
  have hc : ∀ y, ((L y).card : ℝ) ≤ m := by
    intro y
    unfold L
    rw [Finset.card_image_of_injective _ (fun a b h => congrArg Prod.snd h)]
    exact hC y
  refine ⟨labels,?_,?_⟩
  · have hs : ((labels.card : ℕ) : ℝ) ≤ ↑(∑ y ∈ I, (L y).card) := by
      exact_mod_cast Finset.card_biUnion_le
    push_cast at hs
    apply hs.trans
    calc
      _ ≤ ∑ y ∈ I, m := Finset.sum_le_sum (fun y _ => hc y)
      _ = _ := by simp [I,nsmul_eq_mul,mul_comm]
  · intro e
    exact Finset.mem_biUnion.mpr ⟨out e.1,
      Finset.mem_image_of_mem out e.2, Finset.mem_image_of_mem _ (hchoose e)⟩

end AffineCollision.Smoothing.IID
#print axioms AffineCollision.Smoothing.IID.actual_iid_sparse_counted_covers
#print axioms AffineCollision.Smoothing.IID.finite_label_cover

