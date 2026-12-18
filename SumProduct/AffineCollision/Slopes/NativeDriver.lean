import SumProduct.AffineCollision.Slopes.NativeSpectrum
import SumProduct.AffineCollision.Slopes.NativeTableContradiction

/-! No actual fixed-size common-spectrum input survives the native
arithmetic and spectral contradiction, with all thresholds fixed before
the finite input. This theorem's only arithmetic premises are the two
standalone Qiu geometric auxiliaries. -/
namespace AffineCollision.NativeSlopes
open Finset
open scoped BigOperators Classical
open Erdos52 Erdos52.Refine Erdos52.Congruence

set_option linter.style.haveILetI false in
theorem no_actual_spectrum_eventually
    (gp : Erdos52.CommonPrimeSupportGeneralPosition)
    (lc : LaurentCancellation) (J : ℕ) (hJ : 1 ≤ J) :
    ∃ L N₀ : ℕ, ∀ n ≥ N₀, ∀ M : ℕ, ∀ hM : NeZero M,
      letI := hM
      IsEmpty (ActualSpectrumData n J L M) := by
  let k := 100*(J+1)
  let D := 10*(J+1)+1
  let L := max (2^k) D
  have hk : 100*(J+1) ≤ 2^k := (Nat.lt_two_pow_self (n := k)).le
  have hD : 1 ≤ D := by unfold D; omega
  have hD' : 10*((J:ℝ)+1) < D := by
    unfold D
    push_cast
    linarith
  obtain ⟨P⟩ := calibrated_native_table gp lc J k D hJ hD
  obtain ⟨N₁,hN₁⟩ := Erdos52.Parameters.eventually_large (show (0:ℝ)≤2 by norm_num)
    (show (0:ℝ)<7/1000 by norm_num)
  obtain ⟨N₂,hN₂⟩ := Erdos52.Parameters.eventually_large (show (0:ℝ)≤4 by norm_num)
    (show (0:ℝ)<99/100000 by norm_num)
  obtain ⟨N₃,hN₃⟩ := Erdos52.Parameters.eventually_large (show (0:ℝ)≤2 by norm_num)
    (show (0:ℝ)<1/300000 by norm_num)
  refine ⟨L,P.N₀+N₁+N₂+N₃,?_⟩
  intro n hn M hM
  letI : NeZero M := hM
  constructor
  intro S
  have hnP : P.N₀ ≤ n := by omega
  obtain ⟨F,H,hFE,_,hFlo,hFhi,hbud,hvalid,hlim,hcheap,hbranch,hmoment⟩ :=
    S.prepare_table P hnP (le_max_left _ _)
  apply table_contradicts_finite_spectrum P hnP hD' S.Z_nonempty S.Z_positive S.Z_size
    (fun e he => S.popular e (hFE he)) (fun e he => S.fits e (hFE he)) hFlo hFhi
    hbud hvalid hlim hcheap hbranch (hN₁ n (by omega)) (hN₂ n (by omega)) (hN₃ n (by omega))
    hmoment hk S.tag S.weight S.nonnegative S.probability
    (fun w => by simpa only [Real.rpow_natCast] using S.density w)
    (fun e he => S.bias e (hFE he))
  intro xs ys hxs hys hx hy
  exact S.tag_exact xs ys (hxs.trans (le_max_right _ _)) (hys.trans (le_max_right _ _))
    (fun e he => hFE (hx e he)) (fun e he => hFE (hy e he))

#print axioms no_actual_spectrum_eventually
end AffineCollision.NativeSlopes

