# Five-position Shifts: the direct anharmonic budget is closed

**PROVEN (packet statement, not AC).** Keep the four known ordered bins of the genuine five-position packet, its full-support rank-three rotation relation, and minimality as in [the prior surface analysis](dot2-night-five-slot-surface.md). Suppose all four effective known charts are **direct anharmonic**: after the fixed per-slot Möbius permutations of \(\{0,-1,\infty\}\) and removal of constant column signs, they are \((z,1+z)\), not \((z^{-1},(1+z)^{-1})\). This includes standard positive charts and independent shore swaps. For a fixed finite chart menu and four lists of sizes at most \(F\), all but \(O(J^3)\) of the \(O(J^4)\) ordered known-name choices have \(O(F)\) actual tuples; the exceptional names have the prior \(O(F^2)\) bound. Here each slot has at most \(J\) possible names. The constants are uniform in raw heights, rational names and lists. Applying the same missing-bin and multiplicity bound as before gives
\[
 O(D^{o(1)}T(J^4F+J^3F^2))
     =O(D^{o(1)}\max(J,\sqrt{JTF})^5)\qquad(T\ge1).
\]
Thus the previously missing factor \(F\) at \(J=TF\) is obtained in this packet and menu. Signs of the characters may be any arrangement of two plus and two minus; each admissible signed raw name is used in its proper chart.

## Setup

For an ordered bin write \(Y_i=z_i(1+z_{i+1})\), \(U_i=z_i(1+z_{i-1})\), with indices in \(\mathbf F_3\). Collinearity reads \(\sum_i\prod_j Y_j(i+v_j)=\sum_i\prod_j U_j(i+v_j)\). The relation is \(\sum\epsilon_jv_j=0\) with all \(\epsilon_j=\pm1\), \(\sum\epsilon_j=0\). Mod out by simultaneous rotation and fix the first bin \(A\). At H/O/M the leading triples for \(Y\) (after multiplication by the uniformizer) and \(U\) (finite) are \((1,0,-1)\), \((Q,-P,-1)\). At H/M/O the finite \(Y\) and leading \(U\) triples are \((Q,-1,-P)\), \((1,-1,0)\). Here \(P=\prod z_i,\ Q=\prod(1+z_i)\) and both are nonzero. These follow from the three local expansions in the linked surface proof. The actual entries in one bin lie in one of the three real open intervals separated by \(-1,0\); the three entries are distinct. Their ordered bin curves are the Möbius images of the same original bin, and all their boundary points in the product of projective lines are among the six cusp permutations.

Suppose the full equation set with fixed actual \(A\) contains a curve through candidate tuples. After normalization and compactification, at least one of the other three bins varies and hits a cusp. This uses properness of the nonconstant projection to its complete bin curve and remains valid after ramification. The following exclusions hold for each choice of which fixed slot is \(A\), not just for anchor \(1\).

## One or three cusps

