# Terminal-adaptive joint mixed forecasts and closed-core expansion

**PROVEN necessary condition, not unrestricted Slopes.** This strengthens [the whole-collision joint forecast](dot-round-25-slopes-joint-mixed-address-expansion.md) in a different way: the source dictionaries may be selected AFTER the actual positive terminal and every adversarial deletion of its word fiber are known. No independent-book assumption is needed for the inequality here. It complements the [closed positive repair core](dot-round-25-slopes-closed-positive-terminal-cores.md), whose bundles in fact have this dependence.

Let \(j\le m\) be a fixed moment of the original uniform physical law \(U\), \(n=N^3\), \(p_j=U^{*j}\), \(e_j=\sum_t p_j(t)^2\). Assume \(e_m\ge N^{-2\rho m}\), and put \(\rho_j=\rho m/j\). Sample \(t\) from its true positive-terminal posterior \(p_j(t)^2/e_j\). Write \(P_t\) for the actual conditional positive word law, i.e. the ordered \(j\) physical records conditioned on their mixed sum being exactly \(t\).

## 1. All puncture square laws at a fixed terminal

For \(0\le k\le j\) put \(P_t^{(k)}\) for the law of \(k\) specified slots and
\[
           \Xi_{t,k}=n^k\sum_{\mathbf z}P_t^{(k)}(\mathbf z)^2 .
\]
Then the following identity holds for **every** \(k\):
\[
                  \mathbb E_t\Xi_{t,k}=\frac{e_{j-k}}{e_j},\qquad e_0=1.   \tag{1}
\]
Indeed \(P_t^{(k)}(\mathbf z)=n^{-k}p_{j-k}(t-\sum z_i)/p_j(t)\). Substitute, average over the actual terminal, and use translation invariance to sum over \(t\), then the \(n^k\) choices of \(\mathbf z\). A zero-mass terminal has all the relevant completion summands zero, so its omission is harmless. By Fourier log-convexity, the last \(k\) log-energy increments have average at most the average of all \(j\) increments. Hence
\[
                    \mathbb E_t\Xi_{t,k}\le e_j^{-k/j}
                           \le N^{2\rho_j k}.
\]
For \(1-O_m(1/\log N)\) of the terminal posterior, the deterministic estimates \(\Xi_{t,k}\le(\log N)N^{2\rho_j k}\) hold simultaneously for every \(k=0,\ldots,j\). By original exchangeability this is simultaneously every fixed subset of \(k\) coordinates, regardless of how its ordered list is chosen later.

Fix one such \(t\). Allow ANY retention \(0\le w\le1\) on the actual \(P_t\) words, symmetric or not, of mass \(\beta=P_t(w)>0\). Its normalized retained law has every \(k\)-marginal dominated coefficientwise by \(P_t^{(k)}/\beta\) (use the corresponding original slots). For any event \(A\) depending on \(k\) slots, even selected as a function of \(t,w\), Cauchy--Schwarz gives
\[
                  P_{t,w}(A)\le
                      \beta^{-1}\sqrt{\Xi_{t,k}\Pr_{\rm iid}(A)}
                  \le \beta^{-1}(\log N)^{1/2}N^{\rho_j k}
                                     \Pr_{\rm iid}(A)^{1/2}.             \tag{2}
\]
When using complement-measurable forecast dependence in (3), count ALL slots it reads in the stated k-slot test (or charge a separate catalog): the other random slots of the positive word are not free. The hypothetical iid law uses \(k\) original uniform labels, with \(t,w\) treated as fixed parameters; there is no assertion that the retained law is iid. This holds uniformly over every retention, event and terminal-dependent prediction fixed before testing the sampled word. No union over adversaries is needed. A finite catalog of adaptive masks can be union bounded, as usual.

In particular, given \(r\) exposed slots and \(k-r\) hidden slots, a rank \(d\) finite-catalog mixed linear prediction with joint address count \(N^\gamma\) on the hidden slots (including complement-measurable forecast dependence as in the companion note) has retained success probability at most
\[
                   C_m\beta^{-1}N^{\rho_j k+(\gamma-3d)/2+o(1)}.          \tag{3}
\]
For \(d_r\) independent slope-product and \(d_x\) independently solvable point constraints with the same list, replace \(3d\) by \(d_r+2d_x\). This is the original uniform conditional-pivot count, followed by (2), and is valid for arbitrary terminal-dependent forecast coefficient choices with the same measurability and catalog restrictions.

