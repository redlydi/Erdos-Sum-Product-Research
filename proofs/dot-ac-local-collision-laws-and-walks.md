# Locally controlled collision laws and synchronized Shifts walks

These are consequences of true all-law failure in the original mixed
coordinates. The resulting laws are conditioned or correlated laws,
not the iid law required by (AC). No claim of full AC is made.

Let U be a finite set of actual physical labels or edges, with possible
duplicate normalized labels. Set d=2m and let C contain exactly the
ordered true collisions on U. Write e for the optimum iid energy on U.
Assume e≥N^(−ρd). The
[exact Fourier variational identity](dot-ac-exact-fourier-cost.md)
generalizes directly from rational sums to this finite collision set.

## Prescribed marginals and local control can be combined

Fix any physical law λ, restricting to its positive support. There
is a Gibbs law Q on C all of whose coordinate marginals are λ.
Indeed minimize log ∑_(v in C) exp(∑_i θ_(v_i)) − d〈λ,θ〉.
Normalize max θ=0. Constant tuples make the logarithmic term
nonnegative, so the objective is ≥d min λ (−min θ), which proves
coercivity and existence. At a minimizer the gradient sets the
average slot marginal to λ; transitive slot symmetries imply all
marginals equal λ. Write μ proportional to exp θ; then
Q is μ^d conditioned on C. The iid lower bound on the partition sum
and Gibbs variational formula give H(Q)≥dH(λ)+log e, i.e.
D(Q||λ^d)≤ρd log N.

For any k designated slots, the orbit of their index subset under
the transitive symmetry group covers each slot equally. Shearer's
inequality therefore gives D(Q_I||λ^k)≤ρk log N, even when the
chosen slots do not lie in the same half. There is also pointwise
local control, up to removing negligible physical mass. For any iid
μ with Fourier transform of its pushed-forward true labels, and any
event F in k physical slots, Fourier orthogonality and Hölder give
  Pr_μ(F and C) ≤ μ^k(F) E_m(μ)^((d−k)/d).
The constrained Fourier integrand for the k slots is bounded by
μ^k(F) in modulus and the other factors have modulus
|μ̂|^(d−k). This accounts for actual physical edges, even when
their normalized label vectors coincide.