* **One cusp is impossible.** For a \(Y\)-active cusp, write its surviving terms at two rows as \(+1,-1\). The leading condition becomes \(R_A(p)R_B(q)R_C(r)=1\) for the other three finite bins, where each \(R\) is the cyclic ratio of its appropriate \(Y\)-entries and \(\epsilon_Ap+\epsilon_Bq+\epsilon_Cr\) is fixed. With \(p\) fixed, multiply over \(q\): \(R_A(p)^3=1\). All \(Y_i(A)\) have the same real sign, so every ratio is \(1\). If positive, middle-interval or negative \(z_i\) satisfy \(z_i(1+z_{i+1})=c\ne0\) for every \(i\), the map \(z\mapsto c/z-1\) is strictly monotone on their interval and cannot permute a nonconstant triple cyclically. The \(U\)-active case is identical after reflection. The other finite residues may be dependent or complex; their coordinates are nonzero.
* **Three equal cusp orientations are impossible.** Among the three active zero rows choose precisely two distinct rows. This leaves one uniquely surviving highest-order term in the active shore; the opposite shore is bounded. The relative high positions are unrestricted since shifting all rows absorbs the one character relation when the fixed first bin's coefficient is nonzero.
* **Mixed triple cusps.** After reflection let \(j,k\) be \(Y\)-active (orders \(a,b>0\)), \(\ell\) \(U\)-active (order \(c>0\)). The vectors of leading coefficients across the nine tests at orders \(-a-b,-c\) are linear in \(Y(A),U(A)\) respectively; constants of the uniformizers are common across each vector. Neither vector vanishes identically in \(A\): for the first, choose the two active holes distinct, leaving one term with nonzero finite factors; for the second take \(A\) to its own \(U\)-active cusp with hole different from \(\ell\)'s. This excludes unequal orders outside a bounded set of \(A\). For equal orders all vector minors must vanish. If all vanish identically, take \(A\) to its own \(Y\)-active cusp, scale the \(Y\)-vector by its uniformizer and compare the two limit vectors. High positions of the four cusps obey a single affine full-support relation on \(\mathbf F_3\). Its three right sides are obtained by using the three possible high rows of the \(Y\)-active cusp of \(A\). For each right side the limit \(Y\)-vector is nonzero: assign the three forward slots \(A,j,k\) exactly two different high rows, then solve for the last high row. On an assignment where \(A,j,k\) have distinct highs the \(Y\)-entry is zero, so the \(U\)-entry is also zero. With those three highs fixed and all three right sides available, the high row \(h\) of \(\ell\) cycles freely. The \(U\)-entry compares the products of the three finite \(U\)'s at rows \(h,h+1\); these three products must therefore coincide. The assignments of opposite orientation give both
\[
 Q_A P_j=Q_j P_k=Q_k P_A,\qquad
 Q_A P_k=Q_k P_j=Q_j P_A.
\]
Division and real cube-root uniqueness give \(P_A=P_j=P_k\) and \(Q_A=Q_j=Q_k\). Thus outside repeated oriented names some vector minor is nonzero on the bin curve, and a triple cusp forces one of only \(O(1)\) exceptional \(A\)'s. All these coefficients have bounded degree. This argument does not assume signs of residues from complex curves. For standard positive names one can additionally exclude the mixed triple cusps without any exception: for high rows (first forward, second forward, reverse) \((0,2,0)\) and \((1,2,0)\), the unique highest \(Y\) term has the same positive sign, whereas both highest \(U\) terms have negative and positive signs respectively, forcing incompatible leading ratios at equal orders, and excluding unequal orders too.

## Two cusps and the five-by-five minors

Two cusps of the same type can again be assigned distinct holes on their active shore, forcing a unique highest term. Otherwise call the forward bin \(j\) with name \((P,Q)\) and the reverse bin \(\ell\) with name \((T,R)\); \(S\) is the remaining finite bin. Take \(j\)'s high row as 0, let \(d\) be the relative high row of \(\ell\), \(t\) the index of \(A\) at row 0, and \(w=\epsilon_S(\epsilon_\ell d-t)\) the index of \(S\) there. Fixed shifts in these conventions are absorbed by the choice of ordered indices. In row \(3d+t\) of a 9-by-6 matrix put in column \(Y_S[w+r]\)
\[
Y_A[t+r](1,0,-1)_r(R,-1,-T)_{r-d},
\]
and in column \(U_S[w+r]\) put
\[
U_A[t+r](Q,-P,-1)_r(1,-1,0)_{r-d}
\]
for \(r=0,1,2\). The minus between the shores is incorporated in the leading scalar. All \((d,t)\) occur. The leading equations at equal rates give a kernel vector of the form \((Y(S),\lambda U(S))\) with \(\lambda\ne0\) (possibly in a residue field). At unequal rates one of the two three-column blocks alone must annihilate its nonzero triple.

Each block is generically rank 3, for **every** name. For \(Y\), take \(A\) to a forward cusp, scale its block by the uniformizer, and set \(t=1\): only \(r=2\) survives and the three values of \(d\) cycle the column. For \(U\), take \(A\) to a reverse cusp and set \(t=1-d\): the two holes lie at \(d+1,d+2\), leaving \(r=d\); its column coefficient in \(d\) is \(1+\epsilon_S(\epsilon_\ell+1)\), nonzero in all three character cases. Thus unequal rates force only boundedly many \(A\)'s.

