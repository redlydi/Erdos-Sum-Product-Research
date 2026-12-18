# Native Lean 4.34.1 replay

The native target is `Dot3AC.positive_integer_sum_product_closed`. It states
the literal two-fold sum/product maximum bound for every nonempty positive
integer Finset, with one constant for each positive real exponent loss.
`Dot3AC.integer_sum_product_closed` states the stronger signed-integer
version. Neither statement takes AC or geometric arithmetic hypotheses.

The workflow builds in a disposable copy of
[Qiu v11 at the pinned revision](https://github.com/jxzd123452/erdos-52-lean/tree/67a22bf6cdb6f6bd178eb767e6d0948750d474d6).
Its Mathlib is pinned at `d13f23b723b8a846827a245b89c10fc7d3f11612`.
The original Lean 4.19 workbench is preserved as a separate project.
`SOURCE.sha256` maps every local module to its source bytes. Identical
sources are reused rather than duplicated. No object built by Lean 4.19
is loaded.

```sh
bash formal/qiu-v11/replay-arithmetic.sh /path/to/disposable/pinned-qiu
bash formal/native-ac/replay.sh /path/to/disposable/pinned-qiu
```

The second command verifies source hashes, creates an explicit native
Lake library in that disposable copy, runs its clean `lake build`, and
requires the literal AC and integer type guards and the proof-term
provenance markers. The pinned project’s default Answer and Review targets
are not run. The two boundary modules fail if a new axiom, a finished
external estimate, or a missing original proof dependency is detected.
Local direct Lean checks and GitHub Actions are separate evidence.

## Mathematical route

1. **Physical Slopes.** The original uniform collision failure at fixed
   `m` supplies one finite exact cyclic spectrum, common genuine
   same-row secants, and three small arithmetic return sets. The good
   slope addresses, multiplier palette, and two additive palettes use the
   same normalized convolution step. The finite tag collision test retains
   ordered actual words, including repetitions, without imposing height
   or multiplicative rank bounds.
2. **Arithmetic and table.** The relative Qiu v11 table and digit profiles
   are applied to that same physical family, clipped at floor(N^0.52)
   before the frequency is used. The cumulative key tree supplies the stopped cells.
   The table’s signed congruence
   restriction and genuine finite moment bound limit an actual residue
   fiber to $N^{0.1}$.
3. **Own spectral endgame.** A frequency-independent finite candidate
   set, exact transverse residue readings, and genuine ordered tuple
   decoding give the opposing upper collision bound. A single union and
   density charge yields $N^{-4/300000}\le N^{J-0.370 D}$, impossible for
   fixed $D>10(J+1)$.
4. **Physical Shifts.** An actual gauge walk gives fixed Laurent monomials
   in a nondegenerate equation. `Erdos52.Record.monomial_count`, instantiated
   at `Erdos52.Cover.covering`, bounds their records; the recorded monomials
   recover the actual walks. The checked theorem supplies a single physical
   row at every fixed moment, as needed by AC.
5. **Original AC and integers.** Both uniform estimates are combined at
   the same arbitrary fixed `m` and a common eventual size threshold.
   The original AC then feeds the repository's actual IID smoothing,
   grouped rational graph, censored walk, and board reduction, ending
   with the signed target and its positive restriction.

The closed route uses the pinned auxiliary `Erdos52.Cover.covering` and
`Erdos52.laurent_cancellation` through the named arithmetic interfaces;
it does not use a finished Qiu Estimate I/II or a finished external
Erdős–Szemerédi theorem. The exact original AC includes separate global
coordinate distinctness; this is not a claim about a different,
stronger Slopes statement allowing repeated coordinates across rows.
