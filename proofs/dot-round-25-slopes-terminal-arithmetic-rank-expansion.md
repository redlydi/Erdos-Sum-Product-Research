# Actual arithmetic rank expansion in closed positive repairs

**PROVEN inverse at a fixed failed moment, not unrestricted Slopes.** The [terminal-adaptive joint mixed address estimate](dot-round-25-slopes-terminal-adaptive-expansion.md) counts distinct actual source records. This note upgrades it to the rational multiplicative **rank of their true slopes**, after one common low-rank peel on the same physical uniform law. It allows arbitrary integer/rational exponents in the alleged reconstruction (no bounded-word template), and even an arbitrary predeclared low-rank nuisance subgroup. It combines the physical weighted coset estimate of XXIII, the all-puncture square identities, and closed internal positive repair bundles of XXV.

Fix \(j\le m\), \(N\to\infty\), \(j,m\) fixed, \(H=N^2\), \(E=e_j=E_j(U)\). Suppose \(e_m\ge N^{-2\rho m}\); write \(\sigma=\rho m/j\) so \(e_j\ge N^{-2\sigma j}\). All slopes are distinct positive rationals. Work in the rational vector space of full prime valuation vectors of the actual slopes, writing \(v(r)\) for such a vector. All statements on affine cosets mean actual cosets in this vector space (or their intersections with the genuine rational slopes), not an ambient abstract lattice of row names.

## 1. One common row core with an absolute cap on every low-rank coset

Fix \(\tau>4\sigma\) with \(\tau<1\). Put \(C=2j-1\), \(\theta=(j+1)/(4j)\), and let \(a>0\) be sufficiently small that
\[
                        \frac{a\log C}{2}<\frac{\tau}{4}-\sigma .
\]
Set \(r_0=\lfloor a\log N\rfloor\). Repeatedly remove all currently remaining rows in any affine coset of rational rank at most \(r_0\) that has at least \(N^\tau\) remaining actual distinct names. The final row set \(R\) satisfies
\[
                  |R\cap D|\le N^\tau
               \quad\text{for EVERY affine coset }D
                    \text{ of rational dimension }\le r_0.             \tag{1}
\]
It captures \(1-O_j(N^{-\epsilon_0})\) of the entire original *conditional mixed collision law*, for some fixed \(\epsilon_0>0\).

Indeed the removed slices are disjoint, each of size \(M\ge N^\tau\), each retaining all its original \(H\) points per row. The [weighted physical rank-slice estimate](dot-round-23-slopes-common-defect-rank.md) applied to their original submeasures gives for one slice a Fourier \(L^{2j}\) norm at most
\[
 \frac M N \left[H^{-1/2}+C^{r_0/2}H^{-1/(4j)}M^{-\theta}\right].
\]
This follows also directly from its same-row nonzero secant shells; no reweighting of point banks is made. Minkowski across the removed slices and \(M\ge N^\tau,\ \sum M/N\le1\) give total removed norm at most
\(N^{-1}+N^{a\log C/2-1/(2j)-\tau\theta}\).
The indicated choice of \(a\) makes it \(O(N^{-\sigma-\epsilon_0})\). By Hölder in the true collision expansion, a given original slot lies in the removed rows with probability at most that norm divided by \(\|\widehat U\|_{2j}\ge N^{-\sigma}\). Union all \(2j\) slots. This is a fixed deterministic peel depending only on the physical configuration and \(j\), not on the random terminal. The cap (1) is simultaneous over all rational affine flats, including ones subsequently chosen from other actual rows or data.

## 2. Rank-based source forecast at a typical terminal

Take \(t\) from its true terminal law \(p_j(t)^2/e_j\). As in the preceding note, for \(1-o(1)\) such terminals the \(d\)-slot square statistics satisfy \(\Xi_{t,d}\le(\log N)N^{2\sigma d}\) simultaneously for every \(0\le d\le j\); in addition the conditional word probability that every row is in \(R\) is \(1-o(1)\), by Markov from §1; specifically conditional loss at most O(N^{-\epsilon_0/2}) outside O(N^{-\epsilon_0/2}) of terminal mass. Allow a retained word law of mass \(\beta=N^{-o(1)}\) within this terminal, required to use only target rows in \(R\). It may be chosen adversarially after observing \(t\); the deterministic exceptional terminal set is independent of it. Such a law indeed exists from the peel (or after any further retention of sufficiently nonnegligible mass, intersect it with the peeled core and charge the lost mass).

