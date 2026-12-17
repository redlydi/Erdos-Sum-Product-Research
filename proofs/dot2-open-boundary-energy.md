# Dot-2: open boundary collision functionals beyond closed spectral data

**PROVEN.** An open-path transfer for arbitrary weighted labels, and sharp translation-robust estimates when a projected boundary has distinct bounded-order sums. The full rational flat fixture of the previous pass now has a uniformly good whole-row and whole-configuration law, not just a good extracted star. None of the hypotheses on boundary energy is derived from all-law failure.

## Sharp weighted boundary-dictionary bound

Write \(a_i\) for distinct left-boundary labels in an abelian group, \(t_j\) arbitrary column translations, and let \(w_{ij}\ge0\), \(\sum w_{ij}=1\), on a finite bipartite graph. Suppose the \(a_i\)'s are \(B_{2m}\): equality of two \(2m\)-term sums, repetitions allowed, implies equality of the multisets. Define
\[
  \mu=\sum_{i,j}w_{ij}\delta_{a_i+t_j},\qquad S=\sum_j\max_i w_{ij},
  \qquad Q=\sum_i\big(\sum_j w_{ij}\big)^2.
\]
Then \(\max(S^2,Q)^m\le\sup_{t_j} E_m(\mu)\le e(m!)^2\max(S^2,Q)^m\). The upper bound holds for every choice of translations. A projection of the true label group suffices for upper bounds on true collisions.

To prove the upper bound, fix the ordered \(2m\) column indices. They force a particular signed sum of left labels. The reduced signed multiset of left indices for that sum is unique if it exists: compare any two \(m:m\) representations by adding opposite lists and apply \(B_{2m}\). Every surviving pair of ordered lists consequently consists of pinned unmatched indices and \(c\) exact left-index cancellation pairs between opposite slots. Their position/pairing choices cost at most \(\binom mc^2c!(m-c)!^2=(m!)^2/c!\). For fixed columns a pinned slot costs at most \(\max_i w_{ij}\); a cancellation pair of columns \(j,j'\) costs \(\sum_i w_{ij}w_{ij'}\). Sum over the columns after dropping restrictions for an upper bound: pinned slot pairs contribute \(S^2\), and matched pairs \(Q\). Summing \(c\) gives the bound. The lower bounds follow by selecting \(t_j=-a_i\) to align each column maximum as a common atom (mass \(S\)), or making all \(t_j=0\) (ordered-equality lower \(Q^m\)). These are two choices for a supremum, not a simultaneous lower bound for each translation.

For the uniform law on a simple graph with \(M\) edges, \(J\) active right vertices and left degrees \(d_i\), this gives \(E_m\ll_m [\max(J^2,\sum_i d_i^2)/M^2]^m\). One may bound \(\sum_i d_i^2\le M+\Delta J^2\) by the off-diagonal right codegree bound \(\Delta\), but the aggregate-square form is strictly more general. This proof uses genuine normalized label balances and neither expansion nor a spectrum-gap assumption.

## Application: the full uniformly weighted flat rational fixture

Use [the previous \(L=4N^2\) point-line fixture](dot2-joint-flat-spectral-and-incidence.md), where a row has \(M=bN^2\asymp N^8\), \(b\asymp N^6\), \(J\le b\), and max degree at most \(L\) after deleting unneeded edges. The raw right coordinate factors as \(C_iD_j\). As the left point vectors \((A_i,C_i)\) are nonproportional, a further small generic rational shear makes \(C_i+zA_i\) a multiplicative \(B_{2m}\) dictionary for all \(m\le N\) simultaneously: different multisets give distinct polynomial products by their distinct roots. Avoid finitely many specialization roots and preserve strict positivity/distinctness. The right-only normalized coordinate has form \((C_i+zA_i)\,t_j\) with **arbitrary** covering centers contributing only to the column multiplier. All the previous character-twisted singular values remain phase-blind because both raw legs factor by vertices.

The bound above, with \(\sum_i d_i^2\le LM\), proves uniform **whole-row** joint energy \(O_m(N^{-4m})\) for each fixed \(m\). Scale copies by generic positive rational \(h_s\) forming a common additive \(B_m\) set for \(m\le N\) and keeping all actual endpoints distinct. Full uniform lists have balanced row indices only when their row multisets agree (probability \(\le m!N^{-m}\)); conditional on an ordered pair of such row lists, Fourier Hölder bounds the remaining normalized-coordinate energy by the maximum row energy. This gives \(O_m(N^{-5m})\) for the full uniform iid law.

This exponent is sharp up to moment constants **for the uniform law and appropriate admissible center assignments on the fixture**. The graph contains a matching of size at least \(M/(2L)\asymp b\). For each matched base-row edge set its two center factors equal to its two raw endpoint values; since it is a matching, these assignments do not conflict. Fill other factors arbitrarily within the original center budget. Both normalized values of every matched edge in row \(s\) then equal \(h_s\), using those same base centers across rows. The event that all draws are from matched edges and that the ordered row indices coincide in the two lists has probability \(\gg_m N^{-4m}N^{-m}\). This does not lower-bound the optimized energy; nor does it claim arbitrary flat graphs have such a good uniform law.

