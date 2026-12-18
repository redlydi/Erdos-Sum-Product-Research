# Round XXIX: chart exceptions must be spent inside genuine positive repair words

**PROVEN from the two arithmetic chart theorems of this round.** This is a genuine source-book consequence, with address multiplicities and outside-chart factors charged only when they fail the common arithmetic model. Although it reduces the allowed forms of a repair, it does not produce the arithmetic model on arbitrary failure.

Fix the original hypothetical all-law Slopes failure, moment m, a genuine positive word terminal \(t\), and a finite retained core of physical labels S (with each row at most \(Q=N^2\) points). In a fixed selected supplier book \(B\) of \(b=N^{\lambda+o(1)}\) true physical records, each repaired target \(z\) uses a genuine ordered (j−1)-word of supplier records with terminal \(t-z\). In particular
\[
           x_z=t_x-\sum_{a\in B_z}x_a.                         \tag{1}
\]
We can take all valid choices of words; no predetermined repair assignment is assumed. The book, chart, and parameters are fixed across all tested targets, even if fitted after seeing the whole actual terminal/core. They may not vary for every target.

Partition actual supplier records into GOOD and EXCEPTIONAL according to one common numerical chart of their abscissae. There are two separate allowed kinds:

* **Short-height chart.** \(x_a=G(\eta_a)\) for one fixed bounded-format rational G, common coefficients of arbitrary height, independently chosen rational \(\eta_a\) entries of height \(o(\log N\log\log N)\) (or a sufficiently small fixed multiple with slack). 
* **Log-rank chart.** \(x_a=G(\gamma_a)\) with entries in one common rank-\(O(\log N)\) subgroup of the positive rationals, with no bound on heights/exponents. A bounded finite menu of charts is allowed by a finite union. 

Call a target cheaply repaired if some legitimate word uses at most \(u\) DISTINCT exceptional physical addresses, with repetitions counted through a multiset of total length at most \(j-1\). Here j,u fixed before N. There are \(O_j(b^u)\) possible exceptional multisets, with the case u=0 interpreted as a singleton. This crude upper bound remains valid for arbitrary coefficients of fixed bounded integer size and any bounded-format signed exact repair, with the relevant finite factor.

## Short-height chart: charge only unmatched exceptions

Fix a row r. For each cheaply repaired target on it choose one legal repair, and key it by its exact exceptional multiset, including all multiplicities. If two distinct target points in that row have the same key, subtract (1). The exceptional terms cancel **exactly**, leaving
\[
       x_z-x_{z'}=\sum_{\mathrm{GOOD\ in}\ B_{z'}}G(\eta_a)
                   -\sum_{\mathrm{GOOD\ in}\ B_z}G(\eta_a)\ne0 .
\]
This lies in one common bounded-format rational chart of short-height parameters (compose the sum with G; finitely many possible lengths and signs). No restriction on the outside exceptional values or their heights. The same-row ordinate difference is \(r(x_z-x_{z'})\). Apply the [short-height nuisance gap corollary](dot-round-29-slopes-short-height-charts.md), which uses the nonconstant specialization \(r\cdot g(\eta)\) at each such actual nonzero gap, and the original mixed dual. At most \(N^{6\rho+\varepsilon}\) row names, uniformly in the chosen book and chart, can have such a repeated key. Therefore
\[
 \#\{\text{actual cheaply repaired target records}\}
       \ll_j N b^u+N^{6\rho+\varepsilon}Q .                     \tag{2}
\]
On every other row, each cheaply repaired target must use a distinct exceptional key. This conclusion concerns actual records; it does not bound the number of representations of a single record.

## Log-rank chart: direct additive restriction on each keyed class

Fix the exceptional multiset key and the row. The outside sum in (1) is now one fixed additive translation; all remaining choices of coordinates \(x_z\) lie in one bounded-format rational chart of the common rank-O(log N) multiplicative group. The [additive chart restriction](dot-round-29-additive-restriction-rational-unit-charts.md) gives \(\Lambda^+_{2m}\le N^{o(1)}\) on distinct such outputs, even though their own generated multiplicative rank may be enormous. On this ONE row, equality of abscissa sums is precisely the original mixed collision. The uniform law on those physical records must have norm at least \(N^{-\rho}\); therefore there are at most \(N^{2\rho+o(1)}\) distinct physical records per key (all x's distinct). Summing:
\[
 \#\{\text{actual cheaply repaired target records}\}
        \ll_j N b^u N^{2\rho+o(1)} .                          \tag{3}
\]
This form needs neither the previous gap multiplicity theorem nor a cap on the rank of the resulting additive sums.

## Consequence for the same global true posterior

Counts (2),(3) are independent of any statistical assumption on the book or the target law. If the true retained symmetric word family has one-slot marginal pointwise density compared to the full physical prior of N³ records bounded in \(L^2\) by \(N^{\sigma+o(1)}\) (the actual \(\Xi_{t,1}\) control with any charged subpower retention), then Cauchy--Schwarz bounds the true proportion of cheaply repaired targets by that norm times the square root of (2) or (3) divided by N³. In particular:
\[
\begin{array}{ll}
\text{short-height:}&
 \Pr_t[\text{cheap}]\ll N^{\sigma+o(1)}
       (N^{-2+\lambda u}+N^{-1+6\rho+\varepsilon})^{1/2},\\
\text{log-rank:}&
 \Pr_t[\text{cheap}]\ll
       N^{\sigma-1+\lambda u/2+\rho+o(1)} .
\end{array}
\]
For near-optimal positive microbook exponent \(\lambda=2\rho+o(1)\), both imply that almost every actual target must spend on the order of \(1/\rho\) DISTINCT exceptional addresses if its book has a common arithmetic chart for its good nodes; more precisely take \(\lambda u<2-2\sigma\) or \(<2-2\sigma-2\rho\) with positive fixed slack, respectively. If the tested core has no such marginal bound then (2),(3) alone still hold on ordinary physical counting measure; one may not assert the posterior consequence for a single rare target without its density bound.

The conclusion is uniform over the chosen chart and book **on ordinary counting measure**. At a fixed terminal with the actual uniform marginal density bound it is consequently also valid for each individual fitted book, without treating hidden test rows as known. This is not a statement that all possible adaptive per-target charts are free.

**Obstruction.** A proof of full Slopes still needs to force a genuinely successful book mostly inside one such arithmetic chart, or to bound the actual exceptional-address use below the displayed threshold. Generic high-degree sparse repair models can evade bounded chart menus; nothing here excludes them solely from the presence of positive repairs.
