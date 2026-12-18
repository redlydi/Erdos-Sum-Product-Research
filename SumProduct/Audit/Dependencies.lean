import SumProduct.ErdosSzemeredi
import SumProduct.Audit.AffineCollision

/-! The literal signed and positive integer conclusions. No AC,
Slopes, Shifts, or auxiliary arithmetic premise is allowed. -/

#sum_product_guard_theorem SumProduct.erdos_szemeredi_integers :
  ∀ ε : ℝ, 0 < ε → ∃ C : ℝ, 0 < C ∧
    ∀ A : Finset ℤ, A.Nonempty →
      C * (A.card : ℝ) ^ (2 - ε) ≤
        max ((((A ×ˢ A).image (fun p => p.1 + p.2)).card) : ℝ)
            ((((A ×ˢ A).image (fun p => p.1 * p.2)).card) : ℝ)

#sum_product_guard_theorem SumProduct.erdos_szemeredi_positive_integers :
  ∀ ε : ℝ, 0 < ε → ∃ C : ℝ, 0 < C ∧
    ∀ A : Finset ℤ, A.Nonempty → (∀ a ∈ A, 0 < a) →
      C * (A.card : ℝ) ^ (2 - ε) ≤
        max ((((A ×ˢ A).image (fun p => p.1 + p.2)).card) : ℝ)
            ((((A ×ˢ A).image (fun p => p.1 * p.2)).card) : ℝ)

open Lean Elab Command in
set_option maxHeartbeats 0 in
run_cmd do
  let env ← getEnv
  if env.header.isModule then throwError "audit must load private proof bodies"
  for bad in [`Answer, `Review, `Problem] do
    if env.header.moduleNames.contains bad then throwError "forbidden import: {bad}"
  let signed := `SumProduct.erdos_szemeredi_integers
  let positive := `SumProduct.erdos_szemeredi_positive_integers
  for root in [signed,positive] do
    let (seen,count) ← AffineCollision.ClosedNativeAudit.scan env root
    for req in [`AffineCollision.integerTarget_of_affineCollision, `AffineCollision.affineCollision_closed,
        `AffineCollision.slopesUniform_closed, `AffineCollision.shiftsUniform_closed,
        `Erdos52.Cover.covering, `Erdos52.laurent_cancellation] do
      unless seen.contains req do throwError "missing prescribed provenance: {req}"
    if root == positive then
      unless seen.contains signed do throwError "positive theorem must restrict the stronger signed endpoint"
    logInfo m!"{root}: {count} transitive constants; only standard axioms, no final external estimate"

#print axioms SumProduct.erdos_szemeredi_positive_integers
