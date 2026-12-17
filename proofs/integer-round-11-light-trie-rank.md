# Round XI: Global light branches decode a rotating affine product-fiber slice

**PROVEN relative to the per-factor robust block theorem.** Logs are base 2. Let A be a finite set of n positive integers, N=log n. For independent uniform (X,Y) in A² write Z=XY, D_z={y in A:z/y in A}, r_z=|D_z|, and v the prime-exponent embedding over primes occurring in A. Suppose a fixed signed sumset has size at most n^(2−δ), δ>0.

Fix a total order of these primes. In the trie of full valuation words v(A), given any prefix designate an extension containing the most members of A as heavy, breaking ties by smallest digit. Put L(y)={indices at which y follows a different extension}. Since every light extension contains at most half the parent mass, |L(y)|≤floor(N) **for every y**. The order and heavy rules are global and product-independent.

## Coding theorem

Choose c in (0,1/2), β in (0,δ), and h=floor(cN). Let b(c)=−c log c−(1−c)log(1−c) and K(c)=2C_(δ,β)c log(2+1/c)+o(1), enlarging the constant if necessary. Except on O(n^(b(c)−β)) ordered-pair mass, the following holds simultaneously for every block B⊂L(y), |B|≤h: the single table q_B(·|xy) lists v_B(y) among at most n^K(c) words. Indeed the [per-factor robust adversarial average](integer-robust-prime-blocks.md#a-code-uniform-over-factors-and-adversarial-partner-sets) bounds the mean loss for this y, B and every set of ≥ceil(n^(1−β)) partners by C_(δ,β)|B|log(2+N/|B|)+1. Threshold loss at twice this bound for size h (empty block needs no transmission). If ceil(n^(1−β)) partners exceeded the threshold, their own set would contradict the average. There are ≤sum_(j≤h) binom(floor N,j)≤2^(Nb(c)) blocks per operand, by binomial entropy. No union over the ambient prime set is taken. Every q_B is a probability table over B-valuation words for a fixed z, so the claimed list-size bound is pointwise. Call these pairs good.

In each fiber take *any* slice C⊂D_z of affine valuation rank ≤h. Scan coordinates in global order on the affine hull of v(C). Keep coordinate i as a pivot if its linear functional on the direction space is not spanned by the preceding ones. There are ≤h pivots P. For any particular y∈C at a good pair, enumerate a mask B⊂P (the successful choice is B=P∩L(y)), and jointly read a candidate from the q_B(·|z) list. Decode coordinate i in order:
- A nonpivot is an affine function, fixed by C, of the earlier pivot values.
- At a pivot in B, read the corresponding listed digit.
- At a pivot outside B, take the heavy child in the full A-trie at the already decoded prefix.

Discard inconsistent candidates. The successful mask and word give y exactly. Thus in *every* such C there are ≤2^h n^K(c) good words. Goodness depends on (y,z) alone, not on C, which can be chosen after inspecting the whole fiber. Slice identities are shared within this counting proof; they are not a free message for an arbitrary unknown slice.

More generally the same argument applies when C has a fixed index set P of size ≤h such that for every nonpivot i, its value on C is a (not necessarily affine) function of its **earlier** pivot values. This includes any fixed-coordinate-order slice with ≤h distinct branching levels in its compressed trie even when they are nonlinear; the pivots are not allowed to vary along a path in this joint-list argument.

## Quenched linear-rank and independently sampled ratios

Suppose also |AA|≤n^(2−d), d>0. Let c>0 be small so b(c)<β and c+K(c)<d. Define ρ_h(z) as the maximum conditional mass in any affine valuation flat of dimension ≤h. Choosing a maximizing slice per product and summing the preceding bound gives

    E_Z ρ_h(Z) ≤ O(n^(b(c)−β)) + n^(c+K(c)−d).

The same estimate holds for the nonlinear fixed-level slices above. More generally, replacing each maximizer by a union of ≤n^a slices costs n^a on the second term only (the discarded bad edges are charged once). In particular all except n^(−Ω(1)) of the product mass have ≤n^(−Ω(1)) of their factors in **every** low-dimensional flat. This is a linear lower rank bound even if both ambient rank and every personal support rank are unrestricted. An analogous estimate relative to r_z without any product deficit is simply |C_good|≤2^h n^K(c) for every z and C.

For these products, let Y_i be independent uniform conditional factors and X_i=z/Y_i. The vectors v(Y_i/X_i)=2v(Y_i)−v(z) have, with conditional probability 1−O(h n^(−Ω(1))), their first h+1 sampled vectors linearly independent. At step j, membership in the span of the earlier j−1 vectors cuts out an affine flat of dimension ≤j−1 for v(Y_j); union bound for j≤h+1. Therefore almost every true posterior yields Ω(log n) simultaneously multiplicatively independent ratios without an ambient restriction. This is stronger than independence of every two in a selected family. It is not a contradiction to simultaneous deficits: no additive expansion estimate for this moving system of independent ratios is established.

## Finite exact check

[Check script](../experiments/round-11-light-trie-check.js) exhausts all 1,023 nonempty subsets of {1,2,3,4,5,6,8,10,12,15}, all six orders of primes 2,3,5, and all nonempty slices of every product fiber. On 324,480 slice/order/product trials it reconstructs all 549,120 designated factors exactly from the actual light pivot set and its digits, using integer rank computations. Maximum tested slice rank is 3. This checks only the decoder, not asymptotic robust coding or the conjecture.