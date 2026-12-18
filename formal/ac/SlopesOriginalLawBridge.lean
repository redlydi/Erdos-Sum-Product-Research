import Mathlib.Analysis.InnerProductSpace.l2Space
import Mathlib.Analysis.Convex.Jensen
import Mathlib.Analysis.Convex.Mul
import Mathlib.Tactic

/-! A finite original-law to off-diagonal secant bridge. The input moment is
the squared norm of an actual iterated average of the named isometries, not
an assumption on an auxiliary secant experiment. -/
noncomputable section
set_option linter.unusedSectionVars false
open scoped BigOperators InnerProductSpace
namespace SlopesOriginalLawBridge

variable {E R I : Type*} [NormedAddCommGroup E] [InnerProductSpace ℝ E]

/-- A common mean forces many named indices above a threshold, even for signed scores. -/
theorem threshold_count {ι : Type*} (s : Finset ι) (w : ι → ℝ)
    (a b : ℝ) (hb : 0 ≤ b) (hu : ∀ i ∈ s, w i ≤ 1)
    (ha : (s.card : ℝ) * a ≤ ∑ i ∈ s, w i) :
    (s.card : ℝ) * (a-b) ≤ (s.filter (fun i => b ≤ w i)).card := by
  classical
  have H := Finset.sum_le_sum (s := s) (f := w)
    (g := fun i => b + if b ≤ w i then (1:ℝ) else 0) (by
      intro i hi
      dsimp only
      split_ifs with h
      · linarith [hu i hi]
      · linarith)
  rw [Finset.sum_add_distrib, Finset.sum_boole, Finset.sum_const, nsmul_eq_mul] at H
  linarith

/-- Gram-matrix diagonal deletion on the *true named addresses* in one row. -/
theorem genuine_secant {ι : Type*} (s : Finset ι) (u : ι → E) (g : E)
    (b c : ℝ) (hb : 0 ≤ b) (hc : 0 ≤ c)
    (hg : ‖g‖ = 1) (hu : ∀ i ∈ s, ‖u i‖ = 1)
    (hgood : ∀ i ∈ s, b ≤ ⟪u i, g⟫_ℝ)
    (hdiag : 1 < (s.card : ℝ) * (b^2-c)) :
    ∃ i ∈ s, ∃ j ∈ s, i ≠ j ∧ c < ⟪u i, u j⟫_ℝ := by
  classical
  have hcard : 0 < (s.card : ℝ) := by
    by_contra! h
    have hz : (s.card : ℝ) = 0 := le_antisymm h (by positivity)
    rw [hz] at hdiag
    linarith
  have hsum : (s.card : ℝ) * b ≤ ‖∑ i ∈ s, u i‖ := by
    calc
      _ = ∑ _i ∈ s, b := by simp
      _ ≤ ∑ i ∈ s, ⟪u i, g⟫_ℝ := Finset.sum_le_sum hgood
      _ = ⟪∑ i ∈ s, u i, g⟫_ℝ := (sum_inner ..).symm
      _ ≤ _ := by simpa [hg] using real_inner_le_norm (∑ i ∈ s, u i) g
  have hs2 := pow_le_pow_left₀ (mul_nonneg hcard.le hb) hsum 2
  by_contra! h
  have H : ∀ i ∈ s, (∑ j ∈ s, ⟪u i, u j⟫_ℝ) ≤ (s.card : ℝ)*c + 1 := by
    intro i hi
    calc
      _ ≤ ∑ j ∈ s, (c + if i=j then (1:ℝ) else 0) := by
        apply Finset.sum_le_sum; intro j hj
        by_cases hij : i=j
        · subst j; simp [real_inner_self_eq_norm_sq, hu i hi, hc]
        · simpa [hij] using h i hi j hj hij
      _ = _ := by simp [Finset.sum_add_distrib, hi]
  have hUpper := Finset.sum_le_sum H
  rw [Finset.sum_const, nsmul_eq_mul] at hUpper
  have hex : ‖∑ i ∈ s, u i‖^2 = ∑ i ∈ s, ∑ j ∈ s, ⟪u i, u j⟫_ℝ := by
    rw [← real_inner_self_eq_norm_sq, sum_inner]; simp only [inner_sum]
  rw [hex] at hs2
  nlinarith [mul_lt_mul_of_pos_left hdiag hcard]

