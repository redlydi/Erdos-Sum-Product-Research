# Projective intersections of true product bins in bounded-rank sum charts

**PROVEN (conditional chart hypothesis, unconditional in all heights).** Put
\[
 V(P,H)=\{x\in\mathbb Q_{>0}: x+P/x\in H\},\qquad P>0.
\]
We may restrict further to the operands of an arbitrary integer set throughout. Here H is ANY rational affine generalized arithmetic progression with at most d directions and integer indices between 0 and D; no properness or bounds on its coefficients are required. H and H' may be different and selected separately for P and Q. Put L_d(D)=exp(O_d(log(2D)/log log(3D))), for D>=2.

For any rational projectivity M(X)=(aX+b)/(cX+d') of nonzero determinant, count x in V(P,H) with M(x) finite and in V(Q,H'). The count is at most L_d(D) except possibly for the following **two resonances**:
\[
 M(X)=kX,\ Q=k^2P;\qquad M(X)=k/X,\ Q=k^2/P.
\]
In each exception the two bin sums are proportional, so large overlaps cannot in general be penalized. This includes arbitrary nonzero translations and all product pairs P,Q, with no bound on coincidences of the two prime supports assumed.

## Two elementary reductions

Write f=X+P/X, g=M+Q/M. For M=kX, a pair with sums (s,t) satisfies the two linear equations x+P/x=s, kx+(Q/(kP))P/x=t. Off resonance their determinant is nonzero. Thus x and P/x each belong to an affine sum of two dilates of H,H', in a progression of bounded rank and side lengths <=D. Both progressions can be placed in one progression by including their shifts as two binary directions and pooling the direction lists. [Chang, Prop. 3 and Remark 1](https://math.ucr.edu/~mcc/paper/110%20Factor.pdf) bounds the number of ordered factorizations of the one nonzero product P in this progression by L_d(D), uniformly in the generators. For k/X first replace x by P/x (keeping f) to obtain the scaling case with multiplier k/P.

For nonmonomial M, if g(P/X)=g(X) identically then g=T(f) for a rational T over the rationals: the fixed field of X->P/X is Q(f), and the degrees force deg T=1. The two poles of g are the zero and pole of M, both simple. An affine T would give them as {0,infinity}, forcing M monomial. Therefore T is nonaffine, and t=T(s) is equivalent to (s-u)(t-v)=w with fixed rational u,v and w!=0. The same Chang result on the two shifted charts bounds (s,t); each admits at most two x.

For comparison there is also a short same-P translation proof: if y=x+h, h!=0, and s=x+P/x, t=y+P/y, put R=xy. Then R^{-1}=(s-t+h)/(Ph) and R=st-2P-P(P+h²)/R. Thus R and its reciprocal are polynomials of degree at most two in the chart values, so both lie in bounded-rank progressions of side lengths O_d(D²), by expanding products of integer indices. Chang applies to 1 without a specialization or any denominator conditions.

## A bounded-parameter specialization with many inequations

We use the following standard consequence of arithmetic Bézout, spelling out how the number of open conditions affects the height but not the field degree. Fix the number of parameters m and a degree bound k. Suppose integer polynomial equations of degree <=k, with coefficients of magnitude <=T^k (T>=2), have a common point avoiding each of at most T^k hypersurfaces of degree <=k, all defined over Q. Then there is a simultaneous such point in a number field of degree O_{m,k}(1), with all coordinate logarithmic Weil heights O_{m,k}(log(2T)). Constants may absorb fixed changes in k.

