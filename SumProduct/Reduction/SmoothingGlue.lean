import Mathlib.Analysis.SpecialFunctions.Log.NegMulLog
import Mathlib.Data.Fintype.BigOperators
import Mathlib.Tactic

/-!
Finite entropy glue for complete-pair smoothing. Distributions are finite
nonnegative laws. No arithmetic or any conclusion of smoothing is assumed.
The arithmetic/telescoping selector takes the entropy-chain identities as
inputs; the translation-kernel identity below derives the specific
conditional KL increment from a mixture of translates.
-/

noncomputable section
namespace AffineCollision.Smoothing
open Finset
open scoped BigOperators

theorem finite_weighted_below {α : Type*} (A : Finset α)
    (w f : α → ℝ) (x : ℝ)
    (hw : ∀ a ∈ A, 0 ≤ w a) (hm : 0 < ∑ a ∈ A, w a)
    (havg : (∑ a ∈ A, w a * f a) ≤ x * ∑ a ∈ A, w a) :
    ∃ a ∈ A, 0 < w a ∧ f a ≤ x := by
  classical
  by_contra! h
  have hp : ∃ a ∈ A, 0 < w a := by
    by_contra! hh
    have hz : (∑ a ∈ A, w a) ≤ 0 := Finset.sum_nonpos hh
    linarith
  obtain ⟨i, hi, hwi⟩ := hp
  have hnon (a) (ha : a ∈ A) : 0 ≤ w a * (f a - x) := by
    by_cases hw0 : w a = 0
    · simp [hw0]
    · exact mul_nonneg (hw a ha) (sub_nonneg.mpr (le_of_lt (h a ha (lt_of_le_of_ne (hw a ha) (Ne.symm hw0)))))
  have hpos : 0 < ∑ a ∈ A, w a * (f a - x) :=
    Finset.sum_pos' hnon ⟨i, hi, mul_pos hwi (sub_pos.mpr (h i hi hwi))⟩
  simp_rw [mul_sub] at hpos
  rw [Finset.sum_sub_distrib, ← Finset.sum_mul, mul_comm _ x] at hpos
  linarith

theorem finite_below {α : Type*} (A : Finset α) (hA : A.Nonempty)
    (f : α → ℝ) (x : ℝ)
    (havg : (∑ a ∈ A, f a) ≤ x * (A.card : ℝ)) :
    ∃ a ∈ A, f a ≤ x := by
  have hm : 0 < (A.card : ℝ) := by exact_mod_cast hA.card_pos
  obtain ⟨a, ha, _, hfa⟩ := finite_weighted_below A (fun _ => 1) f x
    (by intro a ha; norm_num) (by simpa using hm) (by simpa using havg)
  exact ⟨a, ha, hfa⟩

theorem telescope (h : ℕ → ℝ) (s : ℕ) :
    (∑ i ∈ range s, (h i - h (i+1))) = h 0 - h s := by
  induction s with
  | zero => simp
  | succ s ih =>
    rw [Finset.sum_range_succ, ih]
    ring

/-- Two operations are charged to the same dyadic stage. h₀ balances the two
initial half-aggregate entropies; no positivity assumption on b is needed. -/
theorem common_scale (s : ℕ) (hs : 0 < s) (L : ℝ)
    (h₁ h₂ b₁ b₂ : ℕ → ℝ)
    (hL₁ : h₁ 0 ≤ L) (hL₂ : h₂ 0 ≤ L)
    (hend₁ : 0 ≤ h₁ s) (hend₂ : 0 ≤ h₂ s)
    (hb₁ : ∀ i < s, b₁ i ≤ 2*h₁ i - h₁ (i+1))
    (hb₂ : ∀ i < s, b₂ i ≤ 2*h₂ i - h₂ (i+1)) :
    ∃ t < s, (b₁ t + b₂ t) / (2 : ℝ)^t ≤ 4*L/(s : ℝ) := by
  let c : ℕ → ℝ := fun i => (h₁ i + h₂ i)/(2 : ℝ)^i
  let d : ℕ → ℝ := fun i => (b₁ i + b₂ i)/(2 : ℝ)^i
  have hterm (i : ℕ) (hi : i ∈ range s) : d i ≤ 2*(c i - c (i+1)) := by
    have hpow : 0 < (2 : ℝ)^i := by positivity
    have heq : 2*(c i - c (i+1)) =
        (2*(h₁ i + h₂ i) - (h₁ (i+1) + h₂ (i+1)))/(2 : ℝ)^i := by
      dsimp [c]
      rw [pow_succ]
      field_simp
    rw [heq]
    apply div_le_div_of_nonneg_right _ hpow.le
    linarith [hb₁ i (Finset.mem_range.mp hi), hb₂ i (Finset.mem_range.mp hi)]
  have hend : 0 ≤ c s := by dsimp [c]; positivity
  have hstart : c 0 ≤ 2*L := by
    dsimp [c]
    simp only [pow_zero, div_one]
    linarith
  have hsum : (∑ i ∈ range s, d i) ≤ 4*L := by
    calc
      _ ≤ ∑ i ∈ range s, 2*(c i - c (i+1)) := Finset.sum_le_sum hterm
      _ = 2*(c 0 - c s) := by rw [← Finset.mul_sum, telescope]
      _ ≤ 4*L := by linarith
  have hsc : (s : ℝ) ≠ 0 := by exact_mod_cast (Nat.ne_of_gt hs)
  have hnavg : (∑ i ∈ range s, d i) ≤ (4*L/(s : ℝ))*((range s).card : ℝ) := by
    simpa [Finset.card_range, div_mul_cancel₀ _ hsc] using hsum
  obtain ⟨t, ht, h⟩ := finite_below (range s) (by exact ⟨0, Finset.mem_range.mpr hs⟩)
    d (4*L/(s : ℝ)) hnavg
  exact ⟨t, Finset.mem_range.mp ht, h⟩

