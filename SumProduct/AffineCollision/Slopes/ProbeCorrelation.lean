
import SumProduct.AffineCollision.UniformNoise
import SumProduct.AffineCollision.Slopes.FiniteSpectrum
import SumProduct.AffineCollision.Shifts.Physical

set_option linter.style.haveILetI false

/-! The exact same-step link between the original spectral endpoints and
the true multiplier popularity law. Word tests, rather than modern
group-model coordinates, transport the normalized correlations. -/
noncomputable section
namespace AffineCollision
open scoped BigOperators InnerProductSpace lp
open ConvolutionRatio SlopesOriginalLawBridge

theorem corr_eq_cross_word_test
    {α G : Type*} [Fintype α] [DecidableEq G] [AddCommGroup G]
    (μ : Law α) (label : α → G) (j : ℕ) (a : α) :
    corr μ label j a =
      (∑ u : Word α j, ∑ v : Word α (j+1),
        if wordLabel label u + label a = wordLabel label v then wordWeight μ u * wordWeight μ v else 0) /
        (Real.sqrt (E μ label j)*Real.sqrt (E μ label (j+1))) := by
  classical
  unfold corr ConvolutionRatio.f
  simp only [div_mul_div_comm, ← Finset.sum_div]
  congr 1
  unfold P wordValueMass Law.pushMass
  simp only [wordLaw]
  simp_rw [Finset.sum_mul,Finset.mul_sum]
  rw [Finset.sum_comm (s := supp label (j+1))]
  apply Finset.sum_congr rfl
  intro u _
  rw [Finset.sum_comm (s := supp label (j+1))]
  apply Finset.sum_congr rfl
  intro v _
  rw [Finset.sum_eq_single (wordLabel label v)]
  · by_cases h : wordLabel label u+label a=wordLabel label v
    · simp [h,eq_sub_iff_add_eq]
    · simp [h,eq_sub_iff_add_eq]
  · intro y _ hne
    simp [hne.symm]
  · intro hn
    exact (hn (Finset.mem_image_of_mem _ (Finset.mem_univ _))).elim

