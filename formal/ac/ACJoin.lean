import ACLawTransport
import ACPhysicalShifts

namespace Dot3AC
open PhysicalShiftAssembly

/-- Exact rendezvous for Dot‑1: a theorem for the true uniform Slopes law,
and the standalone external one-block arithmetic theorem give the original AC. -/
theorem affineCollision_of_slopesUniform_oneBlock
    (slopes : ∀ m : ℕ, 1 ≤ m → SlopesUniformEventually m)
    (arith : ∀ B m : ℕ, 1 ≤ B → 1 ≤ m → OneBlockArithmetic B m) :
    AffineCollision := by
  apply affineCollision_of_allFixed
  intro B m hB hm
  exact fixedMomentAC_of_uniform (slopes m hm)
    (shiftsUniformEventually_of_oneBlock B m hm (arith B m hB hm))

#print axioms affineCollision_of_slopesUniform_oneBlock
end Dot3AC
