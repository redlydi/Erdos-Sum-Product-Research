import SumProduct.AffineCollision.ConvolutionRatio

set_option linter.unusedSimpArgs false

/-! Uniform physical banks admit an exact small integer noise law. No rounding
is needed: two square-counting arrays supply a common integer denominator. -/

namespace AffineCollision.UniformNoise

open scoped BigOperators
open ConvolutionRatio

variable {α G : Type*} [Fintype α] [Nonempty α] [AddCommGroup G] [DecidableEq G]

def fiberCount (L : α → G) (j : ℕ) (z : G) : ℕ :=
  (Finset.univ.filter (fun w : Word α j => wordLabel L w = z)).card

def countEnergy (L : α → G) (j : ℕ) : ℕ :=
  ∑ z ∈ supp L j, (fiberCount L j z)^2

def denominator (L : α → G) (j : ℕ) : ℕ :=
  2 * countEnergy L j * countEnergy L (j+1)

def numerator (L : α → G) (j : ℕ) (z : G) : ℕ :=
  (fiberCount L j z)^2 * countEnergy L (j+1) +
  (fiberCount L (j+1) z)^2 * countEnergy L j

private theorem bank_card_pos : 0 < (Fintype.card α : ℝ) := by
  exact_mod_cast Fintype.card_pos (α := α)

theorem wordWeight_uniform (j : ℕ) (w : Word α j) :
    wordWeight (Law.uniform α) w = 1 / (Fintype.card α : ℝ)^j := by
  simp [wordWeight, Law.uniform, Finset.prod_const, inv_pow]

theorem P_uniform (L : α → G) (j : ℕ) (z : G) :
    P (Law.uniform α) L j z = (fiberCount L j z : ℝ) / (Fintype.card α : ℝ)^j := by
  classical
  unfold P wordValueMass Law.pushMass
  simp only [wordLaw, wordWeight_uniform]
  calc
    _ = ∑ w ∈ (Finset.univ.filter (fun w : Word α j => wordLabel L w = z)),
        (1:ℝ)/(Fintype.card α : ℝ)^j := by
      rw [Finset.sum_filter]
      apply Finset.sum_congr rfl
      intro w _
      by_cases hw : wordGroupValue L w = z <;> simp [wordLabel, hw]
    _ = _ := by
      simp only [Finset.sum_const,nsmul_eq_mul,fiberCount]
      ring

theorem E_uniform (L : α → G) (j : ℕ) :
    E (Law.uniform α) L j =
      (countEnergy L j : ℝ) / ((Fintype.card α : ℝ)^j)^2 := by
  unfold E countEnergy
  simp only [P_uniform, div_pow, ← Finset.sum_div, Nat.cast_sum, Nat.cast_pow]

theorem countEnergy_pos (L : α → G) (j : ℕ) : 0 < countEnergy L j := by
  have hp := E_pos (Law.uniform α) L j
  rw [E_uniform] at hp
  have hc : 0 < (countEnergy L j : ℝ) := (div_pos_iff_of_pos_right (by
    exact pow_pos (pow_pos bank_card_pos j) 2)).mp hp
  exact_mod_cast hc

theorem denominator_pos (L : α → G) (j : ℕ) : 0 < denominator L j := by
  unfold denominator
  exact Nat.mul_pos (Nat.mul_pos (by decide) (countEnergy_pos L j)) (countEnergy_pos L (j+1))

theorem square_f_uniform (L : α → G) (j : ℕ) (z : G) :
    (f (Law.uniform α) L j z)^2 =
      (fiberCount L j z : ℝ)^2 / (countEnergy L j : ℝ) := by
  simp only [f,div_pow]
  rw [Real.sq_sqrt (E_pos _ _ _).le, E_uniform, P_uniform]
  have hc : (countEnergy L j : ℝ) ≠ 0 := by
    exact_mod_cast (countEnergy_pos L j).ne'
  have hb : (Fintype.card α : ℝ) ≠ 0 := bank_card_pos.ne'
  field_simp

