import SumProduct.AffineCollision.CollisionGroup
import SumProduct.AffineCollision.NoiseWords

/-! Build the actual common group board from the scalar popular-move sets.
These are finite physical-label implications, without the global input-to-layout argument. -/

namespace AffineCollision
open Finset
open scoped Finset BigOperators

noncomputable def unitOf (x : ℚ) : Additive ℚˣ :=
  if h : x = 0 then 0 else Additive.ofMul (Units.mk0 x h)

theorem unitOf_coe {x : ℚ} (h : x ≠ 0) : (unitOf x).toMul.val = x := by
  simp [unitOf,h]

theorem unitOf_injOn {Z : Finset ℚ} (hZ : ∀ x ∈ Z, 0 < x) :
    Set.InjOn unitOf (Z : Set ℚ) := by
  intro u hu v hv e
  have he := congrArg (fun z : Additive ℚˣ => z.toMul.val) e
  change (unitOf u).toMul.val = (unitOf v).toMul.val at he
  rw [unitOf_coe (hZ _ hu).ne', unitOf_coe (hZ _ hv).ne'] at he
  exact he

theorem unitOf_mul {x y : ℚ} (hx : x ≠ 0) (hy : y ≠ 0) :
    unitOf (x*y) = unitOf x + unitOf y := by
  simp [unitOf, hx, hy, mul_ne_zero hx hy]

