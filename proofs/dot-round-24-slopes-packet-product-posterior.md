# The product of one actual stationary source packet avoids hybrid predictions

**Status: PROVEN quantitative necessary condition at a failed full-uniform Slopes moment, not unrestricted AC.** This is a true one-packet posterior statement. It is not just the existence of many path products on one specially chosen fiber. A single-bit conditioning trick preserves the entry-or-miss event under every stationary update, without charging the number of possible products as advice. Companion: [sparse Laurent carriers and a rigid equal-bin counterexample](dot-round-24-slopes-rigid-complementary-packets.md).

Let H=N², n=NH, E the original two-m-word mixed collision mass, rho=1/300000, and assume E >= N^(-2 rho m). All estimates below take m sufficiently large but fixed, then N large. Probabilities refer to the original uniform iid physical experiment conditioned only on its true mixed collision C, and independent public design randomness.

## The survey and the prediction

Choose h positive target sites, with an independent ordering, and a disjoint positive source S of t sites; conditional on t the positions are uniformly random. Pick t uniformly in any fixed interval of Delta integer sizes contained in [0,m-h]. The other sites are untouched. Independently unpin each source row name with probability theta in (0,1]; other source names are observed and fixed, not their physical points. All targets have unrestricted names when visited. A prediction set A of positive rationals may be specified using the design, fixed source pins, and the untouched records; in particular this allows the opposite entire negative word. It may not read source points, free source names, or unobserved target data. A preassigned N^o_m(1)-valued type of the source may also select among predictions: append the type and the resulting success bit to the source coloring. The public design may be generated for each tentative suffix by independent public seeds. Dependence on labeled addressed positions, rather than permutation invariance of the algorithm, is allowed.

Assume that for any admissible fixed prediction A and any base slope r, the unnormalized physical restriction to rows in r A/A has Fourier L^(2u) norm at most N^(-a+o_m(1)) with some fixed a>0, where 2u is any fixed even integer >=h, at least 4. The estimates are uniform over forecasts and r. In particular:
* If A is covered by at most N^gamma short rational charts (bounded format, polynomial-height arguments, arbitrary rational coefficients), one may take a=1/2-gamma for gamma<1/2: A/A uses at most N^(2gamma) such charts, and the weighted multiplicative chart estimate and Cauchy over assigned subsets give the bound.
* If A is covered by at most N^gamma hybrid chart-times-sublog-rank patches, one may take a=1/4-gamma/2 for gamma<1/2, by the [XXIII hybrid estimate](dot-round-23-slopes-hybrid-chart-quotient.md) on r A/A. Patch groups and charts may all differ. The same value works for translates of a common sparse proper Laurent ball modulo a common sublog-rank group as proved in the companion note.

Writing pi_S for the true product of the t source slopes, we have
\[
  \Pr_C(\pi_S\in A)
  \ \le\ {2\rho m\over a}\left({1\over\theta\Delta}+{1\over h}\right)
              +o_m(1).                                    \tag{1}
\]
Here and below the little-oh in the proof is for each fixed design size m as N grows (no unproved diagonal limit). For example take h approximately m/2, t from 0 to m-h, all source names free. A single hybrid patch then has success at most 32 rho + O(rho/m) + o_N(1), about 0.000107. With theta=1/200 choose h approximately sqrt(theta)m/(1+sqrt(theta)), t from 0 to m-h. The bound for one hybrid patch becomes 8 rho (1+1/sqrt(theta))² + O_theta(rho/m) + o_N(1), below 0.0062 for sufficiently large fixed m. Restricting t to an interval with positive lower endpoint changes only the displayed Delta. A random t is important; (1) is not asserted for every individual t or all products of a fixed word. The invariant sets may have large cardinality; it is their true norm on ratio menus that matters.

## Rank accounting on the true law

