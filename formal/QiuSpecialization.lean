import Lean

/-! Independent finite sampling for the polynomial specialization in Qiu, Lemma 9.2.
Each block has a fixed index type of distinct exponents; unused coefficients are zero.
The sample list may repeat points (so rational empirical weights are allowed).
No additive-combinatorial or geometric axiom is assumed.
-/
namespace Qiu.Specialization

def count {X : Type} : List X → (X → Nat) → Nat
  | [], _ => 0
  | x :: xs, f => f x + count xs f

theorem count_mono {X : Type} (s : List X) {f g : X → Nat} (h : ∀ x, f x ≤ g x) :
    count s f ≤ count s g := by
  induction s with
  | nil => exact Nat.le_refl _
  | cons x s ih => exact Nat.add_le_add (h x) ih

theorem count_scale {X : Type} (s : List X) (c : Nat) (f : X → Nat) :
    count s (fun x => c * f x) = c * count s f := by
  induction s with
  | nil => simp [count]
  | cons x s ih => simp [count, ih, Nat.mul_add]

theorem count_add {X : Type} (s : List X) (f g : X → Nat) :
    count s (fun x => f x + g x) = count s f + count s g := by
  induction s with
  | nil => rfl
  | cons x s ih => simp only [count, ih]; omega

theorem count_const {X : Type} (s : List X) (c : Nat) :
    count s (fun _ => c) = c * s.length := by
  induction s with
  | nil => simp [count]
  | cons x s ih => simp [count, ih, Nat.mul_succ, Nat.add_comm]

def Args (X : Type) : Nat → Type
  | 0 => Unit
  | n+1 => X × Args X n

def mass {X : Type} (s : List X) : (m : Nat) → (Args X m → Nat) → Nat
  | 0, f => f ()
  | n+1, f => mass s n (fun ys => count s (fun x => f (x, ys)))

theorem mass_mono {X : Type} (s : List X) (m : Nat) (f g : Args X m → Nat)
    (h : ∀ x, f x ≤ g x) : mass s m f ≤ mass s m g := by
  induction m with
  | zero => exact h ()
  | succ m ih => exact ih _ _ (fun ys => count_mono s (fun x => h (x,ys)))

theorem mass_scale {X : Type} (s : List X) (m c : Nat) (f : Args X m → Nat) :
    mass s m (fun x => c * f x) = c * mass s m f := by
  induction m with
  | zero => rfl
  | succ m ih => simp only [mass, count_scale, ih]

theorem mass_add {X : Type} (s : List X) (m : Nat) (f g : Args X m → Nat) :
    mass s m (fun x => f x + g x) = mass s m f + mass s m g := by
  induction m with
  | zero => rfl
  | succ m ih => simp only [mass, count_add, ih]

theorem mass_const {X : Type} (s : List X) (m c : Nat) :
    mass s m (fun _ => c) = c * s.length ^ m := by
  induction m generalizing c with
  | zero => simp [mass]
  | succ m ih =>
    simp only [mass, count_const, ih, Nat.pow_succ]
    ac_rfl

def Tensor (I : Nat → Type) (R : Type) : Nat → Type
  | 0 => R
  | m+1 => I m → Tensor I R m

def nonzero {I : Nat → Type} {R : Type} [Zero R] : (m : Nat) → Tensor I R m → Prop
  | 0, c => c ≠ (0 : R)
  | m+1, p => ∃ i, nonzero m (p i)

def linearForm {I X R : Type} [Zero R] [Add R] [Mul R] (support : List I)
    (monomial : I → X → R) (a : I → R) (x : X) : R :=
  (support.map fun i => a i * monomial i x).foldr (· + ·) 0

def eval {I : Nat → Type} {X R : Type} (L : (k : Nat) → (I k → R) → X → R) :
    (m : Nat) → Tensor I R m → Args X m → R
  | 0, c, _ => c
  | m+1, p, (x, xs) => L m (fun i => eval L m (p i) xs) x

