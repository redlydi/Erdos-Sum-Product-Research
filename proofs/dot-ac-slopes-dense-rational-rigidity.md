# Dense rational Slopes with only rigid multiplicative observations

This provides a barrier to forcing moving rational maps by trimming
rich fibers. It is not a rational AC counterexample: every dense
subset below already has good mixed energy.

Fix q=2 and A=1+2^N N². For 1≤i≤N, 1≤k≤N² define
  r=q^(2i),  x=Ai+k/q^i,  y=Ai+k q^i.
This lies on slope r and intercept Ai(1−r). Both coordinates fall
in (Ai,A(i+1)), hence each coordinate is globally distinct.
Fix any retained subset E of at least ηN³ physical points, η>0
fixed. For all m≥m_0(η) fixed, every rational multiplicative
observation g(x,y,r), nonzero and finite on E, of degree
D≤c_η sqrt N, that preserves all true mixed order-m equalities
on E, is identically C r^j as a rational function. For an
observation of r alone the degree threshold can be c_η N.

## Abundant genuine mixed words

At least ηN²/2 columns k contain at least ηN/2 indices i. By the
[finite arithmetic-progression theorem of Szemerédi](https://doi.org/10.4064/aa-27-1-199-245),
choose a constant block length for 5-term progressions at
density η/4. Splitting a good column into such blocks shows
there are Ω_η(N) starts of progressions with one fixed step
s≤K_η (first count a linear number of dense blocks, then
pigeonhole the step). For each start i use the signed coefficients
v_j of
  P_s(Z)=(Z−1)²(q^s Z−1)(Z−q^s),   j=0,…,4
on the points with parameters (i+js,k). Its roots at q^s and
q^(−s) cancel the geometric pieces of y and x, and the double
root at 1 cancels the affine pieces and balances the sum
of indices, which gives the slope product. Thus this is a
genuine mixed equality. Take m_0(η) to cover the positive
coefficient counts for all finitely many possible steps, as
well as the order-two words used below, and pad identical slots.
Positive density among k in a fixed row likewise gives Ω_η(N²)
three-term progressions with one fixed bounded step.

## Restricting the observation to a column

Introduce I=i, V=q^i and K=k. Under the physical substitution
(x,y,r)=(AI+K/V,AI+KV,V²), write G(I,V,K) for the observation.
The substitution costs a fixed factor in degree, after clearing V.
Work on a good column k. Clearing denominators in the condition
∏_j G(I+js,q^(js)V,k)^(v_j)=1 gives a polynomial F(I,V)
of degree H=O_η(D), vanishing at Ω_η(N) points (i,q^i).
A nonzero F(t,q^t) has at most (H+1)²−1 real zeros:
it is a sum of at most H+1 exponentials with distinct real
exponents and polynomial weights of degrees ≤H. Divide by the
smallest exponential and differentiate enough times to kill its
weight; apply Rolle and induct (use a nonzero real or imaginary
component if needed). Thus for D≤c_η sqrt N the cleared
polynomial is identically zero.

Let σ act by (I,V)↦(I+s,q^s V). The identity
∏ σ^j(G_k)^(v_j)=1 imposes convolution by the nonzero P_s
on the divisor of the rational function in the affine plane.
On an infinite orbit of irreducibles, finitely supported
coefficients cannot have zero convolution with a nonzero
Laurent polynomial. On a finite orbit, an irreducible
f satisfies f(I+ps,q^(ps)V)=c f(I,V) for some p>0.
Compare leading terms of the polynomial coefficients at each
V^j: each nonzero coefficient forces c=q^(psj) and is
periodic in I, hence constant. There can therefore be only
one j, with the sole irreducible V. It follows that
G(I,V,k)=C_k V^(e_k) on every good column.

There are only O(D) possible exponents. Pigeonhole one e on
≫_η N²/(1+D)>2D good columns and evaluate G at a fixed
generic (I,V) where all these specializations are defined,
recovering a rational coefficient function H(K). Comparing
G with H(K)V^e and clearing denominators gives a polynomial in
K of degree O(D) vanishing on those columns. Thus the equality
holds identically. In one dense row the actual three-term
k-progressions give H(K)H(K+2t)=H(K+t)² as a rational identity
(same bounded-degree interpolation). Hence H(K+t)/H(K) is
periodic and constant; H then has no finite zeros or poles,
so H is constant. The change to physical coordinates is
dominant since over C(V) the (I,K) linear map is invertible.
The involution (I,V,K)↦(I,−V,−K) fixes x,y,r, so e is even
and the physical observation is identically C r^(e/2).
For g(r) alone the first interpolation is one-variable at
r=q^(2i), giving the linear degree threshold directly.

Finally choose a column containing ≥ηN retained i, and one
residue class therein modulo a fixed ℓ with q^ℓ>m. A true
collision balances ∑i by its slope product. Its y equality
in that column then balances ∑q^i, forcing the identical
multisets by base-q^ℓ expansion. Uniform sampling on
≥ηN/ℓ retained points has E_m≤m!(ηN/ℓ)^(−m) for each fixed m.
Thus no density trimming can guarantee a moving low-degree
rational multiplicative observation merely from the rich
rational geometry, despite excellent actual mixed energy.
