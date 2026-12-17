# Round XV: direct integer re-pairing at short rank scales

**PROVEN (B4).** No AC, external completed sum–product conclusion or height bound is used. The result gives quantitative constraints on the same true sums, products and operands in \(A\). They do not yet contradict simultaneous polynomial deficits.

Discard diagonal pairs. For a product \(p\), let \(r_p\) count distinct unordered actual factorizations; write them as \(x\cdot p/x\) with \(x<p/x\). For distinct positive sums \(s<t\), let \(L_{s,t}\) be the actual operands \(x\) on the sum-\(s\) side of an exact re-pairing: \(x(s-x)\) has another actual factorization of sum \(t\), and both unordered pairs are non-diagonal. For fixed \(s,t,x\) the upper pair is unique. Thus
\[
  \sum_{s<t}|L_{s,t}|=2\sum_p\binom{r_p}{2}.
\]
In particular a product deficit \(|AA|\le n^{2-\delta}\) gives \(\gg n^{2+\delta}\) such memberships. The factor 2 counts both smaller-sum operands, which are distinct by the convention.

## Short rank ranges and an incidence lower bound

Suppose a dyadic class \(R\le r_p<2R\) supports \(M=\sum r_p\) of the physical pairs. Fix integer \(1\le k\le R/8\). Sort each product's pairs by their smaller operand. Their larger operands and their sums both decrease strictly; equivalently \(x+p/x\) decreases on \(x<\sqrt p\). Keep pairs of positions at distance in \([k,2k]\). For each of the two operand ranks in \(A\), the total rank difference summed over these position pairs in a bin is \(O(k^2n)\), by telescoping for each position gap. For the ranks of sums in \(A+A\), replace \(n\) by \(|A+A|\). There are \(\gg k r_p\) candidate pairs per bin. By Markov with a sufficiently large absolute constant, a fixed positive fraction simultaneously has both operand rank gaps at most \(Ckn/R\) and sum rank gap at most \(Ck|A+A|/R\).

