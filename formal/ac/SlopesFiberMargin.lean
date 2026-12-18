import Mathlib.Analysis.SpecialFunctions.Pow.Asymptotics
import Mathlib.Analysis.SpecialFunctions.Log.Base
import Mathlib.Tactic.Ring
import Mathlib.Tactic.Linarith
import Dot3FixedMoment

/-! Numerical comparison of matching Laurent-congruence upper and Fourier
lower bounds on one actual residue fiber. The two counting estimates are not
assumed for a full layout or for an unspecified output of an extraction. -/

namespace Dot3AC.SlopesFiberMargin

/-- Cancel the half-moment factor. The parameter `W` is the recorded union
cost; it is not silently discarded. -/
theorem cancel_even_moment {N M W q a c loss κ : ℝ} (hN : 1 < N)
    (hM : 0 < M) (hq : 0 < q)
    (hcount : N^a * M^(2*q) ≤ W * M^q * N^c)
    (hW : W ≤ N^loss) (hgap : loss+c ≤ a+κ*q) :
    M ≤ N^κ := by
  have hn : 0 < N := zero_lt_one.trans hN
  have hm : 0 < M^q := Real.rpow_pos_of_pos hM _
  have bound : M^q * (N^a * M^q) ≤ M^q * N^(loss+c) := by
    calc
      M^q * (N^a * M^q) = N^a * M^(2*q) := by
        rw [show 2*q = q+q by ring, Real.rpow_add hM]
        ring
      _ ≤ W * M^q * N^c := hcount
      _ = M^q * (W * N^c) := by ring
      _ ≤ M^q * (N^loss * N^c) :=
        mul_le_mul_of_nonneg_left (mul_le_mul_of_nonneg_right hW (Real.rpow_nonneg hn.le _)) hm.le
      _ = M^q * N^(loss+c) := by rw [Real.rpow_add hn]
  have upper := (mul_le_mul_left hm).mp bound
  by_contra! H
  have lower : N^(κ*q) < M^q := by
    rw [Real.rpow_mul hn.le]
    exact Real.rpow_lt_rpow (Real.rpow_nonneg hn.le _) H hq
  have pop : N^(a+κ*q) < N^a * M^q := by
    rw [Real.rpow_add hn]
    exact mul_lt_mul_of_pos_left lower (Real.rpow_pos_of_pos hn _)
  have ex := Real.rpow_le_rpow_of_exponent_le hN.le hgap
  exact (not_lt_of_ge (upper.trans ex)) pop

/-- A residue fiber at even degree `t = 2q`: density loss `J`, per-secant
bias exponent `3/300000`, congruence exponent `2θ` per slot, and at most
`N` possible successful table rows (after its fixed logarithmic size bound).
All inequality signs agree with the original strict threshold comparison. -/
theorem original_fiber_cap {N M W : ℝ} {J q : ℕ} (hN : 1 < N)
    (hM : 0 < M) (hq : 0 < q) (ht : 100*(J+1) < 2*q)
    (hW : W ≤ N)
    (hcount : N^(-(J:ℝ) - (3/300000 : ℝ)*(2*(q:ℝ))) * M^(2*q) ≤
      W * M^q * N^((2*(2*(q:ℝ))/100000)+(1:ℝ))) :
    M ≤ N^(1/10 : ℝ) := by
  have hnum := Dot3FixedMoment.congruence_margin J (2*q) ht
  have hreal : (100000:ℝ)*((J:ℝ)+2) < 4997*(2*(q:ℝ)) := by
    exact_mod_cast hnum
  have gap : (1:ℝ) + (2*(2*(q:ℝ))/100000 + 1) ≤
    -(J:ℝ) - (3/300000 : ℝ)*(2*(q:ℝ)) + (1/10 : ℝ)*(q:ℝ) := by
    linarith
  apply cancel_even_moment hN hM (by exact_mod_cast hq : (0:ℝ) < q)
    (a := -(J:ℝ) - (3/300000 : ℝ)*(2*(q:ℝ)))
    (c := 2*(2*(q:ℝ))/100000 + 1) (W := W) (loss := 1) (κ := 1/10)
  · have pow_even : M ^ ((2:ℝ)*(q:ℝ)) = M ^ (2*q) := by
      simpa [Nat.cast_mul] using Real.rpow_natCast M (2*q)
    rw [pow_even, Real.rpow_natCast]
    exact hcount
  · simpa only [Real.rpow_one] using hW
  · exact gap

open Filter in
/-- Uniformly in the size once the table constant has been fixed, its real
binary logarithmic number of choices costs at most one power of the size. -/
theorem eventual_row_cost (B : ℝ) :
    ∀ᶠ n : ℕ in atTop, B * Real.logb 2 (n:ℝ) ≤ n := by
  have H := ((isLittleO_log_rpow_atTop (r := 1) zero_lt_one).const_mul_left
    (B / Real.log 2)).eventuallyLE
  have Hr : ∀ᶠ x : ℝ in atTop, B * Real.logb 2 x ≤ x := by
    filter_upwards [H, eventually_ge_atTop (0:ℝ)] with x hx hnonneg
    simp only [Real.rpow_one, Real.norm_eq_abs, abs_of_nonneg hnonneg] at hx
    calc
      B * Real.logb 2 x = (B / Real.log 2) * Real.log x := by
        unfold Real.logb
        ring
      _ ≤ |(B / Real.log 2) * Real.log x| := le_abs_self _
      _ ≤ x := hx
  exact (tendsto_natCast_atTop_atTop :
    Tendsto (fun n : ℕ => (n:ℝ)) atTop atTop).eventually Hr

#print axioms cancel_even_moment
#print axioms original_fiber_cap
#print axioms eventual_row_cost

end Dot3AC.SlopesFiberMargin
