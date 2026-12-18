import SumProduct.Arithmetic.RelativeDigits
import SumProduct.AffineCollision.Slopes.NativeArithmetic
import SumProduct.AffineCollision.Slopes.NativeSelect

/-! Exact fixed-order preparation of all native constants for the Slopes
spectral contradiction. The palettes are produced from the one physical
spectrum by a separate theorem. Here their promised true overlaps are
consumed, the arithmetic and sampling thresholds are synchronized, and
only then is the actual compact .52 table taken. -/
namespace AffineCollision.NativeSlopes
open Finset
open scoped BigOperators Classical
open Erdos52 Erdos52.Refine Erdos52.Sample Erdos52.Sample.Table Erdos52.Congruence

noncomputable section

def tableA : ℝ := 1/100
def tableTheta : ℝ := 1/100000
def tableEta : ℝ := 1/20000

structure CalibratedNativeTable (J k D : ℕ) where
  B : ℝ
  K : ℕ
  d : ℕ
  hd : 1 ≤ d
  hKcost : (K:ℝ)*B ≤ (2/1000:ℝ)*d
  β : ℝ
  C : ℝ
  c : ℝ
  γ : ℝ
  ν : ℝ
  hγ : γ = 1/(200*(d:ℝ))
  hγpos : 0 < γ
  hν : 0 < ν
  hsparse : ν*(2*(D:ℝ)+1) ≤ γ/2
  N₀ : ℕ
  ready : ∀ n ≥ N₀, 1 < (n:ℝ) ∧ (d:ℝ) ≤ (n:ℝ)^(2/1000:ℝ) ∧
    5 ≤ (n:ℝ)^ν ∧ 2 < (n:ℝ)^(γ/2) ∧
    UniformCount n J (2^(k+1)) tableTheta (tableA/4) C c
  sample : ∀ n ≥ N₀, ∀ Z T U E : Finset ℚ,
    Z.Nonempty → Positive Z → Z.card ≤ n^J →
    T.Nonempty → U.Nonempty → T.card ≤ n^J → U.card ≤ n^J →
    (n:ℝ)^(3/4:ℝ) ≤ (E.card:ℝ) → E.card ≤ n →
    (∀ i ∈ E, mulOverlap Z n tableTheta i) →
    ∀ Δ : ℚ → Plane,
    (∀ i ∈ E, (Δ i).1 ≠ 0 ∧ (Δ i).2 ≠ 0 ∧
      addOverlap T n tableEta (Δ i).1 ∧ addOverlap U n tableEta (Δ i).2) →
    ∃ (F : Finset ℚ) (H : Table), F ⊆ E ∧
      F.card = ⌊(n:ℝ)^(52/100:ℝ)⌋₊ ∧
      (n:ℝ)^(52/100:ℝ)/2 ≤ (F.card:ℝ) ∧ (F.card:ℝ) ≤ (n:ℝ)^(52/100:ℝ) ∧
      H.Budget d n B tableA β ∧ H.Valid Δ F d (2^(k+1)) C c ∧
      H.Limited Δ F d K ∧ H.Cheap Δ F d ((n:ℝ)^(2/1000:ℝ)) ((n:ℝ)^ν)

