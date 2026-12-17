# A spectral sum-product reduction and its cusp obstruction

This is a route that fails in its natural unrestricted form, not a
result toward the conjectured exponent.

For finite A of positive integers put S=A+A, P=AA, n=|A|.
In Γ=PGL₂(Q) put R_s(x)=s−x and J_p(x)=p/x. Consider the product
T=(∑_(s in S)R_s)(∑_(p in P)J_p) in the group algebra.
Both group sums, compressed to A in the permutation representation
on P¹(Q), have all-ones matrix: for any x,y∈A exactly one sum
and one product sends x to y. Because all coefficients are
nonnegative, the full operator has moments
〈1_A,T^k 1_A〉≥n·n^(2k) in that representation. Thus its spectral
radius is at least n².

The same lower bound holds in the left regular representation.
The stabilizer H of infinity is the solvable group of rational
affine maps, hence amenable. For completeness choose a section
σ of Γ/H. Lift finitely many basis vectors δ_x to the normalized
indicators of σ(x)F for a finite Følner set F⊂H. These lifts are
orthonormal. The finitely many correction elements
σ(gx)^(−1)gσ(x)∈H for a given group-algebra test translate F
with arbitrarily small relative symmetric difference. Thus the
lift intertwines the finitely many actions to arbitrary accuracy
in norm on finitely supported vectors. The permutation operator
norm of any finite group-algebra element is no greater than its
regular norm; apply this to every T^k and use the spectral radius
formula.

An upper bound spr(T)≤max(|S|,|P|)^(1+o(1)) would give the
desired sum-product theorem, but is false, even for sets S,P
arising from the same A. Let
  I=#{(s,s')∈S² : s s'∈P}.
On the projective line there are at least |S||P|² I paths from
infinity back to infinity in three T steps: first ∞→s with |P|
choices; then s→0 for each allowable s' with p'=ss'; and finally
0→∞ with |S||P| choices. Repeating these positive paths gives
spr(T)≥(|S||P|² I)^(1/3) also in the regular representation.

For example take A=[1,L] ∪ {2^(M+j):1≤j≤L}, with M≫L.
Then |S|,|P|≍L² by distinct cross sums and distinct products
using odd factors from [1,L]. The L−1 powers 2^(M+j+1) for
1≤j≤L−1 all belong to both A and S, so I≫L². This gives
spr(T)≫L^(8/3), much above the proposed bound. The set already
has quadratically many sums and products, so it is not an ES
counterexample.

The offending paths leave positive rationals. A variant restricting
each intermediate state to positive integers, with J_p allowed only
when x divides p, has no such cusp cycle and retains the lower
bound n². It is a different, censored operator with no automatic
upper bound from the regular representation. On the positive
real domain, each map x↦s−p/x is strictly increasing and strictly
concave; words remain so on their interval of positive
intermediate states. Hence no such word is the identity with
a positive orbit, and each has at most two positive fixed points.
Counting from this fact alone gives only n²≤|S||P| in the
large-moment limit, not the conjectured nearly quadratic
maximum.

## Almost all positive A-cycles have a unique lift

There is a power saving for the number of words with two lifts
in a finite positive integer A, although this is not an upper
bound on the number of admissible words. For k≥2 write a cycle as
x_i→y_i=p_i/x_i→x_(i+1)=s_i−y_i, with all x_i,y_i in A and
cyclic indices. An ordered word records (p_i,s_i) for every slot.
There are n^(2k) cycles and at most two positive lifts per word.

Let J be the finite incidence matrix with rows d>0, columns t>0,
and J_(d,t)=1 precisely if dt and d(t+1) are both in A.
If a word has two distinct lifts, label the upper and lower
x-values x_i,u_i (the order is consistent under strictly
increasing positive orbit maps), and put d_i=x_i−u_i, t_i=u_i/d_i.
Equality of the two s_i and p_i forces the partner values to
be d_(i+1)t_i and d_(i+1)(t_i+1). Conversely a cyclic sequence
of alternating d_i,t_i in this matrix (both d_i,d_(i+1) incident
to t_i) reconstructs two distinct positive lifts of a single
word, using the same displayed equations. Thus the exact number
of double-lift words is tr((JJ^T)^k), and the number of distinct
words is n^(2k)−tr((JJ^T)^k).

