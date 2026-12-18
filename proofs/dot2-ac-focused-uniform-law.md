# AC: one focused pass on the iid law

**Status:** exact equivalence with a single canonical uniform law, plus
optimization and transfer lemmas and genuine Slopes counterexamples to
correlated-to-iid transfer. No unrestricted Slopes or Shifts proof. No Lean
claim. The pass used six GPT-6.2 Astra Ultra researchers/auditors and no
Codex or paid external API. This is a new round, not a resumption of the
night schedule. We work with the [original rational AC](https://github.com/redlydi/Erdos-Sum-Product-Research/blob/605e7a0d0697427c77049e6c28ab3d9982fe3093/proofs/affine-collision-test.md):
\(\rho=1/300000\), each fixed \(B\), arbitrarily large **fixed** \(m\),
then sufficiently large \(N\) depending on \(B,m\). A witness is **one
iid law** at the tested moment. Prior Dot-2 checkpoint: c5b12e6b.

For the abstract arguments write the group additively, including the
coordinates originally written multiplicatively. All labels lie in a
finitely generated torsion-free abelian group \(G\). For a finite
nonempty set \(S\) of label values and a probability law \(\mu\), put
\[
E_j(\mu)=\|\mu^{*j}\|_2^2=\int_{\widehat G}|\widehat\mu|^{2j},
\qquad V_m(S)=\min_{\mu\in\Delta(S)}E_m(\mu).
\]
Haar measure is normalized. Physical records with equal values may be
kept as separate addresses in sampling and entropy; the group law
uses the value map. Strict uniqueness below is on distinct values.

## 1. Exact duals and the compact joint certificate

**Fourier dual and optimizer.** The simplex is compact. Strict
convexity of the \(L^{2m}\) objective and linear independence of
characters give a unique optimizer \(\mu_*\). Put \(p=2m\),
\(q=p/(p-1)\) and \(d=V_m^{1/(2m)}\). Write
\(\varphi_s(\chi)=\chi(s)\). Then
\[
d=\max_{\|g\|_q\le1}\min_{s\in S}\Re\int_{\widehat G}
        \varphi_s\,\overline{g}.
\]
The right hand side is at most \(d\) by averaging against \(\mu_*\)
and Hölder. For the reverse use
\(g=|\widehat\mu_*|^{p-2}\widehat\mu_*/d^{p-1}\).
The derivative in the direction \(\delta_s-\mu_*\) is nonnegative;
it vanishes on the support. No positivity or independently chosen
phase is assumed of a general dual variable.

Equivalently, if \(f_j=\mu_*^{*j}\), then
\(\langle\tau_s f_{m-1},f_m\rangle\ge V_m\) for each \(s\), with
equality on the support. Hölder gives
\(\|f_{m-1}\|_2\le V_m^{(m-1)/(2m)}\), also for \(m=1\) with
\(f_0=\delta_0\). Delete atoms \(<V_m/4\) from both unnormalized
\(f\)'s: each deleted term costs at most \(V_m/4\) by the unit
\(\ell^1\) norm of the other measure. On dividing by the original
two \(\ell^2\) norms, the two nonnegative trimmed vectors \(a,b\)
have norm at most one, supports at most \(4/V_m\) each and
\(\langle\tau_s a,b\rangle\ge d/2\) for all \(s\).
Cauchy–Schwarz with pointwise minima/maxima shows that the
self-overlap of \(P=(a^2+b^2)/2\) against every \(\tau_sP\) is at
least \(d^2/16\). Indeed
\(\sum \min(\tau_s a^2,b^2)\ge(d/2)^2/2\), and self-overlap of \(P\)
dominates half of it. Normalize \(P\) (its mass is at most one).
Round to denominator \(O(V_m^{-1}d^{-2})\) with absolute overlap
loss at most \(d^2/32\) (round down and distribute the remainder
among the support). The vertical integer lift gives one joint finite
set \(W\subset G\times\mathbb Z\) with
\[
|W|=O(V_m^{-1-1/m}),\qquad
|W\cap(W+(s,0))|/|W|\gg V_m^{1/m}\quad(s\in S).
\]
Under AC failure this means size \(O(N^{2\rho(m+1)})\) and joint
overlap \(\gg N^{-2\rho}\), independent of \(b,B\) and the ambient
rank. This strengthens the original mixture witness; no argument here
excludes that witness in arbitrary rational geometry.

**Exact entropy formulation.** Let \(C\subset S^{2m}\) be the actual
collision relation. For \(\nu\in\Delta(S)\) define
\[
T_m(\nu)=\min\{D(P\Vert\nu^{\otimes 2m}):
       P(C)=1,\ \text{every slot marginal is }\nu\}.
\]
The feasible set is nonempty (all-identical tuples). Then
\[
\max_\nu T_m(\nu)=-\log V_m(S).
\]
Write \(k=2m\). On \(A=\operatorname{supp}\nu\), the finite
entropy dual for the marginal constraints is the supremum over one
real test potential per slot. There is a feasible coupling strictly
positive on \(C\cap A^k\): take a sufficiently small multiple of the
uniform law there, whose slot marginals coincide by slot transitivity,
then add the missing marginal masses on all-identical tuples. This
justifies strong duality on the relative domain. The objective of the
dual is concave in the slot potentials, and separate shore permutations
plus their swap act transitively. Averaging over the group permits
one common potential \(u\). Set
\(\lambda_s=\nu_s e^{u_s}/\sum_{t\in A}\nu_t e^{u_t}\). The
log-partition dual now reads
\[
T_m(\nu)=\sup_{\lambda\in\Delta^\circ(A)}
 \{-\log E_m(\lambda)-2mD(\nu\Vert\lambda)\}\le-\log V_m.
\]
At \(\nu=\mu_*\), the dual value with \(u=0\) is already
\(-\log V_m\). The primal optimizer there is the independent product
conditioned on collision: its slot marginal at \(s\) equals
\(\mu_*(s)\langle\tau_s f_{m-1},f_m\rangle/V_m=\mu_*(s)\).
This characterization preserves the strict AC threshold, unlike
constant-factor sampling. It does not assert that a high Shannon
entropy of an ordinary sum gives high Rényi-2 entropy.

## 2. Thinning to one physical law, including a lossless row-balanced reduction

**Partition rule.** If the \(2m\) slots use \(d_0\) distinct independent
representatives, group equal indices into blocks. Let \(t\) be the
number of blocks with nonzero signed imbalance. Every other block
uses at least two slots, so \(2m-d_0+t/2\ge m\). For independent
\(X_1,\ldots,X_t\) of common law \(\mu\) and nonzero integer
coefficients \(c_i\), Haar orthogonality and Hölder give
\[
\Pr\big[\sum c_iX_i=0\big]\le E_m(\mu)^{t/(2m)}.
\]
Here use Hölder exponents \(2m\) and a constant factor if \(t<2m\);
multiplication by nonzero integers preserves Haar measure on the dual
torus. For \(t=0\) use the bound 1.

**Unweighted subset.** Draw \(K\) independent samples of law \(\mu\)
and use their empirical law. For each equality partition the factor
for its sample-index choices is at most \(K^{d_0-2m}\), and its
expected collision is bounded by the previous rule. Thus the mean
energy is at most \(\operatorname{Bell}(2m)
\max(E_m(\mu),K^{-m})\). The probability of pairwise identity in
one draw pair is \(E_1(\mu)\le E_m(\mu)^{1/m}\). Choose
\(K=\max(1,\lfloor c E_m(\mu)^{-1/m}\rfloor)\) for small absolute
\(c>0\). The expected number of equal-value pairs is at most
\(\binom K2 E_1\le cK/2\) when \(K>1\). With positive probability
there are at least \(K/2\) distinct values and empirical energy at
most four times its expectation (use Markov and the union bound;
the bounded \(K\) case needs only a singleton and adjusted constants).
The uniform law on the distinct values is pointwise at most twice
the empirical law, hence has energy at most \(2^{2m}\) times it.
This yields a set of order \(E_m(\mu)^{-1/m}\) with uniform energy
\(O_m(E_m(\mu))\), without a log loss. It does not by itself
preserve the exact threshold with no slack.

**One actual representative per row.** Decompose the physical law as
\(\mu=\sum_r p_r\mu_r\), where each \(\mu_r\) is supported on actual
records of row \(r\), and put \(p_*=\max_r p_r\). Independently
draw \(X_r\sim\mu_r\) once per row with positive mass, and use the
single law \(\nu=\sum p_r\delta_{X_r}\). In the energy average, a
fixed partition of the slots by row names and a distinct assignment
of rows to its blocks carries weight \(\prod p_r^{k_r}\). Bound
this by \(p_*^{2m-d_0}\prod p_r\). Now extend the sum to all row
assignments with independently drawn block representatives in the
extended terms, even if row names coincide. All conditional
collision probabilities before Fourier are nonnegative, so extending
is an upper bound; it does not pretend that formerly tied draws
were independent. The block variables in the enlarged sum are iid
with law \(\mu\). Apply the partition rule to obtain a genuine
weighted transversal law satisfying
\[
E_m(\nu)\le\operatorname{Bell}(2m)\max(E_m(\mu),p_*^m).
\tag{1}
\]
For uniform row probabilities the result is uniform on one physical
record per row. It is not a claim about a fixed preassigned
transversal. With no row-mass hypothesis, cut at \(1/K\): if light
rows carry at least half the mass, normalize and use (1) with
\(p_*\le2/K\); otherwise at most \(K\) heavy rows carry at least
half the mass, and
\(E_m(\mu)\ge\sum_r p_r^{2m}E_m(\mu_r)\) gives a single-row law
with energy \(\le 2^{2m}K^{2m-1}E_m(\mu)\). Balance \(K\) to get
either a weighted transversal or a single-row law with energy
\(O_m(E_m(\mu)^{m/(3m-1)})\). That reduction loses power.

**Exact \(\rho\) for balanced laws.** Suppose a law with equal
row masses passes AC at fixed \(M>m\). The group label identifies
the row by \(r\) or \(h\) in the two original clauses. Consequently
\(E_1(\mu)\le 1/N\), including when distinct physical Shifts records
have identical values in one row. Log convexity of the Fourier
moments gives
\[
E_m(\mu)\le E_1(\mu)^{(M-m)/(M-1)}
              E_M(\mu)^{(m-1)/(M-1)}
 < N^{-2\rho m-(1-2\rho)(M-m)/(M-1)}
 \quad(1<m<M).
\]
The strict power margin and \(p_*^m=N^{-m}\) absorb the constant
in (1). Thus the existence of balanced witnesses at arbitrarily
large fixed \(M\) is equivalent to the existence of uniform
physical transversals witnessing the exact original exponent at
arbitrarily large fixed \(m\) (take \(m=M-1\)); the reverse direction
is immediate. More generally the forward argument works with
\(p_*\le N^{-\alpha}\) for fixed \(\alpha>2\rho\).
The missing step is proving such spread-out witnesses, not converting
them to physical iid laws. This does not resolve a conjecture that
the balanced subclass works in all configurations.


## 3. Slopes: a sufficient true-row transfer theorem

On each row in a subcollection, use \(M_r\) actual points. Suppose the
first coordinates have the form \(x=a_r+z\), with each \(z\) a sum of
at most \(K\) signed elements from one multiplicative group
\(\Gamma_r\subset\mathbb Q_{>0}\) of rank at most \(D\). An empty
expansion for zero is allowed. Groups and translations can be
different between rows. Multiplicative dilations of each row's
representation can be absorbed at rank cost one per used row.
Use any law \(\theta_r\) on the rows, then the uniform law on its
\(M_r\) actual selected points. If \(M_r\ge M\) on the support, the
resulting single iid law satisfies
\[
E_m(\mathrm{Slopes})\le
\exp(C_{K,m}(D+1))\,M^{-m}\,
E_m(\theta\ \mathrm{on\ multiplicative\ slopes}).
\tag{2}
\]
In the unequal-size case the last two factors can be replaced by the
unnormalized moment of the slope measure
\(\sum_r\theta_r M_r^{-1/2}\delta_r\).

Fix both lists of rows. The groups used in all slots generate a group
of rank \(\le 2mD\). Fix a deterministic ordered expansion of each
\(z\), after removing all internal zero subsums. In the first-coordinate
collision, partition the signed scalar terms into minimal vanishing
blocks. The residual constant from the translates, if nonzero, is
one extra pinned term, admitted by adjoining its absolute value at
rank cost one. Fix the term lengths, signs, partition and a pivot per
block. Ratios relative to a pivot are signed units and nondegenerate;
the [Evertse–Schlickewei–Schmidt unit-equation theorem](https://annals.math.princeton.edu/2002/155-3/p04)
bounds the number of templates by \(\exp(C_{K,m}(D+1))\).
The block of the extra term, if any, has a fixed scale. Each other
block has a free scale and touches at least two words, because internal
zero subsums were deleted. A word's permitted projection on its free
scales has at most \(M_r\) members: the fixed ordered expansion of a
point determines the scales of all the blocks it touches. Conversely
the template, scales and fixed translated row determine the point.
Shearer's inequality, applied to the uniform law on all compatible
scale assignments, with weight \(1/2\) per slot (each free scale is
covered at least twice), gives at most \(\prod_{\mathrm{slots}}
M_r^{1/2}\) assignments. Divide by \(\prod_{\mathrm{slots}}M_r\)
and sum only over row lists of equal slope products. First-coordinate
and slope-product equalities are necessary for the actual collision;
no independence from second coordinates is being assumed.

In particular, one true row with \(M\ge N^{2\rho+\varepsilon}\)
points of this form, fixed \(K\), and \(D=o(\log N)\), already proves
Slopes for that instance for every fixed \(m\). Neither a rank
hypothesis on slopes nor any cross-row agreement is needed. The
converse extraction from unrestricted joint failure is open.

**Obstruction to a tempting extraction.** Let \(Q=2^{N^2}\),
\(r_i=Q^i\), \(x=(i-1)N^2+j\), \(y=Q^i j\), \(1\le i\le N\),
\(1\le j\le N^2\). These are genuine rows with globally distinct
\(x\)'s and \(y\)'s. Every single-row law has energy
\(\ge 1/(mN^2)\), and every slope-only law has energy
\(\ge 1/(mN)\), by support counting. Yet the uniform joint law has
\(E_m\le(m/N)^m\) for each fixed \(m\) and sufficiently large \(N\):
there is no carry in \(y\), and after the first list the second
list's rows must all belong to its at most \(m\) occupied digits.
Also no true row contains \(N^\varepsilon\) points of the form in
(2) for fixed \(K\) and rank \(o(\log N)\): the interval gives
lower bound \(1/(mN^2)\), contradicting (2) at any fixed
\(m>2/\varepsilon\). The example rules out deducing the
bounded-unit premise merely from those two separate failures;
it is not a counterexample to joint AC.

## 4. Genuine Slopes obstructions to changing the law or taking a row

**Correlated slots versus one iid law.** Fix \(m\ge4\), take
\(N\) along multiples of \(m\), let \(L=N^2/m,\ D_0=2L\), and
take slopes \(r=1,\ldots,N\). In row \(r\) place
\[
x=R^j(D_0r+k),\qquad y=rx,\qquad
0\le j<m,\quad 1\le k\le L.
\]
Use an integer radix \(R>2mN(D_0N+L)\). In each digit \(j\) the
\(x\)-intervals for different rows are disjoint and so are the
\(y\)-intervals (their starts are \(D_0r^2+r\) and endpoints
\(D_0r^2+rL\)). Distinct digits also give disjoint ranges.
There are exactly \(N^2\) points on each true row.

Take one independent uniform point over the \(NL\) choices in
each digit and permute the slots uniformly. The resulting law on
an entire word is exchangeable with the same per-slot marginal
as uniform on all labels. Distinct digit choices are decoded
from the first-coordinate sum, so its collision probability for
two independent words is \((NL)^{-m}\asymp_m N^{-3m}\).

In contrast **every iid law** on the entire configuration has
\(E_m\gg_m N^{-m-5}\). Some digit has mass at least \(1/m\).
Conditional on both words using only that digit, there are at most
\(N^m\) slope multisets. Each multiset fixes the offsets in the
two additive coordinates; \(\sum k_i\) has \(O_m(L)\) choices
and \(\sum r_i k_i\) has \(O_m(NL)\). Thus the output has at most
\(O_m(N^{m+5})\) choices; Cauchy–Schwarz and the factor \(m^{-2m}\)
give the bound. On a single row the same argument gives
\(\gg_m N^{-2}\), while the exchangeable digit law on that row
gives \(L^{-m}\).

The exponent \(m+5\) for the full iid example is sharp. Use uniform
on one digit of all \(N\) rows. For fixed left slopes \((r_i)\),
the number of compatible right slope lists with the same product
is \(d_m(\prod r_i)\le N^{o_m(1)}\); the generalized divisor
bound follows by bounding \(d_m(v)\le\tau(v)^{m-1}\), using
\(a+1\le2^a\) at sufficiently large primes and absorbing the finitely
many small primes in the constant for any fixed power loss.
Each right list has probability \(N^{-m}\).
Fix all the right \(k\)'s. The left \(k_i\) obey two equations
\(\sum k_i=u\), \(\sum r_i k_i=v\).
If \(a=r_1-r_2\ne0\), set \(c=r_3-r_2\) and fix all left \(k_i\)
with \(i\ge4\). Then \(k_3\) is restricted to either no class or one
class modulo \(|a|/\gcd(a,c)\); \(k_1,k_2\) are uniquely determined
given \(k_3\). This gives probability at most
\(L^{-2}(L^{-1}+\gcd(a,c)/|a|)\).
The average gcd ratio over uniform independent \(r_i\) is
\(O(\log^2(2N)/N)\): for \(1\le a\le N\), summing
\(\gcd(a,c)\) over \(|c|\le N\) costs \(O(N\tau(a))\), and
\(\sum_{a\le N}\tau(a)/a=O(\log^2(2N))\) by divisor expansion.
When \(r_1=r_2\) but not all slopes equal, use any unequal pair
to get \(L^{-2}\) on an event of slope probability at most \(1/N\).
When all slopes equal (probability \(N^{1-m}\)), use \(L^{-1}\).
For \(m\ge4\) this gives \(E_m\le N^{-m-5+o_m(1)}\).
The example *satisfies* AC at the tested moments. It refutes using
large product support, different laws in each slot or even
exchangeability with the correct marginals as a substitute for iid.

**The one-row/transversal power loss is sharp.** Fix \(m\ge2\).
There is a set \(A\subset[1,N^m]\) of \(N^2\) integers whose
uniform law has \(E_k\ll_m N^{-\min(m,2k)}\), simultaneously
for \(1\le k\le m\). Draw \(N^2\) distinct uniform integers.
For a fixed \(k\), partition the slots by sample-index equality.
Balanced partitions have at most \(k\) blocks and probability
contribution \(O_k(N^{-2k})\). For any other partition condition
on the other block values; the remaining nonzero coefficient
determines at most one integer, with conditional probability at
most \((N^m-2k)^{-1}\) for large \(N\). Average and use Markov
over the finitely many \(k\). For \(m=2\) this also holds for
the full interval by direct counting.
Use \(x=Q^r a,\ y=p_rQ^r a\) in row \(r\), where \(p_r\) are
distinct primes, \(a\in A\), and \(Q\) is larger than
\(2mN^m\max_r p_r\). Distinct physical inputs and outputs follow.
In a collision the multiplicative slope coordinate enforces equal
row multiplicities, and the first-coordinate sum separates the
additive sums within rows. For the uniform full law, if there
are \(s\) occupied rows with positive counts \(k_i\) summing to
\(m\), the contribution is
\(\ll_m N^{s-2m-\sum_i\min(m,2k_i)}\).
For \(s=1\) the exponent is \(1-3m\); for \(s>1\) each
\(k_i<m\) and \(\min(m,2k_i)\ge k_i+1\).
Thus the full optimum is \(\ll_m N^{1-3m}\), and it is also
\(\gg_m N^{1-3m}\): every row law has energy
\(\gg_m N^{-m}\) by support counting, and the all-slots-one-row
events give the lower bound. Every physical transversal law has
energy \(\ge N^{-m}\) by diagonal matches. A single uniform
row achieves \(O_m(N^{-m})\). Therefore the best of one row
and one transversal has energy of order \(V_m^{m/(3m-1)}\)
on this genuine Slopes family. There is no general lossless
replacement of the unrestricted optimum by those two alternatives.

## 5. Main result: the universal AC has canonical uniform laws

**Theorem (exact exponent, both clauses).** Under the original
universal quantifiers, the following are equivalent:
1. Original AC (some iid law).
2. The single preassigned law uniform on **all physical records** passes.
3. There is a uniform law on one actual record per row that passes.
4. There is a partition of the physical records into full transversals
   for which the uniform law on every transversal passes, separately.

The comparison allows moving from a larger fixed moment to a smaller
fixed moment; it does not assert these statements are equivalent at
the same moment for one individual configuration.

**Dense physical subconfigurations.** Write \(a=1\) for Slopes and
\(a=b\) for Shifts. There are exactly \(aN^2\) indexed physical
records per row. Any subset of at least \(u aN^3\) such records
contains a true base-\(k\) configuration for \(k=\lfloor uN/3\rfloor\)
whenever \(u\ge N^{-1/3}\) and \(N\) is large. Otherwise fewer
than \(k\) rows would contain \(a k^2\) retained records each,
and the total count would be at most
\(k aN^2+N a k^2\le aN^3(u/3+u^2/9)<u aN^3\).
Retain \(k\) rich rows and the required number of their records.
Distinctness, true line or shift, and the original Shifts gauges
and fixed assignments all survive. If a redundant bound \(b\)
is nonintegral use \(\lfloor b\rfloor\) in the subinstance
(the number of centers is at most \(\lfloor b\rfloor\)).
For each fixed original \(B\), these \(k\) are \(\gg N^{2/3}\),
so \(b\le N^B\le k^{2B}\) for all sufficiently large \(N\).

**(1) implies (2).** Fix \(B\) and an arbitrarily large fixed
\(M\ge3\) available under (1) at \(2B\). For any
\(\|g\|_{(2M)'}\le1\) assign a real score
\(s(e)=\Re\int\varphi_{L(e)}\overline{g}\) to each physical
record \(e\); \(|s(e)|\le1\). Take the top \(\lceil u aN^3\rceil\)
scores for \(N^{-1/3}\le u\le1\). The dense subconfiguration
has a witness \(\eta\) with \(\|\widehat\eta\|_{2M}<k^{-\rho}\)
by (1) (lift a law on repeated normalized values to actual
retained representatives when needed). The least ranked score
in the top fraction is at most its average under \(\eta\), hence
at most \(k^{-\rho}\) by Hölder. Integrating the upper quantile
and taking the norm dual gives for the physical uniform law \(U\)
\[
 \|\widehat U\|_{2M}\le N^{-1/3}
     +\int_{N^{-1/3}}^1 (uN/4)^{-\rho}\,du
 \ll_\rho N^{-\rho}.
\]
Indeed \(k\ge uN/4\) for the stated range and large \(N\).
Equivalently, one can give each physical edge capacity
\(1/(aN^3)\), repeatedly find the indicated configuration among
unsaturated records, and add its law up to the first saturation.
Minkowski bounds the Fourier norm of the resulting mixture in
each dyadic band of remaining mass, with a final mass
\(N^{-1/3}\). Both proofs yield the very same law \(U\).
In fact \(E_1(U)\le N^{-3}\). Slopes labels are distinct.
For Shifts a fixed normalized value \((h,u,v)\) has at most one
physical record for each starting gauge index (it fixes \(x=c_j u\)
and then \(y=x+h\)), hence at most \(b\) among \(bN^3\)
records. Interpolate between moments \(1\) and \(M\).
For **each** fixed \(m<M\), the strict margin in energy has
power \((3-2\rho)(M-m)/(M-1)>0\); it absorbs the constant.
The original assertion supplies an \(M>m\) for any target fixed
\(m\), so the canonical conclusion holds for every fixed \(m\),
not only an unbounded sequence. More precisely, for each fixed
\(m,B,\varepsilon>0\), taking \(M\) sufficiently large gives
\(E_m(U)\le N^{-3-2\rho(m-1)+\varepsilon}\) for all sufficiently
large \(N\) (use a slightly smaller \(\varepsilon\) when absorbing
the constant). The law \(U\) itself is independent of \(m\).
All thresholds are uniform over original configurations after the
parameters are fixed.

**(1) implies (4).** At any fixed \(m<M\) the proof actually
gives \(\|\widehat U\|_{2m}=o(N^{-\rho})\). Choose uniformly
one physical record independently from each row, and let \(T\)
denote its uniform law. For each character,
\(\widehat T-\widehat U\) is a sum of independent centered complex
variables with size at most \(2/N\). The scalar bounded-sum
moment inequality applied to the two real coordinates, integrated
over Haar, gives \(\mathbb E\|\widehat T-\widehat U\|_{2m}
\ll_m N^{-1/2}\). For instance this follows by integrating the
usual exponential tail from Hoeffding; it also follows by expanding
the fixed even moment, in which every unrepeated index cancels.
Changing one chosen record changes \(\|\widehat T\|_{2m}\) by at
most \(2/N\), so bounded-differences concentration gives
\[
 \Pr[\|\widehat T\|_{2m}\ge N^{-\rho}]
 \le \exp(-cN^{1-2\rho})
\]
for large \(N\). Independently permute the physical records of
each row and assemble the aligned positions into \(aN^2\)
transversals. Every such transversal has the distribution just
bounded. The union bound works since \(a\le N^B\); thus some
whole partition is good (in fact with probability tending to one
for this random partition). No assertion concerns every
prespecified partition. The other implications are immediate,
or use (2) to start this argument at a larger fixed moment and
apply interpolation. The existential original problem can
therefore be attacked by estimating a single explicit energy,
with no optimization over probability laws. None of these
estimates supplies that missing energy bound on its own.

**Contrapositive.** If the physical uniform law misses the
threshold at fixed \(m\) along unbounded \(N\), then for every
fixed \(M>m\) there is, for sufficiently large such \(N\), a true
inherited subconfiguration of base \(k\gg N^{2/3}\) (with center
exponent \(2B\)) that fails for **all** laws at \(M\).
This follows by applying the ranked proof at \(M\) to this
individual configuration if every one of its relevant inherited
subconfigurations were good. A bad law on a chosen subfamily is
not the required full-uniform obstruction.

## 6. Entropy inverse: many iid blocks have plentiful exact completions

Let \(\mu\) be any balanced physical law and suppose
\(E_m(\mu)\ge N^{-2\rho m}\). Given an event specified by \(k\)
of the \(2m\) slots, its simultaneous probability with collision
is at most its probability times \(E_m^{1-k/(2m)}\):
condition the specified slots and bound the Fourier formula for the
remaining signed convolution hitting a fixed group element.
Thus conditional on collision a repeated row among the slots has
probability \(O_m(N^{-1+2\rho})\) (use \(k=2\) and a union
bound). Write \(A(t)\) for the probability of an internally
row-rainbow \(m\)-word with terminal \(t\). Since \(\sum A\le1\)
and \(\sum A^2\ge(1-o(1))E_m\), some terminal has
\(A(t)\ge (1-o(1))E_m\). Condition the iid law on that terminal
and internal row distinctness, obtaining an exchangeable bridge
\(P\), of KL cost at most \(2\rho m\log N+O_m(1)\).

Fix \(r\) much smaller than the fixed \(m\). Let \(d_j\) be the
expected conditional divergence of the next slot from \(\mu\)
after \(j\) revealed slots. By exchangeability the expected
cross-entropy to \(\mu\) is constant and conditioning decreases
entropy, so \(d_j\) is nondecreasing. Their sum is the bridge KL.
Across the first half, \(d_j=O(\rho\log N+O_m(1))\).
There is a length-\(r\) window starting at \(j\le m/2\) with
\(d_{j+r}-d_j=O(\rho r\log N/m+O_{m,r}(1))\) by averaging
disjoint windows. Conditional on the prefix \(v\), all the
unrevealed slots have one marginal \(\nu_v\); the average KL
of the next \(r\) slots relative to \(\nu_v^{\otimes r}\)
is \(\sum_{i=0}^{r-1}(d_{j+i}-d_j)\).
For a prefix \(v\) define \(p_v\) as its unconditional
continuation probability to the same terminal with full
distinctness. If the bridge event originally had probability \(p\),
then the prefix law is tilted from \(\mu^{\otimes j}\) by
\(p_v/p\), so \(p_v<p/4\) has bridge probability at most \(1/4\).
By Markov choose one actual prefix with \(p_v\ge p/4\),
\(D(\nu_v\Vert\mu)=O(\rho\log N+O_m(1))\), and block KL
\(O(\rho r^2\log N/m+O_{m,r}(1))\).

If \(a_v(u)\) is the iid probability of completing block \(u\)
after this prefix, the bridge block distribution is tilted from
\(\mu^{\otimes r}\) by \(a_v(u)/p_v\). The set
\(a_v(u)\ge p_v/2\) has bridge block probability at least \(1/2\).
Binary KL data processing shows that for independent draws from
the **one** marginal \(\nu_v\), this set has probability at least
\(\exp(-2D-2\log2)\), where \(D\) is the block KL above.
In particular those blocks each have a genuinely large iid mass
of exact completions respecting full row distinctness, not just
one algebraic completion. A random split of the rows into two
palettes preserves a \(2^{-2m}\) fraction on average of true
all-row-distinct two-shore collisions. For the split with at
least that much cross-energy, some common terminal has mass
\(\gg_m E_m\) on both sides: deleting bins with mass below
one quarter of the cross-energy on either side costs at most
half the cross-energy since each other mass sums to at most one.
The same prefix argument can be run separately within those
disjoint row palettes, with the original unconditional \(\mu\)
as reference.

This is a forward inverse condition, not a contradiction.
Dropping the weighted multiplicity condition can make it vacuous
even in true Slopes: group rows in triples of slopes
\(a=p,b=q,c=(pq)^{-1}\) with disjoint prime pairs between
triples. For any one rational parameter \(s\) take the three
points with first coordinates \((b-c)s,(c-a)s,(a-b)s\)
and second coordinates \(a,b,c\) times those values respectively.
The two sums vanish and the product of the slopes is 1.
Choose each triple's \(p<q\) distinct large primes so that the three
coefficients in each coordinate are distinct (the first coordinate
has one negative and the possible equality of the two positive
coefficients is avoided, as is the corresponding equality in the
second); generic nonzero choices of the \(N^2\) parameters avoid
all finite previously occupied coordinates. For \(m\) divisible
by three and \(m\ge3r\), almost every uniform iid \(r\)-block uses
different triples and can be extended to identity with all rows
distinct, by inserting the two siblings and unused triples.
One prime slope per triple meanwhile gives
\(E_m\le m!(N/3)^{-m}\) by unique factorization. Support-only
shadow richness does not exclude AC.

**Palettes selected after the terminal, not before.** For the
uniform law on all physical records in the same failure setting let \(n=aN^3\) and sample a terminal with weight
\(A(t)^2/\sum A^2\). For two independent rainbow words at this
terminal, the average probability of sharing \(j\) or more exact
physical addresses is at most \(C_m n^{-j}E_m^{-j/m}\):
mark \(j\) disjoint matching slot pairs, use the probability
\(n^{-j}\) under the unconditioned uniform law and the \(2j\)-slot
Fourier bound. Choose one \(t\) with \(A(t)\gg_m E_m\) and
all \(m\) tails at most a constant times those averages, using
Markov (terminals with \(A\ll E_m\) have small squared-mass weight).
Now independently choose one uniform actual representative per
row and color each row independently into
\(K=\lfloor N^{1-2\rho-\epsilon}\rfloor\) palettes for fixed
\(0<\epsilon<1-2\rho\). In one palette, multiply the originating
mass of surviving actual \(t\)-words by \((K aN^2)^m\).
Its mean is \(A(t)\). Two words with inconsistent representatives
on a shared row cannot both survive. Otherwise \(j\) common
addresses cost a multiplicative second-moment factor
\((K aN^2)^j\) relative to independence. The chosen tails
therefore bound the relative variance by
\(O_m(N^{-\epsilon})\). Most palettes retain at least half the
expected normalized mass, by Chebyshev and Markov on the
fraction of failing palettes. Palette sizes concentrate around
\(N/K\) by the binomial tail and union bound. Normalizing within
a palette changes only a constant at fixed \(m\). In particular,
the very same preselected terminal has
\(\gg_m N^{\epsilon m}\) ordered distinct-row representations
on most of these small actual transversals, with probability tending
to one. This reflects a true all-uniform failure assumption and
does not by itself preclude that structure in the rational model.

## 7. Genuine Shifts: a weighted p-adic packing obstruction

On any true row \(y=x+h\) choose a common positive rational factor
\(t_e\) for each selected physical record, with no restriction
on its gauge assignment. Let \(D\) be the set of all \(x_e/t_e\)
and \(y_e/t_e\), and group the distinct scale values \(t\) by their
\(p\)-valuation. For any weights \(w_t\ge0\) such that
\(\sum_{v_p(t)=s}w_t\le1\) at each depth \(s\), one has
\[
\sum_e w_{t_e}\le 2 |D|\log_2(2|D|).
\]
In the finite \(p\)-adic cluster tree on \(D\), an edge between
the two aligned endpoints has difference \(h/t_e\). Its branch
depth determines \(v_p(t_e)\). For a vertex at that depth and
a chosen \(t\), at most two incident directed pairs are possible,
and each aligned ordered pair determines \(t\) and then the
physical endpoints. Charge each edge to an endpoint in a
non-largest child of its split. A vertex is charged at most
\(\log_2|D|\) times, since at each such step the descendant
size at least halves. The sum constraint bounds the weight per
charge by two. This yields both the unweighted
\(O(K|D|\log(2|D|))\) obstruction when there are at most \(K\)
distinct scales at each depth and the weighted sum of largest
multiplicities at each depth. The bound is about actual physical
records; no preservation of collision energy under scale alignment
is claimed.

Example: for \(p\ge3\), take \(D=\{1+\sum_{j=1}^d
\epsilon_j p^j:\epsilon_j\in\{0,1\}\}\). Each cube edge
\(a\to a+p^j\) gives the true shift-one pair
\((a/p^j,(a+p^j)/p^j)\) with factor \(p^{-j}\).
Different dimensions have different endpoint valuations, and
within one dimension the cube edges form a matching. All
\(2^d d/2\) records have distinct positive endpoints and
\(K=1\), showing sharp logarithmic order. This fixture has many
fewer than the original \(bN^2\) records per row for polynomial
\(b\), and does not refute AC. General shared-center incidence
would require extracting favorable aligned scales from the
canonical uniform collision estimate or its inverse.

**Coupling the packing to the compact joint witness.** Suppose
\(W\) is the witness of §1 with translate fraction at least \(p_0\)
for every label. Fix a true shift \(h\) and a start
\(w=(H,U,V,n)\in W\). The successful records of this shift land
in the fixed destination height-and-auxiliary slice
\(S=(H+h,n)\) of \(W\). Let \(R_S\) be the number of ratios \(U'/V'\)
in that slice and \(K_S^*=\min_p\max_s |\{V'\text{ in }S:
v_p(V')=s\}|\) for distinct right-coordinate values (set both
counts to zero if the slice is empty). On successful records
take \(t_e=v_e=V'/V\), where \(v_e\) is the original normalized
right endpoint of the record. Then \(y/t_e=c_{j(y)}\) while
\(x/t_e=c_{j(x)}(V/U)(U'/V')\). Therefore the aligned set \(D\)
has at most \(b(1+R_S)\) members. The packing bound controls
the number of successful records from this start by
\(O(b(1+R_S)K_S^*\log(2b(1+R_S)))\): it holds for every prime,
so the prime can be selected anew in each slice. On the other
hand summing successful records over starts gives at least
\(p_0|W|bN^2\). Thus every true height imposes a necessary
lower bound \(\gg p_0N^2\) on the mean over starts of
\((1+R_S)K_S^*\log(2b(1+R_S))\). In particular, if all reached
slices use at most \(L\) rays, some reached slice has
\(K_S^*\gg_{B,m}p_0N^2/((1+L)\log N)\) using the polynomial
size of \(W\). This is an actual shared-center consequence
of failure, but the witness may still be that large at arbitrary
fixed \(m\).

## Audit and next frontier

1. Duality: exact Fourier optimizer and compact joint witness;
   independent audit of transversal construction.
2. Entropy: single-terminal pinning and the weighted distinction from
   existence-only extensions; stationary collision entropy dual
   cross-checked by the auditor.
3. Law obstructions: sharp genuine Slopes separation between correlated
   slots and iid. Restrict conclusions to the stated class and moments.
4. Slopes transfer: bounded-unit row model criterion and explicit
   marginal-failure fixture; checked independently, using the original
   unit-equation theorem only.
5. Independent audit: exact entropy dual, sharp row-or-transversal
   loss and hereditary saturation equivalence.
6. Independent direct attempt: checked Slopes energy estimate and
   isolated shared-center incidence as the unresolved Shifts step.
   For comparison, abstract label rows indexed by \(i\) with labels
   \((i,2^{iN^2+j},3^{iN^2+j})\) have a common overlap \(\ge1/4\)
   on the sheared box given by \(1\le i\le2N\), \(1\le j\le2N^2\).
   The box has \(4N^3\) points, and the abstract optimized energy is
   \(\Theta_m(N^{-3})\) by two-dimensional output counting and the
   uniform \(E_1\) upper bound. These are not physical Shifts: the
   coordinates do not satisfy the shared-center equation. Such a
   witness rules out an argument that ignores that equation, not AC.

**Unresolved:** construct the uniform full transversal without
assuming hereditary AC; or use actual rational incidence to bound the
weighted completion probabilities in §6 at large fixed moments.
The bounded-unit models in §3 are sufficient, not forced by true all-law
failure. No new full AC or independent Erdős–Szemerédi proof is claimed.


**Verification performed.** Two independent Astra checks of the
canonical uniform quantile/capacity theorem and the physical multiplicity
bound. Further exact finite checks: 37,215 dense-count cases, 1,176
interpolation-margin cases and 14,580 distinct input/output records in
small radix fixtures, no failures. The algebraic and probabilistic
proofs above do not rely on these finite checks. No Lean certificate
was produced in this focused pass.
