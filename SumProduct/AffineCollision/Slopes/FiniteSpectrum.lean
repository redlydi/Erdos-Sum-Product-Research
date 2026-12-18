
import SumProduct.AffineCollision.PhysicalProbe
import SumProduct.AffineCollision.Slopes.CommonSpectrum
import Mathlib.MeasureTheory.Measure.Count

set_option linter.style.haveILetI false

/-! A bounded exact cyclic model of the actual physical law. It needs no
compatibility with the arithmetic prime table, and it preserves all
subsequent tested secant collisions within a prescribed length envelope. -/

noncomputable section
namespace AffineCollision
open scoped BigOperators ENNReal InnerProductSpace lp
open MeasureTheory SlopesSpectrumBridge SlopesOriginalLawBridge

attribute [local instance] Classical.propDecidable

local instance zmodMeasurableSpace (M : ℕ) : MeasurableSpace (ZMod M) := ⊤

local instance zmodMeasurableSingleton (M : ℕ) : MeasurableSingletonClass (ZMod M) where
  measurableSet_singleton _ := by trivial

def cyclicHaar (M : ℕ) : Measure (ZMod M) := (M : ℝ≥0∞)⁻¹ • Measure.count

def cyclicFrame (M : ℕ) [NeZero M] : PhaseFrame (ZMod M) (ZMod M) where
  haar := cyclicHaar M
  prob := ⟨by
    classical
    have hc : (M : ℝ≥0∞) ≠ 0 := by exact_mod_cast NeZero.ne M
    have he : Measure.count (Set.univ : Set (ZMod M)) = (M : ℝ≥0∞) := by
      simpa only [Finset.coe_univ,Finset.card_univ,ZMod.card] using
        (Measure.count_apply_finset (Finset.univ : Finset (ZMod M)))
    rw [cyclicHaar,Measure.smul_apply,he]
    simp only [smul_eq_mul]
    exact ENNReal.inv_mul_cancel hc (ENNReal.natCast_ne_top M)⟩
  phase := FiniteProbe.phase
  meas _ := fun _ _ => by trivial
  unit := FiniteProbe.phase_norm
  comp := by
    intro x y d w
    simp only [FiniteProbe.phase_conj, sub_eq_add_neg, FiniteProbe.phase_add]
  zero := FiniteProbe.phase_zero
  orth := by
    intro d
    rw [cyclicHaar,integral_smul_measure,integral_count]
    simpa [Algebra.smul_def] using (FiniteProbe.phase_orthogonal d)

theorem sum_map_sub {A G : Type*} [AddCommGroup G] (a b : A → G) (xs : List A) :
    (xs.map (fun x => a x-b x)).sum=(xs.map a).sum-(xs.map b).sum := by
  induction xs with
  | nil => simp
  | cons z zs ih =>
    simp only [List.map_cons,List.sum_cons,ih]
    abel

theorem signed_pairs_from_bounded_words {A X G H : Type*} [AddCommGroup G] [AddCommGroup H]
    (a : A → G) (b : A → H) (L : ℕ)
    (test : ∀ xs ys : List A, xs.length≤2*L → ys.length≤2*L →
      ((xs.map a).sum=(ys.map a).sum ↔ (xs.map b).sum=(ys.map b).sum))
    (l r : X → A) (xs ys : List X) (hx : xs.length≤L) (hy : ys.length≤L) :
    (xs.map (fun x => a (l x)-a (r x))).sum=(ys.map (fun x => a (l x)-a (r x))).sum ↔
      (xs.map (fun x => b (l x)-b (r x))).sum=(ys.map (fun x => b (l x)-b (r x))).sum := by
  have ht := test (xs.map l ++ ys.map r) (ys.map l ++ xs.map r)
    (by simp only [List.length_append,List.length_map]; omega)
    (by simp only [List.length_append,List.length_map]; omega)
  simpa only [List.map_append,List.map_map,List.sum_append,Function.comp_def,Function.comp_apply,
    sum_map_sub,sub_eq_sub_iff_add_eq_add] using ht

