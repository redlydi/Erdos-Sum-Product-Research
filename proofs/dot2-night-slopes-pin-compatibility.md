# Physical Slopes pins: two distinct obstructions and an aligned rectangle bound

These results concern actual rational Slopes, with \(N^2\) real points per row and globally distinct first and second coordinates. They expose two different ways to fail to force a shared low-parameter chart. Neither example is a counterexample to joint AC.

## 1. Sparse full physical planar dictionaries need not yield small arithmetic charts

Fix a sufficiently large integer \(K>1/\rho\); set \(N=3L^K\). For \(i\in[L]^K,\ a=0,1,2\), let
\[
  r_{i,a}=a+\sum_{j=1}^K z_{j,i_j},\qquad v_{i,a}=(1,r_{i,a}),
\]
with positive rational grid parameters chosen generically as detailed below. Use actual points \(P_{i,a,k}=T_{i,a}+k v_{i,a}\) for \(0\le k<N^2\), with additive tags \(T_{i,a}=T_0+\sum_j T_{j,i_j}+aT_*\) in \(\mathbb Q^2\). Generic tags avoid the finitely many coordinate coincidences: within a row both entries vary; between two rows their independent tag coefficient vectors differ. Define the usual one-coordinate axes through any base tuple \(c\), by replacing just its \(j\)-th digit by \(i_j\). Both tags and directions give the exact physical equality
\[
 P_{i,a,k}=\sum_j P_{\mathrm{axis}_j,0,k}-(K-1)P_{c,0,k}
                 +a(P_{c,1,k}-P_{c,0,k}).
\]
For each axis and base row keep its true point \(k=0\) and its points at \(k=eL^h<N^2\) for \(1\le e<L\). Every required point is a true short signed affine combination of these digit positions by base-\(L\) expansion (the coefficients sum to 1). The catalogue has \(O_K(L^2)=o(N^{2\rho})\) points and the coefficient length is bounded in terms of \(K\), uniformly for every physical point and every \(N\). This is a planar dictionary, **not** unrestricted joint reconstruction of its multiplicative row tag.

These exact gap equalities also pin the directions in any compatible linear lift: \(v'_{i,a}=v'_i+aW\), and \(v'_i=\sum_j v'_{\mathrm{axis}_j}-(K-1)v'_c\). Three base directions pin \(v'_c,W\) up to a common scalar (two independent nonparallel directions and the genuine third interpolating direction). At each axis tuple two directions \(a=0,1\) together with \(W\) pin its two vectors via a nonsingular \(2\times2\) system. Thus at most \(2K+3\) true anchor rows locally force the target direction, and the formula is equivariant under any common projectivity. Greedy packing of centers at Hamming distance at least three gives \(\gg_K L^{K-2}\) disjoint catalogues. For a fixed target, diagonal cyclic translations by distinct digits also give disjoint local anchor sets (take the target different from the chosen centers on every coordinate); each fixed local anchor role is a bijection of targets in a fixed translated round, bounding its congestion uniformly in terms of \(K\).

Nevertheless take the \(z_{j,l}\) independent at first. The transcendence degree of any \(M\) of the distinct formal slopes is the rank of their affine linear forms, at least \(\max_j|\pi_j(I)|\ge (M/3)^{1/K}\), by projecting onto one coordinate block. Fix any bounded degree and polynomial height bound on proposed chart coefficients. For a fixed \(N\), finitely many chart formats with fewer parameters than that rank give only proper algebraic subvarieties on each selected slope tuple, by dimension. Choose positive integral \(z\)'s avoiding all the finitely many preimages. For a common postchosen Möbius map, allow its inverse's four parameters in the chart count. Therefore on any polynomially large subset of rows no chart with bounded degree, polynomial coefficient height and a fixed (or slowly growing) number of parameters exists.

One can make all actual slope tags multiplicatively independent at the same time: for each row \(e\) choose a private prime \(p_e>N+3\); on its linear zero hyperplane modulo \(p_e\) no other row's zero hyperplane coincides, and fewer than \(p_e\) competitors cannot cover it. Chinese remaindering all parameter coordinates produces a positive congruence grid, still Zariski dense for avoiding the finitely many chart varieties. Each private prime divides exactly its own direction. This gives the proposed full-fibre planar rigidity, but the **joint** AC in this example is easy by the product projection.

## 2. A complementary product-cube obstruction

Let \(N=A L^K\) for \(L=2^\ell\) and fixed \(A\ge3(K+1)\), with \(K>1/(2\rho)\). Write each \(i\in[L]^K\) as groups of \(\ell\) binary digits and \(d=K\ell\). Set
\[
  r_{i,a}=2^a\prod_{j\in S(i)}p_j,\qquad 0\le a<A,
\]
with distinct large primes. For every law the \(m\)-fold product support has size at most \(((A-1)m+1)(m+1)^d\), so slope-only collision is at least its reciprocal. Since \(d=(\log N)/\log2+O_K(1)\), this is at least \(N^{-2\rho m}\) for every sufficiently large fixed \(m\), irrespective of the selected law.

