# Shifts: finite uniform gain, local-place re-gauging, and numerical defects

Dot-2 only. Starting HEADs: Dot-2 5c61cfc, Dot-1 8ea9432, Astra 1797456. At final branch check Dot-1 had advanced to 2ca63a0; the Astra head was unchanged.
Six GPT-6.2 Astra Ultra workers: reciprocal incidence, geometric multiplicity,
terminal packing, counterexamples, local-place elimination, independent audit.
GPT-6.3 Astra Persistent did not start. No Codex session, paid API, merge or
writes to the other two branches. No Lean certificate is claimed.

**Status.** The original rational Shifts is OPEN. There is a larger unconditional
finite moment range with one center, an exact bounded-rank re-gauging on
specified sectors, and a sharper weighted obstruction to numerical defect
prediction. None gives a linear-in-m decay rate as m tends to arbitrarily
large fixed values.

Use the [original AC](https://github.com/redlydi/Erdos-Sum-Product-Research/blob/605e7a0d0697427c77049e6c28ab3d9982fe3093/proofs/affine-collision-test.md):
\(\rho=1/300000\); \(N\) distinct nonzero rational shifts \(h\) of either
sign, \(M=bN^2\) genuine positive endpoint-disjoint records per row,
\(b\le N^B\), fixed centers \(c_i\), and \((h,u=x/c_i,v=y/c_j)\).
Write \(U\) for the normalized physical uniform law, \(U_{\rm raw}\) for
\((h,x,y)\), and \(\widetilde U\) for the augmentation by the two actual
centers. Write \(E_m(\mu)=\|\widehat\mu\|_{2m}^{2m}\) on the compact dual
of the finitely generated group supporting the finite experiment.
All assertions with arbitrary fixed \(m\) mean \(N\to\infty\) afterwards.
Convolution moments of a probability law are nonincreasing.

## 1. Hereditary second moment on the physical surface

Let \(S\) be any \(n\)-point subset of the positive plane off \(y=x\), with
both coordinate projections injective. For \(g(x,y)=(y-x,x,y)\), the
number of \(g(P_1)g(P_2)=g(P_3)g(P_4)\) is
\[
                        O(n^2\log(2n)).                 \tag{1}
\]
Group notation means additive first coordinate and multiplicative legs.
No hypothesis about rationality, number of rows or points per row is
used. The diagonal contributes \(\gg n^2\).

Fix \(P=(x,y)\) on one shore and choose \(R=(u,v),T=(a,d)\) on the other.
Their remaining partner is pinned by the products. The height constraint
is equivalent to \(x(v-y)(d-y)=y(u-x)(a-x)\). A chosen point equal to
\(P\) accounts for at most \(2n^2\) choices. Otherwise the two slopes
\(s,t\) based at \(P\) are nonzero finite and \(st=y/x\).
Write \(d_P(s)\) for the number of other points in the corresponding
line. The exceptional partner slopes \(1,y/x\) give altogether at most
\(2\sum_P r_{y-x}s_{y/x}\le2n^2\), where \(r_h,s_q\) are row and ray
sizes. Indeed \((h,q)\) identifies \(P\) for \(h\ne0\).

For two lines with at most \(\sqrt n\) points, use \(2ab\le a^2+b^2\)
and the involution \(s\leftrightarrow (y/x)/s\); the bound is the sum
of \(k(k-1)^2\) over such lines with \(k\) points, \(O(n^2\log(2n))\)
by dyadic [Szemerédi–Trotter](https://trotter.math.gatech.edu/papers/38.pdf).
For a line \(\ell:y=sx+a\) with \(s\ne0,1,\ a\ne0\), a point
\(Q=(X,Y)\) can be on the partner line of at most two anchors on
\(\ell\), since their abscissae solve
\[
s(s-1)x^2+[s(X-Y)+(s-1)a]x+a X=0 .
\]
Thus that line contributes at most \(2n|\ell\cap S|\). There are
\(O(\sqrt n)\) lines with more than \(\sqrt n\) points. Their total
incidences are \(O(n)\): if an incident point meets \(d\) such lines,
charge at most \(1+\binom d2\), and two distinct lines meet at most
once. This proves (1), including signed heights.

For arbitrary complex weights \(w\) on this same set,
\(\|\widehat w\|_4^4\ll(\log(2n))^3\|w\|_2^4\).
Take absolute values in the collision expansion, apply (1) to
each weight superlevel set, then Minkowski and the discrete
\(\ell^{2,1}\) to \(\ell^2\) comparison. The latter follows from
Cauchy–Schwarz after ordering the weights and using coefficients
\(\sqrt j-\sqrt{j-1}\), whose squares have sum \(O(\log(2n))\).
A fixed gauge pair just translates group labels and preserves this
cell bound. In particular with uniform weight and nonempty gauge cells
of sizes \(n_{ij}\), a stronger direct use of (1) and Minkowski gives
\[
 E_2(U)\ll {\log(2n)\over n^4}\Big(\sum_{ij}\sqrt{n_{ij}}\Big)^4,
 \quad n=bN^3,
\]
hence \(E_2(U)\ll b^2N^{-6}\log(2bN^3)\); the always-valid atom cap
\(E_1(U)\le N^{-3}\) may be stronger for large \(b\).

## 2. A larger uniform range through the convex row moment

Theorem 1.1 of [Cushman–Demeter–Wu, arXiv:2608.12316v3](https://arxiv.org/abs/2608.12316v3)
bounds the number of three-fold equal sums on any strictly convex real
graph on \(s\) distinct abscissae by \(O_\epsilon(s^{3+\epsilon})\),
with a constant independent of the graph. For a fixed genuine row,
\((\log x,\log y)=(t,\log(e^t+h))\). Its second derivative is
\(h e^t/(e^t+h)^2\) on its domain. Reflect the second coordinate if
\(h<0\), which preserves every equality. The row log map is injective
and the uniform normalized two-leg row law on \(s\) raw records
has \(L^6\) Fourier norm at most \(C_\epsilon s^{-1/2+\epsilon/6}\).

Condition on the two ordered lists of sampled shifts. If their sums
agree, any fixed numerical raw product ratio has probability
\(\ll_\epsilon M^{-3+\epsilon}\) for \(m\ge3\), by Hölder on the
two-leg Fourier integral using six factors in \(L^6\), the rest in
\(L^\infty\) (at most one). The probability of equal height sums is
at most \(1/N\) by exposing the last draw. Thus
\[
 E_m(\widetilde U)\le E_m(U_{\rm raw})
       \ll_\epsilon N^{-1}(bN^2)^{-3+\epsilon}\qquad(m\ge3).      \tag{2}
\]
This is a finite gain, not an all-moment decay slope. For \(b=1\)
it implies the original strict threshold with the uniform measure
for every fixed integer \(3\le m\le1{,}049{,}999\) by taking
\(2\epsilon<7-2\rho m\); \(m=2\) follows from (1).
The endpoint \(m=1{,}050{,}000\) is not inferred from (2) alone; the additional estimate below does give this endpoint.

For arbitrary gauges, on each row split into fixed gauge-pair cells
with sizes \(s_{h,ij}\). In a cell, multiplying by gauge constants is
a real translation in log coordinates, so the same \(L^6\) bound
applies. Define \(a_h=N^{-1}\min\{1,C_\epsilon M^{-1}
\sum_{ij}s_{h,ij}^{1/2+\epsilon/6}\}\).
The \(L^{2m}\) norm of each row probability Fourier transform is
instead bounded by the \(6/(2m)\)-th power of its \(L^6\) bound.
Consequently the uniform energy is bounded by the weighted
height collision count with weight
\(N^{-1}(Na_h)^{3/m}\) at \(h\), integrating the \(2m\) normalized
row factors by Hölder. In particular, if every row uses at most
\(L\) nonempty ordered gauge cells, then
\(E_m(U)\ll_\epsilon N^{-1}\min(1,C_\epsilon(L/M)^{3-\epsilon})\)
for \(m\ge3\), by summing cell norms by concavity and using the
uniform height bound. Short-moment savings do not multiply when
one only knows the global terminal.

### A polynomial saving per doubling of the moment (not per unit moment)

There is an absolute \(\delta>0\) such that, for all sufficiently large
\(n=bN^3\), the uniform raw law \(\mu\) satisfies
\(E_{2k}(\mu)<n^{-\delta}E_k(\mu)\) for every \(k\ge1\).
The same statement holds on one raw fixed-gap row of size \(n\),
using the two-leg group. This extends the fourth-moment idea by applying
truncation at the **actual** squared norm rather than the diagonal
scale of a prescribed \(k\).

Let \(p=\mu^{*k},e=\sum p^2\). Suppose
\(\|\widehat p\|_4^4\ge e n^{-\delta}\). Set \(a=2\delta\). Atoms
\(p(z)>e n^a\) have total mass at most \(n^{-a}\); on the atoms
\(p(z)<e n^{-a}\) the squared norm sums to at most \(e n^{-a}\).
The fourth Fourier norm power of each tail is at most the squared
\(L^1\) mass times the squared \(\ell^2\) norm, by convolution
Young. Minkowski leaves \(\gg e n^{-\delta}\) on the shared
middle support \(X\). Here \(|X|\le n^a/e\) and each weight is
at most \(e n^a\). Positivity in the energy expansion gives
ordinary additive energy \(\gg e^{-3} n^{-\delta-4a}\); in
particular \(|X|\gg e^{-1}n^{-(\delta+4a)/3}\).
Thus the energy relative to \(|X|^3\) is at least
\(c n^{-\delta-7a}\). Use [polynomial Balog–Szemerédi–Gowers](https://arxiv.org/abs/2308.10245)
and Plünnecke–Ruzsa, then weak torsion-free PFR
([Green–Manners–Tao, Corollary 1.12](https://doi.org/10.1002/rsa.21252)
combined with [Gowers–Green–Manners–Tao](https://arxiv.org/abs/2311.05762)).
A subset of \(X\) of size \(\gg e^{-1}n^{-C\delta}\) lies in a single
coset of a subgroup of rank \(O(\delta\log n)+O(1)\).
Here the ambient group generated by the finite rational data is free
abelian of finite rank; intersecting the rational affine span from
weak PFR with its integer lattice gives the claimed coset.
Every atom in the subset has weight at least \(en^{-a}\), so
this coset carries \(p\)-mass \(\gg n^{-C'\delta}\).
Conditioning on the first \(k-1\) draws gives a translate of the
same coset with at least that much \(\mu\)-mass.

However, in any given height row, projection of such a coset to the
two raw legs, followed by coordinate scaling to \((-x/h,y/h)\),
is contained in a multiplicative group of rank at most one more.
By [Beukers–Schlickewei, Theorem 1.1](https://webspace.science.uu.nl/~beuke106/s-units.pdf)
it meets the equation \(y/h-x/h=1\) in at most \(2^{8(r+2)}\) points
if the starting rank is \(r\). Summing at most \(N\le n^{1/3}\)
rows gives coset mass \(O(n^{-2/3+C''\delta})\) (or \(O(n^{-1+C''\delta})\)
on one row). Choose absolute \(\delta\) so \((C'+C'')\delta<2/3\).
This contradiction is uniform in \(k\): no parameter in
the proof depends on the minimal atom of \(p\) or on \(k\).

Consequently for \(m\ge3\), (2) for the raw law gains a further
factor \(n^{-\delta\lfloor\log_2(m/3)\rfloor}\); in particular
\(m=1{,}050{,}000\) and an additional fixed range pass at \(b=1\).
The single-row version also improves \(F_m(M)\) by a factor
\(M^{-\delta\lfloor\log_2(m/3)\rfloor}\), usable after the cyclic
gauge reduction. The gain grows logarithmically, not linearly, in
the moment. No assertion about a consecutive-moment increment is
justified by this argument.

## 3. Exact re-gauging by local height shells

Choose finitely many primes \(p\); their number is fixed before \(N\)
in all constant-factor assertions. For an actual record let
\(k=v_p(x),\ l=v_p(y),\ t=v_p(h)\), with \(v_p(h)=v_p(|h|)\).
Assign any one valid type \(R:k=l,\ S:k=t,\ T:l=t\);
the ultrametric inequality for \(y-x=h\) ensures there is one.
Fix a joint type sector, and use the original subprobability on it.

Additive height frequency can be restricted to valuation shells
without a growing cost. Clear a common denominator of all heights.
On the circle dual of the resulting integer coordinate, projection
to frequencies divisible by \(p^j\) is conditional expectation onto
the sigma algebra invariant by translation by \(1/p^j\).
Consecutive differences give the valuation shells and the
martingale square function gives
\(\|F\|_{2m}\ll_m\|(\sum_k |F_k|^2)^{1/2}\|_{2m}\).
There is no zero height atom. Spectator Fourier coordinates pose no
change by integrating the bound; Hilbert-valued square functions
can be applied successively to a fixed list of commuting prime
shell operators. Expanding the power of the squared function
counts real collisions whose paired slots on the two shores
have the same shell in each chosen prime. Coefficients here are
nonnegative subprobabilities, so dropping restrictions after
re-gauging only increases the count.

Suppose \(c_i=c_*\prod_{\nu=1}^r q_\nu^{a_{i,\nu}}\) with independent
positive rational generators and integral exponents. Put
\(L_p=(v_p(q_\nu))_\nu\), and let \(\Delta A,\Delta D\) be the
differences of the start and end exponent sums between shores.
On matched-shell collisions, the rows
\((L_p,-L_p),(L_p,0),(0,L_p)\) for \(R,S,T\) respectively annihilate
\((\Delta A,\Delta D)\). In types \(S,T\) the offset cancels because
the height valuations match slotwise; there is no assumption
that valuations are functions of the terminal height sum.
For a sector whose rows span dimension \(2r\), all numerical gauge
defects are exactly neutral. Its energy is at most \(C_{m,\#p}\)
times (2), and also at most that constant times the maximum energy
of a genuine same-N one-center restriction (Jensen over \(N^2\)
records in each raw row). A fixed union of such sectors combines
by Fourier Minkowski. This does not require bounded exponent
ranges or a height bound.

For *arbitrary rank-one gauges* take one prime with \(v_p(q)\ne0\),
choosing \(c_*\) among the existing centers. On type \(R\),
\(\Delta A-\Delta D=0\); assign both endpoints of each record its old
start center. On type \(S\), matched shells give \(\Delta A=0\);
assign every start the fixed center \(c_*\), retaining end centers.
On type \(T\), fix the end centers instead. Drop restrictions after
each reassignment. All three are genuine full physical configurations
with the same number of records and no new center values. Thus
arbitrary rank one reduces, up to \(C_m\), to common-per-edge or
one-sided gauges. These residual cases are not claimed solved.

One may additionally use real dyadic shells \(\lfloor\log_2|h|\rfloor\)
on the cleared height frequencies, separating signs and applying
the real dyadic Littlewood–Paley square function. Positive \(h\) has
real type \(R:|\log(y/x)|\le\log2\) for \(x\ge h\), otherwise type
\(T:y/|h|\in[1,2]\); negative \(h\) reflects this with \(S\).
With paired shells, the relevant real form is bounded by
\(3m\log2\); a different finite type at rank one makes the number
of numerical two-leg defects \(O_m(1+|\log q|^{-1})\), even for
superlacunary exponents. Each prescribed raw numerical ratio costs
at most \(E_m(U_{\rm raw})\) by lagged Cauchy, giving uniform loss
only when \(q\) is uniformly separated from \(1\).

### Rank one: remove the whole gauge cost on each single row

Fix one row \(h\) and a prime \(p\) with \(v_p(q)\ne0\).
Use the three preceding finite types, giving ties \(k=l\) to \(R\).
The auxiliary rational \(r\) on each type is a \(p\)-unit, never \(1\):
\[
 R:\ r=x/y,\quad v_p(1-r)=t-l;\qquad
 S:\ r=-x/h,\quad v_p(1-r)=l-t;\qquad
 T:\ r=y/h,\quad v_p(1-r)=k-t .
\]
Indeed in \(S\) one has \(l>t=k\), and in \(T\) one has \(k>t=l\).
For \(R\), \(k=l\le t\). Negative \(h\) causes no change and the
auxiliary unit is allowed to be negative. Crucially, for each fixed
type, adding \(r\) as an extra multiplicative label does not change
the sector energy: the original normalized collision already implies
\(\Delta(A-D)=0\) in \(R\), \(\Delta A=0\) in \(S\), or \(\Delta D=0\)
in \(T\), respectively by taking valuations and using fixed \(h\).
It therefore implies equality of the product of \(r\).

Now replace the additive height shells by a filtration in the
auxiliary product coordinate. In the discrete group of \(p\)-unit
rationals let \(H_0\) be that entire group and
\(H_j=\{r:v_p(1-r)\ge j\}\) for \(j\ge1\).
Each \(H_j\) is a subgroup. Frequency projection onto \(H_j\)
is conditional expectation by averaging its annihilator on the
compact dual. Martingale differences are the exact residue depths,
including depth zero. For our finite set these depths are finite
and there is no \(r=1\) atom. The same square-function expansion
pairs opposite depths slotwise. In \(R\) this matches \(\sum l\)
and then also \(\sum k\). In \(S\) it matches \(\sum l\), with
\(\sum k=mt\) already fixed; \(T\) is symmetric. Both exponent
defects now vanish. Drop the depth constraints from the actual
raw collision count and use Minkowski on the three type sectors.

Therefore for every fixed \(m\) and every true row,
\[
 E_m(U_{h,\rm normalized,\ legs})
       \le C_m E_m(U_{h,\rm raw,\ legs}) .                 \tag{3}
\]
The constant is uniform in \(p,q\), exponent ranges, signed gaps and
all endpoint heights. Fourier Hölder conditional on both height
lists then gives, for full rank-one Shifts,
\(E_m(U)\le C_m E_m(U_h) F_m(M)\), where \(F_m(M)\) is the
worst single-gap raw mixed uniform energy on \(M\) points. It gives
the bound (2) also for the normalized energy when \(m\ge3\).
Equivalently, on a fixed row the estimate remains true if one
quotients the two raw legs by the entire cyclic group
\(\Gamma=\langle q\rangle\), not just by the actual assigned gauge values.
Indeed the unit-valued product defect of the observable \(r\) initially
belongs to \(\Gamma\cap\ker v_p=\{1\}\), and everything after that is
identical. This quotient statement holds for arbitrary nonnegative
weights. Also the global rank-one type \(R\) sector above reduces at
same order directly to raw even across different rows: \(x/y\) is
observable independently of \(h\); combine the additive height shells
and the multiplicative \(r\)-depth shells. Their paired equality gives
matched sums of \(v_p(h)-v_p(1-r)=v_p(x)=v_p(y)\).

For the global \(S,T\) sectors, a same-order reduction to raw holds
if a fixed collection of prime valuations separates the actual height
names (or finitely many classes have that property). Apply additive
square functions first, forcing paired height names. In the resulting
square-function integral, enrich each named height component by its
auxiliary \(r\); this changes no count, because matching height names
and a normalized collision already force matching products of \(r\).
Apply Hilbert-valued unit-depth square functions to this vector of
named components. Equal depth and height lists then imply exact raw
products. Fixed-rank multiplicative height sets are covered after
splitting signs: choose a full-rank set of valuation coordinates.
We do not have this stronger global transfer for arbitrary heights.

For arbitrary gauge sets, one may also fix any cyclic \(\Gamma\)
and use the number of numerical two-leg defect tuples **modulo**
\(\Gamma\) as the menu size on a fixed row. Each fixed quotient
defect is bounded by the neutral quotient energy by Cauchy–Schwarz;
(3) bounds that by true raw energy up to \(C_m\). Fourier Hölder
combines heterogeneous rows. This permits superlacunary cyclic
variation with no extra price when the defect menu in the other
directions remains small.

The reduction is at fixed \(m\) and does not prove a sufficient
linear-in-\(m\) bound for \(F_m\).
For a fixed higher rank, the same fixed-row argument applies in a
sector if the valuation vectors of chosen primes of **one** common
type already span the rank. First that type's exponent form is
forced, so the common auxiliary coordinate is observable; then
the paired residue depths at those primes force the other form.
This does not cover arbitrary sectors with competing types.

**Higher-rank one-step quotient descent.** For a finitely generated
group \(\Gamma\) at a prime \(p\), let
\(\Gamma_0=\Gamma\cap\ker v_p\). Fix one row and one type, and restrict
to depth \(v_p(1-r)<K\). A quotient collision implies a unit defect
for \(r\) in \(\Gamma_0\). There are at most
\(I=|\operatorname{im}(\Gamma_0\to(\mathbb Z/p^K\mathbb Z)^\times)|\)
residual values. Augment by \(r\bmod p^K\); the fixed-defect
Cauchy–Schwarz bound shows the original energy is at most \(I\) times
the augmented energy. The unit subgroup martingale in the finite
residue group now pairs the depths exactly (truncation avoids depth
\(\ge K\)). As above, both raw quotient defects have zero \(p\)-valuation
and belong to \(\Gamma_0\). Thus the energy of the type-restricted
\(\Gamma\)-quotient is at most \(C_m I\) times its
\(\Gamma_0\)-quotient energy. This step can be iterated at rank-reducing
primes, partitioning into their types by Minkowski; it exhibits a
real obstruction (depth or a large unit residue image), not a
uniform bound on those indices. Rank one has \(I=1\) for any \(K\).

## 4. Weighted block menus and harder-to-predict rooted decoders

At order \(m\), mark \(1\le t\le m\) of the physical draws (any
predetermined locations/signs). Given all marked addresses, allow
a list of \(J\) numerical two-leg defect values. If the list
captures a fraction \(\beta\) of actual collision mass,
\[
 \beta E_m(U)\le\sqrt{J\,E_t(U)\,E_{2m-t}(\widetilde U)}.          \tag{4}
\]
The incomplete signed word has joint law \(f(z,g)\) of the
normalized group product and center ratio, with squared norm
\(E_{2m-t}(\widetilde U)\), by taking a difference of two independent
copies. A marked word with terminal \(z\) can see at most \(J\)
guesses for the required \(g\) at \(-z\) (its actual centers just
translate the menu). The mass is at most \(\sqrt J\|f(-z,\cdot)\|_2\).
Average and apply Cauchy–Schwarz to the signed marked terminal law,
whose squared norm is \(E_t(U)\). No divisibility condition on \(t\);
there is no assumption of independence after conditioning on collision.

A geometric improvement in (4) at \(t=1\) comes from true label
multiplicity. On a given row, a distinct normalized label \(h,u,v\)
has one line \(vY-uX=h\) through one gauge-grid point \((c_i,c_j)\)
for each occurrence. Distinct actual occurrences have distinct points
there; merge equal numerical gauges. With \(M=bN^2\) records,
the sum of squared multiplicities in that row is
\(O(t_0M+b^4/t_0+b^3)\) for \(2\le t_0\le b\): truncate at \(t_0\)
and integrate the rich-line bound \(O(b^4/s^3+b^2/s)\) for \(s\)
through \(b\). Below \(b\ll N^{2/3}\), the simpler pair count
\(O(M+b^4)\) suffices. For \(b>N^2\) keep the trivial bound.
After normalization,
\[
  E_1(U)\ll N^{-3}\min(1,b^{-1}+\sqrt b/N+b/N^2).               \tag{5}
\]
At \(b\asymp N^{2/3}\), this gains \(N^{2/3}\) over the
worst individual atom bound used in the previous checkpoint.
If all true one-center restrictions pass at \(2m-t\), the previous
Jensen bound and (4) give
\(\beta\le N^{\rho t}\sqrt{J E_t(U)}\) under a literal order-\(m\) failure.

**Row-disjoint rooted packings.** Suppose \(E=E_m(U)\ge N^{-2\rho m}\)
and all one-center restrictions pass at \(2m-1\). For all but \(o(1)\)
of collision-weighted actual roots \(a\), independently of any
support-only model, one can find
\[
 N^{\min(1-2\rho,(3-2\rho)/(d-1))-\epsilon}
\]
mutually row-disjoint root decoders whose numerical center vectors
avoid every nonzero integer relation of coefficient \(\ell^1\)-size
at most \(d\), for each fixed \(d\ge2,\epsilon>0\) with positive exponent
(use an integer floor). To see this, let \(p(a)=\sum_g f(\ell(a),g)\);
under the root law \(U(a)p(a)/E\), \(p(a)<EN^{-\delta}\) has mass at
most \(N^{-\delta}\). Since \(U(\ell=z)\le N^{-3}\), on the remaining
roots the mean of \(\sum_g(f(\ell(a),g)/p(a))^2\) is at most
\(N^{-3+2\rho+\delta}\), by the augmented \(2m-1\) estimate.
Markov bounds the conditional squared norm by \(N^{-3+2\rho+2\delta}\)
outside an additional \(N^{-\delta}\). With one decoder slot in a
specified row the conditional mass is at most
\(N^{-1} E^{1-1/m}/p(a)\) by the Fourier sup bound on \(2m-2\)
remaining signed factors. Repeating an internal row costs
\(O_m(N^{-1}E^{1-3/(2m)}/p(a))\), exposing two slots first.
After \(k\) choices exclude their rows and the root row, and
exclude \(O_d(k^{d-1})\) vector values that create a relation:
the power at the new vector is fixed and injective in
\(\mathbb Q_{>0}^2\). Cauchy–Schwarz bounds the forbidden vector mass
by the square root of the product of menu size and conditional
squared norm. Both exclusions cost \(o(1)\) with small
\(\delta\) relative to \(\epsilon\). Bounded-order dissociation
does not entail unbounded multiplicative rank. For raw numerical
products as well, run the same exclusion on their translate by the
fixed root legs (a second menu of the same size).

Here is a version that survives random small palettes, with the
root fixed before sampling. Take \(2\rho<\eta\le1\), choose one
uniform representative in each row, and independently assign
rows to \(\lfloor N^{1-\eta}\rfloor\) bins. Within most bins the
same typical root has
\(N^{\min(\eta-2\rho,(3-2\rho)/(d-1))-\epsilon}\) such repairs.
First throw away nonrainbow decoders and those using the root row as
above. For a fixed bin and a fixed rainbow word of length \(L=2m-1\),
its inclusion probability is \(q_0^L\), \(q_0\asymp N^\eta/(N M)\).
Multiply each retained word weight by \(q_0^{-L}\). Two overlapping
words contribute only if their shared rows choose identical addresses.
Given a first bridge, requiring a second to contain \(j\) prescribed
identical addresses and to hit the root costs at most
\((N M)^{-j}E^{(2m-1-j)/(2m)}/p(a)\).
The relative variance, and the expected normalized bridge-pair
shared-row weight, are thus \(O_m(N^{2\rho-\eta+O(\delta)})\).
This gives concentration and a small shared-row cost in most bins
in probability, without requiring the bins to be independent.
For a bounded relation among \(d'\ge2\) row-disjoint bridges the
importance weights cancel exactly in expectation. Two nonzero
pivots have injective power maps, so convolution and Cauchy bound
the probability of a fixed relation by the root squared norm
\(\kappa\); unary exclusions cost at most \(\sqrt\kappa\).
On bins of mass at least \(p(a)/2\), select twice the proposed
number of bridges and delete one per conflict. Relative to the
number selected the expected row clash count and the expected
relation count tend to zero; apply Markov over random bins
and bridge draws. This proves existence in most bins with high
probability. It gives no numerical contradiction to a failed
energy threshold.

## 5. True passing fixtures and a conditional heavy-defect lift

**No-incidence shortcut: AP heights and maximal hidden defect entropy.**
Let \(N\ge2,\ b=16N^4,\ L=4N^3\). Assign each integer \(l\in[1,L]\)
to its unique block of \(4N^2\) integers at height \(h\in[1,N]\).
Set \(k=hl\le b/4\). The interval graph of edges \(i\mapsto i+k\)
on \([b]\) splits into paths and has a matching of at least
\((b-k)/2\) edges. Use \(b/4\) matching edges at this \(l\).
Take centers \(S+i\) for \(i\in[1,b]\) and actual records
\[
           (x,y)=((S+i)/l,(S+i+k)/l).
\]
The gap is \(h\), exactly \(bN^2\) records lie in each row, and
all endpoints are distinct: for different denominators \(l,l'\),
coincidence would give \(S(l'-l)=li'-l'i\) with the right side
bounded by \(2Lb\). Within one denominator this follows from
the matching. Take the positive integer \(S=(2b+2)^{4N^2}\).
For every fixed order and sufficiently large \(N\), equality of
products of \(S+i\) of equal bounded degree forces equality of
index multisets. Expand in base \(S\) (all integer coefficients
are smaller than \(S\)) and use unique factorization of the
resulting polynomials. The normalized shape is exactly \((1/l,1/l)\).

The ratio collision probability for products of \(m\) iid uniform
\(l\)'s is at most \(L^{-m}\max_{a\le L^m}d_m(a)=N^{-3m+o_m(1)}\)
by the usual fixed-order divisor bound. Diagonal choices yield the
matching exponent, whereas the height sum alone has energy
\(\asymp_m N^{-1}\). Thus this is a genuine passing family, not a
counterexample to AC. Nevertheless, condition on **both full
ordered normalized words** and on any projected collision.
The \(2m\) hidden starting indices are independent uniform on
specified sets of size \(b/4\). Two independent decorations for
the resulting signed defect coincide only when the corresponding
cross-multiplied \(2m\)-factor products coincide. Conditional on the
first ordered multiset, the second has at most \((2m)!\) ordered
assignments. The conditional squared norm of the defect law is
at most \((2m)!(4/b)^{2m}\). Consequently a menu of \(J\) corrections
after allowing any arbitrary assignment to \(b'\) prototype gauges
captures at most \(\sqrt{(2m)!\,J}(4b'/b)^m\); each corrected value
lifts to at most \((b')^{2m}\) original values. The same proof for
any signed decoder length \(j\) gives \(\sqrt{j!\,J}(4b'/b)^{j/2}\).
This is an annealed statement conditional on actual projected words,
not independent resampling after observing the physical decoration.

**A distinct conditional inverse, preserving a near-threshold
normalized energy.** Start from a hypothetical original one-center
uniform failure \(E=E_m\ge N^{-2\rho m}\) at fixed \(m\ge2\).
Set \(f=U^{*(m-1)},g=U^{*m}\). A typical collision slot \(e\),
outside collision-weight \(1/\log N\), has
\(\langle T_e f,g\rangle\ge E/\log N\).
Push to \(r=x/y\) using fiberwise \(\ell^2\) norms \(F,G\) of \(f,g\);
Cauchy–Schwarz gives
\(\langle T_rF,G\rangle/(\|F\|_2\|G\|_2)
\ge E^{1/(2m)}/\log N\).
There are \(O_m(\log N)\) nonempty dyadic weight levels per law:
every nonzero fiber norm is at least the minimum positive input
word weight. Thus each good \(r\) has at least one pair of level
sets \(A,B\) with
\(|rA\cap B|\gg_m \sqrt{|A||B|}N^{-\rho}/\log^3 N\).
For \(A\cup B\), the relative intersection with its translate is
\(\gg_m N^{-2\rho}/\log^6N\), since a level intersection cannot
exceed either cardinality. Equalize all \(O_m(\log^2N)\) candidate
set sizes within a constant factor by taking disjoint rational
multiplicative translates, then unite these, disjointly again.
We get one set \(T\) of polynomial size (its exponent can depend
on the fixed starting \(m\)) with
\(|T\cap r^{-1}T|\ge |T|N^{-2\rho-o(1)}\) for every good record.
Taking additional disjoint translates preserves this guarantee.

Delete rows with fewer than \(N^{2-2\rho}\) good records. The additional
deleted good physical mass is \(\le N^{-2\rho}\). Under literal
failure any marked event of physical mass \(a\) has collision
mass fraction \(\le a E^{-1/(2m)}\), by the \(2m-1\) residual
Fourier supremum. Thus the restriction to good dense rows retains
\(1-o(1)\) of the collision mass, and there are at least
\(N^{1-\rho-o(1)}\) such rows. Set \(N'=\lfloor N^{1-3\rho}\rfloor\)
and \(R=\lceil N^{3\rho}\rceil\). After multiplicative copies take
\(|T|\) divisible by \(R\).
Sample \(N'\) such rows and \(R(N')^2\) good records per chosen row.
Averaging these physical laws dominates the retained original
subprobability, hence by convexity there is a choice retaining
energy at least \((1-o(1))E\). In each selected source record of
ratio \(r\), choose \(|T|/R\) allowable starts \(s\) with \(t=rs\in T\).
Replace its raw endpoints by \(x(1+Ss),y(1+St)\); the gap is
unchanged. Start and finish gauges are the old common gauge
times \(1+Ss\) and \(1+St\). Thus there are \(b'=|T|\) numerical
gauges available, exactly \(b'(N')^2\) physical records per row,
unchanged normalized law, globally distinct raw endpoints for
generic positive integer \(S\), and no externally assigned
noise coordinate. Finite exclusions of \(S\) make numerical
product equalities equivalent to polynomial identities through
any preset bounded order. They imply equality of both tag
multisets by factorization, even with original raw endpoints
as nonzero coefficients; the constant terms additionally
identify the old raw products.
The lift has energy at least \((1-o(1))N'^{-2\rho m/(1-3\rho)+o(1)}\).
This is a loss in exponent. It does not construct an unconditional
failure, and no assertion about fixed \(B\) for all starting \(m\)
follows.

For every genuine restriction to \(c(N')^2\) records per row with
any new \(c\) numerical prototype centers, its uniform moment
obeys
\[
 E_j\le (N')^{-1}\big(j^2 c/(N')^2\big)^j
\]
for each fixed tested order \(j\). To see this, condition on the
target and an ordered height list (there are at most \((N')^{j-1}\)
lists with the specified sum). Re-gauging allows up to \(c^{2j}\)
different raw product pairs. Each pair fixes both tag multisets.
There are at most \(j^2\) tag pairs per slot; given a row and pair
\(s,t\), \(r=t/s\ne1\) and the raw source is uniquely determined
by \(x=hr/(1-r)\). Normalize by \((c(N')^3)^j\).
In particular all one-center restrictions of this *lift* pass.
If the chosen re-gauging uses only \(G\) possible ordered
prototype pairs per row, replace \(c^{2j}\) with \(G^j\).
Also the tag set can be amplified polynomially so that a uniformly
chosen one-per-row physical transversal has all its tag names
distinct with probability \(1-o(1)\), even conditional on the
entire source transversal (union bound over pairs of rows).
On such a transversal every subsequent palette simultaneously
has at most \(j!\) ordered words per numerical gauge product
and chosen side. This is a genuine obstruction to concluding
contradiction from numerical product diversity on a randomized
palette alone, conditional on the specified one-center failure.

## 6. Virtual constant-gauge extraction

Let a fixed positive rational pair \((s,t)\) satisfy \(tv-su=h\) for a
physical fraction \(\delta\) of the original labels, whether or not
either number is the original assigned center. Then this subset
contains an exact one-center submodel with \(N'=\lfloor c\delta N\rfloor\)
true rows and \((N')^2\) disjoint virtual pairs in each row, for small
absolute \(c>0\) and \(\delta N\) large. Indeed there are at least
\(\delta N/2\) rows with \(\delta bN^2/2\) records on the chart.
The new endpoints \(su,tv\) are incident with at most \(2b\) actual
records per value: within each original gauge, an endpoint is
determined and globally unique. After at most \(2(N')^3\) previously
used virtual endpoints, only \(O((N')^3/(\delta N^2))\) rich rows
have lost \(\delta bN^2/4\) records. One can choose each next row
and greedily find \((N')^2\) disjoint pairs, deleting at most \(4b\)
records at one selection. Collisions of all iid laws transfer
exactly because the rescaling factors \(s,t\) are constant.
This is meaningful for dense charts, but the existence of a
sufficiently dense rational chart does not follow from uniform
failure, and the construction itself is not a universal proof.

## Verification and next bottleneck

Independently checked: reciprocal secant algebra and both incidence
ranges, both signs of the convex row, martingale shell projections
(including residue depth zero), block list conditioning, and the
rooted packing exponents. Exact integer smoke checks: 624240
reciprocal identity tests, 229008 partner-polynomial tests, and
37040 actual rational pairs at \(N=2,3\) for the AP fixture, with
no duplicate endpoints. These are checks of identities and finite
fixtures, not proofs by computation. No Lean compilation was run.

The concrete remaining issue is to obtain a linear-in-\(m\) upper
bound for all fixed large moments of arbitrary mixed translated
rational row laws or to exploit actual joint height information
in a way that avoids this benchmark. At arbitrary gauge rank,
one must also control sectors not covered by the local-place
rank test or dense virtual extraction. Bounds relying only on
gauge product entropy, even at a genuine projected terminal,
cannot handle this step. No full Shifts or new Erdős–Szemerédi
proof is established here.
