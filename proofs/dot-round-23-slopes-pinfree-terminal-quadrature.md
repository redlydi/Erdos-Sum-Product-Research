# Slopes XXIII: relative Fourier quadrature with no exceptional slots, and genuine bounded-address mixed circuits

**PROVEN inverse, not unrestricted AC.** Write \(G=\mathbb Q^2\times\mathbb Q_{>0}^{\times}\) additively, with addition in the first two coordinates and the true numerical slope product in the last. Let \(U\) be the actual uniform law on \(N\) rows of \(Q=N^2\) indexed records, and let \(E=E_m(U)\ge N^{-2\rho m}\), \(m\ge2\) fixed. Write \(a=\|\widehat U\|_{2m}=E^{1/(2m)}\). A book consists of distinct rows and **one actual point of each row**. We use a single partition into disjoint random row books. The basic scalar empirical moment is standard (cf. [prior uniform-transversal sampling, §5](https://github.com/redlydi/Erdos-Sum-Product-Research/blob/f0714c912586555e95f71ec02c09bb67a2d1a29c/proofs/dot2-ac-focused-uniform-law.md)); the conclusions below are relative multiplicity estimates at actual coupled terminals, not only an energy comparison or success of a selectable transversal. Compare the earlier [pinned physical grids](dot-round-22-slopes-common-target-repairs.md).

## 1. Small, simultaneously accurate physical books

For each needed slot use a disjoint uniform \(L\)-row block from a permutation of all rows; point choices in distinct rows are independent conditional uniform. Denote the probability uniform on one book's actual records by \(V\). For \(p=2m\),
\[
 \mathbb E\|\widehat V-\widehat U\|_p^p\ll_m L^{-p/2}.
\]
Indeed for a fixed character the sum in the book is a bounded sample without replacement of row characteristic-function means, with independent centered point fluctuations given the rows. Alternatively expose the row and its actual point one step at a time: two alternative choices admit a coupling of the remaining row permutation by swapping the two row names, and of the other actual draws by matching identical rows. At most two records of the final sample differ. Thus the real and imaginary sample means have Doob martingale increments of range at most \(4/L\) and mean equal to the true uniform mean. The bounded-increment exponential estimate gives scalar tail \(4e^{-cLt^2}\); integration and Haar Fubini give the displayed moment. The same coupling bounds the increment range for the norm itself by \(4/L\) via the triangle inequality and unit norm of a single character. Consequently with probability \(1-o(1)\) *all* the at most \(N\) chosen books have
\[
 \|\widehat V-\widehat U\|_{2m} \le C_m\sqrt{\log N/L}\le\eta a,\qquad
 \eta=C_m N^\rho\sqrt{\log N/L}.
 \tag{1}
\]
The books need not be statistically independent. Their row sets are pairwise disjoint, and the same realization is used for all posterior statements below.

## 2. Transfer for target tuples on the original collision posterior

Take any prechosen \(k\) target slots \(I\) among the signed \(2m\) iid records (both signs allowed), \(1\le k<2m\); write \(s=\sum_{i\in I}\epsilon_i z_i\). Let \(q(-s)\) be the original signed-sum probability at \(-s\) on the other \(2m-k\) slots. Replace those slots with separate uniform book laws and call the resulting probability \(q_{\rm book}(-s)\). On the original conditional collision law \(P\), \(q(-s)>0\). Put \(D_k=k\lceil m/k\rceil\). Then (1) gives
\[
 \mathbb E_{P}\left|q_{\rm book}(-s)/q(-s)-1\right|
 \le (2m-k)\eta(1+\eta)^{2m-k-1}
       N^{\rho k(D_k-m)/D_k}. \tag{2}
\]
In particular there is NO extra power for \(k=1\) or any divisor of \(m\), including \(k=m\). One may take arbitrary bounded tests of the target tuple, not just of one original row.

**Proof.** Weight its \(U^{\otimes k}\) law by any function \(|\theta|\le1\) and push forward to the signed target aggregate; denote the complex measure by \(A_\theta\). Its coefficients are dominated by the unweighted signed convolution \(A_1\). For the even exponent \(2h,\ h=\lceil m/k\rceil\), expand the full Fourier moment and bound coefficientwise to get \(\|\widehat A_\theta\|_{2h}\le\|\widehat A_1\|_{2h}=\|\widehat U\|_{2D_k}^k\). Do **not** apply the majorant principle at an arbitrary non-even exponent. Haar mass one, \(2h\ge2m/k\), and \(|\widehat U|\le1\) give
\[
 \|\widehat A_\theta\|_{2m/k}\le a^{km/D_k}\le a^k N^{\rho k(D_k-m)/D_k}.
\]
Use the sign of the pointwise difference of the two remaining densities as \(\theta\). Telescope the \(2m-k\) source Fourier factors, each difference having norm \(\le\eta a\) in \(L^{2m}\) and each single unnormalized book factor norm \(\le(1+\eta)a\); complex conjugation handles negative slots. Hölder with the displayed target exponent pays exactly one unit of reciprocal exponent. Dividing by \(E=a^{2m}\) bounds the weighted absolute error, which is the left side in (2) (or larger if zero-density targets were included). This is a relative claim under the original posterior, not TV closeness of the unconditional full and empirical point laws.

For a fixed finite collection of target masks, allocate separate disjoint slots/books if desired; the number per round depends only on \(m\). One may use \(K\asymp_m N/L\) such complete disjoint rounds. If the right side of (2) is \(o(1)\) for every chosen mask, then for \(1-o(1)\) of original conditional words **one and the same** fraction \(1-o(1)\) of the \(K\) rounds has actual relative signed completion density \(1+o(1)\) for EVERY selected mask. This follows by two Markov bounds on the sum of errors averaged over rounds and masks. To insist on success of all a preselected smaller \(K_0\) rounds, it suffices that \(K_0\) times the right side tend to zero. A signed completion density is the exact number of ordered actual representations divided by \(L^{2m-k}\).

## 3. Shared physical terminals and genuine circuits at the original \(m\)

Take first the whole positive \(m\)-word as target. With \(p_j=U^{*j}\), its terminal under \(P\) has law \(p_m(t)^2/E\); the free shore also has positive \(m\)-sum \(t\). If \(L=\lceil N^{2\rho}(\log N)^C\rceil,\ C>3\), then for \(1-o(1)\) of this original terminal mass, at least \((1-o(1))K\) row-disjoint positive \(m\)-books give \((1+o(1))L^m p_m(t)\) true completions of the *same* \(t\). Except on terminal mass \(1/\log N\), \(p_m(t)\ge E/\log N\), hence each good round has \(\gg_m(\log N)^{Cm-1}\) completions at that terminal. Selecting one completion per good round gives independent raw-row relations relative to one anchor round (each new word has fresh row names); all of these are also true numerical slope-product and two-direction sum equalities. There are \(N^{1-2\rho-o(1)}\) such rounds. Linear independence here is for relation vectors in the free row-address space, not independence of the resulting identities on the multiplicative torus.

For a stronger circuit at this same fixed moment, write \(h_i=\epsilon_i z_i\) and use anchor \(1\) on the positive side. Take the masks \(\{1\}\) and \(\{1,i\}\) for all \(i\ne1\), on disjoint source books per mask. In each good round choose one oriented word \(A=h_1\) from a signed \(2m-1\)-slot book and one \(B_i=h_1+h_i\) from each signed \(2m-2\)-slot book (negate the complementary signed sums). On the very same original word,
\[
       \sum_{i\ne1} B_i=(2m-2)A.
\]
Every symbol on either side is the indicated signed sum/product of actual sampled physical labels. The row sets of the \(A\)-book and each \(B_i\)-book are all mutually disjoint. Thus this is a nonzero integer relation on true rows, using at most \((2m-1)+(2m-1)(2m-2)=(2m-1)^2\) distinct actual row names, with the two exact planar identities as well. Unlike an abstract rank circuit, the same base anchor \(A\) simultaneously gives every \(h_i=B_i-A\). On even \(m\) the same near-optimal \(L\) above works; on odd \(m\) take \(L=\lceil N^{2\rho+4\rho/(m+1)}(\log N)^C\rceil\) to absorb (2) for \(k=2\). This gives \(K\asymp_m N/L\) disjoint rounds and the same high-posterior-mass/near-all-rounds conclusion. No claim concerns distinct possible anchor terminal values after conditioning on a single word.

**Scope.** These are pin-free on the original posterior; they do not prove that the torus of actual slope specializations is generic. All raw supports in distinct rounds can generate the same multiplicative subgroup, and the numerical linear identities just constructed may hold for geometric reasons involving the arbitrary intercepts. Counting independent free-address relations alone does not turn them into independent non-toric equations in the numeric slopes. The unrestricted uniform AC estimate is not established.
