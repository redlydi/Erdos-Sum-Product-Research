# Dependencies and provenance

The [verified proof baseline][proof] establishes the positive and signed integer
bounds exposed by this edition as `SumProduct.erdos_szemeredi_positive_integers`
and `SumProduct.erdos_szemeredi_integers`. Their only foundational axioms in
the checked proof are `propext`, `Classical.choice`, and `Quot.sound`. These
statements do not take Affine Collision (AC), an arithmetic hypothesis, or a
height bound as a premise. The proof does use external, proved arithmetic
lemmas, as specified below. “Closed” does not mean “independent of prior
theorems.” The [paper bibliography](../paper/references.bib) is separate
from the machine-readable source pins.

## 1. What the proof actually uses

The route is

    finite spectrum of the original Slopes law
      + signed congruence bounds and relative valuation tables
        -> Slopes at each fixed moment
    physical gauge walks + one-block monomial count
        -> Shifts at the same fixed moment
    both layouts -> original rational AC
      -> original complete-pair reduction -> signed and positive integer bounds

The count is on the physical address space, before taking numerical
images. The exact Slopes theorem has the original separate global
coordinate distinctness; its formal statement does not assert a larger
class with cross-row coordinate repeats. Shifts uses a uniform law
supported on a single genuine row. There are no height bounds on input
points, shifts, slopes or gauges.

| Role in this proof | Mathematical input and source |
| --- | --- |
| Common prime support | Xihe Qiu, `Erdos52.Cover.covering` in [`PrimeCover.lean`][cover]. This is the common-prime-support/general-position proposition, not an affine collision or sum–product estimate. The geometry is routed via Qiu's [`Erdos52.Cover.bounded_degree`][arithmetic] and specialized to rational degree one. |
| Laurent cancellation | Qiu, `Erdos52.laurent_cancellation` in [`Laurent.lean`][laurent]. Its local proof constructs the rational-log Jacobian bound and the generic upper bound; it does not use a finished integer theorem. |
| Signed congruence count for Slopes | `Erdos52.Congruence.simultaneous_of_laurent` in [`V9.lean`][v9] gives the exact `SimultaneousCongruences` interface from the two preceding inputs. The project applies it to actual residue classes and signed planar collision fibers, not to an external bound on Slopes. |
| Sampling, relative retention and digits | The recorded native proof strengthens retention from Qiu's `local_sampling` and uses the native block-table format, fixed-prefix support and predictable-test interfaces. The native digit-profile lemmas are applied to the two additive palettes of the same selected physical secants. Project adapters are [`RelativeBlockSampling.lean`][relblock] and [`RelativeDigits.lean`][reldigits]. The native block interface is not a verbatim restatement of the preprint's sequential-response theorem. |
| One-block monomial count for Shifts | Qiu, `Erdos52.Record.monomial_count` in [`V9.lean`][v9], specialized to a fixed nondegenerate Laurent equation with the covering proposition discharged. The project constructs and decodes the actual normalized gauge walks. |
| Underlying arithmetic-Jacobian proof | OpenAI Math, pinned source [`integerJacobianBound`][jacobian] in the namespace `OAI.NumberTheory.Vojta.Geometry.Jacobian`. Qiu's arithmetic-limit and covering argument also uses the chart, tensor and logarithmic-differential machinery in the same pinned source tree. This is not a separate assumption of the full truncated Vojta conjecture, and the similarly named `EffectiveVojta` declaration is not the cited interface. |

The historical paper-level numbering (Qiu Proposition 7.1, Theorem 9.1,
Theorem 10.1 and the digit results) is described in the
[earlier manuscript-to-source audit][paper-audit]. In Qiu's
[version 1 preprint][qiu1] the rational-point truncated Vojta inequality
is a premise of that paper's route. The earlier audit also records a
version 3 manuscript locator; that historical record could not
be revalidated through the DOI registry on 18 December 2026. The actual
native proof is tied to the immutable v11 Lean source below, not to a
mutable preprint record or to its headline theorem.

