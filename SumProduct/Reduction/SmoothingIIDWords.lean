import SumProduct.Reduction.SmoothingPosterior
import Mathlib.Algebra.BigOperators.Fin
import Mathlib.Data.Fin.Tuple.Basic

/-! Complete-pair independent word model. The same finite physical source
of words is used for both operations; the operation enters only via a
label into an additive commutative group (use Additive for multiplication).
-/

noncomputable section
namespace AffineCollision.Smoothing.IID
open Finset
open scoped BigOperators

abbrev Word (A : Type*) (n : ℕ) := Fin n → A

def uni (A : Type*) [Fintype A] (_ : A) : ℝ :=
  (Fintype.card A : ℝ)⁻¹

theorem uni_nonneg (A : Type*) [Fintype A] (a : A) : 0 ≤ uni A a := by
  unfold uni
  positivity

theorem uni_total (A : Type*) [Fintype A] [Nonempty A] :
    ∑ a : A, uni A a=1 := by
  have hc : (Fintype.card A : ℝ) ≠ 0 := by exact_mod_cast Fintype.card_ne_zero
  simp [uni,nsmul_eq_mul,hc]

theorem uni_prod {A B : Type*} [Fintype A] [Fintype B]
    (x : A × B) : uni (A × B) x = uni A x.1*uni B x.2 := by
  unfold uni
  rw [Fintype.card_prod,Nat.cast_mul]
  by_cases ha : (Fintype.card A : ℝ)=0
  · simp [ha]
  by_cases hb : (Fintype.card B : ℝ)=0
  · simp [hb]
  field_simp [ha,hb]

def support {A B : Type*} [Fintype A] [DecidableEq B] (f : A → B) : Finset B :=
  Finset.univ.image f

theorem mem_support {A B : Type*} [Fintype A] [DecidableEq B] (f : A → B) (a : A) :
    f a ∈ support f := Finset.mem_image_of_mem f (Finset.mem_univ _)

theorem push_uniform_equiv {A B Z : Type*} [Fintype A] [Fintype B] [DecidableEq Z]
    (e : A ≃ B) (f : B → Z) (z : Z) :
    push (Finset.univ : Finset A) (f ∘ e) (uni A) z =
      push (Finset.univ : Finset B) f (uni B) z := by
  classical
  unfold push
  simp_rw [Finset.sum_filter]
  apply Fintype.sum_equiv e
  intro a
  simp [uni,Fintype.card_congr e]

def agg {A G : Type*} [AddCommMonoid G] {n : ℕ} (f : A → G) (w : Word A n) : G :=
  ∑ i, f (w i)

def history {A G : Type*} [Add G] {n : ℕ} (f : A → G) (w : Word A n × Word A n) : Word G n :=
  fun i => f (w.1 i) + f (w.2 i)

theorem history_total {A G : Type*} [AddCommMonoid G] {n : ℕ}
    (f : A → G) (w : Word A n × Word A n) :
    agg id (history f w) = agg f w.1 + agg f w.2 := by
  simp [agg,history,Finset.sum_add_distrib]

/-- Concatenation is an exact equivalence of independent addresses, not
an assumption on the distribution of their aggregated values. -/
def concat (A : Type*) (n m : ℕ) : (Word A n × Word A m) ≃ Word A (n+m) where
  toFun w := Fin.append w.1 w.2
  invFun v := (fun i => v (i.castAdd m), fun j => v (j.natAdd n))
  left_inv := by
    intro w
    apply Prod.ext <;> funext i <;> simp
  right_inv := by
    intro w
    funext i
    refine Fin.addCases (fun j => ?_) (fun j => ?_) i <;> simp

theorem concat_agg {A G : Type*} [AddCommMonoid G] {n m : ℕ}
    (f : A → G) (w : Word A n × Word A m) :
    agg f (concat A n m w) = agg f w.1 + agg f w.2 := by
  unfold agg
  rw [Fin.sum_univ_add]
  simp [concat]

