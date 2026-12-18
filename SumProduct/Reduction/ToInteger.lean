import SumProduct.AffineCollision.SmoothingCalibration
import SumProduct.Reduction.SmoothingRationalGraph
import SumProduct.AffineCollision.GroupedGraphToBoard
import SumProduct.Reduction.Parameters

/-! The original positive-rational complete-pair reduction. Its only theorem
premise is the exact original CollisionEstimate statement defined on physical
addresses. No global sparse-graph or board-extraction premise is assumed. -/

namespace AffineCollision
open Filter SumProduct
open scoped BigOperators Finset

private noncomputable def sumPalette (A T : Finset ℚ) (p : ℝ) : Finset ℚ :=
  (((A ×ˢ A).image fun a => a.2-a.1)).filter fun h =>
    p*(T.card:ℝ) ≤ ((T.filter fun z => z+h ∈ T).card : ℝ)

private noncomputable def ratioPalette (A Z : Finset ℚ) (p : ℝ) : Finset ℚ :=
  (((A ×ˢ A).image fun a => a.2/a.1)).filter fun r =>
    p*(Z.card:ℝ) ≤ ((Z.filter fun z => z*r ∈ Z).card : ℝ)

private theorem ratioPalette_pos {A Z : Finset ℚ} {p : ℝ}
    (hA : ∀ a ∈ A, 0<a) {r : ℚ} (h : r ∈ ratioPalette A Z p) : 0<r := by
  obtain ⟨⟨a,b⟩,hp,rfl⟩ := Finset.mem_image.mp (Finset.mem_filter.mp h).1
  obtain ⟨ha,hb⟩ := Finset.mem_product.mp hp
  exact div_pos (hA _ hb) (hA _ ha)

private theorem returns_inv_le (Z : Finset ℚ) (d : ℚ) (hd : d ≠ 0) :
    (Z.filter fun z => z*d⁻¹ ∈ Z).card ≤ (Z.filter fun z => z*d ∈ Z).card := by
  apply Finset.card_le_card_of_injOn (fun z : ℚ => z*d⁻¹)
  · intro z hz
    obtain ⟨hz,hm⟩ := Finset.mem_filter.mp hz
    exact Finset.mem_filter.mpr ⟨hm, by simpa [mul_assoc, hd] using hz⟩
  · intro x _ y _ he
    exact mul_right_cancel₀ (inv_ne_zero hd) he

