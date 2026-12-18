import SumProduct.AffineCollision.SecantAdditiveNoise

set_option linter.style.haveILetI false

/-! The two fixed arithmetic palettes for the actual rational Slopes
coordinates. All bounds are about the original physical address law. -/

namespace AffineCollision.SecantAdditiveNoise

def slopeXProjection : SlopeGroup →+ ℚ where
  toFun := Prod.fst
  map_zero' := rfl
  map_add' _ _ := rfl

def slopeYProjection : SlopeGroup →+ ℚ where
  toFun := fun x => x.2.1
  map_zero' := rfl
  map_add' _ _ := rfl

theorem physical_two_palettes {N : ℕ} (hN : 0 < N) (X : SlopesLayout N) (j : ℕ) :
    ∃ U V : Finset ℚ, U.Nonempty ∧ V.Nonempty ∧ U.card = V.card ∧ U.card ≤ N^(6*j) ∧
      ∀ a b : Addr N (N^2),
        let c := selfCorr (uniformSlopeLaw hN) (slopeGroupLabel X) j
          (slopeGroupLabel X a - slopeGroupLabel X b)
        (c^2/2) * (U.card : ℝ) ≤ (returns U (X.x a - X.x b) : ℝ) ∧
          (c^2/2) * (V.card : ℝ) ≤ (returns V (X.y a - X.y b) : ℝ) := by
  letI : Nonempty (Addr N (N^2)) := ⟨(⟨0,hN⟩,⟨0,Nat.pow_pos hN⟩)⟩
  let L := slopeGroupLabel X
  obtain ⟨U, V, hU, hV, hUne, hVne, hret⟩ :=
    exists_two_palettes L j slopeXProjection slopeYProjection
  have hsize := UniformNoise.countEnergy_le L j
  have hbase : N * N^2 = N^3 := by ring
  have hcard : Fintype.card (Addr N (N^2))^(2*j) = N^(6*j) := by
    simp only [Addr, Fintype.card_prod, Fintype.card_fin, hbase, ← pow_mul]
    congr 1
    omega
  rw [hcard] at hsize
  refine ⟨U,V,hUne,hVne,hU.trans hV.symm,hU.trans_le hsize,?_⟩
  intro a b
  exact hret (L a - L b)

/-- One common additive palette for each coordinate of all selected same-row
physical secants. The threshold is the actual p²/32 spectral bias. -/
theorem physical_secant_palettes {N : ℕ} (hN : 0 < N) (X : SlopesLayout N)
    (j : ℕ) {p : ℝ} (hsmall : p^2 ≤ 1/2048) :
    ∃ U V : Finset ℚ, U.Nonempty ∧ V.Nonempty ∧ U.card = V.card ∧ U.card ≤ N^(6*j) ∧
      ∀ (r : Fin N) (i k : Fin (N^2)),
        p^2/32 ≤ selfCorr (uniformSlopeLaw hN) (slopeGroupLabel X) j
          (slopeGroupLabel X (r,i) - slopeGroupLabel X (r,k)) →
        p^6 * (U.card : ℝ) ≤ (returns U (X.x (r,i) - X.x (r,k)) : ℝ) ∧
          p^6 * (V.card : ℝ) ≤ (returns V (X.y (r,i) - X.y (r,k)) : ℝ) := by
  obtain ⟨U,V,hUne,hVne,hUV,hsize,hret⟩ := physical_two_palettes hN X j
  refine ⟨U,V,hUne,hVne,hUV,hsize,?_⟩
  intro r i k hc
  have hh := sixth_power_le_square_cost hsmall hc
  obtain ⟨hx,hy⟩ := hret (r,i) (r,k)
  exact ⟨(mul_le_mul_of_nonneg_right hh (Nat.cast_nonneg _)).trans hx,
    (mul_le_mul_of_nonneg_right hh (Nat.cast_nonneg _)).trans hy⟩

#print axioms physical_two_palettes
#print axioms physical_secant_palettes

end AffineCollision.SecantAdditiveNoise
