import SumProduct.AffineCollision.Slopes.NativeParameters
import SumProduct.AffineCollision.Slopes.NativeMoment
import SumProduct.Arithmetic.NativeBranchBudget
import SumProduct.AffineCollision.FiniteProbe

/-! Fully typed real input to the native arithmetic Slopes driver. Tags
are from a genuine bounded finite cyclic probe. The public support,
probability, and all three popularity palettes refer to the same actual
rational slope names and planar secants. No estimate for Slopes is assumed. -/
namespace AffineCollision.NativeSlopes
open Finset
open scoped BigOperators Classical ComplexConjugate
open Erdos52 Erdos52.Refine Erdos52.Sample Erdos52.Sample.Table Erdos52.Congruence
open AffineCollision.FiniteProbe

noncomputable section

structure ActualSpectrumData (n J L M : ℕ) [NeZero M] where
  E : Finset ℚ
  Z : Finset ℚ
  T : Finset ℚ
  U : Finset ℚ
  Δ : ℚ → Plane
  tag : ℚ → ZMod M
  weight : ZMod M → ℝ
  Z_nonempty : Z.Nonempty
  Z_positive : Positive Z
  Z_size : Z.card ≤ n^J
  T_nonempty : T.Nonempty
  U_nonempty : U.Nonempty
  T_size : T.card ≤ n^J
  U_size : U.card ≤ n^J
  size_lower : (n:ℝ)^(3/4:ℝ) ≤ E.card
  size_upper : E.card ≤ n
  popular : ∀ r ∈ E, mulOverlap Z n tableTheta r
  fits : ∀ r ∈ E, Fit Δ r
  adds : ∀ r ∈ E, addOverlap T n tableEta (Δ r).1 ∧ addOverlap U n tableEta (Δ r).2
  nonnegative : ∀ w, 0 ≤ weight w
  probability : ∑ w, weight w = 1
  density : ∀ w, weight w ≤ (n:ℝ)^J * (M:ℝ)⁻¹
  bias : ∀ r ∈ E, (n:ℝ)^(-3/300000:ℝ) ≤ ∑ w, weight w * (phase (tag r) w).re
  tag_exact : ∀ xs ys : List ℚ, xs.length ≤ L → ys.length ≤ L →
    (∀ x ∈ xs, x ∈ E) → (∀ y ∈ ys, y ∈ E) →
    (((xs.map tag).sum = (ys.map tag).sum) ↔ ((xs.map Δ).sum = (ys.map Δ).sum))

theorem ActualSpectrumData.lower_moment {n J L M k : ℕ} [NeZero M]
    (S : ActualSpectrumData n J L M) (hn : 1 < (n:ℝ)) (hL : 2^k ≤ L) :
    LowerPlanarMoment S.Δ S.E n k J tableEta := by
  apply lowerPlanarMoment_of_finiteSpectrum (fun w a => phase a w)
    (fun _ => (M:ℝ)⁻¹) S.weight S.tag S.Δ S.E n k J tableEta
    S.nonnegative S.probability S.density
    (fun w a b => by rw [sub_eq_add_neg, phase_add, phase_conj])
  · apply planarZero_test_of_short_lists S.tag
      (fun d => ∑ w : ZMod M, (((M:ℝ)⁻¹:ℝ):ℂ) * phase d w) S.E S.Δ k
    intro xs ys hxs hys hx hy
    simp only [Complex.ofReal_inv, Complex.ofReal_natCast, ← Finset.mul_sum]
    rw [phase_orthogonal]
    simp only [sub_eq_zero, S.tag_exact xs ys (hxs.trans hL) (hys.trans hL) hx hy]
  · intro r hr
    exact (Real.rpow_le_rpow_of_exponent_le hn.le (by norm_num [tableEta])).trans (S.bias r hr)