/-- The moment lower bound forces a one-step norm ratio. -/
theorem ratio_index (a : ℕ → ℝ) (p : ℝ) (hp : 0 < p) (m : ℕ) (hm : 0 < m)
    (h0 : a 0 = 1) (hlarge : p^m ≤ a m) :
    ∃ j < m, p*a j ≤ a (j+1) := by
  by_contra! h
  have H : ∀ k ≤ m, a k ≤ p^k := by
    intro k
    induction k with
    | zero => simp [h0]
    | succ k ih =>
      intro hk
      calc
        a (k+1) ≤ p*a k := (h k (by omega)).le
        _ ≤ p*p^k := mul_le_mul_of_nonneg_left (ih (by omega)) hp.le
        _ = _ := by ring
  obtain ⟨k, rfl⟩ := Nat.exists_eq_succ_of_ne_zero (Nat.ne_of_gt hm)
  have ht := h k (Nat.lt_succ_self k)
  have hu := mul_le_mul_of_nonneg_left (H k (Nat.le_succ k)) hp.le
  rw [pow_succ] at hlarge
  nlinarith


variable [Fintype R] [Fintype I] [Nonempty R] [Nonempty I]

/-- Row and address are sampled independently and uniformly; no distinctness of label
    values is used, so genuine named address multiplicities are retained. -/
def step (T : R → I → E →ₗᵢ[ℝ] E) (x : E) : E :=
  ((Fintype.card R : ℝ)⁻¹) • ∑ r : R,
    ((Fintype.card I : ℝ)⁻¹) • ∑ i : I, T r i x

theorem step_zero (T : R → I → E →ₗᵢ[ℝ] E) : step T 0 = 0 := by simp [step]

theorem step_smul (T : R → I → E →ₗᵢ[ℝ] E) (c : ℝ) (x : E) :
    step T (c • x) = c • step T x := by
  simp only [step, map_smul, RingHom.id_apply, ← Finset.smul_sum]
  simp_rw [smul_comm ((Fintype.card I : ℝ)⁻¹) c]
  rw [smul_comm ((Fintype.card R : ℝ)⁻¹) c]

