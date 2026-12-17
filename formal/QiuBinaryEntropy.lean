import Mathlib.Analysis.SpecialFunctions.BinaryEntropy
import Mathlib.Tactic
/-! Qiu, Lemma 6.2, in natural logarithms. A joint law is represented by its
four real atom masses. Changing all logarithms to base two scales the two
sides by the same positive factor. -/
noncomputable section
namespace QiuBinary
open Real Set
local notation "f" => Real.negMulLog
local notation "h" => Real.binEntropy

private theorem f_cap {x : ℝ} (hx : 0 ≤ x) : f x ≤ 1 - x := by
  rcases hx.eq_or_lt with rfl | hx
  · simp
  have hh := mul_le_mul_of_nonneg_left (Real.one_sub_inv_le_log_of_pos hx) hx.le
  rw [mul_sub, mul_one, mul_inv_cancel₀ hx.ne'] at hh
  unfold Real.negMulLog
  linarith

private theorem small_atom {s x : ℝ} (hs : 0 < s) (hx : 0 ≤ x) (hxs : x ≤ s) :
    -x * log s ≤ f x ∧ f x ≤ -x * log s + s := by
  have hy : 0 ≤ x/s := div_nonneg hx hs.le
  have hy1 : x/s ≤ 1 := (div_le_one hs).2 hxs
  have eq : f x = -x * log s + s * f (x/s) := by
    conv_lhs => rw [show x = s * (x/s) by field_simp]
    rw [Real.negMulLog_mul]
    unfold Real.negMulLog
    field_simp
    ring
  have h0 := Real.negMulLog_nonneg hy hy1
  have h1 := f_cap hy
  rw [eq]
  constructor <;> nlinarith [mul_nonneg hs.le h0, mul_nonneg hs.le (show 0 ≤ 1-f (x/s) by linarith)]

private theorem hb_lower {x s : ℝ} (hs : 0 < s) (hs1 : s ≤ 1) (hx : 0 ≤ x) (hxs : x ≤ s) :
    -x * log s ≤ h x := by
  rw [Real.binEntropy_eq_negMulLog_add_negMulLog_one_sub]
  linarith [(small_atom hs hx hxs).1,
    Real.negMulLog_nonneg (show 0 ≤ 1-x by linarith) (show 1-x ≤ 1 by linarith)]

/-- Nonnegative means the desired inequality after eliminating mutual
information through I = H(U)+H(V)-H(U,V). The cells are 01,10,11, with
00 having the residual probability. -/
def gap (e b c d : ℝ) : ℝ :=
  h (b+c) + (1+e)*(h (c+d) + h (b+d)) -
    2*(f (1-(b+c+d)) + f b + f c + f d)

private theorem corner {e b c d : ℝ} (he : 0 < e)
    (hb : 0 ≤ b) (hc : 0 ≤ c) (hd : 0 ≤ d)
    (hs1 : b+c+d ≤ 1) (ht : b+c+d ≤ exp (-(8/e))) : 0 ≤ gap e b c d := by
  let s := b+c+d
  by_cases hz : s=0
  · have hb' : b=0 := by dsimp [s] at hz; linarith
    have hc' : c=0 := by dsimp [s] at hz; linarith
    have hd' : d=0 := by dsimp [s] at hz; linarith
    simp [gap, hb',hc',hd']
  have hs : 0 < s := lt_of_le_of_ne (by dsimp [s]; linarith) (Ne.symm hz)
  have hj : f (1-s) + f b + f c + f d ≤ -s*log s + 4*s := by
    have ha := f_cap (show 0 ≤ 1-s by dsimp [s]; linarith)
    have h1 := (small_atom hs hb (show b≤s by dsimp [s]; linarith)).2
    have h2 := (small_atom hs hc (show c≤s by dsimp [s]; linarith)).2
    have h3 := (small_atom hs hd (show d≤s by dsimp [s]; linarith)).2
    calc
      _ ≤ s + (-b * log s + s) + (-c * log s + s) + (-d * log s + s) := by linarith
      _ = _ := by dsimp [s]; ring
  have hq := hb_lower hs hs1 (add_nonneg hb hc) (show b+c ≤ s by dsimp [s]; linarith)
  have hu := hb_lower hs hs1 (add_nonneg hc hd) (show c+d ≤ s by dsimp [s]; linarith)
  have hv := hb_lower hs hs1 (add_nonneg hb hd) (show b+d ≤ s by dsimp [s]; linarith)
  have heL : 8 ≤ - (log s) * e := by
    have hlog := Real.log_le_log hs ht
    rw [Real.log_exp] at hlog
    have heq : -(8/e) * e = -8 := by field_simp
    nlinarith [mul_le_mul_of_nonneg_right hlog he.le]
  have hlog : log s ≤ 0 := Real.log_nonpos hs.le hs1
  have hsuv : -s * log s ≤ h (c+d) + h (b+d) := by
    calc
      _ ≤ -(c+d)*log s + -(b+d)*log s := by
        dsimp [s]; nlinarith [mul_nonpos_of_nonneg_of_nonpos hd hlog]
      _ ≤ _ := by linarith
  have herr : 8*s ≤ e * (h (c+d) + h (b+d)) := by
    calc
      _ ≤ s * (-log s * e) := by nlinarith [mul_le_mul_of_nonneg_left heL hs.le]
      _ = e * (-s * log s) := by ring
      _ ≤ _ := mul_le_mul_of_nonneg_left hsuv he.le
  have hsum : -2*s*log s ≤ h (b+c)+h (c+d)+h (b+d) := by
    calc
      _ = -(b+c)*log s + -(c+d)*log s + -(b+d)*log s := by dsimp [s]; ring
      _ ≤ _ := by linarith
  change 0 ≤ h (b+c)+(1+e)*(h (c+d)+h (b+d))-2*(f (1-s)+f b+f c+f d)
  linarith


private abbrev Pt := ℝ × ℝ × ℝ

private def box : Set Pt :=
  Icc 0 1 ×ˢ (Icc 0 1 ×ˢ Icc 0 1)

private def bad (e t : ℝ) : Set Pt := box ∩
  ({x | t ≤ x.1+x.2.1+x.2.2} ∩
   {x | x.1+x.2.1+x.2.2 ≤ 1} ∩
   {x | x.1+x.2.2 ≤ 1/2} ∩
   {x | gap e x.1 x.2.1 x.2.2 ≤ 0})

private theorem bad_compact (e t : ℝ) : IsCompact (bad e t) := by
  apply (isCompact_Icc.prod (isCompact_Icc.prod isCompact_Icc)).inter_right
  repeat' apply IsClosed.inter
  all_goals apply isClosed_le
  all_goals first | fun_prop | (unfold gap; fun_prop)

private theorem bad_u_pos {e t : ℝ} (he : 0 < e) (ht : 0<t)
    {x : Pt} (hx : x ∈ bad e t) : 0 < x.2.1+x.2.2 := by
  rcases x with ⟨b,c,d⟩
  change (((0 ≤ b ∧ b ≤ 1) ∧ (0 ≤ c ∧ c ≤ 1) ∧ (0 ≤ d ∧ d ≤ 1)) ∧
    (((t ≤ b+c+d ∧ b+c+d ≤ 1) ∧ b+d ≤ 1/2) ∧ gap e b c d ≤ 0)) at hx
  rcases hx with ⟨⟨⟨hb,_⟩,⟨hc,_⟩,hd,_⟩,⟨⟨hs,_⟩,hv⟩,hg⟩
  change 0<c+d
  by_contra! hz
  have hc' : c=0 := by linarith
  have hd' : d=0 := by linarith
  subst c; subst d
  simp only [gap, add_zero, Real.binEntropy_zero, Real.negMulLog_zero, zero_add] at hg
  have hbpos := Real.binEntropy_pos (show 0<b by linarith) (show b<1 by linarith)
  have heq := Real.binEntropy_eq_negMulLog_add_negMulLog_one_sub b
  nlinarith [mul_pos he hbpos]

private theorem rare_reduced {e : ℝ} (he : 0 < e) :
    ∃ δ > 0, ∀ b c d : ℝ, 0 ≤ b → 0 ≤ c → 0 ≤ d → b+c+d ≤ 1 →
      b+d ≤ 1/2 → c+d ≤ δ → 0 ≤ gap e b c d := by
  let t := exp (-(8/e))
  have ht : 0 < t := Real.exp_pos _
  have mem : ∀ b c d : ℝ, 0≤b → 0≤c → 0≤d → b+c+d ≤ 1 →
       b+d ≤ 1/2 → t ≤ b+c+d → gap e b c d ≤ 0 → (b,c,d) ∈ bad e t := by
    intro b c d hb hc hd hs hv ht' hgap
    exact ⟨⟨⟨hb,by linarith⟩,⟨hc,by linarith⟩,hd,by linarith⟩,
      ⟨⟨ht',hs⟩,hv⟩,hgap⟩
  by_cases hn : (bad e t).Nonempty
  · have hcon : ContinuousOn (fun x : Pt => x.2.1+x.2.2) (bad e t) := by fun_prop
    obtain ⟨x,hx,hmin⟩ := (bad_compact e t).exists_isMinOn hn hcon
    have hpos := bad_u_pos he ht hx
    refine ⟨(x.2.1+x.2.2)/2,by linarith,?_⟩
    intro b c d hb hc hd hs hv hu
    by_cases hsmall : b+c+d ≤ t
    · exact corner he hb hc hd hs hsmall
    by_contra! hf
    have hh := hmin (mem b c d hb hc hd hs hv (le_of_not_ge hsmall) hf.le)
    change x.2.1+x.2.2 ≤ c+d at hh
    linarith
  · refine ⟨1,by norm_num,?_⟩
    intro b c d hb hc hd hs hv _
    by_cases hsmall : b+c+d ≤ t
    · exact corner he hb hc hd hs hsmall
    by_contra! hf
    exact hn ⟨_,mem b c d hb hc hd hs hv (le_of_not_ge hsmall) hf.le⟩

private def gap4 (e a b c d : ℝ) : ℝ :=
  h (b+c) + (1+e)*(h (c+d) + h (b+d)) - 2*(f a + f b + f c + f d)

private theorem flip_left {e a b c d : ℝ} (ht : a+b+c+d=1) :
    gap4 e c d a b = gap4 e a b c d := by
  unfold gap4
  rw [show d+a=1-(b+c) by linarith, show a+b=1-(c+d) by linarith,
      Real.binEntropy_one_sub, Real.binEntropy_one_sub, add_comm d b]
  ring

private theorem flip_right {e a b c d : ℝ} (ht : a+b+c+d=1) :
    gap4 e b a d c = gap4 e a b c d := by
  unfold gap4
  rw [show a+d=1-(b+c) by linarith, show a+c=1-(b+d) by linarith,
      Real.binEntropy_one_sub, Real.binEntropy_one_sub, add_comm d c]
  ring

/-- Qiu Lemma 6.2 in joint-table form. Entries (a,b,c,d) are the probabilities
of (00,01,10,11); h is the usual binary Shannon entropy. The subtracted
quantity h(c+d)+h(b+d)-Hjoint is the mutual information. The statement even
allows every e>0; the paper requires 0<e<1. -/
theorem rare_atom_xor (e : ℝ) (he : 0 < e) :
    ∃ δ > 0, ∀ a b c d : ℝ, 0≤a → 0≤b → 0≤c → 0≤d → a+b+c+d=1 →
    min (a+b) (c+d) ≤ δ →
    (1-e)*(h (c+d)+h (b+d)) -
      2*(h (c+d)+h (b+d)-(f a+f b+f c+f d)) ≤ h (b+c) := by
  obtain ⟨δ,hδ,hr⟩ := rare_reduced he
  have oriented : ∀ a b c d : ℝ, 0≤a → 0≤b → 0≤c → 0≤d → a+b+c+d=1 →
      b+d ≤ 1/2 → c+d ≤ δ → 0≤gap4 e a b c d := by
    intro a b c d ha hb hc hd ht hv hu
    have hh := hr b c d hb hc hd (by linarith) hv hu
    simpa only [gap, show 1-(b+c+d)=a by linarith, gap4] using hh
  have huonly : ∀ a b c d : ℝ, 0≤a → 0≤b → 0≤c → 0≤d → a+b+c+d=1 →
      c+d ≤ δ → 0≤gap4 e a b c d := by
    intro a b c d ha hb hc hd ht hu
    by_cases hv : b+d ≤ 1/2
    · exact oriented a b c d ha hb hc hd ht hv hu
    rw [← flip_right ht]
    exact oriented b a d c hb ha hd hc (by linarith) (by linarith) (by linarith)
  refine ⟨δ,hδ,?_⟩
  intro a b c d ha hb hc hd ht hrare
  have good : 0 ≤ gap4 e a b c d := by
    rcases (min_le_iff.mp hrare) with hL | hR
    · rw [← flip_left ht]
      exact huonly c d a b hc hd ha hb (by linarith) hL
    · exact huonly a b c d ha hb hc hd ht hR
  unfold gap4 at good
  linarith

end QiuBinary
#print axioms QiuBinary.rare_atom_xor
