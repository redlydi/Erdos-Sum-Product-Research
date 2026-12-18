# Round XXVIII: multiplicative restriction *modulo* an arbitrary low-rank nuisance

**Theorem.** Assume only the rank-independent compressed-family stopping lemma from the auxiliary Goel--truncated Vojta geometry, exactly as stated and sourced in [our weighted unit-equation proof](dot-ac-round-8-conditional-weighted-shifts.md). Let T be a finite set of rational nonzero tuples satisfying a fixed nondegenerate unit equation of n variables (fixed arbitrary nonzero rational coefficients). For any subgroup H of finite rank s in the ambient multiplicative group and any fixed even p=2m and epsilon>0,
\[
 \left\|\sum_{t\in T} w_t\chi_{tH}\right\|_{L^p(\widehat{G/H})}
       \le C_{n,m,\epsilon}\exp(\epsilon s)|T|^\epsilon
                                \left(\sum_{t\in T}|w_t|^2\right)^{1/2}.       \tag{1}
\]
The characters indexed by tH can repeat: their coefficients are not first combined on the right. H need not be saturated, and heights, exponents, coefficients and its finite index in its saturation are not parameters in the bound. Formula (1) is stronger than restriction on the original group: equal products modulo H need not be equal over the rationals. A general Fourier restriction bound does *not* remain valid upon quotient without this argument.

It suffices to treat the positive ambient group, by partition into coordinate sign classes and by adjusting the signs of the equation. For a common orthant the comparison of two equal-length products modulo H is the same as for its positive translates modulo the positive part of H. Restricting to the finitely generated group on the supports and intersecting H there also leaves all even moments unchanged. We write underlying product groups multiplicatively.

## Rare-place tree, including bad branches

Keep the original rare-prime tree on the actual unprojected tuples: split whenever the nonunit p-valuation vector occurs on a nonempty fraction less than alpha. Write K for the common zero-valuation subgroup in the ambient group. For clarity write v for the vector-valued valuation here, not the Fourier exponent p.

* If H is contained in K, the split descends to K/H in G/H. The ordinary Fourier piece is subgroup conditional expectation and the rare piece has zero conditional mean. Squared L^p smoothness gives norm² <= norm²(ordinary)+(p-1)norm²(rare). This is valid for arbitrary coefficients as in the [original proof](dot-ac-round-8-conditional-weighted-shifts.md).
* Otherwise take the triangle bound, for 0<theta<1:
\[
 \|F\|_p^2\le(1+\theta)\|F_{\rm ord}\|_p^2+
                         (1+1/\theta)\|F_{\rm rare}\|_p^2.
\]
On the ordinary child every original point is in K. Its even moments modulo H equal its moments modulo H intersect K (all product comparisons are now in K). The rank of the new nuisance falls at least one, since v(H) is nontrivial in a torsion-free integer group. On the rare child keep H unchanged.

Along any path there are at most s obstructed ordinary steps. Every rare step, obstructed or not, reduces *actual* size by at least a factor alpha, and there are at most log|T|/log(1/alpha) such steps. Hence squared norm charges along every path are at most
\[
  (1+\theta)^s
  \max\{p-1,1+1/\theta\}^{\log |T|/\log(1/\alpha)}.                            \tag{2}
\]
No depth bound is asserted on cost-free ordinary branches. Choose theta first small relative to epsilon and alpha next small relative to epsilon,p,theta.

At each terminal leaf L of this tree with no rare prime, retain the top alpha/2 fraction by homogeneous height (or handle bounded-size leaves directly). Each active prime appears on at least alpha|L| original tuples, hence at least a constant alpha|L| on the part below the top slice, with harmless rounding for sufficiently large leaves. Summing prime weights there shows that the total log radical of the slice is at most O_n(alpha^{-1}) times its minimum 1+height. This is the compression condition of the cited stopping lemma; it concerns true rational tuple values before quotienting. The union of these slices covers a fixed positive fraction of T. Repeat the whole construction on the residual set O_alpha(log(2+|T|)) times. Triangle and Cauchy over the repetitions cost a square-root logarithm. Applying (2) to weights supported on selected leaf slices and adding their disjoint squared masses proves (1) provided that compressed slices satisfy it with arbitrarily small exponent and rank charges.