Use the [XXIII equal-bin decoder and heat bath](dot-round-23-slopes-stationary-mixed-packet-sweeps.md). Here are details addressing the outside-data dependence. For each tested position in a signed ordering with all negatives first, and with an independent theta mask on positive slots, fix the entire mask and its pinned names at the beginning; conditional on these names every physical bank is independently uniform on its original labels. For each currently revealed prefix one may predeclare a coloring of the next suffix S using that prefix (but **not the unrevealed current pivot value**), its pins and the design. Include the success bit in its at-most K_N=N^o_m(1) colors. For each suffix color c the score at a candidate pivot is the probability that an independent suffix on the specified banks has this color and the required numerical mixed total. Its positive dyadic bins number J_N=O_m(log n). Holding the prefix and bin fixed, the reciprocal of the number of candidates in the bin sums to one over that bin. Summing over c and bins, and revealing pivot slots in order (or backwards-inducting over the remaining weighted conditional sums), gives
\[
 \mathbb E_C\sum_i-\log a_i\le-\log E+2m\log(K_N J_N).
\]
Here a_i is the fraction of the pivot bank whose required colored source weight is in the actual weight's same dyadic bin. Predeclared prefix dependence is legitimate in this pointwise bound: once a prefix is fixed, each candidate has a score for every predeclared c, and the future-induction bound holds uniformly on its extended prefix. To realize the predictor's untouched data for a tested suffix size, take the current pivot and h-1 other uniformly chosen sites of the earlier positive prefix as the target set; the rest of the prefix and all negatives supply the untouched records. Generate these design choices in advance at every size, with a uniform ordered target list conditioned to have the tested pivot at the chosen update index. Ignore the earlier records in the other h-1 target positions when computing A. Thus the relevant position at each tested suffix size has the desired design marginal. Forcing it unpinned costs at most 1/theta for the nonnegative rank cost; the suffix pins still have exactly their required law because the masks were independent. Divide by Delta. The average per tested pivot logarithmic cost is at most
\[
        L={-\log E+2m\log(K_NJ_N)\over\theta\Delta}.
\]

Fix the actual source color c (so fix the truth value of pi in A), and the dyadic bin of the initial colored numerical mixed source weight p0. When visiting a target, redraw it and all source points from the exact conditional original law given the complement, C, the named pins, c and this bin. This refresh preserves the uniform law conditioned on those data: pre- and post-states are independent identical conditional draws given its fixed complement. In particular each step, averaged over the ORIGINAL conditional collision law, has the same marginal as a coordinate of the preceding rank experiment. The average of its -log a_i is at most L. On any fixed past its new target has conditional masses at most 2/(n a_i). Once its value is chosen, its required source numerical total is fixed. The kernel for the next new target depends on the past through the current mixed source total, fixed pins and colors, and untouched target values, not the particular filling of the packet. Even without this last observation, conditioning on the whole past only decreases entropy. There is no independent-product assertion about the h post-update targets.

## Entropy sandwich and mixture

Let T be the ordered h new physical target records, let X denote the initial full base word and design, and let G be the final numerical mixed source total. Conditional entropy chain rule and the preceding maximum atoms give
\[
 H(T\mid X)\ \ge h\log(n/2)-hL .
\]
Indeed condition further on the full physical past separately in each term. Given X the allowed totals G satisfy p_{S,c}(G)>=p0/2, so there are at most 2/p0. Also
\[
        \mathbb E_C\log(1/p0)\le\log(K_N/E).
\]
For the latter first expose the prescribed design, pins and all nonsource records under the unconditioned original iid law. They fix the numerical mixed total required of S by C. Sum over c: the conditional expectation of 1_C/p0 is at most K_N (zero-probability colors never contribute). Average and divide by E, then use Jensen. This works also after making the success bit a color and with prescribed types as above.

For fixed X,G the entire new target list must have one specific full mixed group sum, since the base and outside did not change. On success every successive source product remains in A, so the ith replacement row lies in r_i A/A for the original ith target slope r_i. Fourier inversion of that fixed **three-coordinate** terminal and Holder with L^h dominated by L^(2u) show there are at most n^h N^(-ah+o_m(1)) allowed target lists. On a miss use n^h. Because success is determined by X, this gives
\[
 H(T\mid X)\le \log 2+\log(K_N/E)+ h\log n-
                    a h\log N\,\Pr_C(\pi_S\in A)+o_m(\log N).
\]
Subtract and use the explicit L bound. This proves (1), including its same-law and original-denominator claims.

For a separate path-occupation version, fix before the piece forecasts A_i at its successive times, optionally using the already observed entire piece-start state, with each ratio menu r_i A_(i-1)/A_i satisfying the same norm bound. Do NOT preserve these new membership bits when they use hidden start-state data; use the original predeclared heat-bath colors instead. Let sigma mark the steps for which both successive products hit their respective forecasts. Given X,G,sigma only those positions are restricted; at all others use norm at most one. The entropy of sigma is at most h log 2, yielding
\[
 {1\over h}\mathbb E |\sigma|\le {2\rho m\over a}
        \left({1\over\theta\Delta}+{1\over h}\right)+o_m(1).
\]
Consequently the expected number of visited states missing their forecast is at least (h-E|sigma|)/2. A predictor with at most B entire intra-piece schedules conditional on X can send a schedule index at extra entropy cost log B; unrestricted online dependence on unseen random outputs is NOT free. These variants should not be confused with predicting every target from arbitrary hidden information.

**Limit.** The proof does not extract any such prediction with high success from an arbitrary rational input. In particular high-complexity strata are not automatically sparse Laurent balls or hybrid charts, and one specially chosen terminal may have very broad or very narrow transitions. No unrestricted AC, independent integer theorem, or Lean verification is claimed.