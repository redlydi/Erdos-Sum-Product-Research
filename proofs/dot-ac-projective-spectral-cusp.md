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
