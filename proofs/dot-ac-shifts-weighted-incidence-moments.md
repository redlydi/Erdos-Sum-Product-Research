# Rich-line bounds for unnormalized Shifts moments

These are height-free estimates at each fixed moment, but with a bounded
saving in the moment parameter. In particular they do not prove full
(AC), even in the b=1 case.

Take M distinct x such that x and x+h are positive, with h≠0, and let
μ be uniform on (x,x+h) in the multiplicative pair group. Dividing
either coordinate by a fixed positive scalar changes no collision
energy. For every fixed j≥2,
  E_j(μ) ≪_j (log(2M))^(O_j(1)) M^(−3+2^(2−j)).
In particular E_3≪M^(−5/2), without a logarithm.

Write p_j for the j-fold product law, Q_j=∑p_j², and w_j=max p_j.
For two draws, their coordinate products determine xy and, since
h≠0, also x+y; hence p₂≤2/M². Convolution shows w_j≤2/M² for j≥2.
Consequently also Q₂≤2/M².

A product state (u,v) of j draws gives, on appending one new draw,
M distinct points on the affine line Y=(v/u)X+hv. Distinct states
give distinct lines because slope and intercept determine u,v.
Weight each line by p_j(u,v). Let D(t) count the points of the
(j+1)-fold law of mass at least t. Their total weighted incidences
are at least MtD(t). Dyadically group line weights; there are
L=O_j(log(2M)) nonempty weight levels since positive masses are
multiples of M^(−j). On a bin with a≤p_j<2a and q lines we have
aq≤1 and a²q≤Q_j, hence a q^(2/3)≤Q_j^(1/3).
Apply the [Szemerédi–Trotter bound](https://doi.org/10.1007/BF02579194)
to each bin and sum. The linear-in-lines term sums to O(1) from
total mass; the linear-in-points term sums to O(w_j D), since the
bin lower endpoints are geometrically spaced. Thus
  MtD ≪ L Q_j^(1/3)D^(2/3)+w_jD+1.
For t above a sufficiently large constant times M^(−3), absorb the
w_jD term; one of the two remaining terms must contribute at least
half, giving D(t)≪L³Q_j/(M³t³)+1/(Mt). We also always have D(t)≤1/t.
Integrate 2tD(t) up to w_(j+1)≤2/M², using the latter bound below
t_0=max(CM^(−3), (L³Q_j/M³)^(1/2)) and the former above it. If t_0
exceeds maximum mass the low-range bound alone is enough. This yields
  Q_(j+1)≪M^(−3)+L^(3/2) sqrt(Q_j/M³).
Induct from Q₂. At j=2 the only positive weights are 1/M² and 2/M²,
so L=O(1) and Q₃≪M^(−5/2).

## Applying within the original b=1 input

Choose the shift uniformly among the N distinct h and then each
physical edge uniformly in that row. Under an additive balance of
the 2j sampled shifts, the conditional normalized multiplicative
balance probability is at most the maximum order-j energy of the
row laws. Indeed Haar Fourier expresses it as an integral of 2j
Fourier factors (with conjugations on the second list); apply Hölder
with exponents 2j. The additive balance has probability at most 1/N
by revealing one shift last. With M=N² this gives
  E_j≪_j (log N)^(O_j(1)) N^(−7+2^(3−j)).
For ρ=1/300000 this implies the requested strict AC bound at the
individual fixed moments 2≤j<1,050,000, once N is sufficiently large.
The fixed saving 7 never handles arbitrarily large fixed j.

For general b, in each row one may choose the largest ordered
center-pair cell with at least N²/b edges, when that is meaningful;
the coordinate factors are constant in any such cell, so the same
estimate with that row's M applies. No estimate uniform over all
polynomial budgets b follows.