Let \(\mathcal P\) be ANY source alphabet of at most \(N^{\lambda+o(1)}\) actual slope names, selected using this terminal and the retained law. It is fixed when the new sample is drawn. It need not lie inside \(R\). Fix a nuisance rational valuation subspace \(W\) of dimension \(\le r_0/2\), and any offset \(c\) in the valuation vector space, both allowed to depend on \(t\), the retained law and chosen alphabet, but fixed before testing the sampled word. For a set \(I\) of \(d\) target slots, suppose one can choose an arbitrary subcollection \(A\subseteq\mathcal P\) so that
\[
              v(r_i)\in c+W+\operatorname{span}_{\mathbb Q}v(A)
                           \quad\text{for every }i\in I.
\]
Write \(q=\dim((W+\operatorname{span}v(A))/W)\), its *actual* relative rank, not number of words, prime coordinates or addresses. No bounds on the coefficients in the expressions are imposed. Then, for every \(\epsilon>0\), on retained probability \(1-N^{-\epsilon/2+o_m(1)}\) simultaneously for all nonempty \(I\) and every such \(A\),
\[
                     \boxed{\quad \lambda q\ge
                          (1-\tau-2\sigma)|I|-\epsilon .\quad}          \tag{2}
\]
This is informative when the right-hand side is positive. We may assume \(\lambda>0\) fixed; if the alphabet rate is smaller, use any fixed positive upper rate and then sharpen as appropriate.

Proof. If (2) fails, \(q\) is bounded by a constant depending on \(j,\lambda,\epsilon\). In particular \(\dim W+q\le r_0\) for all sufficiently large \(N\). Choose \(q\) actual names from \(A\) whose images form a basis modulo \(W\). There are at most \(|\mathcal P|^q=N^{\lambda q+o(1)}\) ordered possibilities; one **does not** enumerate all exponent combinations within their span. Each such basis determines a coset of rank at most \(r_0\); by (1) it contains at most \(N^\tau\) possible actual target row names in \(R\). Each such row has \(H\) records, so the hypothetical uniform iid probability that all \(d\) specified slots have names in this coset and in \(R\) is at most \(N^{-(1-\tau)d}\). Union the basis choices, not their coefficient values. The conditional all-puncture Cauchy bound of the preceding note gives the actual retained probability at most
\[
                    \beta^{-1}(\log N)^{1/2}
                       N^{\sigma d+(\lambda q-(1-\tau)d)/2+o(1)} .
\]
Union the finitely many masks and bounded \(q\)'s. This proves (2). The proof is deterministic for each good \(t\), every allowable retention and every chosen alphabet. A collection of nuisance subspaces/offsets can be post-selected from a menu of size \(N^\gamma\) if the right-hand side in (2) is reduced by \(\gamma\). An unrestricted nuisance subspace chosen from the hidden target rows is not free.

With \(W=0\) this states a lower bound on the actual rational multiplicative rank of the source slopes supporting a target set, even if they are used through unbounded powers. Using the full original collision law and an independent predeclared alphabet/offset gives the somewhat stronger coefficient \(1-\tau-\sigma\) in place of \(1-\tau-2\sigma\) by using its fixed-slot likelihood bound instead of the terminal-specific square estimate. Here we retain the stronger adaptivity of choosing a terminal-specific internal alphabet.

## 3. Application to actual closed positive repair bundles

At \(j=m\) or the late neighboring moment of the [closed core theorem](dot-round-25-slopes-closed-positive-terminal-cores.md), first intersect the retained word family with the common peeled set \(R\). The theorem allows the resulting symmetric deletion as long as its retained mass is subpolynomial; in particular this works for the undeleted positive posterior at almost all terminals and for any compatible retention with adequate remaining mass. Take one of its internal small bundles, whose source-slope alphabet has size \(N^{\lambda+o(1)}\) with \(\lambda=4\rho\) at \(j=m\), or \(2\rho+O(\rho/\sqrt m)\) at the late neighboring \(j\). It may depend on the terminal and core.

For any actual target slot \(z_i\) and any positive repair \(B_i\) with \(z_i+B_i=t\), its valuation vector lies in the fixed translate \(v(t)-\sum_{y\in B_i}v(r_y)\). For a collection \(I\) of targets let \(A_I\) be the actual slope names occurring anywhere in their chosen repairs. Take offset \(c=v(t)\) (the actual product coordinate of \(t\)), \(W=0\). Then (2) yields a genuine rational rank expansion
\[
             \dim_{\mathbb Q}\operatorname{span}v(A_I)
                   \ge \big((1-\tau-2\sigma)|I|-\epsilon\big)/\lambda     \tag{3}
\]
on near-full retained conditional mass, simultaneously for every subset of target slots and *every possible choice* of its actual positive repairs. The ordinary source word length is at most \(j-1\) per target, so the rank could still exceed this lower bound at large fixed moments. Unlike the address bound, prime-token repetitions and arbitrary dependencies within the chosen addresses reduce the rank in (3) and cannot be hidden by choosing excessively many names. An affine shifted or low-rank-quotient version is exactly (2).

The estimate is uniform over each terminal-dependent bundle. A growing family of bundles may be averaged, or union bounded with a fixed sufficiently large \(\epsilon\), as in the companion note. An arbitrarily selected collection after the tested target word is known must still be prepaid as a list.

**Limit.** At a large fixed moment, a rank budget of about \(1/(2\rho)\) per target in the near-optimal positive-prefix system is far below the possible \(j-1\) source directions per target. The low-rank cap excludes economical carriers and many hidden coincidences but does not show enough arithmetic dependencies to violate (3). No full Slopes proof, formalization, or external complete theorem is claimed.