theorem corr_exact_of_bounded_probe
    {α G H : Type*} [Fintype α] [AddCommGroup G] [AddCommGroup H] [DecidableEq G] [DecidableEq H]
    (μ : Law α) (actual : α → G) (tag : α → H) (j : ℕ) (a : α)
    (test : ∀ xs ys : List α, xs.length≤j+1 → ys.length≤j+1 →
      ((xs.map actual).sum=(ys.map actual).sum ↔ (xs.map tag).sum=(ys.map tag).sum)) :
    corr μ actual j a = corr μ tag j a := by
  classical
  have he (k : ℕ) (hk : k≤j+1) : E μ actual k = E μ tag k := by
    rw [E_collision,E_collision]
    unfold collision
    apply Finset.sum_congr rfl
    intro x _
    apply Finset.sum_congr rfl
    intro y _
    have ht := test (List.ofFn x) (List.ofFn y) (by simpa) (by simpa)
    have htest : wordLabel actual x = wordLabel actual y ↔
        wordLabel tag x = wordLabel tag y := by
      simpa only [List.map_ofFn,List.sum_ofFn,Function.comp_apply,wordGroupValue] using ht
    by_cases hh : wordLabel tag x=wordLabel tag y <;> simp [htest,hh]
  rw [corr_eq_cross_word_test,corr_eq_cross_word_test,he j (by omega),he (j+1) le_rfl]
  congr 1
  apply Finset.sum_congr rfl
  intro u _
  apply Finset.sum_congr rfl
  intro v _
  have ht := test (List.ofFn u ++ [a]) (List.ofFn v) (by simp) (by simp)
  have he' : (wordLabel actual u+actual a=wordLabel actual v) ↔
      (wordLabel tag u+tag a=wordLabel tag v) := by
    simpa only [wordGroupValue,List.map_append,List.map_ofFn,List.map_cons,List.map_nil,
      List.sum_append,List.sum_ofFn,List.sum_singleton,Function.comp_apply] using ht
  simp only [he']

theorem walk_normalized_eq_f
    {R I G : Type*} [Fintype R] [Fintype I] [Nonempty R] [Nonempty I]
    [AddCommGroup G] [DecidableEq G]
    (a : R → I → G) (j : ℕ) (y : G) :
    (‖walk (fun r i => trans (a r i)) delta j‖⁻¹ •
      walk (fun r i => trans (a r i)) delta j) y =
      ConvolutionRatio.f (Law.uniform (R × I)) (fun e => a e.1 e.2) j y := by
  have hh : ‖walk (fun r i => trans (a r i)) delta j‖^2 =
      E (Law.uniform (R × I)) (fun e => a e.1 e.2) j := by
    have he : wordLabel (fun e : R × I => a e.1 e.2) (j := j) =
        (fun w : Word (R × I) j => ∑ i, a (w i).1 (w i).2) := rfl
    rw [← physical_energy_identity,E_collision,he]
    simpa only [mass_eq_ordered_words] using wordMass_square_collision a j
  have hx : ‖walk (fun r i => trans (a r i)) delta j‖ =
      Real.sqrt (E (Law.uniform (R × I)) (fun e => a e.1 e.2) j) := by
    rw [← hh,Real.sqrt_sq (norm_nonneg _)]
  rw [ConvolutionRatio.f,← hx]
  simp only [lp.coeFn_smul, Pi.smul_apply, smul_eq_mul, walk_eq_mass, mass_eq_ordered_words,
    uniform_wordMass_exact, P, wordValueMass,div_eq_mul_inv,mul_comm]
  rfl

theorem same_step_corr_of_walk {R I G : Type*} [Fintype R] [Fintype I] [Nonempty R] [Nonempty I]
    [AddCommGroup G] [DecidableEq G]
    (a : R → I → G) (j : ℕ) (e : R × I) (f g : ℓ²(G,ℝ))
    (hf : f = ‖walk (fun r i => trans (a r i)) delta j‖⁻¹ •
      walk (fun r i => trans (a r i)) delta j)
    (hg : g = ‖walk (fun r i => trans (a r i)) delta (j+1)‖⁻¹ •
      walk (fun r i => trans (a r i)) delta (j+1)) :
    ⟪trans (a e.1 e.2) f,g⟫_ℝ = corr (Law.uniform (R × I)) (fun e => a e.1 e.2) j e := by
  classical
  have h₁ (y : G) : f y=ConvolutionRatio.f (Law.uniform (R × I)) (fun e => a e.1 e.2) j y := by
    rw [hf]
    exact walk_normalized_eq_f a j y
  have h₂ (y : G) : g y=ConvolutionRatio.f (Law.uniform (R × I)) (fun e => a e.1 e.2) (j+1) y := by
    rw [hg]
    exact walk_normalized_eq_f a (j+1) y
  rw [lp.inner_eq_tsum, tsum_eq_sum (L := SummationFilter.unconditional G) (s := supp (fun e : R×I => a e.1 e.2) (j+1))]
  · unfold corr
    exact Finset.sum_congr rfl (fun y _ => by
      simp only [RCLike.inner_apply,conj_trivial,trans_apply,h₁,h₂,mul_comm])
  · intro y hy
    simp only [RCLike.inner_apply,conj_trivial,trans_apply,h₁,h₂]
    rw [f_zero_of_not_mem _ _ _ hy,zero_mul]


theorem real_slopes_multiplier_palette
    {N : ℕ} (hn : 0<N) (X : SlopesLayout N) {M : ℕ}
    (z : Addr N (N^2) → ZMod M) {j m : ℕ} (hj : j<m) (p : ℝ) (hp : 0≤p)
    (test : ∀ xs ys : List (Addr N (N^2)), xs.length≤j+1 → ys.length≤j+1 →
      ((xs.map z).sum=(ys.map z).sum ↔
       (xs.map (slopeGroupLabel X)).sum=(ys.map (slopeGroupLabel X)).sum))
    (B : Finset (Fin N)) (pair : Fin N → Fin (N^2) × Fin (N^2))
    (f g : ℓ²(ZMod M,ℝ))
    (hf : f = ‖walk (fun r i => trans (z (r,i))) delta j‖⁻¹ •
      walk (fun r i => trans (z (r,i))) delta j)
    (hg : g = ‖walk (fun r i => trans (z (r,i))) delta (j+1)‖⁻¹ •
      walk (fun r i => trans (z (r,i))) delta (j+1))
    (hgood : ∀ r∈B, p/4 ≤ ⟪trans (z (r,(pair r).1)) f,g⟫_ℝ) :
    ∃ Z : Finset ℚ, Z.Nonempty ∧ (∀ u∈Z, 0<u) ∧ Z.card≤2*(N*N^2)^(4*m-2) ∧
      ∀ r∈B, (p^2/64)*(Z.card : ℝ) ≤
          ((Z.filter (fun u => u*X.slope r∈Z)).card : ℝ) ∧
        (p^2/64)*(Z.card : ℝ) ≤
          ((Z.filter (fun u => u*(X.slope r)⁻¹∈Z)).card : ℝ) := by
  classical
  letI : Nonempty (Fin N) := ⟨⟨0,hn⟩⟩
  letI : Nonempty (Fin (N^2)) := ⟨⟨0,Nat.pow_pos hn⟩⟩
  let A := Addr N (N^2)
  let μ := Law.uniform A
  let L := slopeGroupLabel X
  let π : SlopeGroup →+ Additive ℚˣ :=
    { toFun := fun (w : SlopeGroup) => w.2.2
      map_zero' := rfl
      map_add' := fun _ _ => rfl }
  have hv (e : A) : PhysicalShiftAssembly.value (π (L e))=X.slope e.1 := rfl
  obtain ⟨Z,hcard,hpos,hret⟩ :=
    PhysicalShiftAssembly.coordinate_noise L j π
      (fun a => (hv a).symm ▸ X.slope_pos a.1) (p/2) (by linarith)
  refine ⟨Z,?_,hpos,?_,?_⟩
  · exact Finset.card_pos.mp (hcard.symm ▸ UniformNoise.denominator_pos L j)
  · rw [hcard]
    simpa only [Fintype.card_prod,Fintype.card_fin] using UniformNoise.denominator_le L hj
  · intro r hr
    let a : A := (r,(pair r).1)
    have hcorr : p/4≤corr μ L j a := by
      have hh := hgood r hr
      rw [same_step_corr_of_walk (fun r i => z (r,i)) j a f g hf hg] at hh
      have he := corr_exact_of_bounded_probe μ L z j a (fun xs ys hx hy => (test xs ys hx hy).symm)
      rw [he]
      exact hh
    have hc : (p/2)/2≤corr μ L j a := by linarith
    have he := hret a hc
    rw [hv] at he
    have heq : (p/2)^2/16=p^2/64 := by ring
    rw [heq] at he
    refine ⟨he, he.trans ?_⟩
    exact_mod_cast (show (Z.filter (fun u => u*X.slope r∈Z)).card ≤
        (Z.filter (fun u => u*(X.slope r)⁻¹∈Z)).card by
      simpa only [inv_inv] using PhysicalShiftAssembly.returns_inv_le Z (X.slope r)⁻¹
        (inv_ne_zero (ne_of_gt (X.slope_pos r))))

#print axioms real_slopes_multiplier_palette

#print axioms corr_eq_cross_word_test
#print axioms corr_exact_of_bounded_probe
#print axioms same_step_corr_of_walk
end AffineCollision

