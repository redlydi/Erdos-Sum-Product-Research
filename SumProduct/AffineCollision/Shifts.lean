import PrimeCover
import SumProduct.AffineCollision.Shifts.V9Endpoint

/-! Unconditional native physical Shifts, consuming only the checked
standalone common-prime-support covering result. -/

theorem AffineCollision.shiftsUniform_closed (B m : ℕ) (hm : 0 < m) :
    AffineCollision.ShiftsUniformEventually B m :=
  AffineCollision.PhysicalShifts.Monomialization.physical_threshold_of_qiuCover
    Erdos52.Cover.covering B m hm

#print axioms AffineCollision.shiftsUniform_closed