Qiu's table and valuation architecture is credited as such. The local
argument obtains one finite spectral law from the genuine failed moment,
uses its all-subsets moment on actual cell fibers, and runs an
absolute-value frequency selection and triangular Fourier count with a
fixed cell-list catalogue. It combines this with physical Shifts and the
repository's own complete-pair reduction. No theorem in this proof uses Qiu's finished Estimates I or II. The proof
environment also excludes the upstream entry-point modules `Answer`,
`Review` and `Problem`. Some imported auxiliary source files also
*declare* other, unused conditional or completed endpoint statements.
The audited proof-term dependency, rather than a blanket statement about
all declarations in those source files, is the relevant boundary.

## 2. Source pins and what was checked

| Component | Exact revision or integrity anchor |
| --- | --- |
| Proof baseline | [`856869244f76ae1c922bcdc788384b4d623ff551`][proof] |
| Native compiler | [Lean `v4.34.1`][lean]; compiler commit `5045d0056413266e57c625dcd7c365b10e377c52` |
| Mathlib | [`d13f23b723b8a846827a245b89c10fc7d3f11612`][mathlib], with the remaining packages pinned in [Qiu's Lake manifest][manifest] |
| Qiu Lean source | [v11 release][qiurelease], commit [`67a22bf6cdb6f6bd178eb767e6d0948750d474d6`][qiu]; the upstream `SOURCE.sha256` manifest hash is `7ba2f5c2e6130ee4e7928e57e368563918de6ab2c706a240d5a4bafed6e77594` |
| OpenAI Math Lean sources | [`0a7d702ba75db81ba09de7600adeefcd637588c1`][oai]; Qiu's release documents 585 unchanged `OAI/` modules, their Git objects and the corresponding upstream license |
| Project sources and replay | [Source hash manifest][local-manifest], [replay instructions][native], and [successful native baseline CI][ci] |

The baseline CI fetches the pinned Qiu checkout, checks its source
manifest, builds the standalone arithmetic, then compiles the entire
native route on the same toolchain. Exact-type and transitive axiom and
proof provenance checks are part of that workflow. It does not build
the default upstream final targets, reuse Lean 4.19 build objects, or
make a claim of a separate `leanchecker --fresh` replay of the *local*
final module. Qiu's own [v11 verification record][qiuverify] is separate
evidence for the upstream project. The upstream record also gives the
hash of its original release ZIP, which is not the hash of the Git
checkout or of the manifest.

## 3. Other results and credit

- Paul Erdős and Endre Szemerédi formulated the integer problem in
  [*On sums and products of integers*][es1983] (1983), pp. 213–218.
- Qiu released a separate Lean proof of the integer result. We use its
  cited auxiliaries and acknowledge its table and valuation method, not
  its final estimate or endpoint.
- Levent Alpöge and an anonymous collaborator released a separate
  [Lean certificate][alpoge], attributed in the release to them and
  Claude. Andrew Sutherland's [verification of the exact
  Erdős–Szemerédi statement][sutherland] is independent of that certificate's
  authors. Neither that proof nor its comparator artifact is a premise
  here. We make no claim of first resolution, peer review or endorsement.
- The [original spectral working notes][spectral-notes] and the prior
  [spectral/record modules][earlier-modules] record repository-level provenance.
  See [source history](source-history.md) for the distinction between the
  archived working material and this release.

## 4. Licensing and redistribution

The project records its scoped grants and two source exclusions in
[LICENSE](../LICENSE) and [the rights review](licensing.md). The
pinned Qiu Git snapshot has no project-level license grant that we could
verify; its README explicitly scopes [`OPENAI-LICENSE.txt`][qiulicense]
(Apache-2.0) to the vendored OpenAI material. The OpenAI, [Lean][leanlicense]
and [Mathlib][mathliblicense] source releases have their own licensing
notices. The CC BY 4.0 marker in the [DataCite metadata for Qiu v1][qiumeta]
is metadata for that **preprint**, not evidence of a license for
the v11 software or this repository. Fetching an immutable upstream
dependency is not a grant to relicense it. The source references and
adaptation notices identify provenance, not permission to redistribute
any copied or adapted upstream expression. For uses that require a grant,
consult the relevant rightsholders.

