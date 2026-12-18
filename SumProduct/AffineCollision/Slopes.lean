import SumProduct.AffineCollision.Slopes.Conditional
import PrimeCover
import Laurent

/-! The unconditional uniform collision estimate for the original Slopes layout. -/

namespace AffineCollision

theorem slopesUniform_closed (m : ℕ) (hm : 0 < m) : SlopesUniformEventually m :=
  NativeSlopes.slopesUniform_of_cover_laurent
    Erdos52.Cover.covering Erdos52.laurent_cancellation m hm

end AffineCollision

#print axioms AffineCollision.slopesUniform_closed