/-- Uniformly prepare the actual table and its same-law lower moment before
the frequency-dependent peak choices. The fixed support and all tuple tests
are retained; no additional spectral law or independent palette is used. -/
theorem ActualSpectrumData.prepare_table {n J L M k D : ℕ} [NeZero M]
    (S : ActualSpectrumData n J L M) (P : CalibratedNativeTable J k D)
    (hn₀ : P.N₀ ≤ n) (hL : 2^k ≤ L) :
    ∃ (F : Finset ℚ) (H : Table), F ⊆ S.E ∧ F.Nonempty ∧
      (n:ℝ)^(52/100:ℝ)/2 ≤ (F.card:ℝ) ∧ (F.card:ℝ) ≤ (n:ℝ)^(52/100:ℝ) ∧
      H.Budget P.d n P.B tableA P.β ∧ H.Valid S.Δ F P.d (2^(k+1)) P.C P.c ∧
      H.Limited S.Δ F P.d P.K ∧ H.Cheap S.Δ F P.d ((n:ℝ)^(2/1000:ℝ)) ((n:ℝ)^P.ν) ∧
      (∀ j < P.d, ((P.K^(H.block j).card : ℕ) : ℝ) ≤ (n:ℝ)^(2/1000:ℝ)) ∧
      LowerPlanarMoment S.Δ F n k J tableEta := by
  obtain ⟨hn,_,_,_,_⟩ := P.ready n hn₀
  have hadd (e : ℚ) (he : e ∈ S.E) :
      (S.Δ e).1 ≠ 0 ∧ (S.Δ e).2 ≠ 0 ∧
        addOverlap S.T n tableEta (S.Δ e).1 ∧ addOverlap S.U n tableEta (S.Δ e).2 := by
    have hfit := S.fits e he
    exact ⟨witness_ne true (S.popular e he).1 hfit,hfit.1,(S.adds e he).1,(S.adds e he).2⟩
  obtain ⟨F,H,hFE,_,hFlo,hFhi,hbud,hvalid,hlim,hcheap⟩ := P.sample n hn₀ S.Z S.T S.U S.E
    S.Z_nonempty S.Z_positive S.Z_size S.T_nonempty S.U_nonempty S.T_size S.U_size
    S.size_lower S.size_upper S.popular S.Δ hadd
  have hF : F.Nonempty := card_pos.mp (Nat.cast_pos.mp
    ((by positivity : 0 < (n:ℝ)^(52/100:ℝ)/2).trans_le hFlo))
  exact ⟨F,H,hFE,hF,hFlo,hFhi,hbud,hvalid,hlim,hcheap,
    fun j hj => AffineCollision.QiuV11.NativeTree.branch_arity_from_size hn P.hd hj P.hKcost hbud,
    fun V hV => S.lower_moment hn hL V (hV.trans hFE)⟩

private theorem listTag_sum_fin {G : Type*} [AddCommMonoid G] (f : ℚ → G)
    (d : ℕ) (x : Fin d → ℚ) : ((List.ofFn x).map f).sum = ∑ i, f (x i) := by
  induction d with
  | zero => simp
  | succ d ih =>
    rw [List.ofFn_succ, List.map_cons, List.sum_cons, Fin.sum_univ_succ, ih]

/-- Endgame transport to physical ordered tuple positions. The assumptions
restrict every individual label to the actual retained names before using
the bounded exact tag test. -/
theorem ActualSpectrumData.tag_exact_fin {n J L M D : ℕ} [NeZero M]
    (S : ActualSpectrumData n J L M) (hD : D ≤ L)
    (x y : Fin D → ℚ) (hx : ∀ i, x i ∈ S.E) (hy : ∀ i, y i ∈ S.E) :
    (∑ i, S.tag (x i)) = (∑ i, S.tag (y i)) ↔
      (∑ i, S.Δ (x i)) = (∑ i, S.Δ (y i)) := by
  have hx' (a : ℚ) (ha : a ∈ List.ofFn x) : a ∈ S.E := by
    obtain ⟨i,rfl⟩ := List.mem_ofFn.mp ha
    exact hx i
  have hy' (a : ℚ) (ha : a ∈ List.ofFn y) : a ∈ S.E := by
    obtain ⟨i,rfl⟩ := List.mem_ofFn.mp ha
    exact hy i
  simpa only [listTag_sum_fin] using S.tag_exact (List.ofFn x) (List.ofFn y)
    (by simpa using hD) (by simpa using hD) hx' hy'

end

#print axioms ActualSpectrumData.tag_exact_fin
#print axioms ActualSpectrumData.lower_moment
#print axioms ActualSpectrumData.prepare_table
end AffineCollision.NativeSlopes

