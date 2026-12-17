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

## On the whole grid, order nine generates every exact relation

This is a separate assertion for the full input, not for each
dense trimming. Take q=2 and let z_(i,k) be a free abelian
symbol for each actual label. Its augmented actual group data
(label together with the equal-length coordinate) is equivalent,
by an injective rational linear change, to
  (1, i, k 2^i, k 2^(−i)).
In fact r-product records the sum of i, and subtracting A times
that integer recovers the third and fourth coordinates from y,x.
The kernel of the free group map consists exactly of signed
equal-length true relations.

The true 2:2 words in consecutive k give
z_(i,k−1)−2z_(i,k)+z_(i,k+1)=0. After imposing them the
group is free on U_i=2z_(i,1)−z_(i,2) and
V_i=z_(i,2)−z_(i,1), with z_(i,k)=U_i+k V_i.
There are further true words
  U_i−2U_(i+1)+U_(i+2)=0  (at most 6 slots per side),
  2V_i−5V_(i+1)+2V_(i+2)=0  (9 slots per side).
The first holds for (1,i,0,0), and the second for
(0,0,2^i,2^(−i)), since 2−5Z+2Z² has roots 2 and 1/2.
Pad the words by identical entries to order 9 as needed.

The U quotient is free rank two. The V relation matrix
has N−2 rows, first N−2 column minor 2^(N−2), and full row
rank modulo 2 since its middle entries are the only odd
ones in distinct columns. Thus its quotient has rank two
and no torsion (a prime dividing a nontrivial Smith invariant
would divide that minor, and rank modulo 2 excludes 2).
The combined quotient is free rank four. Its actual image
spans rank four, so the remaining kernel is zero. In
particular all true equal-length relations at every order
are generated integrally by true order-nine words. Every
assignment into an arbitrary abelian group that preserves
those words therefore factors through the actual group and
preserves all true relations, with no rational map
assumption. The very low original optimum E_m still
holds, illustrating that even a complete short-word
calibration and small absolute group rank do not imply
large optimized energy without a height or spread argument.

### In fact true parallelograms already suffice

For λ=1,2 we have the genuine 2:2 words
  z_(i,2λ)+z_(i+2,2λ)=z_(i+1,2λ)+z_(i+1,3λ).
Their slope products balance and their geometric k-moment
coefficients are (2λ,−5λ,2λ); here k≤6 is allowed for N≥3.
After the within-row words, these equations are
  Δ²U_i+λ(2V_i−5V_(i+1)+2V_(i+2))=0.
Take their difference and subtract back, integrally, yielding
both relation families above without using any longer words.
Thus all exact mixed relations of every order are generated
already by true order-two parallelograms on the full grid.
The previous density-trimming rigidity remains a separate claim.

## Almost all uniform collision mass is intrafiber

For uniform sampling on the full grid above, writing d=2m, the
true energy is Θ_m(N^(−d−1)). The same is true with constants
depending on η,m for the uniform law on any η-dense subset.
Moreover almost every true collision under any one of these
uniform laws is on a single physical line in all d slots.

For the upper count on the full grid, any slope-product balance
fixes the signed sum of i to zero. The y and x equalities therefore
reduce to balancing the sums of k 2^i and k 2^(−i).
Sort the d indices and split them into t clusters at gaps
larger than L=ceil(log₂(4mN²)). At each such gap the absolute
signed k2^i sum below it is strictly less than the first
power of 2 above, while every term above is a multiple of that
power. Thus the supposed zero sum forces separate balance in
each cluster. The number of index tuples with t clusters is
O_m(N^t(dL)^(d−t)), and in each cluster at least one k value
is determined by the others. Therefore tuples with t≥2 have
total probability O_m(N^(−d−2) (log N)^d).
If t=1 but two indices differ, their two columns in the
joint k2^i,k2^(−i) equations are independent. After revealing
all other k the two are fixed, yielding conditional probability
≤N^(−4). There are only O_m(N L^(d−1)) such index tuples,
so this case is also negligible next to N^(−d−1).

A lower bound of order N^(−d−1) comes simply from all indices
choosing the same line: on a line, equality of k sums has
probability at least 1/(mN²) by its support. In an η-dense
subset there are Ω_η(N) lines of size Ω_η(N²) so the argument
still works. For the upper bound and the multifiber estimate,
conditioning independent full-grid draws to fall in E
costs at most η^(−d), and hence preserves their orders.
Thus almost none of the uniform collision mass comes from
the very interline relations that generate the exact
calibrations and rigidity. This separates mass from rank.
