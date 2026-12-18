import SumProduct.Reduction.RationalWalkConstraints
import Mathlib.Algebra.BigOperators.Ring.Finset
import Mathlib.Basic.Real.Basic
import Mathlib.Algebra.Order.BigOperators.Group.Finset
import Mathlib.Tactic.Ring

/-! Exact real survival upper bound for genuine rational product-then-sum
walks whose reachable residuals have at most `cap` backwards branches.
History-dependent deletions are permitted: the mass retained for an
actual valid word can be any nonnegative quantity dominated by its
undeleted replay mass. No count of labels is substituted for point paths. -/
namespace AffineCollision.RealWalk
open scoped BigOperators
open AffineCollision.Residual

def ratioWords (R : Finset ℚ) : ℕ → Finset (List ℚ)
  | 0 => {[]}
  | k+1 => R.biUnion (fun r => (ratioWords R k).image (List.cons r))

theorem mem_ratioWords (R : Finset ℚ) (u : List ℚ) (k : ℕ) :
    u ∈ ratioWords R k ↔ u.length = k ∧ ∀ r ∈ u, r ∈ R := by
  induction k generalizing u with
  | zero =>
    cases u <;> simp [ratioWords]
  | succ k ih =>
    cases u with
    | nil => simp [ratioWords,Finset.mem_biUnion,Finset.mem_image]
    | cons r u =>
      constructor
      · intro hu
        obtain ⟨r',hr',hu'⟩ := Finset.mem_biUnion.mp hu
        obtain ⟨v,hv,heq⟩ := Finset.mem_image.mp hu'
        obtain ⟨heq₁,heq₂⟩ := List.cons.inj heq
        subst r'
        subst v
        obtain ⟨hh,hall⟩ := (ih _).mp hv
        exact ⟨by simp [hh],fun s hs => by
          rcases List.mem_cons.mp hs with he|hs
          · exact he ▸ hr'
          · exact hall s hs⟩
      · rintro ⟨hl,hu⟩
        refine Finset.mem_biUnion.mpr ⟨r,hu _ (by simp),?_⟩
        exact Finset.mem_image.mpr ⟨u,(ih _).mpr ⟨by simpa using hl, fun s hs =>
          hu s (List.mem_cons_of_mem _ hs)⟩,rfl⟩

noncomputable def ratioWeight (w : ℚ → ℝ) (u : List ℚ) : ℝ := (u.map w).prod

theorem ratioWeight_nonneg (w : ℚ → ℝ) (hw : ∀ r, 0 ≤ w r) (u : List ℚ) :
    0 ≤ ratioWeight w u := by
  induction u with
  | nil => simp [ratioWeight]
  | cons r u ih => exact mul_nonneg (hw _) ih

private theorem ratioWords_disjoint (R : Finset ℚ) (k : ℕ) :
    (R : Set ℚ).PairwiseDisjoint (fun r => (ratioWords R k).image (List.cons r)) := by
  intro r _ s _ hrs
  apply Finset.disjoint_left.mpr
  intro x hx hy
  obtain ⟨u,_,rfl⟩ := Finset.mem_image.mp hx
  obtain ⟨v,_,he⟩ := Finset.mem_image.mp hy
  exact hrs (List.cons.inj he).1.symm

theorem sum_ratioWeight (R : Finset ℚ) (w : ℚ → ℝ) (k : ℕ) :
    ∑ u ∈ ratioWords R k, ratioWeight w u = (∑ r ∈ R, w r)^k := by
  classical
  induction k with
  | zero => simp [ratioWords,ratioWeight]
  | succ k ih =>
    rw [ratioWords,Finset.sum_biUnion (ratioWords_disjoint R k)]
    calc
      _ = ∑ r ∈ R, w r * (∑ u ∈ ratioWords R k, ratioWeight w u) := by
        apply Finset.sum_congr rfl
        intro r _
        rw [Finset.sum_image (fun _ _ _ _ he => (List.cons.inj he).2),Finset.mul_sum]
        apply Finset.sum_congr rfl
        intro u _
        simp [ratioWeight]
      _ = _ := by rw [ih,← Finset.sum_mul,pow_succ,mul_comm]

