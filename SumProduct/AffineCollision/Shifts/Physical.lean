import SumProduct.AffineCollision.UniformNoise
import SumProduct.AffineCollision.MultiplicityCounts
import SumProduct.AffineCollision.NoiseProduct
import SumProduct.AffineCollision.CollisionGroup
import SumProduct.AffineCollision.LawTransport
import SumProduct.AffineCollision.Shifts.Row
import SumProduct.AffineCollision.Shifts.Margin

set_option linter.unusedSimpArgs false
set_option linter.style.haveILetI false

/-! The original physical Shifts row from just the single-block arithmetic
input, with all weights filled by exact uniform word counts. -/

namespace AffineCollision
namespace PhysicalShiftAssembly

open scoped BigOperators
open Filter PhysicalShifts ConvolutionRatio UniformNoise

abbrev U := Additive ℚˣ

def value (u : U) : ℚ := u.toMul

theorem value_inj : Function.Injective value := by
  intro u v he
  exact congrArg Additive.ofMul (Units.ext he)

def ratCount (c : U → ℕ) (q : ℚ) : ℕ :=
  if h : q = 0 then 0 else c (Additive.ofMul (Units.mk0 q h))

@[simp] theorem ratCount_value (c : U → ℕ) (u : U) :
    ratCount c (value u) = c u := by
  have hn : value u ≠ 0 := (u.toMul).ne_zero
  have he : Additive.ofMul (Units.mk0 (value u) hn) = u := by
    apply value_inj
    rfl
  simp only [ratCount, dite_eq_right hn, he]

@[simp] theorem value_sub (u v : U) : value (u-v) = value u/(value v) := by
  simp [value, sub_eq_add_neg, div_eq_mul_inv]

theorem returns_inv_le (Z : Finset ℚ) (d : ℚ) (hd : d ≠ 0) :
    (Z.filter fun z => z*d⁻¹ ∈ Z).card ≤ (Z.filter fun z => z*d ∈ Z).card := by
  apply Finset.card_le_card_of_injOn (fun z : ℚ => z*d⁻¹)
  · intro z hz
    obtain ⟨hz,hm⟩ := Finset.mem_filter.mp hz
    exact Finset.mem_filter.mpr ⟨hm, by simpa [mul_assoc, hd] using hz⟩
  · intro x _ y _ he
    exact mul_right_cancel₀ (inv_ne_zero hd) he

