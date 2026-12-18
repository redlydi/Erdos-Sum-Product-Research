import ACNativeShiftsClosed

import Lean
open Lean Elab Command

namespace Dot3AC.QiuCheck
private def forbidden (n : Name) : Bool :=
  n.toString.startsWith "Erdos52." &&
    match n with
    | .str _ basename =>
      ["IntegerSumProduct", "integer_sum_product", "sum_product_", "erdos_52", "conditional_sum_product",
        "intersection_of_extraction", "fixed_difference_of_correlated",
        "IntersectionEstimate", "FixedDifferenceEstimate"].any (fun stem => basename.startsWith stem)
    | _ => false

private def scan (env : Environment) (root : Name) : CommandElabM (Nat × NameSet) := do
  let some rootInfo := env.find? root | throwError "missing audit root {root}"
  unless (rootInfo.value? (allowOpaque := true)).isSome do
    throwError "no actual proof body available for {root}"
  let mut seen : NameSet := ({} : NameSet).insert root
  let mut todo : Array Name := #[root]
  let mut i : Nat := 0
  while i < todo.size do
    let n := todo[i]!
    i := i+1
    if forbidden n then
      throwError "forbidden sum–product / final Estimate dependency {n}"
    let some ci := env.find? n | throwError "missing declaration {n}"
    match ci with
    | .axiomInfo _ =>
      unless n == `propext || n == `Classical.choice || n == `Quot.sound do
        throwError "nonstandard axiom {n}"
    | _ => pure ()
    let (seen', todo') := ci.getUsedConstantsAsSet.foldl (fun (seen, todo) c =>
      if seen.contains c then (seen, todo) else (seen.insert c, todo.push c)) (seen, todo)
    seen := seen'
    todo := todo'
  return (todo.size, seen)

set_option maxHeartbeats 0 in
run_cmd do
  let env ← getEnv
  if env.header.isModule then
    throwError "closed proof-body audit must load private proof bodies transitively"
  if env.header.moduleNames.contains `Answer || env.header.moduleNames.contains `Review then
    throwError "unexpected Answer/Review module"
  for root in [`Erdos52.Cover.covering, `qiuPhysicalShiftsClosed] do
    let (count, seen) ← scan env root
    if root == `qiuPhysicalShiftsClosed then
      for required in [`Erdos52.Cover.covering, `Erdos52.Record.monomial_count] do
        unless seen.contains required do
          throwError "expected proof-body dependency not traversed: {required}"
    logInfo m!"{root}: {count} transitive constants; no final Estimate/ES dependencies or nonstandard axioms"

end Dot3AC.QiuCheck

