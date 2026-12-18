# Verified Lean 4.34.1 arithmetic specialization (Round VI)

Replay: import pinned `V9.olean` built from `jxzd123452/erdos-52-lean@67a22bf6cdb6f6bd178eb767e6d0948750d474d6` and Mathlib `d13f23b723b8a846827a245b89c10fc7d3f11612`. Use Lean 4.34.1 and this source order:
```
QiuFixedDifference
PhysicalShiftWalk
ACShiftNormalization
ACWalkMonomialization
ACWalkMonomialEquation
ACNativeShiftsArithmetic
ACNativeShiftsV9
```
Each listed file was compiled with `lean -DwarningAsError=true --root=. -o <module>.olean <module>.lean`, with this directory, the pinned upstream olean directory, and its Mathlib dependencies on `LEAN_PATH`. The two intermediate failed replays had Lean 4.34 API/linter errors; `verification-frozen.log` records only the successful final dispatch for each file. No `sorry` or `admit` is used. See `SHA256-verification.txt` for exactly the successful source digests.

**Verified endpoint:** `Dot3AC.PhysicalShifts.Monomialization.exactArithmetic_of_qiuCover` takes the genuine `Erdos52.CommonPrimeSupportGeneralPosition` hypothesis, instantiates actual `Erdos52.Record.monomial_count`, and proves the precise native `ExactArithmetic B m` contract of the physical Shifts walk. The premise is not a physical Shifts statement. The positive rational overlap is matched by an explicit cardinal identity, the exponent matrix and equality are fixed uniformly, every accepted raw word is nondegenerate in the exact finite subset sense of upstream, and the raw record is decoded from the arithmetic output. Neither the proof of either finished estimate nor an external ES theorem is invoked.

At the frozen checkpoint, the 4.34.1 adaptive noise/collision endpoint and an actual local import of upstream proof `Erdos52.Cover.covering` were not part of this verified replay. The native 4.19 proof of the endpoint from this numeric contract is separately verified.