The same coordinate axes supply small catalogues of real direction pins. Calibrate a Möbius map \(F\) from a triple \(r_{c,s},r_{c,s+1},r_{c,s+2}\) to \(2^s,2^{s+1},2^{s+2}\); on these actual numbers \(F(z)=z/r_{c,0}\). Then \(F(r_{i,a})=2^a\prod_j F(r_{\mathrm{axis}_j,0})\). The target is unique, and after any common projectivity change \(F\) by its inverse. Each calibrated value is a ratio of multilinear bracket products. Take disjoint calibration triples for each of the \(K\) axis inputs and the target, and clear denominators to get a literal multiaffine homogeneous numerical relation in the participating rows (use only the differing axes if some digits agree, and avoid using the target itself in its pins). There are again \(\gg_K L^{K-2}\) disjoint axis catalogues and bounded-congestion translated repairs of these numerical pins. No small simultaneous planar linear dictionary is asserted in this second example.

The obstruction to small charts is again robust. Any \(M\) distinct slopes involve at least \(M/A\) different binary exponent patterns, whose rational linear span has dimension at least \(\log_2(M/A)\): project injectively onto independent coordinate positions and count binary vectors. The corresponding independent Laurent monomials are algebraically independent over the rationals when the primes are formal variables. For \(r+1\) such independent monomials, any specific rational chart in \(r\) parameters of degree at most \(D\) gives a nonzero polynomial relation of degree at most \((10D(r+1)^2)^{r+1}\) by monomial counting after common denominators. For fixed \(C,D\), the logarithm of the number of coefficient formats of height \(N^C\), and chosen slope tuples, is polylogarithmic for \(r\le d=O(\log N)\). Choose the primes in a pool of size \(\exp(\sqrt N\log^2 N+O(\log N))\) on the logarithmic scale of prime counts (e.g. all primes up to \(\exp(\sqrt N\log^2 N)\)); the usual finite-set polynomial zero bound and a union bound avoid every such nonzero relation at once, as well as collisions of chosen primes. This excludes every chart with \(r<\log_2(M/A)\) at the declared degree/height (allow four extra parameters for a common Möbius map).

Even with all \(N^2\) physical points per direction one can give this second example easy joint AC: assign the \(i\)-th row distinct abscissae \(Q R^i+k\), \(0\le k<N^2\), with \(R>m_N\to\infty\), \(Q>2m_N N^2\), and generic intercepts for disjoint ordinates. For every \(m\le m_N\), an equality of \(m\)-term abscissa sums forces the two row multiplicity profiles to agree by the base-\(R\) tagged part. Uniform row mixtures therefore have joint collision at most \(m!N^{-m}\). This does not claim that such tagged abscissae also realize the planar dictionary from the first example. The two examples cannot be stacked without a genuine argument coupling **both** high joint energy and the same numerical linear constraints.

## 3. Positive elementary compatibility test if indexing actually aligns

Suppose distinct slopes on true cells are \(r_{ij}=\phi(u_i+v_j)\) for one nonconstant rational Möbius map; every used sum is distinct by injectivity. In a nondegenerate aligned rectangle, \(r_{ij} r_{i'j'}=r_{ij'}r_{i'j}\) is impossible for affine or reciprocal-affine \(\phi\). Otherwise write \(\phi(z)=c(z-a)/(z-b)\). The ratio across the two rows, as a function of \(v\), is
\[
  \frac{(v+u_i-a)(v+u_{i'}-b)}{(v+u_i-b)(v+u_{i'}-a)}.
\]
The two monic quadratics have equal linear coefficient and different constants; equality at the distinct column values holds exactly when
\(u_i+u_{i'}+v_j+v_{j'}=a+b\). Consequently for each used cell its opposite sum (if present) is uniquely prescribed, and each true cell belongs to at most one balanced rectangle. If an edge set also factors numerically as \(r_{ij}=s_i t_j\) on its actual indexing, then all its 4-cycles are balanced and hence edge-disjoint. Deleting at most \(|E|/4\) edges makes it \(C_4\)-free. The elementary rectangle extremal count then bounds \(|E|\ll\min(I\sqrt J+J,J\sqrt I+I)\). This yields an incompatibility only after a common actual alignment. Free choices of independent row dictionaries give no such alignment.

The examples, rank and rectangle arguments were separately audited. This does not use or claim a proof of the unrestricted Slopes condition.
