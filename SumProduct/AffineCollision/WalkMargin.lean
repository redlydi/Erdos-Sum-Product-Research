import Mathlib.Analysis.SpecialFunctions.Pow.Asymptotics
import Mathlib.Tactic

namespace AffineCollision
open Filter

/-- The bin exponent cancels in the genuine weighted rational path bound.
The cardinality cutoff is uniform in the retained bin and its weights. -/
theorem eventual_walk_upper (k : ℕ) {δ lam : ℝ} (hrel : δ = 16*lam)
    (hdecay : 1 < 7*(k:ℝ)*lam) :
    ∀ᶠ n : ℝ in atTop, ∀ N μ cap Pcap w : ℝ,
      0 ≤ N → N ≤ n^(3*lam) → 0 ≤ cap → 0 ≤ Pcap → 0 ≤ w →
      cap ≤ 4*N^3 → Pcap ≤ 8*N^3*n^(-δ-μ+3*lam) →
      w ≤ n^(μ-δ+4*lam) →
      n*(cap*Pcap*w)^k < 1/2 := by
  let e : ℝ := 7*(k:ℝ)*lam-1
  have he : 0 < e := by dsimp [e]; linarith
  have ht := (tendsto_rpow_neg_atTop he).const_mul ((32:ℝ)^k)
  have hlim : Tendsto (fun n : ℝ => (32:ℝ)^k*n^(-e)) atTop (nhds 0) := by
    simpa using ht
  filter_upwards [eventually_gt_atTop (0:ℝ),
    hlim.eventually_lt_const (show (0:ℝ)<1/2 by norm_num)] with n hn hhalf
  intro N μ cap Pcap w hN0 hN hc hP hw hcap hPcap hweight
  have hstep : cap*Pcap*w ≤ 32*n^(-7*lam) := calc
    _ ≤ (4*N^3)*(8*N^3*n^(-δ-μ+3*lam))*n^(μ-δ+4*lam) := by gcongr
    _ = 32*N^6*(n^(-δ-μ+3*lam)*n^(μ-δ+4*lam)) := by ring
    _ ≤ 32*(n^(3*lam))^6*(n^(-δ-μ+3*lam)*n^(μ-δ+4*lam)) := by gcongr
    _ = _ := by
      rw [← Real.rpow_mul_natCast hn.le, ← Real.rpow_add hn, mul_assoc, ← Real.rpow_add hn]
      congr 1
      rw [hrel]
      push_cast
      ring
  calc
    _ ≤ n*(32*n^(-7*lam))^k :=
      mul_le_mul_of_nonneg_left (pow_le_pow_left₀ (by positivity) hstep _) hn.le
    _ = 32^k*n^(-e) := by
      rw [mul_pow, ← Real.rpow_mul_natCast hn.le]
      calc
        _ = 32^k*(n*n^((-7*lam)*(k:ℝ))) := by ring
        _ = _ := by
          congr 1
          conv_lhs => lhs; rw [← Real.rpow_one n]
          rw [← Real.rpow_add hn]
          congr 1
          dsimp [e]
          ring
    _ < _ := hhalf

#print axioms eventual_walk_upper
end AffineCollision
