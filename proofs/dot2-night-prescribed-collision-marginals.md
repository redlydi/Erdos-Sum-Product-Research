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
