# Round XXIX: diagonal restriction on positive encodings of true additive labels

**Proven from auxiliary relative unit restriction (RU), not either affine estimate.** This is a transference between additive lower moments and multiplicative upper moments, on the *same actual weights and encoded labels*. It applies to entire scalar word banks, not just one fixed additive terminal or a previously normalized nondegenerate shape set. In particular it applies to the actual ordered abscissa or ordinate supplier tuples in genuine positive repairs. The positivity of a common encoding removes one entire tensor loss from a general rational-chart argument.

## Abstract theorem, with two independently chosen moment orders

Fix original m and any auxiliary \(\ell,d\ge1\). On distinct rational numbers \(T\), assume every probability law \(\nu\) supported there has
\[
                       \|\widehat\nu\|_{L^{2m}(+)}\ge a>0.                       \tag{1}
\]
Choose for each \(t\in T\) ONE tuple \(b(t)\) of d positive rationals, with
\[
                      \sum_{i=1}^d b_i(t)=A+Bt,\qquad B\ne0                  \tag{2}
\]
using shared rational A,B. The tuples need not be consistent in any other way. Let H be any rank-s subgroup of the MULTIPLICATIVE group of d-tuples, not necessarily a product of scalar subgroups. For arbitrary complex weights on the indexed true t and any epsilon>0,
\[
 \left\|\sum_{t\in T} w_t\chi_{b(t)H}\right\|_{L^{2\ell}(\times)}
  \le C_{m,\ell,d,\epsilon}\, e^{\epsilon s}|T|^\epsilon
                 a^{-1}\left(\sum_{t\in T}|w_t|^2\right)^{1/2}.                 \tag{3}
\]
Even if two encoded tuples agree modulo H, the right side still counts their separate coefficients. There is NO per-coordinate loss of \(a^{-1}\); the auxiliary \(\ell\) is arbitrary fixed, independently of the original m.

