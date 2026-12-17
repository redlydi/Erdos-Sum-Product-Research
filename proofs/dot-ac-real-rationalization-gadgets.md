# Exact rationalization barriers for genuine real collision inputs

These constructions block exact transfer of specified real
counterexamples, including transfer preserving most labels. They
are not counterexamples to rational (AC) and do not rule out
approximate transfer or new rational constructions.

Put T=√2. In Slopes, preserving specified mixed equalities and
distinct directions suffices for the obstruction. In Shifts we
also require preservation of the specified center incidences and
equalities of repeated labels; centers or directions may otherwise
be changed arbitrarily. No condition is imposed on extra collisions.

## Sixteen labels on four Slopes lines

Start in directions H=(1,0), V=(0,1), D=(1,1), I=(1,T).
Take two distinct physical point pairs in each direction, their
difference vectors labeled with subscripts 1,T for those multiples
of the vector. The identities
  D_1=H_1+V_1,  D_T=H_T+V_T,
  I_1=H_1+V_T,  I_T=H_T+2V_1
are actual mixed equalities of order at most 4: a difference uses
one draw on each side on the same line, so the slope products
cancel. Repeated terms are allowed; pad by identical draws at any
fixed m≥4. An invertible linear map with matrix [[1,1],[1,2]]
makes all four directions positive finite slopes; a further
nonzero positive scale on y maintains this. Translations of the
starting points within each line preserve the identities.

Under any rational realization preserving these identities, a
rational linear change of coordinates makes H horizontal and V
vertical. Write a_1,a_T and b_1,b_T for their nonzero scalar
differences. The two other directions are distinct from both
axes, with rational slopes d=b_1/a_1=b_T/a_T and
i=b_T/a_1=2b_1/a_T. Hence i²=2d², impossible in Q
since both slopes are nonzero.

## Fourteen edges with specified Shifts centers

Use translation colors q∈{1,T,2}. A directed edge x→x+q has
raw endpoints h(M+x)/q and h(M+x+q)/q on the named centers
h(M+x),h(M+x+q), with label (h,1/q,1/q).
Use one square with paths (1,T) and (T,1), and two disjoint
pentagons comparing paths (1,T,1) and (2,T), e.g. starts in
windows based at 0,10,20. Each color has disjoint physical
endpoints within this template; a generic large M separates
different colors and makes everything positive. In addition to
all repeated labels, keep the genuine order-2 equality
L_T squared = L_1 times L_2, padded identically at greater moments.

In a rational realization, a color with fixed normalized pair
(u_q,v_q) and common h maps an assigned departing center to the
arriving one by F_q(c)=k_q c+d_q with k_q=u_q/v_q>0 and
d_q=h/v_q≠0. The square forces F_1 and F_T to commute: their
compositions have the same linear coefficient and coincide at
one start. The two pentagons then force F_2=F_1² because the
resulting affine maps agree at two starts (these starts are
distinct, since each departs via color 1 and raw endpoints
are distinct). Product equality yields
  k_T²=k_1 k_2=k_1³,  d_T²=d_1d_2=d_1²(1+k_1).
Put s=k_T/k_1>0, so k_1=s² and k_T=s³. If s≠1, commutation
forces d_T/d_1=(s²+s+1)/(s+1), whose square exceeds 1+s² by
s²/(s+1)². Thus s=1 and (d_T/d_1)²=2, impossible rationally.
This did not assume the transformed label remains diagonal.

## Packing inside whole real counterexamples

