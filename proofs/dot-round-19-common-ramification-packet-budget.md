# Common discriminant and common component budget for arbitrary arity (XIX)

**PROVEN (conditional counting theorem).** This gives a rank-free arithmetic criterion for the full mixed F^(-2) threshold, including arbitrarily large field packets for each fixed moment, in the two-shore standard or finite invertible monomial-menu charts of [XVIII](dot-round-18-nonlinear-center-three-slot-charts.md). It requires a *common* discriminant and ramification budget on large packets in a bounded-height specialization. It does not assert such a budget for arbitrary physical configurations.

Use the XVIII notation for J blocks of size F, repetition bound T and fixed-rank side-D index charts. For each fixed entire sequence of 2m block names choose a coherent specialization as in XVIII with number field k of bounded degree. For each subset of j>=4 of these slots restrict to the common nonexceptional irreducible cubic splitting-field names which can occur at all these slots. One may restrict to an overlist: no alignment or product tests are needed for this criterion. A transitive cyclic or symmetric cubic name H has order-three normal subgroup and F_0=H^{C_3} is k or a quadratic extension of k, respectively. Let L denote the resulting list of distinct F_0 for this subset. For F_0 in L write r_3(F_0)=dim_F3 Cl(F_0)/3Cl(F_0). At each slot i put E'_i=E_i/<eta_i>, the quotient of the specialised actual smooth ordered bin. Define
\[
 b(F_0)=\#\{\mathfrak p\nmid3\text{ of }F_0:
 \#\kappa_{\mathfrak p}\equiv1\bmod3,\quad
 3\mid c_{\mathfrak p}(E'_i/F_0)\ \text{for **every** slot }i\}.
\]
Count common names using
\[
 G=\max\left(1,\ \max_{\rm sequences,\ subsets}\min
 \left\{F,\sum_{F_0\in L}3^{r_3(F_0)+b(F_0)+2[F_0:\mathbb Q]}\right\}\right).
\]
An empty family contributes zero, and constants absorb fixed exceptional multiplicities. Then the true joint moment obeys
\[
 E_m\ \le\ \exp(O(1+\log(2D)/\log\log(3D)))\
       \max\{G^{1/2}F^{-2},\,T/(JF)\}^{m}.
\]
In particular subpower common-name budget suffices, without any individual rank bound and even if **each individual curve has many bad primes**. One may replace Tamagawa divisibility by geometrically bad reduction throughout if more convenient; the intersection and the quadratic discriminant/class-group costs remain. If the given budget only holds on all but O_m(T J^{j-1}) assignments of j fixed block names, uniformly under all outside names and compatible specialization choices, use the same estimate: such exceptional j-slot assignments can instead use the old O(F) tuple allowance. For multiple exceptional blocks in one full sequence the exception criterion must depend only on that block's names (or admit the same simultaneous product bound); merely marginal counts for interdependent exceptional tests do not suffice.

## Local arithmetic and field count

Fix one of the common fields H with quadratic or trivial F_0. In Gal(H/F_0)=C_3 the ordered triples at each slot are permuted cyclically, so the images of their ordered points in E'_i are F_0-rational and their full cyclic fibers in E_i generate the field H. Over F_{0,v}^nr for v not over 3 the identity component of the Néron model is 3-divisible on points (smooth connected special fiber, surjective multiplication by 3 on it over the algebraic closure, and Hensel on the formal kernel). If 3 does not divide the *rational* Tamagawa number of E'_i, every F_{0,v}-point becomes 3-divisible over that maximal unramified extension, by multiplying by the component index and using Bezout. Divisibility by 3 implies it lifts through the isogeny E_i -> E'_i since its composition with the dual gives [3] on E'_i. One lift is enough as eta_i is k-rational, so the whole fiber is defined over the maximal unramified extension. Thus ramification of H/F_0 outside 3 requires the common Tamagawa condition. Tame cubic characters further require residue cardinality 1 mod 3.

For a fixed field F_0, global cyclic cubic characters unramified outside the displayed common set and places over 3 form an F_3-vector space. The kernel of restriction to all finite inertia is the character group of the ordinary ideal class group (odd-degree characters have no archimedean ramification). At v not dividing 3 the unit group supplies at most one dimension and none unless the residue size is 1 mod 3. At v|3 its contribution is at most [F_{0,v}:Q_3]+1 by the local unit group structure, summed at most 2[F_0:Q]. These are the standard local and global reciprocity descriptions (see [Milne, Class Field Theory](https://www.jmilne.org/math/CourseNotes/cft.html)); global unit compatibility can only decrease the dimension. This proves at most the indicated power of 3 actual fields above that F_0 inside a fixed algebraic closure, counting even the trivial character. It bounds exactly the shared cyclic extension, not a compositum formed with unrelated splitting fields. Noncyclic S3 names could also be restricted to anti-invariant characters, but the stated bound need not use that refinement.

## Collision count

For fixed names and common H each slot costs exp(O(1+log(2D)/loglog(3D))) index choices by the previous bounded-field two-unit bound for x and 1+x. Therefore the cost for a j>=4 field class is at most J^j G times this factor: alternatively choosing its first actual index gives the old cap F. Constants in exponents depend on fixed moment, rank and menu. For pairs and triples retain the XVIII bounds, O(J²+JTF) and O(J³+J²TF) times the same factor. Every exceptional singleton costs at most J times that factor under the whole-field-name enlargement of XVIII. With H_*=max(J G^{1/4},sqrt(JTF)), each j-slot cost is at most O(H_*^j) times the subpower factor (for triples use H_*>=J and H_*²>=JTF). The same holds for any permitted exceptional j-block cost O(T J^{j-1}F). Counting compatible names before index tuples, summing the boundedly many partitions, and dividing by (JF)^{2m} proves the assertion. This argument makes no claim that specialization of the unknown physical rational points remains rational.

**Sharp warning on missing inputs.** [The unramified chart construction](dot-round-19-explicit-tate-unramified-name-barrier.md) supplies a polynomial-size family of quadratic names over Q for *one* fixed actual map and short index GAP, even with no relative ramification at any place. It does not show simultaneous collisions for different names. A replacement of G by a bound depending only on the count of relatively ramified primes, omitting quadratic name variation altogether, is not valid as a per-chart field-counting principle.
