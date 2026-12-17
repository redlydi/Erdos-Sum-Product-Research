# Complementary sum fibers: simultaneous rank, a three-quarter product alternative, and pinned rotation

**PROVEN (partial, independent of the excluded full proofs).** All operands are positive rationals. A chart of rank at most d is a coset of a multiplicative subgroup of rank at most d. Write v(t) for the vector of ordinary prime valuations in a rational vector space. A chart is equivalently contained in an affine flat of valuation dimension d (taking the saturated group if needed).

## 1. A two-column min-max theorem and its arithmetic alternative

Put D_s={a in A:s-a in A}, r_s=|D_s|. On D_s normalize u=a/s and w=1-u. Let R_s be the maximum size of a set of indices for which the u-values are multiplicatively independent and the w-values are separately multiplicatively independent. This does **not** ask their union to be independent.

There is a single subgroup Gamma_s of rank d_s at most floor(R_s/2) for which all but at most
```
                       E_s = 2 * 2^{8(2R_s+1)}
```
ordered indices have exactly one of u,1-u in Gamma_s. In particular either there are c log r_s separately independent choices, or almost all complementary pairs have a canonical one-sided low-rank cover (for small absolute c). 

Proof. Apply [Edmonds' matroid intersection theorem](https://www.sciencedirect.com/science/article/pii/S0167506008708173) to the two vector matroids on these indices. There is a set I and subspaces F=span{v(u_i):i in I}, G=span{v(1-u_i):i outside I}, with dim F+dim G=R_s. Suppressing v in membership notation, every pair satisfies (u in F or 1-u in G) AND (1-u in F or u in G), by applying the same statement at its complementary index. Unless exactly one lies in F intersection G, both lie in F or both lie in G. The subgroup cut out by F intersection G is Gamma_s. [Beukers–Schlickewei, Thm. 1.1](https://bibliotekanauki.pl/articles/1390978.pdf) bounds solutions of X+Y=1 in a rank-h subgroup of (C*)^2 by 2^{8(h+1)}; the two exceptional groups have ranks at most twice dim F and twice dim G. This proves the claim, including the possible self-complement 1/2.

Sharp obstruction to unconditional simultaneous independence: for m>=1, take s=2^{m+2} and A={2^i,s-2^i:1<=i<=m}. The branches are disjoint, and the normalized first branch lies in <2>. At most one selected index may be oriented with u in that branch and at most one with 1-u there, hence R_s<=2 for arbitrarily large r_s. It is not a simultaneous deficit example.

## 2. Three quarters of the actual cross product grid have bounded multiplicity

Delete the exceptional complementary pairs above and denote the resulting size by r'_s>=r_s-E_s. Its normalized coordinates consist of disjoint equal halves U_s and 1-U_s with U_s contained in Gamma_s. Take ANY two sums s,t (allowed to coincide). Write h=d_s+d_t, B2=2^{8(h+2)} and B3=exp(18^9(h+1)). For each p, all but the U_s times U_t branch of the good crossed product grid D'_s times D'_t together contain at most 2B2+B3 representations of p. In particular
```
             |D_s D_t| >= 3r'_s r'_t / [4(2B2+B3)] .
```
Indeed any represented q=p/(st) is in (0,1). Mixed branches u(1-v)=q give v+q/u=1 in one coset of a group of rank at most h, hence in a subgroup of rank at most h+1. The other mixed branch exchanges u and v. The double-shift branch gives
```
                (u+v-uv)/(1-q) = 1.
```
The triples (u,v,uv) form part of a group of rank at most h: it is the image of Gamma_s times Gamma_t under (x,y) -> (x,y,xy). The coefficients of the equation are nonzero and no nonempty proper subsum vanishes: u,v>0 and u-uv,v-uv>0. [Evertse–Schlickewei–Schmidt, Thm. 1.1](https://annals.math.princeton.edu/2002/155-3/p04) therefore bounds the number of triples by B3. Exactly three quarters of the good ordered input pairs were counted. The fourth branch can hit the same products arbitrarily often without damaging this lower bound. If both R_s and R_t are <=c_eta log(min(r_s,r_t)), with c_eta small, the loss from the full Cartesian scale is at most min(r_s,r_t)^eta up to constants.

## 3. Pinned rotation, including true product siblings

Let X and B be any sets of m and r distinct positive rationals. For each distinct row a in X choose any K charts of rank d. The number M of cells (a,b) with a/(a+b) in a row chart satisfies
```
                M/(mr) <= 1/m + K sqrt(L/r),
                L = 2^{8(2d+2)}.
```
The very same bound holds separately for b/(a+b), even with different row menus, and the estimates may be added for an arbitrary per-cell choice of one of the two shares. No restriction on heights, ambient prime support, or timing of chart selection is needed.

Proof. Membership of a/(a+b) places b+a in a specified multiplicative coset. Rows a,c (a != c) and one chosen chart in each therefore give an equation (b+a)-(b+c)=a-c !=0 in two specified cosets; after division by the constant the pair lies in a subgroup of rank at most 2d+1. Thus there are at most L common b's per chart pair. For the other share the same reasoning in the injective column variable 1/b puts 1/b+1/a in a specified coset; rows have distinct shifts. If n_b is the number of neighboring rows in column b, the sum of n_b(n_b-1) is at most m(m-1)K^2 L. Cauchy gives M^2/r <= M + m^2 K^2 L; the displayed inequality follows.

In particular, choose one maximizing chart for each row and each share. When m,r>=n^gamma, d<=c_gamma log n, the mean maximum share mass is n^{-Omega_gamma(1)} and so the same holds outside a polynomially small fraction of rows (with a smaller exponent). This is uniform in the contents of X and B. Consequently the span of previous samples in an adaptive rank test is a valid test flat after freezing the history.

**Same product coupling.** For |A+A|,|AA|<=n^{2-delta}, use the previously proved [Round XI light-trie theorem](integer-round-11-light-trie-rank.md). Except for n^{-Omega(1)} of actual product mass (weight |D^x_p|/n^2, D^x_p={b:p/b in A}), r=|D^x_p|>=n^{delta/2} and every affine valuation flat of dimension c_delta log n has mass <=n^{-Omega(1)} among its operands. On such a SINGLE fixed p take X=B=D^x_p. For all but polynomially few in proportion of anchors a, sample k=floor(c' log n) independent b_i uniformly in that one true product fiber. With probability 1-n^{-Omega(1)} each of the following sequences is multiplicatively independent separately:
* b_i/(p/b_i);
* a/(a+b_i);
* b_i/(a+b_i).

In fact for a fixed arbitrary per-cell rule selecting either of the last two shares, its sequence is independent with the same probability. At step j, dependence asks for membership in the span of the earlier choices, of dimension <k. For the first sequence the inverse image of a flat under b -> 2v(b)-v(p) is an affine flat of the same or smaller dimension. For each of the last two the pinned estimate bounds the mass of EVERY flat at the fixed anchor; for a chosen share sum the two bounds. A union bound over the O(log n) steps completes the proof. If desired the conclusion is simultaneous for every one of the 2^k possible share selection words after one reduces c' so that 2^k times the per-word exceptional probability is still polynomially small. No independence of the *union* of the sequences is asserted.

**Which sums are hit?** A fixed product's crossed sums need not have the global sum distribution. For X=D^x_p and B=D^x_q with p,q *independently* drawn by actual pair mass, independent uniform a in X and b in B give an exactly uniform original pair (a,b). Thus any designated collection of low-R_s sum pairs of density lambda has precisely that mean density over these mixed grids. In each such grid of polynomial side sizes the pinned estimates still hold; if lambda is fixed positive then a positive fraction of the joint draws of (p,q,a) have conditional density >=lambda/2 (up to negligible exceptional mass and harmless constant reduction). Restricting b to that subset multiplies every flat-mass bound by at most 2/lambda. When the designated pairs are good in part 1, select their unique share in Gamma_{a+b}. The selected members of those sum-dependent groups then give linearly many (in log n) independent valuation directions along one actual product-fiber row, simultaneously with the product sibling ratios. The same holds for lambda>=n^{-epsilon} with a sufficiently small epsilon relative to the flat savings. This is a rotation lower bound, not a contradiction.

**Information cost of chart rotation.** On the same uniform independent X by B grid, let a rank-d chart label G depend arbitrarily and even randomly on (a,b). If either share hits G with probability lambda, then
```
 I(G;b | a) >= lambda log_2(1/q_0) - h_2(lambda),
 q_0 = min(1,2/m+2 sqrt(L/r)).
```
This also applies to the event of capturing a prespecified per-cell share, using its hit probability instead. Under the reference law preserving (a,G) but taking b uniformly independent conditionally on a, the probability of hitting either share is at most q_0: average the deterministic K=1 estimates over one independent random chart draw for each row under its reference distribution. The relative entropy from the actual to the reference law is I(G;b|a). Data processing to the hit event gives the binary relative entropy and the displayed lower bound (if the actual and reference hit probabilities coincide at 0 or 1, use the limiting convention). For a prespecified possibly random selection, use its fixed per-cell rule, or safely use the actual probability of hitting the union. This works selectively on any fixed true product grid with its uniform inputs, not merely after averaging unrelated grids.

**An observable using both ES labels.** Define K(a,b)=(a+b)^2/(ab). The same pinned estimate holds for K hitting one of K_0 row charts, now with
```
 M/(mr) <= 1/m + K_0 sqrt(L_3/r),   L_3=exp(18^9(2d+1)).
```
In particular the mixed vector 2v(a+b)-v(ab) can be included as an additional separately independent sequence in the actual product-sibling construction above, reducing c' if necessary. Proof: for distinct a,c define X=(a+b)/sqrt(ab), Y=(c+b)/sqrt(cb), C=(a+c)/sqrt(ac)>2 and D=(a-c)^2/(ac)>0. Expanding X=sqrt(b)/sqrt(a)+sqrt(a)/sqrt(b), and likewise Y, gives
```
                      X^2+Y^2-CXY = -D .
```
When X^2,Y^2 lie in their assigned rank-d positive charts, X,Y lie in their positive-square-root cosets of the same ranks in the real multiplicative group. The triple (X^2,Y^2,XY) thus lies in a coset of a group of rank at most 2d. Absorb the representative and the fixed nonzero constant on the right into the coefficients for ESS. There is no cancelling subsum: cancellation of a positive square with CXY would leave the other positive square equal to -D. The triple determines X,Y by positivity. Their two linear forms in (sqrt(b),1/sqrt(b)) have coefficient determinant (c-a)/sqrt(ac) !=0; they thus determine b. This proves the claimed common-neighbor bound per chart pair.

## 4. Dual local quarter escape

For one fixed sum s index x_i in D_s, y_i=s-x_i. Give each row and each column of the crossed products x_i y_j its own <=K rank-d charts, even after seeing s. Direct i->j when the entry belongs to both menus. Every directed two-step path l->i->k puts x_i/s and y_i/s in two specified cosets after fixing endpoints and the two charts used there. Their sum is 1, so at most L=2^{8(2d+2)} intermediate vertices are possible per chart pair. Thus P=sum_i d^-(i)d^+(i)<=r_s^2 K^2 L. Splitting vertices at outdegree tau r_s leaves at most tau r_s^2 edges starting below threshold, at most P/(tau r_s) ending above threshold, and the remaining crosscut of size <=r_s^2/4. Taking tau=K sqrt(L/r_s) proves density <=1/4+2K sqrt(L/r_s). This pointwise statement does not require the product hypothesis.

## 5. On the true diagonal: normalized-share rank or gcd rotation

The previous pinned result uses crossed pairs scaled by true fiber points. Here x,y themselves satisfy xy=P. Put g=gcd(x,y), u=x/(x+y), for integer inputs; write J(P,g)={primes ell dividing P : 2v_ell(g)<v_ell(P)}. There is an exact affine projection formula
```
                       v(x)=v(g)+projection_J v(u).
```
At any unbalanced prime the two operand exponents are different and v_ell(x+y)=v_ell(g); at a balanced prime v_ell(x)=v_ell(g). Outside P both operands have exponent zero. This also holds with y and 1-u exchanged.

Consequently, on a fixed P and g, restricting v(u) to any affine dimension-d flat puts v(x) in one affine flat of dimension at most d, including when that flat was chosen after seeing P and g. If rho_d(P) is the highest mass in such a flat among the original v(x) under the true uniform product posterior, then for any chosen catalog of J gcds the normalized-share event in that catalog has conditional probability at most J rho_d(P); either-share events cost at most twice this. Thus a normalized-share flat trapping mass lambda on a typical P with rho_d(P)<=n^{-kappa} forces at least lambda n^kappa distinct gcds on the very same representations (half this lower bound for either share). For squarefree P there is only one possible gcd; more generally when a small gcd list captures all but a small mass of operands, both normalized shares themselves escape flats on the *true equal-product diagonal*. Unlike a scalar height bound this is invariant in its distinct-gcd count under common integral scaling. No general upper bound on this gcd diversity has been established here.

**Remaining gap.** The rank dichotomy gives near-quadratic crossed products on the scale r_s r_t, not n^2. The pinned theorem forces the low-rank certificates to rotate across real product-fiber rows, but shows no impossibility of such rotation. Neither a full original ES proof nor an improved universal exponent is claimed.