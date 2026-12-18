# Fixed scalar gaps and rational transforms of a failing Slopes palette

**Status.** Conditional on (U), the uniform weighted multiplicative restriction for fixed-arity nondegenerate rational unit-equation points, proved from the auxiliary Goel--truncated Vojta family reduction in the Round XXVII Shifts note. Neither Qiu Estimate I/II nor a complete sum-product theorem is used. Below m is the fixed failing mixed moment and rho=1/300000. Constants may depend on all fixed formats and moments but never on coefficient heights or N. This is a restriction on physical configurations at hypothetical all-law failure, not the proof of AC.

## 1. Torus fibers of separated rational sums

Let R be the N positive rational slope names at all-law failure. Every law on R has multiplicative L^{2m} Fourier norm at least N^{-rho}, by projection of a lift to physical labels. Finite convex separation and Hermitianization give a single dual norm-one test with real Fourier coefficient at least N^{-rho} on every member of R. We give enough details of the [toric-pattern estimate](dot-round-27-slopes-toric-pattern-counts.md) for all uses here. For a Laurent polynomial relation of fixed format with arbitrary nonzero rational coefficients on k entries of S⊂R, split the evaluated terms into minimal vanishing blocks. In a fixed pattern choose anchors and collect the monomial ratios in the map M. Write d for the rank of the ratio-exponent matrix. Every block image after coefficient scaling is in a nondegenerate unit equation, so (U) and the projection/fiber restriction inequality imply Λ_{2m} of the joint image is at most O(N^epsilon) for arbitrary epsilon>0. The fiber inequality is valid for sets in a direct product: apply the projection restriction estimate for each fixed dual variable of the fiber, Minkowski in L^m, and then the uniform fiber bound; each fiber is a subset of the second projection. Fixed-format finite products and |S|^k≤N^k absorb every loss into epsilon. Choose d pivot columns with full rank and freeze the other k-d variables. The ratio map is injective on the remaining positive variables (logs, or torsion-freeness). Multiplicative collisions of the d pivot tuples imply collisions in the image. Tensoring d copies of the dual witness lower-bounds their uniform norm by N^{-rho d}, whereas the image upper bound is O(N^epsilon times the inverse square root of the number of tuples). Hence the number of solutions of this pattern is
\[
 O\bigl(|S|^{k-d}N^{2\rho d+\epsilon}\bigr).                    \tag{1}
\]
The case d=0 is the trivial count. The exponents in the Laurent polynomials must have fixed format; the loss is not uniform when k or degrees grow with N.

**Lemma.** Let each f_i be any nonconstant one-variable rational function over Q of bounded degree, and impose sum_i f_i(x_i)=a on x_i∈S away from its poles (nonzero coefficients/signs may be absorbed into f_i). Every nonempty block pattern of the cleared polynomial in (1) has d≥ceil(k/2).

