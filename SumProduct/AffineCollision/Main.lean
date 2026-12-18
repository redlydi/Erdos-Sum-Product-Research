import SumProduct.AffineCollision.Slopes
import SumProduct.AffineCollision.Shifts

/-! Native one-toolchain discharge of both original rational layouts.
Only the pinned arithmetic covering and cancellation lemmas are imported;
no finished external affine or sum–product estimate is consumed. -/

namespace AffineCollision

theorem affineCollision_closed : CollisionEstimate := by
  apply affineCollision_of_allFixed
  intro B m _ hm
  exact fixedMomentAC_of_uniform (slopesUniform_closed m (by omega))
    (AffineCollision.shiftsUniform_closed B m (by omega))

end AffineCollision

#print axioms AffineCollision.affineCollision_closed
