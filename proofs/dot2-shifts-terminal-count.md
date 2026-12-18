# Shifts only: weighted terminal counts and the support obstruction

**Scope and status.** Dot‑2 worked only on original rational Shifts.
No proof or counterexample for unrestricted AC. Six GPT‑6.2 Astra
Ultra ran; GPT‑6.3 was attempted but unavailable in this session.
No Codex task, paid API, new autolaunch, merge, or force-push.
Only Dot‑2 branch written. Synchronized at the start: Dot‑2
69aaf5ef, Dot‑1 89c0c4d9, Astra 17974561 (other branches read-only).
Dot‑1's Round XX proper seed swaps and Astra's simultaneous flat-repair
barrier motivate why actual *completion mass* is different from
availability of representations. No other-team conclusion used as
a substitute for the original test.

Recall the [original](https://github.com/redlydi/Erdos-Sum-Product-Research/blob/605e7a0d0697427c77049e6c28ab3d9982fe3093/proofs/affine-collision-test.md)
and [canonical formulation](https://github.com/redlydi/Erdos-Sum-Product-Research/blob/f0714c912586555e95f71ec02c09bb67a2d1a29c/proofs/dot2-ac-focused-uniform-law.md).
There are \(N\) rows indexed by distinct nonzero rational shifts \(h\),
each of \(bN^2\) real pairs \(y=x+h\), all positive endpoints physically
distinct, and at most \(b\le N^B\) fixed centers. A record's label is
\((h,u,v)=(h,x/c_i,y/c_j)\). The full physical uniform law \(U\)
has \(n=bN^3\) equally likely addresses; equal label values are counted
with multiplicity. For fixed \(B\), arbitrarily large **fixed** \(m\),
then sufficiently large \(N\), aim for \(E_m(U)<N^{-2\rho m}\),
\(\rho=1/300000\). A terminal is the joint value
\((\sum h,\prod u,\prod v)\) of one independent word.

## 1. Genuine Shifts: almost every prefix extends, but the terminal is rare

This construction uses just one center \(c=1\). Take \(N=4q\)
and use \(q\) disjoint quartets of rows. All slot indices below
are cyclic modulo four. Set
\[
 a=(1,4,2,5),\quad A=(1,3,2,3),\quad B'=(3/2,2,3/2,4).
\]
In quartet \(j\) use \(s=(10^j,10^{-j},10^j,10^{-j})\).
For a common parameter \(t>0\) put
\[
 x_i=s_i A_i\,{t+a_i\over t+a_{i+1}},\qquad
 y_i=s_i B'_i\,{t+a_{i+2}\over t+a_{i+1}}.
\]
Direct substitution gives \(h_i=s_i(B'_i-A_i)\) because
\(B'_i(a_{i+2}-a_{i+1})=A_i(a_i-a_{i+1})\).
The four shifts sum to zero and the whole quartet has terminal
\((0,18,18)\): both products telescope and \(\prod s_i=1\).
All \(N\) true shifts are nonzero and distinct.

Use \(N^2\) parameters per quartet. Index each individual
(quartet, parameter) by \(\alpha\); their total number is
\(Q=N^3/4\). Give every pair \((\alpha,i)\) a different prime
\(p_{\alpha i}>10\). By finite CRT choose positive integer
\(t_\alpha\) so \(v_{p_{\alpha i}}(t_\alpha+a_i)=1\) and this
prime divides none of the other \(t_\beta+a_\ell\).
At its own \(t_\alpha\) all other \(a_\ell\)'s differ by less
than the prime; for all other parameter addresses avoid the four
prohibited residues. The residue class of every \(t_\alpha\)
remains infinite. At a fixed parameter, the eight endpoint maps
have poles in four distinct positions, and the two maps at one
pole differ by the nonzero shift. This excludes identical maps
within the quartet. Each is nonconstant. Hence choose parameters
successively avoiding all finitely many endpoint equalities
(including within the next quartet of records). Positivity is
automatic at \(t>0\).

On an address in parameter group \(\alpha\), its normalized first
coordinate has vector \(e_i-e_{i+1}\) on the four private primes
of that group, zero on all other private primes. Therefore
in any collision the signed occupation vector on each group
is constant over the four siblings. Every used group must
appear at least twice among the \(2m\) slots. Counting groups
gives \(E_m(U)=O_m(N^{-3m})\); diagonal collisions give the
reverse order. In particular this true full uniform law passes
AC at every fixed moment.

Fix \(m=4\ell\) and \(1\le r\le\ell\). A prefix of \(r\)
independent actual records hits different quartets of rows
with probability \(1-O_r(1/N)\). Every such prefix extends
to the **same** terminal
\[
            (0,18^\ell,18^\ell)
\]
with distinct physical rows: add the three siblings of each
chosen address and fill with new complete parameter quartets
on unused rows. For this output every private-prime vector
must vanish. Thus at each used parameter group all four
occupation counts agree. There can be at most \(\ell-r\)
additional groups, and there are \(\Theta_\ell((N^3)^{\ell-r})\)
ordered completions; the lower bound comes from taking new
groups in distinct unused row quartets. The conditional iid
completion probability is \(\Theta_\ell(N^{-9\ell})\),
the same order as the unconditioned mass of the terminal.
For \(r=\ell\) the exact conditional probability is
\((3r)!N^{-9r}\).

Finally choose a uniform independent physical representative in each
row. The expected number of complete parameter quartets left is
\(Q(N^{-2})^4=N^{-5}/4\). With probability \(1-O(N^{-5})\)
there is **no** representation of the indicated terminal of
length \(4\ell\) on this transversal, even allowing repeats.
Thus support-only completion, across almost all prefixes and
even with polynomially many actual continuations, cannot replace
the weighted preselected-terminal statement under high full energy.

## 2. Two quantitative limits for terminal counting

**Unconditional two-position completion formula.** Suppose the
remaining true shifts are \(h,k\), and the residual normalized
products are \(P,Q>0\). Write \(J_h\) for the numerical
pairs of centers assigned on row \(h\), and similarly \(J_k\).
For each componentwise center product \((C,D)\in J_hJ_k\)
the two unknown raw starts \(x,z\) satisfy
\(xz=PC,\ (x+h)(z+k)=QD\). Thus
\[
 kx^2+(PC+hk-QD)x+hPC=0 .
\]
Since \(k\ne0\) there are at most two solutions; \(z\) and the
two physical addresses are then fixed by uniqueness of the
endpoints. Also, fixing one address leaves at most \(b\)
possible partner addresses for the required \(u\). So the
number of ordered completions on the specified two rows is
at most \(\min(b^2N^2,2|J_hJ_k|)\). For example if every
\(|J_hJ_k|\le b^2N^{2\sigma}\), then
\(\sup_T U^{*m}(T)\le2N^{-5+2\sigma}\) for all \(m\ge2\),
by at most \(N\) height pairs and convolution monotonicity.
The bound cannot simply be multiplied over slot pairs:
their residual terminals are not known independently.

The bound for \(b=1\) is attained at order two even when all
rows are distinct. At rational \(1<t<2\) take
\(x=(2-t)/(t(t-1)),\ y=t^2x,\ z=1/x,\ w=4/y\). Set
\(h=y-x,\ k=w-z\); both are positive and \(h+k=2\).
A second solution is \(x'=h/(kx)=t(t+1)/(t+2)\),
\(z'=1/x'\), with endpoints \(x'+h,z'+k\). The two normalized
products are \(1,4\) for both solutions by the displayed
quadratic. These eight nonconstant rational endpoint functions
are pairwise nonidentical (already their values at \(t=5/4\)
are pairwise distinct). Choose \(N/2\) parameters avoiding
the finitely many coincidences of endpoints and of the distinct
complementary heights; \(h,k\) are nonconstant, and their equality
is exceptional. Fill each of those rows to \(N^2\) records with
generic positive new endpoints. Every one of the \(N\) ordered
row choices has two completions at \((2,1,4)\), for terminal
mass \(2N^{-5}\), and the quadratic prevents further ones.
This explains the fixed-moment barrier to merely improving the
uniform two-position cap.

**Sharp pointwise-versus-energy obstruction, even with full row mass.**
Take \(L=4N^2+1\) distinct primes \(p_i>N\) of polynomial
size, integer \(K\) divisible by four with \(K\ge2\max p_i\)
and polynomial size, and \(b=LK\) gauges \(A_i+t/p_i\) for
\(1\le t\le K\). For each \(h=1,\ldots,N\) and ordered
\(i\ne j\), take \(K/4\) disjoint edges \(t\to t+p_j\) on
\([K]\) in gauge block \(i\). Such a matching exists by
alternating edges on the residue paths. Set \(u=v=h p_i/p_j\)
on them, so the raw translated endpoints differ by \(h\).
The number per row is exactly \(bN^2\). Choose generic
positive rational \(A_i\). For fixed \(i\), distinct
\((h,j)\) give distinct coefficients \(h p_i/p_j\) of \(A_i\)
(primes exceed \(h\)); inside one block the matching ensures
uniqueness. Across blocks generic choices remove every zero
of the finitely many nontrivial equality conditions. Thus
all original endpoint and size constraints hold.

On a fixed row the label law is uniform on the \(L(L-1)\)
off-diagonal ratios. A terminal with both normalized products
\(h^m\) has \(\Theta_m(L^m)\) ordered words among
\([L(L-1)]^m\) for each fixed \(m\ge2\): choose distinct
numerator indices and cyclically permute them in the
denominator for the lower bound, and for each numerator list
the denominator list must be a permutation by prime
factorization for the upper bound. This terminal's probability
is therefore of order \(p_{\max}^{m/2}\), where
\(p_{\max}=1/[L(L-1)]\) is the biggest atom of the row law.
Yet the true joint energy is small even globally: the equality
of prime valuations above \(N\) in the two products forces one
multiset of \(2m\) indices to be a permutation of the other,
so \(E_m(U)\ll_m L^{-2m}\) even ignoring the additive constraint.
A pointwise criterion requiring \(p_{\max}^m\) at every terminal
cannot be used as a necessary condition for passing AC.


## 3. Weighted multiplicative estimate, with no common field required

**Lemma.** Let \(A\) be distinct positive real algebraic numbers of
degree at most fixed \(D\) and multiplicative Weil height at most
\(N^K\). For any coefficients \(w_z\) and every fixed \(m\),
\[
 \left\|\widehat{\sum_{z\in A}w_z\delta_z}\right\|_{2m}
 \le N^{o_{D,K,m}(1)} \left(\sum_z|w_z|^2\right)^{1/2}.
 \tag{1}
\]
The dual group here is that of the discrete subgroup generated by
the values. It is not assumed that \(A\) has bounded-degree compositum.
[Bourgain–Chang, Proposition 13](https://math.ucr.edu/~mcc/paper/136%20AlgNum.pdf#page=22) already proves the closely related weighted estimate for bounded-degree algebraic integers. The argument here is an independent proof for fractional inputs and is used for the Shifts charts; no priority claim.

**Common field bound.** First suppose \(A\subset F^\times\),
\([F:\mathbb Q]\) bounded; the field may vary with \(N\).
Write the principal fractional ideal as \(I_z/J_z\) with coprime
integral ideals. Their norms are \(N^{O(1)}\) by the height
bound for \(z,z^{-1}\). For each ideal value the elements differ
by units \(z/z_0\) of height \(N^{O(1)}\).
Their archimedean log embeddings lie in a box of side \(O(\log N)\).
Modulo roots of unity, these vectors are uniformly separated in
fixed degree: a non-torsion unit of degree bounded and height
at most 2 belongs to a finite set by bounded primitive minimal
polynomial coefficients, and its height is positive by Kronecker.
Differences of log vectors are log vectors of quotient units.
The bounded number of torsion units is harmless. Hence the number
of generators in the set of one ideal is polylogarithmic.

Each of the ideals \(I_z,J_z\) uses \(O(\log N/\log\log N)\)
different prime ideals (at most a fixed number lie over any
rational prime). Color all prime ideals red or blue independently
and retain those \(z\) with only red factors in \(I_z\) and blue
in \(J_z\). Each \(z\) is retained with probability \(N^{-o(1)}\).
A product of \(m\) retained values separately determines the
products of their numerator ideals and their denominator ideals.
A polynomial-norm ideal has \(N^{o(1)}\) ordered \(m\)-factorizations:
bound the choices above each prime by the corresponding integer
divisor contribution raised to \([F:\mathbb Q]\). Multiplying by the
unit-fiber bound, each terminal has \(N^{o(1)}\) ordered
representations. Cauchy–Schwarz per terminal and Parseval give (1)
on the restriction. Use positivity in the even-moment coefficients
(take absolute values of the original weights), dominate by the
expected colored restriction times \(N^{o(1)}\), and apply Minkowski.
This argument also works for nonzero complex values in one field.

**Different fields.** Let \(L\) be the joint Galois closure and
\(G=\mathrm{Gal}(L/\mathbb Q)\). Use the finite-dimensional rational
\(G\)-module generated by the \(G\)-orbits of the classes \([z]\)
in \(L^\times\otimes_{\mathbb Z}\mathbb Q\). Decompose it into
isotypic components, i.e. direct summands by irreducible
representation type. For each value \(z\) its support \(S(z)\)
has at most \(D\) types: its cyclic submodule is a quotient of the
permutation representation on its at most \(D\) conjugates.
That module's kernel is the intersection of the kernels of the
active types and has index at most \(D!\), as the action on the
conjugates factors through their permutation group.
Thus a class of equal support \(S\) has one common fixed field
of degree at most \(D!\): for any element \(\sigma\) in the
kernel, \(\sigma z/z\) is torsion. This root of unity has degree
at most \(D^2\), so a fixed integer power depending only on \(D\)
kills all such torsion. Positive powering is injective, preserves
collisions and polynomial heights, and puts the entire class
in that field.

In a product collision any active type appears in at least two slots.
The weighted support estimate of
[Direct uniform estimates §3](https://github.com/redlydi/Erdos-Sum-Product-Research/blob/69aaf5ef307c8e7aa041e5c074beba6d8c9a0adc/proofs/dot2-ac-direct-uniform-estimates.md#3-shifts-sparse-support-even-at-arbitrary-exponents)
applies to any such support partition: combine conditional
Fourier Hölder for the class tuple with Shearer's inequality on
the non-singleton membership pattern of types. Explicitly, let
\(W_S=\sum_{z:S(z)=S}|w_z|\), \(\nu_S\) its conditional law,
and \(t(S)=|\{S\cap T:\ W_T>0\}|\le2^D\).
The resulting \(m\)-th root energy bound is
\(\sum_S W_S^2 t(S)^{2m-1} E_m(\nu_S)^{1/m}\).
The common-field estimate bounds each summand by
\(N^{o(1)}\sum_{z:S(z)=S}|w_z|^2\).
This gives (1) without a common field, including if some support
is empty. An independent auditor checked the decomposition
and the degree \(D!\) bound.

## 4. New chart class: arbitrarily high fixed-dimensional parameters

Suppose a finite family of distinct nonzero projected values is
\(z_e=f_e(T)\), where the \(f_e\) are rational functions in a fixed
number \(d\) of shared parameters, degrees bounded by a fixed
constant, coefficient heights polynomial in \(N\), and the number
of values is polynomial in \(N\). The actual \(T\in\mathbb Q^d\)
may have unbounded height. Then the same weighted estimate (1)
holds for the actual values with constants depending on the fixed
complexities; in particular this is a simultaneous multi-parameter
extension of rational-root specialization. The specialization
below may yield complex values in a **common** field; the common-field
part of §3 suffices for this assertion.

Take as equations the cleared polynomials for every actual
\(m:m\) product equality. They have fixed degree and polynomial
integer coefficient height. For the exclusions take the
numerator and denominator of every \(f_e\) and all actual distinct
pair differences (cleared). Only polynomially many exclusions
exist. Zero polynomials may be omitted from the equations;
the linear span of the equations is generated by a bounded
number of the original equations, because degree and number of
variables are fixed. Choose one irreducible affine component
\(C\) of their common zero set through \(T\); no exclusion
vanishes identically on \(C\). In its projective closure track as
bad subsets the hyperplane at infinity, the intersections with the
exclusions and the intersections with other components.
Their degrees sum to a polynomial in \(N\) by geometric Bézout;
all are proper. Take \(\dim C\) projective hyperplane cuts, at
each step avoiding containing any irreducible component of the
current main cut or any component of the bad sets, including
bad isolated points. Each requirement excludes at most one
linear condition per component on the hyperplane coefficients
(use one point in that component); a grid of nonnegative integer
coefficients of polynomial size has an allowed choice if its
edge length is larger than the total number of requirements.
Degrees remain bounded for the main cut and polynomial in
aggregate for bad cuts. At the final cut the main intersection
is nonempty and finite by projective dimension, while the
bad intersections are empty. A surviving point is affine and
isolated in the full affine system with the extra hyperplanes,
since it is on no other original component.
[Bilu–Strambi, Proposition 2.6](https://www.impan.pl/shop/publication/transaction/download/product/82405?download.pdf#page=6)
gives bounded coordinate field degree and logarithmic height
\(O(\log N)\) for such an isolated point. Evaluating each \(f_e\)
there gives distinct nonzero values of polynomial height
in that common field, preserving **all actual** product equalities.
New equalities only enlarge the upper bound. Use §3.
If \(C\) is zero-dimensional no cutting is needed.

**Physical consequence for repeated labels without a height bound
on center parameters.** Suppose the centers in a row lie in a
fixed-dimensional generalized progression
\(A+\sum_{\ell=1}^d n_\ell D_\ell,\ |n_\ell|\le N^C\), with
\(A,D_\ell\) arbitrary rational values. For \(e\) physical records
whose normalized labels repeat on that row, choose a duplicate
witness for each distinct \(u\). Its two linear equations
\(c_j v-c_i u=h=c_{j'}v-c_{i'}u\) have a nonzero determinant:
otherwise their common nonzero right side forces equal coefficient
rows and the two physical endpoints would be identical.
Cramer gives \(u/h\) as a bounded-degree rational function of the
same \(A,D_\ell\) with polynomial-height coefficients.
The maximum mass of one \(u\) for the uniform sector is at most
\(b/e\), by uniqueness of the starting endpoint at each gauge.
Thus \(E_m\le N^{o(1)}(b/e)^m\) and maximum terminal probability
\(\le N^{o(1)}(b/e)^{m/2}\). The earlier single-AP result is a
special case. No general assumption of repeated-label abundance
or a low-dimensional center model has been derived.

Likewise if every row/gauge cell has one physical leg described
by such a chart after its gauge-dependent dilation, the complete
row Fourier norm is \(\le N^{-1+o(1)}\) by Minkowski and
Cauchy–Schwarz over at most \(2b\) cells (starts and finishes may
be used in different cells); each fixed gauge and leg gives
distinct raw values. In particular full \(E_m(U)\le
N^{-2m-1+o(1)}\) by conditioning on height lists and applying
Hölder to the multiplicative coordinates, with the extra
\(1/N\) from equality of height sums. For each fixed joint
terminal, the unsigned version bounds its probability by
\(N^{-m-1+o(1)}\) for \(m\ge2\).


## 5. True uniform failure must escape even adaptive menus of charts

Call a preassigned chart system a restriction which, on every
physical row, evaluates one normalized leg in a bounded-parameter
class as in §4, with up to the \(2b\) original named gauge/side
cells. Different charts, rows and cells can use unrelated parameters;
a system must have uniform fixed complexity. If \(G\) is any
subset in such a system, put \(U_G=U\mathbf1_G\) (not normalized)
and \(p_G=U(G)\). The weighted row estimate just proved and
Cauchy–Schwarz across rows show
\[
           \|\widehat U_G\|_{2m}\le N^{-1+o(1)}\sqrt {p_G}.
\tag{2}
\]
Indeed, if \(e_h\) addresses are in \(G\) on row \(h\), the absolute
row factor is at most \(N^{o(1)}\sqrt{2b e_h}/(bN^3)\).
For a menu of \(J\) such systems, first disjointify its union
(any restriction still fits the same chart); triangle and
Cauchy–Schwarz give norm \(\le N^{-1+o(1)}\sqrt J\).
The bound is uniform over the allowed chart choices.

Suppose **full physical uniform failure** at a fixed moment:
\(E=E_m(U)\ge N^{-2\rho m}\). By Fourier Hölder the conditional
probability, given collision, of one slot in a chart union of
size \(J\le N^\sigma\) is at most \(N^{-1+\sigma/2+\rho+o(1)}\).
Indeed the joint event uses one restricted factor and \(2m-1\)
full factors, and normalize by \(E\).
Consequently for any fixed \(\epsilon>0\), deleting even an
overlapping prescribed menu of \(N^{2-2\rho-\epsilon}\) systems
keeps \(1-o(1)\) of the collision mass, regardless of how much
raw record mass that menu covers. This estimate does not assert
that such a menu captures a substantial portion of the weighted
terminal words.

The auxiliary menus can be **adaptive**. Let \(k\) designated slots
of an iid two-shore experiment be exposed; use their full records
to select a menu of at most \(N^\sigma\) systems for each of \(t\)
specified unexposed slots. The probability, conditional on a true
collision, that all \(t\) belong to their menus is bounded by
\[
 N^{-(1-\sigma/2)t+\rho(k+t)+o(1)} .
\tag{3}
\]
For each fixed realization of the revealed slots, their Fourier
contribution has modulus one. Use (2) for the \(t\) restricted
factors, full norms \(E^{1/(2m)}\) for the other \(2m-k-t\)
factors, and the constant function for the missing Hölder
exponents. Integrate and divide by \(E\). Choices need not
be enumerated, but they must not know the hidden draws.
Even if the remaining \(2m-t\) draws are given, an adaptive
one-chart reconstruction for a positive share \(t\) of the
letters has vanishing conditional probability whenever
\(t>2\rho m\) (with fixed positive margin if \(\sigma>0\)).

There is also a **single-terminal** form, more directly aligned
with the selected terminal problem. For any one \(z\) with
internally row-rainbow one-word mass \(A(z)\ge c_m E\), a
menu may be chosen after learning \(z\), and after revealing
\(k\) of its own slots. Under the uniform word conditioned on
that terminal/rainbow event, the probability of satisfying
the menus on \(t\) specified hidden slots is at most
\[
 c_m^{-1}N^{-(1-\sigma/2)t+\rho(m+k+t)+o(1)} .
\tag{4}
\]
The same argument now uses a single \(m\)-word Fourier
coefficient, bounded with \(2m\)-norms and filler exponent;
drop rainbow restrictions in the numerator but keep the stated
denominator. Unlike support-only repair, these are
probability estimates with the actual conditioning costs.

**Survival of weighted preselected terminals after deletion.**
For any prescribed menu as above with a positive exponent gap,
take the subprobability on clean records. The collision mass with
both words entirely clean is \((1-o(1))E\) by (2). Also remove
all collisions with a repeated row: marking any two slots and
using Fourier Hölder costs \(O_m(N^{-1+2\rho})E\) under actual
balanced rows. Write \(A_G(z)\) for the remaining clean
internally-rainbow word mass at \(z\). Then
\(\sum_z A_G(z)^2=(1-o(1))E\). In the \(A_G^2\)-biased terminal
experiment, two words sharing at least \(j\) actual addresses
have average probability \(O_m(n^{-j}E^{-j/m})\):
mark \(j\) pairs, drop the cleanliness condition in the numerator
and use the original \(2j\)-slot Fourier estimate. This is
exactly the hypothesis of the
[rich-terminal palette argument](https://github.com/redlydi/Erdos-Sum-Product-Research/blob/f0714c912586555e95f71ec02c09bb67a2d1a29c/proofs/dot2-ac-focused-uniform-law.md#6-entropy-inverse-many-iid-blocks-have-plentiful-exact-completions).
One can therefore choose the *same* terminal before selecting
random row representatives and colors, retaining mass
\(\gg_m E\) when normalized in most palettes of size around
\(N^{2\rho+\delta}\), counting only clean words. Deleting a
prescribed menu of easy descriptions does not erase the weighted
obstruction that a proof must address.

**Rank check.** A cheaper structural restriction uses no residual
degrees or heights. If a collision's \(2m\) joint multiplicative
valuation vectors have span of dimension at most \(2m-t\),
choose at most \(2m-t\) of the slots spanning all of them and
pad to that size. After exposing them, the ranks of the joint
and projected subgroup are \(O_m(1)\) (use the intersection
of the rational span with the integral valuation lattice).
For each remaining record its two coordinates must lie in the
corresponding now fixed multiplicative group. The shared-center
walk bound, with walk length arbitrarily large but fixed before
\(N\), gives physical mass at most \(N^{-2+o(1)}\) for such
records on every row. Thus conditional on collision,
\[
 \Pr[\mathrm{rank}\le2m-t]\le O_m(N^{-2t+2\rho m+o(1)})
\]
under full uniform failure. This does **not** preclude a
single long primitive relation; it precludes peeling off many
redundant directions without paying an actual probability cost.

## Audit, checks and stopping point

* Terminal count: exact two-address equation and its limitation;
  quantitative weighted completion inverse.
* Physical graph: independently supplied an arbitrary even-arity
  variant of the primitive common-terminal obstruction; it agrees
  with the explicit quartet proof above at the level needed here.
* Arithmetic: the varying-field \(\Lambda_{2m}\) argument and
  multivariate specialization; independent audit checked the
  Galois support kernel, unit-packing and fixed-field reduction.
* Multiscale: adaptive chart escape and preservation of the
  fixed-terminal second moment under deletion; no linear gain
  for arbitrary centers.
* Counterexamples and audit: private-prime quartet obstruction
  and the essentially sharp fixed-row pointwise terminal example.
  The quartet parameter formulas were also independently probed
  at 4,096 parameter addresses (32,768 different raw endpoint
  values in those finite test choices). The proof does not rely
  on the probe. No Lean certificate was produced.

**Exact remaining target.** Bound the weighted number of joint
representations in a preselected high-mass terminal on genuine
small random row transversals, **after** removing the small menus
of structured chart systems above. Neither support-only
reconstructibility, nor an exact two-position completion formula,
nor low-rank reconstruction of a few letters licenses multiplying
the savings across \(m\) iid slots. No one proved that the
remaining true collision words must fall into any cover that
(2)–(4) would exclude.