/-- At fixed rational start/end and fixed multiplier history, the original
reachable-set nonbad condition bounds the real surviving mass of all
physical walks in this fiber. -/
theorem weighted_affine_fiber (H : Finset ℚ) (cap : ℕ)
    (F : Finset Word) (x y : ℚ) (rs : List ℚ) (hp : permitted H cap rs)
    (hF : ∀ u ∈ F, multipliers u = rs ∧ eval x u = y ∧
        ∀ a ∈ u, a.2 ∈ H)
    (weight : Word → ℝ) (Pcap : ℝ) (w : ℚ → ℝ)
    (hP : 0 ≤ Pcap) (hw : ∀ r, 0 ≤ w r)
    (hb : ∀ u ∈ F, weight u ≤ Pcap^rs.length * ratioWeight w rs) :
    ∑ u ∈ F, weight u ≤ ((cap:ℝ)*Pcap)^rs.length * ratioWeight w rs := by
  have hc : (F.card : ℝ) ≤ (cap:ℝ)^rs.length := by
    exact_mod_cast affine_fiber_card H cap F x y rs hp hF
  have hh : 0 ≤ Pcap^rs.length * ratioWeight w rs :=
    mul_nonneg (pow_nonneg hP _) (ratioWeight_nonneg w hw rs)
  calc
    _ ≤ ∑ u ∈ F, Pcap^rs.length * ratioWeight w rs := Finset.sum_le_sum hb
    _ = (F.card:ℝ) * (Pcap^rs.length * ratioWeight w rs) := by
        rw [Finset.sum_const,nsmul_eq_mul]
    _ ≤ (cap:ℝ)^rs.length * (Pcap^rs.length * ratioWeight w rs) :=
        mul_le_mul_of_nonneg_right hc hh
    _ = _ := by rw [mul_pow,mul_assoc]

/-- Sum over all actual final vertices and all actual multiplier lists.
A surviving word carries its original labels and belongs to F. No factor
for selecting a history, a path, or a terminal is omitted. -/
theorem real_total_upper (H R Z : Finset ℚ) (cap k : ℕ) (F : Finset Word)
    (x : ℚ) (weight : Word → ℝ) (Pcap : ℝ) (w : ℚ → ℝ)
    (hP : 0 ≤ Pcap) (hw : ∀ r, 0 ≤ w r)
    (hF : ∀ u ∈ F, eval x u ∈ Z ∧ (multipliers u).length = k ∧
      (∀ r ∈ multipliers u, r ∈ R) ∧ permitted H cap (multipliers u) ∧
      ∀ a ∈ u, a.2 ∈ H)
    (hb : ∀ u ∈ F, weight u ≤ Pcap^k * ratioWeight w (multipliers u)) :
    ∑ u ∈ F, weight u ≤ (Z.card : ℝ) * ((cap:ℝ)*Pcap*(∑ r ∈ R,w r))^k := by
  classical
  let bucket (u : Word) := (eval x u,multipliers u)
  let Keys := Z ×ˢ ratioWords R k
  have hm : ∀ u ∈ F, bucket u ∈ Keys := by
    intro u hu
    obtain ⟨hy,hk,hrs,_,_⟩ := hF u hu
    exact Finset.mem_product.mpr ⟨hy,(mem_ratioWords R _ _).mpr ⟨hk,hrs⟩⟩
  rw [← Finset.sum_fiberwise_of_maps_to hm weight]
  have hkey : ∀ z ∈ Keys, ∑ u ∈ F.filter (fun u => bucket u = z), weight u
      ≤ ((cap:ℝ)*Pcap)^k * ratioWeight w z.2 := by
    intro z hz
    obtain ⟨y,rs⟩ := z
    have hk := ((mem_ratioWords R rs k).mp ((Finset.mem_product.mp hz).2)).1
    let V := F.filter (fun u => bucket u = (y,rs))
    by_cases hV : V.Nonempty
    · obtain ⟨u,hu⟩ := hV
      have hh := Finset.mem_filter.mp hu
      have he := Prod.mk.inj hh.2
      have hp := (hF u hh.1).2.2.2.1
      rw [he.2] at hp
      have hgeneral := weighted_affine_fiber H cap V x y rs hp
        (fun v hv => by
          have HH := Finset.mem_filter.mp hv
          have HE := Prod.mk.inj HH.2
          exact ⟨HE.2,HE.1,(hF v HH.1).2.2.2.2⟩) weight Pcap w hP hw
        (fun v hv => by
          have HH := Finset.mem_filter.mp hv
          have HE := Prod.mk.inj HH.2
          rw [hk,← HE.2]
          exact hb v HH.1)
      simpa only [hk] using hgeneral
    · have hEmpty : V = ∅ := by
        exact Finset.not_nonempty_iff_eq_empty.mp hV
      change ∑ u ∈ V, weight u ≤ _
      rw [hEmpty,Finset.sum_empty]
      exact mul_nonneg (pow_nonneg (mul_nonneg (Nat.cast_nonneg _) hP) _)
        (ratioWeight_nonneg w hw _)
  calc
    _ ≤ ∑ z ∈ Keys, ((cap:ℝ)*Pcap)^k * ratioWeight w z.2 := Finset.sum_le_sum hkey
    _ = _ := by
      unfold Keys
      rw [Finset.sum_product]
      simp only [← Finset.mul_sum,sum_ratioWeight,← mul_pow]
      rw [Finset.sum_const,nsmul_eq_mul]

