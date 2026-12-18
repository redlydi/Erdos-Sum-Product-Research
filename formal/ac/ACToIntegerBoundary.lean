import ACDependencyGuard
import ACToInteger
import ACNativeShiftsEndpoint

/-! Pins the public endpoints without supplying their genuine premises. -/
#dot3_guard_theorem Dot3AC.integerTarget_of_affineCollision :
  Dot3AC.AffineCollision → Dot3ES.IntegerTarget

#dot3_guard_theorem Dot3AC.noJoint_of_affineCollision :
  Dot3AC.AffineCollision → Dot3ES.PositiveRationalNoJoint

#print axioms Dot3AC.PhysicalShifts.Monomialization.physical_threshold_of_native
