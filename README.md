# Erdős–Szemerédi Sum–Product Research

**An arithmetic–spectral proof route through rational affine collisions, with a formalization program in Lean 4.**

This repository develops a proof of the Affine Collision principle (AC) and its implication for the integer sum–product bound. It also contains quantitative arithmetic results, earlier proof attempts, exact counterexamples to intermediate claims, and reproducible computations.

## 1. Main result and verification status

For every \(\varepsilon>0\), there is a constant \(c_\varepsilon>0\) such that every finite nonempty set \(A\subset\mathbb Z_{>0}\) satisfies

$$
\boxed{\max\{|A+A|,\ |AA|\}\ge c_\varepsilon |A|^{2-\varepsilon}.}
$$

Here \(A+A=\{a+b:a,b\in A\}\) and \(AA=\{ab:a,b\in A\}\).

**Current project status (18 December 2026): AUXILIARY-DEPENDENT — complete paper deduction, with independent checks within the research team.** The new argument by the Astra 6.3 team, with the Dot-3 spectral refinement and audit, proves both original rational AC configurations from the cited auxiliary arithmetic theorems, and AC implies the bound above. The preferred dependency route uses Qiu v3 and its arithmetic-Jacobian input, not a conjectural Vojta premise. We do not import Qiu's completed Estimates I–II or an external finished sum–product theorem to obtain this deduction.

The new paper argument has **not** been formalized end-to-end in Lean or independently accepted by the mathematical community. Its external arithmetic dependencies and their formal interfaces must remain explicit.