def aggLaw {A G : Type*} [Fintype A] [DecidableEq G] [AddCommMonoid G]
    (f : A → G) (n : ℕ) : G → ℝ :=
  push (Finset.univ : Finset (Word A n)) (agg f) (uni (Word A n))

def aggSupport {A G : Type*} [Fintype A] [DecidableEq G] [AddCommMonoid G]
    (f : A → G) (n : ℕ) : Finset G :=
  support (agg (n:=n) f)

def aggEntropy {A G : Type*} [Fintype A] [DecidableEq G] [AddCommMonoid G]
    (f : A → G) (n : ℕ) : ℝ :=
  entropy (aggSupport f n) (aggLaw f n)

theorem aggEntropy_nonneg {A G : Type*} [Fintype A] [Nonempty A] [DecidableEq G]
    [AddCommMonoid G] (f : A → G) (n : ℕ) : 0≤aggEntropy f n := by
  unfold aggEntropy entropy
  have hp (g : G) : 0≤aggLaw f n g := Finset.sum_nonneg fun _ _ => uni_nonneg _ _
  have hm : (∑ g ∈ aggSupport f n, aggLaw f n g)=1 :=
    push_probability _ _ _ _ (fun a _ => mem_support _ a) (uni_total _)
  apply Finset.sum_nonneg
  intro g hg
  have hle : aggLaw f n g≤1 :=
    (Finset.single_le_sum (fun x _ => hp x) hg).trans_eq hm
  exact mul_nonneg_of_nonpos_of_nonpos (neg_nonpos.mpr (hp g)) (Real.log_nonpos (hp g) hle)

