import Std

/-! Local, unconditional kernels in Qiu §§3, 6, 7. Uses only Lean/Std.

For a histogram of nonnegative integer masses with positive total N, the
exponential of N times its entropy in natural units is N^N / ∏ m^m.
Our chain rule is the denominator-cleared identity, valid also for zero
leaves (0^0 = 1).  No claim of continuity or of the full binary inequality.
-/
namespace QiuEntropy

def selfPow (n : Nat) := n ^ n

inductive Record where
  | leaf : Nat → Record
  | fork : Record → Record → Record

namespace Record
def mass : Record → Nat
  | .leaf n => n
  | .fork l r => l.mass + r.mass

def leafPowers : Record → Nat
  | .leaf n => selfPow n
  | .fork l r => l.leafPowers * r.leafPowers

-- At a node of mass M split into parts A,B, the reach-weighted entropy
-- contributes a factor M^M / (A^A B^B).
def localNums : Record → Nat
  | .leaf _ => 1
  | .fork l r => selfPow (l.mass + r.mass) * l.localNums * r.localNums

def localDens : Record → Nat
  | .leaf _ => 1
  | .fork l r => (selfPow l.mass * selfPow r.mass) * l.localDens * r.localDens

/-- Chain rule for arbitrarily deep finite binary records of a rational
law, in exact exponentiated and denominator-cleared form. -/
theorem chain (t : Record) :
    t.localNums * t.leafPowers = selfPow t.mass * t.localDens := by
  induction t with
  | leaf n => simp [localNums, localDens, leafPowers, mass]
  | fork l r hl hr =>
    simp only [localNums, localDens, leafPowers, mass]
    calc
      _ = selfPow (l.mass + r.mass) * (l.localNums * l.leafPowers) *
          (r.localNums * r.leafPowers) := by ac_rfl
      _ = _ := by rw [hl, hr]; ac_rfl

end Record

/-- With joint atom counts (00,01,10,11)=(a,b,c,d), recording XOR first
splits the law into rows (a,d) and (b,c). The following is exactly the
unnormalized conditional entropy after XOR: it equals the sum of the two
reach-weighted binary entropies. Zero rows are permitted. -/
def xorRecord (a b c d : Nat) : Record :=
  .fork (.fork (.leaf a) (.leaf d)) (.fork (.leaf b) (.leaf c))

theorem xor_chain (a b c d : Nat) :
    (xorRecord a b c d).localNums *
        (selfPow a * selfPow b * selfPow c * selfPow d) =
      selfPow (a+d+(b+c)) * (xorRecord a b c d).localDens := by
  have h := Record.chain (xorRecord a b c d)
  simp only [xorRecord, Record.mass, Record.leafPowers] at h
  calc
    _ = _ := by rw [show selfPow a * selfPow b * selfPow c * selfPow d = (selfPow a * selfPow d) * (selfPow b * selfPow c) by ac_rfl]; exact h

/-- The nonuniform integer-bit read in §6.2: if x is a multiple of k, its
parity at this digit and the floor digit of z add mod 2 to the digit of x+z.
Valid for arbitrary signed valuations, e.g. negative z. -/
theorem signed_digit (x z k : Int) (hk : k ≠ 0) (hx : k ∣ x) :
    ((x + z)/k) % 2 = ((x/k)%2 + (z/k)%2) % 2 := by
  obtain ⟨q,rfl⟩ := hx
  rw [Int.mul_comm k q, Int.mul_add_ediv_right q z hk, Int.mul_ediv_cancel _ hk]
  exact Int.add_emod _ _ _

/-- The two sub-bits used to decode (U,V) after XOR: the both-one flag
and, only when XOR is one, the first bit. -/
def decodeBits (s together which : Bool) : Bool × Bool :=
  if s then (which, !which) else (together, together)

theorem xor_code (u v : Bool) :
    decodeBits (xor u v) (u && v) (u && xor u v) = (u, v) := by
  cases u <;> cases v <;> decide

end QiuEntropy

#print axioms QiuEntropy.Record.chain
#print axioms QiuEntropy.xor_chain
#print axioms QiuEntropy.signed_digit
#print axioms QiuEntropy.xor_code
