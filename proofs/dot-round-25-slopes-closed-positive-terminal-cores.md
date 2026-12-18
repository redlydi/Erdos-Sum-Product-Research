# Slopes XXV: closed positive repair cores on a single typical three-coordinate terminal

**Proved under failure of the original uniform law.** Every label of one high-mass positive core, not just most labels with an individual exceptional list, is exactly repaired on EVERY one of many pairwise row-disjoint tiny bundles. Every repair stays inside that same core, and every bundle contains its own full positive word at the common terminal. This persists after arbitrary prescribed deletion of a subpolynomial fraction or more of terminal words is retained. It gives exact integral presentations of the same intrinsic relation group on each actual bundle. It does NOT prove that such exceptional rational data cannot exist.

## Statement and parameters

Use $n=N^3$, $p_j=U^{*j}$ on the true mixed group, $e_j=\sum_t p_j(t)^2$ and $\rho=1/300000$. Suppose $e_m\ge N^{-2\rho m}$, $m\ge 2$ fixed. For $j=m$ put $\ell=4\rho$. Alternatively at $m\ge16$ take the $j$ in the last $\lfloor\sqrt m\rfloor$ slots of the [positive-prefix estimate](dot-round-23-slopes-positive-prefix-circuits.md) with its book exponent $\ell=2\rho+O(\rho/\sqrt m)$. This latter assertion is at that $j$'s original collision law.

Fix any deterministic retention floor $0<\beta_*\le1$ with $\log(1/\beta_*)=o(\log N)$. Outside $o(1)$ of the actual terminal law $p_j(t)^2/e_j$, the following holds for **every** symmetric deletion on the positive $t$-fiber retaining conditional word mass $\beta\ge\beta_*$. A word is an ordered list of $j$ iid records before the conditioning; inside the true positive terminal its law is denoted $P_t$.

There is a surviving permutation-symmetric core of words $H$ of $P_t$-mass $\beta-o(\beta_*)$ (meaning at least this much), consisting only of words with distinct row names. Let $S$ be its one-slot record support. For this single core, one can take $N^{1-\ell-o(1)}$ pairwise row-disjoint bundles, each with at most $N^{\ell+o(1)}$ true source records, one sampled point per row, with these simultaneous properties:
1. Each bundle contains a positive $j$-word of $H$ with sum $t$.
2. **For every $z\in S$, in every bundle**, there is a positive $(j-1)$-word from that bundle whose concatenation with $z$ belongs to $H$ and sums to $t$. All its constituents are therefore in $S$, and their rows are distinct from that of $z$. In particular the repair can be iterated at any depth: new symbols never step outside the starting core. Different tree vertices need not have disjoint descendants if a bundle is reused.
3. At $j=m$, $|S|\ge (\beta-o(\beta_*))^2 N^{3-2\rho-o(1)}$ by the true one-slot square identity in the [sibling-spectrum note](dot-round-25-slopes-positive-terminal-sibling-spectrum.md). The bundles and $H$ may depend on the terminal and deletion; the exceptional terminal set does not depend on the adversary.

Here a bundle contains several alternative positive book systems; the result does not force each individual unamplified book system to work for every label.

## Relative quadrature, including the randomness of the source books

For each micro-round sample uniformly disjoint $L$-row books (one uniform point from each row), one per role in a positive $j$-system for $t$ and one per role in a disjoint positive $(j-1)$-system for $t-z$. Use $L=\lceil N^\ell\beta_*^{-8}(\log N)^{14}\rceil$. Write $F_t$ for the random unnormalized-by-original relative density of the full terminal: the empirical probability divided by $p_j(t)$. Similarly $F_z(t)$ is the empirical puncture probability divided by $p_{j-1}(t-z)$ where the latter is positive. Write
\[
  \Delta_t=\mathbb E_{\rm book}|F_t-1|,\qquad
  \epsilon_z(t)=\mathbb E_{\rm book}|F_z(t)-1|,\qquad
  \mu_t(z)=P_t(Z_1=z).
\]
The cited relative prefix and full-terminal estimates, including the original $j=m$ case using the $m+1$ mask, give
\[
 \mathbb E_t[\Delta_t+\textstyle\sum_z\mu_t(z)\epsilon_z(t)]
       \ll_m \beta_*^4(\log N)^{-5}.                        \tag{1}
\]
To see why these estimates also average over the books, take the simultaneous good-norm event of [the quadrature proof](dot-round-23-slopes-pinfree-terminal-quadrature.md) with failure $N^{-A_m}$ for arbitrarily large fixed $A_m$ by increasing the bounded-differences constant. On the good event the cited bounds are $O_m(N^{\ell/2}\sqrt{\log N/L})$ including the curvature or $m+1$ mask cost. On the bad event the integrated empirical relative terminal/puncture densities are at most $1/e_j$: cancel the actual density in the posterior, and bound empirical probabilities by one and the unconditioned residual sum by one (for the puncture this residual is the convolution of the other signed slots). The same holds for the full terminal. Since $e_j\ge N^{-2\rho m}$, the negligible bad-event mean is absorbed into (1).

