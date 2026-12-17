import Mathlib.Tactic
import Mathlib.Analysis.SpecialFunctions.Pow.Real

/-! Conditional steps in Qiu, §§14.5–14.6. No arithmetic input is introduced as
an axiom: witness-count, separation and exceptional-edge hypotheses are local
theorem arguments. These results do not prove the sampling or Vojta theorems. -/
namespace QiuEstimateI
open Finset
open scoped BigOperators

/-- Union bound used when the successful row varies with the tuple. No
disjointness is assumed. The individual upper bounds may be nonintegral. -/
theorem row_target_count {I R V : Type*} [DecidableEq I]
    (G : Finset I) (rows : Finset R) (targets : Finset V)
    (cell : R → V → Finset I) (M : ℝ)
    (hcover : ∀ i ∈ G, ∃ r ∈ rows, ∃ v ∈ targets, i ∈ cell r v)
    (hcell : ∀ r ∈ rows, ∀ v ∈ targets, ((cell r v).card : ℝ) ≤ M) :
    (G.card : ℝ) ≤ rows.card * (targets.card * M) := by
  classical
  have H : G ⊆ rows.biUnion (fun r => targets.biUnion (cell r)) := by
    intro i hi; simpa using hcover i hi
  calc (G.card : ℝ) ≤ ((rows.biUnion (fun r => targets.biUnion (cell r))).card : ℝ) := by
        exact_mod_cast card_le_card H
    _ ≤ ∑ r ∈ rows, ((targets.biUnion (cell r)).card : ℝ) := by exact_mod_cast card_biUnion_le
    _ ≤ ∑ _r ∈ rows, (targets.card * M) := by
      apply sum_le_sum; intro r hr
      calc ((targets.biUnion (cell r)).card : ℝ) ≤ ∑ v ∈ targets, ((cell r v).card : ℝ) := by
            exact_mod_cast card_biUnion_le
        _ ≤ ∑ _v ∈ targets, M := sum_le_sum (hcell r hr)
        _ = _ := by simp
    _ = _ := by simp