/-- A common index and an actual positive-mass past. The two conditional
costs are on the same past distribution, not independently resampled. -/
theorem common_index_past {Ω : Type*} (M : ℕ) (hM : 0 < M) (C : ℝ)
    (b₁ b₂ : ℕ → ℝ) (P : ℕ → Finset Ω) (w d₁ d₂ : ℕ → Ω → ℝ)
    (hzero₁ : b₁ 0=0) (hzero₂ : b₂ 0=0)
    (hend : b₁ M + b₂ M ≤ C*(M : ℝ))
    (hw : ∀ i < M, ∀ x ∈ P i, 0 ≤ w i x)
    (hm : ∀ i < M, (∑ x ∈ P i, w i x) = 1)
    (hchain₁ : ∀ i < M, (∑ x ∈ P i, w i x * d₁ i x) = b₁ (i+1) - b₁ i)
    (hchain₂ : ∀ i < M, (∑ x ∈ P i, w i x * d₂ i x) = b₂ (i+1) - b₂ i) :
    ∃ i < M, ∃ x ∈ P i, 0 < w i x ∧ d₁ i x + d₂ i x ≤ C := by
  let d : ℕ → ℝ := fun i => ∑ x ∈ P i, w i x * (d₁ i x + d₂ i x)
  let b : ℕ → ℝ := fun i => b₁ i + b₂ i
  have hstep (i) (hi : i ∈ range M) : d i = -(b i - b (i+1)) := by
    dsimp [d,b]
    simp_rw [mul_add, Finset.sum_add_distrib, hchain₁ i (Finset.mem_range.mp hi),
      hchain₂ i (Finset.mem_range.mp hi)]
    ring
  have hsum : (∑ i ∈ range M, d i) ≤ C*((range M).card : ℝ) := by
    rw [Finset.sum_congr rfl hstep, Finset.sum_neg_distrib, telescope, Finset.card_range]
    simpa [b,hzero₁,hzero₂] using hend
  obtain ⟨i, hi, hd⟩ := finite_below (range M) ⟨0, Finset.mem_range.mpr hM⟩ d C hsum
  have hiM := Finset.mem_range.mp hi
  obtain ⟨x, hx, hwx, hdx⟩ := finite_weighted_below (P i) (w i) (fun x => d₁ i x+d₂ i x) C
    (hw i hiM) (by rw [hm i hiM]; norm_num) (by rw [hm i hiM, mul_one]; exact hd)
  exact ⟨i, hiM, x, hx, hwx, hdx⟩

def entropy {α : Type*} (X : Finset α) (p : α → ℝ) : ℝ :=
  ∑ x ∈ X, -(p x) * Real.log (p x)

def klTerm (p q : ℝ) : ℝ := p * (Real.log p - Real.log q)

def kl {α : Type*} (X : Finset α) (p q : α → ℝ) : ℝ :=
  ∑ x ∈ X, klTerm (p x) (q x)

def mixture {α β : Type*} (A : Finset α) (w : α → ℝ) (p : α → β → ℝ) (x : β) : ℝ :=
  ∑ a ∈ A, w a * p a x

theorem expect_mixture {α β : Type*} (A : Finset α) (X : Finset β)
    (w : α → ℝ) (p : α → β → ℝ) (f : β → ℝ) :
    (∑ a ∈ A, w a * ∑ x ∈ X, p a x * f x) =
      ∑ x ∈ X, mixture A w p x * f x := by
  simp_rw [mul_sum, ← mul_assoc, mixture, sum_mul]
  exact Finset.sum_comm

theorem mixture_kl_identity {α β : Type*} (A : Finset α) (X : Finset β)
    (w : α → ℝ) (p : α → β → ℝ) :
    (∑ a ∈ A, w a * kl X (p a) (mixture A w p)) =
      entropy X (mixture A w p) - ∑ a ∈ A, w a * entropy X (p a) := by
  classical
  unfold kl klTerm entropy
  simp_rw [mul_sub, sum_sub_distrib, neg_mul, Finset.sum_neg_distrib, mul_sub, sum_sub_distrib]
  rw [expect_mixture A X w p (fun x => Real.log (mixture A w p x))]
  simp_rw [mul_neg, Finset.sum_neg_distrib]
  ring

/-- For an actual current-edge translation of the past law, the inner row
entropy is exactly constant by permutation. The mixing distribution can
be the actual edge law conditioned on its output. -/
theorem translate_kl_increment {α G : Type*} [Fintype G]
    (A : Finset α) (w : α → ℝ) (p : G → ℝ) (T : α → Equiv.Perm G)
    (hw : ∑ a ∈ A, w a=1) :
    let rows := fun a x => p (T a x)
    (∑ a ∈ A, w a * kl univ (rows a) (mixture A w rows)) =
      entropy univ (mixture A w rows) - entropy univ p := by
  classical
  dsimp only
  rw [mixture_kl_identity]
  have hperm (a : α) : entropy univ (fun x => p (T a x)) = entropy univ p := by
    unfold entropy
    exact Fintype.sum_equiv (T a) _ _ (fun _ => rfl)
  simp_rw [hperm]
  rw [← Finset.sum_mul, hw, one_mul]

