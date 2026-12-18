import SumProduct.AffineCollision.UniformGraphWalk
import SumProduct.Reduction.ActualWalkMain
import SumProduct.Reduction.RationalWalkConstraints
import Mathlib.Tactic

/-! Exact budgets for genuine sum/product edge classes in a retained
partner bin. The stationarity losses and point probabilities use the
same normalized physical incidence measure. -/
namespace AffineCollision.BinnedGraphWalk
open scoped BigOperators
open AffineCollision.UniformGraphWalk

variable {E X Gp Gs : Type*} [Fintype E] [Fintype X] [DecidableEq X]
    [DecidableEq Gp] [DecidableEq Gs]

def shiftDegree (D : Finset ℚ) (h : ℚ) : ℕ :=
  (D.filter (fun z => z-h ∈ D)).card

theorem shiftDegree_eq (D : Finset ℚ) (h : ℚ) :
    D.filter (fun z => z-h ∈ D) = (D ∩ (D.image (fun z => z+h))) := by
  ext z
  constructor
  · intro hm
    obtain ⟨hz,hh⟩ := Finset.mem_filter.mp hm
    exact Finset.mem_inter.mpr ⟨hz,Finset.mem_image.mpr ⟨z-h,hh,by ring⟩⟩
  · intro hm
    obtain ⟨hz,hh⟩ := Finset.mem_inter.mp hm
    obtain ⟨y,hy,rfl⟩ := Finset.mem_image.mp hh
    exact Finset.mem_filter.mpr ⟨hz,by simpa using hy⟩

theorem shiftDegree_neg (D : Finset ℚ) (h : ℚ) : shiftDegree D (-h) = shiftDegree D h := by
  classical
  unfold shiftDegree
  apply Finset.card_bij (fun z _ => z+h)
  · intro z hz
    obtain ⟨hz,hzh⟩ := Finset.mem_filter.mp hz
    exact Finset.mem_filter.mpr ⟨by simpa using hzh,by simpa using hz⟩
  · intro z _ w _ hh
    exact add_right_cancel hh
  · intro z hz
    obtain ⟨hz,hzh⟩ := Finset.mem_filter.mp hz
    exact ⟨z-h,Finset.mem_filter.mpr ⟨hzh,by simpa using hz⟩,by ring⟩

def badShifts (H D : Finset ℚ) (S : ℕ) : Finset ℚ :=
  H.filter (fun h => h ≠ 0 ∧ S < shiftDegree D h)

noncomputable def KP (owner : E → X) (lab : E → Gs) (q : X → ℚ)
    (D : Finset ℚ) (T S : ℕ) (x y : X) : ℝ :=
  if q y-q x ≠ 0 ∧ shiftDegree D (q y-q x) ≤ S then K owner lab T x y else 0

omit [Fintype X] in
theorem KP_le (owner : E → X) (lab : E → Gs) (q : X → ℚ)
    (D : Finset ℚ) (T S : ℕ) (x y : X) :
    KP owner lab q D T S x y ≤ K owner lab T x y := by
  unfold KP
  split_ifs
  · exact le_rfl
  · exact K_nonneg owner lab T x y

omit [Fintype X] in
theorem KP_nonneg (owner : E → X) (lab : E → Gs) (q : X → ℚ)
    (D : Finset ℚ) (T S : ℕ) (x y : X) :
    0 ≤ KP owner lab q D T S x y := by
  unfold KP
  split_ifs
  · exact K_nonneg owner lab T x y
  · exact le_rfl

theorem KP_rows (owner : E → X) (lab : E → Gs) (q : X → ℚ)
    (D : Finset ℚ) (T S : ℕ) (x : X) :
    ∑ y, KP owner lab q D T S x y ≤ 1 :=
  (Finset.sum_le_sum (fun y _ => KP_le owner lab q D T S x y)).trans (K_rows owner lab T x)

theorem KP_balance (owner : E → X) (lab : E → Gs) (q : X → ℚ)
    (D : Finset ℚ) (T S : ℕ) (x y : X) :
    pi owner x * KP owner lab q D T S x y = pi owner y * KP owner lab q D T S y x := by
  have he : q x-q y = -(q y-q x) := by ring
  unfold KP
  simp only [he,shiftDegree_neg,neg_ne_zero]
  split_ifs
  · exact K_balance owner lab T x y
  · simp

