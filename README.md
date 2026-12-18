# A spectral affine-collision proof of the integer sum–product bound

[![Zenodo DOI](https://img.shields.io/badge/DOI-10.5281%2Fzenodo.25394494-1682D4)](https://doi.org/10.5281/zenodo.25394494) [![Lean CI](https://github.com/redlydi/Erdos-Sum-Product-Research/actions/workflows/lean-proof.yml/badge.svg?branch=main)](https://github.com/redlydi/Erdos-Sum-Product-Research/actions/workflows/lean-proof.yml)

**Author:** Ivan Blondin (Independent Researcher). **Corresponding author:** [Ivan Blondin](mailto:blondivan52@gmail.com).

This repository gives a Lean formalization of the two-fold Erdős–Szemerédi sum–product bound for positive integers. For every real $\varepsilon>0$, there is a constant $c_\varepsilon>0$, independent of the set, such that every nonempty finite $A\subset\mathbb Z_{>0}$ satisfies

$$
\max\{|A+A|,\ |A\cdot A|\}\ \ge\ c_\varepsilon |A|^{2-\varepsilon}.
$$

Here $A+A=\{a+b:a,b\in A\}$ and $A\cdot A=\{ab:a,b\in A\}$; both include pairs with the same element twice. This is a two-fold integer result, not a statement for arbitrary real sets or higher-fold sums and products.

## Lean entry point

The public theorem is `SumProduct.erdos_szemeredi_positive_integers` in [`SumProduct/ErdosSzemeredi.lean`](SumProduct/ErdosSzemeredi.lean). The public affine-collision interface is in the `AffineCollision` namespace. From the repository root, with the pinned Lean toolchain installed, run:

```sh
bash scripts/verify.sh --cache
```

To inspect the theorem and its axioms after the build:

```lean
import SumProduct.ErdosSzemeredi

#check SumProduct.erdos_szemeredi_positive_integers
#print axioms SumProduct.erdos_szemeredi_positive_integers
```

The checked proof baseline is commit [`856869244f76ae1c922bcdc788384b4d623ff551`](https://github.com/redlydi/Erdos-Sum-Product-Research/commit/856869244f76ae1c922bcdc788384b4d623ff551). Its [Lean 4.34.1 verification run](https://github.com/redlydi/Erdos-Sum-Product-Research/actions/runs/50327863808) checked the literal affine-collision and integer statements. It reported only `propext`, `Classical.choice` and `Quot.sound`. See the [verification record](docs/verification.md) for what was built, and use the verifier to check the revision you have.

## Rational affine collision

Fix integers $B\ge1$ and $m_0\ge0$. There are a common $m\ge\max(1,m_0)$ and $N_0\ge1$ such that, for every $N\ge N_0$, every rational layout below admits a probability law on its physical addresses. Draw two independent ordered $m$-tuples, each with $m$ independent addresses from that law. The probability of equal labels is strictly less than $N^{-2m/300000}$.

- **Slopes:** $N$ distinct positive rational slopes $r_i$, arbitrary rational intercepts $t_i$, and $N^2$ points per row satisfying $y_a=r_{\mathrm{row}(a)}x_a+t_{\mathrm{row}(a)}$. The $x$-coordinates are globally distinct, and the $y$-coordinates are globally distinct, separately. A tuple $u$ has label $(\sum_j x_{u_j},\,\sum_j y_{u_j},\,\prod_j r_{\mathrm{row}(u_j)})$.
- **Shifts:** $N$ distinct nonzero rational shifts $s_i$, and $bN^2$ endpoint pairs per row for any $1\le b\le N^B$. They satisfy $y_a=x_a+s_{\mathrm{row}(a)}$, with all endpoints positive and jointly distinct. Each endpoint is assigned a gauge from $b$ indexed positive rational gauges. Writing $g_L(a)$ and $g_R(a)$ for the assigned values, the label is $(\sum_j s_{\mathrm{row}(u_j)},\,\prod_j (x_{u_j}/g_L(u_j)),\,\prod_j (y_{u_j}/g_R(u_j)))$.

The proof treats every positive fixed $m$, not only a sequence of arbitrarily large moments. See the [proof overview](docs/proof-overview.md) for the collision formula and exact quantifiers.

## Proof route

The proof establishes rational affine-collision estimates in two physical configurations, called Slopes and Shifts. Slopes uses finite Fourier analysis, arithmetic residue bounds and exact decoding of ordered tuples. Shifts uses nondegenerate Laurent-monomial records and recovery of actual walks. The common affine-collision result rules out simultaneous sum and product deficits through a grouped-graph and weighted-walk reduction on positive rationals. The checked baseline also proves the signed-integer bound, of which the public positive-integer theorem is a restriction.

The argument uses pinned arithmetic results from [Xihe Qiu’s Lean development](https://github.com/jxzd123452/erdos-52-lean/tree/67a22bf6cdb6f6bd178eb767e6d0948750d474d6), not a finished external Estimate I or II or an external Erdős–Szemerédi theorem. The final theorem has no separate affine-collision or arithmetic hypothesis. The [dependency record](docs/dependencies.md) distinguishes external arithmetic from this repository’s proof.

## Reading and reproduction

- [Zenodo preprint, version 1.0.1](https://doi.org/10.5281/zenodo.25394494) · [PDF](https://github.com/redlydi/Erdos-Sum-Product-Research/releases/download/v1.0.1/Erdos-Szemeredi-v1.0.1.pdf) · [GitHub release](https://github.com/redlydi/Erdos-Sum-Product-Research/releases/tag/v1.0.1)

- [Manuscript source](paper/main.tex)
- [Bibliography](paper/references.bib)
- [Proof overview](docs/proof-overview.md)
- [Reproducibility instructions](docs/reproducibility.md)
- [Acknowledgments and AI disclosure](ACKNOWLEDGMENTS.md)
- [Source history](docs/source-history.md)
- [Licensing scope and exceptions](LICENSE)
- [Upstream rights review and Zenodo metadata](docs/licensing.md)

The automatic Zenodo deposit for this edition is manuscript-only. GitHub’s generated source archive contains the PDF and original manuscript text, not the Lean checkout. To verify the published Lean sources, use a full Git clone at [`v1.0.1`](https://github.com/redlydi/Erdos-Sum-Product-Research/tree/v1.0.1); the Apache-scoped software subset is a separate release asset.

Original code is Apache-2.0, with two upstream-related adapter files excluded. Original manuscript content is CC BY 4.0. These are scoped grants, not a license for the repository as a whole.

The project is AI-assisted. Machine verification is not a substitute for human peer review; no independent human peer review of this release has been verified. This release makes no priority claim.
