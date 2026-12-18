import SumProduct.Reduction.ActualWalkAdapter
import SumProduct.Reduction.BadLayoutBranches
import Mathlib.Tactic

/-! Reject actual bad multipliers along surviving histories. Rejected
probability is bounded by the number of bad ratios, not by the number
of potential histories. -/
namespace AffineCollision.ActualCensor
open scoped BigOperators
open AffineCollision.AdaptiveSurvival AffineCollision.ActualWalk AffineCollision.Residual AffineCollision.RealWalk

def ratios {X : Type*} (q : X → ℚ) : (n : ℕ) → Hist X n → List ℚ
  | 0, _ => []
  | n+1, p =>
    if n % 2 = 0 then q p.2 / q (last n p.1) :: ratios q n p.1 else ratios q n p.1

theorem ratios_word {X : Type*} (q : X → ℚ) (k : ℕ) (p : Hist X (2*k)) :
    ratios q (2*k) p = multipliers (word q k p) := by
  induction k with
  | zero => rfl
  | succ k ih =>
    change ratios q (2*k+1+1) p = _ :: multipliers (word q k p.1.1)
    rw [ratios, ite_eq_right (by omega), ratios, ite_eq_left (by omega), ih]

noncomputable def badSet (H R : Finset ℚ) (cap : ℕ) (rs : List ℚ) : Finset ℚ := by
  classical
  exact R.filter (fun r => ∃ z : ℚ, cap < (physicalPairs H r rs z).card)

theorem admissible {H R : Finset ℚ} {cap : ℕ} {rs : List ℚ} {r : ℚ}
    (hr : r ∈ R) (hgood : r ∉ badSet H R cap rs) :
    ∀ z, (physicalPairs H r rs z).card ≤ cap := by
  classical
  intro z
  apply Nat.le_of_not_gt
  intro hh
  exact hgood (Finset.mem_filter.mpr ⟨hr,⟨z,hh⟩⟩)

noncomputable def kernel {X : Type*} (KM KP : X → X → ℝ) (n : ℕ) :
    X → X → ℝ := if n % 2 = 0 then KM else KP

noncomputable def kept {X : Type*} (q : X → ℚ) (KM KP : X → X → ℝ)
    (H R : Finset ℚ) (cap : ℕ) (n : ℕ) (p : Hist X n) (y : X) : ℝ :=
  if n % 2 = 0 ∧ q y / q (last n p) ∈ badSet H R cap (ratios q n p) then 0
    else kernel KM KP n (last n p) y

theorem kept_nonneg {X : Type*} (q : X → ℚ) (KM KP : X → X → ℝ)
    (hM : ∀ x y, 0 ≤ KM x y) (hP : ∀ x y, 0 ≤ KP x y)
    (H R : Finset ℚ) (cap : ℕ) (n : ℕ) (p : Hist X n) (y : X) :
    0 ≤ kept q KM KP H R cap n p y := by
  unfold kept kernel; split_ifs <;> first | exact le_rfl | exact hM .. | exact hP ..

theorem kept_le {X : Type*} (q : X → ℚ) (KM KP : X → X → ℝ)
    (hM : ∀ x y, 0 ≤ KM x y) (hP : ∀ x y, 0 ≤ KP x y)
    (H R : Finset ℚ) (cap : ℕ) (n : ℕ) (p : Hist X n) (y : X) :
    kept q KM KP H R cap n p y ≤ kernel KM KP n (last n p) y := by
  unfold kept kernel; split_ifs <;> first | exact le_rfl | exact hM .. | exact hP ..

