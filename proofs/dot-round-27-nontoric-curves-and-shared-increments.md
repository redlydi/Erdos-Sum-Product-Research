# Round XXVII: non-toric curves, projective subsums, and repeated physical increments

**Arithmetic input and status.** Use only the weighted nondegenerate-rational-unit equation lemma (U) in our [Round VIII note](dot-ac-round-8-conditional-weighted-shifts.md), conditional on the rank-free compressed family/dimension drop from [Goel, §§3–4 and §5.4](https://hexagonmath.org/pdf/2612.01634v1) and the effective rational truncated-height input there. Neither Qiu Estimate I or II nor a complete sum-product theorem is used. Below are independent deductions from (U). Our [punctured-line manuscript](dot-round-27-punctured-line-mobius-moments.md) needs only Vojta on a product of marked rational projective lines for the Möbius case, but does NOT alone provide (U) in arbitrary arity. Constants may depend on the displayed fixed arities, degree, moment and exponent, never coefficients, heights or N.

## 1. Bounded-degree non-toric plane curves

For fixed p=2m and epsilon>0 the arithmetic input (U) is the homogeneous character bound
\[
  \Lambda_p(T)\le C_{n,m,\epsilon}|T|^\epsilon
\]
for any finite set of rational nonzero tuples satisfying one nondegenerate equation of n boundedly many terms after projective normalization, with nonzero fixed rational coefficients. Nondegeneracy means no nonempty proper homogeneous subsum vanishes. The norm is Haar L^p of a Fourier sum over the tuples, divided by its coefficient ell^2 norm. Multiplicative coordinate scaling does not change it, and signs can be split into boundedly many orthants.

Let C be a geometrically irreducible plane curve, defined by a rational Laurent equation F which after removal of monomial factors is an absolutely irreducible ordinary polynomial of total degree at most D. Suppose the exponents in F affinely span dimension two. Every finite S of positive rational points of C satisfies
\[
                  \Lambda_p(S)\ll_{D,m,\epsilon}|S|^\epsilon.                 \tag{1}
\]
Indeed for an exponent subset I, proper and nonempty, its subpolynomial F_I has no common factor with F: its degree is at most that of the irreducible F and it is not a scalar multiple. Thus by plane Bezout there are at most D² intersection points over the algebraic closure, including all torus points of interest. Taking the union over at most 2^((D+1)(D+2)/2) subsets costs only a bounded number of points.

At all other points divide by one fixed term of F. The tuple of ratios of its monomial values solves a nondegenerate equation as in (U). As a character map of the two source coordinates into a multiplicative torus, the normalized monomials have rank two on the lattice. They give an injective homomorphism on positive rationals: take two independent rows of the integer exponent matrix and eliminate, obtaining that each input coordinate in the kernel has absolute determinant power equal to one. Rational signs and coefficient factors are fixed translates. The normalized tuple carries precisely the same product equalities between positive source words, hence the same even Fourier moments with any complex weights. Apply (U); add the boundedly many earlier exceptions by Cauchy–Schwarz. This proves (1).

In particular every nonconstant rational map y=P(x)/Q(x), gcd(P,Q)=1, of bounded degree with y not a monomial c x^a satisfies (1) on its positive rational graph. Its polynomial yQ(x)-P(x) is absolutely irreducible, linear and primitive in y; affine rank one of its exponents would force both P,Q monomials (their y-levels differ), hence their quotient a monomial. Uniformity here includes maps chosen after seeing all the data. A torus-coset exclusion is necessary in general (take arbitrarily long geometric progressions).

## 2. Actual word charts: coefficients may be chosen adaptively

Write S for the distinct genuine Slopes labels (x,y,r), with the original (+,+,times) law. Define e=e_m(S) as the minimum iid m-word collision over probability measures, and use the exact tensor product formula [e_m(S^L)=e^L](dot-ac-one-row-equivalence.md#product-formula-for-optimized-energy). If a set T of multiplicative output tuples has true representatives in S^L under one fixed multiplicative character map of the L slope coordinates, up to a common translate, then
\[
 e^L\le e_m(\hbox{uniform representatives})\le
             \Lambda_{2m}(T)^{2m}|T|^{-m}.                              \tag{2}
\]
Here choose one actual representative per distinct output. Equal m-word labels in the product group S^L imply equality of the translated output products. We do not assume independence among the L representative slots; an arbitrary law on S^L is a legal competitor for its optimized energy. Each physical slot can be reused in many monomials and with arbitrary fixed integer exponents: L counts the union of slots, not the sum of degrees of these output monomials.

Thus under failure e>=N^(-2rho m), conditional on (U), for every fixed L,D and eta>0 a calibrated non-toric curve of §1 contains at most O_(D,L,m,eta)(N^((2rho+eta)L)) such distinct outputs; the same bound holds for *projectively normalized nondegenerate solutions of any one fixed unit equation of bounded arity*. For the latter apply (U) directly; (2) requires a representative for each projective output but NOT that the raw representative-to-output map be injective. This bounds the supremum over all maps, not a simultaneous union over their coefficients. A union of K differing charts adds a factor K, unless one individual chart is already large. Height is not a cost; specifying a different pattern at each point is.

## 3. Shared physical increment criterion

Suppose M distinct slopes have each two actual records in their own row with the same nonzero difference d in their first coordinates. Then for fixed m, assuming (U), and for any delta>0, M>=N^(8rho+delta) implies e_m(S)<N^(-2rho m) for all sufficiently large N. There is NO hypothesis on the concentration, rank or algebraic distribution of the slopes. The same holds for a shared nonzero second-coordinate difference.

Proof. Select one ordered same-row pair per represented slope, with first difference d. Choose a pair uniformly from these M pairs, a genuine law on S². The equality of complete m-word labels in both slots implies equality of the signed sums of second-coordinate differences; these differences equal d r. Thus under failure the number of ordered additive collisions among the M distinct represented slopes is at least
\[
                           M^{2m} e^2\ge M^{2m} N^{-4\rho m}.                 \tag{3}
\]
For an upper bound partition the 2m signed terms of each collision into minimal nonempty zero subsums; summing over all possible partitions costs O_m(1). There are at most m blocks because a single slope is nonzero. On each block J of size j, normalize by its distinguished indexed slope. The j-1 remaining ratios, with fixed signs as coefficients, satisfy a nondegenerate homogeneous equation after adjoining 1. All projective outputs are multiplicative word maps of j actual slope slots. By (2) and (U) the number of possible projective outputs is O_(m,eta)(N^((2rho+eta)j)); at j=2 the ratio is fixed. Each projective output in one block has at most M unnormalized slope lists (choose its distinguished value). Multiplying these deterministic upper bounds, and summing partitions, gives
\[
                  O_{m,\eta}(M^m N^{(4\rho+2\eta)m}).                          \tag{4}
\]
Choose 2eta<delta and compare (3),(4). In the second-coordinate case the first coordinate increment is d/r; do the identical proof with distinct inverse slopes. If all records supplying the common increment were first found by searching private menus depending on a row, this costs nothing: the physical selection is fixed before sampling. The proof does not infer a shared increment from the raw counts of records.

Variants: (i) If an input alphabet of M_0 distinct rows is covered by K candidate nonzero increments and each chosen row supplies at least one, one increment has at least M_0/K rows. In particular failure enforces at most K N^(8rho+o(1)) such rows for fixed moment as N grows (or use any fixed exponent slack). (ii) More generally choose in each of M rows an actual length-a tuple with a common nonzero signed linear combination of its x-coordinates, with rational coefficients fixed across all rows and summing to zero. The same combination of the y-coordinates is d r. Replace e² by e^a in (3); under failure this forces M <= O_(a,m,eta)(N^((2a+4)rho+2eta)). The same holds on exchanging x and y. One must charge every physical slot even if an encoding was found adaptively.

**Remaining obstruction.** The original hypotheses say that every row has N² distinct inputs. They do not say that any d occurs on even two rows. For example take row inputs to be separated translates of c_r{1,...,N²} with distinct primes c_r>N²; their nonzero within-row difference sets are pairwise disjoint, and the translates/intercepts can be chosen to keep all endpoints distinct. This is not a counterexample to AC; it is a counterexample to deriving a shared major difference merely from the mandatory per-row count. No argument here proves that an all-law AC failure forces such a shared cheap increment, or a bounded-word non-toric chart with many outputs, in arbitrary Slopes configurations. Full Slopes and the complete independent AC remain unresolved here.