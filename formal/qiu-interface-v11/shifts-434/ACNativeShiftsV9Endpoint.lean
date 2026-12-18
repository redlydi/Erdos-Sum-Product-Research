import ACNativeShiftsV9
import ACNativeShiftsEndpoint

set_option linter.unusedSimpArgs false

namespace Dot3AC.PhysicalShifts.Monomialization

theorem physical_threshold_of_qiuCover
    (gp : Erdos52.CommonPrimeSupportGeneralPosition) (B m : ℕ) (hm : 0 < m) :
    Dot3AC.ShiftsUniformEventually B m :=
  Dot3AC.PhysicalShiftAssembly.shiftsUniformEventually_of_oneBlock B m hm
    (exactArithmetic_of_qiuCover gp B m)

end Dot3AC.PhysicalShifts.Monomialization

#print axioms Dot3AC.PhysicalShifts.Monomialization.physical_threshold_of_qiuCover
