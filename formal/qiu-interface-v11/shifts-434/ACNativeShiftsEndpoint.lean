import ACPhysicalShifts
import ACNativeShiftsArithmetic

set_option linter.unusedSimpArgs false

namespace Dot3AC.PhysicalShifts.Monomialization

theorem exactArithmetic_is_physical_contract (B m : ℕ) :
    ExactArithmetic B m = Dot3AC.PhysicalShiftAssembly.OneBlockArithmetic B m := rfl

theorem physical_threshold_of_native (B m : ℕ) (hm : 0 < m)
    (native : NativeOneBlock (B+2) (8*(B+2)*m+2) (1/100000) 1) :
    Dot3AC.ShiftsUniformEventually B m :=
    Dot3AC.PhysicalShiftAssembly.shiftsUniformEventually_of_oneBlock B m hm
      (oneBlock_of_native B m native)

end Dot3AC.PhysicalShifts.Monomialization

#print axioms Dot3AC.PhysicalShifts.Monomialization.physical_threshold_of_native