theorem aggEntropy_one {A G : Type*} [Fintype A] [Nonempty A] [DecidableEq G]
    [AddCommMonoid G] (f : A → G) (hf : Function.Injective f) :
    aggEntropy f 1 = Real.log (Fintype.card A : ℝ) := by
  have hagg : Function.Injective (agg (n:=1) f) := by
    intro x y he
    have hh : f (x 0)=f (y 0) := by simpa [agg,Fin.sum_univ_one] using he
    have hz := hf hh
    funext i
    fin_cases i
    exact hz
  have he := entropy_push_inj (Finset.univ : Finset (Word A 1)) (aggSupport f 1) (agg f)
    (uni (Word A 1)) (fun w _ => mem_support _ w) (fun u _ v _ h => hagg h)
  change aggEntropy f 1 = entropy (Finset.univ : Finset (Word A 1)) (uni (Word A 1)) at he
  rw [he]
  have hc : 0 < (Fintype.card A : ℝ) := by exact_mod_cast Fintype.card_pos
  unfold entropy uni
  rw [Finset.sum_const, nsmul_eq_mul, Finset.card_univ]
  simp only [Fintype.card_fun, Fintype.card_fin, pow_one, Real.log_inv]
  field_simp [hc.ne']

def condEntropy {A G : Type*} [Fintype A] [DecidableEq G] [AddCommMonoid G]
    (f : A → G) (n : ℕ) : ℝ :=
  let U := (Finset.univ : Finset (Word A n))
  let m := fun e : Word A n × Word A n => uni (Word A n) e.1*uni (Word A n) e.2
  ∑ r ∈ support (history (n:=n) f),
    push (U ×ˢ U) (history f) m r *
      entropy (aggSupport f n)
        (observedRows (U ×ˢ U) m (history f) (fun e => agg f e.1) (aggLaw f n) r)

theorem add_aggSupport {A G : Type*} [Fintype A] [DecidableEq G] [AddCommMonoid G]
    (f : A → G) (n m : ℕ) {x y : G} (hx : x ∈ aggSupport f n) (hy : y ∈ aggSupport f m) :
    x+y ∈ aggSupport f (n+m) := by
  obtain ⟨u,_,rfl⟩ := Finset.mem_image.mp hx
  obtain ⟨v,_,rfl⟩ := Finset.mem_image.mp hy
  exact Finset.mem_image.mpr ⟨concat A n m (u,v), Finset.mem_univ _, concat_agg f (u,v)⟩

theorem aggLaw_append {A G : Type*} [Fintype A] [DecidableEq G] [AddCommMonoid G]
    (f : A → G) (n m : ℕ) (z : G) :
    push (aggSupport f n ×ˢ aggSupport f m) (fun x : G × G => x.1+x.2)
      (fun x => aggLaw f n x.1*aggLaw f m x.2) z = aggLaw f (n+m) z := by
  have he := push_independent (Finset.univ : Finset (Word A n))
    (Finset.univ : Finset (Word A m)) (aggSupport f n) (aggSupport f m)
    (agg f) (agg f) (fun x : G × G => x.1+x.2)
    (uni (Word A n)) (uni (Word A m))
    (fun w _ => mem_support _ w) (fun w _ => mem_support _ w) z
  unfold aggLaw
  rw [← he]
  have hv := push_uniform_equiv (concat A n m) (agg f) z
  rw [← hv]
  simp only [Finset.univ_product_univ,Function.comp_def,concat_agg]
  exact congrArg (fun p => push Finset.univ (fun x : Word A n × Word A m => agg f x.1+agg f x.2) p z)
    (funext (fun x => (uni_prod x).symm))

/-- Instantiates the actual independent-half budget on complete-pair iid
words, with fine observation the full ordered vector of edge outputs. -/
theorem actual_word_half_budget {A G : Type*} [Fintype A] [Nonempty A] [DecidableEq G]
    [AddCommGroup G] (f : A → G) (n : ℕ) :
    condEntropy f n ≤ 2*aggEntropy f n - aggEntropy f (n+n) := by
  classical
  let U := (Finset.univ : Finset (Word A n))
  let p := uni (Word A n)
  have he := actual_independent_half_budget U U (aggSupport f n) (aggSupport f n)
    (support (history (n:=n) f)) (aggSupport f (n+n))
    p p (agg f) (agg f) (history f) (agg id)
    (fun x : G × G => x.1+x.2)
    (fun a _ => uni_nonneg _ a) (fun a _ => uni_nonneg _ a)
    (uni_total _) (uni_total _)
    (fun a _ => mem_support _ a) (fun a _ => mem_support _ a)
    (fun w _ => mem_support _ w)
    (by
      intro r hr
      obtain ⟨w,_,rfl⟩ := Finset.mem_image.mp hr
      rw [history_total]
      exact add_aggSupport f n n (mem_support _ w.1) (mem_support _ w.2))
    (by
      intro x hx
      exact add_aggSupport f n n (Finset.mem_product.mp hx).1 (Finset.mem_product.mp hx).2)
    (fun w _ => history_total f w)
    (by
      intro x _ y _ hsum hfirst
      apply Prod.ext hfirst
      exact add_left_cancel (by simpa only [hfirst] using hsum))
  dsimp only at he
  change condEntropy f n ≤
    aggEntropy f n + aggEntropy f n -
      entropy (aggSupport f (n+n))
        (push (aggSupport f n ×ˢ aggSupport f n) (fun x : G × G => x.1+x.2)
          (fun x => aggLaw f n x.1*aggLaw f n x.2)) at he
  have hm : push (aggSupport f n ×ˢ aggSupport f n) (fun x : G × G => x.1+x.2)
      (fun x => aggLaw f n x.1*aggLaw f n x.2) = aggLaw f (n+n) :=
    funext (aggLaw_append f n n)
  rw [hm] at he
  change condEntropy f n ≤ aggEntropy f n + aggEntropy f n - aggEntropy f (n+n) at he
  linarith

theorem actual_dyadic_half_budget {A G : Type*} [Fintype A] [Nonempty A] [DecidableEq G]
    [AddCommGroup G] (f : A → G) (t : ℕ) :
    condEntropy f (2^t) ≤ 2*aggEntropy f (2^t) - aggEntropy f (2^(t+1)) := by
  rw [pow_succ, Nat.mul_two]
  exact actual_word_half_budget f (2^t)

end AffineCollision.Smoothing.IID
#print axioms AffineCollision.Smoothing.IID.actual_word_half_budget
#print axioms AffineCollision.Smoothing.IID.actual_dyadic_half_budget

