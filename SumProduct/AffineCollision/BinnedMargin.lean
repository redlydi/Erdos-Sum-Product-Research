import SumProduct.AffineCollision.WalkMargin
import Mathlib.Analysis.SpecialFunctions.Pow.Asymptotics
import Mathlib.Tactic

/-! Exact eventual margin required by the finite retained-bin dichotomy.
This theorem accepts the actual counts and their elementary power bounds,
including rounding-friendly upper threshold 2*n^(14*lam). -/
namespace AffineCollision.BinnedMargin
open Filter
open scoped BigOperators

theorem eventual_margin (k : ℕ) {lam c : ℝ} (hlam : 0 < lam) (hc : 0 < c)
    (hk : 1 < 7*(k:ℝ)*lam) :
    ∀ᶠ n : ℝ in atTop, ∀ N b d T E Gp Gs D U w V μ : ℝ,
      0 ≤ N → N ≤ n^(3*lam) →
      0 ≤ b → b ≤ n^(1-μ) →
      n^(1-lam) ≤ d → n^(14*lam) ≤ T → T ≤ 2*n^(14*lam) →
      c*n^(2:ℝ) ≤ E →
      0 ≤ Gp → Gp ≤ n^(2-15*lam) → 0 ≤ Gs → Gs ≤ n^(2-15*lam) →
      0 ≤ D → D ≤ n → 0 ≤ U → U ≤ n^(μ+lam) →
      0 ≤ w → w ≤ D*U/(d*T) → 0 ≤ V → V ≤ n →
      V*(4*N^3*(8*b*N^3/(d*T))*w)^k <
      1 - ∑ j ∈ Finset.range (2*k),
        (if j%2=0 then Gp*T/E + N*(D/(d*T)) else Gs*T/E + (1/T + N*(D/(d*T)))) := by
  let err (n : ℝ) := (2/c)*n^(-lam) + n^(-14*lam) + 2*n^(-10*lam)
  have he1 : 0 < 14*lam := by positivity
  have he2 : 0 < 10*lam := by positivity
  have heq1 : -14*lam = -(14*lam) := by ring
  have heq2 : -10*lam = -(10*lam) := by ring
  have hErr : Tendsto err atTop (nhds 0) := by
    have H := (((tendsto_rpow_neg_atTop hlam).const_mul (2/c)).add
      (tendsto_rpow_neg_atTop he1)).add ((tendsto_rpow_neg_atTop he2).const_mul 2)
    simpa [err,heq1,heq2] using H
  have hCost : Tendsto (fun n => ((2*k:ℕ):ℝ)*err n) atTop (nhds 0) := by
    simpa only [mul_zero] using hErr.const_mul (((2*k:ℕ):ℝ))
  filter_upwards [eventually_gt_atTop (0:ℝ),
    hCost.eventually_lt_const (show (0:ℝ)<1/2 by norm_num),
    eventual_walk_upper k (δ:=16*lam) (lam:=lam) rfl hk] with n hn hcost hUpper
  intro N b d T E Gp Gs D U w V μ hnN hN hnb hb hd hT hT2 hE hGp0 hGp hGs0 hGs
    hD0 hD hU0 hU hw0 hw hV0 hV
  have hdp : 0 < d := (Real.rpow_pos_of_pos hn _).trans_le hd
  have hTp : 0 < T := (Real.rpow_pos_of_pos hn _).trans_le hT
  have hEp : 0 < E := (mul_pos hc (Real.rpow_pos_of_pos hn _)).trans_le hE
  have hdT : n^(1+13*lam) ≤ d*T := by
    rw [show 1+13*lam = (1-lam)+(14*lam) by ring,Real.rpow_add hn]
    exact mul_le_mul hd hT (by positivity) hdp.le
  have hdTp : 0 < d*T := mul_pos hdp hTp
  have hW : w ≤ n^(μ-16*lam+4*lam) := calc
    _ ≤ D*U/(d*T) := hw
    _ ≤ (n*n^(μ+lam))/(d*T) := div_le_div_of_nonneg_right
      (mul_le_mul hD hU hU0 hn.le) hdTp.le
    _ ≤ (n*n^(μ+lam))/n^(1+13*lam) :=
      div_le_div_of_nonneg_left (by positivity) (by positivity) hdT
    _ = _ := by
      conv_lhs => lhs; lhs; rw [← Real.rpow_one n]
      rw [← Real.rpow_add hn, ← Real.rpow_sub hn]
      congr 1; ring
  have hP : 8*b*N^3/(d*T) ≤ 8*N^3*n^(-(16*lam)-μ+3*lam) := calc
    _ ≤ (8*n^(1-μ)*N^3)/(d*T) := by gcongr
    _ ≤ (8*n^(1-μ)*N^3)/n^(1+13*lam) :=
      div_le_div_of_nonneg_left (by positivity) (by positivity) hdT
    _ = 8*N^3*(n^(1-μ)/n^(1+13*lam)) := by ring
    _ = _ := by rw [← Real.rpow_sub hn]; congr 2; ring
  have hUhalf := hUpper N μ (4*N^3) (8*b*N^3/(d*T)) w
    hnN hN (by positivity) (by positivity) hw0 le_rfl hP hW
  have hEsmall {g : ℝ} (hg0 : 0 ≤ g) (hg : g ≤ n^(2-15*lam)) :
      g*T/E ≤ (2/c)*n^(-lam) := calc
    _ ≤ (n^(2-15*lam)*(2*n^(14*lam)))/E := by gcongr
    _ ≤ (n^(2-15*lam)*(2*n^(14*lam)))/(c*n^(2:ℝ)) :=
      div_le_div_of_nonneg_left (by positivity) (by positivity) hE
    _ = (2/c)*((n^(2-15*lam)*n^(14*lam))/n^(2:ℝ)) := by ring
    _ = _ := by rw [← Real.rpow_add hn, ← Real.rpow_sub hn]; congr 2; ring
  have hShift : N*(D/(d*T)) ≤ n^(-10*lam) := calc
    _ ≤ n^(3*lam)*(n/n^(1+13*lam)) := by
      apply mul_le_mul hN _ (by positivity) (by positivity)
      exact (div_le_div_of_nonneg_right hD hdTp.le).trans
        (div_le_div_of_nonneg_left hn.le (by positivity) hdT)
    _ = n^(-10*lam) := by
      conv_lhs => rhs; lhs; rw [← Real.rpow_one n]
      rw [← Real.rpow_sub hn,← Real.rpow_add hn]
      congr 1; ring
  have hDiag : 1/T ≤ n^(-14*lam) := by
    rw [heq1,Real.rpow_neg hn.le,← one_div]
    exact div_le_div_of_nonneg_left zero_le_one (by positivity) hT
  have hLoss : (∑ j ∈ Finset.range (2*k),
        (if j%2=0 then Gp*T/E + N*(D/(d*T)) else Gs*T/E + (1/T + N*(D/(d*T))))) < 1/2 := by
    apply lt_of_le_of_lt (b := ((2*k:ℕ):ℝ)*err n) _ hcost
    calc
      _ ≤ ∑ j ∈ Finset.range (2*k), err n := by
        apply Finset.sum_le_sum
        intro j _
        unfold err
        by_cases he : j%2=0
        · rw [ite_eq_left he]
          have he0 := hEsmall hGp0 hGp
          have hdg : 0 ≤ n^(-14*lam) := by positivity
          have hsh : 0 ≤ n^(-10*lam) := by positivity
          linarith
        · rw [ite_eq_right he]
          have he0 := hEsmall hGs0 hGs
          have hsh : 0 ≤ n^(-10*lam) := by positivity
          linarith
      _ = _ := by rw [Finset.sum_const,nsmul_eq_mul,Finset.card_range]
  have hUp := (mul_le_mul_of_nonneg_right hV (pow_nonneg (by positivity) k)).trans_lt hUhalf
  linarith

#print axioms eventual_margin
end AffineCollision.BinnedMargin