/-- The arithmetic comparison at the end of Lemma 14.1. The input is the
lower dyadic signed-tuple count versus the per-(row,target) upper count.
The exponent multiplying θ is independent of the height/success constants. -/
theorem low_fiber_bound (n N a J s η θ rows targets : ℝ)
    (hn : 1 < n) (hN : 0 < N) (ha : 0 < a) (ha' : a ≤ 1) (hJ : 1 ≤ J)
    (hs : 100*(J+1) < s*a) (hη : η ≤ a/100) (hθ : θ ≤ a/1000)
    (hr : 0 ≤ rows) (ht : 0 ≤ targets)
    (hr' : rows ≤ n^(a/4)) (ht' : targets ≤ n^(2*J))
    (hcount : N^s * n^(-s*η) ≤ (rows*targets) * (N^(s/2) * n^(2*s*θ+a/4))) :
    N ≤ n^a := by
  have hn0 : 0 < n := by linarith
  have hs0 : 0 < s := by by_contra! h; nlinarith [mul_nonpos_of_nonpos_of_nonneg h ha.le]
  have hscale : rows*targets ≤ n^(a/4)*n^(2*J) :=
    mul_le_mul hr' ht' ht (Real.rpow_nonneg hn0.le _)
  have h0 := hcount.trans (mul_le_mul_of_nonneg_right hscale (by positivity))
  have hl := Real.log_le_log (by positivity : 0 < N^s * n^(-s*η)) h0
  simp (disch := positivity) only [Real.log_mul, Real.log_rpow hn0, Real.log_rpow hN] at hl
  have hnlog : 0 < Real.log n := Real.log_pos hn
  by_contra! h
  have hLN := Real.log_lt_log (Real.rpow_pos_of_pos hn0 a) h
  rw [Real.log_rpow hn0] at hLN
  have small : 2*J + a/2 + s*(η+2*θ) < s*a/2 := by
    have hh : η+2*θ ≤ 12*a/1000 := by linarith
    nlinarith [mul_le_mul_of_nonneg_left hh hs0.le]
  nlinarith [mul_lt_mul_of_pos_right small hnlog, mul_lt_mul_of_pos_left hLN hs0]

section Refinement
variable {X P K R : Type*} [DecidableEq X] [DecidableEq R]
/-- Actual residue class inside Ω after a list of readings chosen at x. -/
noncomputable def fiber (Ω : Finset X) (x : X) (φ : P → X → K) (history : List P) :
    Finset X := by
  classical
  exact Ω.filter (fun y => ∀ p ∈ history, φ p y = φ p x)

theorem mem_fiber_self (Ω : Finset X) (x : X) (hx : x ∈ Ω) (φ : P → X → K) (h : List P) :
    x ∈ fiber Ω x φ h := by
  classical
  simp [fiber,hx]

/-- At fixed x, exceptional labels are counted once even if they occur for
multiple histories. Given enough low labels, a large last child is impossible.
Continuing on the high side for d rounds contradicts the starting volume.
Here scale = n^a and keep = n^(-2ν) in §14.6. -/
theorem no_adaptive_refinement
    (Ω : Finset X) (x : X) (hx : x ∈ Ω) (φ : P → X → K)
    (F bad : Finset R) (high low : P → Finset R)
    (retained : P → Finset (Finset R)) (scale keep : ℝ) (M d : ℕ)
    (hscale : 0 < scale) (hk : 0 ≤ keep) (hbad : bad.card < M)
    (hvol : (Ω.card : ℝ) < scale^d)
    -- Output of the separated-pairs count and pigeonhole within the prefix.
    (hsplit : ∀ (h : List P) (G : Finset R), h.length < d → G ⊆ F →
      (∀ r ∈ G, ∀ p ∈ h, r ∈ high p) →
      (F.card : ℝ)*keep^h.length ≤ G.card →
      ∃ p C, C ∈ retained p ∧ M ≤ ((G ∩ low p) ∩ C).card ∧
        keep * G.card ≤ (G ∩ high p).card)
    -- Definition of a charged edge at this x for any permitted reading sequence.
    (hcharge : ∀ (h : List P) p C, h.length < d → C ∈ retained p →
      ((fiber Ω x φ h).card : ℝ) ≤ scale * (fiber Ω x φ (p::h)).card →
      ∀ r ∈ F, (∀ q ∈ h, r ∈ high q) → r ∈ low p → r ∈ C → r ∈ bad) :
    False := by
  classical
  have build (j : ℕ) (hj : j ≤ d) : ∃ (h : List P) (G : Finset R),
      h.length = j ∧ G ⊆ F ∧ (∀ r ∈ G, ∀ p ∈ h, r ∈ high p) ∧
      (F.card : ℝ)*keep^j ≤ G.card ∧
      scale^j * (fiber Ω x φ h).card ≤ Ω.card := by
    induction j with
    | zero => exact ⟨[], F, rfl, by simp, by simp, by simp, by simp [fiber]⟩
    | succ j ih =>
      have hj' : j < d := by omega
      obtain ⟨h,G,hjlen,hGF,hHist,hMass,hSize⟩ := ih (by omega)
      have hd' : h.length < d := by omega
      obtain ⟨p,C,hC,hLow,hHigh⟩ :=
        hsplit h G hd' hGF hHist (hjlen ▸ hMass)
      have shrink : scale * (fiber Ω x φ (p::h)).card < (fiber Ω x φ h).card := by
        by_contra! hlarge
        have hsubset : (G ∩ low p) ∩ C ⊆ bad := by
          intro r hr
          obtain ⟨⟨hg,hl⟩,hc⟩ := by simpa only [Finset.mem_inter] using hr
          exact hcharge h p C hd' hC hlarge r (hGF hg) (hHist r hg) hl hc
        have hx' := card_le_card hsubset
        omega
      refine ⟨p::h,G ∩ high p,by simp [hjlen],?_,?_,?_,?_⟩
      · exact fun _ hh => hGF (mem_inter.mp hh).1
      · intro r hr q hq
        rcases List.mem_cons.mp hq with he | he
        · subst q; exact (mem_inter.mp hr).2
        · exact hHist r (mem_inter.mp hr).1 q he
      · calc (F.card : ℝ)*keep^(j+1) = keep*(F.card*keep^j) := by rw [pow_succ]; ring
             _ ≤ keep*G.card := mul_le_mul_of_nonneg_left hMass hk
             _ ≤ _ := hHigh
      · calc scale^(j+1) * (fiber Ω x φ (p::h)).card =
                scale^j * (scale * (fiber Ω x φ (p::h)).card) := by rw [pow_succ]; ring
             _ ≤ scale^j * (fiber Ω x φ h).card :=
                  mul_le_mul_of_nonneg_left shrink.le (by positivity)
             _ ≤ _ := hSize
  obtain ⟨h,G,_,_,_,_,hb⟩ := build d (by rfl)
  have hp := card_pos.mpr ⟨x, mem_fiber_self Ω x hx φ h⟩
  have hone : (1:ℝ) ≤ (fiber Ω x φ h).card := by exact_mod_cast hp
  have hl := mul_le_mul_of_nonneg_left hone (show 0 ≤ scale^d by positivity)
  linarith
end Refinement
#print axioms row_target_count
#print axioms low_fiber_bound
#print axioms no_adaptive_refinement

section Exceptional
variable {X S R : Type*} [DecidableEq S]
/-- Residue children at least 1/scale of their parent. -/
noncomputable def heavyValues (A : Finset X) (f : X → S) (scale : ℝ) : Finset S := by
  classical
  exact (A.image f).filter (fun v => (A.card : ℝ) ≤ scale * (A.filter (fun x => f x = v)).card)

theorem heavy_card (A : Finset X) (hA : A.Nonempty) (f : X → S) (scale : ℝ)
    (hs : 0 ≤ scale) : ((heavyValues A f scale).card : ℝ) ≤ scale := by
  classical
  let V := heavyValues A f scale
  let fiberSize := fun v => ((A.filter (fun x => f x = v)).card : ℝ)
  have hc : ∑ v ∈ V, fiberSize v ≤ A.card := by
    change (∑ v ∈ V, (((A.filter (fun x => f x = v)).card : ℕ) : ℝ)) ≤ A.card
    exact_mod_cast ((sum_card_fiberwise_eq_card_filter A V f).le.trans
      (card_le_card (filter_subset _ A)))
  have hh : (V.card : ℝ)*A.card ≤ scale * A.card := calc
    _ = ∑ _v ∈ V, (A.card : ℝ) := by simp
    _ ≤ ∑ v ∈ V, scale*fiberSize v := by
      apply sum_le_sum; intro v hv; exact (mem_filter.mp hv).2
    _ = scale * ∑ v ∈ V, fiberSize v := by rw [mul_sum]
    _ ≤ _ := mul_le_mul_of_nonneg_left hc hs
  have hp : (0:ℝ) < A.card := by exact_mod_cast Finset.card_pos.mpr hA
  exact (mul_le_mul_right hp).mp hh

/-- §14.6, fixed last endpoint, history and retained low class. The
endpoint residue minus the start residue specifies the displacement residue.
Only heavy preceding children can be charged, at most 'scale' in number;
Lemma 14.1 imposes at most L low labels in each displacement fiber. -/
theorem exceptional_at_endpoint {S : Type*} [AddCommGroup S] [DecidableEq S]
    (parent : Finset X) (nonempty : parent.Nonempty) (read : X → S)
    (endpoint : S) (start : R → X) (displacement : R → S) (charged lowClass : Finset R)
    (scale L : ℝ) (hs : 0 ≤ scale) (hL : 0 ≤ L)
    (hclass : charged ⊆ lowClass)
    (hadd : ∀ r ∈ charged, displacement r = endpoint-read (start r))
    (hstart : ∀ r ∈ charged, start r ∈ parent)
    (hheavy : ∀ r ∈ charged, (parent.card : ℝ) ≤
      scale * (parent.filter (fun x => read x = read (start r))).card)
    (hlow : ∀ v, ((lowClass.filter (fun r => displacement r = v)).card : ℝ) ≤ L) :
    (charged.card : ℝ) ≤ scale * L := by
  classical
  let V := heavyValues parent read scale
  have hv : ∀ r ∈ charged, read (start r) ∈ V := by
    intro r hr
    exact mem_filter.mpr ⟨mem_image_of_mem _ (hstart r hr), hheavy r hr⟩
  have hsum : charged.card = ∑ v ∈ V, (charged.filter (fun r => read (start r)=v)).card :=
    card_eq_sum_card_fiberwise hv
  calc (charged.card : ℝ) = ∑ v ∈ V, ((charged.filter (fun r => read (start r)=v)).card : ℝ) := by
          exact_mod_cast hsum
    _ ≤ ∑ _ ∈ V, L := by
      apply sum_le_sum; intro v _
      have hsub : charged.filter (fun r => read (start r)=v) ⊆
          lowClass.filter (fun r => displacement r = endpoint-v) := by
        intro r hr; obtain ⟨hc,hs'⟩ := mem_filter.mp hr
        exact mem_filter.mpr ⟨hclass hc, by rw [hadd r hc,hs']⟩
      exact (by exact_mod_cast card_le_card hsub :
        (((charged.filter (fun r => read (start r)=v)).card : ℝ)) ≤
        (lowClass.filter (fun r => displacement r = endpoint-v)).card).trans (hlow _)
    _ = V.card * L := by simp
    _ ≤ scale*L := mul_le_mul_of_nonneg_right (heavy_card _ nonempty _ _ hs) hL

/-- §14.6: one starting point simultaneously has large degree and fewer
than M exceptional labels; averages refer to the same set of starts. -/
theorem common_start (Ω : Finset X) (hΩ : Ω.Nonempty) (degree bad : X → ℝ)
    (avg cap threshold budget M : ℝ) (hc : 0 ≤ cap) (hM : 0 < M)
    (hbad : ∀ x ∈ Ω, 0 ≤ bad x) (hdeg : ∀ x ∈ Ω, degree x ≤ cap)
    (hk : 0 ≤ threshold)
    (hdegree : Ω.card * avg ≤ ∑ x ∈ Ω, degree x)
    (hedges : ∑ x ∈ Ω, bad x ≤ Ω.card*budget)
    (gap : threshold + cap/M*budget < avg) :
    ∃ x ∈ Ω, threshold ≤ degree x ∧ bad x < M := by
  by_contra! h
  have hcap : 0 ≤ cap/M := by positivity
  have hw (x) (hx : x ∈ Ω) : degree x ≤ threshold + cap/M*bad x := by
    by_cases hhi : threshold ≤ degree x
    · have h' := mul_le_mul_of_nonneg_left (h x hx hhi) hcap
      have hh : cap/M*M = cap := div_mul_cancel₀ _ (ne_of_gt hM)
      rw [hh] at h'; linarith [hdeg x hx]
    · linarith [mul_nonneg hcap (hbad x hx)]
  have hsum := sum_le_sum hw
  rw [sum_add_distrib, ← mul_sum] at hsum
  simp at hsum
  have h' := mul_le_mul_of_nonneg_left hedges hcap
  have hp : (0:ℝ) < Ω.card := by exact_mod_cast card_pos.mpr hΩ
  nlinarith [mul_lt_mul_of_pos_left gap hp]

end Exceptional
#print axioms heavy_card
#print axioms exceptional_at_endpoint
#print axioms common_start

end QiuEstimateI