| Result | Current status | Proof / evidence |
|---|---|---|
| Unrestricted rational **Slopes** | Auxiliary-dependent paper proof; every fixed moment, uniform physical law | [Spectral proof](https://github.com/redlydi/Erdos-Sum-Product-Research/blob/c244458c0505916c423fe8b08de74fb1d5147192/proofs/final-unrestricted-rational-slopes.md) |
| Unrestricted rational **Shifts** | Auxiliary-dependent paper proof | [Physical weighted proof](proofs/dot-round-27-shifts-weighted-physical-restriction.md), [shorter walk proof](https://github.com/redlydi/Erdos-Sum-Product-Research/blob/c244458c0505916c423fe8b08de74fb1d5147192/proofs/final-affine-collision-theorem.md) |
| **Full AC** and **AC \(\Rightarrow\) ES** | Paper deduction from the stated inputs | [AC theorem](https://github.com/redlydi/Erdos-Sum-Product-Research/blob/c244458c0505916c423fe8b08de74fb1d5147192/proofs/final-affine-collision-theorem.md), [sum–product reduction](https://github.com/redlydi/Erdos-Sum-Product-Research/blob/c244458c0505916c423fe8b08de74fb1d5147192/proofs/final-erdos-szemeredi-proof.md) |
| **Spectral refinement and source audit** | Paper audit; finite local Lean checks | [Valuation filter](https://github.com/redlydi/Erdos-Sum-Product-Research/blob/95792593998b640203f936cb54300b46b080e013/proofs/dot3-r4-spectral-valuation-filter.md), [source and dependency audit](https://github.com/redlydi/Erdos-Sum-Product-Research/blob/95792593998b640203f936cb54300b46b080e013/proofs/dot3-r4-full-ac-dependency-audit.md) |
| Full Lean formalization **of this new AC route** | In progress; not yet complete | [Formal development](formal/README.md) |

**Reading guide:** [research index](docs/RESEARCH_INDEX.md) · [proof dependencies](docs/PROOF_DEPENDENCIES.md) · [Lean formalization roadmap](docs/FORMALIZATION.md)

## 2. Affine Collision principle

The [original definition and finite reduction](https://github.com/redlydi/Erdos-Sum-Product-Research/blob/1797456148919e17e7836134fda51b8727096a0b/proofs/affine-collision-test.md) use the fixed constant \(\rho=1/300000\).

Given a law \(\nu\) on genuine labels in an abelian group \(G\), define its \(m\)-fold collision probability by

$$
E_m(\nu)=\Pr[L_1\star\cdots\star L_m=L'_1\star\cdots\star L'_m]
        =\|\nu^{*m}\|_2^2,
$$

where the two lists consist of mutually independent draws from \(\nu\).

AC asks for a law with \(E_m(\nu)<N^{-2\rho m}\) on each of the two physical configurations:

- **Slopes:** \(N\) distinct positive rational slopes, arbitrary rational intercepts, \(N^2\) genuine points on each line. Labels \((x,y,r)\) compose by two sums and one product.
- **Shifts:** \(N\) distinct nonzero rational shifts, \(bN^2\) genuine pairs per shift, \(b\le N^B\) named positive rational gauges. Labels \((h,x/c_i,y/c_j)\) compose by one sum and two products.

The exact distinctness requirements, physical multiplicities, and order of quantifiers are those in the original definition. The proposed full route works for every fixed \(m\) before \(N\to\infty\), without height or multiplicative-rank restrictions.

## 3. Proof architecture

1. **Spectral selection.** Start with the original joint physical collision moment. Normalize consecutive convolution powers to obtain one common bounded-density Fourier measure. It produces genuine same-row secants rather than artificial independent coordinates.
2. **Arithmetic fibers.** Use simultaneous prime-valuation sampling and congruence bounds on these same secants. The new spectral valuation filter can replace a separate additive digit lemma.
3. **Triangular Fourier bound.** Select simultaneously large complex Fourier sums, account for the choice of cells, and use an ordered residue decoding argument to contradict the common spectral mass.
4. **Physical Shifts.** Use actual walks between named gauge vertices, nondegenerate arithmetic records, and exact recovery of each physical edge.
5. **Sum–product.** Apply the finite smoothing, partner-covering and alternating-walk reduction to obtain either an original AC configuration or an incompatible survival bound. This implication introduces no new height premise.

Start with the three proof documents in the table above. For precise external statements, constants and verification boundaries, read the [Astra dependency map](https://github.com/redlydi/Erdos-Sum-Product-Research/blob/c244458c0505916c423fe8b08de74fb1d5147192/proofs/final-dependency-map.md), followed by the [updated v3 source audit](https://github.com/redlydi/Erdos-Sum-Product-Research/blob/95792593998b640203f936cb54300b46b080e013/proofs/dot3-r4-full-ac-dependency-audit.md).

## 4. Dependencies and attribution

- **Qiu:** [v3 preprint](https://zenodo.org/records/25204808), Proposition 7.1 and Theorems 9.1 and 10.1. The source audit reports that its arithmetic-Jacobian route supplies the arithmetic inputs without assuming Vojta's conjecture. The [v11 Lean release](https://github.com/jxzd123452/erdos-52-lean/releases/tag/v11) documents the upstream formal development.
- **New contributions:** the actual physical norm-ratio and common-frequency argument, signed simultaneous Fourier selection with a paid triangular count, spectral valuation filtering, and the independent weighted physical Shifts construction. The prime-valuation table and high/low triangular architecture adapt Qiu's work; they are not claimed as independently invented.
- **External complete proofs:** the integer sum–product theorem has separate external formal proof releases. See the [Alpöge–anonymous certificate and local replay](proofs/dot-round-12-alpoge-verified.md). Those completed theorems are not premises of this AC route.

The [Dot-1 independent candidate review and updated dependency comparison](proofs/dot-astra63-spectral-candidate-initial-audit.md) records the source limitations and internal checks. No claim of scientific priority or journal acceptance is made.

An additional [source-level v11 adapter](proofs/dot-r30-slopes-qiu-v11-block-interface.md) gives a paper derivation using the actual upstream formal block-sampling, congruence, and monomial-count declarations. The adapter is not yet a Lean implementation.

## 5. Formalization and reproducibility

Two distinct tracks are deliberately separated:

**Our AC route.** Astra's [SlopesTriangularMass.lean](https://github.com/redlydi/Erdos-Sum-Product-Research/blob/c244458c0505916c423fe8b08de74fb1d5147192/formal/SlopesTriangularMass.lean) checks finite triangular decoding and collision counting. The independent audit reports a successful Lean 4.19 replay with only standard axioms. The new local [SlopesSpectralSelection.lean](formal/SlopesSpectralSelection.lean) checks the finite weighted valuation-filter tree and extraction of a large leaf, with the local analytic norm inequality kept explicit; independently recompiled in Lean 4.19.0 (exit 0, standard axioms only). The analytic inequality, arithmetic interfaces, physical layouts and final reduction still require a connected full formalization.

**External certificates and earlier local modules.** See [formal/README.md](formal/README.md) for precise scope and the separate certificate replay. Our older modules use the pinned Lean and Mathlib versions in that directory.

To reproduce the earlier local Lean checks:

~~~bash
cd formal
lake update
lake exe cache get
python3 check-qiu.py
~~~

This command does **not** yet certify the full new AC route. Exact finite experiments are documented in [experiments/](experiments/README.md); they supplement paper arguments and are not proofs of asymptotic statements.

## 6. Repository guide

| Area | Contents |
|---|---|
| [proofs/](proofs/) | Mathematical proofs, reductions, audits, earlier open gates and counterexamples |
| [formal/](formal/) | Lean modules, build/replay scripts and verification logs |
| [experiments/](experiments/) | Reproducible computational checks |
| [literature/](literature/) | References and historical comparisons |
| [reports/](reports/) | Earlier research records |

Selected established research milestones: [adaptive arithmetic carrier theorem](proofs/dot-round-13-sublogarithmic-slopes.md), [physical weighted Shifts](proofs/dot-round-27-shifts-weighted-physical-restriction.md), [Round XXIX](proofs/dot-round-29-status.md), and [Round XXX](proofs/dot-round-30-status.md). The previous README is preserved in [git history](https://github.com/redlydi/Erdos-Sum-Product-Research/blob/e956eca03682ceb73fd1a33e0d97323cbef59cb5/README.md).

Historical notes preserve the research status at their writing date, including genuinely open mechanisms that the new spectral route bypasses. Labels **PROVEN**, **AUXILIARY-DEPENDENT**, **CONDITIONAL**, **REFUTED** and **OPEN** describe mathematical scope; formal verification is reported separately.

## 7. Research branches

- [research/sum-product-investigation](https://github.com/redlydi/Erdos-Sum-Product-Research/tree/research/sum-product-investigation): integration, physical Shifts, independent audit and formalization.
- [research/astra63-final-slopes-ac-es](https://github.com/redlydi/Erdos-Sum-Product-Research/tree/research/astra63-final-slopes-ac-es): the complete new spectral paper deduction.
- [research/dot3-slopes-extraction](https://github.com/redlydi/Erdos-Sum-Product-Research/tree/research/dot3-slopes-extraction): independent paper audit and refined spectral filter.
- [research/astra-breakthrough](https://github.com/redlydi/Erdos-Sum-Product-Research/tree/research/astra-breakthrough): original AC and graph-reduction framework.
- [research/grok-independent](https://github.com/redlydi/Erdos-Sum-Product-Research/tree/research/grok-independent) and cursor branches: independent audits, computations and alternate approaches.

This research branch does not modify or merge into `main`.

## References

- P. Erdős and E. Szemerédi, *On sums and products of integers*, 1983.
- X. Qiu, [v3 of the integer sum–product preprint](https://zenodo.org/records/25204808), December 2026; [Lean v11](https://github.com/jxzd123452/erdos-52-lean/releases/tag/v11).
- OpenAI, [arithmetic geometry and formal mathematics sources](https://github.com/openai/math).
- L. Alpöge and anonymous collaborator, [external proof verification](https://math.mit.edu/~drew/alpoge-anon-claude/projects/03-effective-mordell-skolem-ridout/index.html), December 2026.
