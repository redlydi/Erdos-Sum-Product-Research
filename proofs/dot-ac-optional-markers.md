# Optional valuation markers: average overlap suffices

This extends the [private-marker capacity bound](dot-ac-class-capacity-and-modular-transport.md#1-slopes-an-inverse-bound-on-the-union-of-universal-markers). It applies to Slopes or Shifts, or to any finite label set in an abelian group with a common homomorphic projection into a rational vector space, followed by subtraction of one common vector. For Shifts one can use the two endpoint valuation vectors jointly; no assertion about the existence of useful laws on an arbitrary configuration is made.

Fix \(m\) and a finite set \(U\) of candidate coordinates. A coordinate is active for a label if its centered projected value is nonzero. For each \(c\in U\) choose a label law \(\mu_c\) with full mixed energy \(e_c>0\). Write \(q_c=\Pr_{\mu_c}(c\text{ active})\), omitting \(c\) with \(q_c=0\). Neither all labels under \(\mu_c\) nor all laws have to use \(c\), and the union of supports of any law may be arbitrarily large.

Choose independent marking probabilities \(t_c\in[0,1)\). For \(d\ne c\) write \(P_{cd}=\Pr_{\mu_c}(d\text{ active}\mid c\text{ active})\) and
\[
 b_c=\sum_{d\ne c}P_{cd}[-\log(1-t_d)].
\]
If AC fails at moment \(m\), then
\[
 \boxed{\quad\sum_{c\in U} t_c q_c^2 e_c^{-1/m}\exp(-2b_c)
       \le \operatorname{Bell}(2m)^{1/m} N^{2\rho}.\quad}
\]
The term \(\exp(-2b_c)\) may also be replaced, coordinate by coordinate, with the larger of that term and \(\max(0,1-\sum_{d\ne c}P_{cd}t_d)^2\).

**Proof.** Sample a subset \(S\) of coordinates with these independent probabilities. For each \(c\in S\) retain only labels where \(c\) is active and all other coordinates of \(S\) are inactive. Let \(q_c(S)\) be the retained mass under \(\mu_c\), and skip it if zero. The normalized restricted law has energy at most \(q_c(S)^{-2m}e_c\) by domination of every product weight in the collision sum. These laws now have private markers. In particular, if some were taken from the same original law, their restrictions are disjoint. The preceding capacity inequality implies, for every \(S\),
\[
 \sum_{c\in S} q_c(S)^2 e_c^{-1/m}\le \operatorname{Bell}(2m)^{1/m}N^{2\rho}.
\]
Conditioning on \(c\in S\), the expected \(q_c(S)\) is
\[
 q_c\,\mathbb E_{\mu_c\mid c\ {\rm active}}
      \prod_{\substack{d\ne c\\d\ {\rm active}}}(1-t_d).
\]
Jensen applied to the exponential bounds this below by \(q_c\exp(-b_c)\). The union bound also gives the alternative estimate \(q_c\max(0,1-\sum_{d\ne c}P_{cd}t_d)\). Jensen on the square, then expectation over \(S\), finishes.

**Uniform average overlap.** If the expected number of active coordinates in \(U\) under \(\mu_c\) conditioned on \(c\) active is at most \(s\) for each \(c\), choose \(t_c=1/(2s)\). Then failure requires
\[
 \sum_c q_c^2 e_c^{-1/m}\le 2\mathrm e\,s\,\operatorname{Bell}(2m)^{1/m} N^{2\rho}.
\]
Indeed \((1-1/(2s))^{2(s-1)}\ge\mathrm e^{-1}\) for \(s\ge1\). With a strict violation there is a specific marked subset and one iid mixture of its restricted laws achieving AC at that moment. This trades the earlier maximum envelope width for the conditional average overlap of actual projected labels; rare wide supports need not ruin the estimate. The local energy measurements are for the original joint laws and may be bounded using different marginals for different \(c\).

The remaining inverse task is arithmetic: show that any putative high-energy input supplies enough such laws with small conditional overlap (or else derive a different source of low energy). This criterion is not that extraction.