/-- A common pair of normalized original-law vectors yields BOTH individually
aligned moves and a genuinely off-diagonal correlation on each surviving row. -/
theorem aligned_rows (T : R → I → E →ₗᵢ[ℝ] E) (f g : E)
    (hf : ‖f‖ = 1) (hg : ‖g‖ = 1) (p : ℝ) (hp : 0 < p)
    (hmean : p ≤ ⟪step T f,g⟫_ℝ)
    (hq : 128 < (Fintype.card I : ℝ)*p^3) :
    ∃ B : Finset R, (Fintype.card R : ℝ)*(p/2) ≤ B.card ∧
      ∀ r ∈ B, ∃ i j : I, i ≠ j ∧
        p/4 ≤ ⟪T r i f,g⟫_ℝ ∧ p/4 ≤ ⟪T r j f,g⟫_ℝ ∧
        p^2/32 < ⟪T r i f,T r j f⟫_ℝ := by
  classical
  let n : ℝ := Fintype.card R
  let q : ℝ := Fintype.card I
  have hn : 0 < n := by dsimp [n]; exact_mod_cast (Fintype.card_pos (α := R))
  have hq0 : 0 < q := by dsimp [q]; exact_mod_cast (Fintype.card_pos (α := I))
  let score := fun r i => ⟪T r i f,g⟫_ℝ
  let row := fun r => q⁻¹ * ∑ i, score r i
  have hs : ∀ r i, score r i ≤ 1 := by
    intro r i; simpa [score, hf, hg] using real_inner_le_norm (T r i f) g
  have hr : ∀ r, row r ≤ 1 := by
    intro r
    have H := Finset.sum_le_card_nsmul Finset.univ (score r) 1 (fun i _ => hs r i)
    simp only [Finset.card_univ, nsmul_eq_mul, mul_one] at H
    change q⁻¹ * _ ≤ _
    rw [inv_mul_eq_div]; exact (div_le_one hq0).mpr H
  have hmn : n*p ≤ ∑ r, row r := by
    simp only [step, real_inner_smul_left, sum_inner] at hmean
    change p ≤ n⁻¹ * ∑ r, row r at hmean
    rw [inv_mul_eq_div] at hmean
    linarith [(le_div_iff₀ hn).mp hmean]
  let B := Finset.univ.filter (fun r : R => p/2 ≤ row r)
  refine ⟨B, ?_, ?_⟩
  · have H := threshold_count Finset.univ row p (p/2) (by positivity)
       (fun r _ => hr r) (by simpa [n] using hmn)
    simpa [B, sub_half] using H
  intro r hrB
  have hrow := (Finset.mem_filter.mp hrB).2
  change p/2 ≤ q⁻¹ * (∑ i, score r i) at hrow
  rw [inv_mul_eq_div] at hrow
  let S := Finset.univ.filter (fun i : I => p/4 ≤ score r i)
  have hS : q*(p/4) ≤ S.card := by
    have H := threshold_count Finset.univ (score r) (p/2) (p/4) (by positivity)
      (fun i _ => hs r i) (by
        rw [Finset.card_univ, mul_comm]; exact (le_div_iff₀ hq0).mp hrow)
    convert H using 1
    dsimp [q]; ring
  have hd : 1 < (S.card : ℝ)*((p/4)^2 - p^2/32) := by
    have hpos : 0 ≤ (p/4)^2-p^2/32 := by nlinarith [sq_nonneg p]
    have haux := mul_le_mul_of_nonneg_right hS hpos
    change 128 < q*p^3 at hq
    nlinarith
  obtain ⟨i, hi, j, hj, hij, hc⟩ := genuine_secant S (fun i => T r i f) g
    (p/4) (p^2/32) (by positivity) (by positivity) hg
    (fun i _ => by simp [hf]) (fun i hi => (Finset.mem_filter.mp hi).2) hd
  exact ⟨i,j,hij,(Finset.mem_filter.mp hi).2,(Finset.mem_filter.mp hj).2,hc⟩


/-- Actual convolution powers in any isometric representation. -/
def walk (T : R → I → E →ₗᵢ[ℝ] E) (x : E) : ℕ → E
  | 0 => x
  | j+1 => step T (walk T x j)

