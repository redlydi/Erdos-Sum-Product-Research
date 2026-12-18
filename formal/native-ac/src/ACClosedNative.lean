import SlopesUniformNative
import PrimeCover
import Laurent
import ACNativeShiftsClosed

/-! Native one-toolchain discharge of both original rational layouts.
Only the pinned arithmetic covering and cancellation lemmas are imported;
no finished external affine or sum–product estimate is consumed. -/

namespace Dot3AC

theorem slopesUniform_closed (m : ℕ) (hm : 0 < m) : SlopesUniformEventually m :=
  NativeSlopes.slopesUniform_of_cover_laurent
    Erdos52.Cover.covering Erdos52.laurent_cancellation m hm

theorem affineCollision_closed : AffineCollision := by
  apply affineCollision_of_allFixed
  intro B m _ hm
  exact fixedMomentAC_of_uniform (slopesUniform_closed m (by omega))
    (qiuPhysicalShiftsClosed B m (by omega))

end Dot3AC

#print axioms Dot3AC.slopesUniform_closed
#print axioms Dot3AC.affineCollision_closed
