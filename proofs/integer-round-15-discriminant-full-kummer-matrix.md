# The full odd-prime Kummer matrix for four discriminant witnesses

**PROVEN.** This strengthens the rank certificate in [Astra's genus-five discriminant-shape menu theorem](https://github.com/redlydi/Erdos-Sum-Product-Research/blob/7ceb338/proofs/astra-round-15-discriminant-menus.md). It uses classical full rational two-descent and the same genus-five cover and rank-dependent uniform Mordell theorem as Astra, not an external complete ES proof. It makes no claim that unrestricted simultaneous deficits force the witness menus. The extra local input is a deterministic linear description, including all collision depths and all odd primes, not an assumption of generic rank.

## Integral models with full rational 2-torsion

For four distinct nonzero integral normalized shape coordinates z_i, the five quotient models are Y^2=product_(i in I)(1+z_i t), |I|=3 or 4. In a triple put a=product z_i, X=a t and V=aY. Then V^2=product(X-e_i) with e_i=-a/z_i. In the quadruple choose k, put u=1/(t+1/z_k), r_i=1-z_i/z_k for i!=k and w=u^2Y. Then w^2=z_k product_(i!=k)(r_i u+z_i). With a=z_k product_(i!=k) r_i, X=a u and V=a w, the roots are e_i=-a z_i/r_i. These are birational maps of smooth projective genus-one curves, and the cubic models represent their Jacobians (use the branch point at infinity for the origin). By scaling X,V by H^2,H^3, one may take distinct integral roots on each model. We use the prime divisors of the resulting root differences directly, so no minimal model or equality of discriminant supports is required.

## Exact local image at an odd prime

Let E: y^2=product_(i=1)^3(x-e_i) with distinct integral roots and p odd. The standard full-2 Kummer homomorphism sends an ordinary point to the three squareclasses of x-e_i, whose product is a square. At T_i=(e_i,0), use (e_i-e_j)(e_i-e_k) in the i slot and e_i-e_j,e_i-e_k in the other slots; infinity has trivial image. Denote the classes by d_i, and write alpha_i=v_p(d_i) mod 2, lambda_i for the binary Legendre character of their unit part. Thus sum alpha_i=sum lambda_i=0 mod 2. The ambient local vector space has dimension four. The local image has dimension exactly two: a finite-index formal-group subgroup of E(Q_p) is uniquely 2-divisible as p is odd, so the kernel and cokernel of [2] have the same finite order (equivalently apply this on the finite quotient), and E has four rational 2-torsion points.

Put h=min_(i<j) v_p(e_i-e_j).

**Odd h.** Relabel so that v_p(e1-e2)=h+m, and the other two valuations equal h, where m>=0. The valuation parity triples of the Kummer images of T1,T2 are respectively
```
 (m,1+m,1), (1+m,m,1) modulo 2.
```
These are independent. Hence the full local image is exactly the binary span of the two EXPLICIT torsion triples above, including their unit characters. Impose membership in this fixed two-dimensional subspace by ordinary linear algebra.

**Even h.** Subtract one root from x and all roots and divide by p^h, scaling y by p^(-3h/2). Since p^h is a rational square the three Kummer classes are unchanged. Now h=0. If the reduced roots are all distinct, impose alpha_i=0 for all i: when x is integral at most one difference has positive valuation and the square product forces its valuation even. For nonintegral x all differences have the class of x, which is square by the product. This leaves two free unit bits, so is exact by the dimension count.

Otherwise relabel to have e1=e2 mod p !=e3, set n=v_p(e1-e2)>0 on this scaled model, and gamma=Legendre_p(e1-e3). Always impose alpha3=0, so alpha1=alpha2=t. Impose a second independent row as follows:
```
 gamma=+1:                         lambda3=0;
 gamma=-1 and n even:              t=0;
 gamma=-1 and n odd:               lambda3=t.
```
For x integral outside the colliding residue disk, x-e1 and x-e2 are units of the same squareclass; hence x-e3 is square and t=0. For x in the disk, x-e3 is a unit with character gamma. If k=v_p(x-e1)<n, the first two differences have equal valuation k and identical unit residue, so their product is a square locally, forcing gamma=+1. If gamma=-1, one therefore has min(v_p(x-e1),v_p(x-e2))=n and the parity of the two valuations agrees, so t=n mod 2. Nonintegral x gives the trivial triple as before. This proves the rows. The torsion points/infinity also satisfy them by continuity of the Kummer map and density of ordinary points in each p-adic neighborhood (or direct evaluation). Each listed pair of rows has codimension two; exactness follows from the local image dimension. In particular there is no maximization over hypothetical local subspaces.

## Global nullity and transfer to the five-character catalogue

For each integral-root model let B consist of 2 and the odd primes dividing a nonzero root difference. Represent d1,d2 globally by two signed squarefree products on B and take d3=d1 d2 modulo squares. Actual Kummer classes have no support away from B by the good-prime argument. Substitute these global binary variables into the local images just proved for every odd p in B. Local unit characters are linear, since they are sums of binary Legendre symbols on the prime/sign generators after omitting the p factor. Membership in the odd-h torsion spans likewise gives homogeneous linear equations. Let D(E) be the nullity of this explicit matrix. We do NOT impose conditions at 2 or infinity, and all that is needed globally is inclusion, not equality. The usual Kummer kernel is 2E(Q); thus
```
                    rank E(Q) <= D(E)-2.
```
Here the subtraction uses |E(Q)/2E(Q)|=2^(rank+2), valid even when some actual 2-torsion points are divisible by 2. Spurious primes added by model scaling can be tested after the even-depth normalization.

Write K(q)=sum_(five factors E)(D(E)-2). The five-character isogeny for the smooth genus-five cover in the linked Astra proof gives Jacobian rank at most K(q). Therefore by the [uniform Mordell theorem](https://annals.math.princeton.edu/2021/194-1/p04) the number of admissible ratios d/W, W=(x-y)^2>0, for any four-nonzero-offset shape q is at most C^(1+K(q)). This is an upper bound uniform in heights and in the number of primes. Branch values may be counted separately and absorbed in the absolute constant. In particular for each true product P allow any adaptive list of shapes and nonzero steps d (the step may differ at each list entry). The number of ordered noncentral hits is bounded by
```
        2 sum_(P in AA) sum_((q,d) in list(P)) C^(1+K(q)),
```
since P and each ratio d/W determine W and hence the positive sum and unordered operands. The analogous bound holds indexing menus by actual sums instead. For individual witness entries the smaller of the Astra raw bad-prime bound and this explicit nullity bound may be used. No assertion about a universal small K(q), or a sufficient condition for global solubility, follows from the local calculation.
