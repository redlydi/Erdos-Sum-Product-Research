import SumProduct.AffineCollision.Shifts.Physical
import SumProduct.AffineCollision.Shifts.Arithmetic

set_option linter.unusedSimpArgs false

namespace AffineCollision.PhysicalShifts.Monomialization

theorem exactArithmetic_is_physical_contract (B m : ℕ) :
    ExactArithmetic B m = AffineCollision.PhysicalShiftAssembly.OneBlockArithmetic B m := rfl

theorem physical_threshold_of_native (B m : ℕ) (hm : 0 < m)
    (native : NativeOneBlock (B+2) (8*(B+2)*m+2) (1/100000) 1) :
    AffineCollision.ShiftsUniformEventually B m :=
    AffineCollision.PhysicalShiftAssembly.shiftsUniformEventually_of_oneBlock B m hm
      (oneBlock_of_native B m native)

end AffineCollision.PhysicalShifts.Monomialization

#print axioms AffineCollision.PhysicalShifts.Monomialization.physical_threshold_of_native
