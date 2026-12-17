# Rich-line transversals and weighted popularity of repeated Shifts increments

This continues the [ratio-transfer checkpoint](dot-ac-ratio-transfer-density-barriers.md) for rational (AC); neither the abundant-additive-collision case of Shifts nor unrestricted Slopes is settled here.

## 1. Slopes: extract using the actual lines

Fix \(m\ge2\). There is an additive \(B_m\) transversal on at least \(\gg_m\min(N,N^{4/(2m-1)})\) lines, and a joint \(B_m\) transversal on at least \(\gg_m\min(N,N^{5/(2m-1)})\) lines. Here \(B_m\) means unique \(m\)-term sums up to multisets, in the two additive coordinates for the first claim and all three label coordinates for the second. A transversal uses at most one label per slope.

Retain each slope independently with probability \(\theta\) and select one point uniformly and independently from each retained line. A nontrivial equality, after cancelling equal occurrences, is a signed relation on \(2\le k\le2m\) distinct slopes, with nonzero integer coefficients bounded by \(m\). For any ordered slope tuple and coefficient pattern, reveal all but two of the point choices. The two additive equations determine the remaining two abscissae uniquely: the determinant is the product of their two nonzero coefficients times the difference of the two slopes. Thus the conditional probability of an additive match is at most \(N^{-4}\). In the joint case the multiplicative relation on the slopes fixes the last slope uniquely from the others if it exists, because the slope is positive and its exponent is nonzero. Therefore the expected number of bad tuples is at most \(O_m(\sum_{k=2}^{2m}(\theta N)^k N^{-4})\) or \(O_m(\sum_{k=2}^{2m}(\theta N)^k N^{-5})\), respectively. Choose \(\theta N=c_m\min(N,N^{a/(2m-1)})\), with \(a=4\) or \(5\) and \(c_m\) small. The bound is at most half the expected number of retained lines. Delete one selected point per bad tuple; a realization retains the claimed number by expectation. The same count applies to one nonzero difference vector per slope, chosen from the \(N^2-1\) differences anchored at one fixed point, keeping the slope coordinate when needed.

For \(m=2\) one can retain **all** lines even using just the additive coordinates. Choose independently one representative per line. Each event for a particular slope tuple and nontrivial coefficient template has probability at most \(N^{-4}\) (or \((N^2-1)^{-2}\) with differences). It only depends on the choices on at most four slopes, so in the dependency graph has \(O(N^3)\) neighbors. The symmetric Lovász local lemma gives a simultaneous avoidance for large \(N\). More generally if, for a fixed \(m\), every slope belongs to \(o(N^4)\) balanced nontrivial multiplicative templates of length at most \(2m\), the same local lemma gives a full joint transversal at that moment. This is a sufficient relation-degree hypothesis, not a bound for arbitrary slopes.

An additive-only approach cannot by itself yield a size exponent bounded away from zero as \(m\to\infty\). For \(1\le i\le N\) use \(r_i=1+i/N\) and points \((2iN^2+j,\,2iN^2+(1+i/N)j)\) for \(1\le j\le N^2\). Both coordinate blocks are globally disjoint. The additive injective map \((x,y)\mapsto(x,N(y-x))\) puts all points in an integer box of side \(O(N^3)\), so there are \(O_m(N^6)\) additive \(m\)-sums. Any additive \(B_m\) subset has size \(O_m(N^{6/m})\). This does not refute joint (AC); these slopes have bounded rational height.

## 2. First-child-free Fourier weights

In [the splitting inequality](dot-ac-mixed-splitting-limits.md) the first child can have cost \(1\), every later child cost \(C=2m-1\). This follows by starting with the first piece alone, then repeatedly applying the one-sided smoothness inequality as each subsequent piece is added. At a prime valuation node the first child is the highest valuation, including a possible infinity level; at a magnitude node it is the smallest band. Write \(w_z\) for the reciprocal product of costs down to a singleton leaf \(z\). Then for any law \(\sigma\) on the leaves the energy is bounded by \((\sum_z \sigma(z)^2/w_z)^m\). In particular \(\sigma\) proportional to \(w_z\) gives the bound \((\sum_z w_z)^{-m}\). This supersedes the symmetric cost only as a better sufficient estimate.

