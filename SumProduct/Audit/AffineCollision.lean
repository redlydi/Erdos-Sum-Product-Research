import SumProduct.AffineCollision.Main
import SumProduct.Audit.Guard
import Lean

/-! Literal theorem shapes and transitive mathematical provenance for
the native closed AC. This wrapper cannot accept Slopes, Shifts, or the
geometric auxiliaries as hypotheses. -/

open AffineCollision

#sum_product_guard_theorem AffineCollision.slopesUniform_closed :
  ∀ m : ℕ, 0 < m →
    ∃ N₀ : ℕ, 1 ≤ N₀ ∧ ∀ N ≥ N₀, ∀ hN : 0 < N, ∀ X : SlopesLayout N,
      collision (uniformSlopeLaw hN) (slopesWord (m := m) X) <
        (N : ℝ) ^ (-(2 * (m : ℝ) / 300000))

#sum_product_guard_theorem AffineCollision.shiftsUniform_closed :
  ∀ B m : ℕ, 0 < m →
    ∃ N₀ : ℕ, 1 ≤ N₀ ∧ ∀ N ≥ N₀, ∀ b : ℕ, b ≤ N ^ B →
      ∀ X : ShiftsLayout N b, ∃ row : Fin N,
        collision (uniformShiftBank X (Nat.zero_lt_of_lt row.isLt))
          (shiftsRowWord (m := m) X row) < (N : ℝ) ^ (-(2 * (m : ℝ) / 300000))

#sum_product_guard_theorem AffineCollision.affineCollision_closed :
  ∀ B : ℕ, 1 ≤ B → ∀ m₀ : ℕ, ∃ m : ℕ, 1 ≤ m ∧ m₀ ≤ m ∧
    ∃ N₀ : ℕ, 1 ≤ N₀ ∧ ∀ N ≥ N₀,
      (∀ X : SlopesLayout N, ∃ μ : Law (Addr N (N^2)),
        collision μ (slopesWord (m := m) X) < (N : ℝ) ^ (-(2 * (m : ℝ) / 300000))) ∧
      (∀ b : ℕ, b ≤ N ^ B → ∀ X : ShiftsLayout N b, ∃ μ : Law (ShiftAddr N b),
        collision μ (shiftsWord (m := m) X) < (N : ℝ) ^ (-(2 * (m : ℝ) / 300000)))

namespace AffineCollision.ClosedNativeAudit

open Lean Elab Command

private def forbidden (n : Name) : Bool :=
  n.toString.startsWith "Erdos52." &&
    match n with
    | .str _ b =>
      ["IntegerSumProduct", "integer_sum_product", "sum_product_", "erdos_52", "conditional_sum_product",
        "intersection_of_extraction", "fixed_difference_of_correlated",
        "IntersectionEstimate", "FixedDifferenceEstimate", "EstimateI", "EstimateII"].any
        (fun a => b.startsWith a)
    | _ => false

private def standard (n : Name) : Bool :=
  n == `propext || n == `Classical.choice || n == `Quot.sound

def scan (env : Environment) (root : Name) : CommandElabM (NameSet × Nat) := do
  let some rootInfo := env.checked.get.find? root | throwError "missing checked root {root}"
  unless (rootInfo.value? (allowOpaque := true)).isSome do
    throwError "no actual proof body available for {root}"
  let mut seen : NameSet := ({} : NameSet).insert root
  let mut todo : Array Name := #[root]
  let mut i : Nat := 0
  while i < todo.size do
    let n := todo[i]!
    i := i+1
    if forbidden n then throwError "forbidden external final estimate: {n}"
    let some ci := env.checked.get.find? n | throwError "missing checked constant {n}"
    match ci with
    | .axiomInfo _ => unless standard n do throwError "nonstandard axiom {n}"
    | _ => pure ()
    let (fresh, pending) := ci.getUsedConstantsAsSet.foldl (fun (seen, todo) c =>
      if seen.contains c then (seen, todo) else (seen.insert c, todo.push c)) (seen, todo)
    seen := fresh
    todo := pending
  return (seen,todo.size)

set_option maxHeartbeats 0 in
run_cmd do
  let env ← getEnv
  if env.header.isModule then throwError "audit must load private proof bodies"
  for bad in [`Answer, `Review, `Problem] do
    if env.header.moduleNames.contains bad then throwError "forbidden import: {bad}"
  let ac := `AffineCollision.affineCollision_closed
  for root in [`AffineCollision.slopesUniform_closed, `AffineCollision.shiftsUniform_closed, ac] do
    for a in ← Lean.collectAxioms root do
      unless standard a do throwError "nonstandard axiom {a}"
    let (seen,count) ← scan env root
    if root == ac then
      for req in [`Erdos52.Cover.covering, `Erdos52.laurent_cancellation,
          `Erdos52.Record.monomial_count, `AffineCollision.actual_cyclic_spectral_secants,
          `AffineCollision.NativeSlopes.physicalSpectrumData_of_uniform_collision_failure,
          `AffineCollision.NativeSlopes.table_contradicts_finite_spectrum,
          `AffineCollision.QiuV11.relativeLimitedBlockSampling, `AffineCollision.shiftsUniform_closed] do
        unless seen.contains req do throwError "missing prescribed provenance: {req}"
    logInfo m!"{root}: {count} transitive constants; only standard axioms, no final external estimate"

end AffineCollision.ClosedNativeAudit

#print axioms AffineCollision.affineCollision_closed
