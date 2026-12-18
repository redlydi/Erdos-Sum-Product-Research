import SumProduct.AffineCollision.Slopes.Conditional
import Lean

/-! Inspect the checked transitive constants of the actual native proof,
not the upstream module's unrelated conditional final declarations. The
driver must genuinely pass through every local arithmetic/spectral seam
and may not use a finished external estimate or nonstandard axiom. -/
open Lean Elab Command


open AffineCollision Erdos52 Erdos52.Congruence
open scoped BigOperators

/-- Literal original fixed-m conclusion; no support or height promise and
no cross-row conditioning on the sampled words. -/
example (gp : CommonPrimeSupportGeneralPosition) (lc : LaurentCancellation) :
    ∀ m : ℕ, 0 < m →
      ∃ N₀ : ℕ, 1 ≤ N₀ ∧ ∀ N ≥ N₀, ∀ hN : 0 < N, ∀ X : SlopesLayout N,
        collision (uniformSlopeLaw hN) (slopesWord (m := m) X) <
          (N : ℝ) ^ (-(2 * (m : ℝ) / 300000)) :=
  NativeSlopes.slopesUniform_of_cover_laurent gp lc

example (N m : ℕ) (X : SlopesLayout N) (u : Fin m → (Fin N × Fin (N^2))) :
    slopesWord X u =
      ((∑ i, X.x (u i)), (∑ i, X.y (u i)), (∏ i, X.slope (u i).1)) := rfl

example (N : ℕ) (hN : 0 < N) (a : Fin N × Fin (N^2)) :
    (uniformSlopeLaw hN).mass a = ((N:ℝ)^3)⁻¹ := by
  change (Fintype.card (Fin N × Fin (N^2)) : ℝ)⁻¹ = _
  simp [Fintype.card_prod, pow_succ, mul_comm]

example (N m : ℕ) (hN : 0 < N) (X : SlopesLayout N) :
    collision (uniformSlopeLaw hN) (slopesWord (m := m) X) =
      ∑ u : Fin m → (Fin N × Fin (N^2)), ∑ v : Fin m → (Fin N × Fin (N^2)),
        if slopesWord X u = slopesWord X v then
          (∏ i, (uniformSlopeLaw hN).mass (u i)) *
          (∏ i, (uniformSlopeLaw hN).mass (v i))
        else 0 := by
  classical
  unfold collision
  apply Finset.sum_congr rfl
  intro u _
  apply Finset.sum_congr rfl
  intro v _
  by_cases he : slopesWord X u = slopesWord X v <;> simp [he, wordWeight]

namespace AffineCollision.UniformSlopesIndependentAudit

private def forbidden (n : Name) : Bool :=
  n.toString.startsWith "Erdos52." &&
    match n with
    | .str _ basename =>
      ["IntegerSumProduct", "integer_sum_product", "sum_product_", "erdos_52", "conditional_sum_product",
        "intersection_of_extraction", "fixed_difference_of_correlated",
        "IntersectionEstimate", "FixedDifferenceEstimate", "EstimateI", "EstimateII"].any
        (fun stem => basename.startsWith stem)
    | _ => false

private def standard (n : Name) : Bool :=
  n == `propext || n == `Classical.choice || n == `Quot.sound

private def scan (env : Environment) (root : Name) : CommandElabM (NameSet × Nat) := do
  let mut seen : NameSet := ({} : NameSet).insert root
  let mut todo : Array Name := #[root]
  let mut i : Nat := 0
  while i < todo.size do
    let n := todo[i]!
    i := i+1
    if forbidden n then
      throwError "forbidden sum–product / final Estimate dependency {n}"
    let some ci := env.checked.get.find? n | throwError "missing checked declaration {n}"
    match ci with
    | .axiomInfo _ =>
      unless standard n do throwError "nonstandard axiom {n}"
    | _ => pure ()
    let (fresh, pending) := ci.getUsedConstantsAsSet.foldl (fun (seen, todo) c =>
      if seen.contains c then (seen, todo) else (seen.insert c, todo.push c)) (seen, todo)
    seen := fresh
    todo := pending
  return (seen,todo.size)

set_option maxHeartbeats 0 in
run_cmd do
  let env ← getEnv
  for bad in [`Answer,
      `Review,
      `Problem] do
    if env.header.moduleNames.contains bad then throwError "forbidden import: {bad}"
  let top := `AffineCollision.NativeSlopes.slopesUniform_of_cover_laurent
  let roots := [top,
    `AffineCollision.NativeSlopes.physicalSpectrumData_of_uniform_collision_failure]
  for root in roots do
    let axioms ← Lean.collectAxioms root
    for a in axioms do
      unless standard a do throwError "nonstandard axiom {a}"
    let (seen,count) ← scan env root
    if root == top then
      for req in [`AffineCollision.NativeSlopes.no_actual_spectrum_eventually,
      `AffineCollision.NativeSlopes.physicalSpectrumData_of_uniform_collision_failure,
      `AffineCollision.actual_cyclic_spectral_secants,
      `AffineCollision.real_slopes_multiplier_palette,
      `AffineCollision.physical_selfCorr_of_cyclic_selected,
      `AffineCollision.SecantAdditiveNoise.physical_secant_palettes,
      `AffineCollision.SlopesPhysicalNames.reindexed_exact,
      `Erdos52.local_sampling,
      `Erdos52.Congruence.simultaneous_of_laurent,
      `Erdos52.Sample.has_fiber,
      `AffineCollision.QiuV11.relativeLimitedBlockSampling,
      `AffineCollision.NativeSlopes.native_congruence_select,
      `AffineCollision.NativeSlopes.ActualSpectrumData.prepare_table,
      `AffineCollision.NativeSlopes.lowerPlanarMoment_of_finiteSpectrum,
      `AffineCollision.NativeSlopes.peak_select_actual_table,
      `AffineCollision.SlopesPhysicalEndgame.finite_endgame] do
        unless seen.contains req do throwError "missing real proof dependency {req}"
    logInfo m!"{root}: {count} transitive constants; no final Estimate/ES dependencies or nonstandard axioms"

end AffineCollision.UniformSlopesIndependentAudit

