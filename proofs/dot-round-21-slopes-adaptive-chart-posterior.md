# Slopes: posterior escape from adaptively chosen short-parameter rational charts

**PROVEN.** A direct, explicitly weaker-in-rate but broader-in-chart version of Astra's [collision posterior](https://github.com/redlydi/Erdos-Sum-Product-Research/blob/1797456148919e17e7836134fda51b8727096a0b/proofs/astra-collision-posterior.md). For the original full physical uniform iid law this handles arbitrary fixed-complexity rational charts on hidden slope values, with coefficients chosen *after* observing revealed slots. There is no common chart field or height restriction on those coefficients. It pays the number of revealed positions and the full list size, rather than Astra's sharper square-root list cost for metric boxes. No hidden target is supplied for free.

## 1. Uniform weighted estimate for any one short-parameter chart

Fix d,C,m. A chart comprises values of a rational function R(T_1,...,T_d) of numerator/denominator degrees ≤d, with arbitrary rational coefficients, on any specified finite collection of rational parameter tuples each coordinate of reduced numerator/denominator height ≤N^C. Only defined nonzero outputs are retained. The bound below also applies to a fixed finite collection of such chart formats, with constants taken uniformly. Assign nonnegative weights c(r) to the DISTINCT occupied positive chart values r. Then
$$
 \int\left|\sum_r c(r)\chi(r)\right|^{2m}
 \ \le N^{o_{d,C,m}(1)}\left(\sum_r c(r)^2\right)^m.                 \tag{1}
