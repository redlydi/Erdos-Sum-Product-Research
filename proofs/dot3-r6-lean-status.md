# Round VI: Lean integration and explicit remaining proof obligations

**The implication from the exact original AC to the integer Erdős–Szemerédi statement is now Lean-checked; the unconditional end-to-end proof is still open.** The [paper route](dot3-r4-full-ac-dependency-audit.md) proves the stated integer bound from named standalone arithmetic theorems, not Qiu's finished Estimates I/II or a finished external ES theorem. This round preserves the earlier conditional Lean statements and adds checked pieces. An explicit theorem premise and a custom axiom are different, but a theorem with such a premise is not evidence that the premise has been discharged.

Six GPT‑6.2 Astra agents at Ultra were reactivated in isolated workspaces to work on Slopes, Shifts, v11 arithmetic, grouped graph reduction, actual iid smoothing, and adversarial audit. Branch comparison read the original [Astra 6.3 chain](https://github.com/redlydi/Erdos-Sum-Product-Research/tree/c244458c0505916c423fe8b08de74fb1d5147192), Dot‑3 Round V at `0de801b7`, Dot‑1 at `df875dd9` (common spectrum on the measured-character interface), Dot‑2 at `cfa8c2ab` (finite Shifts and local re-gauging, not a substitute for the original target), Astra breakthrough and Grok at `17974561`, and the ten cursor heads. Only the assigned Dot‑3 branch is written.

| Link | Verified progress | Open interface |
|---|---|---|
| Rational Slopes | `ACPhysicalProbe` uses torsion-freeness of positive rational units, the integer span of the actual finite input, and finite cyclic separation preserving collisions at bounded lengths. `ACFiniteFourierMass` proves exact weighted finite Plancherel across different cells. `SlopesBlock*` implement the v11 block code and catalogue, p-adic additive quotient homomorphisms, triangular selection and decoding of actual cell lists; `SlopesNormalizedCongruence` proves the normalization at a successful prime from true opposite-coordinate equality. `SlopesFiberMargin` verifies the numerical fiber cutoff from the exact inequality. | Combine v11 table and congruence with the real retained spectral cells and derive the fiber hypothesis of the decoder. Finish the full uniform Slopes endpoint with arithmetic in one environment. The finite cyclic word test is not a construction of the whole conditional spectrum and valuation filter. |
| Physical Shifts | `ACWalkMonomialization` gives one fixed exponent matrix, `ACWalkMonomialEquation` gives the exact fixed-coefficient nondegenerate equation, and `ACNativeShiftsEndpoint` proves the physical endpoint from the exact v11-shaped one-block statement. | The [separate native 4.34 replay](../formal/qiu-interface-v11/shifts-434/MANIFEST-full.md) now checks the entire physical endpoint directly against the actual upstream monomial-count declaration, with only the exact covering proposition as a premise. The CI step linking that premise to `PrimeCover.covering` has not been reported as successful at the time of this note. Build objects from different toolchains were never combined. |
| Qiu v11 auxiliaries | In Lean 4.34.1, [ExactV9Interface](../formal/qiu-interface-v11/README.md) compiled on actual pinned V9, not mocks. Monomial count, one-record count and signed weighted congruences were audited with covering/cancellation explicitly stated where needed. A separate [arithmetic-only core replay](../formal/qiu-v11/README.md) was launched for covering, the Jacobian bound, cancellation and related declarations; its status is separate. | Verify the actual standalone core proof replay and consume the inputs. Exact interface replay with explicit geometric premises does not discharge those premises. |
| Exact AC | Original laws, physical multiplicities, strict thresholds and common fixed m remain unchanged. The earlier conditional `ACJoin` is the approved rendezvous for Slopes and Shifts, not a new unconditional theorem. | Supply both discharged theorems, including the still-open uniform Slopes endpoint. |
| AC → integer theorem | `Dot3SmoothingIIDGlue` now assembles exact dyadic and prefix identities on actual iid ordered pairs, selects one common physical past/context and shared retained edges, and constructs both sparse counted covers. `ACUniformGraphWalk`, `ACGraphBinPrune`, `ACBinnedMargin`, `ACBinnedGraphWalk` and `ACBinnedReturn` implement actual stationary loss/counting, bin and row pruning, strict walk calibration, the genuine-layout dichotomy and return-board construction with provenance from a retained physical graph. Earlier modules retain the all-m collision obstruction, parameter selection, and signed-integer endpoint. | `ACToInteger` now connects the concrete rational sparse graph, actual popular palettes, weighted graph-to-board construction, and the fixed-moment contradiction. Its exported `Dot3AC.integerTarget_of_affineCollision : Dot3AC.AffineCollision → Dot3ES.IntegerTarget` was compiled in Lean 4.19 with only the three standard axioms. The premise is exactly the original AC, not an added global board-extraction claim. |
| Audit and CI | `DefinitionBoundary` pins the literal signed two-fold target, physical labels, word law and original AC quantifiers. `ArithmeticRecordBoundary` pins the independent arithmetic hypothesis. Negative tests reject hidden theorem premises, forbidden imports and nonstandard axioms. [GitHub Actions](https://github.com/redlydi/Erdos-Sum-Product-Research/actions/runs/50314967258) ran the baseline 4.19 Lake build and transitive axiom audit successfully. | Verify the latest integrated snapshot and the final exact no-premise integer theorem when it exists. Passing CI for the checked modules is not such a theorem. |

Reused verbatim dependencies: `SlopesRecordSelection.lean` from Dot‑1 at
`df875dd9c8d470c7cd1fd9cb6297b63393339854`; `SlopesTriangularMass.lean` from
Astra at `c244458c0505916c423fe8b08de74fb1d5147192` (SHA-256
`bd22ce6f65b0b8aae8e92e5d744231119a747cf1ce178c6876683c56023a5513`).
The copied files are not credited as new proofs. The two compiler tracks
have separate work directories and objects.

## Exact final reduction interface

`Dot3AC.noJoint_of_affineCollision` begins with arbitrary finite positive
rational inputs, not with grouped-graph data supplied as a theorem premise.
It instantiates the calibrated smoothing constants on actual iid pairs,
takes additive differences and inverse-closed popular ratios only from
the finite input, constructs the physical grouped data, and calls the
checked graph-to-board theorem at the same fixed moment and natural floor.
The exact signed-integer endpoint then uses the existing sign transfer. This
closes the reduction itself. The unconditional integer target remains
open for this route because AC has not yet been proved by a linked Lean
Slopes-and-Shifts derivation.

The [baseline workflow](https://github.com/redlydi/Erdos-Sum-Product-Research/actions/runs/50314967258)
and [first integration checkpoint](https://github.com/redlydi/Erdos-Sum-Product-Research/actions/runs/50315944036)
both completed `lake build` and the transitive axiom audit successfully.
Those two runs precede the final source snapshot. The final reduction itself
was separately compiled with warnings-as-errors and audited against its
literal type by `ACToIntegerBoundary`; see the saved Round VI log.