theorem bounded_probe_exact {N : ℕ} (X : SlopesLayout N) (L : ℕ) :
    ∃ (M : ℕ) (_hM : NeZero M) (z : Addr N (N^2) → ZMod M),
      ∀ xs ys : List (Addr N (N^2)), xs.length≤L → ys.length≤L →
        ((xs.map z).sum=(ys.map z).sum ↔
        (xs.map (slopeGroupLabel X)).sum=(ys.map (slopeGroupLabel X)).sum) := by
  classical
  obtain ⟨M,hM,z,h⟩ := actualSlope_finite_fourier X L
  letI : NeZero M := hM
  refine ⟨M,hM,z,?_⟩
  intro xs ys hx hy
  have H := h xs ys hx hy
  rw [FiniteProbe.phase_orthogonal] at H
  by_cases h₁ : (xs.map z).sum=(ys.map z).sum <;>
    by_cases h₂ : (xs.map (slopeGroupLabel X)).sum=(ys.map (slopeGroupLabel X)).sum <;>
    simp [h₁,h₂,sub_eq_zero] at H ⊢

theorem cyclic_original_collision {N : ℕ} (hn : 0<N) (X : SlopesLayout N)
    (m : ℕ) {M : ℕ} (z : Addr N (N^2) → ZMod M)
    (test : ∀ xs ys : List (Addr N (N^2)), xs.length≤m → ys.length≤m →
      ((xs.map z).sum=(ys.map z).sum ↔
        (xs.map (slopeGroupLabel X)).sum=(ys.map (slopeGroupLabel X)).sum)) :
    letI : Nonempty (Addr N (N^2)) := ⟨(⟨0,hn⟩,⟨0,Nat.pow_pos hn⟩)⟩
    collision (Law.uniform (Addr N (N^2))) (fun w : Word (Addr N (N^2)) m => ∑ i, z (w i)) =
      collision (Law.uniform (Addr N (N^2))) (slopesWord (m:=m) X) := by
  letI : Nonempty (Addr N (N^2)) := ⟨(⟨0,hn⟩,⟨0,Nat.pow_pos hn⟩)⟩
  classical
  rw [physicalSlope_collision]
  unfold collision
  apply Finset.sum_congr rfl
  intro u _
  apply Finset.sum_congr rfl
  intro v _
  have h := test (List.ofFn u) (List.ofFn v) (by simp) (by simp)
  have he : (∑ i, z (u i))=(∑ i, z (v i)) ↔
      (∑ i, slopeGroupLabel X (u i))=(∑ i, slopeGroupLabel X (v i)) := by
    simpa only [List.map_ofFn,List.sum_ofFn,Function.comp_def,Function.comp_apply] using h
  by_cases hb : (∑ i, slopeGroupLabel X (u i))=(∑ i, slopeGroupLabel X (v i)) <;>
    simp [he,hb]

theorem uniform_wordMass_exact {R I G : Type*} [Fintype R] [Fintype I] [Nonempty R]
    [Nonempty I] [DecidableEq G] [AddCommGroup G]
    (a : R → I → G) (j : ℕ) (x : G) :
    wordMass a j x = (wordLaw (Law.uniform (R × I)) j).pushMass
        (fun w : Word (R × I) j => ∑ k, a (w k).1 (w k).2) x := by
  classical
  unfold wordMass Law.pushMass wordLaw wordWeight Law.uniform
  simp only [Finset.prod_const, Finset.card_univ, Fintype.card_fin,Fintype.card_prod,Nat.cast_mul]
  rw [Finset.mul_sum]
  apply Finset.sum_congr rfl
  intro w _
  split_ifs <;> simp

