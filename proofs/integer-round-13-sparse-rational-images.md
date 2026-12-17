# Round XIII: Sparse rational images, adaptive sum charts, and two-observation fibers

**PROVEN.** Independent of AC and of the external full proofs. The following estimates were independently audited mathematically. No new Lean certification of the unit-equation argument is claimed.

## 1. Sparse rational images have bounded moments

Fix m=2k≥4 and L≥1. For i≤m, let Γ_i⊂R_{>0} have multiplicative rank at most h, and let F_i be a nonconstant complex rational function with at most L terms in each Laurent numerator and denominator. Degrees and exponents need not be bounded. Let B_i be a finite set of finite outputs in F_i(Γ_i). With arbitrary nonnegative weights w_i, the weight of the solutions to Σ_i ε_i b_i=0, b_i∈B_i, ε_i∈{−1,1}, is at most
```
exp(C_(k,L)(h+1)) ∏_i ||w_i||_2 .
```
The same holds for ∏ b_i^ε_i=1 if outputs are nonzero and **every** F_i is not a scalar times a Laurent monomial.

**Proof.** Fix one positive input for each output. Clearing denominators gives a nonzero Laurent polynomial P in independent input variables with at most M=(m+2)L^m distinct nonzero monomials. At a solution partition its terms into minimal vanishing blocks. In each block divide by a marked term. The ratios of the monomial values give a nondegenerate solution to a linear equation in a multiplicative group of rank at most mh, since that group is a monomial image of the product of the Γ_i. The [Evertse–Schlickewei–Schmidt unit-equation theorem, Theorem 1.1](https://annals.math.princeton.edu/2002/155-3/p04) therefore bounds the list of normalized ratio tuples by a constant exponential in mh+1; a two-term block fixes its ratio outright. Counting all partitions and tuples yields at most Bell(M) exp(M(6M)^(3M)(mh+1)) cells. There is no degree, height, or coefficient dependence here.

In a realized cell fix a positive base point c. Monomial-ratio equations, in logarithms relative to c, have integer matrix D. Integer vectors spanning its real kernel parametrize the positive solutions as u_i=c_i t^{v_i}, with t in a positive real torus and v_i integer vectors. The block cancellations now hold identically; denominators are not identically zero because they were valid at c. Hence the original rational identity holds on the complex torus.

Coordinates v_i=0 are fixed. Group the remaining vectors by parallel direction, choosing a primitive integer representative v for each direction and writing v_i=e_i v with e_i≠0. In the additive identity let H_v(t^v) be the total signed contribution of a direction class. A pole at a∈C* gives the irreducible divisor t^v=a, because a primitive vector extends to a unimodular basis. Such a divisor occurs for no nonparallel direction. It cannot be a pole in a constant sum; hence H_v is a Laurent polynomial. Its nonconstant monomials cannot cancel with another direction's, so H_v must be constant. Consequently no nonzero class is a singleton. For the product equation the corresponding class product has no zero or pole in C*, by the same prime-divisor argument, so it is a scalar monomial. Substitution c_i T^{e_i} into a nonmonomial rational map still has a finite nonzero zero or pole: again no singleton.

Within a direction class every one of its positive input parameters determines the ray parameter and all other coordinates of the class injectively. Apply Cauchy–Schwarz to two class weights and bound the others in ℓ∞ by their ℓ² norms. Fixed coordinates obey the same bound. Ignoring constraints between classes increases the nonnegative sum. Multiply class bounds and sum over cells. This proves the theorem.

In particular, for a single finite chart B and arbitrary ambient set A of size n,
```
E_op(A,B) ≤ exp(C_(k,L)(h+1)) n^(1+1/k)|B|,
|A op B| ≥ exp(−C_(k,L)(h+1)) n^(1−1/k)|B|.
```
Here op=+, or op=× for nonmonomial maps and nonzero operands. The 2k-moment bound gives the corresponding bound on ||B̂||_(2k)^2; interpolation gives ||Â||_(2k/(k−1))²≤n^(1+1/k). Apply Hölder on the compact dual of the finitely generated output subgroup, then Cauchy–Schwarz on the convolution. Thus |A+A|≤n^(2−δ) forces every such chart to contain at most n^(1−δ+η) members of A for any fixed η>0, sparse bound L fixed, h≤c_(η,L)log n, sufficiently large n (choose k>2/η before h). The same statement with product deficit holds for nonmonomial maps. Related weighted polynomial-energy results appear in [Mudgal's work](https://link.springer.com/article/10.1007/s00208-023-02762-z); no literature-priority claim is made.

## 2. A product fiber reduces additive charts to genuine valuation flats

Allow each chart to be a Minkowski sum a_0+Σ_(j≤d) a_j Γ_j of unrelated positive multiplicative groups of ranks ≤h, with arbitrary real coefficients. Every sparse univariate Laurent image belongs to this class, without bounds on exponents.

For two such charts U,V and fixed z≠0, all positive rational x with x∈U, z/x∈V lie in a union of at most exp(C_d(h+1)) affine valuation flats of dimension ≤h.

**Proof.** Write x=P(u), z/x=Q(v), with P,Q affine-linear sums in independent group slots. If either polynomial is constant the conclusion is immediate. Otherwise P(u)Q(v)−z is nonzero with at most (d+1)^2+1 terms. The unit-equation cell argument above, now of total input rank at most 2dh, gives exp(C_d(h+1)) cells.

On a cell the two pullbacks are Laurent polynomials with product z. Both must be units in the Laurent polynomial ring, hence scalar monomials. Write the first C t^v. If v=0 then x is fixed. Otherwise at least one original input term has exponent v, so x is a fixed scalar times that slot throughout the cell. Ratios of rational outputs from a cell lie in Γ_j∩Q_{>0} of rank ≤h. This gives the asserted flat regardless of all gauges and coefficients.

**Fully post-product crossed-grid escape.** Suppose |A+A|,|AA|≤n^(2−δ). Sample z with its uniform-pair product law and write x_i y_i=z for its r ordered factorizations. Let ρ_h(z) be the largest fraction of first factors in any valuation flat of dimension ≤h. The [light-trie theorem](integer-round-11-light-trie-rank.md) gives ρ_h(z)≤n^(−a) except on polynomially small mass for some a=a(δ)>0 and h≤c_0(δ)log n.

After observing z, give every row and column up to K of the charts just defined. Keep i→j if x_i+y_j lies in both palettes. For fixed endpoints ℓ,k of a two-step path, group middle indices by row chart used at ℓ and column chart at k. Subtracting these endpoints preserves the chart class. The preceding theorem bounds each group's size by r exp(C_d(h+1))ρ_h(z). So the total path number P satisfies P/r³≤K² exp(C_d(h+1))ρ_h(z). Put τ=sqrt(P/r³). Vertices of outdegree below τr send at most τr² edges, vertices of outdegree ≥τr receive at most τr² edges; remaining edges cross one oriented cut of size ≤r²/4 (for P=0 use the positive-outdegree/zero-degree cut). Thus retained density ≤1/4+2τ. For fixed d,δ and sufficiently small h≤c_(d,δ)log n,K≤n^κ this is 1/4+n^(−Ω(1)) outside polynomially small pair mass. There is no common catalogue and charts can vary after z.

The Laurent assumption matters: f(t)=(t+2)/(2t+1) satisfies f(t)f(1/t)=1. Clearing denominators in D={L f(2^j):−m≤j≤m} gives arbitrarily rich integer product fibers at L² captured by a single rank-one rational chart. This is not an ES counterexample.

## 3. Two observations

Let X,Y,U iid uniform A. Put Z=f(X,Y), with y↦f(x,y) injective for every x. As second observation let W=X+U, or W=XU in positive rationals. For each z choose up to K rank-h sparse rational charts after seeing z. For product as second observation require nonmonomial maps. Let T_zw be the number of possible first factors for the joint observation and θ_zw their fraction covered by the z-menu. For every M≥1,
```
E[θ_ZW² · 1_{T_ZW≥M}] ≤ K exp(C_(k,L)(h+1)) n^(1/k)/M.
```
The observation's mass is T_zw/n³. Write B_z for covered possible first factors in row z. Partition its menu into disjoint pieces; the asymmetric energy bound and Cauchy–Schwarz give Σ_w(T_zw θ_zw)²≤K exp(C_(k,L)(h+1)) n^(1+1/k)|B_z|. Also Σ_z |B_z|≤n². Sum and divide by Mn³. This gives escape on polynomially rich joint fibers, not a proof that such fibers are typical.

## 4. Product deficit and high rank do not supply joint ambiguity

Independently retain each word in {0,1}^m with probability p=2^(−0.15m). With high probability the resulting S has n=(1+o(1))2^(0.85m) points. Its valuation-coordinate pair-sum support has size ≤3^m<n^1.87. Every affine j-flat contains ≤2^j binary words by projection onto pivot coordinates. Individual size-biased fibers are polynomially large except on polynomially small mass by support counting, so they also exhibit strong low-rank escape.

Yet for all but o(1) of the triples x,y,u∈S, x is uniquely determined by the two coordinate sums x+y and x+u. An alternative six-distinct triple takes the form x+d,y−d,u−d, d≠0. There are ≤10^m ambient patterns (eight zero-switch digit triples and two nonzero-switch patterns per coordinate). The expected count relative to 8^m p³ is ≤(5/4)^m p³=o(1). For pairwise-distinct originals the only possible coincident alternatives swap x with y or u: at an active digit both partners coincide opposite the first, which also rules out cross-partner coincidences. Each swap type has at most 6^m patterns and requires four distinct retained words. Its relative expectation is ≤(3/4)^m p=o(1). Repeated original operands are negligible. Concentration of n and Markov finish the claim.

Embed the words into positive integers as squarefree products of distinct primes. Those primes can be chosen to avoid the finitely many nontrivial equalities between sums of distinct formal monomials (nonzero polynomials; the Cartesian product of infinite prime sets is Zariski dense). Thus the integer example can have maximal unordered additive pair-sum support. It refutes the proposed double-product ambiguity implication, not ES.

**Open step.** Neither dense charted crossed grids nor polynomial ambiguity after a second observation have been deduced from simultaneous deficits so as to contradict the above. These are support, weighted energy and actual fiber statements, not deductions from Shannon entropy deficits alone.