[proof]: https://github.com/redlydi/Erdos-Sum-Product-Research/commit/856869244f76ae1c922bcdc788384b4d623ff551
[ci]: https://github.com/redlydi/Erdos-Sum-Product-Research/actions/runs/50327863808
[native]: reproducibility.md
[local-manifest]: ../SOURCE.sha256
[lean]: https://github.com/leanprover/lean4/releases/tag/v4.34.1
[leanlicense]: https://github.com/leanprover/lean4/blob/5045d0056413266e57c625dcd7c365b10e377c52/LICENSE
[mathlib]: https://github.com/leanprover-community/mathlib4/tree/d13f23b723b8a846827a245b89c10fc7d3f11612
[mathliblicense]: https://github.com/leanprover-community/mathlib4/blob/d13f23b723b8a846827a245b89c10fc7d3f11612/LICENSE
[manifest]: https://github.com/jxzd123452/erdos-52-lean/blob/67a22bf6cdb6f6bd178eb767e6d0948750d474d6/lake-manifest.json
[qiu]: https://github.com/jxzd123452/erdos-52-lean/tree/67a22bf6cdb6f6bd178eb767e6d0948750d474d6
[qiurelease]: https://github.com/jxzd123452/erdos-52-lean/releases/tag/v11
[qiuverify]: https://github.com/jxzd123452/erdos-52-lean/blob/67a22bf6cdb6f6bd178eb767e6d0948750d474d6/logs/Erdos52-v11-verification.txt
[qiulicense]: https://github.com/jxzd123452/erdos-52-lean/blob/67a22bf6cdb6f6bd178eb767e6d0948750d474d6/OPENAI-LICENSE.txt
[qiu1]: https://doi.org/10.5281/zenodo.25202122
[qiumeta]: https://api.datacite.org/dois/10.5281/zenodo.25202122
[v9]: https://github.com/jxzd123452/erdos-52-lean/blob/67a22bf6cdb6f6bd178eb767e6d0948750d474d6/V9.lean
[cover]: https://github.com/jxzd123452/erdos-52-lean/blob/67a22bf6cdb6f6bd178eb767e6d0948750d474d6/PrimeCover.lean
[arithmetic]: https://github.com/jxzd123452/erdos-52-lean/blob/67a22bf6cdb6f6bd178eb767e6d0948750d474d6/ArithmeticBound.lean
[laurent]: https://github.com/jxzd123452/erdos-52-lean/blob/67a22bf6cdb6f6bd178eb767e6d0948750d474d6/Laurent.lean
[oai]: https://github.com/openai/math/tree/0a7d702ba75db81ba09de7600adeefcd637588c1
[jacobian]: https://github.com/openai/math/blob/0a7d702ba75db81ba09de7600adeefcd637588c1/lean/OAI/NumberTheory/Vojta/Geometry/Jacobian/IntegerBound.lean
[relblock]: ../SumProduct/Arithmetic/RelativeBlockSampling.lean
[reldigits]: ../SumProduct/Arithmetic/RelativeDigits.lean
[paper-audit]: https://github.com/redlydi/Erdos-Sum-Product-Research/blob/856869244f76ae1c922bcdc788384b4d623ff551/proofs/dot3-r4-full-ac-dependency-audit.md
[es1983]: https://doi.org/10.1007/978-3-0348-5438-2_19
[alpoge]: https://github.com/AndrewVSutherland/alpoge-anon-claude
[sutherland]: https://math.mit.edu/~drew/alpoge-anon-claude/projects/03-effective-mordell-skolem-ridout/index.html
[spectral-notes]: https://github.com/redlydi/Erdos-Sum-Product-Research/blob/c244458c0505916c423fe8b08de74fb1d5147192/proofs/final-unrestricted-rational-slopes.md
[earlier-modules]: https://github.com/redlydi/Erdos-Sum-Product-Research/tree/df875dd9c8d470c7cd1fd9cb6297b63393339854
