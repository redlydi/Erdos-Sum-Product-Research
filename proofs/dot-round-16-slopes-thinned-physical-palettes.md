# Simultaneously thinning a single physical mixed palette on all surviving directions

**PROVEN.** In rational Slopes at fixed original moment \(m\), let \(D=N^2\), \(k=2m-1\), and assume all-law failure at threshold \(N^{-2\rho m}\). The [Round XV transversal palette](dot-round-15-slopes-mixed-palette-scale.md) supplies a single set \(P\) of at most \(s=(m!)^{1/m}N^{2\rho}\) actual representatives, from different rows, on which every actual point of every unused row has a simultaneous signed representation. Fix any \(0<\tau<2/k\). There is a partition of **this same** \(P\) into \(L=\lfloor N^\tau\rfloor\) bins, each of size at most \(C_m(s/L+\log N)\), such that **each bin reproduces a nonzero true secant on every unused row**. Secant length can be multiplied by a positive integer at most \(m\); the difference word has coordinate sum zero, trivial product of directions and coefficient mass at most \(2k\). Directions and physical points have arbitrary heights. One cannot read this as an unconditional AC result at all moments.

In fact on each unused row we can use a *single* common signed core \(c_r\) and a single clearing integer \(a_r\) for all bins. Each bin contains at least two petals of actual point words with that core. All such petal images have the same augmented direction vector
\[
h_r=a_r(1,\mathbf v(r))-\sum_{i\in P}c_{r,i}(1,\mathbf v(r_i)),
\qquad h_r\in\bigcap_{j=1}^L \operatorname{span}_{\mathbb Q}\{(1,\mathbf v(r_i)):i\in P_j\}.
\]
These are genuine horizontal, vertical and multiplicative constraints from the same words, not only a statement that a slope has low rank. The source rows across all bins number at most \(s\) in total. In contrast, repeating the greedy maximal-palette construction on the complement produces disjoint palettes each of size as large as \(s\), without making any one smaller.

## Spread core with short physical words

Fix an unused row. At least \(D/m\) of its point words use one common denominator \(1\le a\le m\). Their integer numerator vectors \(b\) are distinct (the actual first coordinates are distinct), of mass at most \(k\). Give every source index a random mark chosen independently among the \(2k\) possible nonzero coefficients; keep only words whose nonzero entries match those marks. Some marking keeps at least \((D/m)(2k)^{-k}\) words. Fix it separately on each target row. Pass to one common support size \(b_0\le k\); there are \(M\gg_m D\) distinct supports, and coefficients on a given source index now agree identically. No physical input is altered by these selections.