/-- Real replay of a product step followed by a sum step, keeping the
actual old point, actual dilation and actual shift at each round. -/
noncomputable def replay (M P : ℚ → ℚ → ℝ) (x : ℚ) : Word → ℝ
  | [] => 1
  | (r,h)::u => M (eval x u) r * P (r * eval x u) h * replay M P x u

def pathCaps (M P : ℚ → ℚ → ℝ) (w : ℚ → ℝ) (Pcap : ℝ) (x : ℚ) : Word → Prop
  | [] => True
  | (r,h)::u => M (eval x u) r ≤ w r ∧ P (r*eval x u) h ≤ Pcap ∧ pathCaps M P w Pcap x u

theorem replay_nonneg (M P : ℚ → ℚ → ℝ) (x : ℚ)
    (hM : ∀ y r, 0 ≤ M y r) (hP : ∀ y h, 0 ≤ P y h) (u : Word) :
    0 ≤ replay M P x u := by
  induction u with
  | nil => simp [replay]
  | cons a u ih =>
    obtain ⟨r,h⟩ := a
    exact mul_nonneg (mul_nonneg (hM ..) (hP ..)) ih

theorem replay_bound (M P : ℚ → ℚ → ℝ) (w : ℚ → ℝ) (Pcap : ℝ) (x : ℚ)
    (hM : ∀ y r, 0 ≤ M y r) (hP : ∀ y h, 0 ≤ P y h) (hw : ∀ r, 0 ≤ w r)
    (hcap : 0 ≤ Pcap) (u : Word) (hu : pathCaps M P w Pcap x u) :
    replay M P x u ≤ Pcap^(multipliers u).length * ratioWeight w (multipliers u) := by
  induction u with
  | nil => simp [replay,multipliers,ratioWeight]
  | cons a u ih =>
    obtain ⟨r,h⟩ := a
    have huv := hu
    change M (eval x u) r ≤ w r ∧ P (r*eval x u) h ≤ Pcap ∧ pathCaps M P w Pcap x u at huv
    calc
      _ ≤ (w r * Pcap) * (Pcap^(multipliers u).length * ratioWeight w (multipliers u)) :=
        mul_le_mul (mul_le_mul huv.1 huv.2.1 (hP ..) (hw r))
          (ih huv.2.2) (replay_nonneg M P x hM hP u) (mul_nonneg (hw r) hcap)
      _ = _ := by simp [multipliers,ratioWeight,pow_succ]; ring

/-- History-filtered walk upper bound at one start. The actual kept
probability may be smaller than its replay by any history-dependent rule. -/
theorem kept_replay_upper (H R Z : Finset ℚ) (cap k : ℕ) (F : Finset Word)
    (x : ℚ) (M P : ℚ → ℚ → ℝ) (kept : Word → ℝ) (Pcap : ℝ) (w : ℚ → ℝ)
    (hM : ∀ y r, 0 ≤ M y r) (hP : ∀ y h, 0 ≤ P y h)
    (hPc : 0 ≤ Pcap) (hw : ∀ r, 0 ≤ w r)
    (hF : ∀ u ∈ F, eval x u ∈ Z ∧ (multipliers u).length = k ∧
      (∀ r ∈ multipliers u, r ∈ R) ∧ permitted H cap (multipliers u) ∧
      ∀ a ∈ u, a.2 ∈ H)
    (hcaps : ∀ u ∈ F, pathCaps M P w Pcap x u)
    (hkept : ∀ u ∈ F, kept u ≤ replay M P x u) :
    ∑ u ∈ F, kept u ≤ (Z.card : ℝ) * ((cap:ℝ)*Pcap*(∑ r ∈ R,w r))^k := by
  apply real_total_upper H R Z cap k F x kept Pcap w hPc hw hF
  intro u hu
  have he := replay_bound M P w Pcap x hM hP hw hPc u (hcaps u hu)
  rw [(hF u hu).2.1] at he
  exact (hkept u hu).trans he

#print axioms mem_ratioWords
#print axioms sum_ratioWeight
#print axioms weighted_affine_fiber
#print axioms real_total_upper
#print axioms replay_bound
#print axioms kept_replay_upper
end AffineCollision.RealWalk