omit [Fintype X] in
theorem sum_pairs (owner : E → X) (lab : E → Gs) (q : X → ℚ) (mate : E → ℚ)
    (hi : Function.Injective (fun e => (owner e,mate e)))
    (hs : ∀ e f, lab f=lab e → q (owner f)+mate f = q (owner e)+mate e)
    (D : Finset ℚ) (hD : ∀ e, mate e ∈ D) (x y : X) :
    (pairSet owner lab x y).card ≤ shiftDegree D (q y-q x) := by
  apply pairSet_card_le owner lab mate hi D hD x y (fun z => z-(q y-q x))
  intro e f he hf hc
  have h := hs e f hc
  rw [he,hf] at h
  linarith

omit [Fintype X] in
theorem product_pairs (owner : E → X) (lab : E → Gp) (q : X → ℚ) (mate : E → ℚ)
    (hi : Function.Injective (fun e => (owner e,mate e)))
    (hq : ∀ x, q x ≠ 0)
    (hp : ∀ e f, lab f=lab e → q (owner f)*mate f = q (owner e)*mate e)
    (D : Finset ℚ) (hD : ∀ e, mate e ∈ D) (x y : X) :
    (pairSet owner lab x y).card ≤ AffineCollision.Partner.ratioDegree D (q y/q x) := by
  apply pairSet_card_le owner lab mate hi D hD x y (fun z => z/(q y/q x))
  intro e f he hf hc
  have h := hp e f hc
  rw [he,hf] at h
  apply (eq_div_iff (div_ne_zero (hq y) (hq x))).mpr
  rw [← mul_div_assoc]
  apply (div_eq_iff (hq x)).mpr
  rw [mul_comm (mate f) (q y),h,mul_comm (q x) (mate e)]

omit [Fintype X] in
theorem sum_diagonal_pairs (owner : E → X) (lab : E → Gs) (q : X → ℚ) (mate : E → ℚ)
    (hi : Function.Injective (fun e => (owner e,mate e)))
    (hs : ∀ e f, lab f=lab e → q (owner f)+mate f = q (owner e)+mate e)
    (x : X) :
    (pairSet owner lab x x).card ≤ degree owner x := by
  apply Finset.card_le_card_of_injOn Prod.fst
  · intro a ha
    exact Finset.mem_filter.mpr ⟨Finset.mem_univ _,(Finset.mem_filter.mp ha).2.1⟩
  · intro a ha b hb hab
    obtain ⟨hxa,hya,hga⟩ := (Finset.mem_filter.mp ha).2
    obtain ⟨hxb,hyb,hgb⟩ := (Finset.mem_filter.mp hb).2
    have ha' := hs a.1 a.2 hga
    have hb' := hs b.1 b.2 hgb
    rw [hxa,hya] at ha'
    rw [hxb,hyb] at hb'
    have hm : mate a.2 = mate b.2 :=
      (add_left_cancel ha').trans ((congrArg mate hab).trans (add_left_cancel hb').symm)
    exact Prod.ext hab (hi (Prod.ext (hya.trans hyb.symm) hm))

omit [Fintype X] in
theorem sum_cap [Nonempty E]
    (owner : E → X) (lab : E → Gs) (q : X → ℚ) (mate : E → ℚ)
    (hi : Function.Injective (fun e => (owner e,mate e)))
    (hs : ∀ e f, lab f=lab e → q (owner f)+mate f = q (owner e)+mate e)
    (D : Finset ℚ) (hD : ∀ e, mate e ∈ D) (T d S : ℕ) (hT : 0 < T) (hd : 0 < d)
    (hdeg : ∀ x, d ≤ degree owner x) (x y : X) :
    KP owner lab q D T S x y ≤ (S : ℝ)/((d:ℝ)*T) := by
  unfold KP
  split_ifs with h
  · exact (point_bound owner lab T d hT hd x y (hdeg x)).trans
      (div_le_div_of_nonneg_right
        (by exact_mod_cast (sum_pairs owner lab q mate hi hs D hD x y).trans h.2)
        (by positivity))
  · positivity

