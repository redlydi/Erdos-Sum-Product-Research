# Slopes: counting the rejected rows in the true product equation

**PROVEN.** A fixed-moment energy transfer from scalar secant carriers to the two genuine additive coordinates and the slope-product coordinate. This strengthens the sufficient chart regime, but does not extract a chart from arbitrary data.

For fixed \(m\), let \(M\ge1\) distinct positive rational slopes have actual rows of at least \(L\ge1\) distinct planar points. Sample one row uniformly and then one of its actual points uniformly. For a list \(P\) of at most \(2m\) rows whose one-per-row planar sum map is injective, let \(B(P)\) contain the slopes among these \(M\) rows which occur as directions of nonzero differences of two one-per-row sums from \(P\). The empty list has empty carrier. Suppose each such carrier, as a set, has number of balanced multiplicative \(2m\)-tuples at most \(K|B(P)|^m\) for \(K\ge1\). (The weaker assumption of the same bound only at moment \(m\) is enough; auxiliary lower moments follow by norms.) Then the true joint energy of the original iid law satisfies
\[
 E_m \le K M^{-m}(1+\sqrt{M}/L)^{2m}.
\]

## Proof

Fix the \(2m\) row indices and the two-list signs. Scan the slots in order; accept a slot when adding its row to the accepted list preserves injectivity of one-per-row summation. A rejected slot gives two equal augmented sums. The two points in the newly tested row must differ, or injectivity of the accepted list before this slot would give identical representations. Its nonzero secant is, up to sign, a difference of two sums from the previously accepted rows. It belongs to the final accepted list's difference set by filling unused coordinates with identical representatives. Hence every rejected direction lies in the same \(B(P)\).

Fix the accepted positions and the \(t\) accepted row indices (at most \(M^t\) choices). The true product condition prescribes a single signed product for the remaining \(j=2m-t\) directions, each of which is in \(B(P)\). Write \(F(\chi)=\sum_{b\in B(P)}\chi(b)\) on the compact dual of the finitely generated multiplicative group containing all the slopes. Fourier inversion and the triangle inequality bound the coefficient of any signed \(j\)-fold product by \(\int |F|^j\le \|F\|_{2m}^j\le K^{j/(2m)}M^{j/2}\). This includes odd \(j\) and unequal signs; \(j=0\) has at most one completion. We may count even assignments that would in fact change the greedy decisions, since this is an upper bound.

For each eligible complete row word, condition on the rejected slots' point choices. The accepted signed sum is injective: an equality between two signed sums is turned into an equality of unsigned sums by exchanging the two representatives in the negative positions. Therefore the conditional probability of both actual additive equations is at most \(L^{-t}\) by independence. Sum over the accepted positions and row choices and divide by \(M^{2m}\); the binomial theorem gives the claimed bound.

## Consequences

The [first team's short-word carrier theorem](https://github.com/redlydi/Erdos-Sum-Product-Research/blob/research/sum-product-investigation/proofs/dot-round-13-sublogarithmic-slopes.md#3-application-to-actual-slopes-with-no-common-progression) supplies \(K=N^{o(1)}\) if the chosen points in each row are in their own polynomial-volume rational GAP of rank \(o(\log N)\), uniformly: concatenate the bounded index words of the accepted rows and use the theorem on the actual secant directions. There is no common generator or slope restriction. The previous application discarded or upper-bounded the blocked directions; here the mixed product equation counts their completions. In particular for fixed \(\delta>0\), \(M\ge N^{2\rho+\delta}\) and \(L\ge N^{\rho+\delta}\) now suffice for strict AC at every fixed moment for large \(N\). Indeed \(M^{-1/2}+L^{-1}\ll N^{-\rho-\delta/2}\). If \(L\ge\sqrt M\), the displayed bound is near diagonal, \(N^{o(1)}M^{-m}\). This argument also applies with other verified near-diagonal bounds on the actual \(B(P)\).

## Unconditional inverse for the original uniform law

With \(M=N\), \(L=N^2\), let \(S(P;\lambda,\sigma)\) count the actual signed \(j=2m-t\) carrier tuples for the target product fixed by the accepted rows and signs. Without assuming *any* estimate on \(B(P)\), repeat the counting argument using \(S\) instead of \(KM^{j/2}\). If \(E_m\ge N^{-2\rho m}\), some accepted position set and one such actual proper list must have
\[
 S(P;\lambda,\sigma) \ge 2^{-2m}N^{\,2m+t-2\rho m}.
\]
Otherwise the bound summed over at most \(2^{2m}\) position sets, \(N^t\) accepted row choices per set, and \(N^{-2t}\) conditional point probability contradicts failure. Since \(S\le |B(P)|^{2m-t}\le N^{2m-t}\), \(t\le\rho m+O_m(1/\log N)\) and, for all sufficiently large \(N\), the exponent bound gives \(j>0\) and \(|B(P)|\ge c_m N^{1-\rho}\). Thus a bad original uniform law already forces a very short list of *actual* proper rows supporting almost all directions in this exponent sense and a large coefficient at a prescribed signed product, not just some unrelated multiplicative energy.

**OPEN.** Unrestricted configurations need not have GAPs or another known low-complexity carrier. The inverse above gives the concrete object and target coefficient but does not make that coefficient impossible; it also makes no claim about Shifts or about a complete independent Erdős–Szemerédi proof.
