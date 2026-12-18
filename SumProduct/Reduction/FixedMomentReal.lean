import SumProduct.Reduction.FixedMoment
import Mathlib.Analysis.SpecialFunctions.Pow.Asymptotics
import Mathlib.Algebra.Order.Floor.Semiring
import Mathlib.Tactic

/-! Asymptotic exponent transfer with the actual floor. This is separate from
    proving the overlap/return lower bound itself. All exponents and the
    moment are fixed before the statement eventually in n. -/
namespace AffineCollision.FixedMomentReal
open Filter

theorem floor_ge_half {x : ℝ} (hx : 2 ≤ x) :
    x / 2 ≤ (⌊x⌋₊ : ℝ) := by
  have hf := Nat.lt_floor_add_one x
  linarith

theorem return_bound_strict {n N p W a L c r : ℝ} (m : ℕ)
    (hn : 0 < n) (hr : 0 < r) (hN : n ^ c / 2 ≤ N)
    (hp : n ^ (-a) ≤ p) (hW₀ : 0 < W) (hW : W ≤ n ^ L)
    (hgap : (2 : ℝ) ^ r < n ^ (c*r - (a*(2*m:ℕ) + L))) :
    N ^ (-r) < p ^ (2*m) / W := by
  have hz : 0 < n ^ c / 2 := div_pos (Real.rpow_pos_of_pos hn _) (by norm_num)
  have hpn : 0 ≤ p := (Real.rpow_nonneg hn.le _).trans hp
  have hprod :
      n ^ (c*r - (a*(2*m:ℕ) + L)) * n ^ (-(c*r)) =
        n ^ (-(a*(2*m:ℕ) + L)) := by
    rw [← Real.rpow_add hn]
    congr 1
    ring
  calc
    N ^ (-r) ≤ (n ^ c / 2) ^ (-r) :=
      Real.rpow_le_rpow_of_nonpos hz hN (neg_nonpos.mpr hr.le)
    _ = (2 : ℝ) ^ r * n ^ (-(c*r)) := by
      rw [Real.div_rpow (Real.rpow_nonneg hn.le _) (by norm_num),
          ← Real.rpow_mul hn.le, Real.rpow_neg (x := 2) (by norm_num),
          div_inv_eq_mul, mul_comm]
      congr 1
      ring
    _ < n ^ (-(a*(2*m:ℕ) + L)) := by
      rw [← hprod]
      exact mul_lt_mul_of_pos_right hgap (Real.rpow_pos_of_pos hn _)
    _ = (n ^ (-a)) ^ (2*m) / n ^ L := by
      rw [← Real.rpow_natCast (n ^ (-a)) (2*m), ← Real.rpow_mul hn.le, ← Real.rpow_sub hn]
      congr 1
      ring
    _ ≤ p ^ (2*m) / n ^ L :=
      div_le_div_of_nonneg_right (pow_le_pow_left₀ (Real.rpow_nonneg hn.le _) hp _)
        (Real.rpow_nonneg hn.le _)
    _ ≤ p ^ (2*m) / W := div_le_div_of_nonneg_left (pow_nonneg hpn _) hW₀ hW

theorem eventually_floor_return_bound (m : ℕ) {a L c r : ℝ}
    (hc : 0 < c) (hr : 0 < r) (margin : 0 < c*r - (a*(2*m:ℕ) + L)) :
    ∀ᶠ n : ℝ in atTop, ∀ {p W : ℝ}, n ^ (-a) ≤ p → 0 < W → W ≤ n ^ L →
      ((⌊n ^ c⌋₊ : ℕ) : ℝ) ^ (-r) < p ^ (2*m) / W := by
  filter_upwards [eventually_gt_atTop (0 : ℝ),
    (tendsto_rpow_atTop hc).eventually (eventually_ge_atTop (2 : ℝ)),
    (tendsto_rpow_atTop margin).eventually (eventually_gt_atTop ((2 : ℝ)^r))]
    with n hn hfloor hgap p W hp hW₀ hW
  exact return_bound_strict m hn hr (floor_ge_half hfloor) hp hW₀ hW hgap

