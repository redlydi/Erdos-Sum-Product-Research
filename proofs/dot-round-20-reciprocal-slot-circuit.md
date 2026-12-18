# Reciprocal boundary excludes the three-known-slot rotation circuit (XX)

**PROVEN.** Every minimal four-slot packet in the common-order straight two-shore charts (more generally, the four share the same invertible monomial matrix before signing) has fixed-known-name index cost at most F times the XVIII subpower factor. This improves the previous F² for a three-character circuit. With nonexceptional packet sizes at most four, the two-shore moment achieves the mixed threshold of XVIII with F^{-2} in place of F^{-3/2}. This is not a reduction of arbitrary physical configurations to these charts or arities.

## Geometric statement

Number rows cyclically modulo 3. Use three smooth positive ordered-bin curves E_i of [XVIII](dot-round-18-two-shore-three-slot-determinant.md). Write the known factors as follows:
* At slot 1 use U=1/x, V=1/(1+x).
* At slot 2 use X,Y any two fixed invertible-matrix monomials of x,1+x.
* At slot 3 use B=x^e, C=(1+x)^e, with either e=+1 or e=-1.

For u=0,1,2 define H_u as the determinant with rows
\[
  (1,\quad L_k U_{k+u}X_{k-u}B_k,\quad M_k V_{k+u}Y_{k-u}C_k).
\]
Here L_k,M_k are any fixed **positive** real numbers (all 1 in the four-slot application). Let Z be the common vanishing locus on the finite nonzero torus. Its projection to E_1 × E_2 is not Zariski dense. All degrees in the proof are bounded in terms of the fixed menu.

Suppose a component has dominant projection. For all but finitely many second points, its fiber projects densely onto E_1: the constructible image contains a nonempty Zariski open of E_1 × E_2. Fix such a generic **real positive** point on E_2, hence fixed positive X_k,Y_k; below we may avoid finitely many further equalities. There is a curve in the fiber with dominant projection to E_1 (if necessary intersect with general hyperplanes). Its smooth projective model has a point above the boundary of E_1 with raw legs (zero, minus one, infinity) in that order. Write t for the reciprocal of the infinite leg; it can have any positive order m on this branch. At this boundary the leading entries of U,V are
\[
 (-1/(Pt),-1,t),q\quad (1,1/(Qt),t)
\]
where P,Q are the positive bin norms at slot 1. This follows directly by taking the products of raw legs and of one plus the raw legs. If slot 3 has finite nonzero x and 1+x in each leg at the limit, the first determinant has a unique lowest-order term (U's pole and V's pole occur in different rows); this is impossible. Otherwise slot 3 is at one of its six boundary permutations. Set z to the reciprocal of its infinite leg, and y=ord(z)/m>0. The valuation pairs of raw x,1+x in its three rows are ym times a permutation h of a=(1,0), b=(0,1), c=(-1,-1). The corresponding bin norms are denoted p,q>0.

Here is the complete small lower-envelope test. For each of the six ordered pairs (r,s) of distinct rows, term sign equals the sign of (r,s,remaining) up to a common sign. Put d=(a,b,c). Its order divided by m is
\[
 -d_{r+u,1}-d_{s+u,2}+e y(h_{r,1}+h_{s,2}).
\]
For **each** u the minimum must be attained twice. If h is a cyclic permutation of (a,b,c), this never happens simultaneously. If h is a cyclic permutation of (a,c,b), the simultaneous necessary range is y≥2 for e=+1, and y=1 for e=-1. This table is an exact six-term comparison: in [the reproducible certificate](../experiments/reciprocal-slot-circuit.py), all intersections of the six affine functions are enumerated, checking points, intervening intervals, and the final ray. A cyclic shift of h can be absorbed by reindexing all rows and replacing u by a translate; X,Y and L,M can undergo fixed cyclic relabelings as well. Thus in the remaining tests take h=(a,c,b).

First write the initial equations when L=M=1. For e=+1, if y>2 the u=0 leading equation is X_1Y_0+X_2Y_1/Q=0, impossible. At y=2 let w be the nonzero leading ratio z/t² (a priori complex). For u=0 and u=1 respectively, after clearing the leading denominators,
\[
 w p X_0Y_1/(PQ)+X_1Y_0+X_2Y_1/Q=0,qquad
 w X_1Y_2=P X_0Y_2+Q X_1Y_0.
\]
The two equations force opposite real signs of w. General positive L,M only multiply each summand by its positive row weight L_r M_s, so both impossibilities persist.

