import SumProduct.Reduction.SmoothingGlue

noncomputable section
namespace AffineCollision.Smoothing
open Finset
open scoped BigOperators

def currentFiber {E Y : Type*} [DecidableEq Y] (A : Finset E)
    (out : E → Y) (y : Y) : Finset E := A.filter (out · = y)

def afterOutput {E Y G : Type*} [DecidableEq Y] (A : Finset E)
    (out : E → Y) (y : Y) (p : G → ℝ) (T : E → Equiv.Perm G) (x : G) : ℝ :=
  mixture (currentFiber A out y) (fun _ => ((currentFiber A out y).card : ℝ)⁻¹)
    (fun e x' => p (T e x')) x

/-- At one fixed actual past, a fresh uniform edge is independent of that
past. Conditioning on its actual output is exactly uniform on the output
fiber, while conditioning on the whole edge translates one past law. The
conditional divergence averaged over the *original* edge set is exactly the
entropy increment, with no E-dependent reference law inside an output fiber. -/
theorem uniform_current_fiber_increment {E Y G : Type*} [DecidableEq Y] [Fintype G]
    (A : Finset E) (Y₀ : Finset Y) (out : E → Y) (hA : A.Nonempty)
    (ho : ∀ e ∈ A, out e ∈ Y₀) (p : G → ℝ) (T : E → Equiv.Perm G) :
    ((∑ e ∈ A, kl univ (fun x => p (T e x)) (afterOutput A out (out e) p T)) /
        (A.card : ℝ)) =
      (∑ y ∈ Y₀, ((currentFiber A out y).card : ℝ)/(A.card : ℝ) *
                   entropy univ (afterOutput A out y p T)) - entropy univ p := by
  classical
  let f := currentFiber A out
  let Q := fun y => afterOutput A out y p T
  let n : ℝ := A.card
  have hn : n≠0 := by
    change (A.card : ℝ) ≠ 0
    exact_mod_cast (Nat.ne_of_gt hA.card_pos)
  have heach (y : Y) : (∑ e ∈ f y, kl univ (fun x => p (T e x)) (Q y)) =
      ((f y).card : ℝ) * (entropy univ (Q y) - entropy univ p) := by
    by_cases h0 : (f y).card=0
    · have hEmpty : f y=∅ := Finset.card_eq_zero.mp h0
      simp [hEmpty]
    have hn' : (((f y).card : ℝ))≠0 := by exact_mod_cast h0
    have hweights : (∑ _e ∈ f y, ((f y).card : ℝ)⁻¹)=1 := by
      simp [h0]
    have hm := translate_kl_increment (f y) (fun _ => ((f y).card : ℝ)⁻¹) p T hweights
    change (∑ e ∈ f y, ((f y).card : ℝ)⁻¹ * kl univ (fun x => p (T e x)) (Q y)) =
      entropy univ (Q y) - entropy univ p at hm
    rw [← Finset.mul_sum] at hm
    have hmul := congrArg (fun u : ℝ => ((f y).card : ℝ) * u) hm
    simpa [← mul_assoc, mul_inv_cancel₀ hn'] using hmul
  have hcount : (∑ y ∈ Y₀, ((f y).card : ℝ))=n := by
    have hh := Finset.sum_fiberwise_of_maps_to ho (fun _ => (1:ℝ))
    simpa [f,currentFiber,n] using hh
  have hlhs : (∑ e ∈ A, kl univ (fun x => p (T e x)) (Q (out e))) =
      ∑ y ∈ Y₀, ((f y).card : ℝ) * (entropy univ (Q y) - entropy univ p) := by
    rw [← Finset.sum_fiberwise_of_maps_to ho (fun e => kl univ (fun x => p (T e x)) (Q (out e)))]
    apply Finset.sum_congr rfl
    intro y hy
    calc
      _ = ∑ e ∈ f y, kl univ (fun x => p (T e x)) (Q y) := by
        apply Finset.sum_congr rfl
        intro e he
        rw [(Finset.mem_filter.mp he).2]
      _ = _ := heach y
  change (∑ e ∈ A, kl univ (fun x => p (T e x)) (Q (out e))) / n =
    (∑ y ∈ Y₀, ((f y).card : ℝ)/n * entropy univ (Q y)) - entropy univ p
  rw [hlhs]
  calc
    _ = ((∑ y ∈ Y₀, ((f y).card : ℝ) * entropy univ (Q y)) - n * entropy univ p)/n := by
      congr 1
      simp_rw [mul_sub]
      rw [Finset.sum_sub_distrib, ← Finset.sum_mul, hcount]
    _ = _ := by
      rw [sub_div, Finset.sum_div]
      have hcancel : (n * entropy univ p)/n = entropy univ p := by field_simp
      rw [hcancel]
      congr 1
      exact Finset.sum_congr rfl fun _ _ => by ring

/-- Averaging the exact current-edge increment now uses the actual past
weights, rather than choosing an unrelated past separately for each operation. -/
theorem actual_past_uniform_increment {E Y G Ω : Type*} [DecidableEq Y] [Fintype G]
    (A : Finset E) (Y₀ : Finset Y) (out : E → Y) (hA : A.Nonempty)
    (ho : ∀ e ∈ A, out e ∈ Y₀) (R : Finset Ω) (w : Ω → ℝ)
    (p : Ω → G → ℝ) (T : E → Equiv.Perm G) :
    (∑ r ∈ R, w r * ((∑ e ∈ A, kl univ (fun x => p r (T e x))
          (afterOutput A out (out e) (p r) T)) / (A.card : ℝ))) =
      (∑ r ∈ R, w r * ∑ y ∈ Y₀, ((currentFiber A out y).card : ℝ)/(A.card : ℝ) *
                   entropy univ (afterOutput A out y (p r) T)) -
      ∑ r ∈ R, w r * entropy univ (p r) := by
  simp_rw [uniform_current_fiber_increment A Y₀ out hA ho, mul_sub, Finset.sum_sub_distrib]

/-- Turn weighted packing into a covering by actual centers from the one
fixed output fiber. The covering threshold is G⁻²; no point coordinates
or off-fiber reference information enter the choice. -/
theorem weighted_reference_center_cover {α β : Type*}
    (I : Finset α) (X : Finset β) (P F : α → β → ℝ) (Q : β → ℝ)
    (G : ℝ) (hG : 8 ≤ G)
    (hQ : ∀ x ∈ X, 0<Q x) (hQm : ∑ x ∈ X, Q x=1)
    (hP : ∀ i ∈ I, ∑ x ∈ X, P i x≤1)
    (hF : ∀ i ∈ I, ∀ x ∈ X, 0≤F i x)
    (hFP : ∀ i ∈ I, ∀ x ∈ X, F i x≤P i x)
    (hFQ : ∀ i ∈ I, ∀ x ∈ X, F i x≤G*Q x)
    (hFm : ∀ i ∈ I, (1:ℝ)/2 ≤ ∑ x ∈ X, F i x) :
    ∃ B, B ⊆ I ∧ (B.card : ℝ) ≤ 8*G ∧ ∀ i ∈ I, ∃ j ∈ B,
      i=j ∨ 1/G^2 ≤ ∑ x ∈ X, min (P i x) (P j x) := by
  classical
  let ov := fun (i j : α) => ∑ x ∈ X, min (P i x) (P j x)
  have hov (i j : α) : ov i j=ov j i := by
    exact Finset.sum_congr rfl fun _ _ => min_comm _ _
  let good := fun B : Finset α => ∀ i∈B, ∀ j∈B, i≠j → ov i j ≤ 1/G^2
  let fam := I.powerset.filter good
  let sizes := fam.image Finset.card
  have hfam : fam.Nonempty := by
    refine ⟨∅, ?_⟩
    simp [fam, good]
  have hsizes : sizes.Nonempty := hfam.image _
  obtain ⟨B,hB,hcard⟩ := Finset.mem_image.mp (Finset.max'_mem sizes hsizes)
  obtain ⟨hBI,hgood⟩ := Finset.mem_filter.mp hB
  have hsub : B ⊆ I := Finset.mem_powerset.mp hBI
  refine ⟨B,hsub, weighted_reference_packing B X P F Q G hG hQ hQm
    (fun i hi => hP i (hsub hi))
    (fun i hi => hF i (hsub hi))
    (fun i hi => hFP i (hsub hi))
    (fun i hi => hFQ i (hsub hi))
    (fun i hi => hFm i (hsub hi))
    hgood, ?_⟩
  intro i hi
  by_contra! h
  have hiB : i∉B := fun hiB => (h i hiB).1 rfl
  have hBud (j) (hj : j ∈ B) : ov i j ≤ 1/G^2 := (h j hj).2.le
  have hnew : good (insert i B) := by
    intro a ha b hb hab
    obtain (rfl | haB) := Finset.mem_insert.mp ha
    · have hbi : b≠a := Ne.symm hab
      exact hBud b ((Finset.mem_insert.mp hb).resolve_left hbi)
    · obtain (rfl | hbB) := Finset.mem_insert.mp hb
      · rw [hov]
        exact hBud a haB
      · exact hgood a haB b hbB hab
  have hc : insert i B ∈ fam := Finset.mem_filter.mpr
    ⟨Finset.mem_powerset.mpr (Finset.insert_subset_iff.mpr ⟨hi,hsub⟩), hnew⟩
  have hh := Finset.le_max' sizes _ (Finset.mem_image_of_mem Finset.card hc)
  rw [← hcard, Finset.card_insert_of_notMem hiB] at hh
  omega

/-- Conditional row probabilities are obtained from the actual finite sample
space and its observed context, not an arbitrary family of kernels. The
default row on a zero-mass context has no effect on any statement. -/
def observedRows {Ω R X : Type*} [DecidableEq R] [DecidableEq X]
    (S : Finset Ω) (μ : Ω → ℝ) (r : Ω → R) (x : Ω → X)
    (fallback : X → ℝ) (a : R) (b : X) : ℝ :=
  if push S r μ a=0 then fallback b
  else push S (fun s => (r s,x s)) μ (a,b) / push S r μ a

theorem observedRows_factor {Ω R X : Type*} [DecidableEq R] [DecidableEq X]
    (S : Finset Ω) (μ : Ω → ℝ) (r : Ω → R) (x : Ω → X)
    (fallback : X → ℝ) (hμ : ∀ s ∈ S, 0≤μ s) (a : R) (b : X) :
    push S r μ a * observedRows S μ r x fallback a b =
      push S (fun s => (r s,x s)) μ (a,b) := by
  classical
  by_cases hw : push S r μ a=0
  · have hJ : push S (fun s => (r s,x s)) μ (a,b) = 0 := by
      unfold push at hw ⊢
      have hnon : 0 ≤ ∑ s ∈ S.filter (fun s => (r s,x s)=(a,b)), μ s :=
        Finset.sum_nonneg fun s hs => hμ s (Finset.mem_filter.mp hs).1
      have hsub : S.filter (fun s => (r s,x s)=(a,b)) ⊆ S.filter (fun s => r s=a) := by
        intro s hs
        exact Finset.mem_filter.mpr ⟨(Finset.mem_filter.mp hs).1,
          (Prod.mk.inj (Finset.mem_filter.mp hs).2).1⟩
      have hsum := Finset.sum_le_sum_of_subset_of_nonneg hsub
        (fun s hs _ => hμ s (Finset.mem_filter.mp hs).1)
      linarith
    simp [hw,hJ]
  · simp [observedRows,hw,mul_div_cancel₀]

/-- Joint-law compatibility for an actual observation and any deterministic
coarsening. This discharges the finite identity in observed_half_budget
when the coarse half-aggregate law has been independently calculated. -/
theorem observedRows_coarsen_compat {Ω R X Y : Type*}
    [DecidableEq R] [DecidableEq X] [DecidableEq Y]
    (S : Finset Ω) (B : Finset R) (μ : Ω → ℝ)
    (r : Ω → R) (x : Ω → X) (c : R → Y) (fallback : X → ℝ)
    (hμ : ∀ s ∈ S, 0≤μ s) (hr : ∀ s ∈ S, r s ∈ B)
    (y : Y) (b : X) :
    mixture (B.filter (c ·=y)) (push S r μ) (observedRows S μ r x fallback) b =
      push S (fun s => (c (r s),x s)) μ (y,b) := by
  classical
  unfold mixture
  simp_rw [observedRows_factor S μ r x fallback hμ]
  unfold push
  simp_rw [Finset.sum_filter]
  have hexp (a : R) :
      (if c a=y then (∑ s ∈ S, if (r s,x s)=(a,b) then μ s else 0) else 0) =
      ∑ s ∈ S, (if c a=y then (if (r s,x s)=(a,b) then μ s else 0) else 0) := by
    by_cases h : c a=y <;> simp [h]
  simp_rw [hexp]
  rw [Finset.sum_comm]
  apply Finset.sum_congr rfl
  intro s hs
  calc
    _ = ∑ a ∈ B, (if a=r s then (if (c (r s),x s)=(y,b) then μ s else 0) else 0) := by
      apply Finset.sum_congr rfl
      intro a ha
      by_cases h : a=r s
      · subst a
        simp [Prod.mk.injEq]
        split <;> simp_all
      · simp [h, Ne.symm h, Prod.mk.injEq]
    _ = _ := by simp [hr s hs]

/-- Real current-edge support: in the uniform-output conditioning each
actual edge has positive conditional weight, so any positive law atom from
its translate is also positive under the reference mixture. -/
theorem afterOutput_support {E Y G : Type*} [DecidableEq Y]
    (A : Finset E) (out : E → Y) (p : G → ℝ) (T : E → Equiv.Perm G)
    (hp : ∀ x, 0 ≤ p x) (e : E) (he : e ∈ A) (x : G) (hx : 0<p (T e x)) :
    0 < afterOutput A out (out e) p T x := by
  classical
  let B := currentFiber A out (out e)
  have heB : e ∈ B := Finset.mem_filter.mpr ⟨he,rfl⟩
  have hc : 0 < (B.card : ℝ) := by exact_mod_cast (Finset.card_pos.mpr ⟨e,heB⟩)
  have hpos := mul_pos (inv_pos.mpr hc) hx
  change 0 < ∑ e' ∈ B, (B.card : ℝ)⁻¹ * p (T e' x)
  exact hpos.trans_le (Finset.single_le_sum
    (f := fun e' => (B.card : ℝ)⁻¹ * p (T e' x))
    (fun e' _ => mul_nonneg (inv_nonneg.mpr hc.le) (hp _)) heB)

/-- The modeled abscissa group need not be finite: a genuine translate of
one finitely supported law preserves entropy inside any common finite
envelope containing the translated support. -/
theorem finite_support_translate_entropy {G : Type*} [DecidableEq G]
    (X S : Finset G) (p : G → ℝ) (T : G ≃ G)
    (hcover : S.map T.symm.toEmbedding ⊆ X) (hzero : ∀ a ∉ S, p a=0) :
    entropy X (fun x => p (T x))=entropy S p := by
  classical
  unfold entropy
  rw [← Finset.sum_subset hcover]
  · simp
  · intro x hx hmiss
    have hTx : T x ∉ S := by
      intro ha
      exact hmiss (Finset.mem_map.mpr ⟨T x,ha,T.symm_apply_apply x⟩)
    simp [hzero _ hTx]

theorem finite_support_translate_kl_increment {E G : Type*} [DecidableEq G]
    (A : Finset E) (X S : Finset G) (w : E → ℝ) (p : G → ℝ) (T : E → G ≃ G)
    (hcover : ∀ a ∈ A, S.map (T a).symm.toEmbedding ⊆ X)
    (hzero : ∀ x ∉ S, p x=0) (hw : ∑ a ∈ A, w a=1) :
    let rows := fun a x => p (T a x)
    (∑ a ∈ A, w a * kl X (rows a) (mixture A w rows)) =
      entropy X (mixture A w rows) - entropy S p := by
  dsimp only
  rw [mixture_kl_identity]
  congr 1
  calc
    _ = ∑ a ∈ A, w a * entropy S p := Finset.sum_congr rfl
      (fun a ha => by rw [finite_support_translate_entropy X S p (T a) (hcover a ha) hzero])
    _ = _ := by rw [← Finset.sum_mul, hw, one_mul]

def edgeMean {E : Type*} (A : Finset E) (D : E → ℝ) : ℝ :=
  (∑ e ∈ A, D e)/(A.card : ℝ)

/-- The finite simultaneous-selection step. The half bound is supplied by
observed_half_budget and the increments by actual_past_uniform_increment.
These analytic inputs are local entropy identities, not a smoothing or
popularity conclusion. The result chooses one common dyadic length, index,
positive-mass actual past, and one shared set of good current edges. -/
theorem simultaneous_smoothing_selection {Ω E : Type*}
    (s : ℕ) (hs : 0<s) (L K : ℝ) (hK : 0<K) (hbudget : 4*L/(s : ℝ) ≤ K/2)
    (A : Finset E) (hA : A.Nonempty)
    (h₁ h₂ : ℕ → ℝ) (b₁ b₂ : ℕ → ℕ → ℝ)
    (P : ℕ → ℕ → Finset Ω) (w : ℕ → ℕ → Ω → ℝ)
    (d₁ d₂ : ℕ → ℕ → Ω → E → ℝ)
    (hL₁ : h₁ 0≤L) (hL₂ : h₂ 0≤L) (hN₁ : 0≤h₁ s) (hN₂ : 0≤h₂ s)
    (hb₁ : ∀ t<s, b₁ t (2^t)≤2*h₁ t-h₁ (t+1))
    (hb₂ : ∀ t<s, b₂ t (2^t)≤2*h₂ t-h₂ (t+1))
    (hbz₁ : ∀ t<s, b₁ t 0=0) (hbz₂ : ∀ t<s, b₂ t 0=0)
    (hw : ∀ t<s, ∀ i<2^t, ∀ r ∈ P t i, 0≤w t i r)
    (hwm : ∀ t<s, ∀ i<2^t, (∑ r ∈ P t i, w t i r)=1)
    (hd₁ : ∀ t<s, ∀ i<2^t, ∀ r ∈ P t i, ∀ a ∈ A, 0≤d₁ t i r a)
    (hd₂ : ∀ t<s, ∀ i<2^t, ∀ r ∈ P t i, ∀ a ∈ A, 0≤d₂ t i r a)
    (hstep₁ : ∀ t<s, ∀ i<2^t,
      (∑ r ∈ P t i, w t i r*edgeMean A (d₁ t i r))=b₁ t (i+1)-b₁ t i)
    (hstep₂ : ∀ t<s, ∀ i<2^t,
      (∑ r ∈ P t i, w t i r*edgeMean A (d₂ t i r))=b₂ t (i+1)-b₂ t i) :
    ∃ t<s, ∃ i<2^t, ∃ r ∈ P t i, 0<w t i r ∧
      ∃ F ⊆ A, ((A.card : ℝ)/2)≤(F.card : ℝ) ∧
        ∀ a ∈ F, d₁ t i r a≤K ∧ d₂ t i r a≤K := by
  classical
  obtain ⟨t,ht,htcap⟩ := common_scale s hs L h₁ h₂
    (fun t => b₁ t (2^t)) (fun t => b₂ t (2^t))
    hL₁ hL₂ hN₁ hN₂ hb₁ hb₂
  let M := (2 : ℕ)^t
  have hM : 0 < M := by dsimp [M]; positivity
  have hMr : 0 < (M : ℝ) := by exact_mod_cast hM
  have hcap : b₁ t M+b₂ t M≤(4*L/(s : ℝ))*(M : ℝ) := by
    apply (div_le_iff₀ hMr).mp
    simpa [M,Nat.cast_pow] using htcap
  obtain ⟨i,hi,r,hr,hrpos,hmean⟩ := common_index_past M hM (4*L/(s : ℝ))
    (b₁ t) (b₂ t) (P t) (w t)
    (fun i r => edgeMean A (d₁ t i r)) (fun i r => edgeMean A (d₂ t i r))
    (hbz₁ t ht) (hbz₂ t ht) hcap (hw t ht) (hwm t ht) (hstep₁ t ht) (hstep₂ t ht)
  let F := A.filter (fun a => d₁ t i r a≤K ∧ d₂ t i r a≤K)
  have hc : 0 < (A.card : ℝ) := by exact_mod_cast hA.card_pos
  have hbound : (∑ a ∈ A, (d₁ t i r a+d₂ t i r a))≤K*(A.card : ℝ)/2 := by
    have hh := hmean.trans hbudget
    unfold edgeMean at hh
    rw [← add_div, ← Finset.sum_add_distrib] at hh
    have hh' := (div_le_iff₀ hc).mp hh
    linarith
  refine ⟨t,ht,i,hi,r,hr,hrpos,F,Finset.filter_subset _ _,
    simultaneous_good_edges A _ _ K hK (hd₁ t ht i hi r hr) (hd₂ t ht i hi r hr) hbound,
    ?_⟩
  intro a ha
  exact (Finset.mem_filter.mp ha).2

end AffineCollision.Smoothing
#print axioms AffineCollision.Smoothing.uniform_current_fiber_increment

#print axioms AffineCollision.Smoothing.actual_past_uniform_increment
#print axioms AffineCollision.Smoothing.weighted_reference_center_cover

#print axioms AffineCollision.Smoothing.observedRows_coarsen_compat
#print axioms AffineCollision.Smoothing.afterOutput_support

#print axioms AffineCollision.Smoothing.finite_support_translate_kl_increment

#print axioms AffineCollision.Smoothing.simultaneous_smoothing_selection