**Proof.** Set \(M=|T|\). Against a norm-one \(L^{(2\ell)'}\) dual on the d-tuple quotient, restrict to a nonempty coefficient level set of absolute value >=u, \(0<u\le1\). A rotation and pigeonholing into four quadrants retain a constant fraction with real part >=u/sqrt 2; hermitianization \(\Phi(z)\mapsto(\Phi(z)+\overline{\Phi(\bar z)})/2\) now makes those Fourier coefficients genuinely real while not increasing its norm. This makes their m-fold products positive, which an uncorrected quadrant phase would not guarantee. Call the retained set D, of cardinal n. By (1), the uniform law on D has additive m-word collision at least \(a^{2m}\). Thus its largest ordered m-word sum fiber, of size L, satisfies \(L\ge n^m a^{2m}\), because collision probability is at most the largest normalized sum atom.

Fix one such sum terminal. By (2), concatenate the d-tuples of an ordered m-word on it. Their md positive coordinates have one fixed positive total. Divide every coordinate by this total. We obtain L DISTINCT genuine nondegenerate unit-equation solutions with sum one: the raw tuple recovers the m individual t's by (2), and positivity excludes all proper vanishing homogeneous subsums. This is the point at which a single specified sum terminal suffices; no unknown common projective scale remains. For m=d=1 the same conclusion is trivial. On the other hand the m-fold tensor of the hermitianized dual has norm <=1 at exponent \((2\ell)'\) on the quotient by \(H^m\) and its coefficient at each unnormalized concatenation is at least \((u/\sqrt2)^m\). A common coordinate translation due to normalization preserves the Fourier norm. Hence the uniform L-point Fourier sum on this quotient has \(L^{2\ell}\) norm at least \((u/\sqrt2)^m\). Apply [RU](dot-round-28-unit-restriction-modulo-nuisance.md), with actual indexed multiplicities and nuisance rank <=ms. Since \(L\le M^m\), this gives for any preassigned tolerance \(\eta>0\)
\[
      L\le C_{m,\ell,d,\eta} e^{\eta s}M^\eta u^{-2m}.
\]
Consequently the full original dual level set has
\[
       \#\{t:|\widehat\Phi(b(t)H)|\ge u\}
               \le C_\eta e^{\eta s}M^\eta a^{-2}u^{-2},
\]
after renaming tolerances and restoring the constant-factor quadrant. The sum of squares of all M dual scores is at most \(C_\eta e^{\eta s}M^\eta a^{-2}(1+\log M)\) by decreasing rearrangement. Absorb the logarithm with smaller tolerances and dualize to prove (3).

## Every scalar word bank, and actual supplier multiplicative expansion

On original all-law Slopes failure, any set of distinct scalar outputs from a fixed affine linear additive projection of j genuine physical records carries the lower bound (1) with \(a=N^{-j\rho}\). Indeed choose one actual ordered j-tuple per scalar. Group collision of two m-words on those tuples forces equal scalar sums; the [exact optimized tensor identity](dot-ac-one-row-equivalence.md) bounds collision of ANY such tuple law below by \(e_m(S_{\rm phys})^j\). No independence among the j representative positions is required. In particular the entire N³ abscissa bank has \(a=N^{-\rho}\), as does its ordinate counterpart. For positive magnitudes of pure signed differences use the suitable orientations. A fixed finite set of orientation cases can be split. For a polynomial-size bank and a fixed rank bound \(s\le C\log N\), (3) reads
\[
                     \Lambda^\times_{2\ell}\{b(t)H:t\in T\}
                                \le N^{j\rho+o(1)}.                            \tag{4}
\]
All tolerances in N are arbitrary positive fixed slack, and j,m,ell,d,C precede N. Taking d=1 gives (4) on the ordinary positive translated scalar values themselves; if both signs relative to a prescribed translation occur, split signs, discard at most one zero value, and invert that sign in the negative class. This supplies multiplicative restriction on WHOLE physical additive word banks at all auxiliary moments. The affine shift used for a particular encoding must be fixed across the tested members.

For the actual [closed terminal repair construction](dot-round-25-slopes-closed-positive-terminal-cores.md), fix a terminal, a successful book, and one ordered actual repair for every chosen target record z. Thus \(x_z=t_x-\sum_{a\in B_z}x_a\) with the same d=j_source-1 supplier slots for all targets. Choose one shift c below all abscissae in that book and encode a target by
\[
                         b(z)=(x_a-c:a\in B_z).
\]
Its positive coordinate sum equals \(t_x-dc-x_z\). All original target abscissae are distinct; (4) therefore applies with **one target slot cost** \(a=N^{-\rho}\), regardless of the supplier length d. This gives on any M such targets:
\[
 E^\times_\ell\big((b(\cdot)H)_*U_{\text{actual targets}}\big)
                   \le N^{2\rho\ell+o(1)} M^{-\ell}.
\]
More generally (3) applies to their actual nonuniform complex weights and hence any actual retained one-slot marginal via its own squared masses. No replacement by an optimized supplier law and no fake independence of coordinates. The same holds for ordinates, with their own common translation to make the sources positive. It is not a bound for the PRODUCT of the d entries, nor can one keep an uncharged different translation per target.

## Ratio operator on unrestricted scalar physical word banks

For example take polynomial-sized sets of distinct positive additive scalar outputs A,B from j_A,j_B physical slots, respectively. Let \(P\) be any positive scalar alphabet obtainable as the image of k actual slope slots under a common fixed multiplicative word map, possibly with a common translate. On a scalar quotient by a rank \(O(\log N)\) subgroup H the graph allowing \(b/a\in PH\), with A,B still indexed by their actual elements, satisfies
\[
            \|1_{\{b/a\in PH\}}\|_{\ell^2(A)\to\ell^2(B)}
                  \le N^{(j_A+j_B+k)\rho+o(1)}.                                \tag{5}
\]
Indeed \(P\bmod H\) retains optimized multiplicative Fourier norm at least \(N^{-k\rho}\) (tensor true slopes, then project). Choose the [KKT positive dual](dot-round-28-slopes-bilinear-terminal-ratio-kernel.md) on that quotient, nonnegative coefficients everywhere, >=\(N^{-k\rho}\) on \(P\bmod H\). Dominate the adjacency sum by its convolution kernel at cost \(N^{k\rho}\). Fourier Hölder with the two vertex \(L^{4m}\) estimates (4) on A and B proves (5). Polynomial-size alphabets ensure all remaining losses are subpower; quotient multiplicities were already retained in (3). In particular all positive true physical abscissa and ordinate *differences* may be used without fixing additive word totals or assuming a nondegenerate signed-sum decomposition beforehand. For the original slope alphabet and two difference banks the exponent in (5) is \(5\rho\). If the secants from different original rows form nearly a matching this bound is compatible with many different rows. No proof extracts excess degree on the unrestricted input.

## Distinct scope of the general rational-chart inequality

For a fixed rational readout f of joint parameter tuples, not necessarily a positive affine sum, the [toric cell proof](dot-round-29-additive-restriction-rational-unit-charts.md) gives the weaker level exponent four by counting all \(2m\)-word cells, with one joint tensor-test factor per output. Namely under (1), \(M_u\ll e^{\eta s}M^\eta a^{-2}u^{-4}\), and increasing rearrangement slack gives \(\|\sum w_t\chi_{d_tH}\|_{2\ell}\ll e^{\eta s}M^{1/4+\eta}a^{-1/2}\|w\|_2\). For (2) positivity of concatenated inputs is what removes the \(M^{1/4}\) loss. Neither result identifies the joint supplier multiplicative terminal with the already fixed positive terminal in the original (+,+,times) group. Full Slopes remains open here.