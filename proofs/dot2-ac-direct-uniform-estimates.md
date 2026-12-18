# Direct estimates for the canonical full uniform law

**Status:** new uniform moment bounds under explicit Slopes and Shifts
criteria, and a genuine failure of separate-projection reasoning. The
unrestricted rational AC and an independent Erdős–Szemerédi proof are
not obtained. Six GPT-6.2 Astra Ultra worked on the two original clauses,
terminal counts, packing, analytic estimates and independent audit.
No Codex, paid external API, new automations or Lean claims.

Setting: [original AC](https://github.com/redlydi/Erdos-Sum-Product-Research/blob/605e7a0d0697427c77049e6c28ab3d9982fe3093/proofs/affine-collision-test.md)
and [canonical-law theorem](https://github.com/redlydi/Erdos-Sum-Product-Research/blob/f0714c912586555e95f71ec02c09bb67a2d1a29c/proofs/dot2-ac-focused-uniform-law.md#5-main-result-the-universal-ac-has-canonical-uniform-laws).
Write \(U\) for the uniform law on all physical records, counting
multiplicity when values coincide. Work with fixed \(B,m\) as \(N\)
increases.

## 1. Slopes: direct single-place estimates for the full law

For a prime \(p\), define
\[
\eta_p=\max_j\frac{\#\{r:v_p(r)=j\}}N.
\]
Without any hypothesis on rational intercepts, point heights or
spacing inside rows,
\[
 E_m(U)\ll_m \eta_p^{2m/5}.
\tag{1}
\]
In particular \(\eta_p\le N^{-5\rho-\epsilon}\) for even one prime
suffices for the exact AC exponent, at every fixed moment. This is
a direct estimate on the **full** uniform law, not a stronger
existential slope-separation theorem than the previous
[projective-scale criteria](https://github.com/redlydi/Erdos-Sum-Product-Research/blob/fced0d38ef1a170fb7d1a21eb3e11cc36e908263/proofs/dot-ac-slopes-separated-projective-scales.md).

**Proof.** In each of the \(2m\) signed slots independently choose
a uniform true row, then a uniform cloud of \(K\) of its \(N^2\)
points, then ultimately a uniform point in that cloud. This
procedure preserves the exact desired iid law. A \(K\)-point
p-adic trie has at most \(K-1\) different depths \(v_p(x-x')\);
the corresponding \(y\)-depths are obtained by adding \(v_p(r)\).
Before choosing each row/cloud, store the union \(D_X,D_Y\) of
the full footprints of all preceding clouds, including skipped
clouds, in the two coordinates. Skip a fresh cloud if
\(v_p(r)\in D_Y-D_X\). This has probability at most
\((2m)^2K^2\eta_p\), conditional on the past, regardless of
which cloud is chosen. If it is not skipped, color each branch
of its trie X if its \(x\)-depth is not in \(D_X\), and Y
otherwise (then its \(y\)-depth is not in \(D_Y\)).

Instead of partitioning into monochromatic cliques, draw two
random cliques in each unskipped cloud. The random X-clique is
formed by keeping all children at an X branch and one child
chosen proportionally to its number of leaves at a Y branch;
recurse in every kept child. For the random Y-clique interchange
the roles. For a leaf \(z\), let \(A(z),B(z)\) be its respective
inclusion probabilities. Then \(A(z)B(z)=1/K\): exactly one
of the two processes uses the child-size ratio at each branch,
and the product telescopes. Every pair in an X-clique separates
at an X branch, and analogously for Y.

Fix all cloud data and the draws at skipped slots. Across X
cliques in the unskipped slots the \(x\)-difference depth sets
are pairwise disjoint; two different tuples in their product
cannot give the same signed \(x\)-sum, since there would be a
unique minimum valuation among the nonzero differences. Likewise
a product of Y cliques contains at most one tuple for a given
signed \(y\)-sum. Writing \(\mathcal F\) for the actual joint
solutions on these unskipped slots and \(g\) for the number
of unskipped slots, averaging the two clique products gives
\[
 \sum_{z\in\mathcal F}\prod_i A_i(z_i)\le1,\qquad
 \sum_{z\in\mathcal F}\prod_i B_i(z_i)\le1.
\]
By Cauchy–Schwarz, \(|\mathcal F|K^{-g/2}\le1\). With
independent uniform points the conditional collision probability
is at most \(K^{-g/2}\), ignoring the slope-product test.
A skipped slot contributes 1, so iterated conditioning bounds
\(E_m(U)\) by
\[
 [K^{-1/2}+(2m)^2K^2\eta_p]^{2m}.
\]
Take \(K\asymp\eta_p^{-2/5}\), allowed because \(\eta_p\ge1/N\),
and handle bounded \(K\) by the same inequality. For \(m\)
unsigned slots the identical argument bounds the largest
terminal atom by \(C_m\eta_p^{m/5}\). The squared improvement
for \(E_m\) uses all \(2m\) signed slots.

**Combination with slope products.** Write \(W=K^{-g/2}\)
as a function of row names and auxiliary clouds, and let \(A\)
be the equal slope-product event, which depends only on the
names. For any fixed \(t\ge1\),
\(E_m(U)\le \mathbb{E}[1_AW]\le
 E_m(U_r)^{1-1/t}(\mathbb E W^t)^{1/t}\),
where \(U_r\) is the uniform law on slope values. Repeat the
conditional skip bound with \(K^{-t/2}\) in place of
\(K^{-1/2}\) and optimize \(K\asymp\eta_p^{-2/(t+4)}\) to obtain
\[
 E_m(U)\ll_{m,t} E_m(U_r)^{1-1/t}\eta_p^{2m/(t+4)}.
\]
For \(t=2\) it gives \(E_m(U)\ll_m E_m(U_r)^{1/2}\eta_p^{m/3}\).
This mixes the two constraints even when neither alone gives
the desired power.

**Real place.** On a sorted \(K\)-cloud split each subtree
recursively at a largest adjacent gap \(g\). If two points
separate there, their distance has magnitude in \([g,Kg]\).
Use depth \(\log g\), translated by \(\log r\) on the other
axis, and replace the rule 'depth not in prior footprint' by
distance greater than \(H=\log(4mK)\) from all prior centers.
Failure of both tests requires \(\log r\) within \(2H\) of
one of at most \((2m)^2K^2\) prior center differences. If
\(\kappa(w)\) is the largest fraction of slopes in a log-interval
of width \(w\), replace \(\eta_p\) in the bracket by
\(\kappa(4H)\). The resulting differences within a chosen
color are separated in magnitude by a factor exceeding \(2m\);
a unique largest one exceeds the sum of the rest, proving the
same injection. This result is valid also for real fibers.
The real bound is stated before optimizing \(K\), since the width
\(4H\) grows with \(K\).

**Raw single-place obstruction, not an AC counterexample.**
For \(N=2^d\), take private-support rational factors
\(q_j=(M_j+2)/M_j\) with \(M_j\) odd and \(M_j\gg d^2\).
Use the Chinese remainder theorem to avoid residues \(0,-2\)
modulo each previously used odd prime when choosing \(M_j\),
so numerators and denominators of the different factors have
disjoint prime supports. Their \(2^d\) subset products are
different, lie in a real log-interval of width \(O(1/d)\),
and at every prime some layer contains at least \(N/2\) slopes.
Nevertheless use all \(N^3\) distinct powers of integer base
\(N+2\) for the first coordinates (assign \(N^2\) to each row),
and \(y=rx\); the second coordinates are distinct for large
\(N\) because \(1\le r<2\). For any fixed \(m\), no carry in
the first coordinate gives \(E_m(U)\le m!N^{-3m}\) for large
\(N\). Failure of the raw diversity criterion is not failure
of the full uniform test. Extending to genuinely joint
multiple-place criteria remains open.

## 2. A true Slopes barrier to each two-coordinate projection

Take \(N=3k\) and three sectors with \(k\) rows each.
For \(1\le i\le k\), \(1\le j\le N^2\), use:
* A: \(x=iN^2+j,\ y=Q^i j,\ r=Q^i\), where \(Q=2^{N^2}\).
* B: swap \(x,y\) in a copy of A, so \(r=Q^{-i}\).
* C: distinct primes \(p_i\le N^2\), \(r=p_i\),
  \(x=iN^2+j,\ y=iH+p_i j\) for integer \(H>N^2\max p_i\)
  of polynomial order.
Common translations of each coordinate by sector make the
ranges disjoint and leave all its homogeneous collision counts
unchanged. All rows are genuine rational affine rows and their
slopes are distinct at large \(N\).
In A, equality in \(y\) has no base-\(Q\) carry at fixed \(m\);
the right row names must be among the first list's at most
\(m\) names, giving \(E_m\le(m/k)^m\). B is identical using
\(x\); in C prime products give \(E_m\le m!k^{-m}\). Fourier
Minkowski for the sector mixture gives \(E_m(U)\ll_m N^{-m}\).
In contrast the projection \((x,r)\) has at most \(O_m(N^4)\)
outputs of an \(m\)-word **within A** (sum of first coordinates
and sum of exponents). Hence its full uniform projected energy
is at least \(c_mN^{-4}\), using the event both words stay in A.
B gives the same conclusion for \((y,r)\). In C, the
\((x,y)\)-projection has a polynomial number \(O_m(N^8)\)
of outputs (use \(H=O(N^4)\) and \(k\le N\)), giving
\(c_mN^{-8}\) for the third projected law. Thus every natural
two-coordinate projection fails the AC threshold for
sufficiently large fixed \(m\), although the actual joint law
passes. Every row on its own is an AP and its best law has
energy \(\ge1/(mN^2)\). The fixture rules out a proof that
requires any one natural two-coordinate projection of the
**uniform law** to pass; it says nothing against joint methods.


**Projective-place stress test.** A second fixture shows why choosing
a different one-place coordinate system in §1 is not in itself a
general solution. Let \(N=2^{d+1}\). Half the slopes are all
subset products of the first \(d\) primes; choose another \(N/2\)
distinct integers in \([1,2N]\) outside that set. All slopes
are integers in \([1,H]\), with \(H=N^{O(\log\log N)}\).
For any real recentering \(a\), aside from the closest integer
slope, the magnitudes \(|r-a|\) range over a factor \(O(H)\)
(use separation by 1 when near the interval, and diameter \(H\)
when far). For any rational recentering and prime, negative
valuations of \(r-a\) are constant if they occur; otherwise
all depths are in \([0,\log_p H]\) except possibly one slope,
by divisibility of integer differences. Applying these facts
to numerator and denominator shows that any real or rational
one-place fractional linear change has, apart from at most two
rows, at most \(O(\log H)\) unit-width log levels or p-adic
integer levels. Thus the relevant maximal layer or log-window
mass cannot have a negative fixed power of \(N\), even allowing
the change of coordinates to depend on \(N\).

On the cube-product rows choose \(x=Q^i+j\) with very large
integer \(Q\), \(1\le j\le N^2\), and use disjoint output offsets
in \(y=rx+t_i\). Take the powers beyond the coordinate
ranges of the other half. On the other half choose \(x=iN^2+j\)
and \(y=rx+i(10N^4)\). These latter points lie in a box of
dimensions \(O(N^3),O(N^5)\) with pairwise disjoint output
intervals. So the full additive-plane uniform energy is
\(\gg_m N^{-8}\) by this half alone, and the full slope-product
energy is \(\gg_m (m+1)^{-d}\) by the cube half alone. Both
fail for sufficiently large fixed \(m\). Yet in the first
half equality of the \(x\)-sums fixes the row multiplicities
(no radix carry), and in the second half products of the
bounded integer slopes have at most \(N^{o_m(1)}\) ordered
factorizations. The two restricted laws have energy at most
\(N^{-m+o_m(1)}\), as does their true full uniform mixture.
This refutes necessity of these projection tests while
respecting all original hypotheses.

## 3. Shifts: sparse support even at arbitrary exponents

For each \(h\) separately, regard the joint multiplicative pair as a
free abelian lattice in any fixed basis for that row, after one
common translation of the valuations. The joint support of a
record is the set of its nonzero basis coordinates. Suppose every
actual record in every row has support of size at most
\(s_N=o(\log N)\), uniformly, with **no bounds on basis-element
heights, exponents, total rank or b other than original polynomial b**.
Then
\[
E_m(U)\le N^{-2m+o_m(1)} E_m(U_h)\le N^{-2m-1+o_m(1)},
\tag{2}
\]
where \(U_h\) is the uniform law of shifts in the additive group.

For a fixed row, let \(p_S\) be the mass on support class \(S\).
One such class is contained in a joint multiplicative coset of
rank at most \(|S|\); its two projections generate a group of
rank at most \(2|S|\). The
[fixed-row gauge walk bound](https://github.com/redlydi/Erdos-Sum-Product-Research/blob/fced0d38ef1a170fb7d1a21eb3e11cc36e908263/proofs/dot-ac-unrestricted-growing-moment-savings.md#shifts)
on a graph with \(O(b)\) named center vertices and common
multiplicative rank \(D\) gives
\(O_\ell(b(2^\ell+b^{1/\ell}\exp(C_\ell(D+1))))\) physical records
for one scalar-coset pair. Fix \(\ell\) arbitrarily large
relative to \(B\) and a desired exponent loss, then take \(N\)
large. Thus \(\max_S p_S\le N^{-2+o(1)}\).

In a collision every active basis index belongs to at least two
slots (the common translation cancels). For each subset
\(I\subset[2m]\) with \(|I|\ge2\), introduce a variable
\(B_I\) recording the set of basis indices appearing precisely in
the slots of \(I\). Each slot sees all variables with \(i\in I\)
and sees their union \(S_i\). Let
\(t(S)=|\{S\cap T:\ p_T>0\}|\). For fixed \(S_i\) there are
at most \(t(S_i)^{2m-1}\) possible local projections: the traces
\(S_i\cap S_j\) determine all the displayed \(B_I\)'s.
Weighted fractional cover gives the row bound
\[
 E_m(U_{\text{one row}})\le
 \left(\sum_S p_S^2 t(S)^{2m-1}\right)^m.
\tag{3}
\]
For clarity, count only the consistent assignments of the
variables (equivalently, tuples of supports having no uniquely
occurring index), weighted by \(\prod_i p_{S_i}\). If their
partition sum is \(Z>0\), use the Gibbs probability
proportional to this product. Shearer's inequality gives
\(H(B)\le\frac12\sum H(B|_{\text{slot }i})\) because each
variable appears at least twice. For each slot use the
entropy variational bound
\(H(P_i)+\mathbb E\log p_{S_i}^2\le
\log\sum_{\pi_i}p_{S(\pi_i)}^2\).
Combining gives (3); zero mass is trivial. The actual
collision event is contained in the counted support event.
Since \(t(S)\le2^{s_N}\) and \(\sum p_S^2\le\max p_S\),
(3) implies \(N^{-2m+o(1)}\). More generally (3) holds
without any sparsity assumption and is useful whenever trace
counts and support masses can be controlled independently.

Condition on both lists of row names in the true joint
collision. Heights must match additively. For any compatible
row lists use Fourier Hölder on the \(2m\) row Fourier factors:
the conditional probability for the two multiplicative
coordinates is at most the product of the \(2m\)-th roots of
their individual row energies. This works even though the
bases used to prove each row estimate are unrelated. Thus (2)
follows. This is a strong uniform estimate in a genuine
special class and a mass-versus-trace inverse inequality, not
an extraction of sparse supports from general failure.

**Adaptive trace variant.** If \(\mu_S\) is the conditional
true row law on support class \(S\), Fourier Hölder on the
full label group bounds the collision after any fixed list
of classes by the product of the \(2m\)-th roots of
\(E_m(\mu_{S_i})\). So the weighted proof above allows replacing
\(p_S\) by \(p_S E_m(\mu_S)^{1/(2m)}\) and gives
\[
 E_m(\mu)^{1/m}\le
 \sum_S p_S^2 t(S)^{2m-1} E_m(\mu_S)^{1/m}.
\]
It iterates even when each node uses a different multiplicative
projection and its own basis and translate. The projected collision
is only used for deciding which lists of children are possible;
Hölder takes place in the true label group. Upon iteration the
conditional masses telescope to squared leaf masses multiplied
by the trace factors along the paths. This allows many unrelated
charts if the total weighted trace cost can be controlled.

## 4. Shifts: a weighted full-law estimate with arbitrary gauge bases

Assume in each row \(h\) that the normalized endpoints admit
\(u=\lambda_{i,h}\gamma d,\ v=\eta_{j,h}\gamma'd'\), with
\(\gamma,\gamma'\) in a common row-local group of rank
\(o(\log N)\), uniformly, and \(d,d'\) of rational height at
most \(N^K\) for fixed \(K\). The scalar \(\lambda_{i,h}\)
or \(\eta_{j,h}\) may be unrelated to every other gauge
base, and there is no bound on its height. Earlier
[gauge-relative work](https://github.com/redlydi/Erdos-Sum-Product-Research/blob/f0714c912586555e95f71ec02c09bb67a2d1a29c/proofs/dot2-night-shifts-uniform-doubling-height.md#arbitrary-gauge-relative-heightrank-factorization)
finds an existential sublaw through a good star. A direct
simultaneous decomposition here gives, for any row record
weights \(w_e\), the estimate
\[
 \left\|\widehat{\sum_e w_e\delta_{(u_e,v_e)}}\right\|_{2m}
 \le N^{o_m(1)}\sqrt b\,\left(\sum_e |w_e|^2\right)^{1/2}.
\tag{4}
\]
It implies (2) for the full uniform law in this class as well.

Fix one factorization per edge, split each named gauge by its
residual \(d\) (right side by \(d'\)), and rescale each new center
by its base times residual. In the new graph both normalized
legs lie in the same row group. The raw edges and endpoint
uniqueness have not changed. Every subgraph with \(v\) vertices
has at most \(vN^{o(1)}\) edges by the same hereditary walk
bound, since \(v\le2bN^2\) is polynomial and the rank is
sublogarithmic. Degree peeling therefore gives an orientation
with outdegree \(N^{o(1)}\) at every split vertex. This
orientation is fixed for all weights.

Group the edges by outgoing side, original gauge and the
pivot-prime values of its residual. Choose one pivot coordinate
per dimension of the rational valuation span of the row group,
so vanishing in all pivots detects its zero vector. Because
height is polynomial the pivot vectors have signed \(\ell^1\)
norm \(O_K(\log N)\) in \(o(\log N)\) dimensions; there are
\(N^{o(1)}\) bins. Within a group equality of products in the
chosen real normalized leg forces equality of residual products:
the base cancels, the ratio of residual products lies in the
row group and its pivots vanish.

For nonnegative weights \(f(d)\) on bounded-height rationals
one has \(\|\widehat f\|_{2m}\le
N^{o_m(1)}(\sum_d f(d)^2)^{1/2}\).
Two-color the primes uniformly and keep those fractions whose
numerator primes have the first color and denominator primes
the other. Each is kept with probability \(N^{-o(1)}\):
an integer \(\le N^K\) has at most
\(O_K(\log N/\log\log N)\) distinct primes (the smallest \(k\)
distinct primes have product at least \(k!\)).
On any restriction a product determines both integer
products separately without cancellation. Each is at most
\(N^{Km}\), with \(N^{o_m(1)}\) ordered factorizations by
the divisor bound for fixed \(m\). Cauchy–Schwarz per terminal
bounds the moment; positive coefficientwise domination by the
average of restrictions and Minkowski recover the bound for all
\(f\). Complex weights are dominated in the even-moment
expansion by their magnitudes. Within one oriented group each
residual value has \(N^{o(1)}\) outgoing edges. Thus
\(\sum_d(\sum_{e:d}|w_e|)^2\le N^{o(1)}\sum_e |w_e|^2\).
The residual-product implication gives the same norm bound
for this group's true joint labels. Sum over at most
\(2bN^{o(1)}\) groups and apply Cauchy–Schwarz to obtain (4).
Use the conditional row Fourier argument above for (2).
For uniform row weights the factor \(\sqrt b/\sqrt{bN^2}=1/N\)
is retained with no loss dependent on the values of the gauges.
The proof is a weighted strengthening, not a new unconditional
arithmetic input.


For arbitrary row patches with separate sublogarithmic-rank
backgrounds and bases, the same proof summed over patches
replaces \(b\) in (4) by \(J=\sum_{\rm patches}v_{\rm patch}\),
where \(v_{\rm patch}\) counts the original named vertices
used on its two sides. In particular the sharp row-energy
exponent is retained when \(J\le bN^{o(1)}\); the background
groups need not agree. For \(\Gamma\) trivial, one simply has a
polynomial-height block decomposition up to arbitrary scales;
another useful case is starts of polynomial height after a fixed
dilation per \((h,\text{left gauge})\) block. By endpoint
uniqueness and the same triangle/CS computation, the latter
already gives \(E_m(U)\le N^{-2m+o(1)}\) without any assumption
on the other endpoint. If the starting dilation depends only
on the gauge, not on \(h\), the bound improves to
\(N^{-3m+o(1)}\). These bounds estimate the true joint moment
using a different one-leg projection on each block; the
full canonical-law proof does not choose a favorite block.

**Cross-row variant.** Suppose instead
\(u=t_h\lambda_i d,\ v=t_h\eta_j d'\) with row scales \(t_h>0\)
in one group of rank \(o(\log N)\), fixed gauge bases \(\lambda_i,\eta_j\),
and residuals of the same polynomial height. For a prime write
\(k_s=\#\{h:v_p(h/t_h)=s\}\), \(K_{\rm eff}=\sum_s k_s^2/N\)
and \(K_p=\max_s k_s\). Then
\(E_m(U)\le (K_{\rm eff}/N^3)^m N^{o_m(1)}\); one can use
the weaker \(K_p\) in its place.
Indeed build a single \(p\)-adic cluster tree on all aligned
endpoint values \(x/t_h=c_i\lambda_i d,\ y/t_h=c_j\eta_j d'\).
The edge is split at depth \(v_p(h/t_h)\). Orient its incidence
out of a non-largest child. Each aligned value belongs to such
a child at only \(O(\log(bN))\) depths. For a fixed named
gauge-residual vertex and eligible height, at most one actual
edge can occur there: the raw endpoint would be fixed. Thus
its outgoing multiplicity is \(O(K_p\log(bN))\) rather than
\(N^{o(1)}\) in the global orientation. Group by gauge and
residual pivots as in §4 and sum the cells over the whole graph.
Products of row scales lie in the same pivoted group; the
same residual-product implication and the division by \(bN^3\)
prove the \(K_p\) estimate. To retain the depth-sensitive
improvement, for each fixed oriented gauge-residual vertex
apply Cauchy–Schwarz first over its \(O(\log(bN))\) charged
depths, then over records at each depth. Its squared total
weight is at most \(O(\log(bN))\sum_e k_{s(e)}|w_e|^2\).
Use this in place of the maximum multiplicity argument of §4.
For uniform weights, \(\sum_e k_{s(e)}=bN^2\sum_s k_s^2\)
before normalizing. This proves the \(K_{\rm eff}\) estimate.
The row scales may have arbitrary heights.

## 5. Shifts: eliminate unbounded AP offset for repeated labels

Fix a true row \(h\). Suppose the centers used on it are
\(D(T+i)\) with \(D\ne0\), \(T\in\mathbb Q\), and integer
indices of magnitude at most \(N^C\), for fixed \(C\).
Let \(e\) physical records in the row have normalized
labels repeated at least twice on that row. The uniform
law on these \(e\) records satisfies
\[
E_m\le N^{o_m(1)}(b/e)^m
\]
for each fixed \(m\), with no dependence on the height of
the scaling or offset. This is a fixed-row sector result,
not an assertion that repetitions occur in full data.
In particular \(e\ge b N^{2\rho+\varepsilon}\) suffices for
an iid witness; the largest fixed-terminal mass is at most
\(N^{o_m(1)}(b/e)^{m/2}\).

For a repeated label \((u,v)\), take two realizing address
pairs \((i,j),(i',j')\). The raw shift gives two equations
\[
 (T+j)v-(T+i)u=h/D=(T+j')v-(T+i')u .
\]
They have a nonzero determinant at \(T\): otherwise the two
nonzero coefficient rows would be proportional; their same
nonzero right side forces them equal, contradicting distinct
raw endpoints. Thus \(u/(h/D)\) is a ratio of integer
polynomials of degree at most one with coefficients
\(N^{O(C+1)}\) (use Cramer's rule, cancelling the quadratic
term in the determinant). Choose one expression per distinct
value \(u\). If the rational height of \(T\) is at most
\(N^{O_m(C+1)}\), these values after scaling already have
polynomial height. Otherwise every true equality between
two \(m\)-products of the expressions is a polynomial
identity: multiply denominators, and use the rational-root
bound on a nonzero integer polynomial of degree \(O(m)\)
and coefficients \(N^{O_m(C+1)}\), first removing powers
of its variable if necessary. Pick an integer \(T'\) of
polynomial size avoiding all zero denominators/numerators
and all roots of the pairwise distinct-value differences;
there are only polynomially many distinct expressions and
finitely many roots per polynomial. Evaluation at \(T'\)
gives an injective map of the values that preserves every
true \(m\)-product equality, with bounded-height outputs.
Negative evaluations do not matter: signs merely add a
factor at most \(2^m\) to the divisor argument in §4.
The pushed weights still have maximal atom at most \(b/e\):
for fixed \(u,h\), every starting gauge determines at most
one physical record. Bound the full collision by the
one-leg collision under this map and apply the weighted
bounded-height product estimate of §4. The terminal estimate
is Cauchy–Schwarz on the law of \(m\)-fold products.

## Audit and next frontier

* Slopes: direct p-adic and real-place estimates on full uniform
  weights; independent terminal auditor checked the proof and
  improved the trie argument from hard monochromatic partitions
  to the complementary clique coupling. Explicit authentic
  counterexamples rule out treating the projections separately.
* Shifts: two genuinely joint direct uniform estimates in
  structured classes. The sparse-support and weighted trace
  proof was independently checked. The arbitrary-gauge weighted
  proof uses the prior shared-center walk bound only where its
  rank and endpoint assumptions hold. No new claim is made for
  earlier scalar/star-rank or moment-doubling results.
* No unrestricted route was found linking uniform failure to
  a single sufficiently diffuse place, or forcing the sparse
  support / low-height patch hypotheses in Shifts. A genuine
  counterexample would have to violate the canonical near-base
  envelope on the **full physical uniform** law, not on a
  preassigned selected subset. Neither of the exhibited barriers
  does this.


Finite checks (not used as proof): the complementary clique
inclusion product was verified over 2,040 choices of a nonempty
subset of \(\{0,\ldots,7\}\) and 2-adic branch coloring; the
weighted support-count inequality was cross-checked on 255
nonempty support families in three coordinates. Both had zero
violations. Exact proofs and the independent audits concern
arbitrary sizes under the stated assumptions.
