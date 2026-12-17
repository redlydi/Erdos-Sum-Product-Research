# Round XVII: all fixed moments in true triple-bin symmetric-index charts

**PROVEN.** A rank-free conditional Shifts criterion for every fixed moment. No Jacobian rank, supplied low-rank prime group, polynomial physical height, or common opposite center is assumed. The supplied hypothesis is a bounded-rank polynomial-index chart for the **symmetric three-leg sum** in one genuine triple-product bin. This does not assert such a chart occurs in arbitrary physical configurations.

Fix \(P,Q>0\) rational with a smooth positive triple bin as in [the exact triple-bin formulas](dot-ac-round-14-triple-bin-cross-curves.md):
\[
 abc=P,\qquad(1+a)(1+b)(1+c)=Q.
\]
Let \(K_0=Q-P-1\). On any physical Shifts star of fixed shift, consider \(M\) distinct actual parameters \(a>0\) which admit rational completions on this one bin, and suppose their symmetric indices \(s=a+b+c\) belong to an arbitrary rational affine GAP of at most \(d\) generators, with integer side lengths at most \(D\). Fix \(d,m\) as \(D\) grows. Then the uniform law on these actual edges has
\[
 E_m\ \le D^{o_{d,m}(1)} M^{-m}.
\]
The bound holds for either fixed shore of the star, with arbitrary assignments at the other shore. One can strengthen it to a weighted \(\Lambda_{2m}\)-style bound for every probability law on those physical edges:
\[
 E_m(\mu)\le D^{o_{d,m}(1)}\big(\sum_e\mu(e)^2\big)^m .
\]
The same counting gives that bound for the additive scalar energy of either raw coordinate \(a\) or \(a+1\). For \(D=N^{O(1)}\), a chart with \(M\ge N^{2\rho+\epsilon}\) on a true star certifies AC at each fixed \(m\).

## 1. The actual scalar cubic

Put \(s=a+b+c\). Since \(ab+ac+bc=K_0-s\), every leg of the triple satisfies
\[
 f_s(X)=X^3-sX^2+(K_0-s)X-P=0.
\]
In particular \(f_s(0)=-P\) and \(f_s(-1)=-Q\). Conversely \(s\) is uniquely determined by the nonzero positive leg \(x\):
\[
 s=\frac{x^3+K_0x-P}{x(x+1)}.
\]
At most three distinct legs occur at each index \(s\). The discriminant of \(f_s\) is a polynomial in \(s\) with leading term \(s^4\), so at most four distinct index values have repeated roots. Discard these during the argument (at most twelve actual legs); they can be handled as singleton exceptions in the weighted bound. After normalizing the fixed physical shift, the scalar available on one fixed shore is a common nonzero multiple of \(x\) or \(x+1\); a true pair-label multiplicative collision implies a collision of that scalar.

## 2. Simultaneous small-height specialization of all bounded-order identities

Choose one index word per distinct \(s\) in the affine GAP. Regard its common shift and generators and \(P,Q\) as variables, a bounded number depending only on \(d\). For every true additive or multiplicative scalar \(m:m\) collision among selected physical labels, insert the following polynomial equation. Expand its two sides' difference in formal roots of the participating cubic equations (or one plus those roots). Take the product over all independent choices of one root per slot. This is a polynomial in the chart parameters: symmetric polynomials in the three roots of each occurrence are integer polynomials in the monic cubic coefficients. There are at most \(3^{2m}\) factors. Degrees are \(O_{d,m}(1)\) and coefficients have magnitude \((2D)^{O_{d,m}(1)}\), since each index word has bounded integer coefficients. The polynomial vanishes at the original parameters. The construction permits repeated index values, including repeated physical labels. It does not need to preserve which sign or branch of a root gave a collision.

Require all the retained index sums to stay distinct, their cubic discriminants to stay nonzero, and \(P,Q\ne0\). There are at most \(D^{O_d(1)}\) such inequations, of bounded degree. Apply the bounded-parameter arithmetic specialization argument from [the projective chart proof](integer-round-16-projective-cross-chart-intersections.md) (effective affine arithmetic Bézout and bounded-degree Chow slicing on a component not contained in any forbidden hypersurface): there is a number field \(K\) of degree \(O_{d,m}(1)\) and one common specialization of all the parameters, with logarithmic heights \(O_{d,m}(\log(2D))\), preserving every equality polynomial and every inequation. Positivity or rationality of the new roots is not required. In particular every actual collision has *some* specialized assignment of roots satisfying that relation, since the finite product of differences is zero in a field. We do not assert simultaneous choices of a specialized root per actual label.

There is one common finite set of rational bad primes of size \(O_{d,m}(\log(2D)/\log\log(3D))\) containing primes of denominators of the specialized coefficients and of norms of the numerator and denominator ideals of \(P,Q\). This follows from bounded field degree, the height product bounds for the fixed number of coefficients, and the elementary lower bound for products of distinct primes.

For each retained specialized \(s\), let \(L_s\) be the splitting field of its cubic over \(K\). Degrees over \(K\) are at most six. Every cubic root \(x\), and every \(1+x\), in \(L_s\) is a unit outside the primes over the common bad-prime set: both satisfy monic cubics with coefficients integral there and constant terms units (\(-P\) and, for the shifted cubic, \(-Q\)). Their logarithmic heights are \(O_{d,m}(\log(2D))\) by the elementary height bound for roots of monic bounded-degree polynomials. By the [uniform bounded-height unit count](integer-round-17-bounded-height-unit-scarcity.md), any one field \(L_s\) has at most \(D^{o(1)}\) possible such scalar values. Each root determines \(s\) by the displayed rational inverse; \(x+1\) likewise. Consequently each fixed splitting field occurs for at most \(D^{o(1)}\) different specialized indices. Also all reducible cubics have at least one root in \(K\); the same estimate in \(K\) shows there are only \(D^{o(1)}\) such indices in total. These estimates count index values, not just field names.

