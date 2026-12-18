import SumProduct.AffineCollision.Slopes.NativePeakSelection
import SumProduct.AffineCollision.Slopes.PhysicalBias
import SumProduct.AffineCollision.Slopes.PhysicalEndgame
import SumProduct.AffineCollision.Slopes.PhysicalTupleDecoder

/-! The native arithmetic table and the *same* finite spectrum give a
literal contradiction. The fixed catalogue is filtered by genuine
triangular certificates, not by high amplitude at a frequency. -/

namespace AffineCollision.NativeSlopes

open Finset
open scoped BigOperators Classical
open Erdos52 Erdos52.Refine Erdos52.Sample Erdos52.Congruence
open AffineCollision.QiuV11.NativeTree AffineCollision.FiniteProbe
open AffineCollision.SlopesPhysicalCellEnergy AffineCollision.SlopesPhysicalTupleDecoder

noncomputable section

theorem candidate_pool_subsets {H : Table} {Δ : ℚ → Plane} {F : Finset ℚ}
    {d : ℕ} {s : ℝ} {a : ℕ × Finset ℚ}
    (ha : a ∈ candidatePool H Δ F d s) : a.2 ⊆ F := by
  obtain ⟨j,_,hj⟩ := Finset.mem_biUnion.mp ha
  obtain ⟨W,hW,rfl⟩ := Finset.mem_image.mp hj
  obtain ⟨X,hX,hWX⟩ := Finset.mem_biUnion.mp hW
  exact (pieces_subset hWX).trans (pieces_subset (Finset.mem_filter.mp hX).1)

