import V9

open scoped BigOperators Classical
open Finset
open Erdos52 Erdos52.Sample

namespace AffineCollision.QiuV11.NativeTree

/-- Uniform branching cost once the block count is fixed. This is a
count of all possible exact valuation profiles, before any frequency. -/
theorem branch_arity_from_size {H : Sample.Table} {d n j K : ℕ} {a B β ell : ℝ}
    (hn : 1 < (n:ℝ)) (hd : 1 ≤ d) (hj : j < d)
    (hcost : (K:ℝ)*B ≤ ell*(d:ℝ)) (hb : H.Budget d n B a β) :
    ((K ^ (H.block j).card : ℕ) : ℝ) ≤ (n:ℝ)^ell := by
  have hd0 : 0 < (d:ℝ) := Nat.cast_pos.mpr hd
  have hlen : ((H.block j).card:ℝ) ≤ (B/(d:ℝ))*Real.logb 2 n := by
    rw [div_mul_eq_mul_div, le_div_iff₀ hd0]
    simpa only [mul_comm ((H.block j).card:ℝ) (d:ℝ)] using hb.size j hj
  have hbase : (K:ℝ) ≤ (2:ℝ)^(K:ℝ) := by
    rw [Real.rpow_natCast]
    exact_mod_cast (Nat.lt_two_pow_self (n := K)).le
  have hexp : (K:ℝ)*(B/(d:ℝ)) ≤ ell := by
    rw [← mul_div_assoc]
    exact (div_le_iff₀ hd0).mpr hcost
  rw [Nat.cast_pow]
  exact (Sample.price hn (by positivity : 0 ≤ (K:ℝ)) (by positivity) hbase hlen).trans
    (Real.rpow_le_rpow_of_exponent_le hn.le hexp)

#print axioms branch_arity_from_size

end AffineCollision.QiuV11.NativeTree
