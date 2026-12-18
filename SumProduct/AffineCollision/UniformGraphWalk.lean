import SumProduct.AffineCollision.GroupedKernel
import Mathlib.Tactic.Ring
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.SplitIfs

/-! Uniform grouped joins on the actual finite edge set. Every pair
count below refers to original edges. Large-group pruning loses
stationary mass exactly on the discarded edge classes. -/
namespace AffineCollision.UniformGraphWalk
open scoped BigOperators
open AffineCollision.GroupedKernel

variable {E X G : Type*} [Fintype E] [Fintype X] [DecidableEq X] [DecidableEq G]

def fiber {A : Type*} [DecidableEq A] (lab : E → A) (a : A) : Finset E :=
  Finset.univ.filter (fun e => lab e = a)

def degree (owner : E → X) (x : X) : ℕ := (fiber owner x).card
def groupSize (lab : E → G) (a : G) : ℕ := (fiber lab a).card

noncomputable def edgeWt (_ : E) : ℝ := ((Fintype.card E : ℝ)⁻¹)

noncomputable def pi (owner : E → X) : X → ℝ :=
  marginal (edgeWt : E → ℝ) owner

def keep (lab : E → G) (T : ℕ) (g : G) : Bool := decide (T ≤ groupSize lab g)

noncomputable def K (owner : E → X) (lab : E → G) (T : ℕ) : X → X → ℝ :=
  kernel edgeWt owner lab (keep lab T)

theorem edgeWt_nonneg (e : E) : 0 ≤ edgeWt e :=
  inv_nonneg.mpr (Nat.cast_nonneg _)

theorem edgeWt_pos [Nonempty E] (e : E) : 0 < edgeWt e :=
  inv_pos.mpr (by exact_mod_cast Fintype.card_pos)

theorem sum_edgeWt [Nonempty E] : (∑ e : E, edgeWt e) = 1 := by
  have hn : (Fintype.card E : ℝ) ≠ 0 := by exact_mod_cast (Fintype.card_ne_zero : Fintype.card E ≠ 0)
  change (∑ _e : E, (Fintype.card E : ℝ)⁻¹) = 1
  rw [Finset.sum_const,nsmul_eq_mul,Finset.card_univ]
  exact mul_inv_cancel₀ hn

omit [Fintype X] in
theorem pi_nonneg (owner : E → X) (x : X) : 0 ≤ pi owner x :=
  marginal_nonneg _ edgeWt_nonneg owner x

theorem pi_sum [Nonempty E] (owner : E → X) : (∑ x, pi owner x) = 1 := by
  unfold pi marginal
  rw [Finset.sum_comm]
  simpa only [Finset.sum_ite_eq, Finset.mem_univ, ite_true] using (sum_edgeWt (E:=E))

omit [Fintype X] in
theorem K_nonneg (owner : E → X) (lab : E → G) (T : ℕ) (x y : X) :
    0 ≤ K owner lab T x y := kernel_nonneg _ edgeWt_nonneg owner lab _ x y

theorem K_rows (owner : E → X) (lab : E → G) (T : ℕ) (x : X) :
    ∑ y, K owner lab T x y ≤ 1 := kernel_rows _ edgeWt_nonneg owner lab _ x

theorem K_balance (owner : E → X) (lab : E → G) (T : ℕ) (x y : X) :
    pi owner x * K owner lab T x y = pi owner y * K owner lab T y x :=
  detailed_balance _ edgeWt_nonneg owner lab _ x y

omit [Fintype X] in
theorem pi_eq (owner : E → X) (x : X) :
    pi owner x = (degree owner x : ℝ) / Fintype.card E := by
  change (∑ e : E, if owner e = x then edgeWt e else 0) = _
  rw [← Finset.sum_filter]
  change (∑ _a ∈ fiber owner x, (Fintype.card E:ℝ)⁻¹) = _
  rw [Finset.sum_const,nsmul_eq_mul]
  rfl

theorem bulk_eq (lab : E → G) (g : G) :
    bulk (edgeWt : E → ℝ) lab g = (groupSize lab g : ℝ) / Fintype.card E := by
  change (∑ e : E, if lab e = g then edgeWt e else 0) = _
  rw [← Finset.sum_filter]
  change (∑ _a ∈ fiber lab g, (Fintype.card E:ℝ)⁻¹) = _
  rw [Finset.sum_const,nsmul_eq_mul]
  rfl

theorem member_group_pos (lab : E → G) (e : E) : 0 < groupSize lab (lab e) := by
  apply Finset.card_pos.mpr
  exact ⟨e,Finset.mem_filter.mpr ⟨Finset.mem_univ _,rfl⟩⟩