For the Gibbs μ above, discard H={e':μ(e')>T λ(e')} from U.
Its λ-mass is ≤1/T; with Q probability ≥1−d/T no slot is in H.
For each F restricted to remaining edges in its k slots,
  Q(F)≤N^(ρk) T^k λ^k(F).
Taking T=log N gives simultaneous exact marginals before the
negligible deletion and local likelihood domination on the good
set. In particular any mandatory k-slot configuration whose
independent λ-probability is o(N^(−ρk−ε)) cannot account for
these collision tuples. This requires an actual geometric event,
not a bound on the probability of a surrogate collision.

## A synchronized product graph walk

Now consider one Shifts row, on its two copies of the named centers.
With d=2m take its d-fold bipartite graph, but retain only tuples of
physical edges with a true normalized collision. Give those edges
weights Q as above. Make a stationary alternating walk W of length
l on this weighted product graph, starting from the appropriate
side's Q center marginal, with transition weights the conditional
edge weights at the current center. Every edge layer is a true
collision and has distribution Q. Let P be the corresponding
ordinary physical walk with edge weights λ. Let I_E=D(Q||λ^d)
and I_L,I_R be the total correlations of the left and right center
tuples under Q relative to the products of the physical center
marginals. Because the weight of a complete path is the product
of its edge weights divided by the product of its interior
vertex weights, the exact relative entropy is
  D(W||P^d)=l I_E−n_L I_L−n_R I_R,
where n_L+n_R=l−1 with the two counts given by the starting
orientation. The marginals on individual full paths are not
assumed to equal P: only their individual edge layers are λ.
For any k designated trajectories, by the same orbit version
of Shearer's inequality, their joint divergence from P^k is
at most (k/d)D(W||P^d)≤ρkl log N. This is a true simultaneous
walk law, not independent path counting.

For uniform physical λ on M=bN² edges, there is also a fixed
common boundary of high path entropy. With start on L, set
a_L=floor(l/2)+1, a_R=ceil(l/2) for the numbers of vertices on
the two sides including both endpoints. Let H_L,H_R be the
entropies of the single physical center marginals and
Δ_s=log b−H_s+I_s/d≥0. Denote the two tuple endpoints by head
and tail. Subtract their joint entropy from the full path
entropy to obtain
  H(W | head,tail)/d
  ≥ (2−ρ)l log N−log b
     + a_L Δ_L+a_R Δ_R+I(head;tail)/d.
The endpoint identity follows from the same product-of-weights
formula: H(W)=lH(Q)−n_L H(Q_L)−n_R H(Q_R).
Each full edge layer remains physically uniform before
conditioning, so removing padding of physical frequency η on
any slot/layer loses at most dlη in total. Alternatively choose
λ afresh on a dense retained physical subgraph; the same
calculation replaces log(bN²) by its log edge count.

At least one fixed pair of endpoint tuples gives the stated
conditional path entropy; Shearer's inequality on projections
to k trajectories also bounds the geometric mean of their
support sizes from below at that boundary. The open step is a
matching upper count for genuinely synchronized bounded-center
walks with fixed boundary. Mere determinacy of the last path
from all others loses only a 1/d proportion and does not
contradict these bounds at arbitrarily large fixed m.

## First select genuine good paths with the same two centers

A stronger variant avoids paying to make the individual paths
nondegenerate. In a dense physical row, use the
[good-walk construction](dot-ac-shifts-short-additive-relation-ratios.md#good-walks):
from one core vertex there are ≫_l N^(2l) good paths of fixed
length l, and over at most 2b terminals. Fix a terminal supporting
≫_l N^(2l)/b paths. Before any energy optimization or conditioning,
one can keep any chosen subset of these actual good paths.
Their start and end vertices are now identical across all slots,
not just fixed per slot. Each path gives the sequence of its l
true normalized edge labels. This assignment is injective for the
fixed start (its next outgoing normalized endpoint determines the
physical edge at the current vertex).

If a single row fails at threshold N^(−2ρm), its full label set
S has optimized energy e≥N^(−2ρm). In the coordinatewise
additive/multiplicative group, the
[exact product formula](dot-ac-one-row-equivalence.md#product-formula-for-optimized-energy)
gives e_m(S^l)=e^l, including for correlated laws across the l
edge steps of one path. Restricting to the sequence set of the
fixed-boundary good paths can only increase the optimum. Apply
the prescribed-marginals Gibbs construction to that set with
any chosen physical law λ on paths, for example uniform. This
gives a joint law on 2m entirely good actual paths, with the
chosen law in each slot separately, the same actual start and
end across every slot, and a true normalized collision at every
step. The total relative entropy to λ^(2m) is at most
2ρml log N; the local entropy and trimmed pointwise conclusions
above hold with ρl in place of ρ. This construction removes no
extra mass for degeneration after conditioning.

What is still needed is an upper bound on the number, or an
incompatible arithmetic property, of these common-boundary
synchronized good paths. The endpoint equations for isolated
paths and the older single-terminal counts do not supply it.

## On-line cross-star collision probabilities

At a fixed core start, implement good-path selection by offering
exactly D≥cN² available good outgoing physical edges at each of
l steps, indexed by letters in [D]. Lists may depend on the whole
preceding path. The exponential-in-l exclusions for good prefixes
are a fixed constant here. Then D^l innovation strings give
distinct paths, and at least D^l/b arrive at one terminal
(use 2b if not starting in a fixed bipartition). Let λ be uniform
on all strings reaching this chosen terminal. Apply the previous
actual good-path Gibbs argument to λ. Under the resulting Q, an
array of d=2m paths has true collision at every step. Its innovation
array has
  D_KL(Q || Unif[D]^(dl)) ≤ dρl log N+d log(2b),
by the previous divergence bound and the cost of conditioning on
this terminal.

At a given step j, conditional on all past innovations under Q,
let η_j be the probability of actual cross-star collision when
the d next letters are instead sampled independently and
uniformly in their own current lists. These lists may belong to
different centers and may differ even at the same center.
Since the Q conditional law is supported on this collision event,
its divergence from independent innovations is at least
−log η_j. The chain rule gives
  sum_j E_Q[−log η_j] ≤ d(ρl log N+log(2b)).
In particular, for l chosen large compared with B/ε, a positive
fraction of layers and histories has η_j≥N^(−d(ρ+ε)); the
fraction of bad ones is at most (ρ+B/l+o(1))/(ρ+ε).
Lists can exclude sparse padding on-line before constructing
any dictionaries. This reformulates the next arithmetic target
as a uniform opposing upper bound for genuine collisions
between current stars, rather than a bound on a one-marginal
or abstract center-count surrogate.

## A ratio-only path statistic loses all the needed information

A genuine dense rational row can have ratio-only path energy one
for any fixed boundary while its normalized mixed energy is tiny.
Take b=4N² named centers, split into 2N² distinct primes p_i and
2N² distinct larger primes q_j>2 max p_i, all of polynomial size.
Use every pair (i,j) as an edge, precisely bN² edges, with h=1,
  x=p_i/(q_j−p_i),  y=q_j/(q_j−p_i).
The raw left endpoints lie in (0,1), the right in (1,2), and
each side is distinct by uniqueness of the prime quotient q_j/p_i.
With assigned centers p_i,q_j, the normalized pair is diagonal
(1/(q_j−p_i),1/(q_j−p_i)). On one left star the distinct
denominators are ordinary integers of polynomial size; the
fixed-order divisor bound gives uniform energy N^(−2m+o(1)).
But along *every* center path the oriented product of the raw
ratios y/x telescopes, since every edge ratio is q_j/p_i.
It is determined purely by the two endpoint centers. A valid
upper estimate for true synchronized paths cannot be replaced
by an estimate only for that telescoping scalar.
