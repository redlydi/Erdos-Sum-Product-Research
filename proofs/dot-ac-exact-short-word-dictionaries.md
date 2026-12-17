# Exact short-word dictionaries from true mixed collision failure

Fix m≥2. Write the abelian label group additively, including rational
multiplicative coordinates when desired. For a finite set S let E=e_m(S)
be its optimized iid energy, and set R=binom(2m,2) E^(−1/m).
A balanced equality here has m positive and m negative slots.

**Lemma.** A subset Λ of S with no balanced equality on 2m pairwise
distinct labels has |Λ|≤R. Consequently a maximal such Λ is an exact
dictionary: every outside label is a sum of m anchors minus m−1 anchors,
all 2m−1 anchors distinct. If a separate hereditary admissibility
condition is imposed on Λ, the same statement applies to any outside
label that can be added while preserving admissibility.

**Proof.** On the compact dual of the finitely generated group spanned
by the labels use probability Haar measure. For nonnegative weights
a_v on Λ put F=∑ a_v χ_v and I=∫|F|^(2m).
Orthogonality counts balanced tuples with nonnegative weights.
Every contributing tuple repeats at least one pair of its slots.
For fixed opposite-sign slots forced equal, their contribution is
(∑a_v²)∫|F|^(2m−2). For a same-sign pair use
|∑a_v²χ_(±2v)|≤∑a_v² and the same bound after taking absolute values
inside the integral. The union bound and Hölder give
I≤binom(2m,2)(∑a_v²) I^(1−1/m). For the uniform law on Λ this yields
E≤(binom(2m,2)/|Λ|)^m. By maximality, adding an admissible outside label
creates an all-distinct balanced equality involving that label once.
Reverse its signs if necessary and solve for it. ∎

## Slopes: one actual anchor point per slope

Impose admissibility that each slope occurs at most once in the
dictionary. At most R slopes are then represented. Every point on
every other slope is addable, so its full triple has an exact signed
representation in the same R anchors. In particular for every other
slope r there are N² distinct words w (with coefficients −1,0,1 and
the specified numbers of each sign) satisfying
∏ r_j^(w_j)=r, ∑ w_j(y_j−r x_j)=t_r,
and taking distinct values of ∑w_j x_j. Remove the entire anchor fibers
and repeat; the surviving label sets only have larger optimized energy.
After k passes at most kR slopes have been lost, and every surviving
point has k such representations from disjoint sets of anchor slopes.

## Shifts: exact normalized pair dictionaries in a row

In any fixed row work with physical edges and impose that their
normalized left coordinates are distinct and their normalized right
coordinates are distinct in the chosen dictionary. This ensures
injective normalized pair labels on the dictionary. One normalized
value on either side occurs on at most b physical edges: specifying its
covering index determines its raw endpoint, and the endpoints are
distinct. Thus after deleting at most 2bR physical edges that share
an anchor coordinate on the respective side, every survivor can be
added to the dictionary and has an exact signed representation in its
normalized pair coordinates. Repeat after deleting these edges. After
k rounds at most 2kbR edges are lost; every survivor has k representations
with the dictionaries disjoint on each respective normalized coordinate.
This conclusion is about normalized products only: multiplying back
raw endpoints requires knowledge of the centers and cannot be done
by treating them as constant.

## Local separation consequence

For each label s choose a homomorphism π_s and a safe set V_s with
π_s(s) not in mV_s−(m−1)V_s. Draw an arc s→t, t≠s, when π_s(t) is
outside V_s. Every vertex of an all-distinct balanced collision has an
out-neighbor within that collision, by solving for its own label
and applying its own π_s. The collision therefore induces a directed
cycle of length at most 2m. An induced acyclic set has size at most R;
in particular ∑_s 1/(1+d_out(s))≤R, by uniformly ordering all labels and
retaining s if it precedes all its out-neighbors. All arcs in the
retained set increase, so it is acyclic.

Under true AC failure R≤binom(2m,2)N^(2ρ). These dictionaries use
individual actual label triples, not full fibers and not only marginal
collisions. They do not prove AC: for large m the number of short
words may exceed the number of points, and no arithmetic constraint
on centers or rank sufficient to finish the proof follows here.