private theorem ratioPalette_inv {A Z : Finset ℚ} {p : ℝ}
    (hA : ∀ a ∈ A, 0<a) {r : ℚ} (h : r ∈ ratioPalette A Z p) :
    r⁻¹ ∈ ratioPalette A Z p := by
  obtain ⟨hm,hc⟩ := Finset.mem_filter.mp h
  have hr := ratioPalette_pos hA h
  refine Finset.mem_filter.mpr ⟨?_,?_⟩
  · obtain ⟨⟨a,b⟩,hp,rfl⟩ := Finset.mem_image.mp hm
    obtain ⟨ha,hb⟩ := Finset.mem_product.mp hp
    exact Finset.mem_image.mpr ⟨(b,a),Finset.mem_product.mpr ⟨hb,ha⟩,by simp [inv_div]⟩
  · have hinv := returns_inv_le Z r⁻¹ (inv_ne_zero hr.ne')
    rw [inv_inv] at hinv
    exact hc.trans (by exact_mod_cast hinv)

private theorem ratioPalette_one {A Z : Finset ℚ} {p : ℝ}
    (hA : ∀ a ∈ A, 0<a) (hne : A.Nonempty) (hp : p ≤ 1) :
    1 ∈ ratioPalette A Z p := by
  obtain ⟨a,ha⟩ := hne
  refine Finset.mem_filter.mpr ⟨Finset.mem_image.mpr
    ⟨(a,a),Finset.mem_product.mpr ⟨ha,ha⟩, div_self (hA a ha).ne'⟩,?_⟩
  have hfilter : (Z.filter fun z => z*1 ∈ Z) = Z := by
    ext z
    simp
  rw [hfilter]
  simpa using mul_le_mul_of_nonneg_right hp (Nat.cast_nonneg Z.card)

private def flattenEdge (A : Finset ℚ) :
    ({a // a∈A} × {a // a∈A}) ↪ (ℚ × ℚ) :=
  ⟨fun e => (e.1.1,e.2.1), by
    intro e f h
    exact Prod.ext (Subtype.ext (congrArg Prod.fst h)) (Subtype.ext (congrArg Prod.snd h))⟩

/-- AC proves the eventual joint-deficit exclusion for the original
two-fold sum and product sets of positive rationals. -/
theorem noJoint_of_affineCollision (hAC : CollisionEstimate) : PositiveRationalNoJoint := by
  classical
  intro ε he he1
  obtain ⟨b,hb,hδeps,hB,hplan⟩ := exists_rational_calibrated_plan hAC ε he
  let δ : ℝ := (1:ℝ)/b
  let lam : ℝ := δ/16
  let gamma : ℝ := δ^2/100000000
  let k := AffineCollision.FixedMoment.rounds 1 b
  let B := AffineCollision.GaugeBudget.gaugeExponent 1 b
  have hb0 : (0:ℝ)<b := by exact_mod_cast (show 0<b by omega)
  have hδ : 0<δ := by dsimp [δ]; positivity
  have hδ1 : δ<1 := by
    dsimp [δ]
    have hb' : (1:ℝ) < b := by exact_mod_cast hb
    exact (div_lt_iff₀ hb0).mpr (by simpa using hb')
  have hlam : 0<lam := by dsimp [lam]; positivity
  have hlam1 : lam≤1 := by dsimp [lam]; linarith
  have hg : 0<gamma := by dsimp [gamma]; positivity
  have hgl : gamma<lam := by
    dsimp [gamma,lam]
    have hsq := mul_lt_mul_of_pos_left hδ1 hδ
    nlinarith
  let t := ⌈1/lam⌉₊
  have ht : 1 ≤ (t:ℝ)*lam := (div_le_iff₀ hlam).mp (Nat.le_ceil _)
  have hk : 4≤k := by
    have hh := (AffineCollision.FixedMoment.rounds_mul 1 b (by omega) hb).1
    simp only [Nat.mul_one] at hh
    dsimp [k]
    omega
  have hdecay : 1 < 7*(k:ℝ)*lam := by
    have hn := AffineCollision.FixedMoment.walk_decay 1 b (by omega) hb
    simp only [Nat.mul_one] at hn
    have hr : 28*(b:ℝ) ≤ 7*(k:ℝ) := by exact_mod_cast hn
    have h16 : 0 < 16*(b:ℝ) := by positivity
    have h1 : (1:ℝ) < (7*(k:ℝ))/(16*b) := (lt_div_iff₀ h16).mpr (by linarith)
    convert h1 using 1
    dsimp [lam,δ]
    field_simp [hb0.ne']
  obtain ⟨s,hs,hS⟩ := eventual_smoothing_parameters hg hgl
  let J := 2^s
  obtain ⟨m,hm,hfixed,hplanJ⟩ := hplan J
  have hGraph := GroupedGraphToBoard.eventual_board_of_physical_groups t k B J
    hlam hlam1 ht hg.le hk hdecay
  have hall := hS.and (hplanJ.and hGraph)
  obtain ⟨n₀,hlarge⟩ := eventually_atTop.mp hall
  obtain ⟨N₀,hN₀⟩ := exists_nat_gt n₀
  refine ⟨N₀,?_⟩
  intro A hA hApos hNA hbad
  let n : ℝ := A.card
  have hn₀ : n₀ ≤ n := hN₀.le.trans (by dsimp [n]; exact_mod_cast hNA)
  obtain ⟨hS',⟨⟨hbound,hno⟩,hG⟩⟩ := hlarge n hn₀
  dsimp only at hS'
  obtain ⟨hK,hbudget,hT,hG8,hcut,hglab,hgret⟩ := hS'
  let T := gamma*Real.log n
  let K := T/4
  obtain ⟨u,hu,i,hi,⟨G⟩⟩ :=
    AffineCollision.Smoothing.IID.actual_positive_rational_sparse_graph A hA hApos s hs K T
      hK hbudget hT hG8 hcut
  let p := n^(-6*gamma)
  have hn : 1≤n := by
    dsimp [n]
    exact_mod_cast Finset.card_pos.mpr hA
  have hnpos : 0<n := zero_lt_one.trans_le hn
  have hp : p≤1 := by
    dsimp [p]
    rw [← Real.rpow_zero n]
    exact Real.rpow_le_rpow_of_exponent_le hn (by linarith)
  let H := sumPalette A G.H p
  let R := ratioPalette A G.R p
  let E := G.E.map (flattenEdge A)
  have hpre (e : ↥E) : ∃ f : ↥G.E, flattenEdge A f.val = e.val := by
    obtain ⟨f,hf,he⟩ := Finset.mem_map.mp e.property
    exact ⟨⟨f,hf⟩,he⟩
  choose edge hedge using hpre
  have he1 (e : ↥E) : ((edge e).1.1 : ℚ) = e.1.1 := congrArg Prod.fst (hedge e)
  have he2 (e : ↥E) : ((edge e).1.2 : ℚ) = e.1.2 := congrArg Prod.snd (hedge e)
  have hEA : E ⊆ A ×ˢ A := by
    intro e he
    obtain ⟨f,_,rfl⟩ := Finset.mem_map.mp he
    exact Finset.mem_product.mpr ⟨f.1.property,f.2.property⟩
  have hE : n^(2:ℝ)/2 ≤ (E.card:ℝ) := by
    simpa [n,E, Real.rpow_two] using G.dense
  have hc : n^lam*n^(2-ε) ≤ n^(2-15*lam) := by
    rw [← Real.rpow_add hnpos]
    apply Real.rpow_le_rpow_of_exponent_le hn
    have hh : δ<ε := hδeps
    dsimp [lam]
    linarith
  have hGs : (Fintype.card ↥G.sumLabels:ℝ) ≤ n^(2-15*lam) := by
    rw [Fintype.card_coe]
    exact G.sumBudget.trans ((mul_le_mul hglab hbad.1 (Nat.cast_nonneg _) (by positivity)).trans hc)
  have hGp : (Fintype.card ↥G.prodLabels:ℝ) ≤ n^(2-15*lam) := by
    rw [Fintype.card_coe]
    exact G.prodBudget.trans ((mul_le_mul hglab hbad.2 (Nat.cast_nonneg _) (by positivity)).trans hc)
  have hSh (e f : ↥E) (h : G.sLab (edge f)=G.sLab (edge e)) :
      f.1.1+f.1.2=e.1.1+e.1.2 ∧ f.1.1-e.1.1∈H := by
    obtain ⟨ha,hf⟩ := G.sum_move (edge e) (edge f) h.symm
    rw [he1,he1,he2,he2] at ha
    rw [he1,he1] at hf
    refine ⟨ha.symm, Finset.mem_filter.mpr ⟨?_,?_⟩⟩
    · exact Finset.mem_image.mpr ⟨(e.1.1,f.1.1),
        Finset.mem_product.mpr ⟨(Finset.mem_product.mp (hEA e.property)).1,
          (Finset.mem_product.mp (hEA f.property)).1⟩,rfl⟩
    · exact (mul_le_mul_of_nonneg_right hgret (Nat.cast_nonneg _)).trans hf
  have hPr (e f : ↥E) (h : G.pLab (edge f)=G.pLab (edge e)) :
      f.1.1*f.1.2=e.1.1*e.1.2 ∧ f.1.1/e.1.1∈R := by
    obtain ⟨ha,hf⟩ := G.prod_move (edge e) (edge f) h.symm
    rw [he1,he1,he2,he2] at ha
    rw [he1,he1] at hf
    refine ⟨ha.symm, Finset.mem_filter.mpr ⟨?_,?_⟩⟩
    · exact Finset.mem_image.mpr ⟨(e.1.1,f.1.1),
        Finset.mem_product.mpr ⟨(Finset.mem_product.mp (hEA e.property)).1,
          (Finset.mem_product.mp (hEA f.property)).1⟩,rfl⟩
    · exact (mul_le_mul_of_nonneg_right hgret (Nat.cast_nonneg _)).trans hf
  have hIJ : 2*i≤J := calc
    _ ≤ 2*2^u := Nat.mul_le_mul_left 2 hi.le
    _ = 2^(u+1) := by rw [pow_succ, Nat.mul_comm]
    _ ≤ J := Nat.pow_le_pow_right (by decide) (Nat.succ_le_of_lt hu)
  have hJ (q : ℕ) (hq : q≤A.card^(2*i)) : (q:ℝ)≤n^(J:ℝ) := by
    have hu := hq.trans (Nat.pow_le_pow_right (Finset.card_pos.mpr hA) hIJ)
    rw [Real.rpow_natCast]
    dsimp [n]
    exact_mod_cast hu
  let N := ⌊n^(3*lam)⌋₊
  have hN : (N:ℝ)≤n^(3*lam) := Nat.floor_le (Real.rpow_nonneg hnpos.le _)
  have hNB : n ≤ ((N^B:ℕ):ℝ) := by simpa only [N,lam,δ,B,Nat.cast_pow] using hbound
  apply hno
  exact hG A E ↥G.prodLabels ↥G.sumLabels (fun e => G.pLab (edge e))
    (fun e => G.sLab (edge e)) H R G.H G.R N hApos le_rfl hEA hE hGp hGs
    hPr hSh (fun _ => ratioPalette_pos hApos) (fun _ => ratioPalette_inv hApos)
    (ratioPalette_one hApos hA hp) G.H_nonempty G.R_nonempty G.R_pos
    (hJ _ G.H_size) (hJ _ G.R_size)
    (fun _ h => (Finset.mem_filter.mp h).2) (fun _ h => (Finset.mem_filter.mp h).2)
    hN hNB

theorem integerTarget_of_affineCollision (h : CollisionEstimate) : IntegerTarget :=
  integerTarget_of_noJoint (noJoint_of_affineCollision h)

#print axioms noJoint_of_affineCollision
#print axioms integerTarget_of_affineCollision
end AffineCollision
