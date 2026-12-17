# Translation incidences alone do not preserve low product growth

A finite bipartite graph whose edges are designated translations by a
finite collection of real lengths can be rationalized as an additive
incidence structure. In fact there is a positive rational realization
of the length labels in which each has a private prime and the lengths
are multiplicatively independent. This is a result about choosing a
new realization, not a way to control an arbitrary given rational
configuration or to preserve mixed collisions.

First apply a rational-valued Q-linear functional on the finite
rational span of all original vertices and lengths. Rational
coefficients can approximate the original inclusion functional in
any rational basis. Since only finitely many strict positivity,
nonzero differences, incidence and nonincidence tests are required,
a sufficiently close functional preserves every test as well as all
additive equalities. Thus assume all coordinates rational. For any
common c, translating all right vertices by c and all lengths q_i
by c preserves the incidence matrix and its nonincidences exactly:
  (y+c)−x=q_i+c if and only if y−x=q_i.
Left and right vertex sets are treated as separate here. Their
internal distinctions are preserved. If their union size is needed
for a center budget, it can increase by at most a factor two.

Take a positive common denominator D. Use distinct primes p_i
dividing neither D nor any nonzero D(q_j−q_i) with j≠i. The Chinese
remainder theorem gives integers t with t≡−Dq_i mod p_i for each i;
take a sufficiently large positive one and set c=t/D. Then p_i
divides precisely the numerator of its own translated length (after
reduction), and no other numerator or any denominator. Prime
valuations force multiplicative independence simultaneously at all
moments. Thus any uniform law on M such length labels has order-m
product energy at most m! M^(−m).

For comparison, even a bounded finite set of distinct offsets gives
an average energy bound. For K distinct valid offsets c and the
uniform law on M translated lengths, the average m-energy is at
most m! M^(−m)+(m−1)/K. Each nonpermutation product comparison
∏(t+q_i)−∏(t+q_j) is a nonzero polynomial by unique factorization
in Q[t]; since the leading terms cancel it has degree ≤m−1.
Sum its root bound over the ordered pairs of lists.

In the original reverse Shifts construction from an additive graph
with b=N times the total number of seed vertices, every row keeps
bN² physical edges, and each length gives at most that total number
of vertices in physical edges within the row. Hence at least N³
distinct lengths survive any such truncation. For the translated
rational seed the assigned normalized pair is (1/q_i,1/q_i), with
q_i the new length, and one can sample a single physical edge per
surviving length in any row. This gives genuine joint energy
≤m!N^(−3m). The seed density requirement and center counts must
still hold (the tower reverse examples have enough factor-two slack).
This does not say that the original algebraic lengths can be
transferred together with their product equalities. It shows why
pure additive incidence cannot by itself enforce low product growth.