Use the totally real bounded-root-discriminant fields and the
additive integer and unit boxes of
[Bloom–Sawin–Schildkraut–Zhelezov, §3](https://arxiv.org/html/2605.28781v1#S3).
We may assume each field contains √2: replace K by K(√2); if
quadratic relative, the order with relative basis 1,√2 has
absolute discriminant Δ_K² 8^[K:Q], an upper bound on the new
field discriminant. These extensions are totally real, degree
d→∞ and Δ,R≤C^d after enlarging C (regulator bound in Lemma 3.1).
Take N=2^d. The boxes B⁺(X) and B×(Y) with fixed radii have
cardinalities at least X^d/C^(d/2) and Y^(d−1)/(C^d sqrt d),
respectively up to absolute constants and the sign restriction.
Their m-fold supports have sizes at most (2mX+1)^d and
10(5mY+1)^(d−1). Here positive units refer to the chosen embedding.

For Slopes choose N/4 positive units s in a sufficiently large
fixed Y box so the quartets s·{1,2,3/2,3−√2} are disjoint
(greedy deletions by at most 16 fixed ratios). On each quartet
of lines put N²/4 disjoint copies of the gadget, whose prescribed
vectors use the above linear map followed by y-scale s. For
each pair select its first abscissa in a large fixed-radius
B⁺(X); fewer than O(N³) choices would conflict with existing
x or y coordinates, as each coordinate is affine in the start
with nonzero coefficient. Choose X large enough to complete all
pairs. All x and 2y are algebraic integers in a fixed-radius box:
the templates have bounded conjugates, 2 times each slope
palette ratio is integral, and s has uniformly bounded conjugates.
Thus for all laws the mixed m-fold support is at most
(2mC_0+1)^(2d) times binom(m+3,3)·10(5mY+1)^(d−1) for a fixed
C_0. Its N-exponent is O(log m) for large fixed m, as needed
to violate real (AC). Deleting <1/16 of the physical labels
leaves at least one full gadget.

For Shifts use the 14-edge template translated by a∈B⁺(X)
and scaled by s∈S, a set of positive units from a fixed Y box
with disjoint triples s·{1,√2,2}. Give different rows shifts
h_j=L+j. The palette of vertex offsets lies in a fixed B⁺(2X)
when X is chosen after Y; use all its values as possible t
and centers h_j(M+t), with b=N times palette size. Choose L so
that h_j/q is distinct across different (j,q), and generic
large M to separate all physical endpoints with different h_j/q.
For a fixed color within a row, any already used endpoint
excludes only O(1) candidate starts, because the template is fixed.
Thus greedy selection gives ≫|B⁺(X)||S| disjoint complete gadgets
per row. The ratio between B⁺(X) and the upper bound (5X)^d for
palette size is at least (5√C)^(−d) up to constants. First choose Y
large enough that |S|/(5√C)^d≫N³, and then choose X; so the
selection provides enough complete gadgets to fill bN² edges
per row, with at most 13 edges from one additional disjoint
copy. The budget b≤N^B is fixed. The shift sum has ≤mN+1
values, and the normalized multiplicative product lies in the
unit m-product box times one of O_m(1) fixed factors. Again the
mixed support has exponent O(log m) in N, so every law fails
real (AC) for sufficiently large fixed m. Deleting any fraction
<1/14−o(1) of all labels leaves a full incidence-preserving
obstruction.

These constant-size identities exhibit a specific obstruction
to exact rationalization, over and above abstract nonembeddability
of the field. The positive integer sum–product implication and
the original rational test remain open.

## Strengthening: the Slopes IID polynomial cannot be preserved

Use a common base point per direction and offsets 1 and T along
its direction, plus an offset 2 on V. These are 13 essential
labels; give H,D,I one unused filler each to keep the 16-label
packing. Replace the last relation by I_T=H_T+V_2 and impose
the actual progression V_2=2V_1 using its start, midpoint and
end. The four three-pair collisions and the progression are
of order ≤3, so ordered equality containment at every fixed
m≥3 already fails.

More strongly, no admissible rational realization preserving
the distinct direction classes can have the same polynomial
E_m in the 13 label weights, even if which ordered tuples
collide is not prescribed. For each of the four three-pair
relations take the monomial containing its six endpoints once,
and pad with 2m−6 copies of one endpoint in one of the three
directions, for each possible padded direction. Each tested
monomial has positive coefficient in the real energy polynomial.
For any rational realization, among the three distinct positive
directions choose a padded direction a which is not the geometric
mean of the other directions b,c. Any equal product split
of the monomial must balance direction counts: the imbalances
in b,c are each −2,0,2, and any nonzero combination would force
two slopes equal or bc=a². With counts balanced an additive
equality must use each original pair difference with sign ±,
also on the padded line because its other endpoint occurs once.
After mapping H,V to the axes this yields the same magnitude
equations for d,i as the original signed relations.
The progression monomial consists of the midpoint 2m−2 times
and the two ends once. A split with ends opposite would force
distinct endpoints equal, so a nonzero coefficient forces the
midpoint relation and |V_2|=2|V_1|. The resulting magnitude
equations again give i²=2d². At least one of the finitely many
specified positive coefficients must therefore vanish over Q.
Polynomial equality on the simplex would imply homogeneous
polynomial equality, so some iid law detects the difference.
This does not compare the two minimum energies or apply to
rational models which need only preserve one chosen law.
