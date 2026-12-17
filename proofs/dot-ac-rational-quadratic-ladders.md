# Rational quadratic ladders contain multiplicatively independent samples

This is a rational-specific positive case, not a way to force ladders
in unrestricted Shifts or Slopes.

Let λ,μ be distinct real roots of an irreducible rational quadratic,
both nonzero and with |λ|≠|μ|. Fix m. For any nonzero rational sequence
f_n satisfying that recurrence (integer indices, wherever specified,
and extended by the invertible recurrence), from any M distinct
indices with f_n>0 one can select ≫_(m,λ,μ) M values whose m-fold
products agree only by equality of the index multisets, for large M.
Constants do not depend on the rational initial values or the
spacing of indices. In particular uniform sampling has product
energy O_(m,λ,μ)(M^(−m)). A same-size family in any single
multiplicative coordinate of the affine configurations suffices for
its joint bound at this m when M≥N^(2ρ+ε).

Write f_n=Aλ^n+Bμ^n. Neither coefficient is zero: a nonzero pure
eigenmode would give an irrational ratio of two consecutive nonzero
rational terms. Choose a sufficiently small ε>0 depending on m
and the roots. Apart from O_(m,λ,μ)(1) consecutive integers around
the crossover, one term dominates with the absolute ratio of the
other to it ≤ε. This follows because log of that ratio changes by
the fixed nonzero step log|λ/μ|. One of the two tails then accounts
for at least half the retained indices. On that tail let θ denote
the dominant root, C its coefficient, and write
  log f_n=log|C|+n log|θ|+g_n,
  g_n=log(1+z_n),  z_n=(other coefficient/C)(other root/θ)^n.
This is valid at sampled indices since the leading term has the
sign of the positive total and |z_n|≤ε<1/2.

No root has absolute value one, since a real root ±1 would be
rational. Make ε so small that 4mε<|log|θ|| for either possible
dominant root. In any equality of two m-products, taking logs
now forces their sums of integer indices to agree, because the
total correction is at most 4mε. Thin the indices on the chosen
tail by taking one residue class modulo a fixed large integer
s so consecutive selected absolute errors |z_n|, in decreasing
order, differ by a factor at most 1/(16m). All z_n are nonzero.
The largest remaining error in any nonempty signed multiset
difference of the samples cannot cancel: its |g_n|≥|z_n|/2
whereas the other at most 2m terms have total magnitude at most
2(2m)|z_n|/(16m)=|z_n|/4, using |g_n|≤2|z_n|.
This forces equality of the multisets. The selection retains
a fixed positive fraction of the original indices. The same
argument also ensures distinct retained values for large samples,
since a one-term equality can be padded to an m-product equality.

For example rational Fibonacci ladders cannot mimic the exact
small product supports of pure real golden-ratio eigenlengths,
even with arbitrary rational starting approximations. The
argument proves no selection theorem for general center graphs.