theorem bulk_pos_mem [Nonempty E] (lab : E → G) (e : E) :
    0 < bulk (edgeWt : E → ℝ) lab (lab e) := by
  rw [bulk_eq]
  exact div_pos (by exact_mod_cast member_group_pos lab e) (by exact_mod_cast Fintype.card_pos)

theorem pair_sum_exact [Nonempty E] (lab : E → G) (T : ℕ) (e : E) :
    ∑ f, pair (edgeWt : E → ℝ) lab (keep lab T) e f =
      if keep lab T (lab e) = true then edgeWt e else 0 := by
  by_cases hk : keep lab T (lab e) = true
  · rw [ite_eq_left hk]
    have h : (∑ f, pair (edgeWt : E → ℝ) lab (keep lab T) e f) =
        (edgeWt e / bulk edgeWt lab (lab e)) * bulk edgeWt lab (lab e) := by
      rw [mul_comm,bulk,Finset.sum_mul]
      apply Finset.sum_congr rfl
      intro f _
      simp only [pair,hk,and_true]
      split_ifs
      · unfold bulk; ring
      · ring
    rw [h,div_mul_cancel₀ _ (bulk_pos_mem lab e).ne']
  · simp [pair,hk]

/-- Class deletion has this exact π-stationary cost, with no rowwise
small-class bound (which in general would be false). -/
theorem stationary_small_exact [Nonempty E] (owner : E → X) (lab : E → G)
    (T : ℕ) :
    (∑ x, pi owner x * (1 - ∑ y, K owner lab T x y)) =
       (∑ e : E, if groupSize lab (lab e) < T then edgeWt e else 0) := by
  have hflow : (∑ x, ∑ y, pi owner x * K owner lab T x y) =
      ∑ e : E, if keep lab T (lab e) = true then edgeWt e else 0 := by
    change (∑ x, ∑ y, marginal edgeWt owner x * kernel edgeWt owner lab (keep lab T) x y) = _
    simp only [marginal_kernel _ edgeWt_nonneg]
    unfold flow
    let p : E → E → ℝ := pair edgeWt lab (keep lab T)
    let v (x y : X) (e f : E) := if owner e = x ∧ owner f = y then p e f else 0
    change (∑ x,∑ y,∑ e,∑ f,v x y e f) = _
    calc
      _ = ∑ x,∑ e,∑ f,∑ y,v x y e f := by
        apply Finset.sum_congr rfl
        intro x _
        rw [Finset.sum_comm]
        apply Finset.sum_congr rfl
        intro e _
        rw [Finset.sum_comm]
      _ = ∑ e,∑ f,∑ x,∑ y,v x y e f := by
        rw [Finset.sum_comm]
        apply Finset.sum_congr rfl
        intro e _
        rw [Finset.sum_comm]
      _ = ∑ e,∑ f,p e f := by
        apply Finset.sum_congr rfl
        intro e _
        apply Finset.sum_congr rfl
        intro f _
        have hy (x : X) : (∑ y : X,v x y e f) = if owner e = x then p e f else 0 := by
          by_cases hx : owner e = x <;> simp [v,hx,eq_comm (a := owner f)]
        simp_rw [hy]
        simp [eq_comm (a := owner e)]
      _ = _ := by simp only [p,pair_sum_exact]
  simp_rw [mul_sub,mul_one,Finset.mul_sum]
  rw [Finset.sum_sub_distrib,hflow,pi_sum owner,← sum_edgeWt (E:=E), ← Finset.sum_sub_distrib]
  apply Finset.sum_congr rfl
  intro e _
  by_cases h : T ≤ groupSize lab (lab e)
  · simp [keep,h,not_lt_of_ge h]
  · simp [keep,h,Nat.lt_of_not_ge h]

/-- Counting discarded physical edges by the actual finite class alphabet. -/
theorem stationary_small_bound [Nonempty E] [Fintype G]
    (owner : E → X) (lab : E → G) (T : ℕ) :
    (∑ x, pi owner x * (1 - ∑ y, K owner lab T x y)) ≤
       ((Fintype.card G * T : ℕ) : ℝ) / Fintype.card E := by
  classical
  rw [stationary_small_exact]
  rw [← Finset.sum_fiberwise_of_maps_to
    (g := lab) (t := Finset.univ) (fun _ _ => Finset.mem_univ _) 
    (fun e => if groupSize lab (lab e) < T then edgeWt e else 0)]
  have he (g : G) :
      ∑ e ∈ (Finset.univ : Finset E).filter (fun e => lab e=g),
       (if groupSize lab (lab e) < T then edgeWt e else 0) ≤ (T : ℝ) / Fintype.card E := by
    by_cases h : groupSize lab g < T
    · calc
        _ = (groupSize lab g : ℝ) / Fintype.card E := by
          change (∑ e ∈ fiber lab g, if groupSize lab (lab e) < T then edgeWt e else 0) = _
          have hv : ∀ e ∈ fiber lab g, (if groupSize lab (lab e) < T then edgeWt e else 0) = edgeWt e := by
            intro e he
            rw [(Finset.mem_filter.mp he).2, ite_eq_left h]
          rw [Finset.sum_congr rfl hv]
          change (∑ _a ∈ fiber lab g, (Fintype.card E:ℝ)⁻¹) = _
          rw [Finset.sum_const,nsmul_eq_mul]
          rfl
        _ ≤ _ := div_le_div_of_nonneg_right (by exact_mod_cast h.le) (Nat.cast_nonneg _)
    · apply le_trans _ (div_nonneg (Nat.cast_nonneg _) (Nat.cast_nonneg _))
      apply Finset.sum_nonpos
      intro e he
      simp [(Finset.mem_filter.mp he).2,h]
  calc
    _ ≤ ∑ _g : G, (T : ℝ) / Fintype.card E := Finset.sum_le_sum (fun g _ => he g)
    _ = _ := by rw [Finset.sum_const,nsmul_eq_mul,Finset.card_univ,Nat.cast_mul,mul_div_assoc]

def pairSet (owner : E → X) (lab : E → G) (x y : X) : Finset (E × E) :=
  Finset.univ.filter (fun p => owner p.1 = x ∧ owner p.2 = y ∧ lab p.2 = lab p.1)

theorem pair_bound [Nonempty E] (lab : E → G) (T : ℕ) (hT : 0 < T) (e f : E) :
    pair (edgeWt : E → ℝ) lab (keep lab T) e f ≤ ((Fintype.card E : ℝ)⁻¹) / T := by
  unfold pair
  split_ifs with hh
  · have hs : T ≤ groupSize lab (lab e) := of_decide_eq_true hh.2
    have hn : (Fintype.card E : ℝ) ≠ 0 := by exact_mod_cast (Fintype.card_ne_zero : Fintype.card E ≠ 0)
    have hg : (groupSize lab (lab e) : ℝ) ≠ 0 := by exact_mod_cast (member_group_pos lab e).ne'
    rw [bulk_eq]
    change (((Fintype.card E : ℝ)⁻¹)*((Fintype.card E : ℝ)⁻¹)) /
      ((groupSize lab (lab e) : ℝ) / Fintype.card E) ≤ _
    have a : (((Fintype.card E : ℝ)⁻¹)*((Fintype.card E : ℝ)⁻¹)) /
        ((groupSize lab (lab e) : ℝ) / Fintype.card E) =
        ((Fintype.card E : ℝ)⁻¹) / groupSize lab (lab e) := by
      field_simp [hn,hg]
    rw [a]
    exact div_le_div_of_nonneg_left (inv_nonneg.mpr (Nat.cast_nonneg _))
      (by exact_mod_cast hT) (by exact_mod_cast hs)
  · exact div_nonneg (inv_nonneg.mpr (Nat.cast_nonneg _)) (Nat.cast_nonneg _)

omit [Fintype X] in
theorem flow_bound [Nonempty E] (owner : E → X) (lab : E → G) (T : ℕ) (hT : 0 < T)
    (x y : X) :
    flow (edgeWt : E → ℝ) owner lab (keep lab T) x y ≤
       ((pairSet owner lab x y).card : ℝ) * ((Fintype.card E : ℝ)⁻¹ / T) := by
  classical
  let u (p : E × E) := if owner p.1 = x ∧ owner p.2 = y then
    pair edgeWt lab (keep lab T) p.1 p.2 else 0
  change (∑ e : E,∑ f : E,u (e,f)) ≤ _
  rw [← Fintype.sum_prod_type]
  unfold u
  let d : ℝ := ((Fintype.card E : ℝ)⁻¹ / T)
  calc
    _ ≤ ∑ p : E × E, if p ∈ pairSet owner lab x y then d else 0 := by
      apply Finset.sum_le_sum
      rintro ⟨e,f⟩ _
      by_cases he : owner e = x ∧ owner f = y
      · rw [ite_eq_left he]
        by_cases hl : lab f = lab e
        · have hm : (e,f) ∈ pairSet owner lab x y :=
            Finset.mem_filter.mpr ⟨Finset.mem_univ _,he.1,he.2,hl⟩
          rw [ite_eq_left hm]
          exact pair_bound lab T hT e f
        · have hm : (e,f) ∉ pairSet owner lab x y := fun hh => hl (Finset.mem_filter.mp hh).2.2.2
          rw [ite_eq_right hm]
          simp [pair,hl]
      · have hm : (e,f) ∉ pairSet owner lab x y := fun hh =>
          he ⟨(Finset.mem_filter.mp hh).2.1,(Finset.mem_filter.mp hh).2.2.1⟩
        rw [ite_eq_right he,ite_eq_right hm]
    _ = _ := by rw [← Finset.sum_filter,Finset.filter_mem_eq_inter,Finset.univ_inter,
      Finset.sum_const,nsmul_eq_mul]

omit [Fintype X] in
theorem point_bound [Nonempty E] (owner : E → X) (lab : E → G) (T d : ℕ)
    (hT : 0 < T) (hd : 0 < d) (x y : X) (hdeg : d ≤ degree owner x) :
    K owner lab T x y ≤ ((pairSet owner lab x y).card:ℝ) / ((d:ℝ)*T) := by
  have hn : 0 < (Fintype.card E : ℝ) := by exact_mod_cast Fintype.card_pos
  have hdx : 0 < (degree owner x : ℝ) := by exact_mod_cast (hd.trans_le hdeg)
  have ht : 0 < (T : ℝ) := by exact_mod_cast hT
  have hd' : 0 < (d : ℝ) := by exact_mod_cast hd
  calc
    _ ≤ (((pairSet owner lab x y).card : ℝ) * ((Fintype.card E : ℝ)⁻¹ / T)) /
        ((degree owner x : ℝ) / Fintype.card E) := by
      unfold K kernel
      rw [← show pi owner x = marginal edgeWt owner x from rfl, pi_eq]
      exact div_le_div_of_nonneg_right (flow_bound owner lab T hT x y)
        (div_nonneg hdx.le hn.le)
    _ = ((pairSet owner lab x y).card:ℝ) / ((degree owner x : ℝ)*T) := by
      field_simp [hn.ne',hdx.ne',ht.ne']
    _ ≤ _ := div_le_div_of_nonneg_left (Nat.cast_nonneg _) (mul_pos hd' ht)
      (mul_le_mul_of_nonneg_right (by exact_mod_cast hdeg) ht.le)

omit [Fintype X] in
theorem supports [Nonempty E] (owner : E → X) (lab : E → G)
    (T : ℕ) (hT : 0 < T) (x y : X) (h : K owner lab T x y ≠ 0) :
    (pairSet owner lab x y).Nonempty := by
  by_contra hn
  have he := Finset.not_nonempty_iff_eq_empty.mp hn
  have hz := flow_bound owner lab T hT x y
  rw [he,Finset.card_empty,Nat.cast_zero,zero_mul] at hz
  have hf : flow (edgeWt : E → ℝ) owner lab (keep lab T) x y = 0 :=
    le_antisymm hz (flow_nonneg _ edgeWt_nonneg owner lab _ x y)
  exact h (by simp [K,kernel,hf])

omit [Fintype X] in
/-- At fixed first endpoints, a real partner determines the first edge;
the arithmetic law then determines the second partner and second edge. -/
theorem pairSet_card_le (owner : E → X) (lab : E → G) (mate : E → ℚ)
    (hi : Function.Injective (fun e => (owner e,mate e)))
    (D : Finset ℚ) (hD : ∀ e, mate e ∈ D) (x y : X) (t : ℚ → ℚ)
    (hforce : ∀ e f, owner e=x → owner f=y → lab f=lab e → mate f=t (mate e)) :
    (pairSet owner lab x y).card ≤ (D.filter (fun z => t z ∈ D)).card := by
  classical
  apply Finset.card_le_card_of_injOn (fun p => mate p.1)
  · intro p hp
    obtain ⟨hx,hy,hl⟩ := (Finset.mem_filter.mp hp).2
    exact Finset.mem_filter.mpr ⟨hD _,(hforce _ _ hx hy hl) ▸ hD _⟩
  · intro p hp p' hp' hm
    obtain ⟨hx,hy,hl⟩ := (Finset.mem_filter.mp hp).2
    obtain ⟨hx',hy',hl'⟩ := (Finset.mem_filter.mp hp').2
    change mate p.1 = mate p'.1 at hm
    have he : p.1 = p'.1 := hi (Prod.ext (hx.trans hx'.symm) hm)
    have hf : mate p.2 = mate p'.2 := by rw [hforce _ _ hx hy hl,hforce _ _ hx' hy' hl',hm]
    exact Prod.ext he (hi (Prod.ext (hy.trans hy'.symm) hf))

#print axioms pairSet_card_le
#print axioms stationary_small_exact
#print axioms stationary_small_bound
end AffineCollision.UniformGraphWalk