/-- Turn any selected coordinate into one actual positive rational noise set
of exact integer size. Its return inequalities hold simultaneously. -/
theorem coordinate_noise {α G : Type*} [Fintype α] [Nonempty α]
    [AddCommGroup G] [DecidableEq G] (L : α → G) (j : ℕ)
    (π : G →+ U) (hL : ∀ a, 0 < value (π (L a)))
    (p : ℝ) (hp : 0 ≤ p) :
    ∃ Z : Finset ℚ, Z.card = denominator L j ∧ (∀ z ∈ Z, 0 < z) ∧
      ∀ a, p/2 ≤ corr (Law.uniform α) L j a →
        (p^2/16)*(Z.card : ℝ) ≤
          ((Z.filter fun z => z*value (π (L a)) ∈ Z).card : ℝ) := by
  let S := (noiseSupp L j).image π
  let c := projectNumerator L j π
  have hword {k : ℕ} (w : Word α k) :
      0 < value (π (wordLabel L w)) := by
    have hh : value (π (wordLabel L w)) = ∏ i, value (π (L (w i))) := by
      simp only [wordLabel, wordGroupValue, map_sum, value]
      simp
    rw [hh]
    exact Finset.prod_pos fun i _ => hL (w i)
  have hpos : ∀ z ∈ S.image value, 0 < z := by
    intro z hz
    obtain ⟨u,hu,rfl⟩ := Finset.mem_image.mp hz
    obtain ⟨w,hw,rfl⟩ := Finset.mem_image.mp hu
    rcases Finset.mem_union.mp hw with hx | hx <;>
      obtain ⟨u,_,rfl⟩ := Finset.mem_image.mp hx <;> exact hword u
  have hsupp : ∀ z ∉ S.image value, ratCount c z = 0 := by
    intro z hz
    by_cases hn : z = 0
    · simp [ratCount,hn]
    · have hnot : Additive.ofMul (Units.mk0 z hn) ∉ S := by
        intro h
        exact hz (Finset.mem_image.mpr ⟨_,h,rfl⟩)
      simp [ratCount, hn, c, projectNumerator_zero L j π hnot]
  obtain ⟨D,_,hZ,hZpos,hret⟩ := MultiplicityCounts.exists_mul_count_noise
    (S.image value) (ratCount c) hpos hsupp
  let Z := MultiplicityCounts.countEncode (S.image value) (ratCount c)
    (fun q => q.1*D^q.2)
  have htotal : Z.card = denominator L j := by
    rw [show Z.card = _ from hZ, Finset.sum_image (fun _ _ _ _ he => value_inj he)]
    simp only [ratCount_value]
    exact projectNumerator_total L j π
  refine ⟨Z,htotal,hZpos,?_⟩
  intro a ha
  let u := π (L a)
  let d := value u
  have hd : d ≠ 0 := (hL a).ne'
  have he (y : U) : value y*d⁻¹ = value (y-u) := by rw [value_sub, div_eq_mul_inv]
  have hbase := hret d⁻¹
  rw [Finset.sum_image (fun _ _ _ _ he => value_inj he)] at hbase
  simp only [he, ratCount_value] at hbase
  have hover := integer_overlap L j a π hp ha
  rw [htotal]
  calc
    _ ≤ ((∑ y ∈ S, min (c (y-u)) (c y) : ℕ) : ℝ) := hover
    _ ≤ ((Z.filter fun z => z*d⁻¹ ∈ Z).card : ℝ) := by
      exact_mod_cast (show (∑ y ∈ S, min (c (y-u)) (c y)) ≤ _ by
        convert hbase using 1
        apply Finset.sum_congr rfl
        intro y _
        exact min_comm _ _)
    _ ≤ _ := by exact_mod_cast returns_inv_le Z d hd

def leftProj : ShiftGroup →+ U where
  toFun := fun x => x.2.1
  map_zero' := rfl
  map_add' := fun _ _ => rfl

def rightProj : ShiftGroup →+ U where
  toFun := fun x => x.2.2
  map_zero' := rfl
  map_add' := fun _ _ => rfl

