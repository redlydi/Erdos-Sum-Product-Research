# Five-position mixed chart multi-pole certificates

**PROVEN.** Under the genuine five-slot, four-known, full-support rank-three packet hypotheses of [the surface count](dot2-night-five-slot-surface.md), the known tuple count is \(O(F)\) **for every admissible fixed quartet of names** in either of these chart classes:
1. a specified Zariski-open condition on an ordered triple of effective matrices, with the fourth matrix arbitrary invertible (constants depend on the actual finite menu);
2. the four effective matrices \(I,\ \left(\begin{smallmatrix}1&1\\0&1\end{smallmatrix}\right),\ \left(\begin{smallmatrix}1&1\\1&0\end{smallmatrix}\right),\ \left(\begin{smallmatrix}1&-1\\1&0\end{smallmatrix}\right)\), including every sign partition \((+,+,-,-)\) up to reordering.

These give nominal \(O(D^{o(1)}TJ^4F)\) in those classes. This criterion is different from the [full signed anharmonic count](dot2-night-five-slot-signed-budget.md): it is purely tropical, not a Laurent leading-coefficient/name argument.

## Geometry of jointly varying poles

Write the six costs of an effective chart with cusp permutation fixed as
\[
 q_M(i,j)=U_i+V_j,\qquad i\ne j,
\]
where \(U,V\) are the monomial-coordinate orders from raw orders \((-1,-1),(1,0),(0,1)\). Suppose some valid component of the determinant equations has dimension at least two. Some pair among any three chosen variable bin curves has dominant joint projection: otherwise those three have image dimension at most one (their transcendence generators are pairwise algebraically dependent); the component must then include a full cylinder in the fourth bin. Through a valid minimal positive tuple this is impossible by the [positive-permutation test](https://github.com/redlydi/Erdos-Sum-Product-Research/blob/fced0d38ef1a170fb7d1a21eb3e11cc36e908263/proofs/dot-round-19-packet-coloop-recovery.md), applied on the entire irreducible ordered bin. It is not a claim that permutations are automatically physical. Hence choose a dominant pair.

Specify any cusps on that pair and positive rational pole rates \(1,s\). The function field on the pair admits a valuation at the chosen cusps with these weights. Extend it to the component's function field, first by a Gauss extension over a transcendence basis, then across a finite extension. By properness the places of the other two curves are either finite torus points of rate zero or raw cusps with nonnegative rates. Their raw order lists use the same six cusp permutations, including in extension fields. At each of the nine inherited rotations a unique minimal determinant monomial is impossible.

## Projected-plane test

Keep an ordered triple of effective matrices \(A,B,C\); for each selected dominant pair among them (by cycling the triple), take even raw orientation on the first two, and test both parities on the third. The fourth's chart, rates and raw orientation do not enter the test. Normalize the first rotation to zero. Since the fourth coefficient is nonzero, the relative rotations \((j,k)\) of the second and third slots range over all nine pairs. Cyclic shifts within a cusp parity only permute these sets. For each of the nine pairs collect the 15 triples
\[
 (q_A(i,h)-q_A(i',h'),\
 q_B(i+j,h+j)-q_B(i'+j,h'+j),\
 q_C(i+k,h+k)-q_C(i'+k,h'+k))
\]
from distinct determinant terms. A hypothetical component produces for every positive integer \(s\) one choice of pair of minima in each rotation, with a vector of four orders orthogonal to these nine four-dimensional differences. There are finitely many full difference patterns (including cusp parities and offsets in the fourth); one pattern works for two distinct \(s\). Its nine rows have at least two independent null vectors, since the first two pole rates are \((1,s)\). Thus their projections to three coordinates all lie in a plane. If for both parities and every possibly dominant pair there is no plane meeting all nine sets, no component of dimension two or more exists.

The condition just described is a finite intersection of complements of determinantal closed sets in the entries of the three matrices. To see it is nonempty even among integral unimodular choices, the [exact verifier](../experiments/dot2-night-multipole-atlas.js) uses
\[
 A=(55,34;89,55),\quad B=(17,11;3,2),\quad C=(25,7;7,2).
\]
Enumerate all primitive cross products of distinct difference vectors in the pool. Any common plane spanned by chosen vectors is checked; if their span is smaller, a plane containing that span and another pool vector is checked, or any conjugate candidate if all chosen vectors are zero. The pool spans dimension at least two in the verified cases. Exact numbers of distinct normals for the two parities of each cyclic order are \(6834,6824,6834,6816,6834,6847\); the maximum numbers of sets hit are \(6,6,6,7,6,6\), never nine.

## Whole quadruple and smaller matrices

The same geometric argument allows all four cost lists and fixes \(s=1\). With the candidate dominant pair first and second, the rotation index of the fourth curve is \(-\epsilon_4(\epsilon_2 j+\epsilon_3 k)+\delta\). For any remaining two cusp parities and phase \(\delta\), require ties at the minimum of each of the nine lists of six affine functions of the remaining nonnegative rates \(x,y\). Each possible tie/minimum pattern defines a closed polyhedron in the nonnegative quadrant; if nonempty, it has a vertex since it contains no line. Enumerate intersections of any two nonparallel cost-equality lines or axes; retain nonnegative rational points and test all nine minima exactly by integer cross products, including zero rates. For the concrete mixed menu in the theorem the [verifier](../experiments/dot2-night-multipole-atlas.js) checks all 216 combinations (three sign partitions, six pairs, four parities, three phases). Choose even raw cusp parity for each of the two primary slots except that for the indicated second-plus-third matrices use forward then reverse. Every tested feasible set is empty. With all valid components of dimension at most one, a projection to a factor on which the component varies counts at most \(F\) list entries times a bounded fibre, by bounded degree. Components of dimension zero give a bounded extra contribution.

Individual right compositions by a matrix permuting the three raw order vectors preserve the tests, since all needed pair cusp choices can be pulled back. A common projective column permutation followed by rowwise division merely adds one common cost to the terms and permutes them. These operations enlarge the concrete mixed menu without any new estimates.

## Four-position infinite family and a tropical obstruction

For the three **known** charts \(M_n=(n,1;n-1,1)\) identical, \(n\ge3\), the same dominant-pair argument in the three-factor product, with raw forward-forward and prescribed rates \(1,2n\), leaves only one unknown rate \(x\ge0\). Demand ties in the three inherited counterrotations \((0,j,-j+h)\); check both remaining cusp parities and all three phases. A nonempty feasible pattern must contain \(x=0\) or an intersection \(x=-b/a\ge0\) of an order difference \(a x+b\). Each raw coordinate order has coefficient \(\ell^1\)-size at most 2 as a polynomial in \(n\); hence \(\|a\|_1\le8,\ \|b\|_1\le24\), and all tested inequalities depend on signs of integer polynomials with coefficient \(\ell^1\)-size at most 384 (including the \(a'b-ab'\) comparisons). Nonzero polynomials of that size have constant sign beyond 385 by the elementary polynomial root bound. The exact test checks \(3\le n\le386\); all 2304 tests reject. This gives per-name \(O(F)\) in this infinite non-anharmonic family, not a menu-uniform constant as \(n\) varies.

**Barrier, not a physical counterexample.** If the chart tuple is \((M,N,M,N)\) with signs \((+,-,+,-)\), and a proposed dominant pair is the first \(M\) and first \(N\), then for every positive pair of rates, reflected raw cusp permutations on the other two charts with matching rates solve all tropical tie tests (phase zero). With rotations \((0,j,k,k-j)\), the involution \(i\mapsto-k-i\) exchanges the two copies of each set of row orders. Two exchanged rows have equal total orders in both columns, so determinant terms can be paired. This does not produce a valid physical packet, and does not imply the other projection pairs are dominant. It explains why these order tests alone do not prove the general nominal GL₂ budget.

The finite checks used exact integer operations; all integers in the checked instances fit the exact arithmetic range. No Lean claim.
