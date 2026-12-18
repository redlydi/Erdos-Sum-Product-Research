# Reproduce the proof and manuscript

Use a fresh checkout on Linux with Git, Bash 4+, Python 3.9+, GNU
`sha256sum`, and Lean 4.34.1 (for example via
[Elan](https://github.com/leanprover/elan)). The hosted runner uses
Ubuntu 24.04. A cold proof build needs network access to the pinned
dependencies and substantial disk space and time.

```sh
git clone --branch release/scientific-repository \
  https://github.com/redlydi/Erdos-Sum-Product-Research.git
cd Erdos-Sum-Product-Research
elan toolchain install leanprover/lean4:v4.34.1
bash scripts/verify.sh --cache --log-dir /tmp/sum-product-proof-evidence
```

For a published release, fetch and check out its exact commit or tag **in a
Git clone** instead of using a moving branch. The generated GitHub archive for the
automatic Zenodo deposit contains the manuscript only. The separate
Apache-scoped distribution omits two rights-excluded adapters. Neither
is a full verification checkout; see
[licensing and scopes](licensing.md). Use a new or empty log directory
for each run. The script prints where it wrote the evidence. It
materializes the committed Lake lockfile; there is no need to run
`lake update`. The Mathlib prefetch is optional. Omitting `--cache` does
not skip any proof check. `--fresh` requests a more expensive dependency
replay:

```sh
bash scripts/verify.sh --cache --fresh --log-dir /tmp/sum-product-fresh
```

The root lockfile pins Mathlib
[`d13f23b723b8a846827a245b89c10fc7d3f11612`](https://github.com/leanprover-community/mathlib4/tree/d13f23b723b8a846827a245b89c10fc7d3f11612)
and Qiu v11
[`67a22bf6cdb6f6bd178eb767e6d0948750d474d6`](https://github.com/jxzd123452/erdos-52-lean/tree/67a22bf6cdb6f6bd178eb767e6d0948750d474d6).
[`SOURCE.sha256`](../SOURCE.sha256) covers the exact local public Lean
source tree. No Lean 4.19 build objects are used. See
[Verification](verification.md) for what each check establishes.

## Build the paper

Install `latexmk`, `texlive-latex-extra`, `texlive-fonts-recommended`, and `lmodern`
(on Ubuntu), then build the [manuscript](../paper/main.tex):

```sh
cd paper
latexmk -pdf -interaction=nonstopmode -halt-on-error -file-line-error main.tex
```

The output is `paper/main.pdf` from the repository root.
[Manuscript CI](../.github/workflows/manuscript.yml) checks the PDF
separately and preserves a source snapshot, PDF, exact commit and checksum
list for that revision. The source snapshot has the same archive exclusions. A successful PDF build is not proof verification;
consult the Lean workflow for that same commit.

## Release artifact

The [manual release workflow](../.github/workflows/release.yml) can be
dispatched on `release/scientific-repository` once the workflow file is
available on the repository's default branch (GitHub's requirement for
manual dispatch). Before that, use the local commands above and the
branch-triggered proof and manuscript workflows. The packaging job replays the proof and
compiles the paper before packaging a Git source archive, PDF, verification
logs, revision, and checksum list. It uploads a workflow artifact only;
it does not push a tag or publish a GitHub Release. From the extracted
artifact directory, check the top-level files with:

```sh
sha256sum --strict --check SHA256SUMS
```