## 2. Arbitrary internal bundles at this same terminal

Suppose a source alphabet of at most \(N^{\lambda+o(1)}\) actual records, \(\lambda>0\), is chosen using \(t\) and the entire retained law (or indeed the known deterministic original configuration as well). It may be selected adversarially to optimize all repairs on that fiber. The *chosen* alphabet is fixed when the new sample is drawn, but individual representations using it may depend on the complete sampled word. Suppose chosen target slots \(I\) have full mixed bounded-coefficient, bounded-length source descriptions, optional bounded rational divisions, and write \(q_I\) for the number of distinct actual source records in their union. For a fixed alphabet the possible \(|I|\)-tuples implied by such descriptions number at most \(C_m N^{\lambda q_I+o(1)}\). Thus for \(\beta=N^{-o(1)}\), every fixed \(\epsilon>0\) gives
\[
 P_{t,w}\left[\exists\, I,\ \text{permitted descriptions with }
                  \lambda q_I<(3-2\rho_j)|I|-\epsilon\right]
                      \le N^{-\epsilon/2+o_m(1)}.                       \tag{4}
\]
We used (3) with \(k=d=|I|\), then union bound over the finitely many masks and bounded address counts. Crucially this bound is uniform over the chosen alphabet and \(w\) at this one good terminal. An entire alphabet chosen *after observing the sampled hidden word* is not covered; describing such a choice must be charged separately.

Apply it to an internal bundle of the closed positive core. Since \(t\) is now known, every positive repair \(B_z\) has \(z=t-\sum_{y\in B_z}y\). Thus (4) pays for the union of **only the positive puncture words**; no common anchor word for \(t\) is charged and no opposite word must be exposed. A Hall assignment as in the companion note gives at least approximately \((3-2\rho_j)/\lambda\) disjoint assigned source records per target, for every target subset of a typical retained word. A single jointly selected bundle may contain arbitrarily many possible positive repairs; (4) concerns every choice of such repairs on the sampled targets.

If there are \(K\le N\) predetermined (but terminal-dependent and mutually adaptive) bundles, their average bad-word probability has the same upper bound. Markov gives near-all bundles good for near-all retained words. More strongly choose a fixed \(2<\epsilon<3-2\rho_j\). Then a union bound over **all** \(K\le N\) bundles yields, on \(1-N^{1-\epsilon/2+o_m(1)}\) of the actual retained word law, simultaneous expansion for every nonempty target subset and every choice of repairs in every bundle, with strictly positive lower bound even for a singleton. This applies to the \(N^{1-\ell-o(1)}\) disjoint internal bundles of the closed-core theorem at its rate \(\lambda=\ell+o(1)\). A core retaining subpolynomial fraction of the original words is allowed, so this conclusion remains after any such adversarial deletion (choose the bundle family for that deletion before evaluating the retained probability).

One may also take a fixed number of independent words from the same retained terminal law. Products of the marginal square bounds in (2) give the identical rate for their combined specified slots, with the factor \(\beta^{-1}\sqrt{\log N}\) paid for each word. This is conditional independence of independently sampled words at a fixed terminal, not independence of repairs across different random slots of one word.

## 3. What this achieves and does not achieve

Closed terminal repair cores are stronger than isolated approximate quadrature, but a true high-energy positive word cannot then have all its punctures encoded by a tiny common subset of any chosen internal bundle. The required per-target address expansion is asymptotically \((3-2\rho)/(2\rho)\) for the late near-optimal books. Thus using the terminal itself to choose a shared arithmetic dictionary does not evade the information barrier. This is stronger than an alphabet-independent whole-collision count in this respect, at the explicit price of replacing \(\rho_j\) by \(2\rho_j\) in the expansion slope and square-rooting the small-probability gain.

Nevertheless, the available total number of repair slots is \(j(j-1)\) for one word, which can substantially exceed the linear lower requirement at an arbitrarily large fixed moment. No universal bound on the overlap or exact arithmetic rank of all those addresses follows just from (4). In particular an internally presented positive terminal group need not be freely generated by the matched addresses. No full Slopes proof or external solution is used.