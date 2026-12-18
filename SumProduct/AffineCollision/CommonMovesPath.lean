import SumProduct.AffineCollision.CommonMovesKernel
import SumProduct.AffineCollision.CommonMovesAtom
import Mathlib.Algebra.BigOperators.Group.Finset.Piecewise
import Mathlib.Data.Fintype.Sum
import Mathlib.Data.Fintype.Prod
import Mathlib.Data.Fintype.Pi

open scoped BigOperators
namespace AffineCollision
namespace CommonMoves

set_option linter.unusedSectionVars false
set_option linter.unusedVariables false
universe u
abbrev Words (ι : Type u) : ℕ → Type u
  | 0 => PUnit.{u+1}
  | k+1 => ι × Words ι k

instance wordsFintype {ι : Type u} [Fintype ι] : (k : ℕ) → Fintype (Words ι k)
  | 0 => inferInstanceAs (Fintype PUnit.{u+1})
  | k+1 => by
      letI : Fintype (Words ι k) := wordsFintype (ι := ι) k
      change Fintype (ι × Words ι k)
      exact inferInstance

noncomputable def wt {ι : Type*} (w : ι → ℝ) : {k : ℕ} → Words ι k → ℝ
  | 0, _ => 1
  | k+1, z => w z.1 * wt w z.2

lemma wt_nonneg {ι : Type*} {w : ι → ℝ} (hw : ∀ i, 0 ≤ w i) :
    ∀ {k : ℕ} (u : Words ι k), 0 ≤ wt w u := by
  intro k
  induction k with
  | zero => intro u; exact zero_le_one
  | succ k ih => intro u; exact mul_nonneg (hw u.1) (ih u.2)

def wordVal {ι G : Type*} [AddMonoid G] (v : ι → G) : {k : ℕ} → Words ι k → G
  | 0, _ => 0
  | k+1, z => v z.1 + wordVal v z.2

noncomputable def transition {ι X : Type*} [Fintype ι] [DecidableEq X]
    (w : ι → ℝ) (advance : X → ι → Option X) (x y : X) : ℝ :=
  ∑ i, if advance x i = some y then w i else 0

def optVal {X : Type*} (f : X → ℝ) (z : Option X) : ℝ :=
  z.elim 0 f

lemma action_eq {ι X : Type*} [Fintype ι] [Fintype X] [DecidableEq X]
    (w : ι → ℝ) (advance : X → ι → Option X) (f : X → ℝ) (x : X) :
    act (transition w advance) f x = ∑ i, w i * optVal f (advance x i) := by
  classical
  unfold act transition
  simp_rw [Finset.sum_mul]
  rw [Finset.sum_comm]
  apply Finset.sum_congr rfl
  intro i hi
  cases h : advance x i with
  | none => simp [optVal]
  | some y => simp [optVal,ite_mul,eq_comm (a := y)]

def run {ι X : Type*} (advance : X → ι → Option X) :
    {k : ℕ} → Words ι k → Words ι k → X → Option X
  | 0, _, _, x => some x
  | k+1, u, v, x => do
      let y ← advance x u.1
      let z ← advance y v.1
      run advance u.2 v.2 z

def hit {X : Type*} (z : Option X) : ℝ := optVal (fun _ => 1) z

lemma sumWords_succ {ι : Type*} [Fintype ι] {k : ℕ}
    (f : Words ι (k+1) → Words ι (k+1) → ℝ) :
    (∑ u, ∑ v, f u v) =
      ∑ i : ι, ∑ j : ι, ∑ u : Words ι k, ∑ v : Words ι k, f (i,u) (j,v) := by
  change (∑ u : ι × Words ι k, ∑ v : ι × Words ι k, f u v) = _
  simp only [Fintype.sum_prod_type]
  exact Finset.sum_congr rfl fun _ _ => Finset.sum_comm

lemma iter_eq_runs {ι X : Type*} [Fintype ι] [Fintype X] [DecidableEq X]
    (w : ι → ℝ) (advance : X → ι → Option X) (m : ℕ) (x : X) :
    iter (transition w advance) (2*m) x =
      ∑ u : Words ι m, ∑ v : Words ι m, wt w u * wt w v * hit (run advance u v x) := by
  induction m generalizing x with
  | zero =>
    simp [iter,wt,run,hit,optVal,Words]
  | succ m ih =>
    rw [sumWords_succ]
    rw [show 2*(m+1) = (2*m+1)+1 by omega, iter, action_eq]
    apply Finset.sum_congr rfl
    intro i hi
    cases h₁ : advance x i with
    | none => simp [h₁,run,hit,optVal]
    | some y =>
      simp only [optVal,Option.elim_some]
      rw [iter,action_eq,Finset.mul_sum]
      apply Finset.sum_congr rfl
      intro j hj
      cases h₂ : advance y j with
      | none => simp [h₁,h₂,run,hit,optVal]
      | some z =>
        simp only [optVal,Option.elim_some]
        rw [ih z]
        simp only [Finset.mul_sum]
        apply Finset.sum_congr rfl
        intro u hu
        apply Finset.sum_congr rfl
        intro v hv
        have hrun : run advance (k := m+1) (i,u) (j,v) x =
            run advance u v z := by simp [run,h₁,h₂]
        rw [hrun]
        simp only [wt]
        ring

variable {ι W G : Type*} [Fintype ι] [Fintype W] [DecidableEq W] [AddCommGroup G]

noncomputable def pointAt (place : W → G) (z : G) : Option W := by
  classical
  exact if h : ∃ q, place q = z then some (Classical.choose h) else none