For u>0 put D_u={a∈A:ua∈A}. The entry (JJ^T)_(d,ud) is the
number of ordered pairs in D_u with difference d>0. Therefore
  tr((JJ^T)^2) ≤ ∑_u E^+(D_u),
where only ratios arising from A/A can contribute. By
[Shakan's energy decomposition, Theorem 1.11](https://arxiv.org/abs/1803.04637),
partition A=B⊔C with E^+(B)≤n^(3−7/26+o(1)) and
E^×(C,A)≤n^(3−1/4+o(1)). For L_u=|D_u∩B| the first
energy is bounded by min(L_u³,E^+(B))≤L_u E^+(B)^(2/3).
Since ∑L_u≤n², its sum is ≤n^(4−7/39+o(1)).
For C use E^+(D_u∩C)≤|D_u∩C|³ and
∑|D_u∩C|³≤ n E^×(C,A)≤n^(4−1/4+o(1)).
Combine by the triangle inequality for the fourth Fourier norm,
or (a+b)^4≤8(a^4+b^4). Hence the trace at k=2 is
≤n^(4−7/39+o(1)). For the positive semidefinite matrix JJ^T,
the ℓ^k norm of its spectrum is at most its ℓ² norm. This gives
  tr((JJ^T)^k) ≤ n^((2−7/78)k+o_k(1)).
Almost all positive A-cycles therefore decode to different words.
This controls duplicate lifts only; it does not bound how many
words from (AA)×(A+A) can have even one lift.

## Stronger trace bound by point-line incidence, and open words

There is a shorter stronger bound than the energy decomposition.
Write ν_(d,e)=(JJ^T)_(d,e). Each common column t determines a
distinct point (dt,e(t+1))∈A² on the line y=(e/d)x+e, and the
lines for distinct (d,e) differ. Also ∑ν=∑_t deg(t)²≤n³:
each column degree is ≤n and ∑_t deg(t)≤n² by counting
ordered pairs of A of positive difference. Below a threshold
R the contribution to ∑ν² is at most Rn³. At a dyadic
level T>R, the
[Szemerédi–Trotter bound](https://doi.org/10.1007/BF02579194)
applied to the n² points and lines of ≥T incidences bounds
their number by O(n⁴/T³+n²/T). Thus the contribution from
all high levels is O(n⁴/R+n³), since ν≤n. Take R=sqrt n:
tr((JJ^T)^2)=O(n^(7/2)). In particular the duplicate-cycle
count is O_k(n^(7k/4)), with no integer height restriction.

The same parametrization counts pairs of distinct lifts for
open paths. For the odd word (p_1,s_1,…,s_(k−1),p_k) the
number of unordered pairs of lifts, summed over all words,
is 1^T(JJ^T)^k 1. The d_i differences extend through the last
product (including the difference in its two final y-values).
For an even word with the last s_k as well, the last lower
x-value can be any u with both u and u+d_(k+1) in A. This
adds the row-degree endpoint weight, at most n, to that
same expression. Positive semidefiniteness gives
1^T(JJ^T)^k1≤||JJ^T||^(k−1)·1^T(JJ^T)1
=O_k(n^(3+7(k−1)/4)). For each parity the fraction of all
A-paths belonging to multiply lifted words is therefore
O_k(n^(−(k−5)/4)) for k≥6 (a multiply lifted word with a
lifts contributes at most 2 binom(a,2) paths).

The positivity and divisibility constraint alone cannot distinguish
rational from integer admissibility when no height bound is kept.
For fixed finite rational data and fixed k, every rational
compatible cycle (even with intermediate states allowed outside A)
uses only finitely many rationals in total: there are finitely many
words and at most two positive fixed starts per word. Clear their
denominators and those of A by one common scale. This preserves the
cycle constraints, scaling sums by that scale and products by its
square, and makes all these paths integral. The same holds for
finitely many fixed lengths simultaneously. Thus an input not
invariant under common scaling is needed to exploit integrality
alone. No matching upper count for admissible words follows.
