# Round XII: directly formalized Erdős–Szemerédi found in the December release

**External full theorem, independently kernel-certified.** This is a different proof from Qiu's preprint. The December 7 statement-only archive has been superseded by the proof release. The [December 16 MIT verification record](https://math.mit.edu/~drew/alpoge-anon-claude/projects/03-effective-mordell-skolem-ridout/index.html#erdos-szemeredi-proved) names the checked theorem `ErdosSzemerediProof.theoremProved : ErdosSzemeredi.Statement`.

## Source and exact meaning

The audit identifies the checked project git tree `d6796f1b02a0fef9ec7dff6846793e9f520e9df3` (Lean 4.34.1, Mathlib d13f23b7). The readable repository was inspected at commit `91ea0fd91b5fa65ae27c3b5a743ea0b3a856fb14`. The [actual proof wrapper](https://github.com/AndrewVSutherland/alpoge-anon-claude/blob/91ea0fd91b5fa65ae27c3b5a743ea0b3a856fb14/projects/03-effective-mordell-skolem-ridout/src/Statements/ErdosSzemerediProved.lean) imports the separate underlying proof and establishes the equality of the challenge definitions with the proof definitions by reflexivity. It concludes the conjunction, not an assumed axiom. The [statement definitions](https://github.com/AndrewVSutherland/alpoge-anon-claude/blob/91ea0fd91b5fa65ae27c3b5a743ea0b3a856fb14/projects/03-effective-mordell-skolem-ridout/src/Statements/ErdosSzemeredi.lean) define both the three-set expansion and the many-fold expansion by genuine finite-set operations.

In the latter take h=2 and F=ℚ, of degree 1. Embed any nonempty finite set of positive integers into ℚ; the embedding preserves the cardinality of the set and of its exact two-fold sum and product sets. For each integer n≥0 the theorem gives
```
|A|^(2−1/(n+1)) ≤ C_n max(|A+A|,|AA|)
```
where C_n is the displayed finite tower constant for h=2 and d=1. For arbitrary real ε>0 choose n large enough that 1/(n+1)≤ε. Because |A|≥1, the inequality gives max ≥ |A|^(2−ε)/(C_n+1), with a positive constant depending only on ε. No restrictions on prime support, rank, height, or input range are present. The same proof applies to finite integer sets with arbitrary signs and zero.

## Evidence

- [Independent target axiom log](https://math.mit.edu/~drew/alpoge-anon-claude/projects/03-effective-mordell-skolem-ridout/logs/axioms.log): only propext, Classical.choice and Quot.sound for the target.
- [Comparator log](https://math.mit.edu/~drew/alpoge-anon-claude/projects/03-effective-mordell-skolem-ridout/logs/ErdosSzemerediProved.judge.log): accepts the solution after default Lean, paranoid Lean and three other kernel checks; exit 0.
- [Independent comparator record](https://math.mit.edu/~drew/alpoge-anon-claude/projects/03-effective-mordell-skolem-ridout/logs/ErdosSzemerediProved.con-leche-compare.log): explicitly checks that the solution justifies the target theorem; exit 0.
- Solution export (download link in the audit record): uncompressed SHA-256 `1b14421dc5dd16cff69cd8f79ede1b56279ae5aec1cbb47fd192270fd2ad5343`.

This establishes that a full formal proof of the requested conjecture exists externally; the proof and priority are not ours. Qiu's 41-page deduction is a separate formalization effort and must not be described as fully kernel checked based on this evidence. **Local independent replay passed on December 17.** We downloaded the exact export, verified its SHA-256, and checked it using the bundled nanoda 0.4.17 with six workers, strict target presence checking and a three-axiom allowlist. It reported the exact target and 162,845 declarations checked without errors; process exit code 0. [Actual replay log](../formal/erdos-szemeredi-replay.log) and [reproduction script](../formal/replay-erdos-szemeredi.sh). Our 4.19 [statement-interface bridge](../formal/ComparatorSignatureBridge.lean) separately verifies the positive-integer specialization.
