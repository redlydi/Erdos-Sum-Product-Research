
import SumProduct.AffineCollision.Slopes.ProbeCorrelation
import SumProduct.AffineCollision.Slopes.SecantPalettes

set_option linter.style.haveILetI false

/-! Exact transport of the same selected physical secant self-correlation
back from the finite cyclic probe. This is additive noise from the very
same normalized f, not a second extraction. -/
noncomputable section
namespace AffineCollision
open scoped BigOperators InnerProductSpace lp
open ConvolutionRatio SecantAdditiveNoise SlopesOriginalLawBridge

theorem selfCorr_eq_pair_word_test
    {α G : Type*} [Fintype α] [DecidableEq G] [AddCommGroup G]
    (μ : Law α) (label : α → G) (j : ℕ) (a b : α) :
    selfCorr μ label j (label a-label b) =
      (∑ u : Word α j, ∑ v : Word α j,
        if wordLabel label u + label a = wordLabel label v + label b then
          wordWeight μ u * wordWeight μ v else 0) /
        E μ label j := by
  classical
  unfold selfCorr ConvolutionRatio.f
  simp only [div_mul_div_comm, ← Finset.sum_div, ← pow_two, Real.sq_sqrt (E_pos _ _ _).le]
  congr 1
  unfold P wordValueMass Law.pushMass
  simp only [wordLaw]
  simp_rw [Finset.sum_mul,Finset.mul_sum]
  rw [Finset.sum_comm (s := supp label j)]
  apply Finset.sum_congr rfl
  intro u _
  rw [Finset.sum_comm (s := supp label j)]
  apply Finset.sum_congr rfl
  intro v _
  rw [Finset.sum_eq_single (wordLabel label v)]
  · have hh : (wordLabel label u = wordLabel label v - (label a-label b)) ↔
        (wordLabel label u+label a=wordLabel label v+label b) := by
      rw [eq_sub_iff_add_eq]
      constructor <;> intro h
      · have ht := congrArg (· + label b) h
        simpa only [add_assoc, sub_add_cancel] using ht
      · have ht := congrArg (· - label b) h
        simpa [sub_eq_add_neg,add_assoc] using ht
    by_cases h : wordLabel label u+label a=wordLabel label v+label b
    · simp [h,hh]
    · simp [h,hh]
  · intro y _ hne
    simp [hne.symm]
  · intro hn
    exact (hn (Finset.mem_image_of_mem _ (Finset.mem_univ _))).elim