theorem surv_data {X : Type*} (q : X → ℚ)
    (π : X → ℝ) (KM KP : X → X → ℝ) (H R : Finset ℚ) (cap : ℕ)
    (hsM : ∀ x y, KM x y ≠ 0 → q y / q x ∈ R)
    (hsP : ∀ x y, KP x y ≠ 0 → q y - q x ∈ H)
    (k : ℕ) (p : Hist X (2*k))
    (hpos : weights π (kept q KM KP H R cap) (2*k) p ≠ 0) :
    (∀ r ∈ multipliers (word q k p), r ∈ R) ∧
    permitted H cap (multipliers (word q k p)) ∧ ∀ a ∈ word q k p, a.2 ∈ H := by
  induction k with
  | zero => simp [word,multipliers,permitted]
  | succ k ih =>
    let r := q p.1.2 / q (last (2*k) p.1.1)
    let h := q p.2 - q p.1.2
    let L := kept q KM KP H R cap
    let rs := multipliers (word q k p.1.1)
    have hpos' : weights π L (2*k) p.1.1 * L (2*k) p.1.1 p.1.2 *
        L (2*k+1) p.1 p.2 ≠ 0 := hpos
    have hh := mul_ne_zero_iff.mp hpos'
    have hm := mul_ne_zero_iff.mp hh.1
    have hgood : r ∉ badSet H R cap rs := by
      intro hb
      apply hm.2
      have hb' : (2*k) % 2 = 0 ∧ r ∈ badSet H R cap (ratios q (2*k) p.1.1) :=
        ⟨by omega,by simpa only [ratios_word] using hb⟩
      exact ite_eq_left hb'
    have hkm : KM (last (2*k) p.1.1) p.1.2 ≠ 0 := by
      have hb : ¬ ((2*k) % 2 = 0 ∧ r ∈ badSet H R cap (ratios q (2*k) p.1.1)) := by
        simpa [ratios_word,show (2*k)%2=0 by omega] using hgood
      have hme := hm.2
      change (if (2*k)%2=0 ∧ r ∈ badSet H R cap (ratios q (2*k) p.1.1) then 0
        else kernel KM KP (2*k) (last (2*k) p.1.1) p.1.2) ≠ 0 at hme
      simpa only [ite_eq_right hb,kernel,ite_eq_left (show (2*k)%2=0 by omega)] using hme
    have hkp : KP p.1.2 p.2 ≠ 0 := by
      have hodd : ¬ (2*k+1)%2=0 := by omega
      simpa [L,kept,hodd,kernel,last] using hh.2
    obtain ⟨hrr,hperm,hhs⟩ := ih p.1.1 hm.1
    have hr := hsM _ _ hkm
    have hsh := hsP _ _ hkp
    refine ⟨?_,⟨hperm,admissible hr hgood⟩,?_⟩
    · intro a ha
      change a ∈ r :: rs at ha
      rcases List.mem_cons.mp ha with rfl | ha
      · exact hr
      · exact hrr _ ha
    · intro a ha
      change a ∈ (r,h) :: word q k p.1.1 at ha
      rcases List.mem_cons.mp ha with rfl | ha
      · exact hsh
      · exact hhs _ ha