## Compressed slices: relative induction includes its own rank count

Use induction on n to prove the entire theorem (1). Single-variable solutions are singletons; bounded pieces are harmless, independent of s. By the rank-free compressed stopping lemma, the compressed set partitions into boundedly many bounded sets or sets satisfying one additional independent rational homogeneous linear equation in [1:x_1:...:x_n]. Subtract a multiple of the original relation to remove the constant from the new one. Partition again according to a *minimal* zero block I of this latter equation; |I|>=2. Fix i0 in I. The ratio homomorphism
\[
                  q(x)=(x_i/x_{i_0}:i\in I\setminus\{i_0\})
\]
maps the piece to a set V of nondegenerate solutions in fewer than n variables, uniformly in the chosen equation. In a fiber q(x)=v of one *actual* ratio value, combine the block I in the original equation. Its combined coefficient is nonzero by original nondegeneracy. The collapsed solution of arity n-|I|+1 is nondegenerate. On a fixed fiber the identification with the collapsed tuple is, after translation, a group isomorphism from ker q onto its remaining coordinates. All these standard variable drops precede any quotient.

The induced map of quotient groups is \(\bar q:G/H\longrightarrow qG/qH\). The restriction inequality for projection and fibers applies here without a splitting assumption. Indeed fix a character of ker(\bar q); its extensions to G/H form a coset of the dual of the image. Integrate first on this coset, applying the image-frequency bound with each fiber sum as its complex coefficient; then Minkowski in \(L^{p/2}\) and Haar disintegration bound the squared sum of the coefficient norms. This gives
\[
 \Lambda_p(\text{indexed piece mod }H)
   \le \Lambda_p(\{\bar v:\bar v\in V\bmod qH\}\text{ as distinct outputs})
       \max_{\bar v}\Lambda_p(\text{indexed }\bar q\text{-fiber at }\bar v).
\]
For image frequencies select one actual representative of each coset from V and invoke the lower-arity induction with any tolerance eta>0 and nuisance qH of rank <=s. Its bound is \(C e^{\eta s}|T|^\eta\).

For each fixed quotient image coset \(\bar v\), the number M of *actual* ratio values in that coset is at most \(C_\eta e^{3\eta s}\), for eta<1/6 after increasing the constant. To see it apply the same lower-arity result to those M distinct ratios, with nuisance qH and all weights one: all M projected characters are identical, so \(M\le C e^{\eta s}M^{\eta+1/2}\). In particular no separate S-unit cardinality theorem is required. Split the quotient fiber into its <=M actual ratio fibers, paying sqrt(M) by triangle and Cauchy. On each actual ratio fiber its moments modulo H only use product comparisons in ker q, so it has the collapsed lower-arity bound \(C e^{\eta s}|T|^\eta\) by using the subgroup corresponding to H intersect ker q. Translation factors, including an apparently moving combination coefficient, do not affect that uniform bound.

Together these estimates give compressed-piece loss \(C e^{(7/2)\eta s}|T|^{2\eta}\). Use Cauchy over the bounded partition. Take eta small compared with epsilon, then combine with the independently chosen path charges and logarithmic cover to finish (1). Constants in the compressed decomposition and the finite union may depend on n,epsilon,m, but not on T,H. The proof does not feed (1) back into its own arity.

**Checks and scope.** In particular a single coset of any rank-s subgroup contains at most \(C_{n,\epsilon}\exp(\epsilon s)\) distinct nondegenerate actual unit solutions, by (1) and the all-ones test with smaller tolerance. This familiar weaker type of cardinality conclusion is not assumed in the proof. Conversely a per-coset count alone would not have controlled moments among many distinct cosets. If H has rank O(log N) and \(|T|\le N^{O(1)}\), the entire quotient weighted cost is \(N^{o(1)}\) (in the fixed-parameter, arbitrary-exponent-slack sense). For samples producing multiple possible unit-equation witnesses, one may select one actual witness per desired distinct quotient output, but may not choose a different subgroup for every hidden outcome without paying for the choice. This theorem uses auxiliary geometry, not either Qiu affine estimate or a complete sum-product theorem.