For e=-1, at y=1 put w=lead(z/t). The first two initial equations give
\[
   w^2=(Q/q)Y_2/Y_1=(PQ/(pq))X_2Y_1/(X_1Y_2).
\]
For general L,M each of the two ratios is multiplied by a fixed positive scalar. Thus (X_1/Y_1²)/(X_2/Y_2²) must equal a specified constant depending only on the bins and multipliers, not on the variable E_2 point. This ratio is nonconstant: if identically constant its three cyclic translates multiply to 1, positivity makes that constant 1, and the three values of X/Y² would coincide generically. But X/Y² is a nonzero-exponent monomial since the two matrix rows are independent, and its three values differ generically by the [pole argument](dot-round-18-nonlinear-center-three-slot-charts.md). We chose the second point to avoid the finitely many exceptional values (for all cyclic relabelings and boundary choices). This concludes the contradiction and proves nondominance.

Consequently physical tuples in Z cost at most O(F) for three fixed known names **provided that**, with first and second fixed at a physical solution, their aggregate with L,M is not jointly constant across rows. The projected closure is a bounded-degree union of points and curves. Each nonvertical curve has O(1) fibers over the first coordinate, so contributes O(F) index pairs; each of the O(1) vertical curves contributes O(F) as well, since E_2 carries O(F) admissible ordered points. For each actual admissible pair the u=0 determinant is a nonzero function of E_3: apply the [positive permutation lemma allowing ties](dot-round-19-packet-coloop-recovery.md) to the non-jointly-constant fixed aggregate and a generic positive second triple on E_3, where B,C,C/B each have three distinct entries. Its zeros are bounded in number. This argument makes no independence assumption on the actual physical branch orders and does not count candidate points on boundary components.

## Counting the actual circuit and higher-packet consequence

For a minimal four-slot packet choose as missing a slot of majority sign (any in a 2:2 tie). Undo its common matrix, so after isolating it each known pair is (x^e,(1+x)^e) with e minus the ratio of its sign to the missing sign. At least one known sign is e=-1. Use it as slot 1 and order the others freely. Specialize **only the known names** as in [XIX](dot-round-19-packet-rotation-codimension.md), including in the preserved truth table all three cyclically shifted determinant tests for every candidate index/ordering. The missing numerical coefficients never enter this specialization. For the three known rotation characters, rank ≥3 is impossible by XIX; ranks ≤1 already cost at most F times the two-unit factor; a rank-two coloop costs the same by [XIX](dot-round-19-packet-coloop-recovery.md). In the remaining rank-two case the three lines are nonzero and distinct. The vector space V of shifts has dimension two. Since W=V+<111> cannot be three-dimensional by XIX, it equals V and contains 111. The check vector for V has three nonzero entries summing to zero modulo three, so is a scalar multiple of 111. In particular shifts (u,-u,0) are available in the orientation transferred from the physical packet. Their three zero determinants transfer back to the actual known bins, not just the specialized models. Proper-subset minimality supplies non-joint-constancy for the aggregate of slots 1,2. Our geometric statement gives O(F) actual tuples in this case. As in XIX they determine the missing legs (up to bounded orientation choices), hence at most T missing block names. Over four-slot packets the cost is O(T J³ F) times the subpower factor; counting full names first remains available as well. With H=max(J,sqrt(JTF)) this cost is ≤O(H⁴) times that factor. Apply the earlier bounds for pairs, triples, exceptions and partitions to get the claimed restricted mixed threshold.

For higher minimal packets there is also a **conditional rank shaving step**. In the fixed-known specialization suppose deletion of three known slots drops rank r by two, and an attainable shift on just these three slots is (1,-1,0) in physical orientation and zero on all other known slots. Assume their matrices after missing inversion have, in that order, the forms of slots 1,2,3 in the geometric statement. Enumerate the other known actual slots and orders for at most F^{r-2} times the XIX fixed-field factor by choosing a basis for their character span. Their positive products are L_k,M_k. The relative shift retains them unchanged in all three tests. Minimality guarantees the needed aggregate condition at every physical pair. We get O(F^{r-1}) times the same subpower factor for all known slots, rather than F^r. Neither the indicated rank drop nor the supported rotation is automatic in larger packets. No unrestricted estimate for nonlinear charts without these sign/matrix conditions is asserted.