/-- At each possible prefix, the bad-ratio cost is paid once per true
bad ratio. No replacement transition or row renormalization is made. -/
theorem row_difference {X : Type*} [Fintype X] [DecidableEq X]
    (q : X → ℚ) (hi : Function.Injective q) (hq : ∀ x, q x ≠ 0)
    (KM KP : X → X → ℝ) (w : ℚ → ℝ) (wmax : ℝ) (hwmax : 0 ≤ wmax)
    (hKcap : ∀ x y, KM x y ≤ w (q y / q x)) (hw : ∀ r, w r ≤ wmax)
    (H R : Finset ℚ) (cap bound : ℕ)
    (n : ℕ) (p : Hist X n)
    (hcount : (badSet H R cap (ratios q n p)).card ≤ bound) :
    (∑ y, kernel KM KP n (last n p) y) - (∑ y, kept q KM KP H R cap n p y) ≤
      if n%2=0 then (bound:ℝ)*wmax else 0 := by
  classical
  by_cases hn : n % 2 = 0
  · rw [ite_eq_left hn,← Finset.sum_sub_distrib]
    let B := badSet H R cap (ratios q n p)
    let r := fun y : X => q y / q (last n p)
    let D := Finset.univ.filter (fun y => r y ∈ B)
    have hDb : D.card ≤ B.card :=
      Finset.card_le_card_of_injOn r (fun _ hy => (Finset.mem_filter.mp hy).2)
        (fun _ _ _ _ hab => hi ((div_left_inj' (hq _)).mp hab))
    have he : (∑ y : X, (kernel KM KP n (last n p) y - kept q KM KP H R cap n p y)) =
        ∑ y ∈ D, KM (last n p) y := by
      unfold D
      rw [Finset.sum_filter]
      apply Finset.sum_congr rfl
      intro y _
      by_cases hh : r y ∈ B <;> simp [kept,kernel,hn,hh,r,B] at *
    rw [he]
    calc
      _ ≤ ∑ _y ∈ D, wmax := Finset.sum_le_sum (fun (y : X) _ => (hKcap _ y).trans (hw _))
      _ = (D.card:ℝ) * wmax := by rw [Finset.sum_const,nsmul_eq_mul]
      _ ≤ _ := mul_le_mul_of_nonneg_right (by exact_mod_cast hDb.trans hcount) hwmax
  · simp [hn,kept,kernel]

/-- Failing to extract from this actual prefix forces the stated
row-count bound by the genuine large-slope branch. -/
theorem count_without_layout (H R : Finset ℚ) (rs : List ℚ) (N : ℕ)
    (hR : ∀ r ∈ R, 0 < r)
    (hNo : ¬ ∃ X : SlopesLayout N,
       (∀ i, X.slope i ∈ R) ∧ ∀ a, X.x a ∈ residuals H rs ∧ -X.y a ∈ H) :
    (badSet H R (4*N^3) rs).card < N := by
  classical
  by_contra! hCount
  apply hNo
  obtain ⟨X,hX,hPts⟩ :=
    AffineCollision.LayoutBad.slopes_from_bad H (badSet H R (4*N^3) rs) rs N hCount
      (fun r hr => ⟨hR r (Finset.mem_filter.mp hr).1,(Finset.mem_filter.mp hr).2⟩)
  exact ⟨X,fun i => (Finset.mem_filter.mp (hX i)).1,hPts⟩

/-- Turn row censorship and the unpruned stationary losses into the
actual weighted losses of the history-dependent process. -/
theorem weighted_loss {X : Type*} [Fintype X] [DecidableEq X]
    (π : X → ℝ) (hπ : ∀ x, 0 ≤ π x) (hπ1 : ∑ x, π x = 1)
    (L : (n : ℕ) → Hist X n → X → ℝ) (hL : ∀ n p y, 0 ≤ L n p y)
    (K : ℕ → X → X → ℝ) (hK : ∀ n x y, 0 ≤ K n x y)
    (hsub : ∀ n p y, L n p y ≤ K n (last n p) y)
    (hrow : ∀ n x, ∑ y, K n x y ≤ 1)
    (hbal : ∀ n x y, π x * K n x y = π y * K n y x)
    (n : ℕ) (errBase errCensor : ℝ) (hec : 0 ≤ errCensor)
    (hbase : ∑ x, π x * (1 - ∑ y, K n x y) ≤ errBase)
    (hcensor : ∀ p : Hist X n, weights π L n p ≠ 0 →
      (∑ y, K n (last n p) y) - (∑ y, L n p y) ≤ errCensor) :
    ∑ p, weights π L n p * (1 - ∑ y, L n p y) ≤ errBase + errCensor := by
  have hd := domination π hπ L hL K hK hsub hrow hbal n
  have hn := weights_nonneg hπ L hL n
  have hm : (∑ p, weights π L n p) ≤ 1 := by
    have hh := marg_testing n (weights π L n) (fun _ => 1)
    simp only [mul_one] at hh
    rw [← hh,← hπ1]
    exact Finset.sum_le_sum (fun x _ => hd x)
  have he : ∀ p : Hist X n, weights π L n p ≠ 0 →
      1 - (∑ y, L n p y) ≤ (1-(∑ y, K n (last n p) y)) + errCensor := by
    intro p hp
    have hh := hcensor p hp
    linarith
  calc
    _ ≤ ∑ p, weights π L n p * ((1-(∑ y, K n (last n p) y)) + errCensor) :=
      Finset.sum_le_sum (fun p _ => by
        by_cases hp : weights π L n p = 0
        · simp [hp]
        · exact mul_le_mul_of_nonneg_left (he p hp) (hn p))
    _ = (∑ x, marg n (weights π L n) x * (1-(∑ y,K n x y))) +
        (∑ p, weights π L n p)*errCensor := by
      simp only [mul_add, Finset.sum_add_distrib]
      rw [← Finset.sum_mul, marg_testing n (weights π L n) (fun x => 1-∑ y,K n x y)]
    _ ≤ _ := add_le_add
      ((Finset.sum_le_sum (fun x _ => mul_le_mul_of_nonneg_right (hd x)
        (sub_nonneg.mpr (hrow n x)))).trans hbase)
      (by simpa only [one_mul] using mul_le_mul_of_nonneg_right hm hec)

/-- Lower survival requires weighted losses only before the chosen
finite moment, and nowhere on unreachable histories. -/
theorem survival_within {X : Type*} [Fintype X]
    (π : X → ℝ) (hπ : ∑ x, π x = 1)
    (L : (n : ℕ) → Hist X n → X → ℝ) (err : ℕ → ℝ) (k : ℕ)
    (hloss : ∀ n < k,
      ∑ e, weights π L n e * (1 - ∑ x, L n e x) ≤ err n) :
    1 - ∑ j ∈ Finset.range k, err j ≤ total π L k := by
  induction k with
  | zero =>
    simp only [Finset.range_zero, Finset.sum_empty, sub_zero]
    change (1 : ℝ) ≤ ∑ x : X, π x
    rw [hπ]
  | succ k ih =>
    have hk := hloss k (by omega)
    simp_rw [mul_sub,mul_one,Finset.sum_sub_distrib] at hk
    rw [show (∑ e, weights π L k e) = total π L k from rfl, ← total_step] at hk
    rw [Finset.sum_range_succ]
    have hh := ih (fun n hn => hloss n (by omega))
    linarith

#print axioms survival_within
#print axioms count_without_layout
#print axioms weighted_loss
#print axioms ratios_word
#print axioms admissible
#print axioms kept_nonneg
#print axioms kept_le
#print axioms surv_data
#print axioms row_difference
end AffineCollision.ActualCensor

