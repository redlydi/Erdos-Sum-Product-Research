import Lean

/-! Inspect elaborated types and the actual transitive import table, rather than
trusting a theorem's printed name or text in the source. This is a scope and
reproducibility check, not a proof of an open endpoint. -/

namespace SumProduct.Audit

open Lean Elab Command Meta

private def rootName : Name → Name
  | .anonymous => .anonymous
  | n@(.str .anonymous _) => n
  | n@(.num .anonymous _) => n
  | .str p _ | .num p _ => rootName p

/-- Only the explicitly listed complete names (private project modules) or
roots (toolchain and separately pinned packages) may occur in the actual
transitive import table. An unlisted adapter cannot hide another import. -/
elab "#sum_product_guard_imports" "[" roots:ident,* "]" "[" locals:ident,* "]" : command => do
  let rootAllow := roots.getElems.map (·.getId)
  let exactAllow := locals.getElems.map (·.getId)
  let env ← getEnv
  for n in env.header.moduleNames do
    unless rootAllow.contains (rootName n) || exactAllow.contains n do
      throwError "SUM_PRODUCT_IMPORT_DENIED: module {n}"
  logInfo m!"SUM_PRODUCT_IMPORT_AUDIT {env.header.moduleNames.size} transitive modules"

/-- Require a kernel theorem of exactly the supplied type, including every
premise, and assert the standard transitive axiom allowlist. Use a fully
qualified declaration name, without namespace resolution aliases. -/
elab "#sum_product_guard_theorem" id:ident ":" ty:term : command => do
  let n := id.getId
  let env ← getEnv
  let some (.thmInfo info) := env.find? n
    | throwError "SUM_PRODUCT_THEOREM_MISSING: {n} is not a kernel theorem"
  Command.liftTermElabM do
    let expected ← Term.elabTerm ty (some (.sort .zero))
    Term.synthesizeSyntheticMVarsNoPostponing
    let expected ← instantiateMVars expected
    if expected.hasMVar then
      throwError "SUM_PRODUCT_UNRESOLVED_TYPE: {n}"
    if !(← withTransparency .all <| isDefEq info.type expected) then
      throwError "SUM_PRODUCT_THEOREM_TYPE: {n} has type {info.type}; expected {expected}"
  for a in ← Lean.collectAxioms n do
    unless a == `propext || a == `Classical.choice || a == `Quot.sound do
      throwError "SUM_PRODUCT_AXIOM_DENIED: {n} depends on {a}"
  logInfo m!"SUM_PRODUCT_THEOREM_AUDIT {n} (exact type; only standard axioms)"

end SumProduct.Audit
