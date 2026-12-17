# Round XVIII: hereditary affine separation of heavy switches

**PROVEN.** Suppose A is a set of n positive rationals with both |A+A| and |AA| at most n^(2-d), for a fixed 0<d<1/2. There is c=c(d)>0 and **one physical seed set** B contained in A, |B|<=n^(1-d-c), such that all but O(n^(1-c)) members x of A admit at least one of the reconstructions

    x = u+v-w     OR     x = uv/w,

using three distinct seeds u,v,w in B, all different from x. The operation may depend on the root. In fact there is a partition of the successfully treated roots into disjoint additive cores plus at most one final multiplicative core; the witnesses in each such piece come from seeds in its own underlying core. One may interchange the roles of the operations, by an analogous affine composition (see below). The unstrengthened exponent 1-d was attained for **both** operations at once in XVII; this theorem strictly improves the seed exponent at the price of asking for **one** operation at each root. It does not claim both codes at this price.

The external ingredient is B. Murphy, [*Upper and lower bounds for rich lines in grids*, Theorem 4](https://arxiv.org/pdf/1709.10438): over the complex numbers, if L is a family of lines meeting Y×Y in at least alpha |Y| points, then whenever (alpha/2)^(2^j)>=1/|Y|, a parallel or concurrent subfamily has size at least c0(alpha/2)^(C 2^j) |Y|^(-C/j) |L| (absolute constants). This grid-line inverse predates the present work; it is not the full sum–product theorem or Affine Collision. The new use is to select hereditary cores from actual opposite-overlap directions and combine their alternating exclusion with sparse dictionary sampling.

### 1. Hereditary separation with adjustable thresholds

For S contained in A put h_S(q)=#{a in S:qa in S}, k_S(t)=#{a in S:a+t in S}. Let R be any remainder subset of A. Suppose every q in a positive rational set Q has h_R(q)>=H1, and set

    E = {a in R : #{q in Q: qa in R} >= |Q| H1/(2n)}.

For nonempty Q, counting incidences gives |E|>=H1/2. For every set D of actual shifts t with k_E(t)>=H2, count true triples a,a+t in E, qa in R. For each t the sum of their counts over q is at least |Q| H1 H2/(2n). Therefore at least |Q| H1 H2/(4n²) choices of q have at least H1 H2/(4n) such triples. Each gives the distinct line y=q(x-t), rich in the physical grid A×A: the points are (a+t,qa) for those actual a. Set alpha=H1 H2/(4n²). There are >=alpha |Q||D| such lines. A parallel subfamily has at most |D| elements and a concurrent subfamily at most |Q|, since at a given point and given nonzero slope the intercept is determined. Applying the cited theorem yields

    min(|Q|,|D|) <= c0^(-1) alpha^(-1) (2/alpha)^(C 2^j) n^(C/j).

No assumption is made that most q-domains overlap most shift-domains in A: it is the definition of E and the use of TRUE overlaps within E that guarantee enough triples. Without passing to E, two large heavy direction families can be supported on different parts of A. For the reversed construction use a popular shift family on R to define E, then a popular ratio q on E and the same grid points (a+t,qa). All parameters and the line count interchange.

Fix an integer j large enough that C/j<d/9. Pick e=e(d)>0 so small that
- 11e(1+C 2^j)<d/9 and 11e 2^j<1/2,
- e<d/100 and e<(1-2d)/100.

Set H1=n^(1-e), H2=n^(1-10e). For n large the theorem's alpha condition holds, and its right hand side is <n^(d/3). Therefore, **whenever** R has at least n^(d/3) H1-heavy ratios, E has strictly fewer than n^(d/3) H2-heavy differences. This is a joint exclusion, not just two unrelated high-overlap alternatives.

### 2. A small-heavy-menu sampling lemma

For a finite S contained in A of size s, fix one operation, let r(o) be its ordered representation counts on S². The following finite bounds use H>=T>=2. Suppose its entire menu of opposite labels of overlap >=H on S has cardinality K. In the experiment with x,w uniform in S and (u,v) a uniform ordered switch on x op w, the probability of r(x op w)<T is <=T |S op S|/s². At any remaining x,w each high label at u relative to x (u/x or u-x) fixes u and thus its opposite partner. The same applies at v. Therefore the conditional probability of an alternative with a high endpoint is <=2K/T. After removing w=x and trivial or diagonal alternatives, total bad probability is <=

    b = T |S op S|/s² + 2K/T + 1/s + 3/T.

Consequently all but <=2bs roots have conditional nonpopular-switch probability >=1/2. By the actual triple sampling lemma of [Round XVII](integer-round-17-sparse-switch-dictionaries.md), all these roots simultaneously have genuine distinct-seed representations from one subset of size

    O((log(2n))² max(s^(2/3) T^(-1/3), H/T)),

or all of S if smaller. For clarity, good rooted triples in three role copies can be thinned to >=sT/2 with maximum degree <=H and pair codegree one. Independent role sampling with p=min(1,(log(2n))² max((sT)^(-1/3),H/(sT))) fails at a qualifying root with probability <=exp(-c min(sT p³,sT p/H)) for p<1. Union-bound over roots and use Markov on total retained size. For p=1 existence is immediate. Using independent palettes separately in different cores does not change any representation.

### 3. Peel the cores without spending the saving

Start with R=A. If |R|<n^(1-e/10), set these roots aside and stop. If R has fewer than n^(d/3) H1-heavy ratios, apply the sampling lemma multiplicatively to R with T_R=floor(n^(d-e/2)), H=H1, and stop. Since s=|R|>=n^(1-e/10) and |RR|<=n^(2-d), its bad mass b is O(n^(-e/4)). Its dictionary costs, apart from polylogarithms,

    max(n^((2-d)/3+e/6), n^(1-d-e/2)).

Otherwise choose all (or any >=n^(d/3)) H1-heavy ratios as Q, form E as above and remove the entire E from R. On E of size s>=n^(1-e)/2 use the sampling lemma ADDITIVELY, with H=H2, T_E=floor(n^(d-9e/4)), K<n^(d/3). Here |E+E|<=n^(2-d) and

    T_E |E+E|/s² <= 4 n^(-e/4).

The other errors are O(n^(-e/4)) too. Repeat with the smaller remainder. No more than 2n^e additive cores are removed. Pool all their seeds: the total cost, apart from constants/polylogarithms, is bounded by

    max(n^((2-d)/3+7e/4), n^(1-d-27e/4)).

This accounts for EVERY core, not only the best one. Bad-root errors inside the cores cost O(n^(-e/4)) times the sum of their disjoint sizes, not times n per core. The possible terminal discarded remainder costs <n^(1-e/10). The gaps (1-d)-(2-d)/3=(1-2d)/3 and e/2 absorb constants and polylogarithms. E.g. c=e/20 works for all sufficiently large n. Distinct seeds, no x among the seeds of its representation, and use of actual operation identities all hold by the sampling lemma. The whole proof with operations interchanged starts with rich shifts, obtains a core with few rich ratios, and ends with at most one additive remainder.

The amount of mixed structure obtained is a power saving for every fixed d<1/2, not a new unconditional sum–product exponent. The resulting alphabet still has polynomial cardinality, the operation can vary across roots, and the compressed roots need not generate genuinely low-rank trace charts. No iteration on B can presume it inherits positive relative support deficits: at its scale the original absolute support bound may be vacuous.

### 4. Why almost-invariance is a different regime

Here are two independent elementary tests at H=(1-epsilon)n. If q_1,...,q_r are multiplicatively independent positive rationals with h_A(q_i)>0, put epsilon_i=1-h_A(q_i)/n. Then

    sum_i log(1/epsilon_i) <= log n.

Indeed decompose the group generated by A and the q_i into cosets of the freely generated subgroup of these q_i and fix representatives (only finitely many relevant cosets). For uniform a in A use its coset and its r integral exponent coordinates. Deleting coordinate i leaves at most n-h_A(q_i) different projections: on each nonempty i-line of occupancy k the number of plus-one adjacent edges is at most k-1. Thus the conditional i-coordinate entropy given the other coordinates and the coset is at least log(1/epsilon_i) by entropy chain rule. Their sum is bounded by the joint entropy log n by conditioning-reduces-entropy. For h_A(q_i)>=(1-epsilon)n this gives r<=log n/log(1/epsilon); a full product box of side L in independent primes attains equality at epsilon=1/L.

For a nonidentity q=a/b>0 in reduced terms and nonzero shift t, put epsilon_x=1-h_A(q)/n and epsilon_+=1-k_A(t)/n. Let 2<=M<=max(a,b) be integral, k>=1, and choose at each of k stages a map u -> qu+j t, 0<=j<M. All M^k words have distinct offsets and the same slope q^k: if two digit polynomials coincide at a/b, remove powers of X from their difference. The resulting nonzero polynomial has nonzero constant and leading coefficients of absolute value <=M-1. The rational root theorem requires the former divisible by a, the latter by b, impossible since max(a,b)>=M. For each word, the endpoint fails to lie in A for at most k(epsilon_x+(M-1)epsilon_+)n starting points in A, by telescoping boundary losses for the dilation and successive unit shifts (invertible affine maps). Consequently

    n >= M^k (1-k(epsilon_x+(M-1)epsilon_+))

whenever the right side is positive, by averaging over starting vertices and distinct endpoints. In particular with M=2 and k=ceil(log_2(2n)), epsilon_x+epsilon_+>=1/(2k). This explicit affine obstruction requires overlaps genuinely close to one; no switch theorem deduces this closeness from a fixed pair of support deficits. Sections 1–3 deliberately work instead at the much weaker polynomial-density thresholds H1,H2.