/-- A high collision in the actual Shifts bank produces many actual
physical edges, with both gauge-normalized endpoints moving one common set. -/
theorem row_noise {N b m : ℕ} (X : ShiftsLayout N b) (row : Fin N)
    (hm : 0 < m) (p : ℝ) (hp : 0 ≤ p)
    (hbad : p^(2*m) ≤ collision (uniformShiftBank X (Nat.zero_lt_of_lt row.isLt))
      (shiftsRowWord (m := m) X row)) :
    ∃ (good : List (Fin (b*N^2))) (Z : Finset ℚ), good.Nodup ∧
      p/2*(b*N^2 : ℕ) ≤ (good.length : ℝ) ∧ Z.Nonempty ∧
      Z.card ≤ (2*(b*N^2)^(4*m-2))^2 ∧ (∀ z ∈ Z, 0 < z) ∧
      ∀ a ∈ good,
        (p^2/16)*(Z.card : ℝ) ≤
          ((Z.filter fun z => z*(X.physicalRow row).u a false ∈ Z).card : ℝ) ∧
        (p^2/16)*(Z.card : ℝ) ≤
          ((Z.filter fun z => z*(X.physicalRow row).u a true ∈ Z).card : ℝ) := by
  classical
  haveI : Nonempty (Fin (b * N^2)) :=
    ⟨⟨0, Nat.mul_pos X.gauges_nonempty (Nat.pow_pos (Nat.zero_lt_of_lt row.isLt))⟩⟩
  let L : Fin (b*N^2) → ShiftGroup := fun a => shiftGroupLabel X (row,a)
  have hconv : collision (uniformShiftBank X (Nat.zero_lt_of_lt row.isLt))
      (shiftsRowWord (m := m) X row) = collision (Law.uniform (Fin (b*N^2)))
      (wordLabel L (j := m)) := by
    change collision (Law.uniform (Fin (b*N^2))) (shiftsRowWord (m := m) X row) = _
    rw [← collision_congr (Law.uniform _) _ eraseShiftGroup_inj]
    apply congrArg (collision (Law.uniform _))
    funext w
    exact (erase_shiftSum X (fun i => (row,w i))).symm
  obtain ⟨j,hj,hgood⟩ := popular_bank L hm hp (hconv ▸ hbad)
  let T := Finset.univ.filter (fun a => p/2 ≤ corr (Law.uniform (Fin (b*N^2))) L j a)
  have hp0 (a : Fin (b*N^2)) : 0 < value (leftProj (L a)) :=
    div_pos (X.x_pos (row,a)) (X.gauge_pos _)
  have hp1 (a : Fin (b*N^2)) : 0 < value (rightProj (L a)) :=
    div_pos (X.y_pos (row,a)) (X.gauge_pos _)
  obtain ⟨W,hW,hWp,hWr⟩ := coordinate_noise L j leftProj hp0 p hp
  obtain ⟨Y,hY,hYp,hYr⟩ := coordinate_noise L j rightProj hp1 p hp
  obtain ⟨Z,hZ,hZp,hZr⟩ := mergePositiveNoise W Y hWp hYp
  have hZpos : 0 < Z.card := by
    rw [hZ,hW,hY]
    exact Nat.mul_pos (denominator_pos L j) (denominator_pos L j)
  refine ⟨T.toList,Z,Finset.nodup_toList _,?_,Finset.card_pos.mp hZpos,?_,hZp,?_⟩
  · simpa [T] using hgood
  · rw [hZ,hW,hY,← pow_two]
    simpa using Nat.pow_le_pow_left (denominator_le L hj) 2
  · intro a ha
    have ha' : p/2 ≤ corr (Law.uniform (Fin (b*N^2))) L j a :=
      (Finset.mem_filter.mp (Finset.mem_toList.mp ha)).2
    have hl := hWr a ha'
    have hr := hYr a ha'
    obtain ⟨hleft,_⟩ := hZr _ (hp0 a).ne'
    obtain ⟨_,hright⟩ := hZr _ (hp1 a).ne'
    constructor
    · change _ ≤ ((Z.filter fun z => z*value (leftProj (L a)) ∈ Z).card : ℝ)
      have hd : (p^2/16)*(W.card : ℝ)*(Y.card : ℝ) ≤ _ := mul_le_mul_of_nonneg_right hl (Nat.cast_nonneg _)
      have hR : ((W.filter fun w => w*value (leftProj (L a)) ∈ W).card : ℝ)*(Y.card : ℝ)
          ≤ ((Z.filter fun w => w*value (leftProj (L a)) ∈ Z).card : ℝ) := by exact_mod_cast hleft
      rw [hZ,Nat.cast_mul,← mul_assoc]
      exact hd.trans hR
    · change _ ≤ ((Z.filter fun z => z*value (rightProj (L a)) ∈ Z).card : ℝ)
      have hd : (W.card : ℝ)*((p^2/16)*(Y.card : ℝ)) ≤ _ := mul_le_mul_of_nonneg_left hr (Nat.cast_nonneg _)
      have hR : (W.card : ℝ)*((Y.filter fun w => w*value (rightProj (L a)) ∈ Y).card : ℝ)
          ≤ ((Z.filter fun w => w*value (rightProj (L a)) ∈ Z).card : ℝ) := by exact_mod_cast hright
      rw [hZ,Nat.cast_mul]
      convert hd.trans hR using 1
      ring


