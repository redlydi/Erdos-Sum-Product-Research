# Dot-2: projective involutions of true three-edge Shifts paths

**PROVEN.** A three-edge path is not a new scalar energy observable sufficient for AC. But overlapping such paths have a rigidity and reconstruction rule stronger than counting independent exact cycle products. The formulas use the physical raw endpoints and exact covering-center matches. They complement the paired-cycle counts in the other research branch without assuming a C6-free graph.

After interchanging shores if needed and scaling, work with fixed shift \(h=1\), writing the raw pairs as \((x,x+1)\), \((y,y+1)\), \((z,z+1)\) along a left-to-right path, with the middle edge traversed backward. Prescribe the two **raw** outputs
\[
 P=xz/y,\qquad Q=(1+x)(1+z)/(1+y).
\]
On a true path the normalization factors telescope internally and convert these to the two normalized outputs using just the fixed named endpoint centers. Eliminate the middle raw coordinate:
\[
 y=xz/P,\qquad z=T(x)=\frac{x+b}{ax-1},\quad
 a=Q/P-1,\ b=1-Q.
\]
The projective matrix of \(T\) has trace zero and determinant \(Q(Q-P-1)/P\). If the determinant vanishes, \((x-P)(z-P)=0\), so the middle equals one outer raw edge. Thus each path with distinct physical edges has a genuine nonidentity projective involution \(T\) and its observed pair \((P,Q)\) is recoverable from \(T\) (use the normalized numerator and denominator above). The transformations give straight lines \(b=xz\,a-x-z\) in \((a,b)\) when two outer endpoints are replayed.

## Networks of paths sharing genuine outer edges

Let a fixed connected graph on \(v\) outer edge slots and \(e\) links describe overlapping three-paths: each link prescribes an actual indicated middle edge and the same two positive raw outputs. Loops may be omitted; if we use a network, every link is required to be a valid path with distinct physical edges within that link. No distinctness between different links' labels is presumed unless specified. Given the exact profile \((P,Q)\) on all links, choose a spanning tree and propagate \(x_i=G_i(t)\) from one root raw value \(t\), with each \(G_i\) Möbius. Each chord gives a Möbius holonomy that must fix \(t\). If one is nonidentity, at most two physical realizations are possible; if two do not commute, at most one (two common fixed points would make both diagonal in the same projective coordinates). A fixed \(t\) then recovers all middles by \(x_ix_j/P\), and global raw distinctness in the row recovers all actual edges and their centers. No overcount of fictitious choices of a physical edge is involved.

If all the holonomies are identity, the chord profiles are forced by the tree profiles. With finite output palettes of size \(K_e\) at each link, the actual realizations are thus at most
\[
 2\prod_e K_e + M\min_{\text{spanning trees }U}\prod_{e\in U} K_e ,
\]
where \(M\) is the number of row edges and valid index constraints only decrease the count. Two distinct physical solutions need not force flatness: for a triangle take outer coordinates \((10,30,70)\), \((12,32,72)\), with \(P=(51/2,3051/52,2621/42)\), \(Q=(187/7,1017/17,2621/41)\) around it. The respective middle triples are \((200/17,36400/1017,29400/2621)\) and \((256/17,13312/339,36288/2621)\). The original endpoints and their translates by 1 for the 12 edge values are all distinct, and can be assigned a single pair of physical centers. The triangle holonomy fixes both 10 and 12; its derivative at 10 is \((9/11)(19/21)(31/29)\ne1\).

## A joint all-profile collision count

Independently choose each of the \(v\) outer raw variables and \(e\) middle raw variables, in each of two independent copies, with max atom \(p\) per slot. The laws need not be identical. Include only outcomes in which every link is valid in both copies; no conditioning on acceptance is done. If \(k=e-v+1\ge1\), the probability that all \(e\) pairs of outputs match is at most \((2+p^{k-1})p^{v+e}\).

For a fixed nonflat first profile, the second realizes at most two complete assignments. For a first flat profile, fix its outer variables and spanning-tree middles; then each of the \(k\) independent unused middles is forced by flatness of its link, because its involution and hence its \(P\) are recovered, and \(y=x_ix_j/P\). This costs \(p^k\). Condition the second only on its root value: every other outer and every middle is forced, costing at most \(p^{v+e-1}\), without paying separately for the root. Actual index conditions on the walks only restrict this event. This counts a vector of exact outputs of linked three-paths, not the single scalar mixed equality in AC.

## Reusing a physical middle can remove the free parameter

