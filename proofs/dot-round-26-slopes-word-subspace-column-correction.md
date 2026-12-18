# Large word-subspace indicator rank or bad-prime rank on a true positive core

**PROVEN structural inverse, not unrestricted Slopes.** This combines the [integral same-row secant cuts](dot-round-26-slopes-positive-secant-rigidity.md) with the distributed-column correction principle. It identifies exactly where a low-rank valuation approximation could succeed: large rational word subspaces, or genuinely bad reduction primes of the short word configuration. It does not assume the numeric slope valuation exponents, coefficients or intercepts are bounded.

Take one original closed positive terminal core with \(K\) mutually row-disjoint repair bundles. For each of its \(M\) occupied true slope names \(r_i\) choose a single actual nonzero same-row secant (or any actual nonzero member of its integral same-row difference group) \(\delta_i\) in the intrinsic word lattice \(L_{\rm f}\) of the common positive relation presentation. Require \(X(\delta_i)\ne0\), so \(Y(\delta_i)=r_i X(\delta_i)\ne0\). Let \(W\) be the rational span of the chosen words and \(\Lambda=\langle\delta_i\rangle_{\mathbb Z}\), a rank \(d\) lattice in \(W\). Choose any integral basis of \(\Lambda\) for the reduction discussion. A rational prime \(p\) is **word-good** if every subset of these finitely many word vectors has the same rank over \(\mathbb F_p\) after reduction as over \(\mathbb Q\). All but finitely many primes have this property (e.g. any prime larger than all the absolute nonzero minors in these fixed integer coordinates). It is not a bound on the actual slope heights or the Smith index of an unrelated numeric valuation group.

For an integer threshold \(s\ge1\) define the following real/rational column space \(\mathcal C_s\subset\mathbb Q^M\):
* include the all-ones vector;
* for every proper rational linear subspace \(V\le W\) with at least \(s\) of the chosen word names inside it, include the row indicator \(\mathbf 1_{\{\delta_i\in V\}}\);
* for every word-bad rational prime \(p\), include the actual valuation column \(\mathbf v_p=(v_p(r_i))_{i=1}^M\).

There are finitely many different row-indicator sets and finitely many nonzero numerical valuation columns. Write \(r=\dim_\mathbb Q\mathcal C_s\). Then, **if**
\[
                              2(s-1)(r+1)<K,                             \tag{1}
\]
the full numeric valuation matrix of the true occupied slopes has rank at most \(r\). In particular all rows lie in a rational valuation subspace of rank at most \(r\).

## 1. Large thresholds plus sparse errors for each good prime

For \(p\) word-good, let \(A(p,u)=\{i:v_p(X(\delta_i))\ge u\}\) for an attained integer threshold above the minimum value of \(X\) on the rows. It is an actual rational-linear-span closed row set:
\[
                       A(p,u)=\{i:\delta_i\in
                               \operatorname{span}_{\mathbb Q}
                                   (\delta_a:a\in A(p,u))\}.
\]
Indeed take an actual independent word basis of this subset. Because \(p\) is word-good, an appropriate maximal coordinate minor of this list is a p-adic unit (otherwise the reduction has lower rank). Express any other integral word in its rational span by Cramer's rule on that minor, with coefficients integral at \(p\). Its actual \(X\)-evaluation has valuation at least \(u\). This proves the claimed closure (the converse inclusion is tautological). The span is proper when the threshold excludes a row. The same holds for thresholds of \(Y\).

Decompose each actual valuation column as
\[
  \mathbf v_p=(\min v_p(Y)-\min v_p(X))\mathbf1
       +\sum_{u}\Delta_u^Y\mathbf1_{A_Y(p,u)}
       -\sum_{u}\Delta_u^X\mathbf1_{A_X(p,u)},
\]
where the thresholds are distinct attained values and the weights are consecutive attained-value differences. Terms with empty sets are not needed. Keep only the thresholds whose row sets have at least \(s\) names. The resulting column belongs to \(\mathcal C_s\). All discarded thresholds for each form are nested, so their union has fewer than \(s\) names, independently of how many such thresholds or how large the valuation gaps are. Thus the modified column differs from the original in at most \(2(s-1)\) row positions. For bad primes use their exact columns; there is no attempt to approximate them through a word-good closure. Constants and zero columns cost no errors.

This step uses actual secant words, the ratio \(r_i=Y(\delta_i)/X(\delta_i)\), and a rank-preserving modular reduction. It would be invalid to invoke rational-span closure at a prime where an appropriate word matrix loses rank.

## 2. Positive word correction, with distributed bad sets

Take the matrix of all modified columns and the exact ones column. Its rank is at most \(r\). Choose at most \(r\) pivot columns spanning this matrix (one may include the exact degree/ones column). For each remaining prime column the corresponding rational linear relation among its own modified column and the pivot modified columns holds identically on all rows.

Apply that relation to the original true valuation columns (or ones column). It fails on at most \(2(s-1)(r+1)\) row names, by the separate column error bound. There is NO assumption that these bad row sets coincide across different primes. Under (1) at least one of the \(K\) disjoint closed positive repair bundles avoids every bad row of this specific relation. In that bundle all constituents of its true positive anchor satisfy the relation, so summing the values of the relation on that anchor yields zero on the fixed positive terminal; the ones column is interpreted as augmented degree \(j\). For any actual target label, the same bundle has a positive completion in the core. Summing the relation on its other \(j-1\) records gives zero there, and comparing to the same terminal shows the target also satisfies the relation. This proves it on ALL occupied true row names. The bundle chosen for one column relation need not be the same as for another.

Thus the exact original numeric valuation matrix (even augmented by ones) is spanned by its at most \(r\) true pivot columns. An arbitrary number of varying exponents and an arbitrary union of bad row subsets have not been treated as one shared exceptional set.

## 3. Necessary rank tradeoff on the original failed law

Take the common peeled set of rows from [XXV arithmetic rank expansion](dot-round-25-slopes-terminal-arithmetic-rank-expansion.md) at the suitable original \(j\)-collision, with low-rank cap \(N^\tau\) at rank \(r_0\asymp_m\log N\). Apply closed-positive pruning after restricting to its retained rows. On a typical terminal the core has \(N^{1-2\sigma-o(1)}\) or more occupied original row names (use its physical support \(\ge N^{3-2\sigma-o(1)}\) and \(N^2\) records per row), so \(M>N^\tau\) in the intended small \(\tau\) regime. Its actual valuation rank is therefore \(>r_0\). Choose any integer \(s\) with \(2(s-1)(r_0+1)<K\); one can take \(s\) of order \(K/(4(r_0+1))\). Then
\[
                            \dim\mathcal C_s> r_0.                     \tag{2}
\]
Consequently a true high-energy closed core cannot use a word system with both low-dimensional rank of its large rational word-subspace indicators and low rank of its word-bad prime columns. In particular if every proper word subspace contains fewer than \(s\) occupied row names, the genuinely varying slope valuation columns at the bad reduction primes alone, with constants, must account for logarithmically many independent dimensions. Conversely if those bad-prime valuation columns have rank \(o(\log N)\), the actual large-subspace incidence patterns must furnish logarithmically many additional independent directions.

This result holds for every fixed choice of one actual nonzero secant word per retained row, with the corresponding exact word-good reduction condition. It does not show that the large-subspace indicator space is automatically small, nor that word-good primes dominate the numerical slope group. It supplies a structured, distributed error obstruction rather than only a lower bound on an undifferentiated arithmetic rank. No unrestricted Slopes proof follows.