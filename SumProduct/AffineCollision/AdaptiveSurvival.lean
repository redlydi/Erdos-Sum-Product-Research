import Mathlib.Algebra.BigOperators.Ring.Finset
import Mathlib.Data.Fintype.Prod
import Mathlib.Basic.Real.Basic
import Mathlib.Tactic

/-! Marginal domination for weighted walks with deletions depending on the entire
past. A deleted path retains zero weight. No stationarity of the deleted chain is assumed. -/

namespace AffineCollision.AdaptiveSurvival
open scoped BigOperators

def Hist (X : Type*) : ℕ → Type _
  | 0 => X
  | k+1 => Hist X k × X

instance histFintype (X : Type*) [Fintype X] : (k : ℕ) → Fintype (Hist X k)
  | 0 => inferInstanceAs (Fintype X)
  | k+1 =>
    letI : Fintype (Hist X k) := histFintype X k
    inferInstanceAs (Fintype (Hist X k × X))

def last {X : Type*} : (k : ℕ) → Hist X k → X
  | 0, x => x
  | _+1, p => p.2

noncomputable def weights {X : Type*} (π : X → ℝ)
    (L : (k : ℕ) → Hist X k → X → ℝ) : (k : ℕ) → Hist X k → ℝ
  | 0, x => π x
  | k+1, p => weights π L k p.1 * L k p.1 p.2

noncomputable def marg {X : Type*} [Fintype X] [DecidableEq X]
    (k : ℕ) (w : Hist X k → ℝ) (x : X) : ℝ :=
  ∑ e, if last k e = x then w e else 0

theorem marg_zero {X : Type*} [Fintype X] [DecidableEq X] (π : X → ℝ)
    (L : (k : ℕ) → Hist X k → X → ℝ) (x : X) :
    marg 0 (weights π L 0) x = π x := by
  change (∑ e : X, if e = x then π e else 0) = π x
  simp

theorem marg_step {X : Type*} [Fintype X] [DecidableEq X] (π : X → ℝ)
    (L : (k : ℕ) → Hist X k → X → ℝ) (k : ℕ) (x : X) :
    marg (k+1) (weights π L (k+1)) x = ∑ e, weights π L k e * L k e x := by
  unfold marg
  change (∑ e : Hist X k × X, if e.2 = x then weights π L k e.1 * L k e.1 e.2 else 0) = _
  rw [Fintype.sum_prod_type]
  apply Finset.sum_congr rfl
  intro e _
  simp

theorem marg_testing {X : Type*} [Fintype X] [DecidableEq X] (k : ℕ)
    (w : Hist X k → ℝ) (f : X → ℝ) :
    ∑ x, marg k w x * f x = ∑ e, w e * f (last k e) := by
  unfold marg
  simp_rw [Finset.sum_mul]
  rw [Finset.sum_comm]
  apply Finset.sum_congr rfl
  intro e _
  simp [eq_comm (a := last k e)]

theorem weights_nonneg {X : Type*} {π : X → ℝ}
    (hπ : ∀ x, 0 ≤ π x) (L : (k : ℕ) → Hist X k → X → ℝ)
    (hL : ∀ k e x, 0 ≤ L k e x) :
    ∀ k e, 0 ≤ weights π L k e := by
  intro k
  induction k with
  | zero => exact hπ
  | succ k ih =>
    rintro ⟨e,x⟩
    exact mul_nonneg (ih e) (hL k e x)

/-- If row sums of a nonnegative reversible kernel are at most one, the
stationary reference dominates all marginal laws after history-based deletions. -/
theorem domination {X : Type*} [Fintype X] [DecidableEq X] (π : X → ℝ)
    (hπ : ∀ x, 0 ≤ π x) (L : (k : ℕ) → Hist X k → X → ℝ)
    (hL : ∀ k e x, 0 ≤ L k e x)
    (K : ℕ → X → X → ℝ) (hK : ∀ k x y, 0 ≤ K k x y)
    (hsub : ∀ k e x, L k e x ≤ K k (last k e) x)
    (hrow : ∀ k x, ∑ y, K k x y ≤ 1)
    (hbal : ∀ k x y, π x * K k x y = π y * K k y x) :
    ∀ k x, marg k (weights π L k) x ≤ π x := by
  intro k
  induction k with
  | zero => intro x; rw [marg_zero]
  | succ k ih =>
    intro x
    rw [marg_step]
    calc
      (∑ e, weights π L k e * L k e x)
          ≤ ∑ e, weights π L k e * K k (last k e) x :=
        Finset.sum_le_sum fun e _ =>
          mul_le_mul_of_nonneg_left (hsub k e x) (weights_nonneg hπ L hL k e)
      _ = ∑ y, marg k (weights π L k) y * K k y x := (marg_testing k (weights π L k) (fun y => K k y x)).symm
      _ ≤ ∑ y, π y * K k y x :=
        Finset.sum_le_sum fun y _ => mul_le_mul_of_nonneg_right (ih y) (hK k y x)
      _ = π x * ∑ y, K k x y := by
        simp_rw [hbal k _ x]
        rw [Finset.mul_sum]
      _ ≤ π x := by simpa using mul_le_mul_of_nonneg_left (hrow k x) (hπ x)

noncomputable def total {X : Type*} [Fintype X] (π : X → ℝ)
    (L : (k : ℕ) → Hist X k → X → ℝ) (k : ℕ) : ℝ :=
  ∑ e, weights π L k e

theorem total_step {X : Type*} [Fintype X] (π : X → ℝ)
    (L : (k : ℕ) → Hist X k → X → ℝ) (k : ℕ) :
    total π L (k+1) = ∑ e, weights π L k e * (∑ x, L k e x) := by
  unfold total
  change (∑ p : Hist X k × X, weights π L k p.1 * L k p.1 p.2) = _
  rw [Fintype.sum_prod_type]
  simp_rw [Finset.mul_sum]

/-- Survival from the sum of *actual weighted* losses, not a rowwise loss
hypothesis on the histories. This accommodates the deletion of small groups. -/
theorem survival {X : Type*} [Fintype X] (π : X → ℝ) (hπ : ∑ x, π x = 1)
    (L : (k : ℕ) → Hist X k → X → ℝ) (err : ℕ → ℝ)
    (hloss : ∀ k, ∑ e, weights π L k e * (1 - ∑ x, L k e x) ≤ err k) :
    ∀ k, 1 - ∑ j ∈ Finset.range k, err j ≤ total π L k := by
  intro k
  induction k with
  | zero =>
    simp only [Finset.range_zero, Finset.sum_empty, sub_zero]
    change (1 : ℝ) ≤ ∑ x : X, π x
    rw [hπ]
  | succ k ih =>
    have hk := hloss k
    simp_rw [mul_sub, mul_one, Finset.sum_sub_distrib] at hk
    rw [show (∑ e, weights π L k e) = total π L k from rfl, ← total_step] at hk
    rw [Finset.sum_range_succ]
    linarith

#print axioms domination
#print axioms survival

end AffineCollision.AdaptiveSurvival