omit [Fintype X] in
theorem product_cap [Nonempty E]
    (owner : E → X) (lab : E → Gp) (q : X → ℚ) (mate : E → ℚ)
    (hi : Function.Injective (fun e => (owner e,mate e)))
    (hq : ∀ x, q x ≠ 0)
    (hp : ∀ e f, lab f=lab e → q (owner f)*mate f = q (owner e)*mate e)
    (D : Finset ℚ) (hD : ∀ e, mate e ∈ D) (T d : ℕ) (hT : 0 < T) (hd : 0 < d)
    (hdeg : ∀ x, d ≤ degree owner x) (x y : X) :
    K owner lab T x y ≤ (AffineCollision.Partner.ratioDegree D (q y/q x) : ℝ)/((d:ℝ)*T) :=
  (point_bound owner lab T d hT hd x y (hdeg x)).trans
    (div_le_div_of_nonneg_right
      (by exact_mod_cast product_pairs owner lab q mate hi hq hp D hD x y)
      (by positivity))

omit [Fintype X] in
theorem sum_unpruned_cap [Nonempty E]
    (owner : E → X) (lab : E → Gs) (q : X → ℚ) (mate : E → ℚ)
    (hi : Function.Injective (fun e => (owner e,mate e)))
    (hs : ∀ e f, lab f=lab e → q (owner f)+mate f = q (owner e)+mate e)
    (D : Finset ℚ) (hD : ∀ e, mate e ∈ D) (T d : ℕ) (hT : 0 < T) (hd : 0 < d)
    (hdeg : ∀ x, d ≤ degree owner x) (x y : X) :
    K owner lab T x y ≤ (D.card : ℝ)/((d:ℝ)*T) := by
  have hh : (pairSet owner lab x y).card ≤ D.card :=
    (sum_pairs owner lab q mate hi hs D hD x y).trans
      (Finset.card_filter_le D (fun z => z-(q y-q x) ∈ D))
  exact (point_bound owner lab T d hT hd x y (hdeg x)).trans
    (div_le_div_of_nonneg_right (by exact_mod_cast hh) (by positivity))

omit [Fintype X] in
theorem sum_diagonal_cap [Nonempty E]
    (owner : E → X) (lab : E → Gs) (q : X → ℚ) (mate : E → ℚ)
    (hi : Function.Injective (fun e => (owner e,mate e)))
    (hs : ∀ e f, lab f=lab e → q (owner f)+mate f = q (owner e)+mate e)
    (T : ℕ) (hT : 0 < T) (x : X) (hdeg : 0 < degree owner x) :
    K owner lab T x x ≤ 1/(T:ℝ) := by
  have hn : (degree owner x : ℝ) ≠ 0 := by exact_mod_cast hdeg.ne'
  calc
    _ ≤ ((pairSet owner lab x x).card:ℝ)/((degree owner x:ℝ)*T) :=
      point_bound owner lab T (degree owner x) hT hdeg x x le_rfl
    _ ≤ (degree owner x : ℝ)/((degree owner x:ℝ)*T) :=
      div_le_div_of_nonneg_right (by exact_mod_cast sum_diagonal_pairs owner lab q mate hi hs x)
        (by positivity)
    _ = _ := by field_simp [hn]

omit [Fintype X] in
theorem sum_support [Nonempty E]
    (owner : E → X) (lab : E → Gs) (q : X → ℚ) (H : Finset ℚ)
    (hs : ∀ e f, lab f=lab e → q (owner f)-q (owner e) ∈ H)
    (T : ℕ) (hT : 0 < T) (x y : X) (hK : K owner lab T x y ≠ 0) : q y-q x ∈ H := by
  obtain ⟨p,hp⟩ := supports owner lab T hT x y hK
  obtain ⟨hx,hy,hc⟩ := (Finset.mem_filter.mp hp).2
  simpa only [hx,hy] using hs p.1 p.2 hc

