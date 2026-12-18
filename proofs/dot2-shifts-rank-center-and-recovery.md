# Shifts: a robust rank carrier, center equations and ray witnesses

**Scope and status.** Dot‑2, six GPT-6.2 Astra Ultra in one sustained
round. Only original rational Shifts; no Codex, paid API, new
autolaunch, merge, or external Erdős–Szemerédi proof. No Lean certificate.
Starting HEADs: Dot‑2 3155d3f, Dot‑1 1e8b730, Astra 1797456. Only the
Dot‑2 branch is written. Several same-configuration weighted
consequences proved below; unrestricted Shifts AC remains open.

Use the [original Shifts](https://github.com/redlydi/Erdos-Sum-Product-Research/blob/605e7a0d0697427c77049e6c28ab3d9982fe3093/proofs/affine-collision-test.md):
\(N\) rows indexed by distinct nonzero shifts \(h\), exactly \(M=bN^2\)
positive, globally endpoint-disjoint physical records \(y=x+h\) per
row, fixed named gauge assignments with positive rational values and
\(b\le N^B\). Labels are \((h,u,v)=(h,x/c_i,y/c_j)\).
Write \(n=bN^3\), \(U\) for the full physical uniform law and
\(E=E_m(U)\). The test requires \(E<N^{-2\rho m}\) for each fixed \(B\),
arbitrarily large fixed \(m\), and then all sufficiently large \(N\),
with \(\rho=1/300000\).
A terminal means \((\sum h,\prod u,\prod v)\) for one unsigned word.
All failure statements below assume the **one** original law
\(E\ge N^{-2\rho m}\) at the specified configuration and moment,
not that every law fails.

## 1. Hereditary rank robustness of the actual collision core

Let \(\delta=1/\log N\). Use the
[rank core](https://github.com/redlydi/Erdos-Sum-Product-Research/blob/3155d3fac7b5e8c3158addb2bf2c57b3db498211/proofs/dot2-shifts-joint-weighted-frontier.md#5-low-rank-carrier-from-a-single-weighted-full-failure):
the matrix of all ordered rainbow signed collisions (all \(2m\)
row names distinct) has \(R=(1-o(1))E n^{2m}\) rows, and incidence
columns indexed by actual addresses. Peel columns of degree
below \(\delta R/n\), losing at most \(\delta R\) rows. Let
\(\mathcal C\) be the retained addresses, \(d_i\) their remaining degrees,
\(D_*=\min_i d_i\), and \(t_{ij}\) the remaining two-address codegrees.
Marking two address slots and applying Fourier Hölder gives
\[
 t_{ij}\ll_m R E^{-1/m}/n^2,\qquad D_*\ge\delta R/n .
\]
This holds regardless of numerical label duplicates because marked
slots specify physical IDs of probability \(1/n\) each.
After normalizing columns to norm 1, let \(G\) be their Gram matrix.
For **any** \(S\subset\mathcal C\),
\[
 \operatorname{null}G[S,S]\le \|G[S,S]-I\|_F^2
 \le {\max_{i\ne j}t_{ij}\over D_*}
      \sum_{i\in S}\sum_{\substack{j\in S\\j\ne i}}{t_{ij}\over d_i}
 \ll_m {E^{-1/m}\over \delta n}|S|.
\tag{1}
\]
Indeed each zero eigenvalue subtracts one from a diagonal identity,
and a row containing \(i\) contributes at most \(2m-1\) indicated
neighbors. This estimate is hereditary in the coordinate set, not just
a bound for the full rank.

Put the raw label information in a rational vector: append \(h\) and
use all prime valuations in both multiplicative legs.
Any affine function on these vectors evaluates to a vector in the
kernel of the unnormalized signed matrix, since the collisions
preserve \(h\) and products, and have equally many signs. Invertibly
rescale coordinates to pass to \(G\). If an affine subspace \(F\) of
the affine span of the core misses \(k\) dimensions of that span,
the \(k\) independent affine evaluations vanishing on \(F\) are
supported outside \(F\) and remain independent on the core.
Equation (1) gives
\[
 \#\{e\in\mathcal C:\ell(e)\notin F\}
          \gg_m \delta n E^{1/m} k .
\tag{2}
\]
Here \(\ell(e)\) is its vector of label information, not an address
index. In particular removing any \(o(\delta N E^{1/m})\) entire
physical rows cannot lower the affine rank of the core.
This holds even if the rows to remove are selected after looking at
the core. With \(k=1\) there is also a quotient-group version not
requiring a linear functional: if a coset of a subgroup leaves out
a nonempty set \(S\) of core addresses, each retained collision
using an outside address must use at least two of them (account for
the \(m\) positive and \(m\) negative terms). Its incidence degree and
the pair codegree bound then give \(|S|\gg_m\delta nE^{1/m}\).

**Consequence for random small palettes.** Let \(r\) be the affine
rank of the core; the earlier global estimate gives
\(r=O_m(E^{-1/m}\log^2 N)\).
Expose uniform random *distinct* row names successively, with an
independent uniform physical record on each. Include only samples
that lie in the core. At rank deficit \(k\ge1\), the next sample
raises the affine dimension with probability at least
\(c_m\delta E^{1/m}k-t/N\) when \(t\) rows have been used:
from (2) subtract at most \(tM\) possible addresses on those rows.
For an empty sample take deficit \(r+1\); the same estimate follows
from (1) applied to all core addresses and \(r+1\) independent affine
evaluations. During
\(T=O_m(E^{-1/m}\delta^{-1}\log N)\) exposures the subtracted
quantity is negligible even at \(k=1\), since failure gives
\(E^{1/m}\ge N^{-2\rho}\) and \(4\rho<1\). Expected deficit
therefore contracts by \(1-c'_m\delta E^{1/m}\) at every step.
With a large enough constant in \(T\), the chance of any deficit
left is \(O(N^{-A})\) for an arbitrary fixed \(A\).
Thus all palettes of typical size \(N^{2\rho+\varepsilon}\) (for
any fixed \(0<\varepsilon<1-2\rho\)) span the same core affine
space with high probability. Conditional on palette sizes, each
palette is a uniformly random set of rows, and it suffices to use
its first \(T\) rows in an independent random ordering.

This span conclusion can be imposed simultaneously with the
[preselected-terminal palette conclusion](https://github.com/redlydi/Erdos-Sum-Product-Research/blob/f0714c912586555e95f71ec02c09bb67a2d1a29c/proofs/dot2-ac-focused-uniform-law.md#6-entropy-inverse-many-iid-blocks-have-plentiful-exact-completions)
*on the same samples*. Indeed restricting the original word measure
to the core before selecting the terminal keeps \((1-o(1))E\) of
its rainbow collision mass, by construction. The original marked
matching estimates still upper bound the restricted counts; the
same second-moment proof finds a rich terminal on most palettes.
Take the intersection of the two high-probability events.
The spanning set consists of **all core representatives** in the
palette, not necessarily the subset that participates in the
particular selected terminal. No spanning assertion is made for
that smaller subset.

**Many disjoint equal-terminal witnesses in those same palettes.**
The marked matching estimates also give a packing conclusion, not
just the count of words. Choose the preselected terminal so the
probability of \(j\) shared actual addresses between two independent
rainbow core words at it is
\(O_m(n^{-j}E^{-j/m})\) for each \(j\ge1\). This follows by marking
pairs in the original collision and averaging over terminals with
weights proportional to their squared rainbow core mass; Markov
over finitely many \(j\)'s is compatible with taking a terminal
of mass \(\gg E\). In the palette second moment, a shared row
must carry the same selected physical representative on both
words. Each shared address inflates the normalized contribution
by the number of colors times \(M\). Consequently for palettes of
size about \(N^{2\rho+\varepsilon}\) the expected overlapping
two-word mass is \(O_m(N^{-\varepsilon})\) times the squared
original terminal mass. Markov with a factor \(\log N\), plus
the usual denominator concentration, shows that in most palettes
the two-word overlap probability is \(O_m(N^{-\varepsilon}\log N)\).
Sampling \(O(1/p)\) words at overlap probability \(p\) and
deleting one from each conflicting pair yields
\(\gg_m N^\varepsilon/\log N\) mutually row-disjoint witnesses
of this same terminal in most of these same spanning palettes.
Again this says nothing about fitting each witness's genuine gauges
into a bounded-parameter family.

### Exact short-product dictionaries on the one-law core

The core admits simultaneous **exact** reconstruction, not just
span. Each dictionary has size
\(O_m(E^{-1/m}(\log n)^2)\). There are
\[
           \gg_m \frac{N E^{1/m}}{(\log n)^2}
\tag{7}
\]
pairwise row-disjoint such dictionaries, each using at most one
record per row. Every core label, including labels not in any
dictionary, is a signed sum of \(2m-1\) **actual** dictionary
labels, using distinct true rows different from that of the target.
(The signs in the two multiplicative coordinates mean products
and quotients.) No optimization over laws is used.

Fix a core address \(a\) and take the link hyperedges consisting
of the other \(2m-1\) addresses in a retained signed collision
through it, keeping bounded ordering multiplicities. There are
\(d_a\ge\delta R/n\) such links. For a prescribed set of \(j\)
additional addresses the link codegree is at most
\[
 O_m(n^{2m-1-j} E^{\,1-(j+1)/(2m)})
\]
by marking \(j+1\) slots. In one bin that contains any specified
physical address with probability \(q\), independently across
rows, the count \(X_a\) of included links has expectation
\(d_a q^{2m-1}\). Incompatible links choosing different
representatives of one row have negative contribution to the
covariance and can be dropped. Exact shared addresses give the
standard intersection bound for relative variance, at most the sum,
over \(j\ge1\), of
\[
 O_m\!\left[\delta^{-1} E^{-1/(2m)}
                   (E^{-1/(2m)}/(nq))^j\right].
\]
For \(q\gg_m E^{-1/m}\log n/n\) with a large enough constant this
is at most \(1/2\): the \(j=1\) contribution is small and the ratio
of subsequent terms is small. Thus a bin fails to decode \(a\)
with probability at most \(1/2\).

For the simultaneous packing, first take a uniformly random full physical
transversal: choose one uniform physical representative per row and place it in one of \(Ts\) uniform
bins. Organize bins into \(T\) dictionaries of \(s\) bins each,
with \(s=C\log n\) and
\(T=\lfloor c_m N E^{1/m}/(\log n)^2\rfloor\).
Then \(q=N/(nTs)\) is large enough in each bin.
Failure for a fixed \(a\) in each of the \(s\) bins is a decreasing
event in disjoint coordinates of the independent per-row categorical
choices, encoded by one-hot indicators of (address,bin).
These indicators are negatively associated: in one row the
nonnegative increments over zero of increasing functions of
disjoint coordinates cannot both be nonzero; independent rows
preserve the covariance inequality by successive conditioning.
The same applies to products of decreasing indicator functions.
Hence the probability a dictionary fails for \(a\) is at most
\(2^{-s}\). Union over all \(a\) and dictionaries, and binomial
concentration of their sizes, proves (7).
Use only links inside the core. Solving an actual relation for
\(a\) gives the promised true label equation. It contains no copy
of \(a\) or any address of \(a\)'s row, since the original relations
were rainbow.

The probability of this simultaneous construction is \(1-o(1)\),
so almost every random full physical transversal contains such
pairwise row-disjoint decoders even after forgetting the auxiliary bins.
The dictionary result is stronger than the polynomial rank
statement, but a decoder may use \(\asymp_m N^{2\rho+o(1)}\)
different physical seeds. This does not put all reconstructed
values in one bounded-parameter chart. It is also compatible
with the color augmentation of §3: a decoder must have access
to the relevant active tags.

## 2. A genuine weighted barrier to rank compression from geometry alone

Fix \(k=450000\), so \(3/k=2\rho\). Let \(r\to\infty\), take
the first \(r\) primes and let \(D=\binom rk\) be the number of
squarefree products \(d\) of exactly \(k\) of them. Set
\(N=\lfloor(D/16)^{1/3}\rfloor\), \(b=D N^2\),
\(T=bN^2/D=N^4\). Then \(r=N^{2\rho+o(1)}\) and every \(d\)
is \(N^{3+o(1)}\). One only needs the elementary estimate
\(p_r\ll r\log(2r)\), from the central binomial lower bound and
\(\binom{2s}{s}\le(2s)^{\pi(2s)}\).

Use \(b\) centers \(H+i\), \(i\in[b]\), and true rows \(h=1,\ldots,N\).
For each \((h,d)\) choose \(T\) edges \(i\to i+hd\) with
both indices in \([b]\), keeping those indices disjoint as \((h,i)\)
varies for a fixed \(d\). This is feasible greedily: fewer than
\(2NT\le b/8\) indices have been used and they forbid at most
\(b/4\) candidate starts, and \(hd=o(b)\). Use raw pair
\[
         (x,y)=((H+i)/d,\ (H+i+hd)/d).
\]
Its true shift is \(h\) and its normalized legs are both \(1/d\).
Choose generic positive rational \(H\) avoiding every cross-\(d\)
endpoint equality; those are finitely many nontrivial linear
equations in \(H\). Within a fixed \(d\) uniqueness holds by
construction. Each row has \(DT=bN^2\) real records. The parameter
\(b\) is polynomial in \(N\).
 
The full uniform law on labels is exactly uniform on \(h\) times
uniform on squarefree shapes \(d\). Permuting the prime alphabet
preserves the *actual* product collision event, even after imposing
any row-only restriction such as rainbow distinctness. Thus the
shape marginal of each collision slot is exactly uniform on all
\(D\) products. Any carrier retaining \(1-o(1)\) of the collision
mass uses \(1-o(1)\) of the products. Averaging over all
\((k-1)\)-subsets there is one whose star has
\((1-o(1))(r-k+1)\) retained completions. Their affine valuation
rank is at least that number minus one by independent variable
prime coordinates. Thus the genuine geometry, very small overall
rank \(N^{2\rho+o(1)}\), and preservation of the actual weights do
not by themselves give a smaller rank, even with common centers.

This example **passes** AC: the product of \(m\) shapes has at most
\(m^{mk}=O_m(1)\) ordered allocations of its occurrences of primes
to \(m\) squarefree factors (here \(k\) is an absolute constant).
Combine with the AP-height energy \(\Theta_m(1/N)\) to get
\(E_m(U)=\Theta_m(N^{-1-3m})\); lower bound from equal shape
words. Hence using the **large-energy** assumption is essential
to any improvement beyond a rank-only inference. This is not a
counterexample to a rank theorem with that additional assumption.


## 3. Conditional rank obstruction: tags can preserve a real failure

This is a construction **conditional on a genuine above-threshold
starting law**, not a construction of such laws. It shows a limit of
logarithmic rank descent as a route to the conjecture, even with full
physical records and the exact fixed-before-\(N\) moments.

Let an original input have \(N_0\) rows, \(b_0\le N_0^B\), law \(U_0\)
and a heavy fixed order \(\ell\), with \(E_\ell(U_0)\ge
N_0^{-2\rho\ell}\). For a sufficiently small fixed \(\alpha>0\) put
\(R=\lfloor N_0^\alpha\rfloor,\ N=\lfloor N_0/\sqrt R\rfloor\).
Choose a uniform size-\(N\) subset of old rows. Color the chosen
rows independently in \([R]\). For each color \(j\) use the old
gauge list divided by a fresh prime \(q_j\), disjoint from all
old valuation support (and choose \(q_j\)'s distinct). Old physical
coordinates are unchanged; on color \(j\) both normalized legs
are multiplied by \(q_j\). Replace \(b_0\) by \(b'=R\lfloor b_0\rfloor\) (with no change when \(b_0\) is the integer gauge parameter)
and keep \(M'=b'N^2\le b_0N_0^2\) records uniformly within
each selected row. Sizes and endpoint distinctness are exactly
preserved in the required new prescription. We have
\(b'\le N^{B'}\) for any sufficiently large fixed \(B'\), for example
\(B'=2B+2\) for the small \(\alpha\)'s used here.

For the resulting physical uniform \(U'\), with positive (indeed
tending-to-one) probability,
\[
           E_\ell(U')\asymp_\ell E_\ell(U_0)R^{-\ell}.
\tag{3}
\]
Further, at a specified slot of the new collision-conditioned law
every color has probability \(O_\ell(1/R)\) on rainbow collisions,
with total nonrainbow mass \(o(1)\). Here rainbow means all \(2\ell\)
distinct physical rows. The proof uses the genuine weighted
old collision law:
 
* In a fixed old rainbow relation, prescribe one of the \(\ell!\)
  matchings between plus/minus positions in its two words.
  Requiring the matched rows to get equal colors has probability
  \(R^{-\ell}\). Fresh primes force the color multisets to
  match; hence a new collision is the union over these matchings
  of old surviving rainbow collisions (apart from the
  nonrainbow portion estimated below). Row and address sampling
  changes the count normalization by the corresponding factors
  \((N/N_0)^{2\ell}(M'/M_0)^{2\ell}\) to within \(1+o(1)\),
  where \(M_0=b_0N_0^2\). The expected relative color factor is
  \(R^{-\ell}\), or \(R^{-\ell-1}\) if one slot's color is also
  prescribed. The old rainbow fraction is \(1-o(1)\) by the
  renewal/marked two-row collision estimate.
* Two old independent rainbow collisions have at least \(k\)
  overlapping row names with probability at most
  \(O_\ell((N_0^{-1}E_\ell(U_0)^{-1/(2\ell)})^k)\):
  fix the first word-pair, mark the \(k\) corresponding positions
  in the second, and use marked-slot Fourier Hölder. The
  row-selection second moment costs at most \(O_\ell(R^{k/2})\)
  relative to independence. Edge thinning costs only a bounded
  factor when \(k>0\), since \(M'/M_0\) is bounded away from zero
  (and is \(1-o(1)\) with integer \(b_0\)); when \(k=0\) it is independent. The union of the two matchings is a
  degree-at-most-two graph, with parallel identical pairs regarded
  as cycles of length two. An equality becomes redundant only
  once per cycle, and every cycle consumes at least two shared
  row vertices. Hence color restrictions cost at most an
  additional \(R^{k/2}\). For two fixed same-color marks the
  relative cost is at most one extra \(R\), only when \(k>0\)
  (if the marked colors' components merged). At \(k=0\) the
  relative contribution is \(1+O_\ell(1/N)\) due to fixed-size
  row sampling; colors and physical thinning are independent on
  disjoint rows.
* These estimates give relative variance
  \(O_\ell(1/N+R^2 N_0^{-1+\rho})\) for every fixed matching
  with fixed color mark, and as much or less without the mark.
  Take \(\alpha<2\rho\), for example; Chebyshev and a union
  bound over \(R\) colors, \(2\ell\) slot choices and the
  finitely many matchings give simultaneous constant-factor
  bounds. Once the rainbow lower bound holds, the marked
  two-row estimate on \(U'\) makes nonrainbow mass relative
  \(O_\ell(N^{-1}E_\ell(U')^{-1/\ell})=o(1)\).
  This proves (3) and the marked-color statement. The estimates
  also hold if the old bound has additional polynomial slack.

Project the new valuation vectors to the \(q_j\)-coordinates on
one leg. A record of color \(j\) projects to \(e_j\).
An affine subspace of rank \(r_*\) touches at most \(r_*+1\)
colors. Thus if \(r_*=o(R)\), its marked-slot conditional mass is
\(o(1)\), even though all required physical geometry is intact.

**Preserving literal failure, not only an exponent plus a constant.**
If \(E_{m_0}(U_0)\ge N_0^{-2\rho m_0}\) at some fixed
\(m_0\ge2\), log convexity of Fourier norms and the genuine
one-letter cap \(E_1(U_0)\le N_0^{-3}\) give, at any fixed
\(\ell>m_0\),
\[
 E_\ell(U_0)\ge
 N_0^{-2\rho\ell+(3-2\rho)(\ell-m_0)/(m_0-1)} .
\]
Choose a positive \(\alpha<2\rho\) so small that
\(\alpha(1+\rho)\ell <
(3-2\rho)(\ell-m_0)/(m_0-1)\).
Then (3) still gives literal \(E_\ell(U')>N^{-2\rho\ell}\)
with fixed polynomial slack. Hence **if any literal uniform
failure sequence exists**, it can be converted, even at any
fixed larger moment, into a failure sequence on which no
polylogarithmic-rank carrier captures an appreciable marked slot.
For a theorem at a chosen unbounded sequence of fixed moments one
can first fix \(B'\), choose \(\ell\) in that sequence above
\(m_0\), then choose the small fixed \(\alpha\). This rules out
using universal polylogarithmic rank descent alone as a
strictly weaker intermediate in this form: it would already
exclude physical uniform failures. It does not rule out more
refined structural arguments which are invariant under this
color augmentation, nor does it supply the starting failure.

**Per-address strengthening: adaptively choosing a different low-rank
space in every row does not fix this obstruction.** First select the
rows and thin their addresses as above, but before tagging choose a
deterministic realization where the normalized old rainbow collision
mass \(H\) is at least \((1-o(1))E_\ell(U_0)\), possible by the
expectation over such subsets. Let \(E_{\rm base}\) be the total
energy before tagging; \(E_{\rm base}\ge H=(1-o(1))E_{\rm base}\),
where the last comparison follows from the same marked-row estimate
and the polynomial lower bound. Now assign the tag independently to
**each physical address**, using the same tag on both its endpoints.
This is valid because physical endpoints were all distinct. Use the
same \(Rb_0\) expanded gauge list.

Let \(p\asymp_\ell R^{-\ell}\) be the probability that tags of an
old rainbow collision agree as multisets, and let \(X_{ij}\) be the
tagged rainbow collision mass with a specified slot in old row
\(i\) and new tag \(j\). If \(\nu_i\) is that slot's old rainbow
row marginal, \(\mathbb E X_{ij}=pH\nu_i/R\) by symmetry.
Tag events on disjoint physical tuples are independent **even when
they share row names**. For overlapping tuples with \(k\) common
addresses, the true equality-of-multisets event on both words is
bounded by \(O_\ell(p^2 R^{k/2})\), by the same union of matchings
as above. In the sum of variances over row-tag pairs a fixed tuple
pair can contribute to at most one mark \((i,j)\), so drop the
mark restriction after summing. The two-tuple exact address overlap
bound is \(O_\ell((n'^{-1}E_{\rm base}^{-1/(2\ell)})^k)\),
\(n'=b'N^3\), by marked-slot Hölder. Thus
\[
 \sum_{i,j}\frac{\operatorname{Var}X_{ij}}{(pH)^2}
       \ll_\ell R^{1/2} (n'E_{\rm base}^{1/(2\ell)})^{-1}.
\]
Cauchy–Schwarz gives expected normalized total absolute deviation
\(O_\ell((N R^{3/2}/(n'E_{\rm base}^{1/(2\ell)}))^{1/2})=o(1)\).
Choose a realization with this total variation error. Its rainbow
collision mass is \((1+o(1))pH\); the interpolated energy slack
ensures the same literal failure and makes the new nonrainbow
part negligible. For **any** family of post-hoc per-row affine
flats of rank at most \(k\), the conditional mass of this marked
slot in their union is \(O(k/R)+o(1)\), since the comparison
marginal is \(\nu_i\) times uniform independent tags, and projection
to their fresh valuation coordinates limits a rank-\(k\) flat
to \(k+1\) tags. This stronger version only needs a lower bound
on the selected base energy; it need not have energy comparable
to the original base. The tags cancel in \(v/u\), so this is not
an obstruction to rank descent in the *relative* directions.

## 4. Small-direction sectors force disjoint equations on centers

Let \(q=v/u\). In a fixed actual row and direction cell \((h,q)\),
\[
                    u=\frac{h}{q c_j-c_i}.
\]
Suppose a sector \(S\) has at most \(J\) populated directions
per row and carries at least \(c>0\) of the collision-conditioned
mass in a given slot under failure. Assume \(J=o(N^{2-2\rho})\).
Then **one real cell \((h,q)\)** contains
\(\gg_{m,c}N^{2-\rho}/J\) mutually center-disjoint and
gap-disjoint reduced numerical product identities of length at
most \(m:m\). After pairing them one obtains the same order of
mutually disjoint bounded-degree, bounded-coefficient equations
in the real center values alone, even though \(q\) was arbitrary.

Use distinct numerical center names; if the same positive value
was listed more than once, merge its names. In a cell, one
ordered pair of centers determines one physical record; a
center touches at most \(2b\) edges and one numerical gap has
at most \(b\) edges. A reduced identity is an actual scalar
\(m:m\) product equality whose two numerical gap multisets are
different, canceling all shared factors to get two disjoint
gap alphabets of length at most \(m\). If every cell has a
small maximal packing (size \(<L\)) disjoint in centers and gap
values, remove all records meeting its witnesses' centers or
gap values. This discards \(O_m(bL)\) records per cell, total
physical mass \(O_m(JL/N^2)\); its conditional slot mass is
\(O_m(N^\rho JL/N^2)\) by the Fourier one-slot mark.
On each remaining cell, every scalar collision merely
permutes the numerical gap multiset. If \(k_{hq}\) records
remain in it, their unnormalized Fourier \(2m\)-norm is
\(O_m(\sqrt{b k_{hq}})\): the weighted diagonal product
bound is \(m!(\sum a_d^2)^m\) for the physical gap counts
\(a_d\le b\). In that cell \(v=q u\) so the same bound holds
for both normalized legs jointly. Sum over \(q\) by Cauchy
and over rows with the physical normalization. The norm
of the remaining sector is \(O_m(\sqrt J/N)\).
Its conditional slot mass is \(o(1)\), by Fourier Hölder
and \(E^{1/(2m)}\ge N^{-\rho}\). For \(L\) sufficiently
small constant times \(N^{2-\rho}/J\) this contradicts the
assumed \(c\), proving a large packing in one cell.

For each reduced identity regard \(q=X\) and the used centers as
indeterminates, giving a polynomial \(P_i(X,\mathbf c_i)\)
which vanishes numerically at \(q\). At \(X=q\) this is a
nonzero polynomial **in the center variables**: distinct
ordered pairs give nonassociate linear forms \(q c_j-c_i\),
except reversed orientations at \(q=1\) (both are not admissible
in the same true row), and identical forms corresponding to
the same physical pair. Loops require \(q\ne1\) and have
their own singleton supports. Two disjoint numerical gap
alphabets cannot match formally. Thus the content in
\(\mathbb Q[X]\) of \(P_i\) is nonzero at \(q\); remove it.
If the remainder has degree zero in \(X\) it already gives
the stated center-only equation. Otherwise, pair two
disjoint witnesses and take the resultant in \(X\). This
resultant is nonzero as a polynomial of their two disjoint
sets of variables: a symbolic root of the first polynomial
would have to annihilate every coefficient of the second
expanded in its independent center variables, contrary to
content one. Yet the resultant vanishes at the real centers,
where the two share \(q\). All degree and coefficient bounds
are constants depending on \(m\) (a finite menu of templates).
The equations obtained this way have disjoint center supports,
so taking a derivative before the first nonzero Taylor
coefficient in each yields independent gradients when desired.

If each row direction set has weighted multiplicative
\(\Lambda_{2m}\) constant \(L_m\), one may replace the
\(\sqrt J\) in the remaining norm by \(L_m\): use
multiplicative coordinates \((u,q)\), apply the scalar
\(\Lambda\) inequality in \(q\) at each character of \(u\),
then Minkowski in \(L^m\) on the sum of squares. The cost of
removing named centers and gaps still has the factor \(J\)
unless further incidence information is proved. For example
polynomial-height direction sets have \(L_m=N^{o(1)}\) by the
[prime-coloring argument](https://github.com/redlydi/Erdos-Sum-Product-Research/blob/4a9cd24f59d10263ee7013c8d4610c0a7ac5bfab/proofs/dot2-shifts-terminal-count.md#3-weighted-multiplicative-estimate-with-no-common-field-required).

This gives constraints in the **actual numerical centers**, not
only a multiplicative rank condition, but remains conditional
on a small-direction sector having positive collision weight.
Even packing many word identities when that weight hypothesis
is absent cannot prove AC: for \(c_i=H+i\), oriented edges
\(i\to i+d\) yield \(u=v=h/d\). Reserve disjoint four-gap
identities \(a\cdot6a=2a\cdot3a\) for \(\asymp N^2\) distinct
integers \(a\) in \([N^2,1.05N^2]\) in one row. The bands of the
four lengths are disjoint, and with \(b=1000N^2\), one can pick
fresh endpoints greedily for the reserved records (each fixed
length has \(b-O(N^2)\) candidate starts, each used vertex forbids
at most two). Fill each length up to a matching of size at least
\((b-d-O(1))/3\) and truncate to a true row of \(bN^2\) edges,
keeping the reserved ones. There are enough edges using
\(1\le d\le 7N^2\). Choose generic \(H\) and successive positive
distinct rational shifts to avoid all cross-length and cross-row
endpoint equalities. Divisor bounds on these polynomial-height
gaps and the atom cap \(1/N^2\) give uniform
\(E_m\le N^{-2m+o(1)}\). Thus the order of the packing alone
does not distinguish high energy from easily passing cases.


## 5. A joint signed sparse-witness bound with no prime exclusions

Let \(a\) be a physical record. Optionally mark it, with unmarked
physical mass \(p_0\). At each marked \(a\) choose a nonempty finite set
\(P(a)\) of primes active in its **joint normalized** valuation vector
\((v_p(u),v_p(v))\). The choice may be randomized independently per draw.
Write \(K(a,b)=1\) if \(a\) is marked and some \(p\in P(a)\)
is active in \(b\), and define the reverse load
\(\delta_*=\sup_b\Pr_a[K(a,b)=1]\).
Let \(\kappa\) be the probability under two independent draws that both
are marked and that, with the **same sign** \(\sigma\in\{+1,-1\}\)
at every tested prime,
\[
 (v_p(u_a),v_p(v_a))=\sigma(v_p(u_b),v_p(v_b))
       \quad(p\in P(a)\cup P(b)).
\]
Then the full signed energy satisfies
\[
             E_m(U)\ll_m
       [\,p_0+\max(\delta_*^{2/3},\sqrt{\kappa})\,]^{2m}.
\tag{4}
\]
In particular without unmarked mass this is
\(O_m(\max(\delta_*^{4m/3},\kappa^m))\).
No prime dividing a shift, gauge, or terminal must be excluded.

In any true \(2m\)-slot collision form the directed compatibility
graph on slots, excluding loops. Every marked vertex has at least
one outgoing edge: for each tested active prime its signed valuation
vector cannot be the only nonzero contribution. Unmarked vertices
have none. Any sink strongly connected component of size two
consists of a pair of marked slots. At every prime tested by either,
all other slots are inactive because the component is a sink.
Thus the two vectors agree with one sign on their whole
tested union, and retaining these two root slots costs \(\kappa\).
Every other marked sink contains at least three vertices.
Select a directed forest pointing to each unmarked root,
both vertices of each retained pair, and one root per other sink
(choose paths along outgoing edges and remove redundant arcs).
There are at most \(O_m(1)\) possible slot forests.
Leaves are **sources** in the compatibility tests with their
parent fixed, so integrate each at cost at most \(\delta_*\).
For \(u\) unmarked roots and \(s\) retained pairs, the number of
integrated marked leaves (counting eventual leaves after repeated
peeling) is at least \(2(2m-u-2s)/3\).
Distinct roots use independent original iid slots, giving
\[
      p_0^u\kappa^s\delta_*^{\,2(2m-u-2s)/3}.
\]
Sum the possible patterns to get (4). This counts the genuine
joint multiplicative constraints; imposing height equality only
reduces the event. The criterion is not universal: a prime can
have large reverse exposure or too many exact paired depths.

## 6. Unsigned terminal witnesses with overshoot and unknown gauges

For a fixed terminal, there is a complementary directed witness
test on the **raw shapes** \(t=x/h,(t+1)=y/h\). At every prime
their valuations lie on one of the three rays
\((1,0),(0,1),(-1,-1)\) with positive magnitude, or are both zero.
This holds for negative \(h\) too since \(t+1-t=1\).
For a candidate word at the normalized terminal with leg products
\(P,Q\), its raw shape total at \(p\) is
\[
 T_p=(v_p(P),v_p(Q))+
       \sum_i (v_p(c_{i,\text{start}}/h_i),
                v_p(c_{i,\text{end}}/h_i)).
\]
If \(S_L,S_R,S_D\) are the total magnitudes along the three rays,
then \(S_L-S_D=T_{p,1}\), \(S_R-S_D=T_{p,2}\).
Set \(e_L=T_{p,1},e_R=T_{p,2},e_D=0\).
For a source address \(a\) of ray \(r\), choose any active prime
\(p(a)\) where its magnitude \(s(a)\) exceeds specified upper
bounds \(\Delta_{rd}\) for both differences \(e_r-e_d\), \(d\ne r\),
over all feasible row/gauge lists at the terminal (can also
condition on the source address). Then in any successful word,
\(S_d\ge s(a)-\Delta_{rd}>0\) at each other ray.
At least one distinct slot on each such ray has magnitude
\(\ge (s(a)-\Delta_{rd})/m\). Mark these sources and let \(K(a,b)\)
accept either such witness at the specified prime. With
\(p_0\) the unmarked mass and \(\delta_*=\sup_b\Pr_a K(a,b)\),
\[
             U^{*m}(\text{terminal})
            \ll_m (p_0+\delta_*^{2/3})^m .
\tag{5}
\]
Each marked slot now has witnesses on two different rays, so
marked sink components without an unmarked vertex have size at
least three; use the same forest bound without the two-root
penalty. The feasible gauge information is used by **upper
envelopes of differences**, not by enumerating numerical
aggregate products and multiplying by their number.

At a prime where heights and gauges are units these envelopes
are known from the terminal alone: the three totals have minimal
nonnegative baseline
\[
 (L_0,R_0,D_0)=(T_1+D_0,T_2+D_0,D_0),\qquad
 D_0=\max(0,-T_1,-T_2),
\]
and every feasible triple adds the same excess to all three
components. A record exceeding its ray baseline makes this
excess positive and forces both other witnesses, with depths
bounded by its excess as in (5). In particular no need to
discard terminal primes if enough records overshoot, and the
argument tolerates incomplete marked coverage.

**The \(2/3\) coefficient in (5) really can be sharp for complete
single-gauge Shifts, not just for abstract witnesses.** The
following elementary triple is useful. For \(w\) near 2 set
\[
 v_*=\frac{1-w}{2(1+w+w^2)},\qquad
 (s_1,s_2,s_3)=(-1+v_*,-\tfrac12-(1+w)v_*,wv_*),
 \qquad t_i=1+1/s_i .
\]
Then \(\sum s_i=-3/2\), \(\sum_{i<j}s_i s_j=1/2\);
thus \(\prod t_i=1,\ \prod(t_i+1)=8\).
Near \(w=2\), \(t_1>0,\ t_2,t_3<-1\).
Choose \(N/3\) height groups of three real rows, using rational
parameters \(a>2\),
\[
      h_1=(1+a)^2/a,\quad h_2=-1/(a(1+a)),\quad
      h_3=-a^2/(1+a).
\]
Each sums to 3 and has product 1, all row names can be
chosen distinct by finite avoidance. Use \(b=1,c=1\).
For each height group choose \(N^2\) parameters \(w\), each
providing one physical record on each of its three rows through
\((x,y)=(h_i t_i,h_i(t_i+1))\).
Both endpoints are positive. Choose these rational \(w\)'s near
2 and obeying the congruences below. All raw endpoints are distinct:
for each parameter the endpoint functions are nonconstant, the
pole sets of the three roles are disjoint (from their
\(s_i\) denominators), and within one role the functions differ
by the true nonzero shift. Thus each forbidden coincidence costs
finitely many parameter values, including cross-parameter and
cross-height cases.

There are \(J=N^3/3\) parameter triples. Give each a fresh prime
\(p>7\) avoiding all heights. At its own prime choose \(w\equiv1\)
but \(w\ne1\) with \(v_p(w-1)=1\), and at all other such primes
choose \(w\equiv2\). CRT and rational weak approximation provide
infinitely many such \(w\) in the prescribed real interval.
At its private prime the three endpoints' shape pairs are exactly
on rays \(L,R,D\) with equal depth, while all unrelated triples
are inactive at that prime. For \(m=3r\) and target
\((3r,1,8^r)\), each record can choose its own prime, with reverse
other-ray load exactly \(\delta_*=2/(3J)\). The terminal is achieved
by any concatenation of complete triples, and every word reaching
it has equal occupation numbers for the three private siblings at
each triple. Hence
\[
 U^{*m}(3r,1,8^r)=
 \frac{(3r)!}{(3J)^{3r}}\,[X^r]
        \left(\sum_{k\ge0}\frac{X^k}{(k!)^3}\right)^J
 \asymp_m J^{-2r}.
\]
This matches the exponent in (5). In a two-shore collision
every used triple appears at least twice among the \(2m\) slots
by its private prime, so \(E_m(U)\asymp_m N^{-3m}\) by occupancy
count and the diagonal lower bound. Again the sharpness of the
**pointwise method** coexists with full AC, not with a false
AC counterexample.

## Audit and next decision

The hereditary Gram restriction and its random-palette spanning
were independently checked, as was color-tag second-moment
accounting (including constant factors for disjoint pairs, fixed
size row sampling, and marked tags). The small-direction packing,
weighted forest argument, exact short-product dictionaries, and explicit terminal fixture use the
actual endpoint distinctness hypotheses. Computational probes
are separate from proof: one complete rational \(N=3\) triple
fixture has 27 records, 54 distinct positive endpoints and
exactly 54 ordered words at \((3,1,8)\) among 19,683 ordered triples.
A matching-pattern check of the tagging proof tested the overlap
cycle inequality at \(\ell=1,2,3,4\) (1,455,272 finite patterns). Separate checks covered 2,000 triple-parameter choices and 72 finite trade-pattern cases, with zero violations.
No Lean certificate.

**Remaining task.** Pure global descent to polylogarithmic rank is
not an easier universal intermediate in the form above. A route
has to ignore or quotient out the independent color augmentation,
or control jointly weighted continuations by physics/certificates
such as (4)–(5). We have no proof that an arbitrary heavy law
admits suitably small reverse degree/pair load, or that its weighted
mass is forced onto a small-direction sector. No unrestricted
Shifts or AC proof is claimed.
