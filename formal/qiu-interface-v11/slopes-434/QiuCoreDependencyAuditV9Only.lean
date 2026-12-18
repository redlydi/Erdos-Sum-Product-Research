import V9
import Lean

theorem qiuCoreSimultaneous (gp : Erdos52.CommonPrimeSupportGeneralPosition)
    (hl : Erdos52.Congruence.LaurentCancellation) : Erdos52.Congruence.SimultaneousCongruences :=
  Erdos52.Congruence.simultaneous_of_laurent gp hl

open Lean Elab Command

namespace Dot3AC.QiuV11CoreAudit
private def forbidden (n : Name) : Bool :=
  n.toString.startsWith "Erdos52." &&
    match n with
    | .str _ basename =>
      ["IntegerSumProduct", "integer_sum_product", "sum_product_", "erdos_52", "conditional_sum_product",
        "intersection_of_extraction", "fixed_difference_of_correlated",
        "IntersectionEstimate", "FixedDifferenceEstimate"].any (fun stem => basename.startsWith stem)
    | _ => false

private def scan (env : Environment) (root : Name) : CommandElabM Nat := do
  let mut seen : NameSet := ({} : NameSet).insert root
  let mut todo : Array Name := #[root]
  let mut i : Nat := 0
  while i < todo.size do
    let n := todo[i]!
    i := i+1
    if forbidden n then
      throwError "forbidden sum–product / final Estimate dependency {n}"
    let some ci := env.checked.get.find? n | throwError "missing declaration {n}"
    match ci with
    | .axiomInfo _ =>
      unless n == `propext || n == `Classical.choice || n == `Quot.sound do
        throwError "nonstandard axiom {n}"
    | _ => pure ()
    let (seen', todo') := ci.getUsedConstantsAsSet.foldl (fun (seen, todo) c =>
      if seen.contains c then (seen, todo) else (seen.insert c, todo.push c)) (seen, todo)
    seen := seen'
    todo := todo'
  return todo.size

set_option maxHeartbeats 0 in
run_cmd do
  let env ← getEnv
  if env.header.moduleNames.contains `Answer || env.header.moduleNames.contains `Review ||
      env.header.moduleNames.contains `Problem then
    throwError "unexpected Answer/Review/Problem module"
  for root in [`Erdos52.Record.monomial_count, `Erdos52.block_sampling, `qiuCoreSimultaneous] do
    let axioms ← Lean.collectAxioms root
    for a in axioms do
      unless a == `propext || a == `Classical.choice || a == `Quot.sound do
        throwError "nonstandard axiom {a}"
    let count ← scan env root
    logInfo m!"{root}: {count} transitive constants; no final Estimate/ES dependencies or nonstandard axioms"

end Dot3AC.QiuV11CoreAudit

