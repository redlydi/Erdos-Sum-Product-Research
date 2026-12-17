# Slopes: weighted projected common prefixes and partly generic generators

This extends [Astra's common-prefix inverse](https://github.com/redlydi/Erdos-Sum-Product-Research/commit/979b66e222e9dd3f8a53e2832e545c922e0626a1). The inverse and its high-multiplicity argument were checked against the fixed-moment quantifiers. Its arbitrary-small *relative* rank is for each fixed compression threshold, not a bound of rank one. Below the measures need not be uniform, and only chosen index coordinates need genuine polynomial separation.

## 1. Common prefix with projected min-entropy

Keep the actual line charts \(x=b_r+v\cdot g_r\), where each actual point is assigned one index \(v\in[-H,H]^d\cap\mathbb Z^d\), and \(\log(2dH)=o(\log N)\). Each line has its own fixed coordinate subset \(I_r\subseteq\{1,\ldots,d\}\). Instead of a uniform law, take slope law \(\nu\) with \(\max_r\nu(r)\le N^{-\beta}\), and conditional point laws \(\mu_r\) such that the pushforward to \(v|_{I_r}\) has max atom at most \(N^{-\eta_I}\). Fix \(\beta,\eta_I>\rho\), \(0<\beta'<\beta-\rho\), \(0<\eta'<\eta_I-\rho\), \(m\ge1\) and a fixed compression threshold \(\gamma>0\).

If the two-additive-coordinate collision probability of this law is at least \(N^{-2\rho m}\), then at least \(N^{\beta'}\) lines each have a set of successful-continuation points whose projected indices have at least \(N^{\eta'}\) distinct values. The differences from a base point in each set have Astra's form with at most \(p_r\le\gamma d\) actual root differences on that line, a single common fixed list of boundedly many actual slopes, and the same polynomial degree and coefficient bounds as in that theorem.

**What changes in the proof.** Condition on additive collision. The relative entropy against the original iid law is at most \(2\rho m\log_2N\). Reveal slopes forward and points backward; the sum of expected slope and point divergences over positions equals this cost. The baseline point law at a position, given all slopes and subsequent points, is still \(\mu_r\). Choose a position and a fixed earlier slope prefix with combined average cost at most \(\rho\log_2 N\). Call a current slope good if some continuation has at least \(N^{\eta'}\) possible projected indices. If the good slopes numbered fewer than \(2N^{\beta'}\), their total baseline mass would be at most \(2N^{\beta'-\beta}\). The slope entropy cost is then at least \(u(\beta-\beta')\log_2 N-2\), with \(u\) their conditional posterior mass. A bad continuation confines its point to the preimage of fewer than \(N^{\eta'}\) projected indices, of baseline mass at most \(N^{\eta'-\eta_I}\). By the log-sum inequality its conditional point divergence is at least \((\eta_I-\eta')\log_2 N\). Weighted by \(1-u\) and added, this contradicts the cost bound for large \(N\).

For each good line choose a witnessing continuation; its suffix cancels on subtracting two completed collisions for different current points. The actual preceding slope prefix, and only that prefix, is common to all these subtractions. The rank/minor proof of the original inverse then applies to their actual supports without using weights. Discard its \(N^{o(1)}\) exceptional slopes. This proves the claimed projected version. Taking \(I_r\) to be all coordinates gives the max-atom version for arbitrary weighted point laws; fixed charts and corresponding caps at each position even allow separate independent slot laws in this inverse.

## 2. A positive theorem with arbitrary correlations in the other generators

Let \(L=\lceil\log_2N\rceil\), \(k=L^2\), assume \(d\to\infty\), and assume \(d\log_2(2H+1)\le C L\) for fixed \(C\). For each line write \(g_r=(u_r,v_r)\) according to \(I_r\) and its complement. Impose only this separation:
\[
 P(u_r,v_r)\ne0
 \quad\text{for every homogeneous integer }P(U,V)
 \text{ of degree }k,\ \|P\|_\infty\le(4dH)^k,\ P(U,0)\not\equiv0.
 \tag{*}
\]
Polynomial identities among the \(v_r\)'s alone are unrestricted. Some mixed identities also fail the test, so this is not arbitrary dependence between the two parts.

Under (*), the weighted law has two-additive-coordinate energy strictly below \(N^{-2\rho m}\) at every fixed moment for sufficiently large \(N\). Indeed if it fails, choose \(\eta'=(\eta_I-\rho)/2\) and set \(c=\eta'/(2C)\). In the projected inverse, the affine rank \(q\) of the projected good indices is at least \(cd\): any affine dimension-\(q\) subset of the index grid has at most \((2H+1)^q\) values by injective coordinate projection. From one line select \(q\) actual difference index rows with full rank on the \(I_r\) columns, so their values are \(w=A g_r\) with entries of \(A\) at most \(2H\).

Any difference of distinct Boolean sums of the degree-\(k\) monomials in \(w\) pulls back to a homogeneous integral \(P(U,V)\) of that degree. Its restriction to \(V=0\) is nonzero by full row rank of \(A_{I_r}\). Its coefficients meet the bound in (*), since
\[
 \|P\|_1\le \binom{q+k-1}{k}(2dH)^k\le(4dH)^k
\]
for large \(N\), using \(q\le d=O(L)\) and \(k=L^2\). Thus the logarithm in bits of the number of such Boolean sums equals \(\binom{q+k-1}{k}\).

On the other hand, with \(\gamma<c/2\), the common-prefix compression writes these same \(q\) differences using \(p\le \gamma d<q/2\) actual root differences and bounded-degree integer polynomial coefficients in a fixed number of common slope parameters; clear the shared denominator to the \(k\)-th power. The coefficient-slot count in [Astra's proof](https://github.com/redlydi/Erdos-Sum-Product-Research/commit/979b66e222e9dd3f8a53e2832e545c922e0626a1) gives at most \(L^{O_{m,\gamma,C}(1)}\binom{p+k-1}{k}\) bits. Its ratio to \(\binom{q+k-1}{k}\) tends to zero because \(q-p\gg d\to\infty\) and the binomial ratio is at most \((O_C(1)/L)^{q-p}\). This contradiction proves the claim at the same fixed moment.

**Nonvacuous correlations.** Prescribe \(v_r\) arbitrarily, with repetitions or any rational identities desired. Pick \(u_i=R^{(k+1)^i}\) with \(R\) sufficiently large after clearing the denominators of the prescribed \(v_r\)'s. Every allowable polynomial restricted to \(v_r\) is still nonzero when \(P(U,0)\ne0\): its top-degree \(U\)-part comes from the original terms containing no \(V\). Distinct \(U\) multi-indices encode distinct powers of \(R\), and the large base prevents their cancellation. Selected point laws still must supply enough distinct projected indices as quantified above. The theorem permits arbitrary identities within unused directions, not an extraction of suitable projected directions from every rational input.

## 3. Exact obstruction to deriving a common slope carrier from rank alone

Take slopes \(r_i=2^i\), \(1\le i\le N\), with \(N^2\) actual points on a line-specific arithmetic progression on every slope. Choose disjoint rational \(x\)-blocks, then distinct \(y\)-blocks via the intercepts. Along each line the full fiber has a rank-one difference model with the **same empty slope-parameter list**: \(x-x_*=j z_r\), with \(j\) integral and \(0\le j<N^2\). One may first encode the points by \(\lfloor\log_2(N^2)\rfloor\) binary generators and pad the remaining points, so this gives compression on a power-size binary fiber for every fixed relative threshold as \(N\) grows.

Nevertheless no subset \(U\) of these slopes of size \(N^\sigma\) for any fixed \(\sigma>0\) can be carried by a [bounded-parameter growing-degree model](dot-ac-fixed-parameter-growing-degree.md) meeting that theorem's budgets. Any \(m\)-fold product is a power of two whose exponent lies in \([m,mN]\), hence \(E_m^\times(\operatorname{unif}U)\ge1/(mN)\). At fixed \(m>1/\sigma\) the carrier bound \(N^{o(1)}|U|^{-m}\) contradicts this. The same reasoning excludes the one-radix carrier under its wider budget. The configuration has joint (AC) by the [progression-rich Slopes theorem](dot-ac-slopes-local-progression-theorem.md). Thus even exact rank-one compression on whole line fibers does not imply a common multiplicative slope carrier: a bridge needs a hypothesis that genuinely uses joint failure, or must certify energy through a different coordinate.
