# Polynomial footprint for genuine product-fibre trades

This is a finite-dimensional rank estimate and a conditional integer-trade result. Neither one proves the unrestricted sum–product conjecture. The coefficient-size hypothesis below is essential to the argument; a low rational rank is not a bound on the number of bits in a signature.

## Rank from sumset size in arbitrary dimension

Let V be a finite subset of Q^r of size m, and let H_V(l) be the dimension over Q of the space of functions on V obtained by restricting polynomials of total degree at most l. For l>=0,
$$
 H_V(l) \le \frac{|V+V|}{m}
 {\lfloor 2\log_2 m\rfloor+l\choose l}.
$$
In particular the extra factor is polylogarithmic for every fixed positive degree, regardless of r.

**Proof.** In graded lexicographic monomial order, mark a multi-index u when the evaluation column v^u, v in V, is not in the span of earlier columns. Call the set of marked indices D(V). Multiplying a nonpivot-column relation by the evaluation of a monomial shows the nonpivots are upward closed, so D(V) is downward closed. Exactly m pivots occur: choose a rational linear functional L taking distinct values on V, and use the Vandermonde matrix of 1,L,...,L^(m-1). The number of pivots of degree at most l is H_V(l).

For u in D(V) and t in D(W) there exist signed rational point weights on V and W annihilating the earlier columns but not u and t, respectively. Convolve these weights on V+W. In the binomial expansion of (v+w)^b, for b strictly earlier than u+t every term has its v-exponent earlier than u or its w-exponent earlier than t, by compatibility of the monomial order with addition. At b=u+t the only surviving term has exponent pair (u,t), and its binomial coefficient is nonzero in characteristic zero. Thus D(V)+D(W) is contained in D(V+W).

Any element of D(V) has at most log_2 m nonzero coordinates: its support already generates a binary subcube of that size. The sum of an arbitrary element of D(V) and a degree-at-most-l element of D(V) has at most 2 log_2 m occupied coordinates. Hence any such result allows at most the displayed binomial number of choices of its second summand. Counting the m H_V(l) pairs and using |D(V+V)|=|V+V| proves the bound.

The exponent of K=|V+V|/m cannot be reduced by a fixed power in general. For V={(e_i,t):1<=i<=k,1<=t<=h}, h>=l+1, the ratio K=(k+1)(2h-1)/(2h) is comparable with k; H_V(l)=k l+1 for l>=1. On each layer all coefficients of degrees <l can be set independently by indicator variables e_i, while the top-degree coefficient is common. This example does not prove that the polylogarithmic loss is necessary, nor does it exhibit a genuine product deficit.

## Small-carry integer lifts

Let |A|=n, |A+A|<=n^(2-a) and |AA|<=n^(2-d), with fixed a,d>0 and A consisting of positive integers. Suppose C contains all but o(n) points of A and has an integer lift z(c) in arbitrary finite dimension, such that c is a fixed affine linear function of z(c), all entries have absolute value <=2^b, and |z(C)+z(C)|<=n^(2-a+eta). The affine function may have arbitrarily large physical coefficients. A sufficient condition for the sum bound is that above each actual c+c' there be at most n^eta different lifted sums: equivalently, at most this many possible carry patterns for a common positional lift.

Fix l, and J=floor(n^gamma). If b<=n^xi and
$$
 1-a+\eta+\xi+\gamma< d,\qquad
 1-a+\eta+2\gamma<d,
$$
there is a single signed trade with weights in {0,+1,-1} nonzero on all but o(n^2) unordered pairs. Its actual sum and product balances are exact. On each actual product separately and in each sorted role, all literal powers v=0,...,l weighted by r^j, j=0,...,J-1, are balanced. Here r is rank in the original full product fibre; no reranking is permitted. The conclusions for negative powers via the other operand remain valid.

**Proof and bit accounting.** The previous lemma gives H=O_l(n^(1-a+eta) (log n)^l) independent integer monomial columns spanning the degree-l evaluation space on z(C). Select actual columns from the matrix, not a basis obtained by rational row operations. Entries have bit length O(1+l b). The literal function c^v belongs to the rational or real span of these columns by affine substitution; therefore balancing the selected untransformed columns suffices, without charging the potentially enormous coefficients of that substitution.

On C-pairs, the genuine sum-versus-product bipartite graph is simple, since sum and product determine the unordered pair. Pack edge-disjoint bounded-length even cycles leaving o(n^2) edges: a graph on O(n^(2-min(a,d))) vertices of girth >2k has O_k(|vertices|^(1+1/k)) edges, so choose k large. Alternating signs on each cycle balance the public sums and products. For a Boolean subset of cycles record, separately for every product, sorted role, independent column, and j, the signed sum of the corresponding coordinate times r^j. Each recorded integer needs O(1+l b+(1+j)log n) bits since r<=n and there are <=n^2 edges. The total is
$$
 O(|AA| H [J(1+l b)+J^2\log n])=o(n^2).
