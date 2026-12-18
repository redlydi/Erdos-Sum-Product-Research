import SumProduct.Reduction.FixedMomentReal

/-! The integer floor and ceiling in the number of admissible gauges.
    This is only the numerical budget of the existing layout construction.
    It does not assert such a layout exists. -/
namespace AffineCollision.GaugeBudget
open Filter

def gaugeExponent (a b : ℕ) : ℕ := (8*b+a-1)/a

theorem gaugeExponent_lower (a b : ℕ) (ha : 0 < a) :
    8*b ≤ gaugeExponent a b*a := by
  let k := gaugeExponent a b
  have he : k = (8*b+a-1)/a := rfl
  have hi : 8*b+a-1 < (k+1)*a := by
    apply (Nat.div_lt_iff_lt_mul ha).mp
    rw [← he]
    omega
  have hm : (k+1)*a = k*a+a := by simp [Nat.add_mul]
  change 8*b ≤ k*a
  omega

/-- If cB>1 then floor(n^c)^B eventually covers n, despite the floor. -/
theorem eventually_floor_budget (B : ℕ) {c : ℝ}
    (hc : 0 < c) (hlarge : 1 < c*(B:ℝ)) :
    ∀ᶠ n : ℝ in atTop, n ≤ ((⌊n ^ c⌋₊ : ℕ) : ℝ)^B := by
  have hd : 0 < c*(B:ℝ)-1 := sub_pos.mpr hlarge
  filter_upwards [eventually_gt_atTop (0 : ℝ),
    (tendsto_rpow_atTop hc).eventually (eventually_ge_atTop (2:ℝ)),
    (tendsto_rpow_atTop hd).eventually (eventually_ge_atTop ((2:ℝ)^B))]
    with n hn hfloor he
  have hm : n*(2:ℝ)^B ≤ (n^c)^B := by
    calc
      n*(2:ℝ)^B ≤ n*n^(c*(B:ℝ)-1) :=
        mul_le_mul_of_nonneg_left he hn.le
      _ = n^(1+(c*(B:ℝ)-1)) := by
        conv_lhs => lhs; rw [← Real.rpow_one n]
        rw [Real.rpow_add hn]
      _ = (n^c)^B := by
        rw [show (1+(c*(B:ℝ)-1)) = c*(B:ℝ) by ring,
            Real.rpow_mul hn.le, Real.rpow_natCast]
  calc
    n ≤ (n^c)^B/(2:ℝ)^B := (le_div_iff₀ (by positivity)).mpr hm
    _ = (n^c/2)^B := (div_pow _ _ _).symm
    _ ≤ ((⌊n^c⌋₊ : ℕ):ℝ)^B := by
      exact pow_le_pow_left₀ (by positivity) (AffineCollision.FixedMomentReal.floor_ge_half hfloor) B

theorem calibrated_gauge_budget (a b : ℕ) (ha : 0 < a) (hab : a < b) :
    let δ : ℝ := (a:ℝ)/b
    let B : ℕ := gaugeExponent a b
    ∀ᶠ n : ℝ in atTop, n ≤ ((⌊n ^ (3*δ/16)⌋₊ : ℕ):ℝ)^B := by
  dsimp only
  have haR : (0:ℝ) < a := by exact_mod_cast ha
  have hb : (0:ℝ) < b := by exact_mod_cast ha.trans hab
  have hNat := gaugeExponent_lower a b ha
  have hR : (8:ℝ)*b ≤ ((gaugeExponent a b):ℝ)*a := by exact_mod_cast hNat
  have hD : (8:ℝ) ≤ ((gaugeExponent a b:ℝ)*a)/b := (le_div_iff₀ hb).mpr hR
  apply eventually_floor_budget _ (by positivity)
  have he : 3*((a:ℝ)/b)/16*(gaugeExponent a b:ℝ) =
      (((gaugeExponent a b:ℝ)*a)/b)*3/16 := by ring
  rw [he]
  linarith

#print axioms gaugeExponent_lower
#print axioms eventually_floor_budget
#print axioms calibrated_gauge_budget
end AffineCollision.GaugeBudget