theorem noise_uniform (L : α → G) (j : ℕ) (z : G) :
    noise (Law.uniform α) L j z = (numerator L j z : ℝ) / (denominator L j : ℝ) := by
  simp only [noise, square_f_uniform, denominator, numerator, Nat.cast_mul,
    Nat.cast_add, Nat.cast_pow, Nat.cast_ofNat]
  have h₀ : (countEnergy L j : ℝ) ≠ 0 := by exact_mod_cast (countEnergy_pos L j).ne'
  have h₁ : (countEnergy L (j+1) : ℝ) ≠ 0 := by exact_mod_cast (countEnergy_pos L (j+1)).ne'
  field_simp

theorem countEnergy_le (L : α → G) (j : ℕ) :
    countEnergy L j ≤ Fintype.card α ^ (2*j) := by
  have hE : E (Law.uniform α) L j ≤ 1 := by
    rw [E_collision]
    unfold collision
    calc
      _ ≤ ∑ u : Word α j, ∑ v : Word α j, wordWeight (Law.uniform α) u *
          wordWeight (Law.uniform α) v := by
        refine Finset.sum_le_sum fun u _ => Finset.sum_le_sum fun v _ => ?_
        split_ifs
        · rfl
        · exact mul_nonneg (wordWeight_nonneg _ _) (wordWeight_nonneg _ _)
      _ = 1 := by simp [← Finset.mul_sum, wordWeight_total]
  rw [E_uniform] at hE
  have hpos : (0 : ℝ) < ((Fintype.card α : ℝ)^j)^2 :=
    pow_pos (pow_pos bank_card_pos _) _
  have hx := (div_le_iff₀ hpos).mp hE
  rw [one_mul, ← pow_mul, Nat.mul_comm j 2] at hx
  exact_mod_cast hx

theorem denominator_le (L : α → G) {j m : ℕ} (hj : j < m) :
    denominator L j ≤ 2 * Fintype.card α ^ (4*m-2) := by
  have hbase : 1 ≤ Fintype.card α := Fintype.card_pos
  unfold denominator
  calc
    _ ≤ 2 * Fintype.card α ^ (2*j) * Fintype.card α ^ (2*(j+1)) :=
      Nat.mul_le_mul (Nat.mul_le_mul_left 2 (countEnergy_le L j)) (countEnergy_le L (j+1))
    _ = 2 * Fintype.card α ^ (2*j + 2*(j+1)) := by rw [pow_add, mul_assoc]
    _ ≤ _ := Nat.mul_le_mul_left 2 (Nat.pow_le_pow_right hbase (by omega))

