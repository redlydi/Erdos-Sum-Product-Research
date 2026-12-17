# Round IX: Positive rational companions of actual sum/product cycles

**PROVEN.** An actual positive rational cycle of k alternating steps x_i→y_i=p_i/x_i→x_(i+1)=s_i−y_i has a second positive rational lift unless ∏x_i=∏y_i. For a second lift write d_i=x'_i−x_i. Equality of products and sums yields u_(i+1)=(x_i/y_i)u_i+1/y_i with u_i=1/d_i. The periodic equation is (1−X/Y)u_i=g_i>0, where X=∏x_i,Y=∏y_i and g_i is the cyclic sum of the positive transported constant terms. One term of g_i is (X/Y)/x_i (the last transport starts at i), so if X>Y, |d_i|<x_i; if X<Y, d_i>0. All partner endpoints are positive, with y'_i=p_i/x'_i. Nonparabolic uniqueness follows from the same recurrence. Moreover (x_i/y_i)u_i+1/y_i=u_(i+1) implies x'_i/y_i=u_(i+1)/u_i, hence ∏x'_i=Y and ∏y'_i=X. In a finite n-point A at most n^(2k−1) actual cycles are parabolic by determining the last input from that product equality.

## Escape from arbitrary conjugate pools

Require that each (x_i,x'_i) belong to a prescribed finite relation R_i⊂A×Q₊ of size D_i (there is no requirement on y'_i). For n≤D_i≤n³ the number of cycles captured is
`
 O_k(∏_i (n^(5/2) sqrt(D_i)+n³)^(1/2)).
`
In one orientation let x'_i>x_i and put d_i=x'_i−x_i,t_i=x_i/d_i. Then y'_i=d_(i+1)t_i and y_i=d_(i+1)(t_i+1). For each i define ν_i(d,e) counting t with (dt,d(t+1))∈R_i and e(t+1)∈A, with d,e taken from the finite displayed projections of allowed neighboring relations. The opposite orientation uses (d(t+1),dt)∈R_i and et∈A. Every ν_i(d,e) counts distinct points (dt,e(t+1)) of A² on the line y=(e/d)x+e, or the corresponding reflected choice; distinct (d,e) give distinct lines. The sum of ν_i is ≤nD_i since each t has at most n e choices. Entries at most n. The [Szemerédi–Trotter bound](https://trotter.math.gatech.edu/papers/38.pdf) for rich levels of this matrix gives ∑ν_i²≪ R nD_i+n⁴/R+n³; choose R≍n^(3/2)/sqrt(D_i), with the trivial shallow endpoint estimates. Count actual cycles by the trace of the product of the ν_i, then bound by the product of Hilbert–Schmidt norms. In particular with one pool B of m≤n² possible partner x coordinates, capture is O_k((n^(3/2)m^(1/4))^k) (the same bound for m=1); any m=o(n²) captures o(1) mass for fixed k. This estimates actual conjugates rather than only the rare words with two lifts wholly in A.

## Pinned tails and entropy already at length two

For arbitrary positive α,β and lists E_(c,d) of ≤m (depending on one endpoint), the number of (a,b,c,d)∈A⁴ with (a+βd)/(c+αb) in E_(c,d) is O(n³√m) for 1≤m≤n². Join (c,βd) to (−αb,−a); the slope is the target expression. Let f(ℓ) count first-grid points agreeing with their slope menu and g count second-grid points. Then ∑f≤n²m since point and slope determine the line. The contribution with g<R is ≤Rn²m; rich lines contribute ≤∑_{r≥R}r²≪n⁴/R+n³ on the union of the two grids, by incidence and the fact each nonvertical line contains ≤2n points. Choose R≍n/√m or use the trivial bound near m=n². The same proof allows either grid to be pinned, and total menu cardinality summed over pins instead of n²m.

At length two use products p_1=ac,p_2=bd and sums s_1=b+c,s_2=a+d. For u=s_2/s_1 one companion coordinate is cu (the others are d/u,a/u,bu). Thus a pool of m possible companion coordinates captures O(√m/n) of the original tuples, also with lists depending on the pinned grid point. A list for u can depend on p_1=ac: pin (c,a), and use the grids (c,a), (−b,−d) with the same slope expression (equivalently reflect both points). The conditional Shannon entropy is H(u|p_1)≥H(u|a,c)≥2log₂n−O(1): when the pinned point and line are known, the partner is uniform on the other grid points of the line, and the chance that the sampled line is ≥L-rich is O(1/L+1/n) by the same rich-line square-sum. Integrate its log richness. For the unpinned variable cu the top m atom mass bound O(√m/n) yields collision probability O((1+log n)/n²) by rearrangement. The exponent is sharp for capturing constant mass: on A=[h]∪{Q^j:1≤j≤h}, Q>2h, the event a,d∈[h], b,c powers gives cu=(a+d)/(1+b/c) in a pool of O(n²) values. This is not a sum–product counterexample.