theorem table_contradicts_finite_spectrum {n J k D M : ℕ} [NeZero M]
    (P : CalibratedNativeTable J k D) (hn₀ : P.N₀ ≤ n)
    (hD : 10 * ((J : ℝ) + 1) < (D : ℝ))
    {H : Table} {Δ : ℚ → Plane} {F Z : Finset ℚ}
    (hZ : Z.Nonempty) (hZp : Positive Z) (hZs : Z.card ≤ n^J)
    (hpop : ∀ i ∈ F, mulOverlap Z n tableTheta i)
    (hfit : ∀ i ∈ F, Fit Δ i)
    (hFlo : (n:ℝ)^(52/100:ℝ)/2 ≤ (F.card:ℝ))
    (hFhi : (F.card:ℝ) ≤ (n:ℝ)^(52/100:ℝ))
    (hb : H.Budget P.d n P.B tableA P.β)
    (hv : H.Valid Δ F P.d (2^(k+1)) P.C P.c)
    (hl : H.Limited Δ F P.d P.K)
    (hc : H.Cheap Δ F P.d ((n:ℝ)^(2/1000:ℝ)) ((n:ℝ)^P.ν))
    (hbranch : ∀ j < P.d, ((P.K^(H.block j).card : ℕ):ℝ) ≤ (n:ℝ)^(2/1000:ℝ))
    (hgap : (2 : ℝ) ≤ (n:ℝ)^(7/1000:ℝ))
    (hcut₁ : (4 : ℝ) ≤ (n:ℝ)^(99/100000:ℝ))
    (hcut₂ : (2 : ℝ) ≤ (n:ℝ)^(1/300000:ℝ))
    (hmoment : LowerPlanarMoment Δ F n k J tableEta)
    (hk : 100*(J+1) ≤ 2^k)
    (tag : ℚ → ZMod M) (σ : ZMod M → ℝ)
    (hσ : ∀ w, 0 ≤ σ w) (hσ₁ : ∑ w : ZMod M, σ w = 1)
    (hden : ∀ w, σ w ≤ (n:ℝ)^((J:ℕ):ℝ) * (M:ℝ)⁻¹)
    (hbias : ∀ x ∈ F, (n:ℝ)^(-3/300000:ℝ) ≤
      ∑ w : ZMod M, σ w * (phase (tag x) w).re)
    (hexact : ∀ l r : List ℚ, l.length ≤ D → r.length ≤ D →
      (∀ a ∈ l, a ∈ F) → (∀ a ∈ r, a ∈ F) →
      ((l.map tag).sum = (r.map tag).sum ↔ (l.map Δ).sum = (r.map Δ).sum)) : False := by
  obtain ⟨hn,hd,_,_,_⟩ := P.ready n hn₀
  let S := candidatePool H Δ F P.d ((n:ℝ)^(514/1000:ℝ))
  let B := ⌊(n:ℝ)^(1/10:ℝ)⌋₊
  let certificate (q : Fin D → (ℕ × Finset ℚ)) : Prop :=
    SlopesTriangularMass.triangular (0:Plane) (fun u i => u-Δ i) B
      ((List.ofFn q).map fun c => c.2.toList)
  let Q : Finset (Fin D → (ℕ × Finset ℚ)) :=
    (Finset.univ.image (fun (q : Fin D → S) i => (q i).val)).filter certificate
  have hQ (q : Fin D → (ℕ × Finset ℚ)) (hq : q ∈ Q) (i : Fin D) : q i ∈ S := by
    obtain ⟨w,_,rfl⟩ := Finset.mem_image.mp (Finset.mem_filter.mp hq).1
    exact (w i).property
  have hS : (S.card:ℝ) ≤ (n:ℝ)^(12/1000:ℝ) :=
    (candidate_pool_calibrated hn hFhi hl hd hbranch).trans
      (Real.rpow_le_rpow_of_exponent_le hn.le (by norm_num))
  have hF : F.Nonempty := Finset.card_pos.mp (Nat.cast_pos.mp
    ((by positivity : 0 < (n:ℝ)^(52/100:ℝ)/2).trans_le hFlo))
  obtain ⟨G,hmass,hG⟩ := SlopesPhysicalBias.calibrated_event F tag σ n hn
    hFlo hσ hσ₁ hbias hcut₁ hcut₂
  apply SlopesPhysicalEndgame.finite_endgame S Q Prod.snd tag Δ G σ n J B hn
    (by positivity) hD hQ hS _ (Nat.floor_le (by positivity)) _ _ hden _ hmass
  · intro c hm
    exact (Nat.cast_le.mpr (Finset.card_le_card (candidate_pool_subsets hm))).trans hFhi
  · intro q hq x y
    let l := List.ofFn (fun i => (x i).val)
    let r := List.ofFn (fun i => (y i).val)
    have hmem {a : (i : Fin D) → ↑((q i).2)} {b : ℚ}
        (ha : b ∈ List.ofFn fun i => (a i).val) : b ∈ F := by
      obtain ⟨i,rfl⟩ := List.mem_ofFn.mp ha
      exact candidate_pool_subsets (hQ q hq i) (a i).property
    have H := hexact l r (by simp [l]) (by simp [r])
      (fun a ha => hmem (a := x) ha) (fun a ha => hmem (a := y) ha)
    change weight tag l = weight tag r ↔ weight Δ l = weight Δ r at H
    simpa only [l,r,weight_ofFn,wordTag,physicalSum] using H
  · intro q hq t
    have H := tuple_fiber_le_ways Δ D (fun i => (q i).2) t
    have he : ((List.ofFn fun i => (q i).2).map Finset.toList) =
        ((List.ofFn q).map fun c => c.2.toList) := by
      simp [List.map_ofFn, Function.comp_def]
    rw [he] at H
    exact H.trans (by
      have ht := SlopesTriangularMass.fiberCap (0:Plane) (fun u i => u-Δ i)
        B ((List.ofFn q).map fun c => c.2.toList) (Finset.mem_filter.mp hq).2 t
      simpa using ht)
  · intro w hw
    let z := fun a => phase (tag a) w
    have hpass : (n:ℝ)^(519/1000:ℝ) ≤ signal z F := hG w hw
    obtain ⟨q,hq,hqpeak,hqcert⟩ := peak_select_actual_table P hn₀ hF hZ hZp
      hZs hpop hfit hb hv hl hc hbranch hgap hmoment hk z
      (fun a _ => (phase_norm (tag a) w).le) hpass
    let qS (i : Fin D) : S := ⟨q i,hq i⟩
    refine ⟨q,Finset.mem_filter.mpr ⟨Finset.mem_image.mpr ⟨qS,Finset.mem_univ _,rfl⟩,hqcert⟩,?_⟩
    intro i
    have hs : (n:ℝ)^(501/1000:ℝ) ≤ signal z (q i).2 :=
      (Real.rpow_le_rpow_of_exponent_le hn.le (by norm_num)).trans (hqpeak i)
    rw [Finset.univ_eq_attach, Finset.sum_attach (q i).2 (fun (a : ℚ) => phase (tag a) w)]
    exact hs

end
end AffineCollision.NativeSlopes

#print axioms AffineCollision.NativeSlopes.table_contradicts_finite_spectrum