/-- Connect the exact integer margin to the real parameters of AC => ES. -/
theorem calibrated_margin (a b J m : ℕ) (ha : 0 < a) (hab : a < b)
    (hm0 : 0 < m) (hm : 4000000*b*(AffineCollision.FixedMoment.rounds a b+1)*J ≤ m) :
    let δ : ℝ := (a : ℝ) / b
    let lam : ℝ := δ/16
    let γ : ℝ := δ^2/100000000
    let k : ℕ := AffineCollision.FixedMoment.rounds a b
    0 < (3*lam)*(2*(m:ℝ)/300000) -
          ((6*((k+1:ℕ):ℝ)*γ)*((2*m:ℕ):ℝ) + (((k+1)*J:ℕ):ℝ)) := by
  dsimp only
  let k := AffineCollision.FixedMoment.rounds a b
  have hb : (0 : ℝ) < b := by exact_mod_cast ha.trans hab
  have h := AffineCollision.FixedMoment.fixed_m_margin a b J m ha hab hm0 hm
  have hR :
      12*((k+1:ℕ):ℝ)*a*a*m + 100000000*((k+1:ℕ):ℝ)*J*b*b <
        125*((a:ℝ)*b*m) := by exact_mod_cast h
  let s : ℝ := 3 * ((a : ℝ) / b / 16) * (2 * (m:ℝ) / 300000) -
        (6 * ((k + 1:ℕ):ℝ) * ((a : ℝ) / b)^2 / 100000000 *
          ((2 * m:ℕ):ℝ) + (((k+1)*J:ℕ):ℝ))
  have hs : s * (100000000 * (b:ℝ)^2) =
      125*((a:ℝ)*b*m) -
        (12*((k+1:ℕ):ℝ)*a*a*m + 100000000*((k+1:ℕ):ℝ)*J*b*b) := by
    dsimp [s]
    push_cast
    field_simp [hb.ne']
    ring
  have hpos : 0 < s * (100000000 * (b:ℝ)^2) := by rw [hs]; exact sub_pos.mpr hR
  change 0 < 3 * ((a : ℝ) / b / 16) * (2 * (m:ℝ) / 300000) -
        (6 * ((k + 1:ℕ):ℝ) * (((a : ℝ) / b)^2 / 100000000) *
          ((2 * m:ℕ):ℝ) + (((k+1)*J:ℕ):ℝ))
  have he : 6 * ((k + 1:ℕ):ℝ) * (((a : ℝ) / b)^2 / 100000000) =
      6 * ((k + 1:ℕ):ℝ) * ((a : ℝ) / b)^2 / 100000000 := by ring
  rw [he]
  exact pos_of_mul_pos_left hpos (by positivity)

/-- Instantiate the floor transfer at the exact constants used in the
    AC-to-sum-product reduction; p and W are the actual overlap and set size. -/
theorem calibrated_eventually (a b J m : ℕ) (ha : 0 < a) (hab : a < b)
    (hm0 : 0 < m) (hm : 4000000*b*(AffineCollision.FixedMoment.rounds a b+1)*J ≤ m) :
    let δ : ℝ := (a : ℝ) / b
    let lam : ℝ := δ/16
    let γ : ℝ := δ^2/100000000
    let k : ℕ := AffineCollision.FixedMoment.rounds a b
    ∀ᶠ n : ℝ in atTop, ∀ {p W : ℝ},
      n ^ (-(6*((k+1:ℕ):ℝ)*γ)) ≤ p → 0 < W → W ≤ n ^ (((k+1)*J:ℕ):ℝ) →
      ((⌊n ^ (3*lam)⌋₊ : ℕ) : ℝ) ^ (-(2*(m:ℝ)/300000)) < p^(2*m)/W := by
  dsimp only
  have har : (0 : ℝ) < a := by exact_mod_cast ha
  have hbr : (0 : ℝ) < b := by exact_mod_cast ha.trans hab
  have hmr : (0 : ℝ) < m := by exact_mod_cast hm0
  apply eventually_floor_return_bound m (by positivity) (by positivity)
  exact calibrated_margin a b J m ha hab hm0 hm

#print axioms calibrated_eventually

#print axioms calibrated_margin

#print axioms floor_ge_half
#print axioms return_bound_strict
#print axioms eventually_floor_return_bound
end AffineCollision.FixedMomentReal
