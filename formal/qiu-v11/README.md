# Isolated arithmetic replay on Lean 4.34.1

This workflow checks only the pinned Qiu v11 prerequisites. It does not import
or build the upstream `Answer` or `Review` endpoints. It never uses the
Lean 4.19 build objects under `formal/ac`. Its status is separate from the
project's own sum–product theorem. The script can additionally check named
adapters passed as a second directory; this CI workflow checks the core only.

Source: Qiu v11 commit `67a22bf6cdb6f6bd178eb767e6d0948750d474d6`.
The source hash manifest and exact toolchain are checked before compiling.
