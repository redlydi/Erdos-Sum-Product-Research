import SumProduct.Arithmetic.NativeSpectralStop
import SumProduct.Arithmetic.NativeCandidateBudget
import SumProduct.AffineCollision.Slopes.NativeDecoder
import SumProduct.AffineCollision.Slopes.NativeParameters

/-! From one large actual frequency to a triangular tuple of physical
cells in a single frequency-independent catalogue. All arithmetic
hypotheses are the checked native inputs, not an affine collision bound. -/

namespace AffineCollision.NativeSlopes

open Finset
open scoped BigOperators Classical
open Erdos52 Erdos52.Refine Erdos52.Sample Erdos52.Congruence
open AffineCollision.QiuV11.NativeTree

noncomputable section

theorem peak_select_actual_table {n J k D : ℕ} (P : CalibratedNativeTable J k D)
    (hn₀ : P.N₀ ≤ n) {H : Table} {Δ : ℚ → Plane} {F Z : Finset ℚ}
    (hF : F.Nonempty) (hZ : Z.Nonempty) (hZp : Positive Z) (hZs : Z.card ≤ n^J)
    (hpop : ∀ i ∈ F, mulOverlap Z n tableTheta i)
    (hfit : ∀ i ∈ F, Fit Δ i)
    (hb : H.Budget P.d n P.B tableA P.β)
    (hv : H.Valid Δ F P.d (2^(k+1)) P.C P.c)
    (hl : H.Limited Δ F P.d P.K)
    (hc : H.Cheap Δ F P.d ((n:ℝ)^(2/1000:ℝ)) ((n:ℝ)^P.ν))
    (hbranch : ∀ j < P.d, ((P.K^(H.block j).card : ℕ):ℝ) ≤ (n:ℝ)^(2/1000:ℝ))
    (hgap : (2 : ℝ) ≤ (n:ℝ)^(7/1000:ℝ))
    (hmoment : LowerPlanarMoment Δ F n k J tableEta)
    (hk : 100*(J+1) ≤ 2^k)
    (z : ℚ → ℂ) (hz : ∀ x ∈ F, ‖z x‖ ≤ 1)
    (hpeak : (n:ℝ)^(519/1000:ℝ) ≤ signal z F) :
    ∃ q : Fin D → (ℕ × Finset ℚ),
      (∀ i, q i ∈ candidatePool H Δ F P.d ((n:ℝ)^(514/1000:ℝ))) ∧
      (∀ i, (n:ℝ)^(503/1000:ℝ) ≤ signal z (q i).2) ∧
      SlopesTriangularMass.triangular (0:Plane) (fun u i => u-Δ i)
        ⌊(n:ℝ)^(1/10:ℝ)⌋₊ ((List.ofFn q).map fun c => c.2.toList) := by
  obtain ⟨hn,_,hν,hγ,hcount⟩ := P.ready n hn₀
  have hpF : Positive F := fun i hi => (hpop i hi).1
  obtain ⟨j,hj,X,hX,hXsig,hstop⟩ := calibrated_native_stop hv
    (Nat.succ_le_iff.mp P.hd) hn hF z hz hpeak
  obtain ⟨Ds,hDs,hDsSig,hDsCard⟩ := calibrated_native_children (γ := P.γ) hv hj hX hpF hfit
    hl hn (hbranch j hj) hgap z hXsig
    (fun Y hY => by rw [P.hγ]; exact (hstop Y hY).le)
  let pred (W : Finset ℚ) : Prop :=
    W ∈ blockCandidatePool H Δ F j ((n:ℝ)^(514/1000:ℝ)) ∧
      (n:ℝ)^(503/1000:ℝ) ≤ signal z W
  have hpieces (Y : Finset ℚ) (hY : Y ∈ Ds) :
      ∃ W ∈ exactCells H Δ j Y, pred W :=
    calibrated_native_exact_cell hv hj hX (hDs hY) hpF hfit hl hn (hbranch j hj)
      z (hDsSig Y hY) hXsig hz
  obtain ⟨A,hAX,hAcard,hAkey,hAinj,hAcells⟩ :=
    QiuV11.NativeTree.select_native_representatives hX Ds hDs pred hpieces
  have hw (r : ℚ) : ∃ W, r ∈ A → ∃ Y ∈ Ds, W ∈ exactCells H Δ j Y ∧ r ∈ W ∧ pred W := by
    by_cases hr : r ∈ A
    · obtain ⟨Y,hY,W,hW,hrW,hpred⟩ := hAcells r hr
      exact ⟨W,fun _ => ⟨Y,hY,hW,hrW,hpred⟩⟩
    · exact ⟨∅,fun h => False.elim (hr h)⟩
  choose W hW using hw
  have hWF (r : ℚ) (hr : r ∈ A) : W r ⊆ F := by
    obtain ⟨Y,hY,hWr,_,_⟩ := hW r hr
    exact (pieces_subset hWr).trans ((pieces_subset (hDs hY)).trans (pieces_subset hX))
  have hWserial (r : ℚ) (hr : r ∈ A) (i : ℚ) (hi : i ∈ W r) :
      H.serial Δ j i = H.serial Δ j r := by
    obtain ⟨Y,hY,hWr,hrW,_⟩ := hW r hr
    exact exact_members_serial hX (child_cell_is_parent_cell hv hj hX hpF hfit (hDs hY) hWr) hi hrW
  have hnum := exponent_margin (J := J) (a := tableA) (θ := tableTheta) (η := tableEta)
    (by norm_num [tableA]) (by norm_num [tableTheta]) (by norm_num [tableEta]) hk
  have hAcard' : (n:ℝ)^P.γ/2 ≤ (A.card:ℝ) := by rwa [hAcard]
  obtain ⟨rs,hlen,hrs,_,htri⟩ := native_congruence_select hv hb hcount hn hZ hZp
    hZs hpop hfit (hAX.trans (pieces_subset hX)) hj hAkey hAinj P.hν.le P.hsparse hc
    hν hγ hAcard' W hWF hWserial hnum hmoment
  subst D
  let q (i : Fin rs.length) := (j,W (rs.get i).1)
  have heq : ((List.ofFn q).map fun c => c.2.toList) =
      rs.map (fun er => (W er.1).toList) := by
    have hm : List.ofFn (fun i : Fin rs.length => (W (rs.get i).1).toList) =
        (List.ofFn rs.get).map (fun er => (W er.1).toList) := by
      rw [List.map_ofFn]
      rfl
    simpa [q, List.map_ofFn, Function.comp_def] using hm
  refine ⟨q,?_,?_,heq.symm ▸ htri⟩
  · intro i
    have hr := (hrs (rs.get i) (List.get_mem rs i)).1
    obtain ⟨_,_,_,_,hm⟩ := hW _ hr
    exact candidate_pool_mem hj hm.1
  · intro i
    have hr := (hrs (rs.get i) (List.get_mem rs i)).1
    obtain ⟨_,_,_,_,hm⟩ := hW _ hr
    exact hm.2

end
end AffineCollision.NativeSlopes

#print axioms AffineCollision.NativeSlopes.peak_select_actual_table