Indeed replace the equality list by a maximal Q-linearly independent sublist, of size <=binom(m+k,k). Successively intersecting with these hypersurfaces, retaining contained components unchanged, gives every geometric irreducible component bounded degree and logarithmic Chow height O(log(2T)). This follows from the hypersurface [arithmetic Bézout/height inequality of Krick–Pardo–Sombra](https://mate.dm.uba.ar/~krick/KrPaSo01.pdf) (Corollary 2.11 in section 2.2, a global affine intersection bound) and classical degree Bézout: each step has bounded degree, previous degree bounded and new height O(log T). One may work with the affine closures in projective space retaining affine components, or discard components at infinity. The total number of components (including conjugates) is bounded; their fields of definition have bounded degree by the Galois orbit count for an individual component. Individual component heights are bounded by the height of the effective cycle up to constants in bounded dimension and degree (factorization of its Chow form).

Choose a geometric component C containing the original point; none of the forbidden hypersurfaces contains C. If C has dimension l>0, slice its projective closure by l rational hyperplanes. Include the locus at infinity among the forbidden sections. Each forbidden intersection with C has dimension at most l-1 and bounded degree. For each of its components the condition that all l hyperplanes meet it is avoided by a nonzero polynomial of bounded degree in the hyperplane coefficients: use its Chow form on the first dim+1 hyperplanes. Their product, over all the forbidden sections, has total degree O(T^k). Boundedly many further generic conditions ensure proper slicing (alternatively, avoiding infinity already precludes a positive-dimensional projective intersection). A grid of integer coefficients of size greater than this polynomial degree therefore supplies admissible hyperplanes of height O(log(2T)). The projective intersection is nonempty by dimension, finite, avoids infinity and all the forbidden points. The same arithmetic and geometric Bézout bounds give its points logarithmic height O(log(2T)) and degree O(1) over the bounded field of definition of C. If l=0 simply take the point of C. Crucially we did not treat the product of all inequations as an additional high-degree defining equation.

## The noninvariant case

Assume g(X) != g(P/X) as rational functions. In X reduce
\[
 (aX+b)^2-t(aX+b)(cX+d')+Q(cX+d')^2
       \pmod {X^2-sX+P}
\]
to L(s,t)X+N(s,t). On a true pair both equations vanish at x. If L=0, N=0; the second polynomial then also vanishes at P/x, where neither a zero nor a pole of M can occur (nonzero determinant and Q). Therefore g(x)=g(P/x). This nonidentical equality has at most four distinct solutions since both rational functions have degree two. Discard these. Otherwise x=-N/L.

Choose an index representation in the two charts for each remaining (s,t); the displayed inverse determines x uniquely so we have at most (D+1)^(2d) choices. Regard all chart coefficients, P,Q and a,b,c,d' as variables of bounded total number. At all chosen index lists impose
\[
 N^2+sNL+P L^2=0.
\]
It substitutes x=-N/L into the defining quadratic. All equations have bounded degree and integer coefficients of magnitude (2D)^{O_d(1)} after expansion of the indices. Impose as inequations: each L nonzero; the pairwise distinctness of the recovered x by cross multiplication; P,Q,det(M) nonzero; and each of the originally nonzero matrix entries nonzero. Retain the originally zero entries as equalities. There are (2D)^{O_d(1)} such tests of bounded degree. They hold at the original parameters. The preceding lemma, applied with fixed constants, gives one bounded-degree number field K and parameters all of absolute multiplicative height (2D)^{O_d(1)} retaining EVERY chosen solution as a distinct x in K. The second quadratic still vanishes at x by the remainder identity, and (c x+d') and (a x+b) are both nonzero by determinant and Q. Positivity is no longer needed.

Let S include the archimedean places and those finite primes where some chart coefficient is nonintegral or any of P,Q,det(M) and the nonzero matrix entries fails to be a unit. The product of norms of the numerator and denominator ideals involved is (2D)^{O_d(1)} by the absolute height bound, fixed number of coefficients and bounded field degree. At most [K:Q] primes of K can lie above each rational prime; the elementary lower bound for products of distinct primes then gives |S|=O_d(1+log(2D)/log log(3D)). The chart outputs are S-integral. The monic quadratics for x and M(x), respectively, with unit constant terms P and Q, make both S-units. Since c x+d' and a x+b are integral off S, and a(c x+d')-c(a x+b)=det(M) is an S-unit, their quotient being a unit makes each a unit. Nonmonomiality guarantees that at least one of the two forms is A x+B with A,B both nonzero (and S-units). Thus -Ax/B and (Ax+B)/B form an injectively indexed family of solutions to u+v=1 among S-units. The S-unit theorem bounds the group rank by O_d(|S|) (Dirichlet's S-unit rank formula), and [Beukers–Schlickewei, Thm. 1.1](https://doi.org/10.4064/aa-78-2-189-199) bounds the count by exp(O_d(|S|)), applying it to the product of two copies of that group. The discarded bounded exception is absorbed.

**Scope.** In particular one may compare independently chosen actual product bins even with unrelated translations and scales of their different sum charts. A menu of J and J' such progressions costs at most JJ' in the overlap bound. Neither a bounded-rank chart cover nor the stated resonant alternatives alone are forced by simultaneous small sum and product supports. No general near-quadratic conclusion follows here.


## Fixed-degree rational maps, not just projectivities

The same L_{d,k}(D) bound, with constant also depending on k, holds for every nonconstant rational map M=A/B of degree <=k, except for M(X)=cX^j and Q=c²P^j, 0<|j|<=k. We take A,B coprime. For such a monomial the two bin sums are linked by a polynomial: with j>0 the identity is t=c D_j(s;P), where D_j(x+P/x;P)=x^j+(P/x)^j by the elementary recurrence D_0=2, D_1=s, D_i=sD_{i-1}-PD_{i-2}. For j<0 use the bin involution X->P/X first. These are structural exceptions, not a claim that polynomially rich exceptional charts exist for every j.

Here are all changes to the proof. A nonresonant monomial with j>0 gives two independent linear equations in x^j,(P/x)^j, from D_j(s;P) and t. Both recovered quantities then lie in bounded-rank polynomial progressions (monomials of bounded degree in the chart indices have size D^{O_{d,k}(1)}). Chang counts their factorizations of P^j. For negative j first replace x by P/x.

If g=M+Q/M is invariant under the bin involution, write g=G(f) with deg G<=k. If G is polynomial, the poles of g are among 0,infinity. Since every zero or pole of M is a pole of g (Q nonzero), M is a monomial, already treated. If G=B_0/C_0 has nonconstant denominator, choose polynomial Bezout coefficients U_0 B_0+V_0 C_0=1. The occupied equations give
\[
  C_0(s)\big(U_0(s)t+V_0(s)\big)=1 .
\]
Each factor again lies in a bounded-rank polynomial progression; Chang bounds their possibilities, and nonconstant C_0 has at most k preimages per value, then f has at most two.

For nonmonomial, noninvariant M, use the same remainder L(s,t)X+N(s,t) for A²-tAB+QB² modulo X²-sX+P. The at most 4k exceptional inputs have g(x)=g(P/x). In the parameter specialization keep all originally nonzero coefficient slots nonzero, the zero slots zero, and retain coprimality and the two polynomial degrees using nonvanishing resultant and leading coefficients. One of A,B has a nonzero finite root alpha, since otherwise M would be a monomial. Include alpha as one additional parameter with the equation A(alpha)=0 or B(alpha)=0 as appropriate and alpha nonzero. The starting common point may be algebraic in this new variable, which the specialization lemma allows. All equation and test degrees remain bounded in terms of k,d. Distinct recovered x survive in the one small number field. Enlarge S to include the nonunit primes of the resultant, the nonzero leading coefficients and alpha, and the denominator primes of all coefficients. Its size obeys the same bound; the resultant is a fixed-degree polynomial in the small coefficients and nonzero. As in the projective case, x and M(x) are S-units. Since A(x),B(x) are S-integral and generate the unit ideal off S by their unit resultant, both are S-units there. For the polynomial vanishing at alpha, divide by the monic X-alpha over the ring of S-integers. Its unit value at x implies x-alpha is an S-unit. This again produces the S-unit equation x/alpha+(alpha-x)/alpha=1. All estimates are uniform in the heights of the original rational map and the two progressions.
