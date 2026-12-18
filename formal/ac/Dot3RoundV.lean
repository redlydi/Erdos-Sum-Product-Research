import ESStatement
import ACJoin
import ActualWalkAdapter
import ActualWalkCensor
import ACWalkMargin
import ACAdaptiveSurvival
import ACGroupedKernel
import ACMultiplicityCounts
import ACNoiseRounding
import ACPhysicalShifts
import ACReturnBoards
import BadLayoutBranches
import Dot3ACParameters
import Dot3SmoothingActual

/-! Composition and scope checks. No global sparse-set-to-return-board
assertion is assumed as a parameter or introduced as an axiom. -/
#check Dot3AC.PhysicalShiftAssembly.shiftsUniformEventually_of_oneBlock
#check Dot3AC.exists_rational_calibrated_plan
#check Dot3AC.slopeBoard_of_scalar
#check Dot3AC.shiftBoard_of_scalar
#check Dot3Smoothing.actual_independent_half_budget
#check Dot3ES.integerTarget_of_positiveRational
#check Dot3AC.affineCollision_of_slopesUniform_oneBlock
#check Dot3AC.ActualWalk.survival_incompatible

#print axioms Dot3AC.PhysicalShiftAssembly.shiftsUniformEventually_of_oneBlock
#print axioms Dot3AC.exists_rational_calibrated_plan
#print axioms Dot3ES.integerTarget_of_positiveRational