/-- Only the single-block cardinal specialization of Proposition 7.1 with the
stated numerical exponents. No physical or collision hypothesis is present. -/
def OneBlockArithmetic (B m : ℕ) : Prop :=
  ∀ᶠ N : ℕ in atTop, ∀ Z : Finset ℚ, Z.Nonempty → (∀ z ∈ Z, 0 < z) →
    Z.card ≤ N^(8*(B+2)*m+2) →
    ∃ cap : ℕ, (cap : ℝ) ≤ (N:ℝ)^(4*(B+2:ℕ)/100000+(1:ℝ)) ∧
      Row.OneBlockMonomialCap (B+2) ((2*N^(B+2))^(B+2)) cap
        (fun q => (N:ℝ)^(-(1:ℝ)/100000)*(Z.card : ℝ) ≤
          ((Z.filter fun z => z*q ∈ Z).card : ℝ))

theorem eventual_noise_fraction :
    ∀ᶠ N : ℕ in atTop,
      (N:ℝ)^(-(1:ℝ)/100000) ≤ ((N:ℝ)^(-(1:ℝ)/300000))^2/16 := by
  let rho : ℝ := 1/300000
  have hr : 0 < rho := by norm_num [rho]
  have ht := (tendsto_rpow_atTop hr).comp
    (tendsto_natCast_atTop_atTop : Tendsto (fun n : ℕ => (n:ℝ)) atTop atTop)
  filter_upwards [ht.eventually_gt_atTop 16, eventually_gt_atTop (0:ℕ)] with N hN hpos
  change 16 < (N:ℝ)^rho at hN
  have hN0 : (0:ℝ) < N := by exact_mod_cast hpos
  have hNρ : 0 < (N:ℝ)^rho := Real.rpow_pos_of_pos hN0 _
  have hpr : (N:ℝ)^(-rho) ≤ 1/16 := by
    rw [Real.rpow_neg hN0.le]
    simpa [one_div] using
      (inv_le_inv₀ hNρ (by norm_num : (0:ℝ)<16)).2 hN.le
  have hcube : ((N:ℝ)^(-rho))^3 = (N:ℝ)^(-(1:ℝ)/100000) := by
    rw [← Real.rpow_mul_natCast hN0.le]
    congr 1
    norm_num [rho]
  have h := mul_le_mul_of_nonneg_left hpr (sq_nonneg ((N:ℝ)^(-rho)))
  rw [← hcube]
  rw [show -(1:ℝ)/300000 = -rho by norm_num [rho]]
  convert h using 1 <;> ring