/-- From the original iterated moment alone, extract one common normalized convolution
power, one common witness vector, and many actual distinct positive-correlation pairs.
The two good moves themselves are kept for simultaneous popularity applications. -/
theorem original_moment_to_secants
    (T : R → I → E →ₗᵢ[ℝ] E) (x : E) (hx : ‖x‖ = 1)
    (m : ℕ) (hm : 0 < m) (p : ℝ) (hp : 0 < p)
    (hlarge : p^(2*m) ≤ ‖walk T x m‖^2)
    (hq : 128 < (Fintype.card I : ℝ)*p^3) :
    ∃ j < m, ∃ f g : E,
      f = ‖walk T x j‖⁻¹ • walk T x j ∧
      g = ‖walk T x (j+1)‖⁻¹ • walk T x (j+1) ∧
      ‖f‖ = 1 ∧ ‖g‖ = 1 ∧
      ∃ B : Finset R, (Fintype.card R : ℝ)*(p/2) ≤ B.card ∧
        ∀ r ∈ B, ∃ i j : I, i ≠ j ∧
          p/4 ≤ ⟪T r i f,g⟫_ℝ ∧ p/4 ≤ ⟪T r j f,g⟫_ℝ ∧
          p^2/32 < ⟪T r i f,T r j f⟫_ℝ := by
  have powlow : p^m ≤ ‖walk T x m‖ := by
    have hh : (p^m)^2 ≤ ‖walk T x m‖^2 := by
      simpa only [← pow_mul, Nat.mul_comm m 2] using hlarge
    nlinarith [norm_nonneg (walk T x m), pow_pos hp m]
  have nozero : ∀ i ≤ m, walk T x i ≠ 0 := by
    intro i hi hz
    have zz : ∀ k, walk T x (i+k) = 0 := by
      intro k; induction k with
      | zero => simpa
      | succ k ih =>
        change step T (walk T x (i+k)) = 0
        rw [ih, step_zero]
    have hzm := zz (m-i)
    rw [Nat.add_sub_of_le hi] at hzm
    rw [hzm, norm_zero] at powlow
    exact (not_lt_of_ge powlow) (pow_pos hp _)
  obtain ⟨j,hj,hstep⟩ := ratio_index (fun i => ‖walk T x i‖) p hp m hm hx powlow
  let a := walk T x j
  let b := walk T x (j+1)
  have ha : 0 < ‖a‖ := norm_pos_iff.mpr (nozero j hj.le)
  have hb : 0 < ‖b‖ := norm_pos_iff.mpr (nozero (j+1) hj)
  let f := ‖a‖⁻¹ • a
  let g := ‖b‖⁻¹ • b
  have hf : ‖f‖ = 1 := by simp [f, norm_smul, ha.ne']
  have hg : ‖g‖ = 1 := by simp [g, norm_smul, hb.ne']
  have hmean : p ≤ ⟪step T f,g⟫_ℝ := by
    have H : ⟪step T f,g⟫_ℝ = ‖b‖ / ‖a‖ := by
      change ⟪step T (‖a‖⁻¹ • a), ‖b‖⁻¹ • b⟫_ℝ = _
      rw [step_smul, real_inner_smul_left, real_inner_smul_right]
      change ‖a‖⁻¹ * (‖b‖⁻¹ * ⟪b,b⟫_ℝ) = _
      rw [real_inner_self_eq_norm_sq]; field_simp; ring
    rw [H]; exact (le_div_iff₀ ha).mpr hstep
  exact ⟨j,hj,f,g,rfl,rfl,hf,hg,aligned_rows T f g hf hg p hp hmean hq⟩

section Regular
variable {G : Type*} [AddCommGroup G]

/-- Pullback on the *actual* discrete group, not a periodic finite surrogate. -/
def pull (e : G ≃ G) (f : ℓ²(G,ℝ)) : ℓ²(G,ℝ) :=
  ⟨fun z => f (e z), by
    apply memℓp_gen
    exact e.summable_iff.mpr ((lp.memℓp f).summable (by norm_num))⟩

theorem normSq_ltwo (f : ℓ²(G,ℝ)) : ‖f‖^2 = ∑' z, (f z)^2 := by
  rw [← real_inner_self_eq_norm_sq, lp.inner_eq_tsum]
  simp only [RCLike.inner_apply, conj_trivial, pow_two]

def trans (a : G) : ℓ²(G,ℝ) →ₗᵢ[ℝ] ℓ²(G,ℝ) where
  toFun := pull (Equiv.subRight a)
  map_add' f g := by apply lp.ext; rfl
  map_smul' c f := by apply lp.ext; rfl
  norm_map' f := by
    change ‖pull (Equiv.subRight a) f‖ = ‖f‖
    have H : ‖pull (Equiv.subRight a) f‖^2 = ‖f‖^2 := by
      rw [normSq_ltwo, normSq_ltwo]
      exact (Equiv.subRight a).tsum_eq (fun z => (f z)^2)
    nlinarith [norm_nonneg (pull (Equiv.subRight a) f), norm_nonneg f]

@[simp] theorem trans_apply (a z : G) (f : ℓ²(G,ℝ)) :
    trans a f z = f (z-a) := rfl

theorem trans_corr (a b : G) (f : ℓ²(G,ℝ)) :
    ⟪trans a f,trans b f⟫_ℝ = ⟪f,trans (b-a) f⟫_ℝ := by
  rw [lp.inner_eq_tsum, lp.inner_eq_tsum]
  convert (Equiv.subRight a).tsum_eq (fun z => ⟪f z, trans (b-a) f z⟫_ℝ) using 1
  apply tsum_congr; intro z; simp [sub_sub_sub_cancel_right]

variable [DecidableEq G]

/-- Terminal mass of the actual iid physical address walk. Its recursion sums over
all named rows and all named points, counting coincident projected addresses. -/
def mass (a : R → I → G) : ℕ → G → ℝ
  | 0, z => if z=0 then 1 else 0
  | j+1, z => (Fintype.card R : ℝ)⁻¹ * ∑ r : R, (Fintype.card I : ℝ)⁻¹ *
                ∑ i : I, mass a j (z-a r i)

def delta : ℓ²(G,ℝ) := lp.single 2 0 1

theorem norm_delta : ‖(delta : ℓ²(G,ℝ))‖ = 1 := by
  rw [delta, lp.norm_single (by norm_num)]; norm_num

theorem walk_eq_mass (a : R → I → G) (j : ℕ) (z : G) :
    walk (fun r i => trans (a r i)) delta j z = mass a j z := by
  induction j generalizing z with
  | zero => simp [walk, delta, lp.single_apply, Pi.single_apply, mass]
  | succ k ih =>
    simp only [walk, step, lp.coeFn_smul, lp.coeFn_sum, Pi.smul_apply, Finset.sum_apply,
      smul_eq_mul, trans_apply, ih, mass]

/-- Equality of terminal collision probability (sum of squared actual endpoint
probabilities) with the iterated original walk's squared Hilbert norm. -/
theorem physical_energy_identity (a : R → I → G) (m : ℕ) :
    (∑' z, (mass a m z)^2) = ‖walk (fun r i => trans (a r i)) delta m‖^2 := by
  simp only [normSq_ltwo, walk_eq_mass]

/-- The selected correlation is a function of the actual difference in the original
group. In a product of the two coordinates and the additive type tag for the slope,
the slope cancels on each row. Neither side is drawn from a collision posterior. -/
theorem physical_collision_to_common_secants (a : R → I → G) (m : ℕ) (hm : 0 < m)
    (p : ℝ) (hp : 0 < p) (hlarge : p^(2*m) ≤ ∑' z, (mass a m z)^2)
    (hq : 128 < (Fintype.card I : ℝ)*p^3) :
    ∃ j < m, ∃ f g : ℓ²(G,ℝ),
      f = ‖walk (fun r i => trans (a r i)) delta j‖⁻¹ •
          walk (fun r i => trans (a r i)) delta j ∧
      ‖f‖ = 1 ∧ ‖g‖ = 1 ∧
      ∃ B : Finset R, (Fintype.card R : ℝ)*(p/2) ≤ B.card ∧
        ∀ r ∈ B, ∃ i j : I, i ≠ j ∧
          p/4 ≤ ⟪trans (a r i) f,g⟫_ℝ ∧ p/4 ≤ ⟪trans (a r j) f,g⟫_ℝ ∧
          p^2/32 < ⟪f,trans (a r j-a r i) f⟫_ℝ := by
  rw [physical_energy_identity] at hlarge
  obtain ⟨j,hj,f,g,hf,-,hunit,hg,B,hB,hper⟩ :=
    original_moment_to_secants (fun r i => trans (a r i)) delta norm_delta m hm p hp hlarge hq
  refine ⟨j,hj,f,g,hf,hunit,hg,B,hB,?_⟩
  intro r hr
  obtain ⟨i,k,hik,hi,hk,hc⟩ := hper r hr
  exact ⟨i,k,hik,hi,hk,by simpa only [trans_corr] using hc⟩

end Regular

/-- Explicit ordered iid words: this is not a terminal-mass oracle. -/
def wordMass {G : Type*} [AddCommGroup G] [DecidableEq G] (a : R → I → G)
    (j : ℕ) (z : G) : ℝ :=
  (((Fintype.card R : ℝ)*(Fintype.card I : ℝ))⁻¹)^j *
  ∑ w : Fin j → R × I, if (∑ k, a (w k).1 (w k).2) = z then (1:ℝ) else 0

theorem mass_eq_ordered_words {G : Type*} [AddCommGroup G] [DecidableEq G] (a : R → I → G)
    (j : ℕ) (z : G) : mass a j z = wordMass a j z := by
  classical
  induction j generalizing z with
  | zero => simp [mass, wordMass, eq_comm]
  | succ k ih =>
    let F := fun (w : Fin (k+1) → R × I) =>
      if (∑ l, a (w l).1 (w l).2) = z then (1:ℝ) else 0
    have H := (Fin.consEquiv (fun _ : Fin (k+1) => R × I)).sum_comp F
    change (∑ u : (R×I) × (Fin k → R×I), F (Fin.cons u.1 u.2)) = ∑ w, F w at H
    rw [Fintype.sum_prod_type] at H
    simp only [F, Fin.sum_univ_succ, Fin.cons_zero, Fin.cons_succ] at H
    simp only [mass, ih, wordMass, pow_succ]
    simp only [Fin.sum_univ_succ]
    rw [← H, Fintype.sum_prod_type]
    simp_rw [eq_sub_iff_add_eq', ← Finset.mul_sum]
    rw [mul_inv_rev]
    ring

/-- The palette consists of *realized* word outcomes; it has at most (NQ)^j
members with no bound on the height of any label. -/
def endpoints {G : Type*} [AddCommGroup G] [DecidableEq G] (a : R → I → G) (j : ℕ) :
    Finset G :=
  Finset.univ.image (fun w : Fin j → R × I => ∑ k, a (w k).1 (w k).2)

theorem endpoints_card {G : Type*} [AddCommGroup G] [DecidableEq G] (a : R → I → G) (j : ℕ) :
    (endpoints a j).card ≤ (Fintype.card R * Fintype.card I)^j := by
  classical
  simpa [endpoints, Fintype.card_fun] using
    (Finset.card_image_le (s := Finset.univ (α := Fin j → R × I))
      (f := fun w => ∑ k, a (w k).1 (w k).2))

theorem mass_off_endpoints {G : Type*} [AddCommGroup G] [DecidableEq G]
    (a : R → I → G) (j : ℕ) {z : G} (hz : z ∉ endpoints a j) : mass a j z = 0 := by
  classical
  rw [mass_eq_ordered_words, wordMass, show (∑ w : Fin j → R×I,
    if (∑ k, a (w k).1 (w k).2)=z then (1:ℝ) else 0)=0 by
      apply Finset.sum_eq_zero; intro w hw
      split_ifs with h
      · exact False.elim (hz (Finset.mem_image.mpr ⟨w, hw, h⟩))
      · rfl, mul_zero]

abbrev PhysicalGroup := ℚ × ℚ × Additive ℚˣ

def rationalLabel (r : R → ℚˣ) (b : R → ℚ) (x : R → I → ℚ) (u : R) (i : I) :
    PhysicalGroup := (x u i,(r u : ℚ)*x u i+b u,Additive.ofMul (r u))

/-- The third coordinate is the multiplicative slope, not an additive surrogate. -/
theorem rationalLabel_sub (r : R → ℚˣ) (b : R → ℚ) (x : R → I → ℚ)
    (u : R) (i j : I) :
    rationalLabel r b x u j - rationalLabel r b x u i =
       (x u j - x u i,(r u : ℚ)*(x u j-x u i),0) := by
  ext <;> simp [rationalLabel]
  ring

#print axioms mass_eq_ordered_words
#print axioms physical_energy_identity
#print axioms genuine_secant
#print axioms physical_collision_to_common_secants
#print axioms endpoints_card
#print axioms mass_off_endpoints
#print axioms rationalLabel_sub
end SlopesOriginalLawBridge

