# Shifts: joint weighted counts, local rank, and the two projections

**Status:** six GPT-6.2 Astra Ultra in one focused pass. New weighted
criteria, exact valid obstruction to testing the projections separately,
and unconditional fixed-block savings. No unrestricted proof or actual
counterexample to Shifts AC. No Lean certificate, Codex task, paid
external API, merge, or schedule. Other branches were only read.
Starting commits: Dot‑2 4a9cd24, Dot‑1 89c0c4d9, Astra 17974561.

We use the [original rational Shifts input](https://github.com/redlydi/Erdos-Sum-Product-Research/blob/605e7a0d0697427c77049e6c28ab3d9982fe3093/proofs/affine-collision-test.md)
and [physical uniform law](https://github.com/redlydi/Erdos-Sum-Product-Research/blob/f0714c912586555e95f71ec02c09bb67a2d1a29c/proofs/dot2-ac-focused-uniform-law.md).
There are \(N\) distinct nonzero shifts \(h\) with \(M=bN^2\)
true pairs \((x,x+h)\) per row, positive globally different endpoints,
fixed named gauge assignments, \(b\le N^B\), and \(n=bN^3\)
equally likely physical addresses. Labels are
\((h,u,v)=(h,x/c_i,(x+h)/c_j)\).
For fixed \(B\) the target is \(E_m(U)<N^{-2\rho m}\) for
arbitrarily large fixed \(m\), then sufficiently large \(N\), with
\(\rho=1/300000\). It is important not to confuse one terminal mass
with the probability of collision of two iid words.

## 1. Both projected weighted tests can pass through the same bottleneck

**True joint obstruction, not an AC counterexample.** There is
a sequence of complete Shifts configurations with a single center in
which the full uniform energy is essentially diagonal for every
fixed \(m\), but both projections \((h,u)\), \((h,v)\) have **the
same preselected projected terminal** with large mass on most of
the same random small row palettes. This persists after deleting
any prescribed polynomial menu of the indicated size of
bounded-complexity charts. The corresponding joint terminal does
not exist at all.

Let \(N=2^k\), \(d=2k\), and use the signed shift set
\(\{-N/2,\ldots,-1,1,\ldots,N/2\}\), allowed because shifts need be
nonzero, not positive. For each row and each \(a\in\{0,1\}^d\), put
\(L_{h,a}=3^h T_0\prod_{i=1}^{d}T_i^{a_i}\).
The \(T_i\)'s will be positive integers, with \(T_0\) sufficiently
large. If \(a_1=a_2\) take the plus pair
\((L_{h,a},L_{h,a}+h)\); otherwise take the minus pair
\((L_{h,a}-h,L_{h,a})\). Gauge \(c=1\) throughout.
These are \(N^2\) physical records in each row. Over the formal
variables, all endpoint polynomials are different (monomial
\(a\) and scaling \(3^h\) distinguish addresses within each
form; the constant distinguishes the ends of one record).
Choose the integers to preserve distinctness and positivity.

In \(\mathbb Q[T_0,\ldots,T_d]\), every translated term
\(L_{h,a}\pm h\) is irreducible, being primitive and linear in
\(T_0\) with nonzero constant term. Within one projection they
are nonassociate as \(a\) and the signed values \(h/3^h\)
identify the address. First-coordinate products therefore detect
every minus record's multiplicity; second-coordinate products detect
every plus record's multiplicity. For each \(N\) one can preserve
these implications for every word of order up to an arbitrarily
slowly growing \(m_N\to\infty\), by avoiding the finitely many
nonzero cleared collision polynomials. A finite union of proper
algebraic sets does not fill the positive integer grid above any
threshold (choose across sufficiently large finite boxes, using
the elementary polynomial zero bound). Thus for every fixed \(m\)
and large \(N\),
\[
 N^{-3m}\ \le E_m(U)\le m!N^{-3m}.
\tag{1}
\]

Now fix a sufficiently large even \(m\) and define
\[
 P=T_0^m\prod_{i=1}^{d}T_i^{m/2},\qquad H=0,\quad
 \beta_m=2^{-m}\binom{m}{m/2},\quad
 s_m=1+2\log_2(1/\beta_m).
\]
Choose \(m\) with \(s_m<\rho m\), possible since \(s_m=O(\log m)\).
On the plus-only uniform law, the first projection reaches
\((0,P)\) when the signed height sum is zero and each bit count is
\(m/2\). On the minus-only uniform law the second projection has
the same event. One bit is redundant (equal or complementary to
the first bit), so the probability is
\[
 p=\Pr[\text{height sum }0]\beta_m^{d-1}
      =\Theta_m(N^{-s_m}).
\]
The height factor is \(\Theta_m(1/N)\) because the uniform signed
distribution is symmetric and for even \(m\) the central mass is
the squared \(\ell^2\) norm of the \((m/2)\)-fold height law,
supported on \(O_m(N)\) integers and with maximum atom at most \(1/N\).
Both marginal tests therefore have AC-scale mass even though
the claimed joint value \((0,P,P)\) is impossible: any minus
record supplies a nonmonomial irreducible in the first product,
and any plus record does so in the second. Preserve the formal
inequalities to \(P\) as well when specializing. Signed rows
ensure this is not just the single-sign implication \(\prod y>\prod x\).

**Resistance to chart deletion.** For any number \(r\) of parameters,
among any more than \(2^r\) different addresses in one row there
are \(r+1\) linearly independent exponent vectors \((1,a)\):
a rank-\(\le r\) subspace has a set of at most \(r\) pivot
coordinates whose projection is one-to-one, hence contains at
most \(2^r\) such vectors. The corresponding monomials are
algebraically independent; the per-address nonzero scalar
and constant shift in either leg preserve that independence.
Any eligible family of functions in \(r\) parameters has
image dimension at most \(r\) and therefore satisfies a nonzero
relation on an \((r+1)\)-tuple. For algebraic branches the
same dimension bound holds on the locus of nonzero specialized
polynomials, since all fibers are finite. A rational dilation
can be counted as one additional parameter. There are finitely
many eligible tuples of chart equations at each \(N\) when the
coefficient height, degree and number of parameters are capped.
For example cap all three complexity exponents by a slowly
growing \(r_N=\lfloor\sqrt{\log N}\rfloor\) (coefficient height
at most \(N^{r_N}\)). For every assigned tuple of \(r+1\)
independent addresses with \(r\le r_N\), compose a nonzero
image relation with their independent coordinates and avoid
its nonzero polynomial in \(T\). This only enlarges the finite
excluded family. Thus each one-leg chart covers at most
\(2^{r_N+O(1)}=N^{o(1)}\) physical addresses per row, including
an extra dilation, even though its actual parameters can have
arbitrary height. Any prescribed \(J\le N^{2-\delta}\) such
systems with fixed \(\delta>0\) therefore delete only \(o(1)\)
of each physical row.

This deletion also loses only \(o(p)\) of the stated terminal mass.
Conditioned on that marginal terminal within either single
orientation, every slot's bit vector is still exactly uniform on
its orientation (independent centered column constraints), and
each height atom is \(O_m(1/N)\) by the maximum residual height
atom and the central lower bound. Thus conditioned prefix
mass hitting a deleted address in any one of the \(m\) slots
is \(o(1)\), and a repeated row likewise costs \(O_m(1/N)\).
Let \(p'\) be the remaining terminal mass including clean
and internally row-distinct restrictions. Then \(p'=(1-o(1))p\).

**The same most random palettes.** In each orientation law the
exponent coordinates and signed height distribution are symmetric
about their midpoint. For even \(m\) the terminal at that midpoint
has mass equal to the integral of the absolute characteristic
function to power \(m\). Consequently any prescribed \(j\) slots
on that terminal bridge have their atom probability at most
\(O_m((2N^{-3}p^{-1/m})^j)\) by conditioning those iid slots,
bounding the remaining Fourier coefficient by
\(p^{1-j/m}\) via Hölder, and dividing by \(p'\).
Choose independently one physical representative per row and
one of \(K\asymp N^{1-\alpha}\) colors, where
\(\alpha=2\rho+\epsilon<1\). On one specified color multiply
the originating clean terminal mass that survives by \((KN^2)^m\);
its mean is \(p'\). Two compatible words sharing \(j\) addresses
contribute an inflation of \((KN^2)^j\) to their relative second
moment; incompatible shared rows contribute zero. Using the
prescribed-address estimate and the constant number of ordered
matching patterns, the relative variance is
\(O_m(N^{s_m/m-\alpha})=o(1)\). Almost all palettes have size
\((1+o(1))N^\alpha\) and retain a fixed fraction of this mass.
The union bound on the two fractions of bad palettes makes the
statement simultaneous for the actual same random palettes.
Going back to U only inserts \(2^{-m}\), a fixed factor.
There is never a genuine joint word at \((0,P,P)\).
Thus even weighted one-leg terminal richness with the **same**
height/product target and the same palettes is insufficient to
force a weighted joint terminal. The result concerns testing the
full law's projections separately, not arbitrary hereditary tests
that can select an opposite-leg separating subfamily.

Here one may additionally impose private-prime congruences, which
make (1) hold at all moments rather than at all fixed test moments
eventually. For every translated binomial choose nonzero rational
values of the \(T_i\) on its rational hypersurface by solving
for \(T_0\), avoiding all other nonassociate binomials. Choose a fresh
prime, different from 3 and avoiding these denominators and nonzero
numerators, to which that point reduces. At this prime only that
binomial vanishes and all monomials are units.
Impose the respective independent residue classes by CRT.
Private primes dividing just one of the \(T_i\)'s can also be
prescribed, to distinguish the monomial counts exactly.
Positive integer lifts in a finite-index rectangular lattice
remain Zariski dense, so they can still avoid all the finitely
many chart obstructions and numerical endpoint equalities.

## 2. Unconditional powers for four and five actual positions

Fix an ordered list of \(\ell\) shifts, \(\ell=4\) or \(5\),
the two normalized products \(P,Q\), and the numerical aggregate
products \(C,D\) of the selected starting and ending centers.
Put \(t_i=x_i/h_i\),
\(A=PC/\prod_i h_i\), \(B'=QD/\prod_i h_i\).
These are nonzero and \(t_i\ne0,-1\). The unknown monic
polynomial \(F(T)=\prod_i(T-t_i)\) satisfies
\(F(0)=(-1)^\ell A,\ F(-1)=(-1)^\ell B'\).
Fix any monic \(F_0\) of degree \(\ell\) with these values.
Then \(F-F_0=T(T+1)G\) for a polynomial \(G\) of degree at most
\(\ell-3\). All selected points are on the graph of
\(R(T)=F_0(T)/(T(T+1))\), and \(R(t_i)=-G(t_i)\).
The union of available \(t_i\)'s across the specified rows has
size at most \(\ell M\). Each \(t_i\) pins one physical record on
its specified row by endpoint uniqueness.

For four slots the graph is an irreducible plane quartic
(primitive linear polynomial in the vertical coordinate, as
\(F_0(0)F_0(-1)\ne0\)). The first three distinct \(t_i\)'s are
collinear on it. By
[Raz–Sharir–de Zeeuw, Theorem 6.1](https://arxiv.org/abs/1504.05012)
there are \(O(M^{11/6})\) choices for this ordered triple, and the
last \(t_i\) is fixed by the product. If a pair is equal, choose
its value, then two remaining roots from their sum and product,
cost \(O(M)\). Thus there are \(O(M^{11/6})\) genuine ordered words
having these fixed numerical constraints.

The four-slot real exponent improves to \(12/7\) by excluding
the exceptions in a newer incidence theorem. In fact the same
quartic argument, now over complex grids, gives
\(O(M^{11/6})\) zeroes of
\[
 f(X,Y,Z)=(XYZ+A)(1+X)(1+Y)(1+Z)-B'XYZ .
\]
Outside \(0,-1\), every zero determines \(t_4=A/(XYZ)\) and
hence gives a collinear triple when the three entries are
different. Repeated entries contribute \(O(M)\) by their
quadratic constraint. If an entry is 0 (respectively \(-1\)),
another must be \(-1\) (respectively 0), also costing \(O(M)\).
Thus each complex irreducible factor of \(f\) has a power
saving on all complex grids. This excludes the cylinder and
additive-group cases, which would give quadratic-size zero
sets there, by
[Solymosi–Zahl, Theorems 1.3–1.4](https://arxiv.org/abs/2211.13294).
Apply their \(O(M^{12/7})\) real-grid bound to each factor.
The fourth entry is still pinned by the product, giving the
claimed sharper exponent for physical words.

For five slots use the curve \((t,t^2,R(t))\) in three-dimensional
space and coplanarity of its four points. Its closure is irreducible,
nonplanar, of degree exactly five: a generic plane pulls back to
a degree-five polynomial after clearing \(T(T+1)\), with no base
point at \(0,-1\), or infinity in the degree-five projective
parametrization; the first coordinate also recovers the parameter.
The curve cannot be planar since \(R\) is not a polynomial.
[Raz–Sharir–de Zeeuw, Theorem 1.3](https://arxiv.org/pdf/1607.03600#page=4)
bounds proper coplanar quadruples by \(O(M^{8/3})\). The fifth
root is fixed by the product. A repeated pair costs \(O(M^2)\),
after fixing its common value and one more root and solving the
remaining quadratic. Thus this count is \(O(M^{8/3})\).
Constants are uniform in the heights and center products.
 
Let \(D_\ell\) be the maximum possible number of distinct joint
aggregate gauge product pairs over specified row lists of length
\(\ell\). By summing only over those numerical product pairs and
over the at most \(N^{\ell-1}\) height lists at a fixed sum,
\[
 \sup_z U^{*4}(z) \ll N^{-1}\min(1,D_4 M^{-16/7}),\qquad
 \sup_z U^{*5}(z) \ll N^{-1}\min(1,D_5 M^{-7/3}).
\]
For \(b=1\) these give \(N^{-39/7}\) and \(N^{-17/3}\)
respectively, improving the previous \(2N^{-5}\) cap. The
five-slot cap also applies by convolution to all \(m\ge5\).
For \(b>1\), use \(D_\ell\le|C_{\rm gauges}^{(\ell)}|^2\) or
the sharper joint product count. These improve a fixed terminal
power; they are not a free linear-in-\(m\) bound.


## 3. Multiplication is valid for a different object: raw block summaries

Take \(r\) disjoint designated quintets in an \(m\)-word, \(5r\le m\),
and hide their records. Expose all \(m\) row names and every record
outside these quintets. A predictor may see these observations and a
fixed target terminal \(z\), but not the hidden records. It supplies
a joint list of at most \(K\) answers for the \(r\) **raw** summaries
\[
  \left(\prod_{\text{quintet}}x_i,\ 
        \prod_{\text{quintet}}(x_i+h_i)\right).
\]
In the original unconditioned iid law, conditional on the row names
and revealed records, the hidden draws are independent row uniforms.
The quintet argument of §2 works for raw products directly (take the
aggregate gauges out of the equations). It bounds the probability of
a particular answer by \((O(M^{-7/3}))^r\); hence any list succeeds
with probability at most \(O_m(K M^{-7r/3})\). If the chosen terminal
has above-threshold rainbow mass \(A(z)\ge c_m N^{-2\rho m}\),
then among its rainbow words the success probability is at most
\[
 O_m(K M^{-7r/3} N^{2\rho m}).
\tag{2}
\]
For \(r\) quartets the same proof gives \(O_m(K M^{-16r/7}N^{2\rho m})\).
Both are genuine gains per block over the quadratic bound for the
same raw object; they do not factor a global normalized terminal
into independent normalized summaries. With no hidden-output
restriction \(K\) could be very large.

This remains a weighted obstruction on the actual random small
transversals of the previous terminal lemma. After a predetermined
rainbow tuple of row names in a color, allow the predictor even
to see the representatives of **all other rows**; it must not
know the representatives of the hidden rows. Conditional on the
revealed representatives and colors the hidden draws remain
independent. If there are \(L\) colors, the \(L^{-m}\) probability
all relevant rows have the given color cancels the \(L^m\) in
the normalized expected palette word mass. Thus the mean predicted
\(z\)-word mass is bounded by the same \(O_m(K M^{-7r/3})\)
before division. Where the denominator concentrates at
\(\gg A(z)\) and the displayed ratio tends to zero, Markov on
the mean fraction of palettes shows that on most palettes the
predicted fraction of the \(z\)-word mass tends to zero.
This is for a prescribed prediction rule given its allowed inputs,
not for a rule chosen with access to the hidden representatives.

**Signed \(2+2\) check.** For four positions with two signs of
each kind, fix the height names and the two *raw shape ratios*
\(A=\prod t_+/\prod t_-\) and \(B'=\prod(1+t_+)/\prod(1+t_-)\).
If \(A=B'=1\), the two unordered pairs of shapes coincide
(products and sums agree). Otherwise there are \(O(M^{11/6})\)
possible choices. In fact write the two monic quadratics as
\(T^2+aT+b_0\) and \(T^2+cT+d_0\). Then \(b_0=A d_0\) and
\(a=1-B'+B'c+(A-B')d_0\). Their roots give dual points
\[
 [B'x:(A-B')x+A:x^2+(1-B')x],\qquad [y:1:y^2]
\]
respectively, on the line with coefficients \([c:d_0:1]\).
Both parameterized curves are nondegenerate projective conics
(the first is an invertible linear transform of a quadratic
Veronese). They coincide only for \(A=B'=1\), by substituting the
first parameterization into the second conic equation
\(X^2=YZ\). Otherwise their union is degree four, not contained
in a cubic, so the proper collinear triple bound applies
after any affine chart avoiding the finite points.
The fourth root is pinned by the product. A repeated root on one
shore gives \(O(M)\) choices by solving the other quadratic.
Any coincidence of images across shores comes from at most four
cross pairs by Bézout; given such two roots, the remaining two
satisfy \(z=aw\), \(1+z=b(1+w)\), giving at most \(M\)
choices (and usually one). These exceptional counts are \(O(M)\).

In actual uniform collision failure even one matched cross-shore
shape has vanishing conditional mass: two marked iid slots match
in \(t=x/h\) with probability at most \(1/M\) because \(t\)
identifies a record on each row. Exposing them and applying
Fourier Hölder for the unmarked slots costs a relative factor
at most \(E_m(U)^{-1/m}\le N^{2\rho}\). Thus outside
\(O_m(N^{2\rho}/M)\) relative collision mass no \(2+2\) block
has the doubly unit raw shape ratio. The same independent-block
argument gives loss \(M^{-13/6}\) per nonexceptional signed
quartet when a joint menu for their **raw** shape ratios is
predicted before seeing their hidden addresses. It still cannot
be applied to one unspecified global normalized terminal by
fixing unknown aggregate products.


## 4. Reduction to one translated row and the exact gauge cost

Let \(F_m(M)\) be the supremum of the normalized mixed uniform
energy on \((a,a+1)\), \(a\in A\subset\mathbb Q_{>0}\), \(|A|=M\).
The one-row problem really occurs inside complete Shifts inputs:
take \(b=N\) and \(M=N^3\), initially with \(A\cap(A+1)=\varnothing\).
Choose true shifts \(h_i=T+i\), centers \(c_i=h_i\), and on each
row take all physical pairs \(h_i(a,a+1)\) with that gauge on both
sides. Positive generic rational \(T\) ensures global endpoint
distinctness (each cross-row coincidence for different raw
coefficients forbids at most one \(T\); equal raw coefficients with
different row indices cannot coincide).
The uniform label law is the product of the AP-height law and the
law of \((a,a+1)\). Hence its true joint energy is the translated
mixed energy multiplied by a factor between \(1/(m(N-1)+1)\)
and \(1/N\). Moreover for *any* possibly correlated law on this
fixture the energy is bounded below by the mixed energy of its
pair marginal divided by \(m(N-1)+1\), by Cauchy–Schwarz over
the possible height sums at each pair terminal. Choosing independent
uniform heights and any pair law gives the reverse upper bound
with factor \(1/N\).

The disjointness and cube-size restrictions do not affect a uniform
power bound apart from constants depending on \(m\).
The graph on \(A\) connecting differences 1 is a union of paths, hence
two-colorable. Split color classes into boundedly many chunks of
size at most \(N^3\), \(N=\lfloor |A|^{1/3}\rfloor\), and
pad each chunk with new rational values to \(N^3\), preserving
the endpoint disjointness. For nonnegative counting measures the
even-moment count is monotone, and Fourier Minkowski combines the
chunk norms. By the
[canonical necessary envelope](https://github.com/redlydi/Erdos-Sum-Product-Research/blob/f0714c912586555e95f71ec02c09bb67a2d1a29c/proofs/dot2-ac-focused-uniform-law.md#5-main-result-the-universal-ac-has-canonical-uniform-laws),
universal Shifts AC would imply for each fixed \(m\) and \(\varepsilon>0\)
\[
 F_m(M)\ll_{m,\varepsilon} M^{-[2+2\rho(m-1)]/3+\varepsilon}.
\tag{3}
\]
Using only the plain uniform threshold gives
\(F_m(M)\ll_m M^{-(2\rho m-1)/3}\).
No prior result about arbitrary rational translates of this strength
is invoked.

**Reverse estimate with the center price included.** Fix the two
height lists of a physical Shifts collision. Its joint raw
product ratio lies in
\((C_{\rm gauges}^{(m)}/C_{\rm gauges}^{(m)})^2\).
Ignoring consistency of the gauges for each prescribed numerical
ratio only overcounts. The raw row law is a dilation of a
translated-pair law (swap the endpoints first when \(h<0\)).
Fourier Hölder for the \(2m\) independent possibly different rows
bounds each prescribed ratio probability by \(F_m(M)\). Thus
\[
 E_m(U)\le E_m(U_h)
       \min\{1,\ |C_{\rm gauges}^{(m)}/C_{\rm gauges}^{(m)}|^2
                      F_m(M)\}.
\tag{4}
\]
The squared count can be replaced by the corresponding joint
ratio count on allowed gauge pairs. If \(F_m(M)\le
K_m M^{-q_m}\), \(0\le q_m\le 2m\), another estimate from
Minkowski over at most \(b^2\) gauge-pair cells in every true row
is
\[
 E_m(U)\le N^{-1}K_m \big[\min(1,b/N^2)\big]^{q_m}.
\]
Indeed a cell of size \(s\) has counting Fourier norm at most
\(K_m^{1/(2m)}s^{1-q_m/(2m)}\), since both gauge factors are
constant. Sum and use concavity, then condition on the height lists.
For example (4) would give large moments if the joint gauge
ratio cost were at most \(b^2N^{o(1)}\) and one proved a rate
\(q_m\ge\lambda m-O(1)\) with \(\lambda>\rho\). The forward
implication (3) and reverse sufficient exponents have a gap;
this is not an equivalence at the original fixed \(\rho\).

The same replication embeds an arbitrary **multigauge single row**
of \(bL\) records with polynomial \(b\) in the excess density \(L\):
normalize its shift to one, set \(N=\lfloor L^{1/3}\rfloor\),
replicate it at the \(N\) AP shifts with gauges \(h_i c_j\)
(\(b'=bN\)), using \(bN^3\) records per row. Split into boundedly
many chunks and pad if necessary, keeping the old gauge assignments
in each chunk; choose new rows and parameters as above.
The height factor and conditional-law comparison are unchanged.

## 5. Low-rank carrier from a single *weighted* full failure

This statement does not assume all-law failure or choose a new law.
At one fixed tested \(m\), let \(E=E_m(U)\ge N^{-2\rho m}\).
There is a physical address subfamily of size
\(\gg_m nE^{1/(2m)}\) whose joint multiplicative valuation rank is
\(O_m(E^{-1/m}\log^2 N)\), and a proportion \(1-o(1)\)
of the **actual collision mass of U** uses only this subfamily.

Use collisions with all \(2m\) rows distinct; discarding the
others costs \(O_m(N^{-1+2\rho})\) of relative energy by marked-slot
Fourier Hölder as in the previous terminal note. Let \(R\asymp
E n^{2m}\) count the retained ordered relations. Make the
signed incidence matrix with one row per relation and one
column per physical address, each relation having \(m\)
entries of each sign and no repeated entry. The number of rows
with two specified addresses is at most
\(O_m(n^{2m-2}E^{1-1/m})=O_m(R E^{-1/m}/n^2)\):
expose the marked two slots, then bound the remaining signed
atom by Fourier Hölder. The single-address degree is at most
\(O_m(R E^{-1/(2m)}/n)\) the same way. Peel columns of degree
less than \(R/(n\log N)\), deleting their currently incident
rows. This deletes at most \(R/\log N\) rows. The core size
lower bound follows from the single-address degree.

Normalize each core column to Euclidean norm one and let
\(G\) be the Gram matrix. If \(t_{ij}\) is the core pair
codegree and \(d_*\ge R/(n\log N)\) the minimum degree, then
\[
 \|G-I\|_F^2 \le \sum_{i\ne j} t_{ij}^2/d_*^2
 \le (\max t_{ij}/d_*^2)\sum_{i\ne j}t_{ij}
 \ll_m E^{-1/m}\log^2N ,
\]
using \(\sum t_{ij}\le (2m)^2R\). Each zero eigenvalue of
\(G\) costs one in this sum. Undoing normalization preserves
nullity. Every prime-valuation coordinate vector of either
joint leg on the core lies in the kernel of the unnormalized
signed matrix, as does the height vector. Therefore the
joint label span has rank \(O_m(E^{-1/m}\log^2 N)
=N^{2\rho+o(1)}\) under failure. This does not give the
logarithmic rank needed by the previous physical walk estimates.
Under all-law failure a low ambient rank at this polynomial
scale is much easier, by choosing an independent subset;
the point here is same-configuration, same-moment extraction
retaining actual physical collision mass.


## 6. A factor-three support test for an unsigned terminal

At a fixed true terminal \((H,P,Q)\), call a prime good if it divides
neither numerator nor denominator of any of the true heights or
gauges or of \(P,Q\). For any physical record, its pair of valuations
on a good prime is zero, or a positive multiple of one of
\[
           (1,0),\quad (0,1),\quad (-1,-1).
\]
This follows from \(y-x=h\) and \(v_p(h)=0\): if one endpoint has
negative valuation both have the same negative valuation, and if
one is divisible by \(p\) the other is a unit. The gauges are units
at that prime. In an unsigned word reaching the terminal the sums of
the two valuations vanish. Every active good prime must therefore
occur in at least **three** slots, one in each direction (and the
three total magnitudes agree).

Let \(S\) be the actual support on the good primes, \(p_S\) its
uniform physical mass, and
\(\tau(S)=|\{S\cap T:\ p_T>0\}|\). Then the probability of this
terminal satisfies the exact bound
\[
       U^{*m}(H,P,Q)\ \le\
       \left[\sum_S p_S^3\tau(S)^{m-1}\right]^{m/3}.
\tag{5}
\]
To see this, for an admissible support tuple introduce the sets
\(B_I\) of primes whose incidence pattern is precisely \(I\) in
the \(m\) slots. Every nonempty \(B_I\) has \(|I|\ge3\).
A slot's projection on its incident variables recovers its support;
for fixed support \(S\) there are at most \(\tau(S)^{m-1}\) such
projections, determined by its intersections with the other supports.
The entropy fractional-cover argument of
[the preceding support estimate](https://github.com/redlydi/Erdos-Sum-Product-Research/blob/69aaf5ef307c8e7aa041e5c074beba6d8c9a0adc/proofs/dot2-ac-direct-uniform-estimates.md#3-shifts-sparse-support-even-at-arbitrary-exponents)
now uses weight **one third**, not one half, on each slot:
if \(Z\) is the partition sum with product weights, put the Gibbs
distribution on consistent assignments. Shearer bounds its entropy
by one third of the sum of local projection entropies; combining with
the expected log weights bounds \(\log Z\) by one third of the sum
of the log local cubed-weight sums. The exact terminal event is
contained in the support event used for \(Z\).

This shows that a heavy terminal with mass \(\gtrsim_m
N^{-2\rho m}\) must have \(\sum p_S^3\tau(S)^{m-1}
\gtrsim_m N^{-6\rho}\). In particular, if all trace counts are
\(N^{o(1)}\), there is an outside-exception support of mass
\(\gtrsim_m N^{-3\rho-o(1)}\).
Alternatively, condition on row names and prescribed aggregate gauge
products. Express the raw start/finish products as those of
\(t=x/h\) and \(t+1\), after division by the known height products.
Then only primes of the two adjusted products need be removed:
\(t+1-t=1\) at every prime. Use the same proof with slot-dependent
support laws and the product of their cubic-weight factors.
This is a genuine use of both multiplicative constraints, but does
not supply a bound on traces when the exception set is arbitrary.

**Three independent words, no exceptional prime set in the
raw shape description.** On fixed row lists with a fixed
choice of gauge pair per position, take three independent
words in the corresponding (possibly different) cells.
Their multiplicative terminal agrees exactly when the two
products of raw shapes \((t,t+1)\) agree, because the gauge
and row factors are the same in all three words. Every active
prime appears at least three times among the \(3m\) slots:
if its common resulting valuation pair is nonzero, it appears
at least once in each word; if zero, an active word uses all
three directions. Thus the same fractional cover gives, for
identical single-row shape law \(p_S\), the collision bound
\(\sum_z p(z)^3\le[\sum_S p_S^3\tau(S)^{3m-1}]^m\).
In particular its maximum terminal is bounded by the \(m/3\)-power
of that bracket. The heterogeneous formulation uses the product
of the \(3m\) local factors with exponent \(1/3\); each cell
distribution and its possible intersections is used separately.
This topological incidence of primes is specific to the joint
translated pair. It removes the numerator/denominator exceptions
on that fixed metadata, not the cost of summing over hidden gauges.


## 7. A conditional inverse for the actual gauge values

The repeated-label and short affine-chart sectors have another
uniform obstruction even when the **number of independent center
parameters grows**. This only applies when such a sector carries
nonnegligible collision mass; it is not forced by a general failure.

For a repeated normalized label on a row, two distinct realizations
give the same two linear equations from
[the previous report, §4](https://github.com/redlydi/Erdos-Sum-Product-Research/blob/4a9cd24f59d10263ee7013c8d4610c0a7ac5bfab/proofs/dot2-shifts-terminal-count.md#4-new-chart-class-arbitrarily-high-fixed-dimensional-parameters).
Thus \(z=u/h\) is given by a fixed Cramer rational expression in
at most \(K=4\) named center values. More generally use a fixed
finite menu of bounded-degree rational templates, involving at most
\(K\) center names, for one chosen leg after removing the row
dilation. Freeze any previously exposed set \(A_0\) of center
names to their true values. Regard the other names as independent
indeterminates, simplify each formal rational function, and group
its actual active variables into its support \(S\). Within the
same support, at most \(O_K((1+|A_0|)^K)\) distinct formal
functions are possible: choose a template, name equality pattern,
placement of active variables and frozen names; inactive unpinned
variables do not affect the simplified function. Choose one valid
witness representation for each record.
In a formal product equality a free variable cannot be active in
exactly one slot. Apply the weighted support argument with
covering multiplicity two, support size at most \(K\), and hence
trace count at most \(2^K\). Cauchy–Schwarz inside a support costs
at most the square root of the number of its formal functions in
the Fourier norm. Each one-leg numerical atom in a fixed row has
at most \(b\) addresses, so the same is true of a formal atom.
By Minkowski over rows the formal weighted norm of the sector
\(G\), relative to full physical U, is at most
\(O_{m,K}((1+|A_0|)^{K/2}N^{-1}\sqrt{U(G)})\).
If no new numerical-only equality occurs at the actual centers
on any row of the sector, this is a bound for the actual joint
norm as well.

Suppose \(\Pr[\text{one slot belongs to }G\mid\text{full collision}]
\ge c>0\) and \(E_m(U)\ge N^{-2\rho m}\).
Fourier Hölder forces the actual norm of the subprobability
\(U|_G\) to be at least \(cN^{-\rho}\). Thus for every frozen
set of size at most \(N^\sigma\) with
\(\sigma<2(1-\rho)/K\), some row has a numerical product
equality not formal after freezing that set. Clearing
denominators yields a vanishing bounded-degree sparse polynomial
on at most \(2mK\) names, nonzero as a polynomial of the fresh
variables. Add all its names to the frozen set and repeat.
For each step pick a partial derivative in fresh variables just
before the first nonzero Taylor coefficient at the actual
point. This derivative vanishes there and has a nonzero first
derivative in some new name. All previous equations have zero
derivative in that coordinate. Thus the vanishing system has
\(\gg_{m,K}N^\sigma\) linearly independent gradients at the
actual center tuple, with bounded degree and coefficients for
a fixed finite template menu. This is a true quantitative
algebraic restriction on shared gauges, not a way to show
arbitrary centers have a bounded-dimensional chart.
 
In the repeated-label case, numerical centers satisfying none of
the finite nontrivial word relations have the formal bound directly.
Such positive integer center sets are possible in growing dimension
by finite polynomial avoidance. The condition “no exceptional
equalities” is not assumed in general Shifts.

## Checked results and remaining step

* Six agents developed the translated-row embedding, polynomial
  recovery and block count, weighted projection counterexample,
  rank/design-matrix peeling, and the good-prime/center inverses.
  Independent audit checked the signed-height construction,
  the quartic and quintic counts and the padded row comparison.
* Finite checks: 10,125 prime-ray cases, 800 root identities and 600 mixed-conic substitutions with zero failures. Exact enumeration of a size-four signed fixture gave the same 7,776 centered words and 5,184 centered rainbow words per orientation. These checks are separate from proof; no
  formal Lean certificate and no claim of novelty over the cited
  incidence or arithmetic inputs. The short terminal bounds do not
  improve all previously known single-center **energy** powers.
* The remaining precise task is to bound the actual **joint**
  weighted representations on a preselected high-mass terminal
  of small random row transversals, using the center equation.
  The rank carrier has size of rank \(N^{2\rho+o(1)}\), not
  \(o(\log N)\); the common-rich-marginal fixture demonstrates
  why proving two separate projected estimates is not a substitute.
