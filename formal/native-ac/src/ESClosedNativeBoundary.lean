import ESClosedNative
import ACClosedNativeBoundary

/-! The literal signed and positive integer conclusions. No AC,
Slopes, Shifts, or auxiliary arithmetic premise is allowed. -/

#dot3_guard_theorem Dot3AC.integer_sum_product_closed :
  ∀ ε : ℝ, 0 < ε → ∃ C : ℝ, 0 < C ∧
    ∀ A : Finset ℤ, A.Nonempty →
      C * (A.card : ℝ) ^ (2 - ε) ≤
        max ((((A ×ˢ A).image (fun p => p.1 + p.2)).card) : ℝ)
            ((((A ×ˢ A).image (fun p => p.1 * p.2)).card) : ℝ)

#dot3_guard_theorem Dot3AC.positive_integer_sum_product_closed :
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
  let signed := `Dot3AC.integer_sum_product_closed
  let positive := `Dot3AC.positive_integer_sum_product_closed
  for root in [signed,positive] do
    let (seen,count) ← Dot3AC.ClosedNativeAudit.scan env root
    for req in [`Dot3AC.integerTarget_of_affineCollision, `Dot3AC.affineCollision_closed,
        `Dot3AC.slopesUniform_closed, `qiuPhysicalShiftsClosed,
        `Erdos52.Cover.covering, `Erdos52.laurent_cancellation] do
      unless seen.contains req do throwError "missing prescribed provenance: {req}"
    if root == positive then
      unless seen.contains signed do throwError "positive theorem must restrict the stronger signed endpoint"
    logInfo m!"{root}: {count} transitive constants; only standard axioms, no final external estimate"

#print axioms Dot3AC.positive_integer_sum_product_closed
