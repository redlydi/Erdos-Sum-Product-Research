import SumProduct.Reduction.ActualWalkCensor
import Mathlib.Tactic

/-! Exact extraction of a real Slopes layout from the alternating
rational walk, given its concrete transition and stationary-loss budgets. -/
namespace AffineCollision.ActualWalkMain
open scoped BigOperators
open AffineCollision.AdaptiveSurvival AffineCollision.ActualWalk AffineCollision.ActualCensor
open AffineCollision.Residual AffineCollision.RealWalk

noncomputable def ratKernel {X : Type*} [Fintype X] (q : X → ℚ) (K : X → X → ℝ)
    (x y : ℚ) : ℝ :=
  ∑ a, ∑ b, if q a = x ∧ q b = y then K a b else 0

theorem ratKernel_nonneg {X : Type*} [Fintype X] (q : X → ℚ) (K : X → X → ℝ)
    (hK : ∀ a b, 0 ≤ K a b) (x y : ℚ) : 0 ≤ ratKernel q K x y :=
  Finset.sum_nonneg fun a _ => Finset.sum_nonneg fun b _ => by
    split_ifs <;> first | exact hK a b | exact le_rfl

theorem ratKernel_exact {X : Type*} [Fintype X] [DecidableEq X]
    (q : X → ℚ) (hi : Function.Injective q) (K : X → X → ℝ) (x y : X) :
    ratKernel q K (q x) (q y) = K x y := by
  unfold ratKernel
  simp only [hi.eq_iff]
  calc
    _ = ∑ a, if a=x then K x y else 0 := by
      apply Finset.sum_congr rfl
      intro a _
      by_cases ha : a=x <;> simp [ha]
    _ = _ := by simp

noncomputable def M {X : Type*} [Fintype X] (q : X → ℚ) (KM : X → X → ℝ)
    (x r : ℚ) : ℝ := ratKernel q KM x (r*x)

noncomputable def P {X : Type*} [Fintype X] (q : X → ℚ) (KP : X → X → ℝ)
    (x h : ℚ) : ℝ := ratKernel q KP x (x+h)

theorem M_exact {X : Type*} [Fintype X] [DecidableEq X]
    (q : X → ℚ) (hi : Function.Injective q) (hq : ∀ x, q x ≠ 0)
    (KM : X → X → ℝ) (x y : X) :
    M q KM (q x) (q y/q x) = KM x y := by
  rw [M,div_mul_cancel₀ _ (hq _),ratKernel_exact q hi]

theorem P_exact {X : Type*} [Fintype X] [DecidableEq X]
    (q : X → ℚ) (hi : Function.Injective q) (KP : X → X → ℝ) (x y : X) :
    P q KP (q x) (q y-q x) = KP x y := by
  have he : q x + (q y-q x) = q y := by ring
  rw [P,he,ratKernel_exact q hi]

theorem all_pathCaps {X : Type*} [Fintype X] [DecidableEq X]
    (q : X → ℚ) (hi : Function.Injective q) (hq : ∀ x, q x ≠ 0)
    (KM KP : X → X → ℝ) (w : ℚ → ℝ) (Pcap : ℝ)
    (hMc : ∀ x y, KM x y ≤ w (q y/q x)) (hPc : ∀ x y, KP x y ≤ Pcap)
    (k : ℕ) (p : Hist X (2*k)) :
    pathCaps (M q KM) (P q KP) w Pcap (q (start (2*k) p)) (word q k p) := by
  induction k with
  | zero => trivial
  | succ k ih =>
    let x := q (last (2*k) p.1.1)
    let r := q p.1.2 / x
    let h := q p.2 - q p.1.2
    let a := start (2*k) p.1.1
    let u := word q k p.1.1
    have he := word_eval q hq k p.1.1
    have hm : r*x = q p.1.2 := div_mul_cancel₀ _ (hq _)
    change M q KM (eval (q a) u) r ≤ w r ∧ P q KP (r * eval (q a) u) h ≤ Pcap ∧
      pathCaps (M q KM) (P q KP) w Pcap (q a) u
    rw [show eval (q a) u = x from he,hm,M_exact q hi hq,P_exact q hi]
    exact ⟨hMc _ _,hPc _ _,ih p.1.1⟩