Also the posterior probability of any repeated row on the positive shore is at most $\binom j2 (e_{j-1}/e_j)/N$: freeze the event of that row coincidence in the two iid slots, of mass $1/N$, and bound the Fourier integral of the remaining $2j-2$ factors by $e_{j-1}$. Log-convexity and the failure assumption give $e_{j-1}/e_j\le N^{2\rho m/j}$. For the chosen late $j$ this makes the repetition probability $N^{-1+O(\rho)}$. By Markov, for $1-o(1)$ terminal mass its $P_t$-probability is $o(\beta_*)$. On the same good terminal set we may require the nonnegative expression in brackets in (1) to be at most $\beta_*^3(\log N)^{-3}$, and the one-slot statistic in (1) of the sibling note to be within $\log N$ of its mean.

## Prune once, then amplify all vertices at once

Fix a good $t$ and an arbitrary admissible deletion, and put $a=\beta_*/(j\log N)$. First discard repeated-row words and all words incident on any label with $\epsilon_z(t)>a/4$. The extra mass lost to the latter is at most $4j\sum_z\mu_t(z)\epsilon_z(t)/a=o(\beta_*)$. Now repeatedly remove labels with positive remaining incident one-slot mass less than $a\mu_t(z)$, deleting all incident words. Exchangeability charges at most $ja\mu_t(z)$ per removed label, a cumulative $ja=o(\beta_*)$. This gives the stated $H,S$. For every $z\in S$, $P_t(H\mid Z_1=z)\ge a$.

For a fixed $z\in S$ let $G_z$ be the empirical density of the retained incident puncture words divided by the *original* $p_{j-1}(t-z)$. Then $0\le G_z\le F_z(t)$ and
\[
  \mathbb E_{\rm book} G_z
   = \frac{N^{j-1}}{(N)_{j-1}}\,P_t(H\mid Z_1=z)\ge a.
\]
Indeed choosing one empirical position per prescribed book averages to uniformly and independently chosen true points in an ordered sample of distinct rows. All retained words already had distinct rows. No target-dependent choice of books is used in this identity. As $F\le1+|F-1|$, we obtain
\[
    \Pr_{\rm book}(G_z>0)\ \ge\ \mathbb E G_z-\epsilon_z(t)\ \ge 3a/4.
\]
Exactly the same argument for whole $j$-words gives single-round probability at least $P_t(H)-\Delta_t\ge\beta_*/2$ of an internal anchor. Note that a positive expected number alone would not have sufficed: the relative error for the dominating **full** word family is what makes this valid even for an adversarial subfamily.

Take $R=\lceil 40\log(2n)/a\rceil$ independent micro-rounds for a prospective bundle. With probability $1-O(n^{-10})$ every one of the at most $n$ labels has a valid repair in that bundle and it has an anchor. The total bundle size $b=(2j-1)RL=N^{\ell+o(1)}$ is $o(\sqrt N)$. Independent micro-rounds have mutually disjoint row sets with probability $1-O(b^2/N)=1-o(1)$ by a union bound; conditioning on this event multiplies the preceding **failure probability** by at most $1+o(1)$. The resulting law is an ordered uniform disjoint-row bundle. Finally split a global uniform permutation into $\lfloor N/b\rfloor$ such bundles and give each selected row an independent random true point. Each bundle has exactly this marginal law. A union bound over the bundles loses $O(N n^{-10})$, so a single global realization works for every bundle and every label of $S$. No independence between final bundles is asserted or needed.

## Consequence for the integral group, including torsion

Let $\mathcal F(H)$ be the universal abelian group with one generator $[z]$ for each $z\in S$ and relations saying all $j$-word sums of $H$ are the same element. This is a fixed positive-terminal relation group, not the numerical slope group or the group for unrestricted additive quadruples. For each bundle let $P=S\cap\{\text{records in that bundle}\}$. Select an anchor $A\in H$ on $P$ and a repair $B_z$ on $P$ for every $z\in S$. In $\mathcal F(H)$ we have
\[
 [z]=\sum_{x\in A}[x]-\sum_{x\in B_z}[x].
\]
Therefore the full integral group is generated by $P$, and its degree-zero subgroup generated by all $[z]-[z']$ is generated by the differences from $P$ alone. The reverse inclusions are immediate from $P\subset S$. This holds on **each** mutually row-disjoint bundle and for every homomorphic image, including images over small finite fields and with torsion; it is not merely containment in overlapping rational linear spans.

There is even a presentation of exactly the same group on $|P|\le b$ symbols with all relators of $\ell^1$ norm at most $2j^2$: retain identity formulas for $z\in P$, substitute the displayed formula for each $z\notin P$ in the defining relations comparing one word to the common anchor $A$. Each substituted symbol has norm at most $2j-1$, so $j(2j-1)+j=2j^2$ suffices. The resulting presentation maps onto the original group since all substitution formulas hold there. Conversely send each original generator to its formula in the new presentation; all original defining relations hold by construction, and the two maps fix the indicated generators in each direction. Hadamard and Smith normal form bound the order of the torsion subgroup of this universal group by $(2j^2)^b$: the torsion order is the gcd of the nonzero maximal-rank minors of the relator matrix (empty rank gives order one). This bound does not bound torsion in arbitrary further quotients.

**Boundary.** A self-contained positive repair system of this strength is more than raw signed recovery or existence of a single terminal circuit: all successive branches remain in the same high conditional-mass core after a prescribed deletion, and each true source palette presents its entire integral relation group. It supplies no bound small enough on the resulting rank or exceptional arithmetic specialization to eliminate all rational inputs. It does not assert that this construction is efficient when parameters are large.