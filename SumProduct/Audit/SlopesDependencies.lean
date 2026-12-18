import SumProduct.AffineCollision.Slopes.NativeDriver
import Lean

/-! Inspect the checked transitive constants of the actual native proof,
not the upstream module's unrelated conditional final declarations. The
driver must genuinely pass through every local arithmetic/spectral seam
and may not use a finished external estimate or nonstandard axiom. -/
open Lean Elab Command

namespace AffineCollision.NativeSlopesAudit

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
  let top := `AffineCollision.NativeSlopes.no_actual_spectrum_eventually
  let roots := [top,
    `AffineCollision.NativeSlopes.ActualSpectrumData.prepare_table,
      `AffineCollision.NativeSlopes.native_congruence_select,
      `AffineCollision.NativeSlopes.table_contradicts_finite_spectrum]
  for root in roots do
    let axioms ← Lean.collectAxioms root
    for a in axioms do
      unless standard a do throwError "nonstandard axiom {a}"
    let (seen,count) ← scan env root
    if root == top then
      for req in [`Erdos52.local_sampling,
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

end AffineCollision.NativeSlopesAudit