def hit {R : Type} [Zero R] [DecidableEq R] (r : R) : Nat := if r = 0 then 1 else 0

theorem hit_le_one {R : Type} [Zero R] [DecidableEq R] (r : R) : hit r ≤ 1 := by
  unfold hit; split <;> decide

/-- If every formally nonzero one-block coefficient vector has at most B zero
samples, a formally nonzero m-block tensor has at most the union-bound fraction
m * B / N of zeros among the N^m independent tuples (denominator-free). -/
theorem tensor_bound {I : Nat → Type} {X R : Type} [Zero R] [DecidableEq R]
    (s : List X) (L : (k : Nat) → (I k → R) → X → R) (B m : Nat)
    (hB : ∀ k, k < m → ∀ a : I k → R, (∃ i, a i ≠ 0) → count s (fun x => hit (L k a x)) ≤ B)
    (p : Tensor I R m) (hp : nonzero m p) :
    s.length * mass s m (fun x => hit (eval L m p x)) ≤ m * B * s.length ^ m := by
  induction m with
  | zero => simp [eval, mass, hit, show p ≠ (0 : R) from hp]
  | succ m ih =>
    obtain ⟨j,hj⟩ := hp
    have H := ih (fun k hk => hB k (Nat.lt_trans hk (Nat.lt_succ_self m))) (p j) hj
    let bad := fun ys => hit (eval L m (p j) ys)
    have fiber (ys : Args X m) :
        count s (fun x => hit (L m (fun i => eval L m (p i) ys) x)) ≤
          B + s.length * bad ys := by
      by_cases h : eval L m (p j) ys = 0
      · have maxB := count_mono s (fun x => hit_le_one (L m (fun i => eval L m (p i) ys) x))
        rw [count_const, Nat.one_mul] at maxB
        simpa [bad, hit, h] using (Nat.le_trans maxB (Nat.le_add_left _ B))
      · have small := hB m (Nat.lt_succ_self m) (fun i => eval L m (p i) ys) ⟨j,h⟩
        simpa [bad, hit, h] using small
    have total := mass_mono s m _ _ fiber
    rw [mass_add, mass_const, mass_scale] at total
    change s.length * mass s m _ ≤ (m+1) * B * s.length ^ (m+1)
    calc
      _ ≤ s.length * (B * s.length ^ m + s.length * mass s m bad) :=
        Nat.mul_le_mul_left _ total
      _ = (B * s.length ^ m + s.length * mass s m bad) * s.length := Nat.mul_comm _ _
      _ ≤ (B * s.length ^ m + m * B * s.length ^ m) * s.length :=
        Nat.mul_le_mul_right _ (Nat.add_le_add_left H _)
      _ = _ := by
        simp only [Nat.succ_mul, Nat.add_mul, Nat.pow_succ]
        ac_rfl

/-- A direct constructive-in-statement specialization alternative. For the common
uniform row law, there is a one-block relation beating any cutoff B whose
m-fold union bound is exceeded. The coefficient index type, hence the allowed
exponents, belongs to a single block k < m. -/
theorem exists_one_block {I : Nat → Type} {X R : Type} [Zero R] [DecidableEq R]
    (s : List X) (L : (k : Nat) → (I k → R) → X → R) (B m : Nat) (p : Tensor I R m)
    (hp : nonzero m p)
    (h : m * B * s.length ^ m < s.length * mass s m (fun x => hit (eval L m p x))) :
    ∃ k, k < m ∧ ∃ a : I k → R, (∃ i, a i ≠ 0) ∧ B < count s (fun x => hit (L k a x)) := by
  classical
  apply Classical.byContradiction
  intro hn
  apply Nat.not_lt_of_ge (tensor_bound s L B m (fun k hk a ha => ?_) p hp) h
  exact Nat.le_of_not_gt (fun hh => hn ⟨k,hk,a,ha,hh⟩)

#print axioms tensor_bound
#print axioms exists_one_block
end Qiu.Specialization
