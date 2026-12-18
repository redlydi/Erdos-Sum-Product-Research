import SumProduct.AffineCollision.Slopes.PhysicalSpectrumDriver
import SumProduct.AffineCollision.Slopes.NativeDriver

/-! The exact original full-address Slopes endpoint in one Lean toolchain.
Its only arithmetic inputs are the named degree-one covering and Laurent
cancellation propositions; the separate pinned replay supplies their proofs. -/

namespace AffineCollision.NativeSlopes

open Filter Erdos52 Erdos52.Congruence

theorem slopesUniform_of_cover_laurent (gp : CommonPrimeSupportGeneralPosition)
    (lc : LaurentCancellation) (m : ℕ) (hm : 0 < m) :
    SlopesUniformEventually m := by
  let J := 20*(m+1)
  have hJ : 1 ≤ J := by dsimp [J]; omega
  obtain ⟨L, N₀, h₀⟩ := no_actual_spectrum_eventually gp lc J hJ
  obtain ⟨N₁, h₁⟩ := Filter.eventually_atTop.mp eventually_slopes_numeric_cutoffs
  refine ⟨N₀ + N₁ + 1, by omega, ?_⟩
  intro n hn hN X
  by_contra! hfail
  obtain ⟨M, hM, ⟨S⟩⟩ := physicalSpectrumData_of_uniform_collision_failure hm hN X L
    (h₁ n (by omega)) hfail
  exact (h₀ n (by omega) M hM).false S

end AffineCollision.NativeSlopes

#print axioms AffineCollision.NativeSlopes.slopesUniform_of_cover_laurent