When two links share an actual middle, in a flat profile there is the rational identity condition
\[
 W_e(t)=W_f(t),\qquad W_e=G_iG_j/P_e .
\]
Each \(W_e\) has degree two: in coordinate \(X=G_i\), it is \(X(X+b)/(P(aX-1))\), and cancellation is possible only if the involution degenerates. If two such functions differ, equality permits at most four roots. In the identity case all partners \(G_j\) on links with the common \(W\) are \(G_i\circ\sigma\), for the single deck involution \(\sigma\) of the degree-two map \(W\); indeed the two outers have product \(PW\) and their shifted product \(Q(1+W)\), so their two elementary symmetric functions belong to the base field of the cover. Each \(G_i\)'s zero, pole and preimage of \(-1\) respectively lie over \(W=0,\infty,-1\): neither factorization can cancel since each product has degree two. There are at most \(2^3\) such Möbius functions and hence at most four unordered pairs. Five distinct unordered pairs of distinct outer physical edges using one common middle therefore force the at-most-four-realization bound with no flat exception.

In fact **three pairs suffice in the positive rational model**. In the coordinate \(X\) of one outer, with partner \(Z\) and common middle \(Y=XZ/P\), the three fibers have preimages \(\{0,Q-1\}\), \(\{\infty,P/(Q-P)\}\), and \(\{-1,P\}\), counting a double point twice and treating division by zero projectively. Up to the deck swap, choose the zero at \(X=0\). Interpolation from one pole and one preimage of \(-1\) gives at most four unordered pairs:
\[
 (X,Z),\quad(-X/P,-Z/P),\quad
 \left(\frac{Y(Z+1)}{Z-Y},\frac{Y(X+1)}{X-Y}\right),\quad
 \left(\frac{Y-X}{X+1},\frac{Y-Z}{Z+1}\right).
\]
For example the third representative is \(- (a+1)X/(aX-1)\) and the fourth is \((1-aP)X/(P(aX-1))\); the remaining representative of each pair is obtained by the deck swap. The second pair is negative, the third positive only when \(Y<\min(X,Z)\), and the fourth positive only when \(Y>\max(X,Z)\). Thus at any physical solution at most two different pairs are positive; duplicate fiber choices do not increase the count. Three distinct positive pairs with a common physical middle cannot all agree identically in a flat profile. The contradiction gives the four-root upper bound on the number of physical realizations, with no numerical-height or center-degree loss. This condition is not known to be forced by scalar failure.

Why shared middles matter: on the additive comparison parabola \(g(x)=(x,x^2)\), private middle elimination yields the same Möbius family after a birational change of the two output parameters. The additive outputs \(s=x-y+z,\ t=x^2-y^2+z^2\) give \(z=(s x-(t+s^2)/2)/(x-s)\), agreeing with the displayed Shifts map for \(s=P/(Q-P), t=2s(Q-1)-s^2\) on the open chart. Shared middles impose sums \(G_i+G_j-s\) there instead of products \(G_iG_j/P\). Thus a black-box argument using only the private-middle projective maps would discard the needed arithmetic. The parabola is not a physical Shifts counterexample.

## Two shared pairs can still have infinitely many positive realizations

In a chain of five outer slots \((Z,X,U,G,G')\) use the four middles \((Y,L_1,L_2,Y)\), reusing the first middle at the last link. For a rational \(t\) near \(201/100\) put
\[
 X=t,\quad Z=(11t-1)/(9t-11),\quad U=61/27-t,\quad
 G=28t/(27t-33),\quad G'=28Z/(27Z-33),\quad
 Y=5XZ/3,\quad L_1=27XU/88,\quad L_2=135UG/224.
\]
Substitution along the four links gives the constant \((P,Q)\)-pairs
\((3/5,12/11),(88/27,88/27),(224/135,88/27),(7/15,11/12)\).
At \(t=201/100\) all eight raw coordinates and their translates by 1 are positive and pairwise distinct; Wolfram checked the exact outputs and all 16 distinctions at that rational parameter. All eight functions are nonconstant, so from an open neighborhood infinitely many rational parameters supply arbitrarily many such realizations in a common physical row, avoiding equality with any previously used raw endpoint by discarding finitely many parameters per step. One pair of centers suffices. This proves the three-pair threshold is sharp for this certificate. Finally for any valid linked system with three uses by different outer pairs of one shared middle, the \(\le4\) reconstruction bound implies an open profile collision probability \(\le4p^d\), where \(d\) is the number of distinct independent physical slots (one for a reused middle) and their maximal atoms are at most \(p\). This is a joint output estimate, not the original scalar test.