theorem numerator_total (L : α → G) (j : ℕ) :
    ∑ z ∈ noiseSupp L j, numerator L j z = denominator L j := by
  have h := noise_total (Law.uniform α) L j
  simp_rw [noise_uniform] at h
  rw [← Finset.sum_div] at h
  have hD : 0 < (denominator L j : ℝ) := by
    exact_mod_cast denominator_pos L j
  have hh := (div_eq_iff hD.ne').mp h
  rw [one_mul] at hh
  exact_mod_cast hh

theorem numerator_zero_outside (L : α → G) (j : ℕ) {z : G}
    (hz : z ∉ noiseSupp L j) : numerator L j z = 0 := by
  have h := noise_zero_of_not_mem (Law.uniform α) L j hz
  rw [noise_uniform] at h
  have hD : (denominator L j : ℝ) ≠ 0 := by exact_mod_cast (denominator_pos L j).ne'
  have hn := (div_eq_iff hD).mp h
  rw [zero_mul] at hn
  exact_mod_cast hn


section Projection

variable {H : Type*} [AddCommGroup H] [DecidableEq H]

def projectNumerator (L : α → G) (j : ℕ) (π : G → H) (y : H) : ℕ :=
  ∑ z ∈ (noiseSupp L j).filter (fun z => π z = y), numerator L j z

omit [AddCommGroup H] in
theorem projectNumerator_total (L : α → G) (j : ℕ) (π : G → H) :
    ∑ y ∈ (noiseSupp L j).image π, projectNumerator L j π y = denominator L j := by
  simp only [projectNumerator]
  rw [Finset.sum_fiberwise_of_maps_to (fun _ hz => Finset.mem_image_of_mem π hz),
    numerator_total]

omit [AddCommGroup H] [Nonempty α] in
theorem projectNumerator_zero (L : α → G) (j : ℕ) (π : G → H)
    {y : H} (hy : y ∉ (noiseSupp L j).image π) :
    projectNumerator L j π y = 0 := by
  unfold projectNumerator
  have hoff : (noiseSupp L j).filter (fun z => π z = y) = ∅ := by
    apply Finset.eq_empty_iff_forall_notMem.mpr
    intro z hz
    obtain ⟨hz,he⟩ := Finset.mem_filter.mp hz
    exact hy (Finset.mem_image.mpr ⟨z,hz,he⟩)
  simp [hoff]

omit [AddCommGroup H] in
theorem project_eq_count (L : α → G) (j : ℕ) (π : G → H) (y : H) :
    project (noiseSupp L j) π (noise (Law.uniform α) L j) y =
      (projectNumerator L j π y : ℝ) / (denominator L j : ℝ) := by
  simp only [project, projectNumerator, Nat.cast_sum, noise_uniform, Finset.sum_div]

theorem integer_overlap (L : α → G) (j : ℕ) (a : α) (π : G →+ H)
    {p : ℝ} (hp : 0 ≤ p) (hgood : p/2 ≤ corr (Law.uniform α) L j a) :
    (p^2/16) * denominator L j ≤
      ((∑ y ∈ (noiseSupp L j).image π,
        min (projectNumerator L j π (y-π (L a))) (projectNumerator L j π y) : ℕ) : ℝ) := by
  have hD : 0 < (denominator L j : ℝ) := by exact_mod_cast denominator_pos L j
  have h := projected_noise_overlap (Law.uniform α) L j a π hp hgood
  simp_rw [project_eq_count] at h
  have hmin (x y : ℕ) :
      min ((x : ℝ)/denominator L j) ((y : ℝ)/denominator L j) =
        ((min x y : ℕ) : ℝ)/denominator L j := by
    rcases le_total x y with hxy | hyx
    · have hxyR : (x : ℝ) ≤ y := by exact_mod_cast hxy
      rw [min_eq_left hxy, min_eq_left (div_le_div_of_nonneg_right hxyR hD.le)]
    · have hyxR : (y : ℝ) ≤ x := by exact_mod_cast hyx
      rw [min_eq_right hyx, min_eq_right (div_le_div_of_nonneg_right hyxR hD.le)]
  simp_rw [hmin] at h
  rw [← Finset.sum_div, ← Nat.cast_sum] at h
  exact (le_div_iff₀ hD).mp h

end Projection

/-- Population lower bound on actual uniform row addresses. -/
theorem popular_bank (L : α → G) {m : ℕ} (hm : 0 < m)
    {p : ℝ} (hp : 0 ≤ p)
    (hbad : p ^ (2*m) ≤ collision (Law.uniform α) (wordLabel L (j := m))) :
    ∃ j < m, p/2 * Fintype.card α ≤
      ((Finset.univ.filter (fun a => p/2 ≤ corr (Law.uniform α) L j a)).card : ℝ) := by
  classical
  obtain ⟨j,hj,h⟩ := physical_popular_noise (Law.uniform α) L hm hp hbad
  refine ⟨j,hj,?_⟩
  have hd : 0 < (Fintype.card α : ℝ) := bank_card_pos
  apply (le_div_iff₀ hd).mp
  simpa [Law.uniform, div_eq_mul_inv, nsmul_eq_mul] using h

end AffineCollision.UniformNoise

#print axioms AffineCollision.UniformNoise.noise_uniform
#print axioms AffineCollision.UniformNoise.denominator_le
#print axioms AffineCollision.UniformNoise.numerator_total

#print axioms AffineCollision.UniformNoise.integer_overlap
#print axioms AffineCollision.UniformNoise.popular_bank
