# Products across rational projective windows

Let U,V be sets of rationals of multiplicative height at most n^C,
and let P,Q be arbitrary rational Möbius maps, not assumed to have
small coefficients, with finite positive images X=P(U),Y=Q(V).
Here height of a primitive rational a/b is max(|a|,|b|).
For any bipartite graph G⊂X×Y with E edges, write W for its
restricted set of products. Then at least one of the following holds:
  |W|≥(E−min(|X|,|Y|))/2,
  |W|≥n^(−o_C(1)) E²/(|X||Y|).
The assertion is height-free in the two window maps, and applies
to a complete graph in particular.

## Recover the zeroes and poles from repeated levels

A product level xy=t defines a projective matching on the original
two windows, namely v=T_t(u) with
T_t=Q^(−1) ∘ (z↦t/z) ∘ P. If a level has at least three edges,
the three pairs determine T_t uniquely as a rational Möbius map.
It then has height n^(O_C(1)): clear denominators in the three
homogeneous linear equations for its four coefficients and take
their signed maximal minors. The input and output points are
distinct in a product matching, ensuring uniqueness and rank three.

If fewer than two such levels exist, remove the single possible
level of size up to min(|X|,|Y|); all other levels have at most
two edges, proving the first alternative. Otherwise take two
distinct levels t,w with at least three edges each. The two maps
T_t T_w^(−1) and T_t^(−1) T_w are respectively conjugate by Q
and P to a nonidentity scaling by t/w (up to replacing the ratio
by its reciprocal). Their fixed rational points are precisely
the zero and pole of Q and P, respectively. Their heights are
n^(O_C(1)), since the compositions have such height and the
fixed points solve a quadratic with coefficients of such height.
A rational root has polynomial height by the rational root
theorem after clearing denominators; infinity is allowed too.
Each window can consequently be rescaled by a separate nonzero
rational factor, so all its values have height n^(O_C(1)): express
the maps as a scalar times the ratio of two linear factors
determined by the zero and pole. Rescaling the whole product set
does not affect its size.

## Energy in two bounded-height windows

For completeness the needed bounded-height estimate follows by
an elementary factorization argument, related to
[Cilleruelo's product bounds for rationals](https://arxiv.org/abs/1405.1187).
Each positive rational of height ≤n^(O_C(1)) has at most
k=O_C(log n/log log n) distinct prime factors across numerator
and denominator by the factorial bound. A random coloring of
primes puts all its numerator factors in one color and all its
denominator factors in the other with probability ≥2^(−k).
There are at most n^(O_C(1)) candidate rationals here, hence
O(2^k log n)=n^(o_C(1)) colorings suffice to cover them. Partition
each window into disjoint classes according to a covering coloring.

Within a class, products of two rationals have no numerator-
denominator cancellation. A fixed product is represented at most
n^(o_C(1)) times, by the ordinary divisor bound separately on its
numerator and denominator. Thus for the Fourier sum of indicator
weights of any class its fourth norm is
≤n^(o_C(1)) sqrt(class size). Triangle inequality and Cauchy–Schwarz
over the subpower number of classes give the same estimate with
sqrt(window size) for the full X and Y. Another Cauchy–Schwarz
bounds joint product energy by n^(o_C(1))|X||Y|. Restricting to G
cannot increase that count. Cauchy–Schwarz on the E edges gives
the second alternative.

In particular if A⊂Z_{>0}, |A|=n, has a subset of size
≥n^(1−δ/2+η) in one such projective window, fixed η>0, then
|AA|>n^(2−δ) for large n. One may express the window hypothesis by
small projective cross-ratios relative to three anchors. The
condition has not been deduced from simultaneous small sumset
and product set. Thus this is a direct sufficient integer
criterion, not the general Erdős–Szemerédi theorem or a bound
on the unrestricted collision profile.
