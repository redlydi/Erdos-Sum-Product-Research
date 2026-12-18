# DOT-3: global prime-nonformal determinant extraction

**PROVEN (growing format). OPEN (bounded format and full Slopes).** Determinant worker; independently checked by the auditor and root. Uses the existing all-law valuation-flat cap, not Estimates I/II or an external solution. All slopes and points in the proof are actual physical records. Fix the original moment m, then let N grow, with rho = 1/300000.

## A single actual book for all rows

Choose any nonzero secant on each of the N given lines. From their 2N endpoints take a maximal planar B_m subset B of size s (equality between m-sums of points of B forces equal multisets, with repetitions allowed). Its uniform law has mixed collision energy at most m! s^(-m), since equality in the plane suffices for the bound. The original all-law failure implies
$$s\le (m!)^{1/m}N^{2\rho}.$$
If an endpoint a lies outside B, adjoining it creates a planar m-sum equality. The multiplicities of a must differ: otherwise cancelling them and appending a common fixed book element would violate the B_m property of B. Hence q a is an integer linear combination of book endpoints with 1 <= q <= m and coefficient l1 norm <= 2m. Selected endpoints have trivial representations. Subtract the endpoint formulas of each secant and clear denominators. Writing the two actual book coordinate vectors as X,Y, there is an integer word w_i with l1 norm <= 4m² and
$$ w_i X\ne0,\qquad w_i Y=r_i w_i X. $$
This uses the short-book argument already available in Dot-2. Let e be the rank of the word vectors, so e <= s.

## Common pivots and a torus test

Use the row matrix A(z) with row i equal to (-z_i w_i, w_i), and set h=rank A(r) <=2e. Fix an h by h nonzero pivot at the actual point with rows I and columns J. For every other row i and column l outside J, take the determinant on I plus i and J plus l. Collect equal monomials; drop identically zero polynomials. These pivot-extension polynomials all vanish numerically.

Write v_i for the actual prime-valuation vector of r_i, over the finite prime support. For any rational linear subspace D of the valuation space, let Gamma be the free abelian group of integer valuation vectors modulo its saturated intersection with D. Set z_i=r_i t^[v_i] in the Laurent field Q(Gamma), with brackets denoting the quotient. Suppose all the pivot extensions vanish there. The pivot stays nonzero since at t=1 it is the original pivot. Row elimination against the pivot columns then gives rank exactly h. Lift the actual joint pair (X,Y) into the kernel by fixing its nonpivot entries to their actual values and solving the pivot equations. All denominators in this rational lift are nonzero at 1. Consequently each w_i X' and w_i Y' is nonzero and z_i=(w_i Y')/(w_i X').

Use the least-exponent valuation of Laurent polynomials in a lexicographic order on Gamma, and extend to the field by subtraction; use the trivial valuation if Gamma is zero. Each of the two collections of w_i X' and w_i Y' lives in a Q-linear space of dimension at most e. Distinct valuation values imply linear independence over Q by looking at the unique lowest term of any nontrivial linear combination. Therefore each collection takes at most e different values. The character [v_i] is the difference of those two values, so it takes at most e² values. All actual v_i are in at most e² parallel affine translates of D.

## Consequence on an original all-law failure

Use the physical affine valuation-flat cap quoted and proved at the beginning of [XXVIII actual displacement rank](dot-round-28-slopes-actual-displacement-rank.md). Choose tau=1/4 and sufficiently small a=a(m)>0 with
$$ a\log(2m-1)/2<\tau/4-\rho. $$
Each affine valuation flat of dimension at most floor(a log N) meets R in at most N^tau slopes for all sufficiently large N. If the preceding torus test passed for such a D, it would give N <= e² N^tau <= (m!)^(2/m) N^(4rho+tau), impossible. Thus some pivot-extension polynomial is genuinely nonzero on this torus, even though its actual specialization vanishes. It is also nonzero on the full prime torus (substitution of the fixed nonzero r_i accounts just for scaling the prime variables). In every numerical minimal zero-block partition of its terms, at least one exponent difference has valuation outside D: otherwise each block would vanish identically on this quotient torus.

For any d <= floor(a log N), start with D=0 and greedily choose a surviving polynomial, choose any actual minimal zero-block partition of it, and enlarge D by the valuations of all the within-block monomial differences. The rank increases at least one, and that polynomial vanishes thereafter on the smaller torus. Thus within at most d steps one has rank at least d from individually prime-nonformal, distinct, genuine pivot extensions. The same h anchor rows are used throughout; at most d additional rows are introduced. The next polynomial can depend on previous partitions: this is not a universal list chosen before the partitions. Equivalently, the joint valuation span from any partitions of all pivot extensions has rank >floor(a log N).

## Bounded-format local certificate

For a fixed-size stack of many secured words per slope, use the same physical pair and let D_phys have entry r_i w_{ia}X on column i in the row indexed by secured word (i,a), and zero elsewhere. Let L be the span of within-block exponent differences for all rank-(h+1) minors of the physical matrix, and V the matrix with rows v_i. On the block torus use first-order changes z_i=r_i(1+u_i eps), eps²=0, for u in L-perpendicular; the minors and pivot again allow lifting a common kernel vector. Differentiating gives A(r)(X',Y')=D_phys u. So the row space of D_phys modulo col A(r) lies in L (viewed as slope-linear functionals). In particular
$$ \dim(LV)\ \ge\ \operatorname{rank}[A(r)\mid D_{\mathrm{phys}}V]-\operatorname{rank}A(r). $$
The hidden physical coefficients verify the rank; they are not coefficients of the polynomials submitted to the toric pattern count. For fixed format the existing toric bound can be used, with its own auxiliary assumptions and address costs.

**OPEN.** In the global result the pivot can have h of order N^(2rho), so determinant arity and term counts grow. Although the conclusion already gives rank exceeding any prescribed multiple of the fixed moment for N sufficiently large, it does not yield bounded-format control or the asserted contradiction. Neither an uncharged choice of pivots nor applying XXVII's fixed-format unit restriction to the growing minors is justified.
