# Verified full physical Shifts endpoint on Lean 4.34.1

`Dot3AC.PhysicalShifts.Monomialization.physical_threshold_of_qiuCover
(gp : Erdos52.CommonPrimeSupportGeneralPosition)
(B m : ℕ) (hm : 0 < m) : Dot3AC.ShiftsUniformEventually B m`
is checked by compiling `ACNativeShiftsV9Endpoint.lean`.  The only mathematical premise is the explicit genuine upstream common-prime-support general-position statement. This theorem uses the actual pinned `Erdos52.Record.monomial_count`, the checked fixed Laurent directions and acceptance predicate, and the complete native finite convolution, exact multiplicity, common positive noise, physical gauge row, eventual margin, and strict-collision endpoint on the **same** 4.34.1 toolchain.  It does not import `Answer` or `Review` and does not invoke Qiu's complete Estimates or external sum-product solution.

The previous arithmetic-only lock remains in `MANIFEST.md`. This manifest adds the physical modules; all twenty-one sources in `SHA256-physical-verification.txt` were compiled topologically, each separately with `-DwarningAsError=true`; no `sorry/admit`. During the port, the specific newly added lint for unused explicit simp arguments was disabled in some migrated files, and the lint preferring `have` to an explicit local proof-instance `haveI` was disabled in `ACPhysicalShifts.lean`. No elaborator, theorem or kernel check was disabled. Intermediate diagnostic logs are separate; `verification-full-frozen.log` assembles successful final per-source dispatches.

Local proof premise status: `gp` remains explicit. The upstream proof is named `Erdos52.Cover.covering` in `PrimeCover`. The current local kernel run used pinned `V9.olean` and did not compile or import this upstream geometry proof. Its independent build should be assessed separately; don't label this local replay an unconditional physical result or an end-to-end AC / ES proof.