theorem calibrated_native_table
    (gp : Erdos52.CommonPrimeSupportGeneralPosition)
    (lc : LaurentCancellation)
    (J k D : ℕ) (hJ : 1 ≤ J) (hD : 1 ≤ D) :
    Nonempty (CalibratedNativeTable J k D) := by
  obtain ⟨B,hB,K,_,hsamp⟩ :=
    AffineCollision.QiuV11.relativeLimitedBlockSampling tableA tableTheta tableEta J
      (by norm_num [tableA]) (by norm_num [tableA]) (by norm_num [tableTheta])
      (by norm_num [tableTheta,tableA]) (by norm_num [tableEta,tableA]) hJ
  obtain ⟨d,hd,hKcost,hsc⟩ := native_cheap_scales_with_cost K hB (show 0 < (2/1000:ℝ) by norm_num)
  let γ : ℝ := 1/(200*(d:ℝ))
  have hd0 : (0:ℝ) < d := Nat.cast_pos.mpr hd
  have hγ : 0 < γ := by unfold γ; positivity
  let ν : ℝ := γ/(10*(D:ℝ))
  have hD1 : (1:ℝ) ≤ D := by exact_mod_cast hD
  have hD0 : (0:ℝ) < D := by linarith
  have hν : 0 < ν := by unfold ν; positivity
  have hcost : ν*(2*(D:ℝ)+1) ≤ γ/2 := by
    unfold ν
    rw [div_mul_eq_mul_div, div_le_iff₀ (by positivity : 0 < 10*(D:ℝ))]
    nlinarith [mul_nonneg hγ.le (show 0 ≤ (D:ℝ)-1 by linarith)]
  obtain ⟨β,hβ,hcheap⟩ := hsc ν hν
  obtain ⟨C,c,hC,hc,NS,hNS⟩ := hsamp d (2^(k+1)) hd β hβ
  obtain ⟨NA,hNA⟩ := eventualUniformCount gp lc k J
    (show 0 < tableA by norm_num [tableA]) (show 0 ≤ tableTheta by norm_num [tableTheta]) hC hc
  obtain ⟨NV,hNV⟩ := Erdos52.Parameters.eventually_large (show (0:ℝ) ≤ 5 by norm_num) hν
  obtain ⟨NG,hNG⟩ := Erdos52.Parameters.eventually_large (show (0:ℝ) ≤ 3 by norm_num)
    (show 0 < γ/2 by positivity)
  obtain ⟨ND,hND⟩ := Erdos52.Parameters.eventually_large (Nat.cast_nonneg (α := ℝ) d)
    (show (0:ℝ) < 2/1000 by norm_num)
  obtain ⟨NF,hNF⟩ := Erdos52.Parameters.eventually_large (show (0:ℝ) ≤ 2 by norm_num)
    (show (0:ℝ) < 52/100 by norm_num)
  let N := NS + NA + NV + NG + ND + NF + 2
  refine ⟨⟨B,K,d,hd,hKcost,β,C,c,γ,ν,rfl,hγ,hν,hcost,N,?_,?_⟩⟩
  · intro n hn
    dsimp only [N] at hn
    exact ⟨by exact_mod_cast (show 1 < n by omega),hND n (by omega),hNV n (by omega),
      (by norm_num : (2:ℝ)<3).trans_le (hNG n (by omega)),hNA n (by omega)⟩
  · intro n hn Z T U E hz hp hZ hT hU hTs hUs hEl hEu hpop Δ hadd
    dsimp only [N] at hn
    have hn1 : 1 < (n:ℝ) := by exact_mod_cast (show 1 < n by omega)
    have hn0 : 0 < (n:ℝ) := zero_lt_one.trans hn1
    have hEn : E.Nonempty := card_pos.mp (Nat.cast_pos.mp
      ((Real.rpow_pos_of_pos hn0 _).trans_le hEl))
    obtain ⟨V,H,hVE,hV,hbud,hvalid,hlim⟩ :=
      hNS n (by omega) Z T U E hz hp hZ hT hU hTs hUs hEn hEu hpop Δ hadd
    have hV' : (n:ℝ)^(52/100:ℝ) ≤ (V.card:ℝ) := by
      calc
        _ ≤ (n:ℝ)^((3/4:ℝ)-(4*tableA+4*tableTheta)) :=
          Real.rpow_le_rpow_of_exponent_le hn1.le (by norm_num [tableA,tableTheta])
        _ = (n:ℝ)^(3/4:ℝ)/(n:ℝ)^(4*tableA+4*tableTheta) := Real.rpow_sub hn0 _ _
        _ ≤ (E.card:ℝ)/(n:ℝ)^(4*tableA+4*tableTheta) :=
          div_le_div_of_nonneg_right hEl (by positivity)
        _ ≤ _ := hV
    obtain ⟨F,hFV,hFc⟩ := exists_subset_card_eq (Nat.floor_le_of_le hV')
    have hlow : (n:ℝ)^(52/100:ℝ)/2 ≤ (F.card:ℝ) := by
      rw [hFc]
      linarith [Nat.lt_floor_add_one ((n:ℝ)^(52/100:ℝ)), hNF n (by omega)]
    have hhigh : (F.card:ℝ) ≤ (n:ℝ)^(52/100:ℝ) := by
      rw [hFc]
      exact Nat.floor_le (by positivity)
    have hlimF : H.Limited Δ F d K := by
      intro l hl
      exact (card_le_card (image_mono _ hFV)).trans (hlim l hl)
    exact ⟨F,H,hFV.trans hVE,hFc,hlow,hhigh,hbud,hvalid.restrict hFV,hlimF,
      hcheap n hn1 H Δ F tableA hbud hlimF⟩

end

#print axioms calibrated_native_table
end AffineCollision.NativeSlopes

