# Acknowledgments and AI disclosure

## Mathematical and software sources

- Paul Erdős and Endre Szemerédi introduced the sum–product problem in [*On sums and products of integers*](https://doi.org/10.1007/978-3-0348-5438-2_19), *Studies in Pure Mathematics: To the Memory of Paul Turán*, pp. 213–218, 1983.
- We credit Xihe Qiu for the [arithmetic development at the pinned v11 revision](https://github.com/jxzd123452/erdos-52-lean/tree/67a22bf6cdb6f6bd178eb767e6d0948750d474d6). The proof uses named auxiliary results on prime support, Laurent cancellation, arithmetic records, sampling, and congruences. It does not invoke Qiu’s final Estimates I or II or an external proof of the integer sum–product theorem. The [dependency record](docs/dependencies.md) identifies which results are used and how they are checked.
- Qiu’s arithmetic prerequisites build on the [pinned arithmetic-Jacobian development in OpenAI’s math repository](https://github.com/openai/math/tree/0a7d702ba75db81ba09de7600adeefcd637588c1/lean). The dependency record distinguishes the checked integer log-Jacobian bound used here from stronger statements in that development.
- The formalization uses [Lean](https://lean-lang.org/) and [Mathlib](https://github.com/leanprover-community/mathlib4). We acknowledge the maintainers and contributors of these projects and of the upstream arithmetic libraries identified in the dependency record.

We also acknowledge the separate formal sum–product result attributed to Levent Alpöge, an anonymous collaborator, and Claude, and [the verification documented by Andrew Sutherland](https://math.mit.edu/~drew/alpoge-anon-claude/projects/03-effective-mordell-skolem-ridout/index.html). That proof is not a dependency of this repository.

## AI assistance and review

AI systems assisted with mathematical exploration, the development and formalization of proofs, computational checks, and preparation of the manuscript and documentation. No independent human peer review of this release has been verified. The [verification record](docs/verification.md) reports what was checked by Lean and how the checks were run; it does not certify peer review.

These acknowledgments do not imply participation in, review of, or endorsement of this release, and do not alter the rights or notices of upstream materials.