/-- All surviving words belong to the exact transition supports. If their
verified upper mass is below the available stationary lower mass, then
a prefix of length j<k, actually reached with positive weights, admits
the original Slopes layout, with its x-coordinates in the actual
reachable residual set and its y-coordinates in -H. -/
theorem layout_of_weighted_margin {X : Type*} [Fintype X] [DecidableEq X]
    (q : X → ℚ) (hi : Function.Injective q) (hq : ∀ x, q x ≠ 0)
    (π : X → ℝ) (hπ : ∀ x, 0 ≤ π x) (hπ1 : ∑ x, π x = 1)
    (KM KP : X → X → ℝ)
    (hM : ∀ x y, 0 ≤ KM x y) (hP : ∀ x y, 0 ≤ KP x y)
    (hrow : ∀ n x, ∑ y, kernel KM KP n x y ≤ 1)
    (hbal : ∀ n x y, π x * kernel KM KP n x y = π y * kernel KM KP n y x)
    (H R : Finset ℚ) (hrR : ∀ r ∈ R, 0 < r)
    (hsM : ∀ x y, KM x y ≠ 0 → q y/q x ∈ R)
    (hsP : ∀ x y, KP x y ≠ 0 → q y-q x ∈ H)
    (N k : ℕ) (Pcap wmax : ℝ) (w : ℚ → ℝ)
    (hPc0 : 0 ≤ Pcap) (hwmax : 0 ≤ wmax) (hw : ∀ r, 0 ≤ w r) (htop : ∀ r, w r ≤ wmax)
    (hMc : ∀ x y, KM x y ≤ w (q y/q x)) (hPc : ∀ x y, KP x y ≤ Pcap)
    (err : ℕ → ℝ)
    (hbase : ∀ n < 2*k, ∑ x, π x*(1-∑ y,kernel KM KP n x y) ≤ err n)
    (hmargin : (Fintype.card X : ℝ) * (((4*N^3:ℕ):ℝ)*Pcap*(∑ r ∈ R,w r))^k <
       1 - ∑ n ∈ Finset.range (2*k), (err n + if n%2=0 then (N:ℝ)*wmax else 0)) :
    ∃ j < k, ∃ p : Hist X (2*j),
      weights π (kept q KM KP H R (4*N^3)) (2*j) p ≠ 0 ∧
      ∃ S : SlopesLayout N, (∀ i, S.slope i ∈ R) ∧
      ∀ a, S.x a ∈ residuals H (ratios q (2*j) p) ∧ -S.y a ∈ H := by
  classical
  by_contra hNo
  let L := kept q KM KP H R (4*N^3)
  let K := kernel KM KP
  let censor n := if n%2=0 then (N:ℝ)*wmax else 0
  let Z : Finset ℚ := (Finset.univ : Finset X).image q
  have hL : ∀ n p y, 0 ≤ L n p y := kept_nonneg q KM KP hM hP H R _
  have hKL : ∀ n p y, L n p y ≤ K n (last n p) y := kept_le q KM KP hM hP H R _
  have hK : ∀ n x y, 0 ≤ K n x y := by
    intro n x y
    unfold K kernel
    split_ifs <;> first | exact hM .. | exact hP ..
  have hLoss : ∀ n < 2*k,
      ∑ e, weights π L n e * (1 - ∑ x, L n e x) ≤ err n + censor n := by
    intro n hn
    have hc : 0 ≤ censor n := by
      unfold censor
      split_ifs
      · exact mul_nonneg (Nat.cast_nonneg _) hwmax
      · exact le_rfl
    apply weighted_loss π hπ hπ1 L hL K hK hKL hrow hbal n (err n) (censor n) hc (hbase n hn)
    intro p hp
    by_cases hEven : n%2=0
    · obtain ⟨j,hj⟩ : ∃ j, n=2*j := ⟨n/2, by omega⟩
      subst n
      have hjk : j < k := by omega
      have hN := count_without_layout H R (ratios q (2*j) p) N hrR
        (fun hh => hNo ⟨j,hjk,p,hp,hh⟩)
      exact row_difference q hi hq KM KP w wmax hwmax hMc htop H R _ N _ p hN.le
    · simp [censor,K,L,kept,hEven]
  have hUpper : total π L (2*k) ≤ (Z.card : ℝ) * (((4*N^3:ℕ):ℝ)*Pcap*(∑ r ∈ R,w r))^k := by
    refine adaptive_upper q hi hq π hπ hπ1 L hL (M q KM) (P q KP)
      (fun x r => ratKernel_nonneg q KM hM x (r*x))
      (fun x h => ratKernel_nonneg q KP hP x (x+h)) ?_ ?_ H R Z _ k Pcap w hPc0 hw ?_
    · intro j p y
      rw [M_exact q hi hq]
      simpa only [K,kernel,ite_eq_left (show (2*j)%2=0 by omega)] using hKL (2*j) p y
    · intro j p y
      rw [P_exact q hi]
      simpa only [K,kernel,ite_eq_right (show ¬ (2*j+1)%2=0 by omega)] using hKL (2*j+1) p y
    · intro p hp
      obtain ⟨hrs,hper,hhs⟩ := surv_data q π KM KP H R _ hsM hsP k p hp
      exact ⟨Finset.mem_image_of_mem q (Finset.mem_univ _),hrs,hper,hhs,
        all_pathCaps q hi hq KM KP w Pcap hMc hPc k p⟩
  have hCard : Z.card = Fintype.card X := by
    rw [Finset.card_image_of_injective _ hi,Finset.card_univ]
  rw [hCard] at hUpper
  have hLower := survival_within π hπ1 L (fun n => err n + censor n) (2*k) hLoss
  exact (not_lt_of_ge (hLower.trans hUpper)) hmargin

#print axioms ratKernel_exact
#print axioms all_pathCaps
#print axioms layout_of_weighted_margin
end AffineCollision.ActualWalkMain