Write the retained configuration as \(x(s-x)=z(t-z)\), with \(x,z\) the two smaller operands. The actual transition point \((s,t)\) lies on
\[
 \ell_{xz}:\ xs-zt=x^2-z^2 .
\]
There are \(O(n^2 k/R)\) possible lines since \(x,z\) have short rank gap in \(A\). The assignment of lines is injective on the distinct positive ordered pairs \(x,z\) with \(x\ne z\): the ratio \(r=z/x\ne1\) and the intercept \(x(1-r^2)\) determine them. Each incidence gives at most one retained re-pairing. Therefore a pool of \(T\) actual transition points carrying \(W\) re-pairings obeys, by [Szemerédi–Trotter](https://doi.org/10.1007/BF02579194),
\[
 W\ll (Tn^2k/R)^{2/3}+T+n^2k/R.
\]
There is a dyadic class with \(M\gg n^2/\log n\), \(R\gg n^\delta\), under the product deficit: discard values below a sufficiently small constant times \(n^\delta\), then pigeonhole the remaining quadratic mass. In that class \(W\gg kM\) for the full selected pool and \(n^2k/R=o(kM)\). Hence its support at each scale \(k\) is
\[
 T\gg \min\{kM,M^{3/2}\sqrt{k}R/n^2\}.
\]
The bound does not require that any rank-near pairs have small numerical gaps or height. The additive deficit makes the rank band smaller but does not yet give an upper bound contradicting this \(T\).

## Uniform genus-two bound on overlaps of three upward transitions

For \(\theta=(s,t)\), \(0<s<t\), let \(f_\theta(Z)=Z^2-2sZ+t^2\). If \(x\in L_{s,t}\) then \(f_\theta(2x)=t^2-4x(s-x)\) is a square. Each \(f_\theta\) is irreducible over \(\mathbb Q\) by its negative discriminant. Distinct transitions give distinct monic quadratics, so the polynomials of any triple are pairwise coprime. Their product \(F\) is a squarefree monic sextic and \(Y^2=F(Z)\) is genus two. Each common actual operand maps to a distinct rational point, by choosing the nonnegative square root.

Scale the operands to integers once and let \(S\) be the primes dividing \(2\operatorname{disc} F\). The Jacobian \(J\) has good reduction away from \(S\). Its four-dimensional \(\mathbb F_2\) module \(J[2]\) splits over the compositum of the three quadratic splitting fields of the factors, so the Galois action is by a finite 2-group. In characteristic two its composition factors are all trivial of dimension one. Kummer classes are unramified off \(S\) (finite étale \([2]\) on the local good models). The cohomology exact sequences for the filtration bound \(h^1(G_{\mathbb Q,S},J[2])\) by \(4 h^1(G_{\mathbb Q,S},\mathbb F_2)=4(1+|S|)\), the last equality by rational quadratic squareclasses. The Mordell–Weil rank is at most that number. Thus [Dimitrov–Gao–Habegger](https://annals.math.princeton.edu/2021/194-1/p04) bounds the common-operand count by \(C^{1+\omega(2\operatorname{disc} F)}\) for one absolute \(C\). One may directly substitute the rank of \(J\) into DGH instead; neither bound controls varying bad-reduction sets without further input. The discriminant is explicit in the individual discriminants and squared pairwise resultants.

For a pool \(\Theta\) and \(I=\sum_{\theta\in\Theta}|L_\theta|\), count triples of memberships at the same actual \(x\). Hölder (treating degree \(\le2\) separately) gives
\[
 I\ll n+n^{2/3}
 \left(\sum_{\theta_1<\theta_2<\theta_3}
      C^{1+\omega(2\operatorname{disc}(f_{\theta_1}f_{\theta_2}f_{\theta_3}))}\right)^{1/3}.
\]
This also holds for any selected subset of re-pairings. In particular uniformly sublogarithmic such prime counts, or uniformly sublogarithmic ranks, give a lower bound \(|\Theta|\gg (I-nO(1))n^{-2/3-o(1)}\) when the left side of the preceding estimate is large compared to \(n\).

## Why true near-neighbors are not enough on their own

There are genuine product-deficient examples with rich bins and no useful per-product stencil menus. Let \(A\) be a generically specialized Boolean monomial cube in \(d\) positive integer parameters: \(n=2^d,\ |AA|=3^d\), taking the parameters to avoid finitely many nonzero polynomial relations. For a fixed exponent-vector product \(p\), each unordered non-diagonal pair has \(W=(x-y)^2=x^2+y^2-2p\); the terms \(x^2,y^2\) are private to it throughout the bin. Hence all nonzero *ordered* differences of \(W\)'s in that bin are distinct symbolically and remain distinct at a generic specialization. (A diagonal, if present, is unique and harmless.) Any single shape/step menu entry with any nonzero witness coefficient that demands two such \(W\)'s in a product bin can cover at most one base there. For a uniform random ordered pair, the number of differing coordinates has distribution \(\operatorname{Bin}(d,1/2)\); its unordered bin has \(2^{d/2+o(d)}\) pairs with probability tending to one. Thus subpolynomial menus per bin cover only vanishing density despite true rank-near re-pairings. The same specialization has at least \(n(n+1)/2\) distinct sums because the formal sum words are distinct. This is a one-deficit fixture, not an obstruction to combining the two deficits.

**OPEN.** Neither true operand proximity in the order nor a polynomial re-pairing mass forces low arithmetic complexity among the transition triples. We do not have a contradiction for all fixed \(\delta>0\).

## Four proportional sums pin a true product-bin base without a step menu

**PROVEN, conditional input criterion.** At a fixed actual product \(p>0\), suppose four distinct true sums have proportions \(s q_i\), with positive primitive integers \(q_i\) (use a common rescaling of the tuple and of \(s\) to achieve this). Then \(q_i^2-U\) are rational squares, where \(U=4p/s^2\). The corresponding 16-sheeted cover, with the four distinct finite branch values \(q_i^2\) and infinity, has genus five. Exactly as in the [discriminant menu argument](astra-round-15-discriminant-menus.md), its Jacobian is isogenous to the five genus-one character quotients of size three and four; in this case they have rational point over \(U=0\) and full rational two-torsion. They are good away from primes of \(\Delta=2\prod_{i<j}|q_i^2-q_j^2|\). This gives at most \(C^{1+\omega(\Delta)}\) possible \(U\), hence possible positive base sums \(s q_1\) at fixed \(p\); no scale choice needs to be put into the menu. A subpolynomial menu of polynomial-height primitive ratio tuples covering positive density of actual factor pairs would therefore force near-quadratic products. With three proportional sums and \(p=d v^2\) for squarefree \(d\), one can instead use the genus-two curve \(Y^2=\prod_{i=1}^3(q_i^2-d u^2)\), where \(u=2v/s>0\). Its branch splitting field lies in \(\mathbb Q(\sqrt d)\), so the analogous good-prime Kummer bound holds outside the primes of \(2d\,(\prod_i q_i)\,\prod_{i<j}(q_i^2-q_j^2)\). This three-sum version requires also controlling the squareclass's bad primes. Neither shape menu is forced merely by rich bins or by small product squareclasses.