At an \(A\) cusp scale the divergent three columns as above. Write \((a,b)\) for its name. The following are exact determinant identities, with zero-based row/column indices. Their six signed polynomials can be reproduced with [the independent integer verifier](../experiments/dot2-night-five-slot-name-minors.js):
\[
\begin{array}{c|c|c|c}
(\epsilon_A,\epsilon_j,\epsilon_\ell,\epsilon_S)&A\textrm{ cusp}&
\textrm{columns; rows}&\textrm{minor}\\ \hline
++--&\text{reverse}&02345;\,01346&QT(Pb^2-Q^2a)\\
&&02345;\,12348&PRT(ab-PQ)\\
+-+-&\text{forward}&01234;\,02457&PR(Tb^2-R^2a)\\
&&01234;\,12348&PQ(RT-ab)\\
+--+&\text{forward}&01234;\,01278&Ra(Q^2T-PR^2)\\
&&01234;\,14578&Tab(RT-PQ)
\end{array}
\]
Since name entries are nonzero real, simultaneous vanishing in each pair implies equality of the two compared names, even in signed charts: combine product equality and the cubic equality for their relative scale. Thus outside repeated oriented names the full matrix has rank at least 5 after discarding a bounded set of \(A\)'s.

## Why this saves an entire index in aggregate

At generic \(A\), if the kernel exists it is one projective point and both of its three-coordinate blocks are determined projectively. On the finite torus, \([Y(S)],[U(S)]\) determine the ordered \(S\) up to at most three possibilities when it is not constant: the ratios \(Y_i/U_i=(1+z_{i+1})/(1+z_{i-1})\) are known up to a common scalar with at most three choices since their product is \(1\). These recover a projective triple \([1+z_i]\). If \(1+z_i=\lambda v_i\), the ratios of \((\lambda v_i-1)v_{i+1}\) recover \(\lambda\) unless all \(v_i\) coincide. A uniform finite complex \(S\) is not on any admissible bin: undo the per-slot Möbius map; a constant raw \(x_i=x\) would imply \(Q_{\rm raw}\le(1+P_{\rm raw}^{1/3})^3\) from \(|1+x|\le1+|x|\), while for distinct positive physical entries \(Q_{\rm raw}>(1+P_{\rm raw}^{1/3})^3\), by the strict AM–GM bounds on the sum and on the sum of pair products.

Fix the names of \(A,j,\ell\). The paired-cusp incidence with variable \(A\) and an unknown *finite, nonconstant* \(S\) is algebraic of bounded degree by the matrix equations, with bounded fibres above the generic \(A\). Restrict to the open set where the block and full rank bounds hold. Each irreducible curve component is either constant in the name \((P_S,Q_S)\), contributing a single catalogued name, or has bounded fibre at every fixed name by the bounded-degree intersection with one nonconstant name function. Isolated components are bounded too. Thus there are only \(O(1)\) catalogued fourth names per three fixed names, and otherwise only \(O(1)\) bad \(A\)'s per fixed quartet. A bounded list remains bounded on undoing the chart maps. This argument makes no assertion that a particular normalization branch is a graph, or that its finite residue is itself an actual physical list entry.

Take the union of the finitely many oriented choices of pair/anchor and repeated-name cases; each costs at most \(O(J^3)\) name quartets. For any noncatalogued names and any of the four choices of \(A\), a nonexceptional coordinate has no positive-dimensional solution fibre by the boundary exclusions; by bounded degree it has \(O(1)\) completions. Count all tuples with a nonexceptional coordinate by four such grid projections, \(O(F)\) total, and the tuples all of whose coordinates are exceptional by a bounded Cartesian product. For the catalogued names apply the independently established \(O(F^2)\) per-quartet estimate. Multiply by the prior missing-bin factor \(T\). With \(x=TF/J\), the two terms divided by \(J^5\) are \(x,x^2/T\), both bounded by \(\max(1,x^{5/2})\).

**Checks and scope.** The cusp minors were expanded independently by coordinator and auditor, and the one-cusp and budget arguments were separately audited. No Lean claim. This closes the missing index for this full-support direct chart packet; it does not yet cover arbitrary effective charts in the nominal budget, arbitrary longer rotation matroids or original unrestricted Shifts. If the determinant tests cannot actually be inherited by known-only specialization, this argument does not license treating them as constraints.