theorem selfCorr_exact_of_bounded_probe
    {α G H : Type*} [Fintype α] [AddCommGroup G] [AddCommGroup H] [DecidableEq G] [DecidableEq H]
    (μ : Law α) (actual : α → G) (tag : α → H) (j : ℕ) (a b : α)
    (test : ∀ xs ys : List α, xs.length≤j+1 → ys.length≤j+1 →
      ((xs.map actual).sum=(ys.map actual).sum ↔ (xs.map tag).sum=(ys.map tag).sum)) :
    selfCorr μ actual j (actual a-actual b) = selfCorr μ tag j (tag a-tag b) := by
  classical
  have he : E μ actual j = E μ tag j := by
    rw [E_collision,E_collision]
    unfold collision
    apply Finset.sum_congr rfl
    intro x _
    apply Finset.sum_congr rfl
    intro y _
    have ht := test (List.ofFn x) (List.ofFn y) (by simp) (by simp)
    have htest : wordLabel actual x = wordLabel actual y ↔
        wordLabel tag x = wordLabel tag y := by
      simpa only [List.map_ofFn,List.sum_ofFn,Function.comp_apply,wordGroupValue] using ht
    by_cases hh : wordLabel tag x=wordLabel tag y <;> simp [htest,hh]
  rw [selfCorr_eq_pair_word_test,selfCorr_eq_pair_word_test,he]
  congr 1
  apply Finset.sum_congr rfl
  intro u _
  apply Finset.sum_congr rfl
  intro v _
  have ht := test (List.ofFn u ++ [a]) (List.ofFn v ++ [b]) (by simp) (by simp)
  have he' : (wordLabel actual u+actual a=wordLabel actual v+actual b) ↔
      (wordLabel tag u+tag a=wordLabel tag v+tag b) := by
    simpa only [wordGroupValue,List.map_append,List.map_ofFn,List.map_cons,List.map_nil,
      List.sum_append,List.sum_ofFn,List.sum_singleton,Function.comp_apply] using ht
  simp only [he']

theorem same_step_selfCorr_of_walk {R I G : Type*} [Fintype R] [Fintype I] [Nonempty R]
    [Nonempty I] [AddCommGroup G] [DecidableEq G]
    (a : R → I → G) (j : ℕ) (d : G) (f : ℓ²(G,ℝ))
    (hf : f = ‖walk (fun r i => trans (a r i)) delta j‖⁻¹ •
      walk (fun r i => trans (a r i)) delta j) :
    ⟪f,trans d f⟫_ℝ = selfCorr (Law.uniform (R × I)) (fun e => a e.1 e.2) j d := by
  classical
  have h₁ (y : G) : f y=ConvolutionRatio.f (Law.uniform (R × I)) (fun e => a e.1 e.2) j y := by
    rw [hf]
    exact walk_normalized_eq_f a j y
  rw [lp.inner_eq_tsum, tsum_eq_sum (L := SummationFilter.unconditional G) (s := supp (fun e : R×I => a e.1 e.2) j)]
  · unfold selfCorr
    exact Finset.sum_congr rfl (fun y _ => by
      simp only [RCLike.inner_apply,conj_trivial,trans_apply,h₁])
  · intro y hy
    simp only [RCLike.inner_apply,conj_trivial,trans_apply,h₁]
    rw [f_zero_of_not_mem _ _ _ hy,mul_zero]

theorem selfCorr_neg {α G : Type*} [Fintype α] [AddCommGroup G] [DecidableEq G]
    (μ : Law α) (a : α → G) (j : ℕ) (d : G) :
    selfCorr μ a j (-d)=selfCorr μ a j d := by
  rw [selfCorr_eq_sum_plus μ a j (-d)]
  unfold selfCorr
  simp only [sub_eq_add_neg,mul_comm]

/-- Bias from the one selected cyclic same-pair is a genuine real
self-correlation on the physical Slopes layout, in either orientation. -/
theorem physical_selfCorr_of_cyclic_selected {N : ℕ} (hN : 0<N) (X : SlopesLayout N)
    {M : ℕ} (z : Addr N (N^2) → ZMod M) (j : ℕ) (p : ℝ)
    (r : Fin N) (i k : Fin (N^2)) (f : ℓ²(ZMod M,ℝ))
    (test : ∀ xs ys : List (Addr N (N^2)), xs.length≤j+1 → ys.length≤j+1 →
      ((xs.map z).sum=(ys.map z).sum ↔
       (xs.map (slopeGroupLabel X)).sum=(ys.map (slopeGroupLabel X)).sum))
    (hf : f = ‖walk (fun r w => trans (z (r,w))) delta j‖⁻¹ •
      walk (fun r w => trans (z (r,w))) delta j)
    (hgood : p^2/32 < ⟪f,trans (z (r,k)-z (r,i)) f⟫_ℝ) :
    p^2/32 < selfCorr (uniformSlopeLaw hN) (slopeGroupLabel X) j
      (slopeGroupLabel X (r,i)-slopeGroupLabel X (r,k)) := by
  classical
  letI : Nonempty (Fin N) := ⟨⟨0,hN⟩⟩
  letI : Nonempty (Fin (N^2)) := ⟨⟨0,Nat.pow_pos hN⟩⟩
  let μ := uniformSlopeLaw hN
  let a := slopeGroupLabel X
  have hg := hgood
  rw [same_step_selfCorr_of_walk (fun r i => z (r,i)) j _ f hf] at hg
  have h := selfCorr_exact_of_bounded_probe μ a z j (r,k) (r,i)
    (fun xs ys hx hy => (test xs ys hx hy).symm)
  change p^2/32 < selfCorr μ a j (a (r,i)-a (r,k))
  rw [← neg_sub, selfCorr_neg, h]
  exact hg

#print axioms selfCorr_eq_pair_word_test
#print axioms selfCorr_exact_of_bounded_probe
#print axioms physical_selfCorr_of_cyclic_selected
end AffineCollision