theorem klTerm_ge_sub {p q : ℝ} (hp : 0 ≤ p) (hq : 0 ≤ q)
    (hs : 0 < p → 0 < q) : p - q ≤ klTerm p q := by
  by_cases hp0 : p=0
  · subst p
    simp [klTerm, hq]
  have hp' : 0<p := lt_of_le_of_ne hp (Ne.symm hp0)
  have hq' := hs hp'
  have hl := Real.log_le_sub_one_of_pos (div_pos hq' hp')
  rw [Real.log_div (ne_of_gt hq') hp0] at hl
  have hh := mul_le_mul_of_nonneg_left hl hp
  have he : p*(q/p-1)=q-p := by field_simp
  rw [he] at hh
  unfold klTerm
  linarith

theorem kl_nonneg {α : Type*} (X : Finset α) (p q : α → ℝ)
    (hp : ∀ x ∈ X, 0 ≤ p x) (hq : ∀ x ∈ X, 0 ≤ q x)
    (hs : ∀ x ∈ X, 0 < p x → 0 < q x)
    (hpm : ∑ x ∈ X, p x=1) (hqm : ∑ x ∈ X, q x=1) :
    0 ≤ kl X p q := by
  have h := Finset.sum_le_sum (fun x hx => klTerm_ge_sub (hp x hx) (hq x hx) (hs x hx))
  rw [Finset.sum_sub_distrib, hpm, hqm, sub_self] at h
  exact h

def truncated {α : Type*} (p q : α → ℝ) (K : ℝ) (x : α) : ℝ :=
  if Real.log (p x) - Real.log (q x) ≤ K then p x else 0

/-- The good part of p is dominated both by p and by the reference e^K q.
No relative lower bound on atom masses is assumed. -/
theorem truncated_cap {α : Type*} (p q : α → ℝ) (K : ℝ) (x : α)
    (hp : 0 ≤ p x) (hq : 0 ≤ q x) (hs : 0 < p x → 0 < q x) :
    0 ≤ truncated p q K x ∧ truncated p q K x ≤ p x ∧
      truncated p q K x ≤ Real.exp K * q x := by
  unfold truncated
  split_ifs with h
  · refine ⟨hp, le_rfl, ?_⟩
    by_cases hp0 : p x = 0
    · rw [hp0]; positivity
    have hp' : 0 < p x := lt_of_le_of_ne hp (Ne.symm hp0)
    have hq' := hs hp'
    have hlog : Real.log (p x) ≤ K + Real.log (q x) := by linarith
    have hh := Real.exp_le_exp.mpr hlog
    rwa [Real.exp_log hp', Real.exp_add, Real.exp_log hq'] at hh
  · exact ⟨le_rfl, hp, by positivity⟩

/-- KL control of the removed mass, in nats. The +1 comes from the
negative log-likelihood part, bounded pointwise by the reference q. -/
theorem kl_truncation {α : Type*} (X : Finset α) (p q : α → ℝ)
    (K : ℝ) (hK : 0 < K)
    (hp : ∀ x ∈ X, 0 ≤ p x) (hq : ∀ x ∈ X, 0 ≤ q x)
    (hs : ∀ x ∈ X, 0 < p x → 0 < q x)
    (hpm : ∑ x ∈ X, p x=1) (hqm : ∑ x ∈ X, q x=1) :
    1 - (kl X p q + 1)/K ≤ ∑ x ∈ X, truncated p q K x := by
  classical
  let f := truncated p q K
  have hterm (x : α) (hx : x ∈ X) :
      K*(p x-f x) ≤ klTerm (p x) (q x) + q x := by
    dsimp only [f,truncated]
    split_ifs with hh
    · rw [sub_self,mul_zero]
      have h := klTerm_ge_sub (hp x hx) (hq x hx) (hs x hx)
      linarith [hp x hx]
    · rw [sub_zero]
      have h := mul_le_mul_of_nonneg_left (le_of_lt (lt_of_not_ge hh)) (hp x hx)
      unfold klTerm
      linarith [hq x hx]
  have hh := Finset.sum_le_sum hterm
  rw [← Finset.mul_sum, Finset.sum_sub_distrib, hpm, Finset.sum_add_distrib, hqm] at hh
  change K*(1-(∑ x ∈ X, f x)) ≤ kl X p q + 1 at hh
  have h := (le_div_iff₀ hK).mpr (by simpa [mul_comm] using hh)
  linarith

/-- Conditioning via mixing: the coarse mixture has no smaller entropy than
the mean of the fine rows. The KL identity above is the exact proof. -/
theorem mixture_entropy_ge {α β : Type*} (A : Finset α) (X : Finset β)
    (w : α → ℝ) (p : α → β → ℝ)
    (hw : ∀ a ∈ A, 0 ≤ w a) (hm : ∑ a ∈ A, w a=1)
    (hp : ∀ a ∈ A, ∀ x ∈ X, 0 ≤ p a x)
    (hn : ∀ a ∈ A, ∑ x ∈ X, p a x=1) :
    (∑ a ∈ A, w a * entropy X (p a)) ≤ entropy X (mixture A w p) := by
  let q := mixture A w p
  have hq (x : β) (hx : x ∈ X) : 0 ≤ q x := by
    exact Finset.sum_nonneg fun a ha => mul_nonneg (hw a ha) (hp a ha x hx)
  have hqm : ∑ x ∈ X, q x=1 := by
    dsimp [q,mixture]
    rw [Finset.sum_comm]
    simp_rw [← Finset.mul_sum]
    exact (Finset.sum_congr rfl fun a ha => by rw [hn a ha, mul_one]).trans hm
  have hterm (a) (ha : a ∈ A) : 0 ≤ w a * kl X (p a) q := by
    by_cases hw0 : w a=0
    · simp [hw0]
    have hwa : 0<w a := lt_of_le_of_ne (hw a ha) (Ne.symm hw0)
    refine mul_nonneg hwa.le (kl_nonneg X _ _ (hp a ha) hq ?_ (hn a ha) hqm)
    intro x hx hpx
    unfold q mixture
    exact (mul_pos hwa hpx).trans_le (Finset.single_le_sum (fun b hb => mul_nonneg (hw b hb) (hp b hb x hx)) ha)
  have h := Finset.sum_nonneg hterm
  change 0 ≤ ∑ a ∈ A, w a * kl X (p a) (mixture A w p) at h
  rw [mixture_kl_identity] at h
  linarith

def push {α β : Type*} [DecidableEq β] (A : Finset α)
    (f : α → β) (p : α → ℝ) (y : β) : ℝ :=
  ∑ x ∈ A.filter (fun x => f x=y), p x

/-- Injective re-encoding preserves entropy. This is the finite half-aggregate
recovery step: (u,v) ↦ (u∘v,u) is injective by cancellation. -/
theorem entropy_push_inj {α β : Type*} [DecidableEq β] (A : Finset α)
    (Z : Finset β) (f : α → β) (p : α → ℝ)
    (hf : ∀ a ∈ A, f a ∈ Z)
    (hinj : ∀ a ∈ A, ∀ b ∈ A, f a=f b → a=b) :
    entropy Z (push A f p) = entropy A p := by
  classical
  unfold entropy
  calc
    _ = ∑ y ∈ Z, ∑ x ∈ A.filter (fun x => f x=y), (-(p x) * Real.log (p x)) := by
      apply Finset.sum_congr rfl
      intro y hy
      by_cases exists_y : ∃ a ∈ A, f a=y
      · obtain ⟨a, ha, hay⟩ := exists_y
        have hcell : A.filter (fun x => f x=y) = {a} := by
          ext x
          simp only [Finset.mem_filter, Finset.mem_singleton]
          constructor
          · rintro ⟨hx, hxy⟩
            exact hinj x hx a ha (hxy.trans hay.symm)
          · rintro rfl
            exact ⟨ha, hay⟩
        simp [push,hcell]
      · have hcell : A.filter (fun x => f x=y) = ∅ := by
          ext a
          have hh : ¬ (a ∈ A ∧ f a=y) := fun h => exists_y ⟨a,h.1,h.2⟩
          simp [hh]
        simp [push,hcell]
    _ = _ := by
      simp_rw [Finset.sum_filter]
      rw [Finset.sum_comm]
      apply Finset.sum_congr rfl
      intro x hx
      simp [hf x hx]

def nLog (x : ℝ) := -x * Real.log x

theorem nLog_mul_nonneg {x y : ℝ} (hx : 0 ≤ x) (hy : 0 ≤ y) :
    nLog (x*y) = y*nLog x + x*nLog y := by
  by_cases hx0 : x=0
  · subst x; simp [nLog]
  by_cases hy0 : y=0
  · subst y; simp [nLog]
  simp only [nLog, Real.log_mul hx0 hy0]
  ring

/-- Exact entropy of independent finite probability laws. -/
theorem entropy_independent {α β : Type*} (A : Finset α) (B : Finset β)
    (p : α → ℝ) (q : β → ℝ)
    (hp : ∀ x ∈ A, 0≤p x) (hq : ∀ y ∈ B, 0≤q y)
    (hpm : ∑ x ∈ A, p x=1) (hqm : ∑ y ∈ B, q y=1) :
    entropy (A ×ˢ B) (fun z => p z.1 * q z.2) = entropy A p + entropy B q := by
  unfold entropy
  rw [Finset.sum_product]
  change (∑ a ∈ A, ∑ b ∈ B, nLog (p a * q b)) = _
  calc
    _ = ∑ a ∈ A, ∑ b ∈ B, (q b * nLog (p a) + p a * nLog (q b)) := by
      apply Finset.sum_congr rfl
      intro a ha
      apply Finset.sum_congr rfl
      intro b hb
      exact nLog_mul_nonneg (hp a ha) (hq b hb)
    _ = _ := by
      have hinner (a : α) : (∑ b ∈ B, (q b * nLog (p a) + p a * nLog (q b))) =
          nLog (p a) + p a*(∑ b ∈ B, nLog (q b)) := by
        rw [Finset.sum_add_distrib, ← Finset.sum_mul, hqm, one_mul, ← Finset.mul_sum]
      simp_rw [hinner]
      rw [Finset.sum_add_distrib, ← Finset.sum_mul, hpm, one_mul]
      rfl

/-- Multiplication of a marginal weight by its conditional law gives the
usual Shannon chain rule. Zero-weight rows may be omitted. -/
theorem entropy_joint_kernel {α β : Type*} (A : Finset α) (X : Finset β)
    (w : α → ℝ) (p : α → β → ℝ)
    (hw : ∀ a ∈ A, 0≤w a) (hp : ∀ a ∈ A, ∀ x ∈ X, 0≤p a x)
    (hn : ∀ a ∈ A, (∑ x ∈ X, p a x)=1) :
    entropy (A ×ˢ X) (fun z => w z.1 * p z.1 z.2) =
      entropy A w + ∑ a ∈ A, w a * entropy X (p a) := by
  unfold entropy
  rw [Finset.sum_product]
  change (∑ a ∈ A, ∑ x ∈ X, nLog (w a * p a x)) = _
  rw [← Finset.sum_add_distrib]
  apply Finset.sum_congr rfl
  intro a ha
  have hcel : (∑ x ∈ X, nLog (w a * p a x)) =
      ∑ x ∈ X, (p a x * nLog (w a) + w a * nLog (p a x)) := by
    exact Finset.sum_congr rfl (fun x hx => nLog_mul_nonneg (hw a ha) (hp a ha x hx))
  rw [hcel, Finset.sum_add_distrib, ← Finset.sum_mul, hn a ha, one_mul,
    ← Finset.mul_sum]
  rfl

noncomputable def coarseRow {α β γ : Type*} [DecidableEq γ]
    (A : Finset α) (w : α → ℝ) (p : α → β → ℝ) (c : α → γ)
    (z : γ) (x : β) : ℝ :=
  mixture (A.filter (c · = z)) (fun a => w a / push A c w z) p x

/-- Coarsening real past information increases the averaged conditional
entropy, with the old and new probabilities taken from the same law. -/
theorem conditional_entropy_coarsen {α β γ : Type*} [DecidableEq γ]
    (A : Finset α) (X : Finset β) (Z : Finset γ)
    (w : α → ℝ) (p : α → β → ℝ) (c : α → γ)
    (hc : ∀ a ∈ A, c a ∈ Z)
    (hw : ∀ a ∈ A, 0 ≤ w a)
    (hp : ∀ a ∈ A, ∀ x ∈ X, 0 ≤ p a x)
    (hn : ∀ a ∈ A, ∑ x ∈ X, p a x=1) :
    (∑ a ∈ A, w a * entropy X (p a)) ≤
      ∑ z ∈ Z, push A c w z * entropy X (coarseRow A w p c z) := by
  classical
  rw [← Finset.sum_fiberwise_of_maps_to hc (fun a => w a * entropy X (p a))]
  apply Finset.sum_le_sum
  intro z hz
  let B := A.filter (c · = z)
  let m := push A c w z
  have hm : 0 ≤ m := Finset.sum_nonneg fun a ha => hw a (Finset.mem_filter.mp ha).1
  by_cases hm0 : m=0
  · have hh (a) (ha : a ∈ B) : w a=0 := by
      have hh := Finset.single_le_sum (fun b hb => hw b (Finset.mem_filter.mp hb).1) ha
      change w a ≤ m at hh
      have hwa := hw a (Finset.mem_filter.mp ha).1
      linarith
    change (∑ a ∈ B, w a * _) ≤ m * _
    have hsum : (∑ a ∈ B, w a * entropy X (p a)) = 0 := by
      calc
        _ = ∑ _a ∈ B, (0 : ℝ) := Finset.sum_congr rfl fun a ha => by rw [hh a ha, zero_mul]
        _ = 0 := by simp
    rw [hsum, hm0, zero_mul]
  · have hmp : 0 < m := lt_of_le_of_ne hm (Ne.symm hm0)
    have hdiv : (∑ a ∈ B, w a / m)=1 := by
      rw [← Finset.sum_div]
      change m / m=1
      exact div_self hm0
    have hh := mixture_entropy_ge B X (fun a => w a/m) p
      (fun a ha => div_nonneg (hw a (Finset.mem_filter.mp ha).1) hm) hdiv
      (fun a ha => hp a (Finset.mem_filter.mp ha).1)
      (fun a ha => hn a (Finset.mem_filter.mp ha).1)
    have hh' := mul_le_mul_of_nonneg_left hh hm
    rw [Finset.mul_sum] at hh'
    have hrewrite (a : α) : m * (w a / m * entropy X (p a)) = w a * entropy X (p a) := by
      rw [← mul_assoc, mul_div_cancel₀ _ hm0]
    simp_rw [hrewrite] at hh'
    exact hh'

/-- The two half aggregates are independent. If the total and the first
half recover the second, the coarse conditional entropy of the first
half is the sum of their entropies minus that of the total. -/
theorem independent_half_conditional {α β γ : Type*} [DecidableEq γ] [DecidableEq α]
    (A : Finset α) (B : Finset β) (Z : Finset γ)
    (p : α → ℝ) (q : β → ℝ) (f : α × β → γ)
    (hp : ∀ a ∈ A, 0≤p a) (hq : ∀ b ∈ B, 0≤q b)
    (hpm : ∑ a ∈ A, p a=1) (hqm : ∑ b ∈ B, q b=1)
    (hf : ∀ x ∈ A ×ˢ B, f x ∈ Z)
    (hcancel : ∀ x ∈ A ×ˢ B, ∀ y ∈ A ×ˢ B, f x=f y → x.1=y.1 → x=y) :
    let mass := fun x : α × β => p x.1 * q x.2
    let m := push (A ×ˢ B) f mass
    let J := push (A ×ˢ B) (fun x => (f x,x.1)) mass
    let row := fun z a => if m z=0 then p a else J (z,a) / m z
    (∑ z ∈ Z, m z * entropy A (row z)) =
      entropy A p + entropy B q - entropy Z m := by
  classical
  dsimp only
  let S := A ×ˢ B
  let mass : α × β → ℝ := fun x => p x.1 * q x.2
  let m := push S f mass
  let J := push S (fun x => (f x,x.1)) mass
  let row := fun z a => if m z=0 then p a else J (z,a)/m z
  change (∑ z ∈ Z, m z * entropy A (row z)) = entropy A p + entropy B q - entropy Z m
  have hmass (x) (hx : x ∈ S) : 0 ≤ mass x := mul_nonneg (hp x.1 (Finset.mem_product.mp hx).1)
    (hq x.2 (Finset.mem_product.mp hx).2)
  have hm (z) : 0 ≤ m z := Finset.sum_nonneg fun x hx => hmass x (Finset.mem_filter.mp hx).1
  have hj (z a) : 0 ≤ J (z,a) := Finset.sum_nonneg fun x hx => hmass x (Finset.mem_filter.mp hx).1
  have hJsum (z) : ∑ a ∈ A, J (z,a) = m z := by
    unfold J m push
    simp_rw [Finset.sum_filter]
    rw [Finset.sum_comm]
    apply Finset.sum_congr rfl
    intro x hx
    have hxA := (Finset.mem_product.mp hx).1
    by_cases hz : f x=z
    · simp [Prod.mk.injEq, hz, hxA]
    · simp [Prod.mk.injEq,hz]
  have hrow (z a) (ha : a ∈ A) : 0 ≤ row z a := by
    unfold row
    split_ifs
    · exact hp a ha
    · exact div_nonneg (hj z a) (hm z)
  have hrs (z) : ∑ a ∈ A, row z a = 1 := by
    by_cases hz : m z=0
    · simp [row,hz,hpm]
    · simp_rw [row, ite_eq_right hz]
      rw [← Finset.sum_div, hJsum, div_self hz]
  have hfact (z a) (ha : a ∈ A) : m z * row z a = J (z,a) := by
    by_cases hz : m z=0
    · have hbelow := Finset.single_le_sum (fun b _ => hj z b) ha
      rw [hJsum, hz] at hbelow
      have hzero := le_antisymm hbelow (hj z a)
      simp [hz,hzero]
    · simp [row,hz, mul_div_cancel₀]
  have hchain : entropy (Z ×ˢ A) J =
      entropy Z m + ∑ z ∈ Z, m z * entropy A (row z) := by
    rw [← entropy_joint_kernel Z A m row (fun z hz => hm z)
      (fun z hz => hrow z) (fun z hz => hrs z)]
    unfold entropy
    apply Finset.sum_congr rfl
    rintro ⟨z,a⟩ hx
    change -(J (z,a)) * Real.log (J (z,a)) =
      -(m z * row z a) * Real.log (m z * row z a)
    rw [hfact z a (Finset.mem_product.mp hx).2]
  have hrecover : entropy (Z ×ˢ A) J = entropy S mass := by
    exact entropy_push_inj S (Z ×ˢ A) _ mass
      (fun x hx => Finset.mem_product.mpr ⟨hf x hx, (Finset.mem_product.mp hx).1⟩)
      (fun x hx y hy he => hcancel x hx y hy (Prod.mk.inj he).1 (Prod.mk.inj he).2)
  have hx := entropy_independent A B p q hp hq hpm hqm
  change entropy S mass = _ at hx
  linarith

/-- The selected common past leaves a single large set of current edges
satisfying both divergence cutoffs. The edge distribution here is uniform
on one and the same finite actual edge set. -/
theorem simultaneous_good_edges {α : Type*} (A : Finset α)
    (d₁ d₂ : α → ℝ) (K : ℝ) (hK : 0 < K)
    (h₁ : ∀ a ∈ A, 0 ≤ d₁ a) (h₂ : ∀ a ∈ A, 0 ≤ d₂ a)
    (havg : (∑ a ∈ A, (d₁ a + d₂ a)) ≤ K * (A.card : ℝ) / 2) :
    ((A.card : ℝ)/2) ≤ ((A.filter (fun a => d₁ a ≤ K ∧ d₂ a ≤ K)).card : ℝ) := by
  classical
  let g := fun a => d₁ a ≤ K ∧ d₂ a ≤ K
  let X := A.filter g
  let Y := A.filter (fun a => ¬g a)
  have hc : ((X.card : ℝ) + (Y.card : ℝ)) = (A.card : ℝ) := by
    simpa [X,Y] using (Finset.sum_filter_add_sum_filter_not A g (fun _ => (1 : ℝ)))
  have hy : K * (Y.card : ℝ) ≤ ∑ a ∈ Y, (d₁ a + d₂ a) := by
    calc
      _ = ∑ _a ∈ Y, K := by simp [mul_comm]
      _ ≤ _ := ?_
    apply Finset.sum_le_sum
    intro a ha
    obtain ⟨haA, hy⟩ := Finset.mem_filter.mp ha
    by_cases h : d₁ a ≤ K
    · have hnot : ¬d₂ a ≤ K := fun hh => hy ⟨h,hh⟩
      linarith [lt_of_not_ge hnot, h₁ a haA]
    · linarith [lt_of_not_ge h, h₂ a haA]
  have hsub : (∑ a ∈ Y, (d₁ a + d₂ a)) ≤ ∑ a ∈ A, (d₁ a + d₂ a) := by
    exact Finset.sum_le_sum_of_subset_of_nonneg (Finset.filter_subset _ _)
      (fun a ha _ => add_nonneg (h₁ a ha) (h₂ a ha))
  have hy' : (Y.card : ℝ) ≤ (A.card : ℝ)/2 := by
    apply (mul_le_mul_iff_right₀ hK).mp
    calc
      _ ≤ ∑ a ∈ Y, (d₁ a + d₂ a) := hy
      _ ≤ ∑ a ∈ A, (d₁ a + d₂ a) := hsub
      _ ≤ K*(A.card : ℝ)/2 := havg
      _ = _ := by ring
  change (A.card : ℝ)/2 ≤ (X.card : ℝ)
  linarith

/-- Weighted packing on one common reference law. Compared with the rough
bound in the paper, each off-diagonal entry pays G rather than G²:
FᵢFⱼ/Q ≤ G min(Pᵢ,Pⱼ). Thus overlap ≤G⁻² already suffices for O(G) centers.
Atoms with Q=0 may be deleted as the dominance hypothesis forces F=0 there. -/
theorem weighted_reference_packing {α β : Type*}
    (I : Finset α) (X : Finset β) (P F : α → β → ℝ) (Q : β → ℝ)
    (G : ℝ) (hG : 8 ≤ G)
    (hQ : ∀ x ∈ X, 0<Q x) (hQm : ∑ x ∈ X, Q x=1)
    (hP : ∀ i ∈ I, ∑ x ∈ X, P i x≤1)
    (hF : ∀ i ∈ I, ∀ x ∈ X, 0≤F i x)
    (hFP : ∀ i ∈ I, ∀ x ∈ X, F i x≤P i x)
    (hFQ : ∀ i ∈ I, ∀ x ∈ X, F i x≤G*Q x)
    (hFm : ∀ i ∈ I, (1:ℝ)/2 ≤ ∑ x ∈ X, F i x)
    (hoff : ∀ i ∈ I, ∀ j ∈ I, i≠j →
       (∑ x ∈ X, min (P i x) (P j x)) ≤ 1/G^2) :
    (I.card : ℝ) ≤ 8*G := by
  classical
  let k : ℝ := I.card
  let S : β → ℝ := fun x => ∑ i ∈ I, F i x
  have hg : 0 < G := by linarith
  have hk : 0 ≤ k := Nat.cast_nonneg _
  have hmass : k/2 ≤ ∑ x ∈ X, S x := by
    unfold S
    rw [Finset.sum_comm]
    calc
      _ = ∑ _i ∈ I, (1:ℝ)/2 := by simp [k, div_eq_mul_inv]
      _ ≤ _ := Finset.sum_le_sum hFm
  have hcs : (∑ x ∈ X, S x)^2 ≤ ∑ x ∈ X, (S x)^2/Q x := by
    have hh := Finset.sum_mul_sq_le_sq_mul_sq (R := ℝ) X (fun x => Real.sqrt (Q x))
      (fun x => S x / Real.sqrt (Q x))
    have h₁ (x) (hx : x ∈ X) :
        Real.sqrt (Q x) * (S x / Real.sqrt (Q x)) = S x :=
      mul_div_cancel₀ _ (Real.sqrt_ne_zero'.2 (hQ x hx))
    have h₂ (x) (hx : x ∈ X) : (Real.sqrt (Q x))^2 = Q x := Real.sq_sqrt (hQ x hx).le
    have h₃ (x) (hx : x ∈ X) : (S x / Real.sqrt (Q x))^2 = (S x)^2/Q x := by
      rw [div_pow, h₂ x hx]
    rwa [Finset.sum_congr rfl h₁, Finset.sum_congr rfl h₂, Finset.sum_congr rfl h₃,
      hQm, one_mul] at hh
  have diag (i) (hi : i ∈ I) : (∑ x ∈ X, F i x * F i x / Q x) ≤ G := by
    have ht (x) (hx : x ∈ X) : F i x * F i x / Q x ≤ G * F i x := by
      apply (div_le_iff₀ (hQ x hx)).mpr
      nlinarith [mul_le_mul_of_nonneg_left (hFQ i hi x hx) (hF i hi x hx)]
    calc
      _ ≤ ∑ x ∈ X, G*F i x := Finset.sum_le_sum ht
      _ = G*(∑ x ∈ X,F i x) := by rw [Finset.mul_sum]
      _ ≤ G := by
        have hle : (∑ x ∈ X,F i x) ≤ 1 := (Finset.sum_le_sum (hFP i hi)).trans (hP i hi)
        simpa using mul_le_mul_of_nonneg_left hle hg.le
  have off (i) (hi : i ∈ I) (j) (hj : j ∈ I) (hne : i≠j) :
      (∑ x ∈ X, F i x * F j x/Q x) ≤ 1/G := by
    have ht (x) (hx : x ∈ X) :
        F i x * F j x/Q x ≤ G*min (P i x) (P j x) := by
      apply (div_le_iff₀ (hQ x hx)).mpr
      by_cases h : P i x≤P j x
      · rw [min_eq_left h]
        have h₁ := mul_le_mul_of_nonneg_left (hFQ j hj x hx) (hF i hi x hx)
        have h₂ := mul_le_mul_of_nonneg_right (hFP i hi x hx)
          (mul_nonneg hg.le (hQ x hx).le)
        nlinarith
      · rw [min_eq_right (le_of_lt (lt_of_not_ge h))]
        have h₁ := mul_le_mul_of_nonneg_left (hFQ i hi x hx) (hF j hj x hx)
        have h₂ := mul_le_mul_of_nonneg_right (hFP j hj x hx)
          (mul_nonneg hg.le (hQ x hx).le)
        nlinarith
    calc
      _ ≤ ∑ x ∈ X, G*min (P i x) (P j x) := Finset.sum_le_sum ht
      _ = G*(∑ x ∈ X, min (P i x) (P j x)) := by rw [Finset.mul_sum]
      _ ≤ G*(1/G^2) := mul_le_mul_of_nonneg_left (hoff i hi j hj hne) hg.le
      _ = _ := by field_simp
  have hrow (i) (hi : i ∈ I) :
      (∑ j ∈ I, ∑ x ∈ X, F i x*F j x/Q x) ≤ G+k/G := by
    calc
      _ ≤ ∑ j ∈ I, ((if j=i then G else 0)+1/G) := by
        apply Finset.sum_le_sum
        intro j hj
        by_cases hji : j=i
        · subst j
          simpa only [ite_true] using (diag i hi).trans (le_add_of_nonneg_right (by positivity))
        · simpa only [ite_eq_right hji,zero_add] using off i hi j hj (Ne.symm hji)
      _ = _ := by simp [Finset.sum_add_distrib,hi,k,div_eq_mul_inv]
  have hsec : ∑ x ∈ X, (S x)^2/Q x ≤ k*G+k^2/G := by
    calc
      _ = ∑ i ∈ I, ∑ j ∈ I, ∑ x ∈ X, F i x*F j x/Q x := by
        unfold S
        simp_rw [pow_two, Finset.sum_mul, Finset.mul_sum, Finset.sum_div]
        rw [Finset.sum_comm]
        exact Finset.sum_congr rfl fun _ _ => Finset.sum_comm
      _ ≤ ∑ _i ∈ I, (G+k/G) := Finset.sum_le_sum hrow
      _ = _ := by simp [k,div_eq_mul_inv]; ring
  have hlower : k^2/4 ≤ (∑ x ∈ X,S x)^2 := by
    have hh := pow_le_pow_left₀ (div_nonneg hk (by norm_num)) hmass 2
    nlinarith
  have hdiv : k^2/G ≤ k^2/8 :=
    div_le_div_of_nonneg_left (sq_nonneg _) (by norm_num) hG
  change k ≤ 8*G
  by_contra! hcon
  have hlt : 8*G<k := hcon
  have hkpos : 0<k := lt_trans (by positivity) hlt
  have hmult := mul_pos hkpos (sub_pos.mpr hlt)
  have htot := hlower.trans (hcs.trans hsec)
  nlinarith

/-- The actual fine past can be any refinement of the half-sum output.
The compatibility hypothesis states only equality of two finite joint laws:
one formed from the genuine fine conditioning and one from the physically
independent halves. The entropy bound is derived, not assumed. -/
theorem observed_half_budget {α β γ Ω : Type*} [DecidableEq γ] [DecidableEq α]
    (A : Finset α) (B : Finset β) (Z : Finset γ) (R : Finset Ω)
    (p : α → ℝ) (q : β → ℝ) (f : α × β → γ)
    (w : Ω → ℝ) (P : Ω → α → ℝ) (c : Ω → γ)
    (hp : ∀ a ∈ A, 0≤p a) (hq : ∀ b ∈ B, 0≤q b)
    (hpm : ∑ a ∈ A, p a=1) (hqm : ∑ b ∈ B, q b=1)
    (hf : ∀ x ∈ A ×ˢ B, f x ∈ Z)
    (hcancel : ∀ x ∈ A ×ˢ B, ∀ y ∈ A ×ˢ B, f x=f y → x.1=y.1 → x=y)
    (hc : ∀ r ∈ R, c r ∈ Z) (hw : ∀ r ∈ R, 0≤w r)
    (hP : ∀ r ∈ R, ∀ a ∈ A, 0≤P r a) (hPm : ∀ r ∈ R, ∑ a ∈ A, P r a=1)
    (compat : ∀ z ∈ Z, ∀ a ∈ A,
      mixture (R.filter (c ·=z)) w P a =
      push (A ×ˢ B) (fun x => (f x,x.1)) (fun x => p x.1*q x.2) (z,a)) :
    (∑ r ∈ R, w r * entropy A (P r)) ≤ entropy A p + entropy B q -
      entropy Z (push (A ×ˢ B) f (fun x => p x.1*q x.2)) := by
  classical
  let S := A ×ˢ B
  let m := push S f (fun x => p x.1*q x.2)
  let J := push S (fun x => (f x,x.1)) (fun x => p x.1*q x.2)
  let row := fun z a => if m z=0 then p a else J (z,a)/m z
  have href (z : γ) : ∑ a ∈ A, J (z,a) = m z := by
    unfold J m push
    simp_rw [Finset.sum_filter]
    rw [Finset.sum_comm]
    apply Finset.sum_congr rfl
    intro x hx
    have hxA := (Finset.mem_product.mp hx).1
    by_cases hz : f x=z
    · simp [Prod.mk.injEq, hz, hxA]
    · simp [Prod.mk.injEq,hz]
  have hwref (z) (hz : z ∈ Z) : push R c w z=m z := by
    calc
      _ = ∑ a ∈ A, mixture (R.filter (c ·=z)) w P a := by
        unfold mixture push
        rw [Finset.sum_comm]
        apply Finset.sum_congr rfl
        intro r hr
        rw [← Finset.mul_sum, hPm r (Finset.mem_filter.mp hr).1, mul_one]
      _ = ∑ a ∈ A, J (z,a) := Finset.sum_congr rfl (fun a ha => compat z hz a ha)
      _ = m z := href z
  have hprod (z) (hz : z ∈ Z) :
      push R c w z*entropy A (coarseRow R w P c z) = m z*entropy A (row z) := by
    rw [hwref z hz]
    by_cases hm0 : m z=0
    · simp [hm0]
    congr 1
    unfold entropy
    apply Finset.sum_congr rfl
    intro a ha
    have hrq : coarseRow R w P c z a = row z a := by
      unfold coarseRow
      simp only [mixture, div_mul_eq_mul_div, ← Finset.sum_div, hwref z hz, row, ite_eq_right hm0]
      exact congrArg (fun x => x/m z) (compat z hz a ha)
    rw [hrq]
  calc
    _ ≤ ∑ z ∈ Z, push R c w z*entropy A (coarseRow R w P c z) :=
      conditional_entropy_coarsen R A Z w P c hc hw hP hPm
    _ = ∑ z ∈ Z, m z * entropy A (row z) := Finset.sum_congr rfl hprod
    _ = _ := independent_half_conditional A B Z p q f hp hq hpm hqm hf hcancel

end AffineCollision.Smoothing

#print axioms AffineCollision.Smoothing.common_scale
#print axioms AffineCollision.Smoothing.common_index_past
#print axioms AffineCollision.Smoothing.translate_kl_increment
#print axioms AffineCollision.Smoothing.kl_truncation

#print axioms AffineCollision.Smoothing.mixture_entropy_ge
#print axioms AffineCollision.Smoothing.entropy_push_inj
#print axioms AffineCollision.Smoothing.entropy_independent
#print axioms AffineCollision.Smoothing.entropy_joint_kernel

#print axioms AffineCollision.Smoothing.conditional_entropy_coarsen
#print axioms AffineCollision.Smoothing.independent_half_conditional

#print axioms AffineCollision.Smoothing.simultaneous_good_edges

#print axioms AffineCollision.Smoothing.weighted_reference_packing

#print axioms AffineCollision.Smoothing.observed_half_budget

