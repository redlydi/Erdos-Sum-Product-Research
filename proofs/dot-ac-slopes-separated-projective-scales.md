# Arbitrary Slopes fibers with separated projective scales

Fix the rational Slopes configuration and ρ from [the exact test](https://github.com/redlydi/Erdos-Sum-Product-Research/blob/979b66e2/proofs/affine-collision-test.md#sufficient-arithmetic-statement).
Every fiber may be arbitrary, with the original N² points; no height bound
or common point parameters are needed. The following proves (AC) for every
fixed m in the stated cases, but not for unrestricted slopes.

Suppose M≥N^β slopes have distinct levels of T(r) for a single invertible
Möbius map T(r)=(a+br)/(c+dr), at one place, using either v_p (coefficients
in Q_p) or floor(log₂|·|) (coefficients in R). Remove zeroes or poles, at
most two slopes. If β>4ρ+ρ/(1−ρ/2), this family satisfies (AC). More generally use
s fixed places and an invertible map at each place, chosen for the given
configuration; distinct joint signatures suffice if β>4sρ+ρ/(1−ρ/2). These are
fixed-m assertions uniform in coefficients and primes, as well as fibers.
In particular arbitrary fibers over N distinct integral powers of a fixed
rational base >1 satisfy (AC): some prime valuation of the base is nonzero.

## Finite-anchor extraction

Restrict to one slope per signature and choose a uniform slope from these
M slopes, then a point uniformly from its fiber P_r. If this law already
has E_m<N^(−2ρm), stop. Write H=2m and signs + on the first m slots, − on
the last m. For a finite set T of directions write
K_T=H(⋃_{r in T}(P_r−P_r)), the H-fold Minkowski sum, and K_empty={0}.
Write κ_r(T) for the largest fraction of P_r in any translate of K_T.
It lies in [N^(−2),1].

Fix an ordered slope tuple with k distinct directions. Slope products must
balance; otherwise the conditional joint energy is zero. In any chosen
order r_1,…,r_k of distinct directions, the conditional additive probability
is at most ∏_i κ_{r_i}({r_1,…,r_{i−1}}). To see this, the contribution of
the earlier blocks lies in a fixed translate of K_{earlier}: subtract a
fixed point per earlier fiber from every signed earlier point. Thus a
necessary condition on the last block alone is that its signed sum lies
in a translate of K_{earlier}. Upon conditioning on all but one draw of
this last block its probability is at most κ for the last line. Now for
each fixed allowed last block the remaining blocks must hit one particular
target; the preceding argument is uniform in that target. Iterate.

Let score be the maximum, over the orders, of the sum of −log_N κ. Those
tuples with score above Hρ+log_N 2 contribute at most N^(−Hρ)/2 to energy.
There are therefore at least M^H N^(−Hρ)/2 slope-balanced tuples of score
at most that threshold. Choose a constant λ with ρ<λ<2 and
β>4sρ+ρ/(1−ρ/λ). This is possible by the stated strict threshold.

In each low-score tuple greedily append a direction r to T whenever
κ_r(T)<N^(−λ). At termination j=|T|≤(Hρ+log_N 2)/λ because each append
costs more than λ in a prefix of some order. All nonanchors have
κ_r(T)≥N^(−λ). Fix k,j and then one T that occurs on
Ω_m(M^(H−j)N^(−Hρ)) tuples. If U is the set of nonanchors with this
property, at most O_m(|U|^(k−j)) tuples can use T, by the number of ordered
repetition patterns. Writing β_N=log_N M≥β, the lower bound is polynomial,
so k>j, and
|U|≥N^(β_N−ρ/(1−ρ/λ)−o(1)).
Every r in U has two distinct actual points in a common K_T translate
(since λ<2). Their nonzero difference vector w_r is a signed sum of at
most 4H points of the fixed j anchor layers. It has direction (1,r).

## Pull separated scales back to actual anchor points

At each place write T(r)=ℓ₂(w_r)/ℓ₁(w_r) with the two linear forms given by
the map coefficients. They do not vanish on the retained slopes. Thus a
signature of r is a difference of signatures of its two vectors of scalar
evaluations, with at most a factor 2 ambiguity per real place from floor.
There are ≥sqrt(|U|/2^s) distinct joint signatures on one side and hence
≥(|U|/2^s)^(1/(2s)) distinct levels for some single linear form at one
place. Retain one per level and a residue class of levels modulo a
constant gap L depending on m. Distinct p-adic depths so separated have no
nonzero integer relation with coefficients in [−m,m]: the valuation of
the least-depth term remains the unique minimum, because
v_p(c)≤log₂ m for 0<|c|≤m. At a real place, the term of largest level
dominates the others in absolute value if L is large enough, by the
geometric series bound. Call the resulting number of values n_0.

For each anchor, choose a maximal subset of the scalar images with no
nonzero integer relation of coefficient size at most m. Every scalar value
on that anchor is a linear combination of its chosen values with
denominator dividing m! and numerator coefficients bounded by m·m!, by
maximality (including chosen points themselves). If d is the sum of the
sizes of these bases, each of the n_0 selected values therefore has such
an expansion in the union of the bases with coefficients bounded in
numerator by O_m(1), after multiplication by m!. The (m+1)^n_0 combinations
with coefficients 0,…,m are all distinct but have at most (C_m n_0)^d
possible coefficient vectors. Hence d≫_m n_0/log(2n_0). One fixed anchor
contains at least N^((β−ρ/(1−ρ/λ))/(2s)−o(1)) selected actual points
(use one preimage per scalar). This exponent exceeds 2ρ. On these points
equality of two m-fold vector sums forces equality of the projected
multisets, so the uniform law has E_m≤m!/|support|^m<N^(−2ρm).
The slope products on that anchor agree automatically.

In the statements above use the exact threshold β>4sρ+ρ/(1−ρ/2);
the tiny excess over (4s+1)ρ comes from the actual point mass N^(−2).
The original multiplicative coordinate is never replaced by T(r);
the map is used only after the finite-anchor argument. No conclusion
about arbitrary directions with few separated scales at every chosen
fixed family of places follows.
