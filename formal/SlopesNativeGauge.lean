import Std
/-! Integer algebra behind the native-donor gauge obstruction.
    In the rational application multiply the three slopes by a common
    positive denominator; the scalar valuation coordinates are integers. -/
namespace Dot3NativeGauge

private theorem weighted_elimination (a b c u v w : Int) :
    (a * ((b-c)*u+(c-a)*v+(a-b)*w) -
       (a*(b-c)*u+b*(c-a)*v+c*(a-b)*w)) =
    (a-b)*(c-a)*(v-w) := by
  simp only [Int.mul_sub, Int.sub_mul, Int.mul_add, Int.add_mul,
    Int.mul_assoc, Int.mul_left_comm, Int.mul_comm]
  omega

private theorem first_elimination (a b c u w : Int) :
    (b-c)*u+(c-a)*w+(a-b)*w = (b-c)*(u-w) := by
  simp only [Int.mul_sub, Int.sub_mul]
  omega

/-- Each valuation coordinate is constant if both independent normal-weighted
    linear forms vanish. This is the one-coordinate rank-two calculation. -/
theorem three_native_equations (a b c u v w : Int)
    (hab : a ≠ b) (hac : a ≠ c) (hbc : b ≠ c)
    (h0 : (b-c)*u+(c-a)*v+(a-b)*w = 0)
    (h1 : a*(b-c)*u+b*(c-a)*v+c*(a-b)*w = 0) :
    u = v ∧ v = w := by
  have hab' : a-b ≠ 0 := by omega
  have hac' : c-a ≠ 0 := by omega
  have hbc' : b-c ≠ 0 := by omega
  have hm : (a-b)*(c-a)*(v-w) = 0 := by
    rw [← weighted_elimination, h0, h1]
    simp
  have hprod : (a-b)*(c-a) ≠ 0 := by
    intro hz
    exact (Int.mul_eq_zero.mp hz).elim hab' hac'
  have hvw : v=w := by
    have hz := (Int.mul_eq_zero.mp hm).resolve_left hprod
    omega
  have hm' : (b-c)*(u-w) = 0 := by
    rw [← first_elimination a, ← hvw]
    simpa [hvw] using h0
  have huw : u=w := by
    have hz := (Int.mul_eq_zero.mp hm').resolve_left hbc'
    omega
  exact ⟨huw.trans hvw.symm, hvw⟩

/-- Adding a common shift at equal lengths and the same linear readout of the
    product valuations preserves and reflects balance in both planar coordinates. -/
theorem balanced_gauge_iff (x y x' y' n n' w z lx ly lx' ly' : Int)
    (hn : n = n') (hlx : lx = lx') (hly : ly = ly') :
    ((x+n*w+lx = x'+n'*w+lx') ∧
     (y+n*z+ly = y'+n'*z+ly')) ↔ (x = x' ∧ y = y') := by
  subst n'
  subst lx'
  subst ly'
  constructor
  · intro h
    exact ⟨by have hx := h.1; omega, by have hy := h.2; omega⟩
  · intro h
    rw [h.1, h.2]
    exact ⟨rfl, rfl⟩

#print axioms three_native_equations
#print axioms balanced_gauge_iff
end Dot3NativeGauge
