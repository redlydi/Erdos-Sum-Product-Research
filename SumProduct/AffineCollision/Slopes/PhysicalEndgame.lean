import SumProduct.AffineCollision.Slopes.PhysicalCellEnergy
import SumProduct.AffineCollision.Slopes.SpectralUnion

/-! A calibrated endgame on actual cell lists; it imports neither a Slopes
estimate nor an abstract arithmetic oracle. The ordered fibre bound is
supplied at the exact physical planar sum computed from the cell members. -/

namespace AffineCollision.SlopesPhysicalEndgame

open scoped BigOperators
open AffineCollision.FiniteProbe AffineCollision.SlopesPhysicalCellEnergy AffineCollision.SlopesSpectralUnion

variable {M : ℕ} [NeZero M] {C X : Type*}

theorem catalogue_power {d : ℕ} (S : Finset C) (Q : Finset (Fin d → C))
    (hQ : ∀ q ∈ Q, ∀ i, q i ∈ S) : Q.card ≤ S.card ^ d := by
  classical
  let f (q : Q) (i : Fin d) : S := ⟨q.val i, hQ q.val q.property i⟩
  have hf : Function.Injective f := by
    intro x y he
    apply Subtype.ext
    funext i
    exact congrArg Subtype.val (congrFun he i)
  simpa [Fintype.card_pi] using Fintype.card_le_of_injective f hf

theorem finite_endgame {d : ℕ} (S : Finset C) (Q : Finset (Fin d → C))
    (cells : C → Finset X) (v : X → ZMod M) (u : X → ℚ × ℚ)
    (G : Finset (ZMod M)) (σ : ZMod M → ℝ)
    (N J : ℝ) (B : ℕ)
    (hN : 1 < N) (hJ : 0 ≤ J) (hd : 10 * (J + 1) < (d : ℝ))
    (hQ : ∀ q ∈ Q, ∀ i, q i ∈ S)
    (hS : (S.card : ℝ) ≤ N ^ (12/1000 : ℝ))
    (hc : ∀ c ∈ S, ((cells c).card : ℝ) ≤ N ^ (52/100 : ℝ))
    (hB : (B : ℝ) ≤ N ^ (1/10 : ℝ))
    (hexact : ∀ q ∈ Q, ∀ (x y : ∀ i, ↑(cells (q i))),
      wordTag (fun i (z : ↑(cells (q i))) => v z.val) x =
        wordTag (fun i (z : ↑(cells (q i))) => v z.val) y ↔
      physicalSum (fun i (z : ↑(cells (q i))) => u z.val) x =
        physicalSum (fun i (z : ↑(cells (q i))) => u z.val) y)
    (hcap : ∀ q ∈ Q, ∀ t : ℚ × ℚ,
      ((Finset.univ : Finset (∀ i, ↑(cells (q i)))).filter
        (fun x => physicalSum (fun i (z : ↑(cells (q i))) => u z.val) x = t)).card ≤ B^d)
    (hdensity : ∀ w, σ w ≤ N ^ J * (M : ℝ)⁻¹)
    (hcover : ∀ w ∈ G, ∃ q ∈ Q, ∀ i,
      N ^ (501 / 1000 : ℝ) ≤ ‖∑ z : ↑(cells (q i)), phase (v z.val) w‖)
    (hmass : N ^ (-4 / 300000 : ℝ) ≤ ∑ w ∈ G, σ w) : False := by
  classical
  let v' (q : Fin d → C) (i : Fin d) (z : ↑(cells (q i))) := v z.val
  let u' (q : Fin d → C) (i : Fin d) (z : ↑(cells (q i))) := u z.val
  have hn := zero_lt_one.trans hN
  have hqcard : (Q.card : ℝ) ≤ N ^ ((12 / 1000 : ℝ) * d) := by
    rw [Real.rpow_mul_natCast hn.le]
    exact (by exact_mod_cast catalogue_power S Q hQ : (Q.card : ℝ) ≤ (S.card : ℝ)^d).trans
      (pow_le_pow_left₀ (by positivity) hS _)
  apply calibrated_frequency_contradiction Finset.univ G Q (fun _ => (M : ℝ)⁻¹)
    σ (fun q => score (v' q)) N J d hN hJ hd (Finset.subset_univ G)
    (fun _ _ => by positivity) (fun _ _ _ _ => Finset.prod_nonneg (fun _ _ => sq_nonneg _))
    (fun w _ => hdensity w) _ _ hqcard hmass
  · intro w hw
    obtain ⟨q, hq, hv⟩ := hcover w hw
    refine ⟨q, hq, ?_⟩
    have hh : N ^ (1002/1000 : ℝ) = (N ^ (501/1000 : ℝ))^2 := by
      rw [← Real.rpow_mul_natCast hn.le]
      congr 1; norm_num
    rw [Real.rpow_mul_natCast hn.le, hh]
    calc
      _ = ∏ _i : Fin d, (N ^ (501 / 1000 : ℝ))^2 := by simp
      _ ≤ _ := Finset.prod_le_prod₀ (fun _ _ => sq_nonneg _)
        (fun i _ => pow_le_pow_left₀ (by positivity) (hv i) _)
  · intro q hq
    have hh := finite_average_le_actual_fibers (v' q) (u' q) (hexact q hq)
      (B^d) (hcap q hq)
    rw [← Finset.mul_sum]
    refine hh.trans ?_
    have hprod : (∏ i : Fin d, (Fintype.card ↑(cells (q i)) : ℝ)) ≤
        (N ^ (52/100 : ℝ))^d := by
      calc
        _ ≤ ∏ _i : Fin d, N ^ (52/100 : ℝ) :=
          Finset.prod_le_prod₀ (fun _ _ => by positivity)
            (fun i _ => by simpa using hc (q i) (hQ q hq i))
        _ = _ := by simp
    have hb' : ((B^d : ℕ) : ℝ) ≤ (N ^ (1/10 : ℝ))^d := by
      rw [Nat.cast_pow]
      exact pow_le_pow_left₀ (by positivity) hB _
    calc
      _ ≤ (N ^ (52/100 : ℝ))^d * (N ^ (1/10 : ℝ))^d :=
        mul_le_mul hprod hb' (by positivity) (by positivity)
      _ = _ := by
        rw [← mul_pow, ← Real.rpow_add hn, ← Real.rpow_mul_natCast hn.le]
        congr 1; ring

end AffineCollision.SlopesPhysicalEndgame

#print axioms AffineCollision.SlopesPhysicalEndgame.catalogue_power
#print axioms AffineCollision.SlopesPhysicalEndgame.finite_endgame
