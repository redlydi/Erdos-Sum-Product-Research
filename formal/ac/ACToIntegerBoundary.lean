import ACDependencyGuard
import ACToInteger
import ACNativeShiftsEndpoint

/-! Pins the public endpoints without supplying their genuine premises. -/
#dot3_guard_imports [Init, Lean, Std, Mathlib, Aesop, Batteries, Cli, ImportGraph,
  LeanSearchClient, Plausible, ProofWidgets, Qq]
  [ACAdaptiveSurvival, ACBinnedCalibration, ACBinnedGraphWalk, ACBinnedInputScale,
   ACBinnedMargin, ACBinnedReturn, ACCollisionGroup, ACConvolutionRatio, ACDefinitions,
   ACDependencyGuard, ACDoubledCountLaw, ACGraphBinPrune, ACGroupedGraphToBoard,
   ACGroupedKernel, ACLawTransport, ACMultiplicityCounts, ACMultiplicityLift,
   ACNativeShiftsArithmetic, ACNativeShiftsEndpoint, ACNoiseProduct, ACNoiseWords,
   ACPhysicalShifts, ACReturnBoards, ACShiftMargin, ACShiftNormalization, ACShiftRow,
   ACSmoothingCalibration, ACToInteger, ACUniformGraphWalk, ACUniformNoise, ACWalkMargin,
   ACWalkMonomialEquation, ACWalkMonomialization, ACWordConvolution, ActualWalkAdapter,
   ActualWalkCensor, ActualWalkMain, BadLayoutBranches, CommonMoves, CommonMovesAtom,
   CommonMovesKernel, CommonMovesPath, CommonMovesWord, Dot3ACAdapter, Dot3ACParameters,
   Dot3ACScale, Dot3FixedMoment, Dot3FixedMomentReal, Dot3GaugeBudget,
   Dot3PhysicalReturn, Dot3SmoothingActual, Dot3SmoothingFiniteIncrement,
   Dot3SmoothingGlue, Dot3SmoothingGroupMoves, Dot3SmoothingIIDGlue,
   Dot3SmoothingIIDWords, Dot3SmoothingPosterior, Dot3SmoothingRationalGraph,
   Dot3SmoothingUniform, ESStatement, LayoutACBridge, LayoutExtraction,
   PhysicalShiftWalk, QiuFixedDifference, RationalWalkConstraints, RealWalkBounds]

#dot3_guard_theorem Dot3AC.integerTarget_of_affineCollision :
  Dot3AC.AffineCollision → Dot3ES.IntegerTarget

#dot3_guard_theorem Dot3AC.noJoint_of_affineCollision :
  Dot3AC.AffineCollision → Dot3ES.PositiveRationalNoJoint

#dot3_guard_theorem Dot3AC.PhysicalShifts.Monomialization.physical_threshold_of_native :
  ∀ B m : ℕ, 0 < m →
    Dot3AC.PhysicalShifts.Monomialization.NativeOneBlock
      (B+2) (8*(B+2)*m+2) (1/100000) 1 →
    Dot3AC.ShiftsUniformEventually B m