Put \(q=(M/4)^{1/k}\). Start with this family of \(b_0\)-sets. If some nonempty \(T\) occurs in more than \(q^{-|T|}\) of the current members, retain those members and remove \(T\) from them, placing it in the common core. Iterate to a terminal family of distinct petals of common size \(t\). If its core has size \(c=b_0-t\), the number \(M'\) left is at least \(M q^{-c}\ge4 q^t\) for \(q\ge1\). In particular \(t>0\). For all nonempty \(S\) the fraction of terminal petals containing \(S\) is at most \(q^{-|S|}\). The fixed marks lift the common support core to a single signed word on the row, as needed above.

Select once a subset of source coordinates independently with probability \(p_0=A_k/q\) where \(A_k\) is a sufficiently large constant. For large \(N\) this is below one. Let \(Z\) count contained terminal petals. Then \(\mathbb E Z=M'p_0^t\ge4A_k^t\), and for independent uniform petals \(U,V\),
\[
\frac{\mathbb E Z^2}{(\mathbb E Z)^2}
=\mathbb E p_0^{-|U\cap V|}
\le [1+(p_0^{-1}-1)/q]^t
\le(1+A_k^{-1})^k .
\]
Expand over subsets of \(U\) and use the spread property, which includes the event \(U=V\). Choose \(A_k\) with the final bound at most \(1+1/16\); Chebyshev gives probability at least \(3/4\) of containing two or more petals. Two different captured petals yield two actual points on the row; subtracting cancels the exact same core, and gives the claimed physical word.

Independently color every source index uniformly into \(L\) bins. Each single bin is a Bernoulli set of density \(1/L\) on the indices. It stochastically contains the union of \(J=\lfloor q/(A_k L)\rfloor\) independent selections at \(p_0\), since that union has density at most \(Jp_0\le1/L\) and independent membership across indices. The bin fails on a given row with probability at most \(4^{-J}\). Here \(q\gg_m N^{2/k}\) on *every* target row, so the union bound across all rows and bins is \(o(1)\). A standard binomial tail bound puts every size at most \(C_m(s/L+\log N)\) simultaneously. No assumption of independence between different bins or different physical rows was used.

## Determinants with directional-nullity dimension

For bin \(j\), put \(n_j=|P_j|\) and let \(u_j\) be the nullity of its \(n_j\) augmented valuation columns \((1,\mathbf v(r_i))\) over the rationals. For **every** unused \(r\) there is a vector \(d_{jr}\) of mass at most \(2k\) in this same kernel with
\[
 0\ne d_{jr}\cdot X_j,\qquad d_{jr}\cdot Y_j=r\, d_{jr}\cdot X_j .
\]
Here \(X_j,Y_j\) are the original physical coordinates of this bin's palette representatives. For each bin choose \(u_j\) coordinate positions injective on its kernel. The projections of all these \(d_{jr}\) are still short integer vectors, with distinct directions forcing distinct projected words, since the originals are recovered linearly. Thus \(N-|P|\le C_m(1+u_j)^{2k}\) **in every bin**. Moreover \(\sum_j u_j\le |P|-\operatorname{rank}_{\mathbb Q}\{(1,\mathbf v(r_i)):i\in P\}\), by the direct sum of disjoint supported subkernels. For example all-law failure requires a deficit from full palette rank of at least \(N^{\tau+1/(2k)-o(1)}\). These estimates are necessities; they do not force small affine rank of a polynomial fraction of the directions.

The [square projective-minor argument](dot-ac-slopes-disjoint-projective-minors.md) now applies in just \(u_j\) effective columns on each side, **on all the same surviving directions**. Precisely, on any more than \(u_j^2\) of them replace directions by their formal Laurent monomials in a multiplicative basis of the slopes. A kernel vector of the formal incidence block \([-r d_{jr},d_{jr}]\) can be chosen distinguishing all its non-identically collapsed rows. A monomial valuation separating the slopes takes at most \(h\) values in an \(h\)-dimensional rational span, so if the collapsed-row span has codimension \(h\) in the row-vector span, at most \(h^2\) rows survive. Delete those survivors and repeat on the smaller span. Positive drops sum to at most \(u_j\), and their squares to at most \(u_j^2\). Thus a nonempty subsystem remains whose generic kernel collapses all rows. It has full rank \(2d\) in twice its intrinsic row-vector dimension \(d\), by restricting to coordinate pivots; pick a square nonsingular formal minor of that size. The actual kernel has a noncollapsed realization, so this same determinant vanishes numerically. Its coefficient mass is at most \((4k)^{2d}\) (row mass bound); it is a homogeneous projective relative invariant by the full two-column-block construction in the linked proof.

One bin alone therefore yields at least \((N-|P|-u_j^2)/(2u_j)-1\) **target-row-disjoint** certificates by repeated extraction (when the bound is positive). Their source coordinates remain among that one preselected bin. With \(u_j\le O_m(N^{2\rho-\tau}+\log N)\), this improves the earlier size bound for each target certificate and its disjoint packing exponent whenever \(0<\tau<\min(2\rho,2/k)\). Across bins one may also form a *block diagonal* subsystem with one square certificate per bin: its numerical rank drops by at least \(L\) from generic rank. This last assertion is about the selected subsystem and need not be algebraic independence or codimension \(L\) of a shared slope variety.

**Limits and quantifiers.** The savings \(2/(2m-1)\) decrease as \(m\) increases. Positive slope rank of order \(\log N\) or larger can still be far below every bin size; sparse physical secant constraints need not contradict that. No open original Slopes/Shifts or full integer ES theorem is inferred. \(B\) does not enter Slopes.
