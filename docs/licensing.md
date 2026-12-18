# Licensing and deposit metadata

[LICENSE](../LICENSE) defines the scopes; the unmodified official texts are
[Apache License, Version 2.0](../LICENSES/Apache-2.0.txt) and
[Creative Commons Attribution 4.0 International](../LICENSES/CC-BY-4.0.txt).
[NOTICE](../NOTICE) records attribution. The code and the paper have different
licenses. Neither license applies by default to third-party material.

## Third-party rights review

- The pinned Lean and Mathlib source repositories carry Apache-2.0 notices. Of
  the inherited Lake packages, plausible, LeanSearchClient, import-graph,
  ProofWidgets4, aesop, quote4 and batteries also carry Apache-2.0 notices.
  Lean4 CLI carries an MIT notice. The exact revisions are in
  [lake-manifest.json](../lake-manifest.json); packages are fetched from upstream
  with their existing notices, not bundled in the licensed source subset.
- The pinned [Qiu v11 snapshot](https://github.com/jxzd123452/erdos-52-lean/tree/67a22bf6cdb6f6bd178eb767e6d0948750d474d6)
  has no verified repository-wide license. Its
  [OPENAI-LICENSE.txt](https://github.com/jxzd123452/erdos-52-lean/blob/67a22bf6cdb6f6bd178eb767e6d0948750d474d6/OPENAI-LICENSE.txt)
  concerns the vendored OpenAI material. A comparison found matching
  Lean passages from Qiu's V9.lean in
  [RelativeBlockSampling.lean](../SumProduct/Arithmetic/RelativeBlockSampling.lean)
  and [RelativeDigits.lean](../SumProduct/Arithmetic/RelativeDigits.lean).
  Both files are excluded in full from the Apache grant and from the
  Apache-scoped release asset. Citing Qiu and importing the pinned dependency
  are not substitutes for permission to redistribute adapted source.
- The CC BY grant is for the original manuscript. It does not relicense cited
  works, their bibliographic records, or embedded font software. LaTeX fonts
  and packages retain their own upstream terms. Review permissions before
  including additional third-party illustrations or excerpts.
- The restricted code archive is intentionally not a complete buildable
  distribution. The full verification checkout is described in
  [Reproducibility](reproducibility.md); do not infer a grant over that complete
  checkout or submit the complete checkout as Apache-2.0. The GitHub-generated archive for the automatic deposit is manuscript-only
through [.gitattributes](../.gitattributes). The Git verification checkout
retains both adapters under the original rights reservations.

## Suggested Zenodo records

| Deposit | Files | Exact license name |
| --- | --- | --- |
| Publication / preprint | Manuscript PDF and original LaTeX, with third-party exclusions retained | **Creative Commons Attribution 4.0 International** (CC BY 4.0) |
| Software / source subset | Apache-scoped archive, with LICENSE and NOTICE, clearly identified as a subset | **Apache License 2.0** (Apache-2.0) |

Separate deposits make the scope unambiguous. For a combined record, use
[Zenodo's mixed-license metadata](https://help.zenodo.org/docs/deposit/describe-records/licenses/)
and specify which license covers which files. Do not select CC BY 4.0 for the
whole software tree, or Apache-2.0 for the excluded adapters. Do not upload
those adapters in a public software deposit before permission or a
redistributable replacement is confirmed.

Use the title and version from [CITATION.cff](../CITATION.cff) and link the
published revision. Confirm the individual or organizational creators and
their authorization before submission. The manuscript's author field is
currently empty. The metadata is a preparation aid, not a submission to Zenodo,
aiXiv or arXiv.
