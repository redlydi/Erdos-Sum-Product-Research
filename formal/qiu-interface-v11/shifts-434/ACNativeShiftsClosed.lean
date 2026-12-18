import PrimeCover
import ACNativeShiftsV9Endpoint

/-! Unconditional native physical Shifts, consuming only the checked
standalone common-prime-support covering result. -/

theorem qiuPhysicalShiftsClosed (B m : ℕ) (hm : 0 < m) :
    Dot3AC.ShiftsUniformEventually B m :=
  Dot3AC.PhysicalShifts.Monomialization.physical_threshold_of_qiuCover
    Erdos52.Cover.covering B m hm

#print axioms qiuPhysicalShiftsClosed
