import SumProduct.AffineCollision.Shifts.V9
import SumProduct.AffineCollision.Shifts.Endpoint

set_option linter.unusedSimpArgs false

namespace AffineCollision.PhysicalShifts.Monomialization

theorem physical_threshold_of_qiuCover
    (gp : Erdos52.CommonPrimeSupportGeneralPosition) (B m : ℕ) (hm : 0 < m) :
    AffineCollision.ShiftsUniformEventually B m :=
  AffineCollision.PhysicalShiftAssembly.shiftsUniformEventually_of_oneBlock B m hm
    (exactArithmetic_of_qiuCover gp B m)

end AffineCollision.PhysicalShifts.Monomialization

#print axioms AffineCollision.PhysicalShifts.Monomialization.physical_threshold_of_qiuCover
