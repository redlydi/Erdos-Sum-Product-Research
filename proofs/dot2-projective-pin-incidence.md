# Dot-2: projective pin expansion on restricted product graphs

This is a fixed-order incidence theorem for one set and its
arbitrary graph of pairs. It shows expansion after projective
changes, not at the identity, and does not prove integer ES.

Let A⊂Q_>0 have n elements and G consist of g≥8n unordered
pairs of distinct elements. At a pin {u,v}∈G use
f_(u,v)(x)=(x−u)/(x−v) and remove edges incident to u or v.
For 1≤K≤g/8, at most O(K+n) of the pins give ≤K distinct
values f_(u,v)(a)f_(u,v)(b) over the remaining graph.
Consequently if g/n tends to infinity, all but an arbitrarily
small fixed fraction of actual pins give a positive constant
times g distinct products. No height restriction is needed.

Encode each pair {a,b} by its split-root coefficient point
(s,p)=(a+b,ab); different unordered pairs have different
points. Put C_G for the g coefficient points. The transformed
product is (p−us+u²)/(p−vs+v²). Level sets of this ratio are
lines through (u+v,uv), the unique common zero of the two
affine forms. Thus the product count is the number of
pencil lines holding an eligible edge point.

Any line contains O(n) points of C_G: its equation
λ(a+b)+μab+κ=0 determines b given a except possibly for
one a at which both coefficient and constant vanish.
That exceptional family is itself of size at most n.
For a pin with ≤K pencil lines, at least g−2n eligible
points are on them, and all but g/4 of those lie on lines
with ≥g/(4K) total points. Sum the resulting incidences
over the bad pins. A line with r points can be charged
at most r² times (choose pin and eligible point).
For n-point richness cutoff and t≥2,
[Szemerédi–Trotter](https://doi.org/10.1007/BF02579194)
and dyadic summation give
  ∑_(lines with r≥t) r² ≪ g²/t+gn.
With t=g/(4K), divide the summed lower bound by a constant
times g to get O(K+n). The case t=O(1) follows from the
same rich-line count for r≥2 or the trivial O(g) pin bound
if K is comparable to g.

For comparison the second-moment variant sums ordered
product collisions across all pins with bound
O(g² log(2g)+gn²); here the collinear triples are charged
as r³, and the trivial diagonal adds O(g²). The gn² term
can be sharp for sparse dense graphs on powers of 2:
use edges selected by a block of central exponent sums.
For each pin its own horizontal product line then has
order n selected edges, many disjoint from the pin
endpoints. This does not obstruct the cardinality theorem.

## Projective self-overlap in a potential bad A

Suppose |AA|≤n^(2−δ), fixed δ>0. For 0≤η<δ/4, the number
of actual unordered (or, up to doubling, ordered) poles
and zeros u,v from A for which some rational c≠0 has
  |f_(u,v)(A\\{u,v}) ∩ cA| ≥ n^(1−η)
is O(n^(2−δ+4η)+n^(1+2η)).
Indeed for each such pin the corresponding subset of A
contributes Ω(n^(2−2η)) coefficient points on at most
|AA| pencil lines, since both transformed operands belong
to cA. These edge sets are allowed to depend on the pin.
Use the same rich-line count on the full coefficient
plane of A, with t a constant times n^(2−2η)/|AA|,
and divide by the number of surviving points per pin.
This also gives bounds for arbitrary adaptively selected
product sets with sufficiently fewer elements than edges.

The identity corresponds to the external choice (0,∞),
not a typical pin from A. No theorem here forces many
of these projective self-overlaps from small A+A, and
second moments alone do not control arbitrarily high
moments. Thus the original obstruction remains.