theorem wordMass_square_collision {R I G : Type*} [Fintype R] [Fintype I] [Nonempty R]
    [Nonempty I] [DecidableEq G] [AddCommGroup G] (a : R → I → G) (j : ℕ) :
    (∑' x, (wordMass a j x)^2) =
      collision (Law.uniform (R × I))
        (fun w : Word (R × I) j => ∑ k, a (w k).1 (w k).2) := by
  classical
  rw [collision_eq_pushMass_sq, tsum_eq_sum (L := SummationFilter.unconditional G) (s := endpoints a j)]
  · exact Finset.sum_congr rfl fun x _ => by rw [uniform_wordMass_exact]
  · intro x hx
    rw [← mass_eq_ordered_words, mass_off_endpoints a j hx, zero_pow (by decide : 2 ≠ 0)]

/-- Finite normalization on the actual physical address law. The frame
does not impose a new probability law on input addresses. Its character
sum tests are exact on any later selected secants in the stated envelope. -/
theorem actual_cyclic_spectral_secants {N : ℕ} (hn : 0<N) (X : SlopesLayout N)
    (m L : ℕ) (hm : 0<m) (p : ℝ) (hp : 0<p)
    (hbad : letI : Nonempty (Addr N (N^2)) := ⟨(⟨0,hn⟩,⟨0,Nat.pow_pos hn⟩)⟩
      p^(2*m) ≤ collision (Law.uniform (Addr N (N^2))) (slopesWord (m:=m) X))
    (hrow : 128 < (N^2 : ℝ)*p^3) :
    ∃ (M : ℕ) (hM : NeZero M) (z : Addr N (N^2) → ZMod M),
      letI := hM
      ∃ (j : ℕ) (f g : ℓ²(ZMod M,ℝ)) (B : Finset (Fin N))
        (pair : Fin N → Fin (N^2) × Fin (N^2)),
      j<m ∧ (N : ℝ)*(p/2) ≤ (B.card : ℝ) ∧
      (∀ r∈B, (pair r).1 ≠ (pair r).2) ∧
      f = ‖walk (fun r i => trans (z (r,i))) delta j‖⁻¹ •
          walk (fun r i => trans (z (r,i))) delta j ∧
      g = ‖walk (fun r i => trans (z (r,i))) delta (j+1)‖⁻¹ •
          walk (fun r i => trans (z (r,i))) delta (j+1) ∧
      ‖f‖=1 ∧ ‖g‖=1 ∧
      (∀ r∈B, p/4 ≤ ⟪trans (z (r,(pair r).1)) f,g⟫_ℝ ∧
        p/4 ≤ ⟪trans (z (r,(pair r).2)) f,g⟫_ℝ) ∧
      (∀ r∈B, p^2/32 < ⟪f,trans (z (r,(pair r).2)-z (r,(pair r).1)) f⟫_ℝ) ∧
      (∀ xs ys : List (Addr N (N^2)), xs.length≤m → ys.length≤m →
         ((xs.map z).sum=(ys.map z).sum ↔
         (xs.map (slopeGroupLabel X)).sum=(ys.map (slopeGroupLabel X)).sum)) ∧
      (∀ r∈B, X.x (r,(pair r).1)-X.x (r,(pair r).2) ≠ 0 ∧
        X.y (r,(pair r).1)-X.y (r,(pair r).2) =
           X.slope r*(X.x (r,(pair r).1)-X.x (r,(pair r).2))) ∧
      IsProbabilityMeasure (law (cyclicFrame M)
        (endpoints (fun r i => z (r,i)) j) f) ∧
      (∀ w, (density (cyclicFrame M) (endpoints (fun r i => z (r,i)) j) f w : ℝ) ≤
         ((N * N^2)^j : ℕ)) ∧
      (∀ r ∈ B, p^2/32 < ∫ w,
        (FiniteProbe.phase (z (r,(pair r).1)-z (r,(pair r).2)) w).re
           ∂law (cyclicFrame M) (endpoints (fun r i => z (r,i)) j) f) ∧
      (∀ U ⊆ B, ∀ t : ℕ,
        ((U.card : ℝ)*(p^2/32))^t
          ≤ ((endpoints (fun r i => z (r,i)) j).card : ℝ) *
            ∫ w, ‖∑ r ∈ U, FiniteProbe.phase (z (r,(pair r).1)-z (r,(pair r).2)) w‖^t
               ∂cyclicHaar M) ∧
      (∀ xs ys : List (Fin N), xs.length≤L → ys.length≤L →
         ((xs.map (fun r => z (r,(pair r).1)-z (r,(pair r).2))).sum=
           (ys.map (fun r => z (r,(pair r).1)-z (r,(pair r).2))).sum ↔
         (xs.map (fun r => slopeGroupLabel X (r,(pair r).1)-slopeGroupLabel X (r,(pair r).2))).sum=
           (ys.map (fun r => slopeGroupLabel X (r,(pair r).1)-slopeGroupLabel X (r,(pair r).2))).sum)) := by
  classical
  letI : Nonempty (Fin N) := ⟨⟨0,hn⟩⟩
  letI : Nonempty (Fin (N^2)) := ⟨⟨0,Nat.pow_pos hn⟩⟩
  obtain ⟨M,hM,z,hz⟩ := bounded_probe_exact X (max m (2*L))
  letI : NeZero M := hM
  let a := fun r i => z (r,i)
  have he := cyclic_original_collision hn X m z
    (fun xs ys hx hy => hz xs ys (hx.trans (le_max_left _ _)) (hy.trans (le_max_left _ _)))
  have hb : p^(2*m) ≤ ∑' x, (wordMass a m x)^2 := by
    rw [wordMass_square_collision]
    rw [he]
    exact hbad
  have hr : 128 < (Fintype.card (Fin (N^2)) : ℝ)*p^3 := by
    simpa only [Fintype.card_fin,Nat.cast_pow] using hrow
  simp_rw [← mass_eq_ordered_words] at hb
  rw [physical_energy_identity] at hb
  obtain ⟨j,hj,f,g,hf,hg,hunit,hunitg,B,hB,hper⟩ :=
    original_moment_to_secants (fun r i => trans (a r i)) delta norm_delta m hm p hp hb hr
  let S := endpoints a j
  have hoff : ∀ x ∉ S, f x = 0 := by
    intro x hx
    rw [hf]
    simp only [lp.coeFn_smul, Pi.smul_apply, smul_eq_mul, walk_eq_mass,
      mass_off_endpoints a j hx, mul_zero]
  have h2 : ∑ x ∈ S, (f x)^2 = 1 := by
    rw [← tsum_eq_sum (L := SummationFilter.unconditional (ZMod M)) (s := S) (f := fun x => (f x)^2) (fun x hx => by simp [hoff x hx]),
      ← normSq_ltwo f, hunit, one_pow]
  have hex (r : Fin N) : ∃ v : Fin (N^2) × Fin (N^2), r ∈ B →
      v.1 ≠ v.2 ∧ p/4 ≤ ⟪trans (a r v.1) f,g⟫_ℝ ∧ p/4 ≤ ⟪trans (a r v.2) f,g⟫_ℝ ∧
          p^2/32 < ⟪f,trans (a r v.2-a r v.1) f⟫_ℝ := by
    by_cases h : r∈B
    · obtain ⟨i,k,hik,hi,hk,hh⟩ := hper r h
      exact ⟨(i,k),fun _ => ⟨hik,hi,hk,by simpa only [trans_corr] using hh⟩⟩
    · exact ⟨(⟨0,Nat.pow_pos hn⟩,⟨0,Nat.pow_pos hn⟩),fun H => False.elim (h H)⟩
  choose pair hpair using hex
  let v := fun r => a r (pair r).1-a r (pair r).2
  have hco : ∀ r ∈ B, p^2/32 < ∑ x ∈ S, f x * f (x+v r) := by
    intro r hr
    rw [finite_covar S f _ hoff]
    simpa [v, neg_sub] using (hpair r hr).2.2.2
  refine ⟨M,hM,z,j,f,g,B,pair,hj,by simpa only [Fintype.card_fin] using hB,
    fun r hr => (hpair r hr).1,hf,hg,hunit,hunitg,fun r hr => ⟨(hpair r hr).2.1,(hpair r hr).2.2.1⟩,
    fun r hr => (hpair r hr).2.2.2,
    fun xs ys hx hy => hz xs ys (hx.trans (le_max_left _ _)) (hy.trans (le_max_left _ _)),?_,
    law_prob (cyclicFrame M) S f hoff h2,?_,?_,?_,?_⟩
  · intro r hr
    refine ⟨?_,?_⟩
    · intro heq
      exact (hpair r hr).1 (congrArg Prod.snd (X.x_injective (sub_eq_zero.mp heq)))
    · rw [X.on_line,X.on_line]
      ring
  · intro w
    exact (poly_bound (cyclicFrame M) S f h2 w).trans (by
      exact_mod_cast (show S.card ≤ (N * N^2)^j from by
        simpa only [Fintype.card_fin] using endpoints_card a j))
  · intro r hr
    change p^2/32 < ∫ w, ((cyclicFrame M).phase (v r) w).re ∂law (cyclicFrame M) S f
    rw [covar _ _ _ _ hoff]
    exact hco r hr
  · intro U hU t
    exact subset_moment (cyclicFrame M) S f hoff h2 U v _ (by positivity)
      (fun r hr => (hco r (hU hr)).le) t
  · exact signed_pairs_from_bounded_words z (slopeGroupLabel X) L
      (fun xs ys hx hy => hz xs ys (hx.trans (le_max_right _ _)) (hy.trans (le_max_right _ _)))
      (fun r => (r,(pair r).1)) (fun r => (r,(pair r).2))

#print axioms cyclicFrame
#print axioms signed_pairs_from_bounded_words
#print axioms actual_cyclic_spectral_secants
end AffineCollision