$$
This is the direct rational-image case of the bounded-complexity specialization and bounded-height multiplicative energy methods of [XVIII](integer-round-18-prime-name-collision-cover.md); here is the precise reduction for arbitrary rational inputs. Choose one short parameter tuple representing each occupied value. Treat the boundedly many coefficients of the numerator and denominator as shared parameters. Preserve nonzero numerator/denominator at each selected tuple, distinct output values, and every true m:m product equality by clearing denominators. Each constraint is a polynomial of bounded degree in the shared parameters; its integer coefficients after clearing the rational parameter tuple denominators have size polynomial in N. There are polynomially many actual labels and possible conditions at fixed d,C,m. The fixed-dimensional arithmetic specialization estimate of [XVI](integer-round-16-projective-cross-chart-intersections.md) supplies a common bounded-degree parameter field of heights O(log N), preserving all equality/nonzero constraints. The distinct specialized nonzero outputs have bounded absolute degree and logarithmic height O(log N). Their weighted multiplicative collision sum is bounded by the [XVIII prime/name theorem](integer-round-18-growing-degree-prime-cover.md) (or Bourgain–Chang's suitable bounded-height argument), with all constants fixed. Every physical collision counted before specialization survives and weights are carried unchanged. Extra collisions in the model only increase the upper bound. This proves (1); there is no need to identify the parameter values of different adaptive charts in one common model.

Let U be uniform on the N³ distinct physical Slopes labels (x,y,r), with exactly N² points per row. For any one chart R and any subset of the actual physical labels whose slope lies in that chart, let μ_R be its restriction of U, **without renormalizing**. Write S_R for the set of slopes of that subset and f_r≤N² for its actual records per slope. In the full mixed group,
$$
 \|\widehat{\mu_R}\|_{2m}^2
 \le N^{o(1)}\sum_{r\in S_R}(f_r/N^3)^2
 \le N^{-2+o(1)}|S_R|\le N^{-1+o(1)}.                          \tag{2}
$$
Indeed full mixed collisions imply the scalar product equality; its weighted moment uses the indicated f_r/N³ masses. This ignores only necessary constraints and never assumes independence between slope and additive coordinates. The bound is uniform over all chart coefficients, subsets, and any allowed choice depending on other exposed records.

## 2. A chart-list posterior bound at a true collision

Take two independent length-m words of iid draws from U. Assign each of the 2m slots its actual plus/minus sign in the equality of full mixed group labels. Write E=E_m(U)>0. Condition on the actual full collision. Before seeing anything, fix a set of r revealed positions, r between 0 and 2m, and k specified hidden target positions, k≤2m−r. After observing the r entire physical records, a predictor may output at most K rectangles, each specifying one chart of the above fixed complexity for each of the k target slopes. Chart coefficients, finite short parameter subsets, and rectangles may depend arbitrarily on the reveal and independent public randomness. It succeeds if the hidden k slopes lie in one common proposed rectangle. No conditioning on a hidden slope or its repair is permitted in choosing the predictor.

Then
$$
 \Pr[\text{success}\mid\text{full collision}]
 \le \min\big(1,\ K\,N^{-k/2+o_{d,C,m}(1)}
                       E^{-(r+k)/(2m)}\big).                    \tag{3}
$$
One may additionally choose the target positions from a bounded menu after the reveal, with a corresponding union bound. Under failed full uniform moment E≥N^{-2ρm},
$$
 \Pr[\text{success}\mid\text{full collision}]
 \le \min\big(1,\ K\,N^{-k/2+\rho(r+k)+o(1)}\big).              \tag{4}
$$
For r=m and k a positive fraction c m with c>2ρ/(1−2ρ), this gives a genuine exponentially small polynomial power for subcritical list exponents.

**Proof.** Fix the entire revealed records and every public randomness outcome. The remaining 2m−r iid draws retain their independent physical laws before imposing the collision. Their signed group sum must hit the determined residual g. For one of the proposed rectangles the true unconditional mass of that hit with the k target restrictions is a Fourier coefficient of a product of 2m−r factors: k restricted unnormalized polynomials \widehat{\mu_{R_i}} (or their conjugates), and 2m−r−k unrestricted \widehat U (or conjugates). Work on the compact dual of the finitely generated actual label group, normalized Haar. Haar orthogonality counts these genuine signed completions; take absolute values. Hölder with exponent 2m on each of the factors and the remaining constant 1 (if r>0) gives the upper bound
$$
 \prod_{i=1}^{k}\|\widehat{\mu_{R_i}}\|_{2m}
                   \|\widehat U\|_{2m}^{2m-r-k}
 \le N^{-k/2+o(1)} E^{(2m-r-k)/(2m)}
$$
by (2). The bound is pointwise for EVERY fixed reveal and proposed rectangle, uniformly in its coefficients. Sum over the at most K rectangles to upper-bound their union. Averaging over the original unconditional probability law of the revealed slots and of public randomness leaves the same upper bound on the joint mass of success AND true collision. Divide by the actual E to prove (3). There is no approximation of a posterior collision distribution by independent draws, nor a data-dependent chart specialization used to compare different reveals: independence was used only before conditioning, for the hidden-slot numerator at a fixed reveal. Equation (4) follows from the failure inequality.

More generally if each chart in each rectangle covers ≤M_i actual distinct slopes for its ith target, replace N^{-k/2} by N^{-k}∏sqrt(M_i) in (3) and (4). A predictor of such compact charts from r revealed slots may also output physical row restrictions; (2) accommodates them. The identical argument accepts any explicit bound on the weighted moment of a proposed restriction, rather than requiring it to arise from a rational function; this is the direct unconditioned-numerator alternative to metric-cell posterior methods.

## 3. Meaning for the frame and palette route

A recovery formula for a hidden slope written as a *rational function of boundedly many short parameters* and of a bounded list of already revealed actual constants gives precisely the chart type allowed here, even if those revealed constants have unbounded height. Therefore the following would be a sufficient information-theoretic contradiction to all-law or full-uniform failure at a fixed m: from the true specified reveal alone (and genuinely independent randomness), construct a subcritical list of such charts that recovers a sufficiently large number of hidden slopes simultaneously with polynomially larger success than (4). In particular when r=m and k≥c m for fixed c≫ρ, a subpower list cannot succeed with any fixed positive probability.

This replaces the restrictive requirement that a reconstructed hidden slope itself have small relative height, and permits arbitrary rational-projective images of short parameters tailored to the reveal. It still requires a genuine predictor. A source palette containing the exact hidden target's repair supports, or a box chosen after seeing both hidden endpoints, is not such a predictor. In the [XX common frame boxes](dot-round-20-slopes-same-law-frame-boxes.md), the source word and translate depend on the target row and the actual point frame; their parameters need not be short and the chart is not necessarily specified by the revealed half. One cannot charge their cost as zero. Nor does a menu of valuation vectors at finitely many primes automatically become a bounded-complexity chart: the unprobed prime support and heights can be unlimited.

**Open:** force the efficient adaptive chart prediction from the full uniform failure law, or bound the contribution of collisions for which it cannot be produced. This theorem itself does not prove unrestricted Slopes or AC.


## 4. A genuinely joint algebraic-model posterior bound, with no parameter height assumption

A different predictive format is useful for actual secant-trade matrices. After revealing the same r actual slots, let the predictor output K algebraic subsets of affine k-space, each of dimension ≤d_0 and total degree (sum of degrees of its components) ≤D_0. Coefficients and their heights may depend freely on the reveal, even be complex. The target tuple consists of the ordered k hidden **slope values**, not their planar coordinates.

For any finite slope set R of size N, a degree-D_0 variety of dimension d_0 meets R^k in at most D_0 N^{d_0} points. Here is a direct proof. For each irreducible positive-dimensional component choose a coordinate nonconstant on it. Its slice at any prescribed value of that coordinate is empty or has strictly smaller dimension and total degree at most the component degree (hyperplane section). Sum the inductive bound over at most N choices of that coordinate, and then over components, keeping degrees additive. Dimension-zero components have at most their degree many geometric points. The ambient number of coordinates is fixed but the coefficients' height is irrelevant.

For each fixed resulting slope tuple, restrict the kth hidden slot to exactly its indicated actual row. The unnormalized restriction of U to a row has Fourier L^{2m} norm at most N^{-1}H^{-1/(2m)}, where H=N²: conditional on the row, the first-coordinate m-fold additive collision probability is at most 1/H, since fixing 2m−1 actual abscissae determines the other one. Ignoring the resulting slight extra factor would still give the following simpler bound. Repeat the direct unconditioned-numerator argument of §2 on this fixed tuple, then sum over ≤K D_0 N^{d_0} options. It proves
$$
 \Pr[\text{hidden slope tuple lies in a predicted variety}\mid
                  \text{true collision}]
 \le \min\big(1,\ K D_0 N^{d_0-k-k/m}
                           E^{-(r+k)/(2m)}\big).
$$
At a failed moment this is at most
$$
 \min\big(1,\ K D_0 N^{-(k-d_0)+\rho(r+k)-k/m}\big).              \tag{5}
$$
This formula needs neither short input parameters nor metric-box coherence. It covers rationally parameterized models with arbitrary parameter heights, as long as their image closure has the stated bounded dimension and degree; more explicitly a model with d_0 free parameters and bounded-degree maps has image dimension ≤d_0 and bounded degree by elimination. The tuple may have jointly constrained coordinates rather than form a Cartesian product. A large product of independently variable one-parameter charts does not give a dimension saving, so (5) is a complement to (4), not a replacement.

**Implication for the missing trade-matrix step.** A genuine same-terminal repair on a fixed list of rows gives a linear equation in their slopes,
$$
 \sum_i d_i r_i=0,\qquad d_i=x'_i-x_i,\quad \sum_i d_i=0.
$$
A family of independent such equations can constrain the hidden slopes in an affine space of small dimension, after substituting the revealed slopes. If the equations are determined, up to a parameter family of bounded degree and sufficiently small dimension, by the revealed records alone, (5) gives a quantitative contradiction to successful prediction at failure (provided the projection to the k target coordinates really has the claimed dimension). The same holds for any other actual relation producing such a model. A trade matrix selected from the hidden term's physical alternatives is NOT automatically predictable; its coefficients may carry exactly the missing information. This formulates the necessary low-dimensional interface without bounding rational heights.

If an extra random transcript T is used in the prediction and raises conditional success to θ, set p_0 to either unconditional-with-reveal upper bound in (4) or (5), if <1. Giving the predictor an independent conditional copy of T given the reveal and any pre-existing public coins reduces it to the legal prior predictor. The public coins must themselves be independently chosen given the reveal. Without this conditioning a transcript encrypted by public coins need not satisfy the asserted information cost. Binary relative entropy data processing on the success event then gives the information lower bound I(T;hidden targets |revealed records, public coins, true collision)≥θ log(1/p_0)−log 2, using the actual collision law. The predictor must supply enough new information to beat that bound; an existential target-dependent dictionary is insufficient.
