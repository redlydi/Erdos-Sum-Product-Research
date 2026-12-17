# Dot-2: Exact spectral blindness and all-center incidence in Shifts

## Closed holonomy can vanish in a good full Shifts instance

For infinitely many N (in fact every large integer N), with b≤N^7
there are full rational Shifts configurations such that every
alternating closed center walk balances both raw products, and
every normalized character-twisted adjacency has exactly the
same singular values as its untwisted adjacency for **every**
nonnegative choice of physical weights. Nonetheless the original
joint (AC) holds at each fixed moment, even with arbitrary
assigned positive rational factors in the constructed row model.

Take L=4N², points (u,v) with 1≤u≤L, 1≤v≤2L² and lines
v=ku+t with 1≤k≤L, 1≤t≤L². There are b=3L³ vertices in the
two sides and L⁴ incidences. Translate points and lines by a
common tiny generic rational displacement. Positive coordinates,
negative left and positive right line coefficients persist, each
line can be normalized as ℓ_j(P)=1, and all distinct point
vectors become nonproportional (their pairwise determinants
are nonidentity affine polynomials of the displacement).
For every incidence the dyad D_ij=P_i ℓ_j has trace 1
and rank one, and these dyads are pairwise distinct since their
images distinguish points and the covectors distinguish lines.

Apply an invertible rational change g near identity to the
points and inverse change to the line covectors. On an incidence
take x_ij=−(gP_i)_1(ℓ_jg^(−1))_1 and
y_ij=(gP_i)_2(ℓ_jg^(−1))_2. Both are positive and y−x=1.
For distinct edges their x difference is a nonconstant
function of g: a nonzero traceless matrix D−D' has
nonconstant first diagonal entry under conjugation. Otherwise
swap the basis to see the constant must be zero, and test every
v,λ with λ(v)=1 to force (D−D')v=0. Thus a generic rational g
in a positive neighborhood avoids equalities x−x'∈{0,±1}
for all edge pairs. All raw endpoints are distinct.

Keep exactly bN² incidences. Their raw coordinates separately
factor across the two physical endpoints. Assign any positive
rational factor to each vertex, keeping the global center budget
≤b. Normalized pairs still factor as U_i V_j in the abelian
multiplicative pair group. Hence for any weights w and character χ,
the matrix with ij-entry ∑_e w_e χ(g_e) is the same untwisted
matrix multiplied by unitary diagonal matrices on left and
right. All such spectra, and the balanced character phases
of closed walks, are blind. This claim does not cover open
matrix coefficients tested against distinguished vectors.

There is nonetheless a simple low-energy realization. On a
left star of degree D≳N², write its rational right covectors
as (−B_j,C_j), C_j>0. A further small shear
g_z=[[1,0],[z,1]] gives raw left values
A_i(B_j+zC_j) on this star. Its affine factors B_j+zC_j
have distinct roots: otherwise proportional covectors
satisfying the same nonzero incidence normalization would
be equal. By unique factorization, unequal multisets of
m edges have distinct formal products. Each forbidden numerical
comparison excludes finitely many rational z (degree ≤m).
Choose a small rational z avoiding all comparisons for
m≤N as well as positivity/distinctness failures; one may
alternatively fix a single desired m. The left covering factor
is constant over the star, so uniform energy there is
≤m!/D^m independent of the actual assigned factors. This
applies simultaneously at every fixed m for large N.
Copies of the row scaled by generic distinct positive rationals
give N different shifts and globally distinct endpoints.
Here b=192N⁶≤N^7 for large N. The assigned factors can be
shared between rows and the common normalized covering set
can be taken to be the union of all normalized endpoints.

## Exact flatness has a sharp budget threshold

Conversely if all alternating closed walks of an arbitrary
row balance both raw products, integrate the raw coordinates
along a spanning forest. This yields x_e=A_i B_j, y_e=C_i D_j;
parallel edges must agree and hence cannot be multiple under
raw distinctness. Embed each left vertex as (A_i,C_i) and
each right vertex as −B_j X+D_j Y=h. Every physical edge is a
genuine point-line incidence. After merging coincident points
or lines no two edges map to the same incidence (the geometric
pair determines both actual raw coordinates since h≠0 fixes
line scaling). The
[Szemerédi–Trotter bound](https://doi.org/10.1007/BF02579194)
gives E≪b^(4/3)+b. Thus full-row exact flatness requires
b≳N⁶, attained in order by the preceding construction.
If after assigning arbitrary vertex gauges the two raw
coordinates have at most K joint residual values, put those
residuals into K copies of the right-side lines. The bound
becomes E≪b^(4/3)K^(2/3)+bK+b; a full row therefore needs
K≳min(N²,N³/sqrt b). No flatness is assumed in the next result.

## All-center fixed-moment recurrence

Take one row of M=bN² physical edges, uniform law, normalized
pair product law p_j after j draws. Write Q_j=||p_j||₂² and
w_j=max p_j. A specified normalized pair has at most b physical
preimages, so w_1≤N⁻². For any transition from a state
s=(s_1,s_2) to s'=s·g_e by edge e with centers c_i,c_k,
form the point (c_i/s_1,1/s_2) and the line
  −s'_1 X+c_k s'_2 Y=h.
The geometric point-line pair determines x=s'_1 X and
y=c_k s'_2 Y, hence the unique raw edge and both states.
Distinct transitions therefore inject even if the represented
points or lines are repeated initially.

Let D(a) count states of mass at least a under p_(j+1).
Dyadically bin the source weights p_j in at most L_j=O_j(log M)
bins. A bin of q states with weights in [v,2v) satisfies
v q≤1 and v²q≤Q_j, hence v q^(2/3)≤Q_j^(1/3).
Apply the incidence bound between ≤bq points and ≤bD(a)
lines per bin, then sum weights. It yields
  M a D(a) ≪ L_j b^(4/3) Q_j^(1/3) D(a)^(2/3)+b+bw_j D(a).
For a≥Cw_j/N² absorb the last term and obtain
D(a)≪A a^(-3)+N^(-2)a^(-1), A=L_j³ bQ_j/N⁶.
Below max(Cw_j/N²,sqrt A) use D(a)≤1/a in the layer-cake
integral of 2aD(a) up to w_(j+1)≤w_j. Then
  Q_(j+1) ≪ w_j/N² + L_j^(3/2) sqrt(bQ_j/N⁶).

For b≤N^β with fixed 0≤β<4, the first recurrence gives
Q_2≤N^(−4+β/2+o(1)), since Q_1,w_1≤N⁻².
By convolution, Q_4≤Q_2 and w_j≤w_4≤Q_2 for j≥4
(the last bound uses Cauchy–Schwarz at 2+2).
The term w_j/N² is therefore already at most
N^(−6+β/2+o(1)); iterate the square-root term for j≥4 to obtain
  Q_m ≤ N^(−6+β+(2−β/2)·2^(−(m−4))+o(1))  (m≥4 fixed).
In the original all-row uniform physical law, conditional on
the 2m row indices, Fourier Hölder bounds multiplicative
balance probability by the maximum row Q_m. The probability
of additive shift balance is ≤1/N by the last slot. Thus add
one to the saving exponent. This improves the simple
largest-center-cell approach in this range, but gives bounded
rather than linear or unbounded growth in the saving as
m grows. It is not a proof of (AC).
