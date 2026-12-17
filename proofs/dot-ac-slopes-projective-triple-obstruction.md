# A joint obstruction to scale, height and slope-only criteria

This is an obstruction to a proposed dichotomy, not a counterexample to
rational (AC). Nothing is assumed or asserted about mixed energy on rich
point fibers over the slopes below.

For arbitrarily large N=2^d, there are N distinct positive integer slopes
with all three properties:

1. At any fixed number of places, even adaptively chosen primes and
   projective changes of coordinate, the total number of distinct joint
   scale signatures is polylogarithmic in N. Scale means p-adic valuation,
   or floor(log₂|·|) at the real place. Zero and infinity may be treated
   as exceptional levels.
2. On any >d+1 slopes, no rational projective change simultaneously
   makes all the heights polynomial in N (for each fixed polynomial
   bound and all large N).
3. For every law on the slopes, its slope-product collision energy is
   at least (m+1)^(-d). This is insufficient for the target N^(-2ρm)
   at all sufficiently large fixed m.

## Construction and scales

Use F_S(Z)=∏_{j∈S}(Z+j), S⊆{1,…,d}, and r_S=F_S(X) for a sufficiently
large positive integer X depending on d. The polynomials are distinct,
so their evaluations at X can be made distinct. Products of m slope
samples are specified by the multiplicities of d factors; their support
size is at most (m+1)^d, proving the third property by Cauchy–Schwarz.

The coefficient vectors of all F_S−F_T have dimension d+1 and integer
coordinates bounded by H=2(d+1)^d. At the real place, for X sufficiently
large depending on d, the absolute value of each nonzero pair difference
is within a factor two of its leading term. Thus its logarithmic bins
range over O((d+1)(1+log H)) values, by grouping by degree and then
leading coefficient.

At any prime p, the nonzero valuations of the rational linear
evaluations of the difference vectors have at most
(d+1)(1+log_p(H sqrt(d+1))) distinct levels by the
[short-vector depth lemma](dot-ac-slopes-depth-lattice-and-private-primes.md).
Here “nonzero” refers to the evaluated difference, not its valuation.
Apply the lemma to the integer coefficient vectors with the single form
(1,X,…,X^d). This bound is polynomial in d and uniform in X and p.

For an arbitrary affine center a in Q_p, choose a nearest slope r_*,
in the p-adic metric. For any r not at the maximum achievable depth,
v_p(r−a)=v_p(r−r_*) by the strict ultrametric inequality. Add the one
maximum level, which may be infinite. For real a, choose a nearest
r_*, and write D=|r−a|, d_*=|r_*−a|. One always has |r−r_*|≤2D.
If |r−r_*|≥D/2, then D is comparable to this pair difference; otherwise
D≤2d_* by the triangle inequality and D≥d_* by nearest choice.
Again there are only polynomially many levels. A fractional linear map
has numerator and denominator each a scalar times one centered factor,
or a constant. Taking the difference of the two depth levels, with
bounded rounding ambiguity in the real case, proves property 1.

## Height obstruction on every large subset

Any subset of more than d+1 of these polynomials has a nonconstant
cross-ratio in Q(Z). In fact suppose all cross-ratios of a subset of
size R≥4 are constant. Normalize three members to 0,1,∞ over Q(Z).
It follows that the original members have the form M_Z(c_i) for
distinct constants c_i∈P¹(Q) and a single M_Z∈PGL₂(Q(Z)).
At Z=−j rescale a representing matrix to have regular entries with at
least one unit. If the reduced matrix has rank two, there is at most
one member with value zero. If it has rank one, all but possibly the
single kernel point have the same specialization; hence if two or
more members have value zero, at most one does not. This use of
specialization concerns projective values: for a nonkernel point the
numerator and denominator cannot both reduce to zero.
Now F_S(−j)=0 precisely for j∈S. Thus for each j all but at most one of
the subsets agree with the majority bit; each distinct nonmajority
subset requires some exceptional coordinate, so R≤d+1.

Each nonconstant rational function in the finite set of cross-ratios
has height tending to infinity along integer X→+∞. Write it as A/B with
coprime integer polynomials; the gcd of evaluations divides a fixed
nonzero Bézout constant, while max(|A(X)|,|B(X)|) tends to infinity.
Choose X so that all nonconstant cross-ratios have height >N^N,
in addition to the earlier requirements. Cross-ratios are invariant
under a rational projective map. If four transformed projective points
all have height at most K, each 2×2 determinant has magnitude at most
2K², so their cross-ratio has height at most 4K⁴. For any fixed C
and K=N^C this conflicts with the chosen X for all sufficiently large N,
proving property 2.

Thus absence of separated projective scales need not force a large
subfamily of polynomial projective height, even if the slopes also
defeat slope-only energy. The remaining information in unrestricted
Slopes must genuinely use the point fibers or a different arithmetic
feature; the construction does not bound that mixed energy.