The incidence slice applies at every length. For slot 1 put a=x_1,b=x_2,c=y_1,d=y_k and freeze the others. Let Q=∏_(h=3)^k x_h, R=∏_(h=2)^(k−1)y_h, D=∑_(j=2)^k(∏_(h=2)^(j−1)y_h)(∏_(h=j+1)^k x_h). The reciprocal-gap formula gives d_1=(Y−X)/(bQ+cD), hence x'_1=c(a+(R/D)d)/(c+(Q/D)b), with the same formula also for the parabolic coincidence. The previous incidence result applies uniformly to this four-variable slice. Several conditional tails cannot be multiplied unless the actual list information has the requisite decoupling.

## Why pinning both products is different

Fix p=ac,q=bd and u=(a+d)/(b+c). Then t=a−uc=ub−d, and t²+4up,t²+4uq are rational squares. Conversely t and the positive square roots determine the entire positive rational tuple. For p≠q this corresponds to squared affine factors on the elliptic twist Y²=X(X+4up)(X+4uq), with X=t². For integers write b+c=hg,a+d=jg in reduced ratio j/h=u; p−q=g(jc−hd) forces g|p−q, so fixed p,q,u allow at most 2τ(|p−q|) tuples; divide all factors by the gcd of their two endpoint fibers for the corresponding scale-invariant bound.

There is no uniform sublinear per-fiber bound in n. Start (t,r,s)=(1,3,5) with r²=t²+8,s²=t²+24. Repeatedly set H=2trs and
`
 t'=|t⁴−192|/H, r'=(t⁴+16t²+192)/H, s'=(t⁴+48t²+192)/H.
`
Direct squaring preserves both equations. The first t'=191/30; if v₂(t)<0 then v₂(r)=v₂(s)=v₂(t), v₂(t')=v₂(t)−1, giving infinitely many distinct positive t. Put a,c=(r±t)/2 and b,d=(s±t)/2. Products are 2,6 and u=1. For any prescribed rational u>0 replace b,c by b/u,c/u. Clear common denominators across L tuples to get a positive integer A of at most 4L values with ≥L actual words of those fixed two unequal products and ratio u, distinguished by a+d. Hence pinning both products costs genuine rigidity. None of these facts contradict simultaneous deficient supports without an additional argument connecting them to the new observables.

## Joint projective observable and average exact-fiber count

The line through the two grids at length two has slope and intercept
`
 (s₂/s₁,(p₂−p₁)/s₁).
`
Thus the observable projective triple [s₁:s₂:p₂−p₁] alone decodes a uniform true A⁴ tuple with conditional Shannon cost O(1): conditional on its line there are at most r(ℓ)² ordered grid endpoints and the sampled line-richness tail is O(1/L+1/n). In particular there are Ω(n⁴) such triples; any menu of m≤n⁴ triples captures O(min(n⁴,m n²,n^(8/3)m^(1/3)+n³)) actual tuples, by splitting below line-richness (n⁴/m)^(1/3) and integrating the rich tail. This is joint expansion; it does not bound either original support individually.

Write R(s,t,h) for actual multiplicity of the **unprojectivized** statistic (s₁,s₂,p₂−p₁). Two tuples sharing it lie on the same line. Once the first tuple's two endpoints and the second tuple's positive endpoint have been chosen on the line, the second negative endpoint is dictated by shared vector (s₁,s₂). Thus ∑R²≤∑ r(ℓ)³≪n⁴ log(2n) by the dyadic incidence estimate. Except on O(n^(-ε)log n) of actual tuple mass, this statistic admits at most n^ε alternatives. From projective entropy, H(p₂−p₁|s₁,s₂)≥4log₂ n−2H(s₁)−O(1). For A=[n], the square-root dependence of the menu-tail for slopes alone is sharp: take Θ(K²) reduced fractions h/j with h,j in [K/2,K], then take actual sums ht,jt with n/(2K)≤t≤n/K, each allowing Θ(n) ordered decompositions. This gives Ω(n³K) tuples on a menu of Θ(K²) slopes when 1≪K≪n.