Proof: the cleared polynomial is nonzero as an identity of independent variables. Combine equal monomials and discard zero coefficients beforehand. At one actual solution x, every block vanishes identically on the torus coset xH, H the identity component of ker M over C. This is because all the block term ratios are constant there. Its dimension q=k-d; via a torus parametrization all coordinates are x_i t^{v_i}, with the v_i spanning a q-dimensional rational space. The denominators of the f_i are not identically zero on that coset since they are nonzero at x; therefore the rational-function identity sum_i f_i(x_i t^{v_i})=a holds. Each class of proportional nonzero v_i has at least two members. Otherwise for its unique v_i, choose for each other nonzero direction one integral vector n perpendicular to that direction and not perpendicular to v_i; this is possible over Q, then clear denominators. Apply the corresponding commuting logarithmic derivatives D_n=sum_l n_l t_l d/dt_l to the identity. If there is at least one other class only the singleton can survive, giving a nonzero constant times the iterate (z d/dz)^b f_i(z) identically zero after z=x_i t^{v_i}. Impossible in characteristic zero: any nonconstant rational Laurent expansion at zero has a nonzero nonconstant coefficient, which survives all positive iterates. If there is no other class, subtract the constant terms and the singleton would already be constant. Consequently k≥2 (#nonzero classes)≥2q. QED.

For fixed ell take k=2ell, f_i=±f, where f is any nonconstant rational function of bounded degree, and Z uniform on S away from poles. Thus if s=|S|≥N^{2rho} the additive collision probability of the physical pushforward f(Z) (no injectivity assumption necessary) satisfies
\[
 E^+_\ell(f_*U_S)\ll_{\ell,m,\deg f,\epsilon} N^\epsilon (N^{2\rho}/s)^\ell .   \tag{2}
\]
For s<N^{2rho} the right side is already trivial. One may use different nonconstant f_i per slot in the corresponding relation count. This uniformity permits changing rational coefficients, including high-height projective changes, with N: the number of monomials, their exponents, and the number of block patterns are uniformly bounded. For the additive-energy identity the same f is used on both shores.

## 2. A physical fixed-word gap needs many multiplicative coincidences

Fix any length j>=2 and nonzero rational coefficients c_1,...,c_j with sum c_i=0. Let ell_1,ell_2 be independent rational linear forms on the coordinate plane. Given any h!=0, let S_h consist of original rows having at least one witness of j actual (not necessarily distinct) points P_i from that row with sum c_i ell_1(P_i)=h. Let ell_1(x,y)=ux+vy and ell_2(x,y)=u'x+v'y. Because each row is on y=rx+t_r, its intercept cancels. The witness condition is (u+vr)sum c_i x_i=h, ruling out u+vr=0. The transverse value is therefore
\[
       \sum_i c_i\ell_2(P_i)=h f(r),\qquad f(r)=(u'+v'r)/(u+vr).
\]
The function f is nonconstant since the forms are independent.

We give the precise common affinity assertion. For each law nu on the full mixed labels, failure implies ||nu^{*m}||_2>=N^{-rho m}. Some consecutive convolution norms have ratio >=N^{-rho}; normalizing these consecutive laws gives nonnegative unit l² vectors F,G on W_0 (all words of length <=m, |W_0|<=O_m(N^{3m})), with sum_z nu(z)<tau_z F,G> >=N^{-rho}. Finite minimax produces a mixture of such pairs with average correlation >=N^{-rho} on EACH label. Cauchy pointwise gives Aff(tau_z P,Q)>=N^{-rho}, where P,Q are the mixture averages of the two squared vectors, Aff(P,Q)=sum sqrt(PQ). Group pushforward increases affinity, so the same holds for ell_2(P_i) on its additive output. There is one common pair of probability measures P',Q' on that output, with support polynomial in N at fixed m. Under each c_i multiplication push it forward, then tensor the j coordinate pairs and then push forward by addition. Product affinities multiply. The result is one pair F_0,G_0 of probability measures of support O_m(N^{3mj}) and for EACH selected r,
\[
                 \mathrm{Aff}(\tau_{hf(r)}F_0,G_0)\ge N^{-j\rho}.
\]
Neither the witnesses nor their coefficients' magnitudes add support factors; the coefficient list and projections must be common to the tested rows.

Let K be the average over r uniform on S_h of translation by h f(r) from the support of F_0 to that of G_0, with zeros elsewhere. Then <K sqrt(F_0),sqrt(G_0)> >=N^{-j rho}. Consequently trace((K^*K)^ell)>=N^{-2 j rho ell}. For each term in the expansion, a closed alternating path forces the additive signed sum of the 2ell increments to be zero, and there are at most |supp F_0| starts. Thus
\[
 E^+_\ell(f_*U_{S_h}) \ge N^{-2 j\rho\ell-O_{m,j}(1)}.                  \tag{3}
\]
There is no step equating two arbitrary hidden neighborhoods. Distinct source and target noise sets suffice.

Combining (2) and (3), for ANY fixed delta>0 choose ell≫_{m,j}1/delta and then N large. It follows UNIFORMLY in the nonzero h, coefficients and projections that
\[
               |S_h|\le N^{(2j+2)\rho+\delta}.                          \tag{4}
\]
In particular a fixed nonzero gap of an arbitrary rational projection of two actual points has at most N^{6rho+delta} different supplier rows. Finite unions of h or direction tests must pay their catalog size. No upper bound on the number of witnesses within one row is asserted.

## 3. Sharper for a horizontal or vertical gap

For first-coordinate projection gaps take f(r)=r; for second-coordinate gaps take f(r)=1/r, whose palette has the same multiplicative dual witness by inversion. If s=|S_h|=N^beta, in the ordinary additive 2ell-word relation partition its k=2ell signed terms directly into minimal blocks. A two-term block determines the second slot from the first and costs probability at most s^{-1}, exactly without N^{2rho}. For a block of a>=3 terms, anchor one entry and take the nondegenerate vector of a-1 ratios. Conditional on the fixed anchor the remaining a-1 entries map injectively into the unit equation. Tensor a-1 tests and apply (U); including anchor choices the block cost is at most C N^epsilon s^{-(a-1)}N^{2rho(a-1)}. Disjoint blocks depend on disjoint prior slots, and all patterns are finite at fixed ell. (Repeated named values do not require distinct-slot exclusions.) Thus each slot costs in its exponent at least
\[
 \min\{\beta/2,\ (2/3)(\beta-2\rho)\}.
\]
If beta>max(2j,2+3j/2)rho+delta, this is strictly greater than j rho by some positive constant depending on delta. Take ell large at fixed m,j, then epsilon tiny and then N large. This contradicts (3). Hence axial gaps satisfy (4) with (2j+2) replaced by max(2j,2+3j/2). At j=2 this is **5rho**, including arbitrary moving h. In such a configuration any horizontal-gap dictionary meeting at least one pair of distinct points on every row must have at least N^{1-5rho-delta} entries. Moreover, anchoring one point on every row yields N^2-1 distinct nonzero horizontal gaps per row, so their union over the full palette has size at least N^{3-5rho-delta}/2 for large N. Neither conclusion contradicts the permitted unbounded rational heights.