## Gap-free open-walk clipping for arbitrary weighted rows

Let \(g_e=a_i+b_j+r_e\) be any decomposition of true edge labels on the two shores, with arbitrary residuals \(r_e\), and edge law \(\nu\). Under its stationary alternating walk take the 2s-step left-to-left law \(P_s\) of \((I_0,I_{2s},R)\), where \(R\) is the alternating sum of residuals (orient consistently from the starting side). Let \(p\) be the true left marginal, \(\alpha\) the law of \(a_I\), \(\sigma\) any residual reference probability on the label group, and \(\tau=\sum(P_s-\kappa\,p\otimes p\otimes\sigma)_+\) for \(\kappa\ge0\). Then, at all positive integers \(s,k\),
\[
 E_{sk}(\nu)^{1/k}\le\tau+\kappa E_k(\alpha)^{1/k}.
\]
For a character \(\chi\), the true marginal-normalized twisted operator \(K_\chi\) maps right to left, with \(\langle1,K_\chi1\rangle=\widehat\nu(\chi)\) up to conjugation. Cauchy–Schwarz and Jensen for the positive spectral measure give \(|\widehat\nu|^{2s}\le\langle1,(K_\chi K_\chi^*)^s1\rangle\). The right side is the nonnegative Fourier transform of the actual open-end difference law \(D\), pushing \(P_s\) forward by \(a_i-a_{i'}+R\). Thus \(E_{sk}\le D^{*k}(0)\). Clipping gives pointwise measure domination \(D\le U+\kappa \alpha*\tilde\alpha*\sigma\) with \(U\) of mass \(\tau\); expand by positivity. For \(j\) good factors, the maximum autocorrelation of \((\alpha*\tilde\alpha)^{*j}\) is \(E_j(\alpha)\le E_k(\alpha)^{j/k}\) by Hölder (for \(j=0\) use 1). This proves the claim without any spectral gap. Neither one-step marginal decorrelation nor flat singular values guarantee the required **joint** clipping budget; it must be estimated.

A simpler flat alternative without \(B_{2m}\) uses the positive semidefinite pivot matrix \(P_{ii'}=\sum_jw_{ij}w_{i'j}/q_j\), \(q_j=\sum_i w_{ij}\). On each ordered boundary-sum fiber \(F_z\), apply weighted Cauchy–Schwarz to \(P^{\otimes m}\):
\[
 E_m(\nu)\le \Big\|\big(\sum_i d_i\delta_{a_i}\big)^{*m}\Big\|_\infty
        \Big(\sum_i P_{ii}/d_i\Big)^m
\]
for every \(d_i>0\). Indeed the sum of tensor entries restricted to \(F_z\) is bounded by the mass \(\sum_{F_z}\prod d_i\) times the weighted diagonal mass on the same fiber. Sum over fibers. This recovers a degree-saving whole-row bound for the flat fixture; the reduced-dictionary proof above counts twice as many powers of that saving. These results remain boundary tests, not proofs that arbitrary normalized rows have those boundary laws.

## A necessary raw-dictionary consequence without boundary assumptions

Consider any true Shifts row on \(M=bN^2\) actual edges, using \(J\le b\) right center indices. All raw \(y\)-values are distinct. Let \(R_k(t)\) count pairs of disjoint ordered \(k\)-lists (disjoint as sets across the signs; repetitions within each side allowed) of raw values with product ratio \(t\). Let \(T_k\) be the product ratio of two independent uniform \(k\)-lists of **actual center indices**, irrespective of their degrees. Cancel shared raw values in a true collision of normalized \(y\); they are the same physical edges, so their centers cancel too. If \(c=m-k\) cancellation pairs occur, the sum over their true values costs \(M^c\). On unmatched slots, drop the requirement that a raw element be at its assigned center after fixing the \(2k\) center indices. Thus, with a positional constant depending only on \(m\),
\[
 E_m(\text{normalized }y)\ll_m
 \sum_{k=0}^m (J/M)^{2k}M^{-(m-k)}\mathbb E R_k(T_k).
\]
Under uniform-law joint failure the left side is \(\ge N^{-2\rho m}\). The original true contributions with \(c\ge\lfloor\rho m\rfloor+1\) are \(o(N^{-2\rho m})\) even after dropping their normalized-balance requirement (their shared raw slots cost \(M^{-c}\)). Therefore some \(k\ge m-\lfloor\rho m\rfloor\) satisfies
\[
 \mathbb E R_k(T_k)\gg_m N^{-2\rho m}(M/J)^{2k}M^{m-k}
                   \ge N^{(4-2\rho)k}/C_m .
\]
The same argument applies separately to the other shore. This identifies a high raw multiplicity at ratios of actual centers; it does not identify a simultaneous coupled pair of raw representations or force a \(B_{2m}\) boundary.
