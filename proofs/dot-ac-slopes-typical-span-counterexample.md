# Typical Slopes transversals can realize essentially all collision spans

This is a numerical rational counterexample to a proposed entropy
upper bound, **not** to (AC). Let W(X) be the span of signed slope
counts of true mixed collisions on a random transversal, as in
[the entropy lemma](dot-ac-slopes-birational-calibrations.md#entropy-of-all-short-collision-spans).
For any fixed 0<η<2ρ and every sufficiently large fixed m, there
are admissible rational Slopes data satisfying (AC) whose
transversal span has codimension O_η(N^η) with high probability
and whose entropy is (1−o(1))·2N log N. More precisely, for a
distinguished set of M=N−O_η(N^η) main directions, with probability
1−o(1) over choices on the other (anchor) directions, *every*
completion on the main directions has codimension at most N−M
and all (N²)^M completion spans are different.

Let T=ceil(N^η), S=N^30, k=ceil(2/η), h=ceil(63/η), and
K=ceil(28/η). Take ≍T distinct multiples a of 10 in [10T,11T],
using four distinct directions a,2a+2 | a+1,2a for each a.
All these direction symbols are different and the two products
in each quartet agree. Take k disjoint pools of T primes each in
(100T,T²). For every pool prime p add a pair of anchor slopes
q_p p | q_p with distinct fresh primes q_p in (T³,T⁴);
add slope 1. There are O_η(T) anchors; fill the remaining M
slopes with distinct products of one p from each pool.
Unique factorization and the intervals separate all types.
For large N all nongadget slopes have size <N⁵. Index them
by i≤N and put their N² points at
  x=iN²+s,  y=r_i x+iN^10,  1≤s≤N².
They have global x and y distinctness and the coordinates are
≤N¹². On each quartet direction use intercept 0 and sample
its N² integer abscissae independently uniformly from [−S,S].
With probability 1−O(N⁶/S) there are no coincident abscissae
or ordinates in the whole input, by testing pairs and
conditioning on the other point.

Before fixing this random input, the chosen transversal
abscissae are independent uniform integers in [−S,S] on every
quartet. Its signed additive increment G=(u,v) has every atom
≤C/V_0, with V_0=TS², and every atom in
|u|≤S/100, |v|≤TS/100 has mass ≥c/V_0. In fact write
ℓ=X₂−X₄. Then X₃=aℓ+2X₂−(v−a u) and X₁=u−ℓ+X₃.
For each X₂ there are O(S/a) admissible ℓ. For the lower bound,
use |X₂|≤S/16 and |aℓ−(v−a u)|≤S/16; the small target
condition ensures that all Xi lie in range and gives
≫S²/a solutions.

Partition the quartets into K independent repetitions of h
batches, with size n_0≍_η T per batch (discard leftovers).
For any integer z∈[−N¹³,N¹³]² let Z be the number of ways
to choose one increment per batch of one repetition summing
to z. For the first h−1 increments require a small central
rectangle, e.g. reducing both halfwidths by 3h; the last
required value is in the lower-bound rectangle. Hence
E Z≥c_h n_0^h/V_0. Disjoint choices are independent; two
distinct overlapping choices have joint probability ≤C²/V_0²
by conditioning on everything except one independent
increment unique to each word. There are at most
h n_0^(2h−1) overlapping ordered pairs. Thus
  Pr(Z=0) ≤ O_h(n_0^(−1)+V_0/n_0^h)=O_η(N^(−η)).
The K repetitions and union bound over O(N²⁶) targets show
that a random quartet transversal covers every target with
probability 1−o(1). Combining this with validity of the
sampled input and averaging chooses a single valid input
with conditional success probability 1−o(1) over quartet
transversals.

Fix an outside revelation for which this coverage works.
An arbitrary actual main point in the full group can be
written as the selected base label at slope 1, plus the k
selected anchor-pair differences for its slope primes, plus
h selected quartet increments. Indeed the pair products
produce exactly its slope, and the remaining additive
error has size O_η(N¹²)≤N¹³ in each coordinate, independent
of which base and pair points were selected. Moving negative
slots to the opposite side and including the target uses
1+k+2h slots per side; pad identically up to the fixed m.
Consequently W contains independent relations e_i−w_i for
each main slope i, with w_i supported on anchors, giving
codimension at most N−M. If two completions have the same W,
their x-vector difference vanishes on the fixed anchors and
annihilates W, so the relations force that difference to be
zero on every main direction. Thus the conditional entropy
is exactly 2M log N at each good outside revelation, and
the average conditional entropy has the claimed lower bound.

Nonetheless uniform sampling on one real point per main
slope has mixed E_m≤M^(−m) max_(n≤N^(5m)) d_m(n) =
N^(−m+o_m(1)), by the fixed-order integer divisor bound on
slope products alone. No all-law failure is present. In
particular the high-rank and high-entropy conditions on
typical transversals cannot be contradicted using just rich
rational line geometry and the product equations; one needs
more of the hereditary constraints of actual all-law failure.
