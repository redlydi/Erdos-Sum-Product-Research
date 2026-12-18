# Exact arithmetic declarations, on the upstream Lean version

`ExactV9Interface.lean` was compiled with Lean 4.34.1 against actual V9 from
Qiu v11 at `67a22bf6cdb6f6bd178eb767e6d0948750d474d6`. See
[the local replay log](verification.log). The three interfaces take the
covering and/or Laurent-cancellation proofs explicitly where required.
The checked proof dependencies do not include finished Estimates I/II or ES.
This compilation does not itself replay the two geometric prerequisites.

Reproduction: pin that upstream source, verify its `SOURCE.sha256`, provision
Mathlib using its manifest, and build `lake build +V9:olean`. Then run
`lake env lean -DwarningAsError=true /path/to/ExactV9Interface.lean` from the
upstream workspace. Do not mix these .olean files with our Lean 4.19 package.
The [separate core replay](../qiu-v11/README.md) checks the imported arithmetic
theorems rather than a finished external ES theorem.
