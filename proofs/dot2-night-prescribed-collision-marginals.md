# Arbitrarily prescribed collision marginals and the finite-list offset barrier

**PROVEN.** Failure at fixed moment \(m\) gives a symmetric exact collision coupling for every prescribed common marginal on actual physical identities, with optimal total correlation at most \(2\rho m\log N\). This applies to true Slopes, true Shifts, or any of their projected tests (with the appropriate minimum energy). It implies entropy packing for heterogeneous affine pencils even though their marginal laws need not agree. The finite-root list count alone still falls far short of the desired rational Shifts conclusion.

## An exact variational identity

Let \(S\) be a finite set of physical identities with values in an abelian group, \(r=2m\), and \(\mathcal C\subset S^r\) be the actual equality of the group products (or sums) of the two \(m\)-slot lists. Put \(e_*=\min_\nu\nu^{\otimes r}(\mathcal C)>0\). For any prescribed marginal \(\xi\) on \(S\),
\[
 \min\{D(Q\|\xi^{\otimes r}): Q(\mathcal C)=1,\ Q_j=\xi\ \forall j\}\le-\log e_*,
\]
and the supremum of the left side over \(\xi\) equals \(-\log e_*\). There is no assumption of optimizer uniformity or of distinct label values for different identities.

Restrict to the support of \(\xi\) and put \(R=\xi^{\otimes r}\). A feasible coupling is obtained by sampling one shore and copying it to the other. The finite convex conjugate formula (equivalently, Lagrange duality for entropy on a probability simplex with linear marginal constraints) gives the minimum as
\[
 \sup_{f_1,\ldots,f_r}\left[\sum_j \xi f_j
 -\log\sum_{w\in\mathcal C}R(w)e^{\sum_j f_j(w_j)}\right].
\]
The dual equality also holds at boundary marginals by restricting support or taking limiting potentials; here a strictly positive feasible point on \(\mathcal C\cap(\operatorname{supp}\xi)^r\) exists: put a sufficiently small positive atom on every collision word, symmetrize, then fill the remaining common marginal with identical copied lists. The objective is concave in the potentials and invariant under permutations within shores and exchange of shores, a transitive group. Average the potentials to one \(f\). With \(Z=\xi e^f\) and \(\nu=\xi e^f/Z\), the expression is \(r(\xi f-\log Z)-\log\nu^{\otimes r}(\mathcal C)\le-\log e_*\) by Jensen. Conversely for \(\xi\) any minimizing law, data processing to the event \(\mathcal C\) gives the opposite inequality for every such \(Q\). Symmetrize \(Q\) by convexity.

Its total correlation is \(rH(\xi)-H(Q)\). By entropy Shearer (sum the chain-rule conditional entropies of all subsets of each given shore type), a marginal on any \(a\) specified slots of the first shore and \(b\) of the second costs at most \((a+b)/(2m)\) times the total correlation. In detail the collection of all \((a,b)\) and \((b,a)\) subsets covers each of the \(2m\) coordinates equally often, and by exchange symmetry every subset has the same entropy; the chain rule gives the displayed factor. Thus on failure, balanced \(k+k\) marginals have total correlation at most \(2\rho k\log N\), for every prescribed physical common marginal. This does not claim that a collision coupling exists with all roles prescribed differently.

## Offset packing with controlled diagonal mass

Fix \(m\ge3\), one actual scalar link \(H_i\) for each of \(T\) distinct offsets with positive normalized coordinate \(\lambda_i(h+\theta_i)\), and a prior \(\pi\) on those links. Use any shift law \(\xi_i\) supported on the actual \(H_i\), and pick the exact-collision couplings above with costs at most \(c_i=-\log e_{*,i}\). Under all-law failure \(c_i\le2\rho m\log N\): a successful projected law would lift to a successful original law, since original equality implies projected equality. Let \(I\) be the link, \(W\) its coupled word, \(\bar\xi=\sum_i\pi_i\xi_i\), and \(a=(\bar\xi)^{\otimes 2m}(\text{additive balance})\). All words are additively balanced. Comparing to \((\bar\xi)^{\otimes2m}\) conditioned on that event and using the exact slot marginals gives
\[
 I(I;W)\le \sum_i\pi_i c_i+2m I(I;W_1)+\log a .
\]
Indeed average relative entropy to the common reference equals \(I(I;W)\) plus a nonnegative reference divergence; summing the log likelihood ratio from \(\xi_i\) to \(\bar\xi\) gives exactly \(2mD(\xi_i\|\bar\xi)\), with no penalty conditional on a possibly rare event.

