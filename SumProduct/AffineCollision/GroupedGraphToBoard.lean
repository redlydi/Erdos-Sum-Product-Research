import SumProduct.AffineCollision.BinnedGraphWalk
import SumProduct.AffineCollision.BinnedInputScale
import SumProduct.AffineCollision.BinnedCalibration

/-! Composition from the actual original grouped physical graph to the
calibrated AC finite board. The prior smoothing step is an input: actual
edge retention, two actual group laws, and actual scalar move boards. -/
namespace AffineCollision.GroupedGraphToBoard
open Filter AffineCollision.BinnedInputScale AffineCollision.BinnedGraphWalk AffineCollision.BinnedReturn
open scoped BigOperators

theorem eventual_board_of_physical_groups (t k B J : ℕ) {lam gamma : ℝ}
    (hlam : 0 < lam) (hlam1 : lam ≤ 1) (ht : 1 ≤ (t:ℝ)*lam)
    (hgamma : 0 ≤ gamma) (hk : 4 ≤ k) (hdecay : 1 < 7*(k:ℝ)*lam) :
    ∀ᶠ n : ℝ in atTop,
      ∀ (A : Finset ℚ) (E : Finset (ℚ×ℚ)) (Gp Gs : Type)
      [Fintype Gp] [Fintype Gs] [DecidableEq Gp] [DecidableEq Gs]
      (labP : ↥E → Gp) (labS : ↥E → Gs)
      (H R Ts Zs : Finset ℚ) (N : ℕ),
      (∀ a ∈ A, 0 < a) → (A.card:ℝ) ≤ n → E ⊆ A ×ˢ A →
      n^(2:ℝ)/2 ≤ (E.card:ℝ) →
      (Fintype.card Gp:ℝ) ≤ n^(2-15*lam) → (Fintype.card Gs:ℝ) ≤ n^(2-15*lam) →
      (∀ e f : ↥E, labP f=labP e → f.val.1*f.val.2=e.val.1*e.val.2 ∧ f.val.1/e.val.1 ∈ R) →
      (∀ e f : ↥E, labS f=labS e → f.val.1+f.val.2=e.val.1+e.val.2 ∧ f.val.1-e.val.1 ∈ H) →
      (∀ r ∈ R, 0 < r) → (∀ r ∈ R, r⁻¹ ∈ R) → 1 ∈ R →
      Ts.Nonempty → Zs.Nonempty → (∀ z ∈ Zs, 0 < z) →
      (Ts.card:ℝ) ≤ n^(J:ℝ) → (Zs.card:ℝ) ≤ n^(J:ℝ) →
      (∀ h ∈ H, n^(-6*gamma)*Ts.card ≤ ((Ts.filter fun z => z+h ∈ Ts).card:ℝ)) →
      (∀ r ∈ R, n^(-6*gamma)*Zs.card ≤ ((Zs.filter fun z => z*r ∈ Zs).card:ℝ)) →
      (N:ℝ) ≤ n^(3*lam) → n ≤ ((N^B:ℕ):ℝ) →
      FiniteBoardAt B N (n^(-(6*((k+1:ℕ):ℝ)*gamma))) (n^(((k+1)*J:ℕ):ℝ)) := by
  let c : ℝ := 1/(4*((t+1:ℕ):ℝ))
  have hc : 0 < c := by dsimp [c]; positivity
  have hDens := eventual_positive_density (t+1) (by omega) lam hlam
  have hCalc := AffineCollision.BinnedMargin.eventual_margin k (c:=c) hlam hc hdecay
  filter_upwards [eventually_ge_atTop (1:ℝ),hDens,hCalc] with n hn hDense hMargin
  intro A E Gp Gs _ _ _ _ labP labS H R Ts Zs N hApos hAcard hEA hEcard
    hGp hGs hPlab hSlab hR hinv hOne hTs hZs hZpos hTsize hZsize hretH hretR hN hNB
  classical
  have hn0 : 0 < n := zero_lt_one.trans_le hn
  let D (i : Fin (t+1)) := GraphBinPrune.powerBin A R n lam i
  have hcover : ∀ e ∈ E, ∃ i, e.2 ∈ D i := by
    intro e he
    exact GraphBinPrune.power_bins_cover A R n lam t hn hlam.le ht hOne hAcard e.2
      (Finset.mem_product.mp (hEA he)).2
  let d := ⌈n^(1-lam)⌉₊
  let T := ⌈n^(14*lam)⌉₊
  have hd1 : 1 ≤ n^(1-lam) := calc
    1 = n^(0:ℝ) := (Real.rpow_zero n).symm
    _ ≤ _ := Real.rpow_le_rpow_of_exponent_le hn (sub_nonneg.mpr hlam1)
  have hT1 : 1 ≤ n^(14*lam) := by
    rw [← Real.rpow_zero n]
    exact Real.rpow_le_rpow_of_exponent_le hn (by positivity)
  have hdB := ceil_bounds hd1
  have hTB := ceil_bounds hT1
  have hd0 : 0 < d := by exact_mod_cast (zero_lt_one.trans_le (hd1.trans hdB.1))
  have hT0 : 0 < T := by exact_mod_cast (zero_lt_one.trans_le (hT1.trans hTB.1))
  obtain ⟨i,F,hFE,hFcount,hDmate,hdeg⟩ :=
    GraphBinPrune.prepare A E (t:=t+1) (by omega) D hcover
      (fun e he => (Finset.mem_product.mp (hEA he)).1) d
  let mu : ℝ := (i.val:ℝ)*lam
  have hmu : 0 ≤ mu := by dsimp [mu]; positivity
  have hDsub : D i ⊆ A := by intro y hy; exact (Finset.mem_filter.mp hy).1
  have hDpow : ∀ y ∈ D i,
      n^mu ≤ ((AffineCollision.Partner.ball A R y).card:ℝ) ∧
        ((AffineCollision.Partner.ball A R y).card:ℝ) ≤ n^(mu+lam) := by
    intro y hy
    obtain ⟨hl,hu⟩ := (Finset.mem_filter.mp hy).2
    exact ⟨hl,by simpa [mu,Nat.cast_succ,add_mul] using hu⟩
  have hFcard : c*n^(2:ℝ) ≤ (F.card:ℝ) := hDense E.card F.card A.card d hEcard
    (by exact_mod_cast hFcount) hAcard (Nat.cast_nonneg _) hdB.2
  have hFnonempty : F.Nonempty := Finset.card_pos.mp <| by
    exact_mod_cast (mul_pos hc (Real.rpow_pos_of_pos hn0 _)).trans_le hFcard
  let _ : Nonempty ↥F := by
    obtain ⟨f,hf⟩ := hFnonempty
    exact ⟨⟨f,hf⟩⟩
  have hDnonempty : (D i).Nonempty := by
    obtain ⟨f,hf⟩ := hFnonempty
    exact ⟨f.2,hDmate ⟨f,hf⟩⟩
  let L := ⌈n^mu⌉₊
  let U := ⌊n^(mu+lam)⌋₊
  have hL : ∀ y ∈ D i, L ≤ (AffineCollision.Partner.ball A R y).card :=
    fun y hy => Nat.ceil_le.mpr (hDpow y hy).1
  have hU : ∀ y ∈ D i, (AffineCollision.Partner.ball A R y).card ≤ U :=
    fun y hy => Nat.le_floor (hDpow y hy).2
  have hLsize : n^mu ≤ (L:ℝ) := Nat.le_ceil _
  have hUsize : (U:ℝ) ≤ n^(mu+lam) := Nat.floor_le (Real.rpow_nonneg hn0.le _)
  have hLpos : 1 ≤ L := by
    have hh : 1 ≤ n^mu := by
      rw [← Real.rpow_zero n]
      exact Real.rpow_le_rpow_of_exponent_le hn hmu
    exact_mod_cast hh.trans hLsize
  obtain ⟨b,hb,hbL,gauge,assign,hg,hnorm⟩ :=
    gauges_of_full_balls A R (D i) hDsub hDnonempty
      (fun y hy => hApos y (hDsub hy)) hOne (fun r hr => (hR r hr).ne')
      hinv L hL
  have hbpow : (b:ℝ) ≤ n^(1-mu) := palette_power_bound hn0 hLsize (Nat.cast_nonneg _)
    (by exact_mod_cast hbL) hAcard
  have hbA : b ≤ A.card := calc
    b = b*1 := (mul_one _).symm
    _ ≤ b*L := Nat.mul_le_mul_left _ hLpos
    _ ≤ _ := hbL
  have hbB : b ≤ N^B := by exact_mod_cast (show (b:ℝ) ≤ ((N^B:ℕ):ℝ) from
    (by exact_mod_cast hbA : (b:ℝ) ≤ (A.card:ℝ)).trans (hAcard.trans hNB))
  let X := ↥(GraphBinPrune.vertices F)
  let q : X → ℚ := Subtype.val
  let owner := GraphBinPrune.owner F
  let mate : ↥F → ℚ := GraphBinPrune.mate
  let en (e : ↥F) : ↥E := ⟨e.val,hFE e.property⟩
  have hXA : GraphBinPrune.vertices F ⊆ A := by
    intro x hx
    obtain ⟨e,he,rfl⟩ := Finset.mem_image.mp hx
    exact (Finset.mem_product.mp (hEA (hFE he))).1
  have hXsize : (Fintype.card X:ℝ) ≤ n := by
    have hh : (GraphBinPrune.vertices F).card ≤ A.card := Finset.card_le_card hXA
    change (Fintype.card ↥(GraphBinPrune.vertices F):ℝ) ≤ n
    rw [Fintype.card_coe]
    exact (by exact_mod_cast hh : ((GraphBinPrune.vertices F).card:ℝ) ≤ (A.card:ℝ)).trans hAcard
  have hq0 (x : X) : q x ≠ 0 := (hApos _ (hXA x.property)).ne'
  have hDsize : ((D i).card:ℝ) ≤ n :=
    (by exact_mod_cast Finset.card_le_card hDsub : ((D i).card:ℝ) ≤ (A.card:ℝ)).trans hAcard
  have hW := ratioWeight_sum A R (D i) hDsub (fun r hr => (hR r hr).ne')
    (fun z hz => (hApos z (hDsub hz)).ne') hinv d T U hU
  have hw0 : 0 ≤ ∑ r ∈ R, ratioWeight (D i) d T r :=
    Finset.sum_nonneg (fun r _ => ratioWeight_nonneg _ _ _ _)
  have hMargin' := hMargin N b d T F.card (Fintype.card Gp) (Fintype.card Gs)
    (D i).card U (∑ r ∈ R,ratioWeight (D i) d T r) (Fintype.card X) mu
    (Nat.cast_nonneg _) hN (Nat.cast_nonneg _) hbpow hdB.1 hTB.1 hTB.2 hFcard
    (Nat.cast_nonneg _) hGp (Nat.cast_nonneg _) hGs (Nat.cast_nonneg _) hDsize
    (Nat.cast_nonneg _) hUsize hw0 (by simpa only [Nat.cast_mul] using hW)
    (Nat.cast_nonneg _) hXsize
  have hlayouts := layouts_of_binned_graph owner (labP ∘ en) (labS ∘ en) q mate
    Subtype.coe_injective hq0 (GraphBinPrune.edge_inj F)
    (fun e f h => (hSlab (en e) (en f) h).1)
    (fun e f h => (hPlab (en e) (en f) h).1)
    H R (D i) hR (fun y hy => hApos y (hDsub hy)) hDmate
    (fun e f h => (hSlab (en e) (en f) h).2)
    (fun e f h => (hPlab (en e) (en f) h).2)
    N b T d k hT0 hd0 hdeg hb gauge hg assign
    (by simpa only [X,Nat.cast_mul,Nat.cast_pow,Nat.cast_ofNat,Fintype.card_coe] using hMargin')
  let p := n^(-6*gamma)
  have hp0 : 0 ≤ p := Real.rpow_nonneg hn0.le _
  have hp1 : p ≤ 1 := by
    rw [← Real.rpow_zero n]
    exact Real.rpow_le_rpow_of_exponent_le hn (by linarith)
  have hM : 1 ≤ n^(J:ℝ) := by
    rw [← Real.rpow_zero n]
    exact Real.rpow_le_rpow_of_exponent_le hn (Nat.cast_nonneg _)
  have hboards := boards_from_dichotomy H R (D i) Ts Zs hTs hZs hZpos
    (fun r hr => (hR r hr).ne') p hp0 hretH hretR gauge assign hnorm hlayouts
  exact finite_board_rescale n gamma hn0
    (finite_board_of_exact Ts Zs p (n^(J:ℝ)) hp0 hp1 hM hTsize hZsize hk hbB hboards)

#print axioms eventual_board_of_physical_groups
end AffineCollision.GroupedGraphToBoard

