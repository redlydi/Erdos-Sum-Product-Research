# Asymmetric digit inversion for cross sum–product

**PROVEN.** In this extension of the [two-input valuation inverse theorem](few-prime-factors.md), the sets need not coincide. Complexity is paid only for the factor being decoded. All logarithms are base two. Not peer-reviewed or Lean-verified.

Let \(A,B\subset\mathbb Q_{>0}\) be finite, \(T=\log_2(|A||B|)\ge1\), and \(X,Y\) be independent uniform inputs on \(A,B\). Suppose \(\min(|A+B|,|A-B|)\le 2^{(1-\delta)T}\) for \(0<\delta<1\). Then for each prime \(p\) and each \(z\in AB\) there is a subprobability \(w_p(z,\cdot)\) such that, uniformly for every \(y\in B\),
\[
 \mathbb E_X[-\log_2 w_p(Xy,v_p(y))]\le \log_2 T+O(1/\delta).
 \tag{1}
\]
In particular a decision tree querying valuations of \(Y\) with expected query count \(r\) and residual entropy \(J\) gives
\[
 |AB|\ge |A||B|\,2^{-J-r(\log_2 T+O(1/\delta))}.
\]
This imposes no multiplicative condition on \(A\). The roles can be reversed independently.

For integer \(A,B\) there is another direct consequence. Let \(P_B\) be the union of primes occurring in \(B\), \(\kappa_B=\mathbb E\omega(Y)\), and let \(s_A=\mathbb E\#\{p\in P_B:p\mid X\}\). Then
\[
 \log_2 |AB|\ \ge\ T-s_A-\kappa_B\bigl(1+\log_2 T+O(1/\delta)\bigr).
 \tag{2}
\]
For example, the factor sets may have very different sizes; if \(B\) is a subset of a set \(A\) of size \(n\), \(|B|=n^\beta\) with fixed \(\beta>0\), \(|A+A|\le n^{1+\beta-\epsilon}\), and \(B\) is determined by \(o(\log n/\log\log n)\) valuation queries, the cross-product bound is \(n^{1+\beta-o(1)}\). Restricting to \(BB\) instead would only furnish a bound of order \(n^{2\beta}\) by this mechanism.

## Proof of the transfer

Scale \(A,B\) to integers by **one common denominator** so both hypotheses on signed sums are preserved. Translate the output and exponent labels back at the end. Write \(e_j^X=H(X_j\mid X_{<j})\), \(e_j^Y=H(Y_j\mid Y_{<j})\), and \(N_X=\log_2|A|\). The conditional input digit entropies \(a,b\) given their respective random prefixes are independent, with means \(e_j^X,e_j^Y\), but need not have the same law. On low-entropy cases use the rare-digit inequality from the [previous proof](few-prime-factors.md#1-small-signed-sumsets-force-large-surprise-on-a-short-list-of-digit-positions). On the complementary cases loss is at most \(a\mathbf 1_{b>\tau}+b\mathbf 1_{a>\tau}\). Thus the expected digit loss is at most \(e_j^X\), and also at most
\[
 C(e_j^X+e_j^Y)/\log_2(1/\tau) + 2e_j^X e_j^Y/\tau .
\]
This only uses independence, not identical distribution.

For \(2^{-\delta T/12}\le\gamma\le1\), choose the set \(S_p=\{j:e_j^X\ge\gamma\tau_\delta\}\), where \(\tau_\delta=2^{-C'/\delta}\) for sufficiently large absolute \(C'\). The selected surprise on \(X\) is at least \(\delta T/3\) except on a set of density \(<\gamma\). Otherwise condition \(X\) on this low-surprise set to get \(U\) with \(H(U)+H(Y)\ge T+\log_2\gamma\). Off \(S_p\), \(e_j(U)\le\tau_\delta\) so the displayed digit bound with \(\tau=\sqrt{\tau_\delta}\) gives total loss at most \(\delta T/12\) there (use \(\sum e_j^Y\le T\)). On \(S_p\) the total loss is at most \(\sum_{j\in S_p}e_j(U)\), at most \(\delta T/3\) by cross-entropy against the input \(X\) profile. This contradicts the small signed cross-sum hypothesis.

Fix \(y\), \(t=v_p(y)\), and transfer selected surprise from \(X\) to \(yX\) at the translated positions \(S_p+t\) as in the two-input inverse proof. The conditional-unconditional likelihood ratio has mean at most 1 for the fixed input \(y\). With failure probability at most \(\gamma+2^{-\delta T/12}\), the unconditional surprise on these positions is at least \(\delta T/4\). For output surprise \(s_j(z)\) define
\[
  w_p(z,u)=\frac{\sum_j e_j^X s_{j+u}(z)}{2N_X T}
             +\frac{\mathbf 1_{u\in v_p(B)}}{2|B|}.
\]
The two terms have total mass at most \(1/2\) each. If \(|A|=1\) the small-sum hypothesis is impossible for \(T>0\), so \(N_X>0\). The true \(u=t\) has mass at least \(1/(2|B|)\), and outside the exceptional event mass at least \(\gamma\tau_\delta\delta/(8N_X)\). Integrating the lower tail gives \(\log_2 N_X+O(1/\delta)\le\log_2 T+O(1/\delta)\), as the remaining tail costs \(O(T2^{-\delta T/12})=O(1/\delta)\). This proves (1).

## Count the conditional entropy of \(Y\)

Knowing \(Y,Z=XY\) determines \(X\), so \(H(Z)=T-H(Y\mid Z)\). The decision-tree proof is identical to [the adaptive query theorem](adaptive-valuation-queries.md), now applying (1) at each node visited by \(Y\). To see (2), a product \(z\) can be divided by candidate \(y\)'s with prime support inside \(P_B\cap\{p:p\mid z\}\). Encode this support by its mask inside that set, and use \(w_p(z,\cdot)\) for the active exponent at each selected prime. Equivalently use the subprobability with mask mass \(2^{-|P_B\cap\operatorname{supp}z|}\) and product of those weights. Averaged over the inputs the mask costs at most \(s_A+\kappa_B\), and averaging first over \(X\) for each fixed \(y\) bounds the remaining expected cost by \(\kappa_B(\log_2 T+O(1/\delta))\). Conditional cross-entropy proves (2).