omit [Fintype X] in
theorem product_support [Nonempty E]
    (owner : E → X) (lab : E → Gp) (q : X → ℚ) (R : Finset ℚ)
    (hs : ∀ e f, lab f=lab e → q (owner f)/q (owner e) ∈ R)
    (T : ℕ) (hT : 0 < T) (x y : X) (hK : K owner lab T x y ≠ 0) : q y/q x ∈ R := by
  obtain ⟨p,hp⟩ := supports owner lab T hT x y hK
  obtain ⟨hx,hy,hc⟩ := (Finset.mem_filter.mp hp).2
  simpa only [hx,hy] using hs p.1 p.2 hc

omit [Fintype X] in
theorem KP_support [Nonempty E]
    (owner : E → X) (lab : E → Gs) (q : X → ℚ) (H D : Finset ℚ)
    (hs : ∀ e f, lab f=lab e → q (owner f)-q (owner e) ∈ H)
    (T S : ℕ) (hT : 0 < T) (x y : X) (hK : KP owner lab q D T S x y ≠ 0) :
    q y-q x ∈ H := by
  unfold KP at hK
  split_ifs at hK
  · exact sum_support owner lab q H hs T hT x y hK
  · contradiction

/-- On a sum step the sole diagonal pays 1/T. All other deleted
destinations are injected into the actual finite bad-shift set. -/
theorem sum_row_loss [Nonempty E] (owner : E → X) (lab : E → Gs) (q : X → ℚ)
    (hq : Function.Injective q) (mate : E → ℚ)
    (hi : Function.Injective (fun e => (owner e,mate e)))
    (hs : ∀ e f, lab f=lab e → q (owner f)+mate f = q (owner e)+mate e)
    (H D : Finset ℚ) (hD : ∀ e, mate e ∈ D)
    (hsup : ∀ e f, lab f=lab e → q (owner f)-q (owner e) ∈ H)
    (T d S : ℕ) (hT : 0 < T) (hd : 0 < d) (hdeg : ∀ x, d ≤ degree owner x) (x : X) :
    (∑ y, K owner lab T x y) - (∑ y, KP owner lab q D T S x y) ≤
       1/(T:ℝ) + ((badShifts H D S).card:ℝ)*((D.card:ℝ)/((d:ℝ)*T)) := by
  classical
  let C := (D.card:ℝ)/((d:ℝ)*T)
  let B := badShifts H D S
  let V : Finset X := Finset.univ.filter (fun y => q y-q x ∈ B)
  have hc : 0 ≤ C := by dsimp [C]; positivity
  have ht : 0 ≤ 1/(T:ℝ) := by positivity
  have hv : V.card ≤ B.card :=
    Finset.card_le_card_of_injOn (fun y => q y-q x)
      (fun _ hm => (Finset.mem_filter.mp hm).2)
      (fun _ _ _ _ he => hq (sub_left_inj.mp he))
  rw [← Finset.sum_sub_distrib]
  calc
    _ ≤ ∑ y : X, ((if y=x then 1/(T:ℝ) else 0) + (if q y-q x ∈ B then C else 0)) := by
      apply Finset.sum_le_sum
      intro y _
      by_cases hy : y=x
      · subst y
        simpa [KP,B,badShifts] using sum_diagonal_cap owner lab q mate hi hs T hT x
          (hd.trans_le (hdeg x))
      · rw [ite_eq_right hy,zero_add]
        have hne : q y-q x ≠ 0 := fun hh => hy (hq (sub_eq_zero.mp hh))
        by_cases hB : q y-q x ∈ B
        · rw [ite_eq_left hB]
          have hlt : S < shiftDegree D (q y-q x) := (Finset.mem_filter.mp hB).2.2
          have hz : KP owner lab q D T S x y = 0 := by
            unfold KP
            exact ite_eq_right (fun h => (not_le_of_gt hlt) h.2)
          rw [hz,sub_zero]
          exact sum_unpruned_cap owner lab q mate hi hs D hD T d hT hd hdeg x y
        · rw [ite_eq_right hB]
          by_cases hsmall : shiftDegree D (q y-q x) ≤ S
          · simp [KP,hne,hsmall]
          · have hz : K owner lab T x y = 0 := by
              by_cases hn : K owner lab T x y = 0
              · exact hn
              · exact False.elim (hB (Finset.mem_filter.mpr
                  ⟨sum_support owner lab q H hsup T hT x y hn,hne,lt_of_not_ge hsmall⟩))
            simp [KP,hz]
    _ = 1/(T:ℝ) + (V.card:ℝ)*C := by
      rw [Finset.sum_add_distrib,Finset.sum_ite_eq',ite_eq_left (Finset.mem_univ _),
        ← Finset.sum_filter,Finset.sum_const,nsmul_eq_mul]
    _ ≤ _ := add_le_add (le_refl _) (mul_le_mul_of_nonneg_right (Nat.cast_le.mpr hv) hc)