$$
There are Q comparable to n^2 cycles, so a signature class contains 2^(Q-o(Q)) vertices of the Boolean cube, and two are at distance Q-o(Q). For instance bounded differences for distance to that class show its mean is o(Q), and that a fixed positive fractional neighborhood has complement exp(-Omega(Q)), so it intersects the antipodal class. Subtract the cycle subsets: disjoint supports ensure unit weights. Missing cycles and pairs involving A outside C cost o(n^2). This is an existence statement, not an asserted efficient algorithm.

With b polylogarithmic and eta=0 the fixed-degree test costs an exponent 1-a for every fixed l, rather than l(1-a). The lift does not require bounded rank or bounded physical heights. No such small-carry lift on a nearly full subset is currently deduced here from arbitrary double deficits.

### Growing literal depth despite unbounded ambient rank

With fixed strict slack in the displayed conditions and log denoting natural logarithm, the same proof allows literal degree L=floor(c log n) for sufficiently small fixed c>0. The contribution of the binomial bound to the exponent of n tends to zero as c tends to zero, by the binomial entropy bound; the additional factor L in the bit length is logarithmic.

More strongly, suppose every pivot in D(z(C)) has at most h nonzero exponents, for fixed h. A sufficient condition is that each z(c) have support of size at most h, since otherwise-required monomials vanish identically. Here the number of ambient coordinates need not be bounded at all. The sum of two pivots occupies at most 2h coordinates, and its degree-at-most-L second summand uses at most h of them. The number of possibilities is at most the sum, for i=0,...,h, of binom(2h,i) binom(L,i), hence O_h((1+L)^h). This replaces the binomial factor in the footprint bound. With L=floor(n^beta), J=floor(n^gamma), the two sufficient conditions become

- 1-a+eta+h beta+beta+xi+gamma < d;
- 1-a+eta+h beta+2 gamma < d.

Thus a sparse integer lift with controlled carry multiplicity yields a single unit trade with polynomial growth in both the physical power and true rank depths. There is no derivation of the sparsity or carry hypotheses from the unrestricted double deficit.

## Unconditional model and where it fails

Choose a maximal additive dissociated set of A, of size t=O(n^(1-a) log n) (as in the preceding polynomial-unit-trade note), and represent each c in signed coordinates x(c) in {-1,0,1}^t. These signed coordinates need not themselves preserve equal sums. Form the rational relation subspace W generated by x(c)+x(c')-x(e)-x(e') over all genuine additive coincidences. Each generating row has absolute entries <=4, and the physical linear form on x vanishes on W.

Take independent generator rows of W of rank h, and an invertible h-column minor. An integer basis over Q of the orthogonal complement W-perp is obtained by setting one free variable equal to that minor's determinant and solving each pivot variable by determinants (in case h=0 use coordinate vectors). By Hadamard, its entries are bounded by (4 sqrt(max(1,t)))^t. The evaluations z(c) of these basis forms at x(c) therefore have O(t log(2t)) bits. The physical linear form factors through z, so z separates actual distinct elements and distinct sums; it also preserves all true equal sums by construction. Thus |z(A)+z(A)|=|A+A| exactly.

The resulting sufficient formal inequalities are 2(1-a)+gamma<d and 1-a+2gamma<d. They do not yield a genuine new ES regime: Solymosi's positive-real bound |A+A|^2 |AA| >> n^4/log n forces d<=2(1-a)+o(1). It would be erroneous to count only the rank and discard the determinant cost. The substantive nonvacuous improvement above is conditional on a more efficient lift.

Sources: [Solymosi, Bounding multiplicative energy by the sumset](https://arxiv.org/abs/0806.1040). For a different bounded-rank exclusion, [Chang, Prop. 3 and Remark 1](https://math.ucr.edu/~mcc/paper/110%20Factor.pdf) bound factorizations of a nonzero product from fixed-rank polynomial-side progressions independently of the generators. Hence a per-product cover by n^(d-epsilon) such rectangles cannot cover positive-density many actual pairs under |AA|<=n^(2-d). The two progressions can be put in one progression by adjoining the offset(s) and combining generators. If one covers A by K ordered noninterleaving charts, the two sorted operands traverse at most 2K-1 chart pairs on any fixed product (one chart index increases while the other decreases).