theorem slope_label_unit {N : ℕ} (X : SlopesLayout N) (a : Addr N (N^2)) :
    slopeGroupLabel X a = (X.x a, X.y a, unitOf (X.slope a.1)) := by
  simp [slopeGroupLabel, unitOf, (X.slope_pos a.1).ne']

theorem shift_label_unit {N b : ℕ} (X : ShiftsLayout N b) (a : ShiftAddr N b) :
    shiftGroupLabel X a =
      (X.shift a.1, unitOf (X.x a / X.gauge (X.leftGauge a)),
        unitOf (X.y a / X.gauge (X.rightGauge a))) := by
  simp [shiftGroupLabel, unitOf, (div_pos (X.x_pos a) (X.gauge_pos _)).ne',
    (div_pos (X.y_pos a) (X.gauge_pos _)).ne']

theorem unitBoard_card {Z : Finset ℚ} (hZ : ∀ x ∈ Z, 0 < x) :
    (Z.image unitOf).card = Z.card := Finset.card_image_of_injOn (unitOf_injOn hZ)

theorem unitBoard_return {Z : Finset ℚ} (hZ : ∀ x ∈ Z, 0 < x) {d : ℚ} (hd : d ≠ 0) :
    (Z.filter fun z => z*d ∈ Z).card ≤
      ((Z.image unitOf).filter fun z => z+unitOf d ∈ Z.image unitOf).card := by
  apply Finset.card_le_card_of_injOn unitOf
  · intro x hx
    obtain ⟨hx0, hx1⟩ := Finset.mem_filter.mp hx
    refine Finset.mem_filter.mpr ⟨Finset.mem_image_of_mem _ hx0, ?_⟩
    rw [← unitOf_mul (hZ _ hx0).ne' hd]
    exact Finset.mem_image_of_mem _ hx1
  · exact (unitOf_injOn hZ).mono (fun x hx => (Finset.mem_filter.mp hx).1)

theorem slopeBoard_of_scalar {N k : ℕ} (X : SlopesLayout N)
    (T Z : Finset ℚ) (hT : T.Nonempty) (hZ : Z.Nonempty) (hpos : ∀ x ∈ Z, 0 < x)
    (coeff : Fin k → ℚ) (ds : Addr N (N^2) → Fin k → ℚ)
    (he : ∀ a, X.x a = ∑ i, coeff i * ds a i)
    (q : ℝ) (hq : 0 ≤ q)
    (hx : ∀ a i, q*T.card ≤ ((T.filter fun z => z+ds a i ∈ T).card : ℝ))
    (hy : ∀ a, q*T.card ≤ ((T.filter fun z => z+X.y a ∈ T).card : ℝ))
    (hr : ∀ a : Addr N (N^2), q*Z.card ≤ ((Z.filter fun z => z*X.slope a.1 ∈ Z).card : ℝ)) :
    ∃ W : Finset SlopeGroup, W.Nonempty ∧ W.card = T.card^(k+1)*Z.card ∧
      ∀ a, q^(k+2)*W.card ≤ ((W.filter fun z => z+slopeGroupLabel X a ∈ W).card : ℝ) := by
  obtain ⟨U,hU,hret⟩ := linearNoise T coeff
  let V := Z.image unitOf
  have hVC : V.card = Z.card := unitBoard_card hpos
  have hUr (a : Addr N (N^2)) : q^k*U.card ≤ ((U.filter fun z => z+X.x a ∈ U).card : ℝ) := by
    have hc : (∏ i : Fin k, q * (T.card : ℝ)) ≤
        ∏ i : Fin k, ((T.filter fun z => z+ds a i ∈ T).card : ℝ) :=
      Finset.prod_le_prod₀ (fun _ _ => mul_nonneg hq (Nat.cast_nonneg _)) (fun i _ => hx a i)
    rw [Finset.prod_const, Finset.card_fin, mul_pow, ← Nat.cast_pow, ← hU] at hc
    rw [he]
    exact hc.trans (by exact_mod_cast hret (ds a))
  have hVr (a : Addr N (N^2)) :
      q*V.card ≤ ((V.filter fun z => z+unitOf (X.slope a.1) ∈ V).card : ℝ) := by
    rw [hVC]
    exact (hr a).trans (by exact_mod_cast unitBoard_return hpos (X.slope_pos a.1).ne')
  let W := U ×ˢ (T ×ˢ V)
  have hc : W.card = T.card^(k+1)*Z.card := by
    simp [W,hU,hVC,pow_succ,Nat.mul_assoc]
  have hw : W.Nonempty := by
    apply Finset.card_pos.mp
    rw [hc]
    positivity
  refine ⟨W,hw,hc,?_⟩
  intro a
  rw [slope_label_unit]
  have hv := product_return_lower T V (X.y a) (unitOf (X.slope a.1)) q q hq (hy a) (hVr a)
  have ho := product_return_lower U (T ×ˢ V) (X.x a) (X.y a, unitOf (X.slope a.1))
    (q^k) (q*q) (mul_nonneg hq hq) (hUr a) hv
  simpa [W,pow_succ,mul_assoc] using ho

theorem shiftBoard_of_scalar {N b : ℕ} (X : ShiftsLayout N b)
    (T Z : Finset ℚ) (hT : T.Nonempty) (hZ : Z.Nonempty) (hpos : ∀ x ∈ Z, 0 < x)
    (q : ℝ) (hq : 0 ≤ q)
    (hl : ShiftAddr N b → Fin 2 → ℚ) (hr : ShiftAddr N b → Fin 2 → ℚ)
    (hel : ∀ a, X.x a / X.gauge (X.leftGauge a) = ∏ i, hl a i)
    (her : ∀ a, X.y a / X.gauge (X.rightGauge a) = ∏ i, hr a i)
    (hnl : ∀ a i, hl a i ≠ 0) (hnr : ∀ a i, hr a i ≠ 0)
    (hretL : ∀ a i, q*Z.card ≤ ((Z.filter fun z => z*hl a i ∈ Z).card : ℝ))
    (hretR : ∀ a i, q*Z.card ≤ ((Z.filter fun z => z*hr a i ∈ Z).card : ℝ))
    (hs : ∀ a : ShiftAddr N b, q*T.card ≤ ((T.filter fun z => z+X.shift a.1 ∈ T).card : ℝ)) :
    ∃ W : Finset ShiftGroup, W.Nonempty ∧ W.card = T.card*Z.card^4 ∧
      ∀ a, q^5*W.card ≤ ((W.filter fun z => z+shiftGroupLabel X a ∈ W).card : ℝ) := by
  obtain ⟨U,hU,hUp,hret⟩ := multiplicativeNoise (k := 2) Z hpos
  let V := U.image unitOf
  have hVC : V.card = Z.card^2 := (unitBoard_card hUp).trans hU
  have hv (ds : Fin 2 → ℚ) (hds : ∀ i, ds i ≠ 0)
      (hp : ∀ i, q*Z.card ≤ ((Z.filter fun z => z*ds i ∈ Z).card : ℝ)) :
      q^2 * V.card ≤ ((V.filter fun v => v+unitOf (∏ i, ds i) ∈ V).card : ℝ) := by
    have hc : (∏ i : Fin 2, q * (Z.card : ℝ)) ≤
        ∏ i : Fin 2, ((Z.filter fun z => z*ds i ∈ Z).card : ℝ) :=
      Finset.prod_le_prod₀ (fun _ _ => mul_nonneg hq (Nat.cast_nonneg _)) (fun i _ => hp i)
    rw [Finset.prod_const, Finset.card_fin, mul_pow, ← Nat.cast_pow, ← hVC] at hc
    exact hc.trans ((by exact_mod_cast hret ds hds :
       (∏ i, ((Z.filter fun z => z*ds i ∈ Z).card : ℝ)) ≤
         ((U.filter fun z => z*(∏ i, ds i) ∈ U).card : ℝ)).trans
       (by exact_mod_cast unitBoard_return hUp (Finset.prod_ne_zero_iff.mpr fun i _ => hds i)))
  let W := T ×ˢ (V ×ˢ V)
  have hc : W.card = T.card*Z.card^4 := by
    simp [W,hVC,pow_succ,Nat.mul_assoc]
  have hw : W.Nonempty := by
    apply Finset.card_pos.mp
    rw [hc]
    exact Nat.mul_pos (Finset.card_pos.mpr hT) (Nat.pow_pos (Finset.card_pos.mpr hZ))
  refine ⟨W,hw,hc,?_⟩
  intro a
  rw [shift_label_unit, hel, her]
  have hp := product_return_lower V V (unitOf (∏ i, hl a i))
    (unitOf (∏ i, hr a i)) (q^2) (q^2) (pow_nonneg hq _) (hv _ (hnl a) (hretL a))
    (hv _ (hnr a) (hretR a))
  have ho := product_return_lower T (V ×ˢ V) (X.shift a.1)
    (unitOf (∏ i, hl a i),unitOf (∏ i, hr a i)) q (q^2*q^2)
      (mul_nonneg (pow_nonneg hq _) (pow_nonneg hq _)) (hs a) hp
  have hq5 : q*(q^2*q^2)=q^5 := by ring
  rw [hq5] at ho
  exact ho

#print axioms unitBoard_return
#print axioms slopeBoard_of_scalar
#print axioms shiftBoard_of_scalar

end AffineCollision
