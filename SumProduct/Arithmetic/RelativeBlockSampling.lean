import V9

/-!
Quantitative relative retention for the pinned Qiu v11 table construction.
The proof retains the actual initial-cloud potential instead of flattening
it to the coarse exported n^(60*a) lower bound. No Estimate I/II or ES.
-/

open scoped BigOperators Classical
open Finset
open Erdos52 Erdos52.Refine Erdos52.Congruence Erdos52.Sample Erdos52.Sample.Protocol Erdos52.Digits

namespace AffineCollision.QiuV11

def RelativeRowSampling : Prop :=
  ∀ a : ℝ, 0 < a → a ≤ 1/100 →
    ∀ θ : ℝ, 0 < θ → θ ≤ a/1000 → ∀ J : ℕ, 1 ≤ J →
    ∃ B C : ℝ, 0 < B ∧ 0 < C ∧ ∃ N : ℕ, ∀ n ≥ N, ∀ Z E : Finset ℚ,
      Z.Nonempty → Positive Z → Z.card ≤ n^J →
      E.Nonempty → E.card ≤ n →
      (∀ i ∈ E, mulOverlap Z n θ i) → ∀ g : Policy,
      ∃ (F : Finset ℚ) (S : Sample.Trace), F ⊆ E ∧
        (E.card : ℝ) / (n : ℝ)^(a+4*θ) ≤ (F.card : ℝ) ∧
        (S.len:ℝ) ≤ B*Real.logb 2 n ∧ Follows g S.row S.len ∧ S.Regular F C

theorem relativeRows_of_local (hs : LocalSampling) : RelativeRowSampling := by
  intro a ha ha' θ _hθ _ht J _hJ
  let ε := a/((J:ℝ)+1)
  have he : 0 < ε := by unfold ε; positivity
  have he' : ε ≤ 1 := by
    unfold ε
    rw [div_le_iff₀ (by positivity)]
    linarith [Nat.cast_nonneg (α := ℝ) J]
  obtain ⟨δ,C,hδ,hC,hl⟩ := hs ε he he'
  refine ⟨((J:ℝ)+1)/δ,C,by positivity,hC,2,?_⟩
  intro n hn Z E hz hp hsize hne hhi hmul g
  have hn' : 1 < (n:ℝ) := by exact_mod_cast (show 1 < n by omega)
  have hn0 : 0 < (n:ℝ) := by linarith
  have hEc : 0 < (E.card : ℝ) := Nat.cast_pos.mpr (card_pos.mpr hne)
  obtain ⟨S,hsub,hlow,hhigh,hx,hy⟩ := get_cloud hn' hz hp hne hmul
  have heU := Real.logb_le_logb_of_le (b := 2) (by norm_num) hEc (Nat.cast_le.mpr hhi)
  have hzU := Real.logb_le_logb_of_le (b := 2) (by norm_num)
    (Nat.cast_pos.mpr (card_pos.mpr hz)) (Nat.cast_le.mpr hsize)
  rw [Nat.cast_pow,Real.logb_pow] at hzU
  have hpot : Real.logb 2 E.card - (a+4*θ)*Real.logb 2 n ≤ potential S.μ ε (fun _ => 0) := by
    apply le_trans _ (initial_potential S hsub he.le hlow hx hy)
    have hel : ε*((J:ℝ)*Real.logb 2 n+Real.logb 2 n) = a*Real.logb 2 n := by
      unfold ε
      field_simp
    linarith [mul_le_mul_of_nonneg_left (add_le_add hzU heU) he.le]
  obtain ⟨F,T,hf,hs',ht',hg,hv⟩ := Cloud.trace_of_local hl he.le S g
  refine ⟨F,T,hf.trans hsub,?_,?_,hg,hv⟩
  · apply le_trans _ hs'
    have hr := Real.rpow_le_rpow_of_exponent_le (by norm_num : (1:ℝ) ≤ 2) hpot
    rw [Real.rpow_sub (by norm_num : (0:ℝ) < 2),
      show (a+4*θ)*Real.logb 2 n = Real.logb 2 n * (a+4*θ) by ring,
      Real.rpow_mul (by norm_num : (0:ℝ) ≤ 2),
      Real.rpow_logb (by norm_num) (by norm_num) hn0,
      Real.rpow_logb (by norm_num) (by norm_num) hEc] at hr
    exact hr
  · apply le_of_mul_le_mul_left _ hδ
    rw [← mul_assoc,mul_div_cancel₀ _ hδ.ne']
    exact ht'.trans (hhigh.trans (by linarith))

def RelativeBlockSampling : Prop :=
  ∀ a : ℝ, 0 < a → a ≤ 1/100 →
    ∀ θ : ℝ, 0 < θ → θ ≤ a/1000 → ∀ J : ℕ, 1 ≤ J →
    ∃ B : ℝ, 0 < B ∧ ∀ d t : ℕ, 1 ≤ d → ∀ β : ℝ, 0 < β →
    ∃ C c : ℝ, 0 < C ∧ 0 < c ∧ ∃ N : ℕ, ∀ n ≥ N, ∀ Z E : Finset ℚ,
      Z.Nonempty → Positive Z → Z.card ≤ n^J →
      E.Nonempty → E.card ≤ n →
      (∀ i ∈ E, mulOverlap Z n θ i) → ∀ Δ : ℚ → Plane,
      ∃ (F : Finset ℚ) (H : Sample.Table), F ⊆ E ∧
        (E.card : ℝ) / (n : ℝ)^(a+4*θ) ≤ (F.card : ℝ) ∧
        H.Budget d n B a β ∧ H.Valid Δ F d t C c

theorem relativeBlocks_of_rows (h : RelativeRowSampling) : RelativeBlockSampling := by
  intro a ha ha' θ ht ht' J hJ
  obtain ⟨B,C,hB,hC,N,hN⟩ := h a ha ha' θ ht ht' J hJ
  refine ⟨B+1,by positivity,?_⟩
  intro d t hd β hβ
  obtain ⟨L,hL,M,hM⟩ := Online.penalty hB hβ t
  obtain ⟨A,hA⟩ := Online.eventually_log d
  obtain ⟨D,hD⟩ := Online.eventually_few ha hB
  have hL' : 0 < L := by linarith
  refine ⟨C,L⁻¹,hC,by positivity,M+N+A+D,?_⟩
  intro n hn Z E hz hp hsize he he' hmul Δ
  obtain ⟨hn',q,hq,hq',hprice⟩ := hM n (by omega)
  let g := Online.choose (Online.tests E Δ t) hL'
  obtain ⟨F,S,hf,hs,hlen,hg,hv⟩ :=
    hN n (by omega) Z E hz hp hsize he he' hmul g
  refine ⟨F,S.group d q,hf,hs,
    Sample.Trace.budget hlen (hA n (by omega)) (hD n (by omega) _ hlen) hq hq',?_⟩
  apply Sample.Trace.valid hv hd
  intro I hI hq s e he b hb x hx
  exact Online.simultaneous hn' he' hL.le hL' hg (hprice _ hlen) hI hq
    s e (hf he) b (hf hb) x (fun j => hf (hx j))

theorem relativeBlockSampling : RelativeBlockSampling :=
  relativeBlocks_of_rows (relativeRows_of_local Erdos52.local_sampling)

#print axioms relativeRows_of_local
#print axioms relativeBlocks_of_rows
#print axioms relativeBlockSampling

end AffineCollision.QiuV11