lemma pointAt_iff (place : W → G) (inj : Function.Injective place) (z : G) (q : W) :
    pointAt place z = some q ↔ place q = z := by
  classical
  unfold pointAt
  split_ifs with h
  · simp only [Option.some.injEq]
    constructor
    · intro he
      rw [← he]; exact Classical.choose_spec h
    · intro he
      exact inj ((Classical.choose_spec h).trans he.symm)
  · have hh : place q ≠ z := fun he => h ⟨q,he⟩
    simp [hh]

def isLeft : W ⊕ W → Bool
  | .inl _ => true
  | .inr _ => false

def loc (place : W → G) : W ⊕ W → G := Sum.elim place place

noncomputable def boardMove (place : W → G) (v : ι → G) :
    W ⊕ W → ι → Option (W ⊕ W)
  | .inl x,i => (pointAt place (place x+v i)).map Sum.inr
  | .inr x,i => (pointAt place (place x-v i)).map Sum.inl

lemma boardMove_left_right (place : W → G) (inj : Function.Injective place) (v : ι → G)
    (a b : W) (i : ι) :
    boardMove place v (.inl a) i = some (.inr b) ↔ place b = place a + v i := by
  unfold boardMove
  rw [← pointAt_iff place inj (place a+v i) b]
  cases hp : pointAt place (place a+v i) <;> simp [hp]

lemma boardMove_right_left (place : W → G) (inj : Function.Injective place) (v : ι → G)
    (a b : W) (i : ι) :
    boardMove place v (.inr a) i = some (.inl b) ↔ place b = place a - v i := by
  unfold boardMove
  rw [← pointAt_iff place inj (place a-v i) b]
  cases hp : pointAt place (place a-v i) <;> simp [hp]

lemma boardMove_left_left (place : W → G) (v : ι → G) (a b : W) (i : ι) :
    boardMove place v (.inl a) i ≠ some (.inl b) := by
  unfold boardMove
  cases pointAt place (place a + v i) <;> simp

lemma boardMove_right_right (place : W → G) (v : ι → G) (a b : W) (i : ι) :
    boardMove place v (.inr a) i ≠ some (.inr b) := by
  unfold boardMove
  cases pointAt place (place a - v i) <;> simp

lemma board_symm (place : W → G) (inj : Function.Injective place) (v : ι → G)
    (w : ι → ℝ) (a b : W ⊕ W) :
    transition w (boardMove place v) a b = transition w (boardMove place v) b a := by
  unfold transition
  cases a with
  | inl a =>
    cases b with
    | inl b => simp [boardMove_left_left]
    | inr b =>
      apply Finset.sum_congr rfl
      intro i hi
      have hh : boardMove place v (.inl a) i = some (.inr b) ↔
          boardMove place v (.inr b) i = some (.inl a) := by
        rw [boardMove_left_right place inj v a b i,boardMove_right_left place inj v b a i,
          eq_sub_iff_add_eq]
        exact eq_comm
      simp only [hh]
  | inr a =>
    cases b with
    | inr b => simp [boardMove_right_right]
    | inl b =>
      apply Finset.sum_congr rfl
      intro i hi
      have hh : boardMove place v (.inr a) i = some (.inl b) ↔
          boardMove place v (.inl b) i = some (.inr a) := by
        rw [boardMove_left_right place inj v b a i,boardMove_right_left place inj v a b i,
          eq_sub_iff_add_eq]
        exact eq_comm
      simp only [hh]

lemma boardMove_sound (place : W → G) (inj : Function.Injective place) (v : ι → G)
    {a b : W ⊕ W} {i : ι} (h : boardMove place v a i = some b) :
    isLeft b = !isLeft a ∧
      loc place b = loc place a + if isLeft a then v i else -v i := by
  cases a with
  | inl a =>
    cases b with
    | inl b => exact False.elim (boardMove_left_left place v a b i h)
    | inr b => exact ⟨rfl, by simpa [isLeft,loc] using
        (boardMove_left_right place inj v a b i).mp h⟩
  | inr a =>
    cases b with
    | inr b => exact False.elim (boardMove_right_right place v a b i h)
    | inl b => exact ⟨rfl,by simpa [isLeft,loc,sub_eq_add_neg] using
        (boardMove_right_left place inj v a b i).mp h⟩

def oriented (v : ι → G) {k : ℕ} (a : W ⊕ W) (u : Words ι k) : G :=
  if isLeft a then wordVal v u else -wordVal v u

lemma run_sound (place : W → G) (inj : Function.Injective place) (v : ι → G)
    {m : ℕ} (u v' : Words ι m) (a b : W ⊕ W)
    (h : run (boardMove place v) u v' a = some b) :
    isLeft b = isLeft a ∧
      loc place b = loc place a + (oriented v a u - oriented v a v') := by
  induction m generalizing a b with
  | zero =>
    simp [run] at h
    subst b
    simp [oriented, wordVal]
  | succ m ih =>
    cases h₁ : boardMove place v a u.1 with
    | none => simp [run,h₁] at h
    | some x =>
      cases h₂ : boardMove place v x v'.1 with
      | none => simp [run,h₁,h₂] at h
      | some y =>
        have h₃ : run (boardMove place v) u.2 v'.2 y = some b := by
          simpa [run,h₁,h₂] using h
        have hx := boardMove_sound place inj v h₁
        have hy := boardMove_sound place inj v h₂
        have hz := ih u.2 v'.2 y b h₃
        have hy' : isLeft y = isLeft a := by rw [hy.1,hx.1]; simp
        refine ⟨hz.1.trans hy',?_⟩
        rw [hz.2,hy.2,hx.2]
        unfold oriented
        simp only [wordVal,hy',hx.1]
        cases hs : isLeft a <;> simp <;> abel

end CommonMoves
end AffineCollision