Here a magnitude node requires a gap between the actual occupied bands: the minimum radius of each new band is greater than \(L\) times the maximum radius of all earlier bands. Merely placing neighboring points in adjacent geometric bins is not sufficient. In the first-variation calculation the same real center may be subtracted from all frequencies, since there are \(m\) positive and \(m\) negative frequency signs. A single frequency from the new band then cannot cancel the \(2m-1\) preceding centered frequencies.

The polynomial-box obstruction for **single difference vectors** survives the asymmetric improvement. Use the same nonzero integral coordinates \(|x_j|\le H\), exact untranslated prime tests and centered magnitude bands with ratio gap \(L=2m-1\). Set \(s=m^{-1/3}\) for large \(m\). At the first test of a coordinate and prime \(p\), charge \(a\log p\) to valuation \(a\). If the highest occupied level is \(k\) and \(z=p^{-s}\), the sum of cost reciprocals times discounts is at most
\[
 z^k+C^{-1}\sum_{a=0}^{k-1}z^a\le1
\]
since \(z\le1-1/C\) for large \(m\). Repeat tests have just one child. Total charge per path is at most \(k_0\log H\) for \(k_0\) coordinates.

For magnitude nodes let \(P=\prod_j(1+D_j)^s\) as in the earlier obstruction, with \(D_j\) the coordinate diameters. At a node with at least two bands the first band's diameter ratio \((1+D_{\rm first})/(1+D_{\rm parent})\) in the tested coordinate is at most \(1/2\) for large \(L\). If \(D_{\rm first}=0\), some other distinct integer value makes \(D_{\rm parent}\ge1\). Otherwise the first band's maximum centered radius \(R_1\) is at least \(1/2\), so the ratio is at most \((1+2R_1)/(1+(L-1)R_1)\le4/(L+1)\). The improved local sum of cost reciprocals times potential ratios is therefore at most \(2^{-s}+(3+6^s/(L^s-1))/C\) by the earlier geometric-tail bound. This is at most 1 for sufficiently large \(m\): the gain \(1-2^{-s}\) is of order \(m^{-1/3}\), and the added term is \(O(m^{-2/3}/\log m+m^{-1})\). Unary magnitude nodes simply have ratio at most 1. Iteration and telescoping as before yield \(\sum_z w_z\le(1+2H)^{k_0s}H^{k_0s}\). Thus the earlier polynomial-height rational Slopes family still defeats this difference-tree bound for sufficiently large fixed \(m\), while satisfying joint (AC) by other methods. This does not address recentering at prime tests or unrestricted quotient tests.

## 3. Weighted inverse for repeated Shifts increments

Within one fixed shift and normalized ratio \(\kappa\), let \(d=h/u\) be the increments of the center graph, with \(p_d=r_d/b\) where \(r_d\) is the edge multiplicity of \(d\). Use any adaptive additive valuation tree on the distinct \(d\)'s (clear denominators), with first-child-free weights \(w_d\) as in §2. For every fixed \(m\ge1\),
\[
 \sum_d w_d p_d^2 \le b^{1/m}.
\]
Indeed [the weighted center adjacency bound](dot-ac-ratio-transfer-density-barriers.md) gives \((\sum_d \sigma_d p_d)^{2m}/b\le E_m^+(\sigma)\). The Fourier split gives \(E_m^+(\sigma)\le(\sum_d\sigma_d^2/w_d)^m\). Apply both to the same law \(\sigma_d\propto w_d p_d\), and cancel the normalizer to obtain the displayed inequality. It does not impose a uniform popularity or \(B_k\) hypothesis.

For an exact cube of distinct prime generators with common rational scaling, testing each generator prime in turn splits into two levels and gives \(\sum_d w_d=(1+1/(2m-1))^d\), where \(d\) here is the cube dimension. If each increment is at least \(p_*\)-popular, then
\[
 p_*^2(1+1/(2m-1))^d\le b^{1/m}.
\]
Thus some density/popularity patterns are excluded even when the increments have many additive collisions. The bound is not strong enough to rule out arbitrary center budgets \(b\le N^B\), and gives no replacement for a universal joint energy law.
