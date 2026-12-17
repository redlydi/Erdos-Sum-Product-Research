# Unrestricted Shifts and the one-row collision problem

This is an equivalence up to absolute constants in the exponent, not a proof of
Shifts or of (AC). Use the exact hypotheses and quantifiers of
[the affine collision test](https://github.com/redlydi/Erdos-Sum-Product-Research/blob/979b66e2/proofs/affine-collision-test.md#sufficient-arithmetic-statement).
Write e_m for the infimum of the order-m collision energy over laws on a
finite label set; repeated physical labels do not change this infimum.

**One-row test at exponent a.** For every fixed B, at arbitrarily large fixed
m and then for all sufficiently large n, take a nonzero rational h, k n²
pairs (x,y) with y=x+h, all 2k n² endpoints positive and distinct, and
an assigned covering index among k positive rational factors for every
endpoint, where 1≤k≤n^B. If U is the set of pairs of normalized endpoints,
require e_m(U)<n^(−2am).

**Proposition.** The one-row test at a gives the original Shifts test at a.
Conversely, the original Shifts test at ρ gives the one-row test at every
a<2ρ/3. In particular the existence of some positive absolute exponent
is equivalent between these two formulations, with the same order of the
quantifiers.

## Product formula for optimized energy

For finite sets S,T in abelian groups, e_m(S×T)=e_m(S)e_m(T). One must prove
the lower bound for arbitrary correlated laws, not assume their independence.
Write each group additively. For any law μ put
D_μ=μ^{*m}*tilde(μ)^{*(m−1)}, where tilde is reflection. The gradient of
E_m(μ)=||μ^{*m}||₂² in the full coordinate space is 2m D_μ restricted to the
label set. Fourier integration on the dual of the finitely generated
subgroup expresses E_m as the integral of |μ̂|^{2m} over a probability
measure, so E_m is convex. A law minimizes it precisely when
D_μ(x)≥E_m(μ) for every label x: necessity follows by a variation toward
δ_x, since ∑_x μ(x)D_μ(x)=E_m(μ); sufficiency is the convex supporting
hyperplane inequality. For minimizers μ and ν on the two finite sets,
D_{μ⊗ν}(x,y)=D_μ(x)D_ν(y)≥E_m(μ)E_m(ν). Hence the product law is an optimizer,
as required.

## Replication with disjoint raw endpoints

Fix a one-row input, put N=floor(n^(2/3)), and retain exactly kN³ physical
pairs; this is possible since N³≤n². Call the resulting normalized label set
U₀. For i=1,…,N, copy this physical row scaled by H+i, with shift (H+i)h.
Use the kN assigned covering indices indexed by (i,j), with corresponding
positive factor (H+i)c_j. Set b=kN, so each row has bN² edges and b≤N^{B'}
for a fixed B' depending only on B (for instance 2B+2 for n large).
Across rows, a raw endpoint equality (H+i)z=(H+j)z' for i≠j is either
impossible (z=z'>0) or forbids a single H. Choose a positive integer H
outside the finite exceptional set. Within one row disjointness is
preserved, and all shifts are distinct and nonzero. The label set is exactly
T×U₀, where T={(H+i)h:1≤i≤N}; the set of normalized endpoints can be chosen
as the common covering set as allowed in Shifts.

The m-fold sumset of T has m(N−1)+1 points; Cauchy–Schwarz gives
e_m(T)≥1/(m(N−1)+1). At any sufficiently large fixed m available from
the original Shifts test for B', the product formula now gives
e_m(U)≤e_m(U₀)<(m(N−1)+1)N^(−2ρm). For a<2ρ/3 choose those fixed m so
large that (2/3)(2ρm−1)>2am. The bound is then <n^(−2am) for all
sufficiently large n. For the other direction, restrict the law to any
one row of the original Shifts configuration (take n=N and k=b); the
constant shift coordinate makes no difference to the collision event.

Consequently any proof relying only on variation or separation of the
shift coordinate must address the case of identical normalized label sets
in every row. The main open point in this reduction is now the normalized
two-endpoint energy within one row; no bound giving a positive exponent
for all one-row inputs is asserted.