## 3. Distinct splitting fields isolate the nontrivial orbit component

Work in the compositum \(L\) of the finitely many splitting fields over \(K\), and write \(G=\mathrm{Gal}(L/K)\). There is no bounded-degree assertion about this full compositum. The group is finite, so its representations over \(\mathbb Q\) are semisimple. An irreducible cubic over \(K\) has transitive Galois group \(C_3\) or \(S_3\). Its three-point permutation representation over \(\mathbb Q\) splits as the trivial representation plus a two-dimensional irreducible faithful representation of that quotient. When inflated to \(G\), the nontrivial irreducible component has kernel exactly \(\mathrm{Gal}(L/L_s)\). Distinct splitting fields therefore give nonisomorphic nontrivial irreducible components, even if they share a quadratic subfield.

For additive relations the map from the permutation module to the additive \(\mathbb Q\)-vector space \(L\), sending basis vectors to the respective roots (or their shifted values \(1+x\)), is equivariant. Its restriction to the standard component is nonzero because the roots are distinct, and hence is injective by irreducibility. The projection of any one root to that component is nonzero. Thus a relation involving just one occurrence of an index from a given irreducible splitting-field class, with all other slots belonging to different fields or reducible cubics, cannot hold **unless a reducible slot contributes the same component**. We shall conservatively treat all reducible-slot indices as exceptional and account for their component support below.

For multiplicative relations apply the analogous map into the \(\mathbb Q\)-vector space \(L^\times\otimes_\mathbb Z\mathbb Q\) (use additive notation for its group law). The standard component has zero image precisely when every quotient of two conjugate roots (respectively shifted roots) is torsion. This last case can occur for only \(O_{d,m}(1)\) specialized values of \(s\): the ratios of the three roots are roots of unity of bounded algebraic degree in \(L_s\), and their product is \(P\) (respectively the three shifted roots have product \(Q\)). A choice of the two ratios and the fixed product leaves at most three possibilities for the first root, and hence for \(s\). All such torsion-degenerate indices are exceptional. In every other case the standard component injects, so a genuine multiplicative equality (mapped into the vector space) cannot have a singleton field-class occurrence once other slots' irreducible components are accounted for.

A reducible cubic has splitting group of order at most two, and every irreducible component of its orbit representations is one-dimensional over \(\mathbb Q\); hence it cannot contribute any of the two-dimensional faithful standard components above. The same holds for any chosen root of a reducible cubic. The torsion-degenerate irreducible cubics, in multiplicative counting, have only trivial image, so they likewise cannot contribute. For additive counting we need not mark torsion-degenerate cubics exceptional at all. Alternatively, in both counts merge an exceptional irreducible field with its entire field class; there are \(O(1)\) such classes, each containing \(D^{o(1)}\) indices. This safe convention also removes any possible interference.

Because each physical collision admits some specialized assignment of roots, the resulting necessary restriction on its index slots is unconditional: every nonexceptional splitting-field class occurring in the tuple has multiplicity at least two. This deduction does not require the assignment to be consistent for different collisions.

## 4. Count slots, with optional weights

The class of all exceptional index occurrences (reducible or torsion-degenerate plus their fields, and discarded original singular indices) has at most \(D^{o(1)}\) physical edges on the actual star. Every other splitting-field class also has at most \(D^{o(1)}\) edges, since each \(s\) has at most three distinct legs. Put \(F=D^{o(1)}\) for the maximum of these bounds.

For uniform weights, every balanced \(2m\)-tuple has each nonexceptional class at least twice, with at most \(m\) such classes. A fixed slot partition with \(j\le m\) nonexceptional blocks has at most \(M^jF^{2m-j}\) assignments (choose the first edge per block freely, then the remaining edge occurrences from its class, and the exceptional slots from their list). Summing over the bounded number of templates gives \(O_m(F^{2m}M^m)\). Dividing by \(M^{2m}\) proves the stated energy bound.

For weighted counting let \(q_c\) denote total mass in each class, \(q_{\rm exc}\) the exceptional mass. Each nonexceptional block of size \(k\ge2\) costs, when distinct-class restrictions are dropped, at most
\(\sum_c q_c^k\le(\sum_c q_c^2)^{k/2}\).
Each exceptional singleton costs at most \(q_{\rm exc}\). The class-size bound and Cauchy–Schwarz give \(\sum_c q_c^2+q_{\rm exc}^2\le F\sum_e\mu(e)^2\). Thus summing over templates gives the displayed weighted bound. For singular indices, direct triangle inequality in the scalar \(L^{2m}\) Fourier norm incurs only a constant factor since their number is bounded: the above classification applies on the nonsingular subset and exceptional singular labels can be added afterward in this way.

The additive statement uses the same class-counting without multiplicative torsion cases. A product collision of the actual full normalized pair necessarily collides in the accessible fixed-shore scalar; therefore the uniform and weighted scalar upper bounds imply the claimed true-edge energy bounds. No false independence of the opposite-center assignments was used.

**Remaining gap.** The proof does not extract a short symmetric-index GAP or a rich triple bin on an arbitrary dense Shifts graph, nor does it combine arbitrarily many unrelated bins in one bounded-parameter specialization. It addresses all fixed moments of the supplied chart, independent of Mordell–Weil rank.