/-- Combine stationary small-class and physical extra-shift pruning
budgets under the same incidence distribution. -/
theorem sum_stationary_loss [Nonempty E] [Fintype Gs]
    (owner : E → X) (lab : E → Gs) (q : X → ℚ)
    (hq : Function.Injective q) (mate : E → ℚ)
    (hi : Function.Injective (fun e => (owner e,mate e)))
    (hs : ∀ e f, lab f=lab e → q (owner f)+mate f = q (owner e)+mate e)
    (H D : Finset ℚ) (hD : ∀ e, mate e ∈ D)
    (hsup : ∀ e f, lab f=lab e → q (owner f)-q (owner e) ∈ H)
    (T d S N : ℕ) (hT : 0 < T) (hd : 0 < d) (hdeg : ∀ x, d ≤ degree owner x)
    (hbad : (badShifts H D S).card ≤ N) :
    (∑ x, pi owner x * (1-∑ y,KP owner lab q D T S x y)) ≤
       ((Fintype.card Gs * T : ℕ):ℝ)/Fintype.card E +
         (1/(T:ℝ) + (N:ℝ)*((D.card:ℝ)/((d:ℝ)*T))) := by
  let C := (D.card:ℝ)/((d:ℝ)*T)
  let c := 1/(T:ℝ) + (N:ℝ)*C
  have hi' (x : X) : 1 - (∑ y,KP owner lab q D T S x y) ≤ 1 - (∑ y,K owner lab T x y) + c := by
    have hh := sum_row_loss owner lab q hq mate hi hs H D hD hsup T d S hT hd hdeg x
    have hh' : ((badShifts H D S).card:ℝ)*C ≤ (N:ℝ)*C :=
      mul_le_mul_of_nonneg_right (by exact_mod_cast hbad) (by dsimp [C]; positivity)
    dsimp [c]
    change _ ≤ (1-(∑ y,K owner lab T x y)) + (1/(T:ℝ) + (N:ℝ)*C)
    change (∑ y,K owner lab T x y) - (∑ y,KP owner lab q D T S x y) ≤
      1/(T:ℝ) + ((badShifts H D S).card:ℝ)*C at hh
    linarith
  calc
    _ ≤ ∑ x, pi owner x * ((1-∑ y,K owner lab T x y) + c) :=
      Finset.sum_le_sum (fun x _ => mul_le_mul_of_nonneg_left (hi' x) (pi_nonneg owner x))
    _ = (∑ x, pi owner x * (1-∑ y,K owner lab T x y)) + c := by
      simp only [mul_add,Finset.sum_add_distrib]
      rw [← Finset.sum_mul,pi_sum,one_mul]
    _ ≤ _ := add_le_add (stationary_small_bound owner lab T) (le_refl c)

noncomputable def ratioWeight (D : Finset ℚ) (d T : ℕ) (r : ℚ) : ℝ :=
  (AffineCollision.Partner.ratioDegree D r : ℝ) / ((d:ℝ)*T)

theorem ratioWeight_nonneg (D : Finset ℚ) (d T : ℕ) (r : ℚ) :
    0 ≤ ratioWeight D d T r := by unfold ratioWeight; positivity

theorem ratioWeight_max (D : Finset ℚ) (d T : ℕ) (r : ℚ) :
    ratioWeight D d T r ≤ (D.card:ℝ)/((d:ℝ)*T) := by
  apply div_le_div_of_nonneg_right _ (by positivity)
  exact_mod_cast Finset.card_filter_le D (fun z => z / r ∈ D)

theorem ratioWeight_sum (A R D : Finset ℚ) (hDA : D ⊆ A)
    (hR : ∀ r ∈ R, r ≠ 0) (hD : ∀ z ∈ D, z ≠ 0) (hinv : ∀ r ∈ R, r⁻¹ ∈ R)
    (d T U : ℕ) (hU : ∀ z ∈ D, (AffineCollision.Partner.ball A R z).card ≤ U) :
    ∑ r ∈ R, ratioWeight D d T r ≤ ((D.card*U : ℕ):ℝ)/((d:ℝ)*T) := by
  unfold ratioWeight
  rw [← Finset.sum_div]
  apply div_le_div_of_nonneg_right _ (by positivity)
  exact_mod_cast AffineCollision.Partner.ratio_degree_mass_cap A R D hDA hR hD hinv U hU

/-- Single, exact finite retained-bin dichotomy. The inputs describe the
original physical classes and numeric budgets, not hypothetical walks or
nearly-valid layouts. All transition and stationary-loss bounds are
proved from the bin. -/
theorem layouts_of_binned_graph [Nonempty E] [Fintype Gp] [Fintype Gs]
    (owner : E → X) (labP : E → Gp) (labS : E → Gs) (q : X → ℚ) (mate : E → ℚ)
    (hq : Function.Injective q) (hq0 : ∀ x, q x ≠ 0)
    (hi : Function.Injective (fun e => (owner e,mate e)))
    (hs : ∀ e f, labS f=labS e → q (owner f)+mate f = q (owner e)+mate e)
    (hp : ∀ e f, labP f=labP e → q (owner f)*mate f = q (owner e)*mate e)
    (H R D : Finset ℚ) (hR : ∀ r ∈ R, 0 < r)
    (hDP : ∀ y ∈ D, 0 < y) (hD : ∀ e, mate e ∈ D)
    (hsupS : ∀ e f, labS f=labS e → q (owner f)-q (owner e) ∈ H)
    (hsupP : ∀ e f, labP f=labP e → q (owner f)/q (owner e) ∈ R)
    (N b T d k : ℕ) (hT : 0 < T) (hd : 0 < d) (hdeg : ∀ x, d ≤ degree owner x)
    (hb : 1 ≤ b) (gauge : Fin b → ℚ) (hgauge : ∀ j, 0 < gauge j) (assign : ℚ → Fin b)
    (hmargin : (Fintype.card X : ℝ) *
       (((4*N^3:ℕ):ℝ) * (((8*b*N^3:ℕ):ℝ)/((d:ℝ)*T)) *
         (∑ r ∈ R, ratioWeight D d T r))^k <
       1 - ∑ n ∈ Finset.range (2*k),
        (if n%2=0 then
          (((Fintype.card Gp*T:ℕ):ℝ)/Fintype.card E) + (N:ℝ)*((D.card:ℝ)/((d:ℝ)*T))
        else
          (((Fintype.card Gs*T:ℕ):ℝ)/Fintype.card E) +
            (1/(T:ℝ)+(N:ℝ)*((D.card:ℝ)/((d:ℝ)*T))))) :
    (∃ S : ShiftsLayout N b, (∀ i, S.shift i ∈ H) ∧ S.gauge=gauge ∧
       ∀ a, S.x a ∈ D ∧ S.y a ∈ D ∧ S.leftGauge a=assign (S.x a) ∧
         S.rightGauge a=assign (S.y a)) ∨
    (∃ rs : List ℚ, rs.length < k ∧ (∀ r ∈ rs, r ∈ R) ∧
      ∃ S : SlopesLayout N, (∀ i, S.slope i ∈ R) ∧
        ∀ a, S.x a ∈ AffineCollision.Residual.residuals H rs ∧ -S.y a ∈ H) := by
  let S := 8*b*N^3
  let B := badShifts H D S
  by_cases hN : N ≤ B.card
  · left
    obtain ⟨Z,hZ,hg,hpts⟩ :=
      AffineCollision.LayoutBad.shifts_from_bad D B N b hN hDP
        (fun h hh => by
          have hp := (Finset.mem_filter.mp hh).2
          exact ⟨hp.1,by simpa only [shiftDegree,shiftDegree_eq,S] using hp.2⟩)
        hb gauge hgauge assign
    exact ⟨Z,fun i => (Finset.mem_filter.mp (hZ i)).1,hg,hpts⟩
  · right
    let KM := K owner labP T
    let KA := KP owner labS q D T S
    let err n := if n%2=0 then (((Fintype.card Gp*T:ℕ):ℝ)/Fintype.card E)
      else (((Fintype.card Gs*T:ℕ):ℝ)/Fintype.card E) +
              (1/(T:ℝ)+(N:ℝ)*((D.card:ℝ)/((d:ℝ)*T)))
    have hbase : ∀ n < 2*k,
        ∑ x, pi owner x * (1-∑ y,ActualCensor.kernel KM KA n x y) ≤ err n := by
      intro n _
      by_cases he : n%2=0
      · simpa only [ActualCensor.kernel,err,ite_eq_left he,KM] using
          stationary_small_bound owner labP T
      · simpa only [ActualCensor.kernel,err,ite_eq_right he,KA] using
          sum_stationary_loss owner labS q hq mate hi hs H D hD hsupS T d S N hT hd hdeg
            (Nat.le_of_lt (Nat.lt_of_not_ge hN))
    have hrows : ∀ n x, ∑ y, ActualCensor.kernel KM KA n x y ≤ 1 := by
      intro n x
      unfold ActualCensor.kernel
      split_ifs
      · exact K_rows owner labP T x
      · exact KP_rows owner labS q D T S x
    have hbal : ∀ n x y,
        pi owner x*ActualCensor.kernel KM KA n x y =
          pi owner y*ActualCensor.kernel KM KA n y x := by
      intro n x y
      unfold ActualCensor.kernel
      split_ifs
      · exact K_balance owner labP T x y
      · exact KP_balance owner labS q D T S x y
    have herr (n : ℕ) :
        (err n + if n%2=0 then (N:ℝ)*((D.card:ℝ)/((d:ℝ)*T)) else 0) =
        (if n%2=0 then
          (((Fintype.card Gp*T:ℕ):ℝ)/Fintype.card E) + (N:ℝ)*((D.card:ℝ)/((d:ℝ)*T))
        else
          (((Fintype.card Gs*T:ℕ):ℝ)/Fintype.card E) +
            (1/(T:ℝ)+(N:ℝ)*((D.card:ℝ)/((d:ℝ)*T)))) := by
      by_cases h : n%2=0 <;> simp [err,h]
    have hM := product_support owner labP q R hsupP T hT
    have hP := KP_support owner labS q H D hsupS T S hT
    obtain ⟨j,hjk,p,hp',Z,hZ,hpts⟩ :=
      ActualWalkMain.layout_of_weighted_margin q hq hq0 (pi owner) (pi_nonneg owner) (pi_sum owner)
        KM KA (K_nonneg owner labP T) (KP_nonneg owner labS q D T S)
        hrows hbal H R hR hM hP N k ((S:ℝ)/((d:ℝ)*T)) ((D.card:ℝ)/((d:ℝ)*T))
        (ratioWeight D d T) (by positivity) (by positivity)
        (ratioWeight_nonneg D d T) (ratioWeight_max D d T)
        (product_cap owner labP q mate hi hq0 hp D hD T d hT hd hdeg)
        (sum_cap owner labS q mate hi hs D hD T d S hT hd hdeg)
        err hbase (by simpa only [S,herr] using hmargin)
    have hlen : (ActualCensor.ratios q (2*j) p).length = j :=
      congrArg List.length (ActualCensor.ratios_word q j p) |>.trans
        (ActualWalk.word_length q j p)
    have hmem : ∀ r ∈ ActualCensor.ratios q (2*j) p, r ∈ R := by
      rw [ActualCensor.ratios_word]
      exact (ActualCensor.surv_data q (pi owner) KM KA H R (4*N^3) hM hP j p hp').1
    exact ⟨_,by rwa [hlen],hmem,Z,hZ,hpts⟩

#print axioms layouts_of_binned_graph
#print axioms ratioWeight_sum
#print axioms sum_row_loss
#print axioms sum_stationary_loss
#print axioms shiftDegree_neg
#print axioms sum_pairs
#print axioms product_pairs
#print axioms sum_cap
#print axioms product_cap
#print axioms sum_diagonal_cap
end AffineCollision.BinnedGraphWalk