If the two multisets in an additively balanced word differ, the two monic products \(\prod_j(X+h_j)\) have nonzero difference polynomial of degree at most \(m-2\). Thus at most \(m-2\) numerical offsets can generate that word in a true scalar projection. A diagonal word can permit all \(T\). If \(d\) is the coupled diagonal probability, \(H(I\mid W)\le d\log T+(1-d)\log(m-2)\). With \(\pi\) uniform, combine this with the preceding inequality to bound
\[
 (1-d)\log\big(T/(m-2)\big)\le 2\rho m\log N+2m I(I;W_1)+\log a .
\]
Data processing to the diagonal gives \(d_i\log(1/D_m(\xi_i))-\log2\le c_i\), where \(D_m\) is the iid multiset-diagonal probability. With uniform \(H_i\) of size at least \(N^\beta\), \(D_m(\xi_i)\le m! N^{-\beta m}\) and \(d_i\le2\rho/\beta+o(1)\). This can be used without finding a common source optimizer.

For a genuine pencil with \(x=u(h+t),y=v(h+q)\) where the second center profile on all compared links is fixed as a function of \(h\) up to a common scalar per link, two normalizations give a two-pole analogue: the first polynomial is as above, and the second is \(\prod(X+h_j)-c_W\prod(X+h'_j)\) with \(c_W\) determined by the center profile and the word. The latter is nonzero and of degree at most \(m\). Thus at most \(m(m-2)\) distinct ordered pole pairs are possible; with constant centers and distinct two poles the count is \((m-2)(m-3)\). This variant does not permit an arbitrary link-dependent center profile.

## A sharp abstract limitation

Fix \(m\) with \(2\rho m-1>1\), let \(N\) tend to infinity and choose a prime \(p\asymp N^{2\rho m-1}/(8m^2)\) with \(p\le N^{2\rho m-1}/(4m^2)\) by Bertrand. Let \(g\) generate \(\mathbf F_p^\times\). For \(H=\{1,\ldots,N\}\), each \(t\in\mathbf F_p\setminus(-H)\) defines abstract positive labels in \(\mathbf Z\times\mathbf Q_{>0}\):
\[
 h\mapsto (h,2^{\ell_t(h)}),\qquad 0\le\ell_t(h)\le p-2,\quad g^{\ell_t(h)}=t+h\pmod p.
\]
Every \(m\)-sum/product terminal lies in at most \(m^2Np\) values, so every law fails the energy threshold \(N^{-2\rho m}\) on every offset. Nevertheless an additively balanced nondiagonal word can collide on at most \(m-2\) offsets: equality of integer log sums implies equality of field products and the corresponding monic difference polynomial remains nonzero over \(\mathbf F_p\), since all \(h<p\) are distinct. Thus \(\asymp N^{2\rho m-1}\) identical-support failed offsets actually saturate the abstract root-list exponent. A characteristic-zero affine leg is not a finite-field logarithm, so this is not a rational Shifts counterexample. It rules out a purely entropy/list-size route at those exponents without additional arithmetic.

A small exact check at \((p,N,m)=(71,7,3)\) examined 208 distinct equal-additive unordered multiset pairs over 64 offsets each (13,312 evaluations); all root lists had size at most one. Diagnostic only. No Lean certificate or proof of general AC.


## Variable physical centers and witnessed-slot entropy

On genuine two-leg pencils with a fixed first center at the pin, allow the opposite center assignment \(C_i(h)\) to vary arbitrarily with pencil and physical shift. For an exact coupled word \(W\) include the auxiliary variable \(U=\prod C_I(h_j)/\prod C_I(h'_j)\) (reverse the quotient if the chosen shore convention reverses the second affine equation). The non-diagonal word and \(U\) list at most \(m(m-2)\) distinct ordered pole pairs: the first polynomial is fixed by \(W\) and has degree at most \(m-2\), the second is \(\prod(X+h_j)-U\prod(X+h'_j)\), nonzero and of degree at most \(m\). The previous inequality for a uniform prior thus acquires the term \(H(U\mid W)\) on the right, and replaces \(m-2\) by \(m(m-2)\). Exact slot marginals bound this added cost by \(2m H(C_I(h)/c_I\mid h)\) for any per-pencil multiplicative baseline \(c_I\). More generally divide also by any per-pencil group character \(\chi_I(h,h+t_I)\) of the first scalar law: its signed product cancels exactly, giving the same bound on the conditional entropy of the residual center profile. This is a genuine center-heterogeneous estimate, not the assertion that this entropy is small without a new argument.

A separate consequence of the exact physical marginal is a geometric-mean partner bound with witness types. For a tagged label \(x\) and type \(j\), let \(R_{j,x}\subset S^{k_j}\) be a relation on distinctly indexed other slots (their label values may repeat). Let \(p_{j,x}\) be the largest mass of \(R_{j,x}\) under a coupling with all \(k_j\) marginals \(\xi\), and let \(L_j(W,x)\) be the largest number of slot-disjoint witnesses of that type in a word avoiding the tag. Write
\[
  w_k(L)=\int_0^1(1-(1-u^k)^L)\,du.
\]
For \(J_0\) types and a uniformly chosen tagged slot in a prescribed-marginal \(Q\),
\[
 {\bf E}_{Q,\mathrm{tag}}\max_j\left[w_{k_j}(L_j)\log^+\frac1{(2m)^{k_j}p_{j,x}}\right]
 \le \frac{-\log e_*}{2m}+\log(1+J_0).
\]
Ignore types of zero capacity with zero actual witnesses (by finite marginals; words outside the positive support need not be considered).

To prove the bound, randomly order the slots and use the chain decomposition of total correlation into the information between a slot and its past. Conditional on the tag \(x\), compare its conditional past law with the unconditional past reference. Under the reference the probability of seeing a given type is at most \((2m)^{k_j}p_{j,x}\) by the exact marginals and a union bound, not an independence assumption. Give the past the maximum logarithmic score over the hit types, or zero. The reference expectation of its exponential is at most \(1+J_0\), so the relative entropy is at least the conditional expected score minus \(\log(1+J_0)\). For fixed actual word and tag, independent random order priorities put at least one of \(L\) disjoint \(k\)-witnesses entirely earlier with probability \(w_k(L)\). Choose the type maximizing this product before averaging the order, then average the tagged slot. On failure the first term is at most \(\rho\log N\). This allows localization to generic words; demanding two witnesses in every diagonal would normally make the capacity bound vacuous.

For a genuine homomorphism \(f_x\) with \(f_x(x)\ne0\), put \(A_x=\{y:f_x(y)\ne0\}\) and \(B_x=\{y:|f_x(y)|>|f_x(x)|/d\}\) with a fixed integer \(d\ge2\). Every exact signed word either contains another \(B_x\)-label or must include at least \(d\) other \(A_x\)-labels, by the triangle inequality. These are one-slot witness types with presence probabilities before the tag at least \(1/2,d/(d+1)\), respectively. Hence a sufficient certificate for AC is
\(\xi(B_x)\le N^{-2\rho-\varepsilon}\) and \(\xi(A_x)\le N^{-(1+1/d)\rho-\varepsilon}\) for all positive-mass \(x\). All original physical IDs and the same law on both shores are retained. The profile of amplitude thresholds \(t_1,\ldots,t_{2m-1}>0\) with sum at most one yields the analogous minimum over \(j\) of \([j/(j+1)]\log^+(1/(2m\,\xi\{|f_x(y)|\ge t_j|f_x(x)|\}))\) at cost \(\log(2m)\). Sort the other amplitudes and apply the same triangle inequality. This is not a proof of abundance of such probes.

## True separation from binary probes on one physical family

Take \(R\asymp N^{7\rho/4}\) classes, \(D\asymp N^{3\rho}\) sign vectors per class of length \(q=O(\log D)\), with pairwise absolute dot product \(\le q/2\) (independent random signs and the exponential tail bound give such lists). For each class choose its own \(q\) private primes and let \(u\) be the product with the indicated \(\pm1\) exponent vector. Real designated Shifts labels \((1,u,1)\) arise by taking \(x=c_0u\in(0,1/4)\) via a common small positive rational center \(c_0\), and giving each \(y=x+1\) its own covering center. Pad the \(N\) rows with generic fresh endpoints to \(bN^2\) physical pairs each, \(b=RD+1\le N\). On the uniform designated subfamily, use dot product with the corresponding sign vector on its class's valuations. The own magnitude is \(q\), all other in-class magnitudes \(\le q/2\), and all other-class magnitudes zero. For \(d=2\) the strong and active partner masses are \(1/(RD)\) and at most \(1/R\); the new criterion succeeds at exponent margin \(7\rho/6-\rho>0\). There is also a direct iid check: no singleton class in a collision, and a class occupied twice must repeat the exact label; partitioning the \(2m\) slots by class gives energy at most \(\operatorname{Bell}(2m)\max((RD)^{-1/2},R^{-2/3})^{2m}\).

By comparison, any binary single-marker linear probe with nonzero own value gives a directed partner relation on the designated labels, taking partners of nonzero value. In the underlying undirected graph an independent subset gives a diagonal evaluation matrix, so its size is at most \(Rq+2=N^{7\rho/4+o(1)}\) from the rank of the physical log vectors (allowing a constant coordinate). For any reweighting \(\xi\), write \(p_x=\xi(A_x)\), and let \(\alpha\) be this independence bound. For \(U=\{x:p_x\le t\}\) of mass \(M\), the directed neighborhoods have weighted density at least half of the undirected ones, and the latter is at least \(M^2/\alpha\): exponential random priorities of rates \(\xi(x)\) select independent local minima, and Cauchy applied to their expected count gives the inequality. On \(U\) the directed density is at most \(tM\). Thus \(\Pr_\xi(p_x\le t)\le2\alpha t\), and integrating yields \({\bf E}_\xi\log(1/p_x)\le\log(2\alpha)+1\). This misses the \(2\rho\log N\) binary marker threshold on the designated family for every linear probe choice and reweighting. This is a separation of certificate mechanisms, not a limitation of all other AC techniques or a claim about the padded part. No Lean certificate.
