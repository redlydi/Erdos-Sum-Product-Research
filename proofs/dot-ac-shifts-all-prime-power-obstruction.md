# Entire dense Shifts configurations invisible to fixed power moduli

For each fixed integer d≥2 there are genuine rational full Shifts inputs
with B=4d+2 in which both normalized coordinates of every label are
d-th powers. They fail the projected collision test in
Q × (Q_{>0}*/Q_{>0}^{*d})² at all fixed moments with 2ρm>1, for every
projected law, yet satisfy the original unprojected (AC) at every fixed
moment. Replacing d by a least common multiple makes the same statement
for any fixed finite list of moduli. This is not a counterexample to AC.

Let T=N^(4d) and let q be primes in (N⁴/2,N⁴], so q^d≤T. For each q
take raw pairs (a/q^d, (a+q^d)/q^d) for integers
2q^d<a<3q^d, q∤a. The shift is 1, all left endpoints are in (2,3) and
all right endpoints in (3,4). The reduced denominators are q^d on both
sides, so all physical endpoints are distinct. Assign factors a and
a+q^d from the integer centers 1,…,4T; both normalized endpoints
are q^(−d). The [prime number theorem](https://dlmf.nist.gov/27.2) gives
≫N⁴/log N choices of q, each supporting ≫_d T physical pairs.
Thus there are enough pairs to choose exactly 4TN³, retaining at least
one for each prime used.

Copy this retained prototype N times, scaling both raw endpoints and
its centers by H+i in row i=1,…,N. Exclude the finitely many H making
a cross-row raw endpoint equality, and choose a positive integer H
among the others. As in the [one-row argument](dot-ac-one-row-equivalence.md)
the shifts H+i are nonzero and distinct and all physical endpoints are
globally distinct. There are at most b=4NT≤N^(4d+2) assigned centers,
and each row carries exactly bN² edges. The repeated copies have the same
normalized endpoint labels, so quotienting both normalized coordinates
by d-th powers leaves only the arithmetic progression of shifts.
The support of its m-fold sums has at most m(N−1)+1 points, giving
energy at least 1/(m(N−1)+1) under every projected law.

By contrast on one row choose one edge per q and sample uniformly.
Equality of normalized endpoint products, by unique prime
factorization, forces the q multisets to coincide. With P≫N⁴/log N
different primes, this gives E_m≤m!/P^m<N^(−2ρm) at each fixed m
and sufficiently large N. Thus even simultaneous access to all primes
modulo a predetermined power cannot ensure useful energy information
for all dense configurations. In particular with d=2 the single
mixed scalar uv³ is always an eighth power; for that scalar obstruction
B=10 suffices.