/-- All named physical rows individually satisfy the original target.
The only external mathematical input is OneBlockArithmetic. -/
theorem every_row_of_one_block (B m : ℕ) (hm : 0 < m)
    (arith : OneBlockArithmetic B m) :
    ∀ᶠ N : ℕ in atTop, ∀ b : ℕ, b ≤ N^B → ∀ X : ShiftsLayout N b,
      ∀ row : Fin N, collision (uniformShiftBank X (Nat.zero_lt_of_lt row.isLt))
        (shiftsRowWord (m := m) X row) < threshold N m := by
  filter_upwards [arith, eventually_physicalShift_gap B, eventual_noise_fraction,
    eventually_ge_atTop (2:ℕ)] with N hAr hGap hProb hN
  intro b hb X row
  let p : ℝ := (N:ℝ)^(-(1:ℝ)/300000)
  have hN0 : (0:ℝ) < N := by exact_mod_cast (show 0<N by omega)
  have hp : 0 ≤ p := Real.rpow_nonneg hN0.le _
  have hpow : threshold N m = p^(2*m) := by
    rw [threshold]
    dsimp [p]
    rw [← Real.rpow_mul_natCast hN0.le]
    congr 1
    push_cast
    ring
  by_contra! hbad
  rw [hpow] at hbad
  obtain ⟨good,Z,hgn,hgood,hZ0,hZK,hZp,hret⟩ := row_noise X row hm p hp hbad
  have hd : b*N^2 ≤ N^(B+2) := by rw [pow_add]; exact Nat.mul_le_mul_right _ hb
  have hd' : 1 ≤ N^(B+2) := Nat.pow_pos (show 0<N by omega)
  have hZsize : Z.card ≤ N^(8*(B+2)*m+2) := by
    have hh : (b*N^2)^(4*m-2) ≤ (N^(B+2))^(4*m) :=
      (Nat.pow_le_pow_left hd _).trans (Nat.pow_le_pow_right hd' (by omega))
    calc
      _ ≤ (2*(b*N^2)^(4*m-2))^2 := hZK
      _ ≤ (2*(N^(B+2))^(4*m))^2 :=
        Nat.pow_le_pow_left (Nat.mul_le_mul_left 2 hh) _
      _ = 4 * N^(8*(B+2)*m) := by
        rw [mul_pow,← pow_mul,← pow_mul]
        congr 1
        ring
      _ ≤ N^2 * N^(8*(B+2)*m) :=
        Nat.mul_le_mul_right _ (Nat.pow_le_pow_left hN 2)
      _ = _ := by rw [← pow_add, Nat.add_comm]
  obtain ⟨cap,hcap,hmono⟩ := hAr Z hZ0 hZp hZsize
  have hGoodPower : (b:ℝ)/2*(N:ℝ)^(2-(1:ℝ)/300000) ≤ (good.length : ℝ) := by
    convert hgood using 1
    simp only [p, Nat.cast_mul, Nat.cast_pow]
    have hx : (N:ℝ)^(2-(1:ℝ)/300000) = (N:ℝ)^2 * (N:ℝ)^(-(1:ℝ)/300000) := by
      rw [← Real.rpow_natCast (N:ℝ) 2]
      rw [← Real.rpow_add hN0]
      congr 1
      norm_num
    rw [hx]
    ring
  obtain ⟨d,hlarge,hgap⟩ := hGap b good.length cap X.gauges_nonempty hb hGoodPower hcap
  have hgcard : good.length ≤ b*N^2 := by
    rw [← List.toFinset_card_of_nodup hgn]
    simpa using Finset.card_le_univ (s := good.toFinset)
  have hL : (2*good.length)^(B+2) ≤ (2*N^(B+2))^(B+2) :=
    Nat.pow_le_pow_left (Nat.mul_le_mul_left 2 (hgcard.trans hd)) _
  apply physicalRow_oneBlock X row good hgn d (B+2) _ cap hlarge _ _ _ hL hmono hgap
  · intro a ha
    exact (mul_le_mul_of_nonneg_right hProb (Nat.cast_nonneg _)).trans (hret a ha).1
  · intro a ha
    exact (mul_le_mul_of_nonneg_right hProb (Nat.cast_nonneg _)).trans (hret a ha).2

theorem shiftsUniformEventually_of_oneBlock (B m : ℕ) (hm : 0 < m)
    (arith : OneBlockArithmetic B m) : ShiftsUniformEventually B m := by
  obtain ⟨M,hM⟩ := eventually_atTop.1 (every_row_of_one_block B m hm arith)
  refine ⟨max M 1, le_max_right _ _, ?_⟩
  intro N hN b hb X
  have hp : 0 < N := (le_max_right M 1).trans hN
  let row : Fin N := ⟨0,hp⟩
  exact ⟨row,hM N ((le_max_left M 1).trans hN) b hb X row⟩

end PhysicalShiftAssembly
end AffineCollision

#print axioms AffineCollision.PhysicalShiftAssembly.coordinate_noise
#print axioms AffineCollision.PhysicalShiftAssembly.row_noise

#print axioms AffineCollision.PhysicalShiftAssembly.every_row_of_one_block
#print axioms AffineCollision.PhysicalShiftAssembly.shiftsUniformEventually_of_oneBlock
