import SumProduct.AffineCollision.WordConvolution

set_option linter.unusedSimpArgs false

/-! Finite convolution ratio on the original weighted physical alphabet.
No distinctness of numerical labels or Fourier analysis is assumed. -/

namespace AffineCollision.ConvolutionRatio
open scoped BigOperators

theorem exists_ratio (E : ℕ → ℝ) (r : ℝ) (hr : 0 ≤ r) (h₀ : E 0 = 1)
    {m : ℕ} (hm : 0 < m) (hend : r^m ≤ E m) :
    ∃ j < m, r * E j ≤ E (j+1) := by
  by_contra! h
  have hall (j : ℕ) (hj : j ≤ m) : E j ≤ r^j := by
    induction j with
    | zero => simp [h₀]
    | succ j ih =>
      rw [pow_succ']
      exact (h j (by omega)).le.trans (mul_le_mul_of_nonneg_left (ih (by omega)) hr)
  cases m with
  | zero => omega
  | succ m =>
    have hh := h m (Nat.lt_succ_self m)
    have hbound := mul_le_mul_of_nonneg_left (hall m (Nat.le_succ m)) hr
    rw [pow_succ'] at hend
    exact (not_lt_of_ge hend) (hh.trans_le hbound)

variable {α G : Type*} [Fintype α] [AddCommGroup G] [DecidableEq G]

abbrev wordLabel (L : α → G) {j : ℕ} (w : Word α j) : G := wordGroupValue L w

def supp (L : α → G) (j : ℕ) : Finset G :=
  Finset.univ.image (wordLabel L (j := j))

noncomputable abbrev P (μ : Law α) (L : α → G) (j : ℕ) (z : G) : ℝ :=
  wordValueMass μ L j z

theorem P_nonneg (μ : Law α) (L : α → G) (j : ℕ) (z : G) : 0 ≤ P μ L j z := by
  unfold P wordValueMass Law.pushMass
  exact Finset.sum_nonneg fun w _ => by
    split_ifs
    · exact (wordLaw μ j).nonneg w
    · rfl

theorem P_zero_of_not_mem (μ : Law α) (L : α → G) (j : ℕ) {z : G}
    (hz : z ∉ supp L j) : P μ L j z = 0 := by
  unfold P wordValueMass Law.pushMass
  apply Finset.sum_eq_zero
  intro w hw
  exact ite_eq_right fun he => hz (Finset.mem_image.mpr ⟨w, hw, he⟩)

theorem P_total (μ : Law α) (L : α → G) (j : ℕ) :
    ∑ z ∈ supp L j, P μ L j z = 1 :=
  (wordLaw μ j).pushMass_total (wordLabel L)

omit [DecidableEq G] in
/-- Exact next convolution on the full physical alphabet. -/
theorem P_succ (μ : Law α) (L : α → G) (j : ℕ) (z : G) :
    P μ L (j+1) z = ∑ a, μ.mass a * P μ L j (z - L a) :=
  wordValueMass_succ μ L j z

noncomputable def E (μ : Law α) (L : α → G) (j : ℕ) : ℝ :=
  ∑ z ∈ supp L j, (P μ L j z)^2

theorem E_collision (μ : Law α) (L : α → G) (j : ℕ) :
    E μ L j = collision μ (wordLabel L (j := j)) :=
  (collision_eq_pushMass_sq μ (wordLabel L (j := j))).symm

theorem E_pos (μ : Law α) (L : α → G) (j : ℕ) : 0 < E μ L j := by
  have hz : ∃ z ∈ supp L j, P μ L j z ≠ 0 := by
    by_contra! h
    have hh := Finset.sum_eq_zero (s := supp L j) h
    linarith [P_total μ L j]
  obtain ⟨z,hz,hz'⟩ := hz
  exact (sq_pos_of_ne_zero hz').trans_le
    (Finset.single_le_sum (f := fun z => (P μ L j z)^2)
      (fun z _ => sq_nonneg _) hz)

theorem E_zero (μ : Law α) (L : α → G) : E μ L 0 = 1 := by
  rw [E_collision]
  simp [collision, wordLabel, wordGroupValue, wordWeight]

noncomputable def f (μ : Law α) (L : α → G) (j : ℕ) (z : G) : ℝ :=
  P μ L j z / Real.sqrt (E μ L j)

theorem f_nonneg (μ : Law α) (L : α → G) (j : ℕ) (z : G) :
    0 ≤ f μ L j z := div_nonneg (P_nonneg _ _ _ _) (Real.sqrt_nonneg _)

theorem f_zero_of_not_mem (μ : Law α) (L : α → G) (j : ℕ) {z : G}
    (hz : z ∉ supp L j) : f μ L j z = 0 := by
  simp [f,P_zero_of_not_mem μ L j hz]

theorem f_unit (μ : Law α) (L : α → G) (j : ℕ) :
    ∑ z ∈ supp L j, (f μ L j z)^2 = 1 := by
  simp only [f,div_pow, ← Finset.sum_div,Real.sq_sqrt (E_pos μ L j).le]
  change E μ L j / E μ L j = 1
  exact div_self (E_pos μ L j).ne'

noncomputable def corr (μ : Law α) (L : α → G) (j : ℕ) (a : α) : ℝ :=
  ∑ z ∈ supp L (j+1), f μ L j (z - L a) * f μ L (j+1) z

theorem corr_nonneg (μ : Law α) (L : α → G) (j : ℕ) (a : α) :
    0 ≤ corr μ L j a :=
  Finset.sum_nonneg fun _ _ => mul_nonneg (f_nonneg _ _ _ _) (f_nonneg _ _ _ _)

theorem f_square_sum_le_one (μ : Law α) (L : α → G) (j : ℕ) (S : Finset G) :
    ∑ z ∈ S, (f μ L j z)^2 ≤ 1 := by
  have hbig := Finset.sum_le_sum_of_subset_of_nonneg
      (Finset.subset_union_left (s₂ := supp L j) (s₁ := S))
      (f := fun x => (f μ L j x)^2) (fun _ _ _ => sq_nonneg _)
  have h₁ : ∑ x ∈ supp L j, (f μ L j x)^2 =
        ∑ x ∈ S ∪ supp L j, (f μ L j x)^2 := Finset.sum_subset Finset.subset_union_right
      (fun x _ hx => by rw [f_zero_of_not_mem μ L j hx]; norm_num)
  simpa [← h₁, f_unit] using hbig

theorem f_shift_square_sum_le_one (μ : Law α) (L : α → G) (j : ℕ)
    (S : Finset G) (move : G) : ∑ z ∈ S, (f μ L j (z - move))^2 ≤ 1 := by
  have hinj : Function.Injective (fun z : G => z - move) := by
    intro x y he
    exact sub_left_inj.mp he
  rw [← Finset.sum_image (f := fun z => (f μ L j z)^2)
    (g := fun z : G => z-move) (fun x _ y _ h => hinj h)]
  exact f_square_sum_le_one μ L j _

theorem corr_le_one (μ : Law α) (L : α → G) (j : ℕ) (a : α) :
    corr μ L j a ≤ 1 := by
  change (∑ z ∈ supp L (j+1), f μ L j (z-L a) * f μ L (j+1) z) ≤ _
  apply (sq_le_sq₀ (corr_nonneg μ L j a) zero_le_one).mp
  have hcs := Finset.sum_mul_sq_le_sq_mul_sq (supp L (j+1))
    (fun z => f μ L j (z-L a)) (f μ L (j+1))
  rw [f_unit, mul_one] at hcs
  simpa only [one_pow, corr] using hcs.trans (f_shift_square_sum_le_one μ L j _ (L a))

/-- The arithmetic observer only needs a genuinely large one-step correlation. -/
theorem weighted_corr (μ : Law α) (L : α → G) (j : ℕ) :
    ∑ a, μ.mass a * corr μ L j a =
      Real.sqrt (E μ L (j+1)) / Real.sqrt (E μ L j) := by
  simp only [corr, Finset.mul_sum]
  rw [Finset.sum_comm]
  have inner (z : G) :
      ∑ a, μ.mass a * (f μ L j (z - L a) * f μ L (j+1) z) =
        P μ L (j+1) z ^ 2 /
          (Real.sqrt (E μ L j) * Real.sqrt (E μ L (j+1))) := by
    have hs (a : α) : μ.mass a * (f μ L j (z - L a) * f μ L (j+1) z) =
        (μ.mass a * P μ L j (z - L a) * P μ L (j+1) z) /
          (Real.sqrt (E μ L j) * Real.sqrt (E μ L (j+1))) := by
      unfold f
      simp only [div_eq_mul_inv, mul_inv_rev]
      ring
    simp_rw [hs]
    rw [← Finset.sum_div, ← Finset.sum_mul, ← P_succ, pow_two]
  simp_rw [inner]
  rw [← Finset.sum_div]
  change E μ L (j+1) / _ = _
  have ep : 0 < Real.sqrt (E μ L (j+1)) := Real.sqrt_pos.2 (E_pos μ L (j+1))
  have eq : 0 < Real.sqrt (E μ L j) := Real.sqrt_pos.2 (E_pos μ L j)
  calc
    _ = (Real.sqrt (E μ L (j+1)))^2 / _ := by
      rw [Real.sq_sqrt (E_pos μ L (j+1)).le]
    _ = _ := by
      field_simp

theorem exists_popular_corr (μ : Law α) (L : α → G) {m : ℕ} (hm : 0 < m)
    {p : ℝ} (hp : 0 ≤ p) (hbad : p ^ (2*m) ≤ E μ L m) :
    ∃ j < m, p ≤ ∑ a, μ.mass a * corr μ L j a := by
  obtain ⟨j,hj,h⟩ := exists_ratio (E μ L) (p^2) (sq_nonneg _) (E_zero μ L) hm
    (by rwa [← pow_mul])
  refine ⟨j,hj,?_⟩
  rw [weighted_corr, le_div_iff₀ (Real.sqrt_pos.2 (E_pos μ L j))]
  apply (sq_le_sq₀ (mul_nonneg hp (Real.sqrt_nonneg _)) (Real.sqrt_nonneg _)).mp
  rwa [mul_pow,Real.sq_sqrt (E_pos μ L j).le,Real.sq_sqrt (E_pos μ L (j+1)).le]

/-- At least p/2 of the physical law is supported on coordinates of score ≥ p/2. -/
theorem popular_mass (μ : Law α) (c : α → ℝ) (hc : ∀ a, c a ≤ 1) {p : ℝ}
    (hp : 0 ≤ p) (hav : p ≤ ∑ a, μ.mass a * c a) :
    p/2 ≤ ∑ a ∈ Finset.univ.filter (fun a => p/2 ≤ c a), μ.mass a := by
  classical
  have hb (a : α) :
      μ.mass a * c a ≤ (if p/2 ≤ c a then μ.mass a else 0) + p/2 * μ.mass a := by
    split_ifs with h
    · have h1 := mul_le_mul_of_nonneg_left (hc a) (μ.nonneg a)
      have h2 := mul_nonneg (div_nonneg hp (by norm_num : (0:ℝ) ≤ 2)) (μ.nonneg a)
      linarith
    · have h1 := mul_le_mul_of_nonneg_left (le_of_not_ge h) (μ.nonneg a)
      rw [zero_add, mul_comm (p/2)]
      exact h1
  have hsum := Finset.sum_le_sum (s := (Finset.univ : Finset α)) (fun a _ => hb a)
  rw [Finset.sum_add_distrib, ← Finset.sum_filter, ← Finset.mul_sum, μ.total, mul_one] at hsum
  linarith


/-- The arithmetic observer uses one fixed law for all good physical moves. -/
noncomputable def noise (μ : Law α) (L : α → G) (j : ℕ) (z : G) : ℝ :=
  ((f μ L j z)^2 + (f μ L (j+1) z)^2)/2

def noiseSupp (L : α → G) (j : ℕ) : Finset G := supp L j ∪ supp L (j+1)

theorem noise_nonneg (μ : Law α) (L : α → G) (j : ℕ) (z : G) :
    0 ≤ noise μ L j z := by unfold noise; positivity

theorem noise_zero_of_not_mem (μ : Law α) (L : α → G) (j : ℕ) {z : G}
    (h : z ∉ noiseSupp L j) : noise μ L j z = 0 := by
  have hz : z ∉ supp L j := fun he => h (Finset.mem_union_left _ he)
  have hz' : z ∉ supp L (j+1) := fun he => h (Finset.mem_union_right _ he)
  simp [noise, f_zero_of_not_mem μ L j hz, f_zero_of_not_mem μ L (j+1) hz']

theorem noise_total (μ : Law α) (L : α → G) (j : ℕ) :
    ∑ z ∈ noiseSupp L j, noise μ L j z = 1 := by
  have extend (k : ℕ) (hk : supp L k ⊆ noiseSupp L j) :
      ∑ z ∈ noiseSupp L j, (f μ L k z)^2 = 1 := by
    rw [← Finset.sum_subset (f := fun z => (f μ L k z)^2) hk, f_unit]
    intro z _ hz
    simp [f_zero_of_not_mem μ L k hz]
  simp only [noise, ← Finset.sum_div, Finset.sum_add_distrib]
  rw [extend j Finset.subset_union_left, extend (j+1) Finset.subset_union_right]
  norm_num

/-- Squared large correlation yields weighted common-noise overlap; no rounding
or numerical-label distinctness has been used. -/
theorem noise_overlap (μ : Law α) (L : α → G) (j : ℕ) (a : α)
    {p : ℝ} (hp : 0 ≤ p) (hgood : p/2 ≤ corr μ L j a) :
    p^2/16 ≤ ∑ z ∈ supp L (j+1), min (noise μ L j (z-L a)) (noise μ L j z) := by
  let S := supp L (j+1)
  let A (z : G) := (f μ L j (z-L a))^2
  let B (z : G) := (f μ L (j+1) z)^2
  have hcs : corr μ L j a ^ 2 ≤
      (∑ z ∈ S, min (A z) (B z)) * ∑ z ∈ S, max (A z) (B z) := by
    apply Finset.sum_sq_le_sum_mul_sum_of_sq_le_mul
    · exact fun z _ => le_min (sq_nonneg _) (sq_nonneg _)
    · exact fun z _ => (sq_nonneg _).trans (le_max_left _ _)
    · intro z _
      rw [min_mul_max, mul_pow]
  have hMax : ∑ z ∈ S, max (A z) (B z) ≤ 2 := by
    calc
      _ ≤ ∑ z ∈ S, (A z + B z) := Finset.sum_le_sum fun z _ =>
        max_le (le_add_of_nonneg_right (sq_nonneg _)) (le_add_of_nonneg_left (sq_nonneg _))
      _ = (∑ z ∈ S, A z) + ∑ z ∈ S, B z := Finset.sum_add_distrib
      _ ≤ _ := by
        have h1 := f_shift_square_sum_le_one μ L j S (L a)
        have h2 := f_square_sum_le_one μ L (j+1) S
        dsimp only [A, B]
        linarith
  have hmin0 : 0 ≤ ∑ z ∈ S, min (A z) (B z) :=
    Finset.sum_nonneg fun _ _ => le_min (sq_nonneg _) (sq_nonneg _)
  have hc := hcs.trans (mul_le_mul_of_nonneg_left hMax hmin0)
  have hp0 : 0 ≤ p/2 := by positivity
  have hp2 := (sq_le_sq₀ hp0 (corr_nonneg μ L j a)).mpr hgood
  have hb (z : G) : min (A z) (B z) / 2 ≤
      min (noise μ L j (z-L a)) (noise μ L j z) := by
    apply le_min
    · have h := min_le_left (A z) (B z)
      have hn := sq_nonneg (f μ L (j+1) (z-L a))
      dsimp only [A] at h
      unfold noise
      linarith
    · have h := min_le_right (A z) (B z)
      have hn := sq_nonneg (f μ L j z)
      dsimp only [B] at h
      unfold noise
      linarith
  have hs := Finset.sum_le_sum (s := S) (fun z _ => hb z)
  rw [← Finset.sum_div] at hs
  nlinarith [hp2.trans hc]


section Projection

variable {H : Type*} [AddCommGroup H] [DecidableEq H]

noncomputable def project (S : Finset G) (π : G → H) (W : G → ℝ) (y : H) : ℝ :=
  ∑ z ∈ S.filter (fun z => π z = y), W z

omit [AddCommGroup G] [DecidableEq G] [AddCommGroup H] in
theorem project_total (S : Finset G) (π : G → H) (W : G → ℝ) :
    ∑ y ∈ S.image π, project S π W y = ∑ z ∈ S, W z :=
  Finset.sum_fiberwise_of_maps_to (fun _ hz => Finset.mem_image_of_mem π hz) W

/-- All shifts descend to each coordinate with at least the same overlap and the
same projected law, even when many physical addresses project to one value. -/
theorem project_overlap (S T : Finset G) (hTS : T ⊆ S) (π : G →+ H)
    (W : G → ℝ) (hW : ∀ z, 0 ≤ W z) (hout : ∀ z ∉ S, W z = 0) (g : G) :
    ∑ z ∈ T, min (W (z-g)) (W z) ≤
      ∑ y ∈ S.image π,
        min (project S π W (y-π g)) (project S π W y) := by
  let V (y : H) := T.filter (fun z => π z = y)
  have project_bound (y : H) :
      ∑ z ∈ V y, min (W (z-g)) (W z) ≤
      min (project S π W (y-π g)) (project S π W y) := by
    apply le_min
    · have hleft := Finset.sum_le_sum (s := V y) (f := fun z => min (W (z-g)) (W z))
        (g := fun z => W (z-g)) (fun z _ => min_le_left _ _)
      refine hleft.trans ?_
      have hinj : Function.Injective (fun z : G => z-g) := by
        intro a b he
        exact sub_left_inj.mp he
      rw [← Finset.sum_image (f := W) (s := V y) (fun a _ b _ he => hinj he)]
      let A := (V y).image (fun z : G => z-g)
      let B := S.filter (fun z => π z = y - π g)
      change ∑ z ∈ A, W z ≤ ∑ z ∈ B, W z
      have hcap : A.filter (fun z => z ∈ S) ⊆ B := by
        intro z hz
        obtain ⟨hzA, hzS⟩ := Finset.mem_filter.mp hz
        obtain ⟨x, hxV, rfl⟩ := Finset.mem_image.mp hzA
        exact Finset.mem_filter.mpr ⟨hzS, by rw [map_sub, (Finset.mem_filter.mp hxV).2]⟩
      rw [← Finset.sum_subset (f := W) (Finset.filter_subset (fun z => z∈S) A)]
      · exact Finset.sum_le_sum_of_subset_of_nonneg hcap (fun z _ _ => hW z)
      · intro z hz hnot
        exact hout z (fun h => hnot (Finset.mem_filter.mpr ⟨hz,h⟩))
    · have hright := Finset.sum_le_sum (s := V y) (f := fun z => min (W (z-g)) (W z))
        (g := W) (fun z _ => min_le_right _ _)
      refine hright.trans ?_
      exact Finset.sum_le_sum_of_subset_of_nonneg
        (fun z hz => Finset.mem_filter.mpr
          ⟨hTS (Finset.mem_filter.mp hz).1, (Finset.mem_filter.mp hz).2⟩)
        (fun z _ _ => hW z)
  have hsum : ∑ y ∈ S.image π, ∑ z ∈ V y, min (W (z-g)) (W z) =
      ∑ z ∈ T, min (W (z-g)) (W z) :=
    Finset.sum_fiberwise_of_maps_to
      (fun z hz => Finset.mem_image_of_mem π (hTS hz)) _
  rw [← hsum]
  exact Finset.sum_le_sum fun y _ => project_bound y

theorem projected_noise_overlap (μ : Law α) (L : α → G) (j : ℕ) (a : α)
    (π : G →+ H) {p : ℝ} (hp : 0 ≤ p) (hgood : p/2 ≤ corr μ L j a) :
    p^2/16 ≤ ∑ y ∈ (noiseSupp L j).image π,
      min (project (noiseSupp L j) π (noise μ L j) (y - π (L a)))
        (project (noiseSupp L j) π (noise μ L j) y) :=
  (noise_overlap μ L j a hp hgood).trans
    (project_overlap (noiseSupp L j) (supp L (j+1)) Finset.subset_union_right π
      (noise μ L j) (noise_nonneg μ L j) (fun _ hz => noise_zero_of_not_mem μ L j hz) (L a))

end Projection

/-- The good physical alphabet and noise are extracted jointly from one and
the same initial high collision; the law works in all projections. -/
theorem physical_popular_noise (μ : Law α) (L : α → G) {m : ℕ} (hm : 0 < m)
    {p : ℝ} (hp : 0 ≤ p) (hbad : p ^ (2*m) ≤ collision μ (wordLabel L (j := m))) :
    ∃ j < m, p/2 ≤ ∑ a ∈ Finset.univ.filter (fun a => p/2 ≤ corr μ L j a), μ.mass a := by
  obtain ⟨j,hj,havg⟩ := exists_popular_corr μ L hm hp (by rwa [E_collision])
  exact ⟨j,hj,popular_mass μ _ (corr_le_one μ L j) hp havg⟩

end AffineCollision.ConvolutionRatio

#print axioms AffineCollision.ConvolutionRatio.P_succ
#print axioms AffineCollision.ConvolutionRatio.weighted_corr
#print axioms AffineCollision.ConvolutionRatio.exists_popular_corr
#print axioms AffineCollision.ConvolutionRatio.popular_mass

#print axioms AffineCollision.ConvolutionRatio.noise_total
#print axioms AffineCollision.ConvolutionRatio.noise_overlap

#print axioms AffineCollision.ConvolutionRatio.project_overlap
#print axioms AffineCollision.ConvolutionRatio.projected_noise_overlap
#print axioms AffineCollision.ConvolutionRatio.physical_popular_noise
