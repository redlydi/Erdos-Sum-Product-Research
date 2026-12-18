# Restricted convolution on physical affine charts

Fix either original rational clause in [the AC test](https://github.com/redlydi/Erdos-Sum-Product-Research/blob/605e7a0d0697427c77049e6c28ab3d9982fe3093/proofs/affine-collision-test.md). Let \(\nu\) be uniform on its **physical edges**, pushed forward to labels. On the countable original group put \(T f(z)=\sum_l\nu(l)f(zl^{-1})\). No walk step or law below depends on a closing letter. We write states as \((t,U,V)\) for Shifts or \((X,Y,R)\) for Slopes.

**Theorem (true uniform law).** For any two affine planes \(F,G\) in the corresponding real coordinate space, intersected with the group, one has
\[
 \|\mathbf1_G T\mathbf1_F\|_{2\to2}\le C/N,
\]
except that in Shifts neither plane is allowed to be \(V=kU\) with \(k>0\). There is no restriction on coefficients, heights, or gauges. The exception cannot simply be dropped for arbitrary \(b\). In Slopes the constant can be taken as \(1+1/N\). For unions of \(I,J\) eligible planes the bound is \(C\sqrt{IJ}/N\).

### An incidence-to-operator lemma

For a fixed source-target pair, assume we can remove at each starting point moves of total probability at most \(e\), so any two *different* source states have regular common-label mass at most \(d^2\) for transitions into the target; assume the same with roles reversed and inverse label law (the regularity exclusions need not agree forward and backward). Write \(w=\max_l\nu(l)\). Then the restricted norm is \(O(e+d+\sqrt{w})\).

Indeed for finite subsets \(A,B\) of the charts, of sizes \(n,p\), put \(E=\sum_l\nu(l)|\{z\in A:zl\in B\}|\). Cauchy in the probability \(\nu\) gives \(E_{\rm reg}^2\le\sum_l\nu(l)(\sum_z1_{\rm reg}(z,l))^2\le E_{\rm reg}+n(n-1)d^2\): the diagonal is **exactly** \(E_{\rm reg}\) since records are indicators. Hence \(E\le (e+d)n+1\), and reversing gives the same with \(p\). Also \(E\le wnp\), since a pair of endpoints specifies at most one label. Consequently \(E\le(e+d)\min(n,p)+\min(1,wnp)\). The same one-sided inequalities suffice if one direction has the stronger immediate bound \(E\le en\).

For nonnegative finitely supported test functions split each into decreasing-rank shells indexed by \(i=0,1,\ldots\), sorting the positive entries into rank ranges \([2^i,2^{i+1})\) and truncating the last. If \(F_i\) is the shell maximum then \(\sum_i2^i F_i^2\le3\|f\|_2^2\), by charging the previous full shell. Use the monotone rectangle bound with \(n=2^i,p=2^j\). After dividing by \(\sqrt{np}\) its two terms are
\[
(e+d)2^{-|i-j|/2},\qquad
\sqrt w\,2^{-|i+j-\log_2(1/w)|/2}.
\]
Both matrices without prefactors have uniformly bounded row and column sums. Schur's test, applied to the two lists \(2^{i/2}F_i\) and \(2^{j/2}G_j\), proves the lemma; positivity and density remove the support restriction. Splitting chart unions into disjoint pieces and summing the bilinear bounds gives the stated \(\sqrt{IJ}\), or the actual factors \(\sum_i\|f_i\|_2,\sum_j\|g_j\|_2\) before Cauchy.

### Slopes

For a fixed start, any affine target \(\alpha X+\beta Y+\gamma R=\Delta\) specifies \(\alpha x+\beta y\) once \(r\) is known. Unless \(\alpha+\beta r=0\) the true relation \(y=rx+t_r\) then fixes \(x\) uniquely. If \((\alpha,\beta)\ne(0,0)\), at most one exceptional row costs \(1/N\), and the rest cost \(\le N/N^3\). A pure \(R\)-plane specifies the row directly. The same applies in reverse: knowing \(r^{-1}\) knows \(r\), and \(-y=r(-x)-t_r\). The maximal outgoing and incoming masses in the restricted kernel are therefore \(\le1/N+1/N^2\), proving the claim by Schur. More generally the bound for any law is \(\max_r\nu(r)+\sum_r\max_{l\text{ in }r}\nu(l)\).

### Shifts

Here each true height has mass \(1/N\), each label mass at most \(N^{-3}\). In fact each specified \((h,u)\) or \((h,v)\) has mass at most \(N^{-3}\): at most \(b\) distinct physical endpoints can take a prescribed normalized value in that row. Thus a projected pair \((u,v)\), or one normalized coordinate alone, has mass at most \(N^{-2}\) after summing rows. These bounds survive label inversion.

1. For graph planes \(F_i:t=a_i U+b_i V+c_i\) and \(F_j:t=a_j U+b_j V+c_j\), the edge relation is
\[
 (a_j u-a_i)U+(b_j v-b_i)V=h+c_i-c_j.
\]
Remove \(h=c_j-c_i\), costing \(1/N\). The remaining locus is empty or a line not through the origin. Distinct states of the source graph project to different \((U,V)\). A line through two such points, if it can occur, specifies its normalized normal uniquely since the right side is nonzero. Once \(h\) is given, it therefore fixes \(u\) if \(a_j\ne0\), or \(v\) if \(b_j\ne0\). Its total physical mass is at most \(N^{-2}\). For a horizontal target \(t=c_j\) every start instead fixes the height, settling that direction outright. Apply the lemma with \(e=d=1/N,w\le N^{-3}\), in both orientations.

2. A vertical noncoset plane \(aU+bV=c\), \(abc\ne0\), is also allowed. For graph-to-vertical transitions, different starts have different \((U,V)\); their two lines in label coordinates are \(aUu+bVv=c\), \(aU'u+bV'v=c\). They are distinct since \(abc\ne0\), so at most one projected pair \((u,v)\) can work. For vertical-to-graph, different starts with equal \((U,V)\) have different \(t\), and cannot send a common label into a graph. Different projected points of the source line are linearly independent (its constant term is nonzero), and differ in both coordinates. If both graph coefficients are nonzero, the two target conditions at fixed \(h\) thus determine \((u,v)\). If exactly one coefficient is nonzero, one target equation at fixed \(h\) already determines the corresponding coordinate. For a horizontal target use the one-start height bound. These observations give the same lemma in both orientations.

3. Between two vertical noncoset planes, first project to \((U,V)\): replace \(f(U,V,\cdot)\) by its \(\ell^2\) norm on the additive fibre and similarly for \(g\). Cauchy on each pair of fibres bounds the original bilinear form by its analogue for the projected law. In the quotient, distinct source points have distinct translated target lines, whose intersection has at most one point. This holds in reverse too. Use \(d=N^{-1}, w_{\rm quotient}\le N^{-2}\).

4. A vertical coordinate plane \(U=k\) or \(V=k\) can even have an unrestricted opposite support: in the orientation for which it is the target, each start fixes one normalized coordinate, costing at most \(N^{-2}\). The reverse mass is at most one, so ordinary Schur gives \(N^{-1}\). This exhausts affine planes apart from the stated ratio planes and planes with empty intersection.

The graph and mixed-chart proofs have a weighted variant: let \(\pi=\max_h\nu(h)\) and \(\sigma=\sum_h\max\{\max_u\nu(h,u),\max_v\nu(h,v)\}\) for the actual test law. In (1)–(4) replace \(N^{-1}\) by \(O(\pi+\sqrt\sigma)\): a regular line fixing one coordinate per height costs \(\le\sigma\), quotient atoms and coordinate masses are \(\le\sigma\), and \(w\le\sigma\). In particular all these comparisons are for one fixed law, not for separately optimized marginals.

**Why the ratio exception matters.** For \(b=2N^2+1\), take \(c_j=q^{2^j}\), integer \(q\ge4\). For each positive height \(h\), use all \(bN^2\) pairs \(j<k\), with \(x=h/(c_k/c_j-1)\) and \(y=x+h\); assign covering indices \(j,k\), respectively. The ratios are distinct (the 2-adic order identifies \(j\) in \(2^k-2^j\)); within a height the first endpoints are all below \(h/2\) and the second ones all above \(h\). Take the \(N\) integer heights sufficiently separated multiplicatively so their finite endpoint ranges are disjoint. With the common set of all normalized endpoints this is an admissible configuration (e.g. fixed \(B=3\) for large \(N\)), and every label has \(u=v\). The plane \(U=V\) is invariant and the restricted operator on it has norm one: finite shifts in the finitely generated torsion-free abelian subgroup generated by the labels have translates of larger and larger boxes with relative overlap tending to one. This is a counterexample to the omitted operator estimate, not to AC. In general \(q_*=\max_k\nu(v/u=k)\le\min(1,b/N^2)\) for the physical law: fixing \(h,k\) and a pair of gauges determines \(u=h/(c_{j(y)}k-c_{j(x)})\), whenever possible. A ratio-plane restriction on one side and unrestricted opposite support therefore costs at most \(\sqrt{q_*}\) by Schur, or \(q_*\) for two ratio planes.

### Finite-stabilizer algebraic charts

For either clause, take geometrically irreducible closed charts in the algebraic group over \(\mathbb C\), of affine-closure degrees at most \(D\), with no nonidentity stabilizer among the positive rational group states. A finite algebraic stabilizer suffices because the actual group is torsion-free. For two distinct starts the translated target charts are distinct irreducible varieties of degrees \(\le D\): translation by a fixed group element is affine-linear in the ambient coordinates. Two distinct curves intersect in at most \(D^2\) geometric points by Bézout's degree inequality; thus \(d^2\le D^2 N^{-3}\). For surfaces their intersection inside the group has dimension at most one and total degree at most \(D^2\). Components of constant row parameter (height \(h\) or multiplicative \(r\)) cost at most \(D^2/N\) in total. Each other curve meets a fixed row plane properly, yielding at most its degree many geometric points there; summing over \(N\) rows costs at most \(D^2/N^2\) by the full atom cap. Isolated points can be counted in the former budget. Reversing uses inverse labels, which have the same caps and uniformly distributed \(-h\) or \(r^{-1}\); inverse charts are not needed. Hence the restricted norm between two such curves is \(O((1+D)N^{-3/2})\); between two such surfaces it is \(O((1+D)N^{-1/2})\). If the pair-intersections of distinct translated target surfaces in both orientations have no constant-row curve component, isolated points can be charged directly by their atom masses and the latter norm improves to \(O((1+D)/N)\). These statements do not cover unrestricted algebraic subgroup cosets.

### Conditional multiplication along the actual iid walk

Let \(f_j=\nu^{*j}\), starting at the identity, and \(v_j=f_j/\|f_j\|_2\). The exact one-step norm ratio is
\[
 r_j=\|f_j\|_2/\|f_{j-1}\|_2=\langle v_j,T v_{j-1}\rangle\le1 .
\]
Choose deterministic state sets \(C_j\) (choices may depend on the law and the whole configuration). Write \(\epsilon_j=\|\mathbf1_{C_j^c}v_j\|_2^2\). Inserting the two restrictions and using \(\|T\|\le1\) bounds
\[
 r_j\le\min\{1,\|\mathbf1_{C_j}T\mathbf1_{C_{j-1}}\|+\sqrt{\epsilon_j}+\sqrt{\epsilon_{j-1}}\}.
\]
For \(K_j\) eligible planes use \(C\sqrt{K_jK_{j-1}}/N\). More generally apply the bilinear estimate to chosen chart pieces with their actual \(\ell^2\) masses. Consequently the original energy \(\|f_m\|_2^2=\prod_{j=1}^m r_j^2\) is bounded by the **squared** product of these bounds over any selected levels (others cost one). In particular \(q\) levels individually bounded by \(O_m(N^{-\eta})\) give \(O_m(N^{-2\eta q})\), sufficient at that fixed \(m\) if \(\eta q>\rho m\). This allows nonconsecutive levels, deterministic trimming, and inhomogeneous packet sizes; it does not assert such compression occurs.

Alternatively, let \(P\) be the common Hellinger probability from [the optimality argument](dot2-night-low-rank-format-overlap.md) at a failed moment, so \(\langle\sqrt P,T\sqrt P\rangle\ge s=N^{-\rho}/2\) for the physical law. Every union of \(K\) eligible planes with outside \(P\)-mass \(\epsilon\) therefore obeys \(s\le CK/N+2\sqrt\epsilon\). In particular \(o(N^{1-\rho})\) such planes must miss \(\gg N^{-2\rho}\) mass. This is chart complexity of an actual failure witness, not extraction of a chart cover from arbitrary failure. Neither original unrestricted AC clause is proved.

## Mixed ratio-chart refinement

Including ratio planes gives more precise pairwise bounds. Denote \(F_k=\{V=kU\}\), \(p_r=\nu(v/u=r)\). For nonempty rational sectors \(k,k'\in\mathbb Q_{>0}\), between \(F_k\) and \(F_{k'}\) the norm is **exactly** \(p_{k'/k}\): only that multiplier class acts, and after translating the target back by any one of these labels the operator is convolution of that subprobability on the kernel \(V=U\). The \(\ell^2\) norm equals its mass by the same finite-support box argument; zero mass is trivial.

From \(F_k\) to \(t=aU+bV+c\), split the label law into subprobabilities indexed by \(r=v/u\). Their targets occupy pairwise disjoint ratio sectors \(F_{kr}\). In the \(r\)-part a fixed start determines \(u\) from \(h\) if \(a+bkr\ne0\), since \(t+h=(a+bkr)Uu+c\); hence the forward mass is \(\le N^{-2}\). If \(a+bkr=0\), it fixes \(h\), costing \(\le N^{-1}\). The reverse mass is at most \(p_r\). By Schur for each part and orthogonality of their target sectors,
\[
 \|\mathbf1_G T\mathbf1_{F_k}\|^2
 \le N^{-2}\sum_{a+bkr\ne0}p_r+ N^{-1}\sum_{a+bkr=0}p_r.
\]
Use the adjoint and the inverse physical labels for the reversed direction. Between \(F_k\) and a vertical noncoset target \(aU+bV=c\), \(abc\ne0\), in the \(r\)-part the relation \((a+bkr)Uu=c\) fixes \(u\) or has no solutions. Forward mass \(\le N^{-2}\), so the same orthogonality gives \(O(1/N)\) norm in either direction. A vertical coordinate target already had this bound. In particular only pairs of ratio planes escape even an \(O(N^{-1/2})\) norm decay. The latter exponent for mixed pairs cannot be upgraded uniformly: in the diagonal fixture take target \(t=c\) with rational \(c\), source restricted to \(U=V\) and the \(N\) height layers \(c-h\). Use amplitudes equal on these layers and on a common growing multiplicative Følner box in \(U\); the overlap with a normalized box on the target layer tends to \(1/\sqrt N\), because the matching height on each source layer has mass \(1/N\). These estimates do not prohibit energy escape through many different charts.

## Sharper Slopes bound for whole lists of non-fibre planes

Call a Slopes plane *non-fibre* if some coefficient of \(X,Y\) is nonzero. Its exceptional direction is the (at most one) *actual* row slope \(r\) for which \(\alpha+\beta r=0\); a plane may have no exceptional direction. Let \(F,G\) be unions of \(I,J\) non-fibre planes. Then
\[
 \|\mathbf1_GT\mathbf1_F\|\le \frac{1}{N}+\frac{3\sqrt{IJ}}{N^2},
 \qquad
 \|\mathbf1_GT\|\le \frac{1}{\sqrt N}+\frac{\sqrt J}{N}.
\]
All operators are also contractions. The first estimate allows arbitrary repetitions of the same direction. The second needs no source restriction; the adjoint satisfies the same estimate with the source charts.

**Proof.** Partition the covered states into disjoint pieces by assigning each to a single chart. Further group the pieces by their actual exceptional direction. Write \(T_r\) for the unnormalized row kernel of total mass \(1/N\). On a source-target chart pair remove any row which is exceptional on *both* sides. Among the remaining rows, the ones exceptional on neither side have whole-kernel forward and backward degrees at most \(N/N^3=N^{-2}\): for a fixed state and fixed row, at most one physical edge reaches a transverse chart. For a row exceptional only on the target, the forward degree of that row is at most \(1/N\), but the reverse degree for this one row is at most \(N^{-3}\). Its restricted norm is therefore at most \(N^{-2}\) by Schur. The reverse argument covers a source-only exception. There is at most one of each. Thus the remainder of each individual pair has norm at most \(3/N^2\). Summing bilinear bounds over the disjoint pieces costs at most \(\sqrt{IJ}\). The removed row kernels across *all* pairs with common exception \(r\) are collectively \(\mathbf1_{G_r}T_r\mathbf1_{F_r}\), not separate independent errors for each pair. The sets \(F_r\) and \(G_r\) are disjoint across \(r\) on their respective sides. Their orthogonal direct sum has norm at most \(\max_r\|T_r\|\le1/N\).

For the one-sided estimate, split off all rows exceptional for their target's assigned chart. The orthogonality of the target pieces gives \(\|\sum_r\mathbf1_{G_r}T_r f\|_2^2\le\sum_r N^{-2}\|f\|_2^2=N^{-1}\|f\|_2^2\). In the residual kernel any start has probability at most \(J/N^2\) of landing in a listed plane whose direction is transverse to that row. The backward degree is at most one. Schur gives the other term.

For the optimality probability \(P\) above and \(K\) non-fibre planes leaving mass \(\epsilon\), the two-sided inequality is
\[
 s\le \frac{1}{N}+\frac{3K}{N^2}+2\sqrt\epsilon .
\]
Thus every \(o(N^{2-\rho})\) non-fibre cover misses \(\gg N^{-2\rho}\) mass. At an iid walk level the one-sided version gives \(r_j\le N^{-1/2}+\sqrt{K_j}/N+\sqrt{\epsilon_j}\), independent of the preceding support, or the analogous bound using the preceding support and the adjoint. The preceding squared-product rule applies unchanged.

For contrast, between pure multiplicative unions \(R\in A\) and \(R\in B\) the norm equals the restricted norm of convolution by the physical **slope marginal** in the multiplicative group between \(A,B\). Cauchy on each additive fibre gives the upper bound. For the lower bound lift any finitely supported nonnegative pair of test functions on those multiplicative states to its tensor product with the same normalized box indicator in the additive subgroup generated by the finitely many physical increments \((x,y)\). Expanding boxes make the box self-overlap across every increment tend to one, proving equality by approximation. No low norm for arbitrary fibre sets or concentration of the genuine escorts on non-fibre charts has been established.

## Arbitrarily varying planar sections over multiplicative Slopes states

Global affine planes are not required. Let \(L\) be a set whose intersection with **each** fibre \(R=z\) is contained in at most \(J\) arbitrary affine lines of the additive \((X,Y)\)-plane. The list may change completely at every \(z\), with no bound on the number, heights, or algebraic complexity of the different lists. If \(H\) is another such set with \(I\) lines per fibre, then
\[
 \|\mathbf1_L T\|\le N^{-1/2}+\sqrt J/N,\qquad
 \|\mathbf1_L T\mathbf1_H\|
 \le (N^{-1/2}+\sqrt I/N)(N^{-1/2}+\sqrt J/N).
\]
Here lines and assignments are statewise, not chosen after seeing a closing letter. The reciprocal bound holds for the adjoint, using actual geometric directions \(r\) on inverse steps as before. In particular the first original walk level has one genuine line per fibre.

For the proof assign each covered point one line in its *own* multiplicative fibre, marked by the at most one actual exceptional direction \(r\) parallel to that line. A starting state and row \(r\) determine the terminal multiplicative fibre exactly. An assigned terminal line transverse to \(r\) costs at most one physical edge in that row. Thus on moves transverse at both ends the forward degree is at most \(J/N^2\), the reverse degree at most \(I/N^2\). For a move exceptional at the terminal only, conditioning on the terminal state fixes the one possible row, so the reverse degree is at most \(I/N^3\); the forward bound one suffices. Source-only is symmetric. Both-ends exceptions again form orthogonal blocks \(\mathbf1_{L_r}T_r\mathbf1_{H_r}\) of norm at most \(1/N\), since every state has only one mark even though the lists vary. The four Schur bounds sum to the claimed product. In the one-sided estimate, terminal-exception norm is at most \(1/\sqrt N\) by orthogonal outputs, as before, and the remaining kernel costs \(\sqrt J/N\) by forward degree alone.

**Many distinct hard fibres.** Take a set \(B\) of \(M\) multiplicative values, allowing *all* additive states on those fibres. Off \(B\), take a set \(L\) with at most \(K\) lines per fibre. Put \(A=\{R\in B\}\cup L\), \(\beta=\sqrt{M/N}\), \(\delta=\sqrt K/N\). Then
\[
 \|\mathbf1_A T\mathbf1_A\|
 \le \beta^2+2(N^{-1/2}+\beta\delta)+(N^{-1/2}+\delta)^2 .
\]
Indeed between two exceptional fibres sets the maximal forward and reverse masses are both at most \(M/N\). From \(B\) to \(L\), the terminal-exception part still costs \(N^{-1/2}\); on the remaining moves the forward mass is at most \(K/N^2\), the backward mass at most \(M/N\) since the terminal multiplicative state fixes \(r\) once the source fibre is given. The reverse bound is identical. Within \(L\) use the preceding product.

Consequently, at a failed moment the optimality measure \(P\) has at least \(cN^{1-\rho}\) **distinct positive-mass multiplicative state fibres** on each of which every cover by \(cN^{2-\rho}\) additive affine lines misses at least \(c' N^{-2\rho}\) of the *conditional* \(P\)-probability. Here \(c,c'>0\) are sufficiently small absolute constants; use integer parts. Otherwise include all hard fibres in \(B\), and choose good lists separately in every other positive-mass fibre (the given escort has finite support). The outside total mass is then at most \(c'N^{-2\rho}\); choosing \(c,c'\) small makes the displayed norm plus twice the square root of that mass smaller than \(s=N^{-\rho}/2\) for all large \(N\), contrary to \(\langle\sqrt P,T\sqrt P\rangle\ge s\). This is a geometric necessity for the *same* true escort across physical rows. States \(R\) here can be products or inverse products of slopes; these are not asserted to be \(cN^{1-\rho}\) of the original single-letter rows, nor does the result imply full AC. The one-sided level estimate and squared-product transfer hold with the per-fibre line budgets just proved.

### Algebraic interpolation in each fibre, and robust point counts

The entire preceding fibre-bundle and hard-fibre argument remains valid if a list of \(K\) lines is replaced in each fibre by the zero set of an **arbitrary nonzero bivariate polynomial of total degree \(\le K\)**. Coefficients and polynomials need not be shared even between adjacent fibres. Assign a covered state one complex irreducible component through it; only affine-line components parallel to a true row direction acquire an exceptional mark (any non-real line containing two distinct real points is already defined over the reals). For a fixed start and row, physical terminal additive states lie on one actual line, at distinct points. Components with nonexceptional marks have total intersection with that line at most \(K\) by restriction of each component polynomial to the line and summation of its degrees: none contains the line. This remains true if a different component, not assigned at one of these points, is itself the moving line. Apply the same observation on inverse steps. Every degree, marking, and orthogonality bound in the previous argument is unchanged. For fibres with no line components, there are no exceptional terms at all.

By linear interpolation, any \(n<\binom{K+2}{2}\) additive points on a given fibre lie on such a polynomial: evaluation gives fewer homogeneous linear constraints than the dimension of polynomials of total degree at most \(K\) (rational coefficients suffice for rational points). Thus at the failed moment there are \(\gg N^{1-\rho}\) positive-mass state fibres on **each** of which even the best \(\gg N^{4-2\rho}\)-point list (with a sufficiently small fixed implied constant) misses \(\gg N^{-2\rho}\) of the conditional escort mass. This implies \(\gg N^{5-3\rho}\) total positive-mass states. More strongly, every global list of at most \(c_0 N^{5-3\rho}\) states misses \(\gg N^{-2\rho}\) of the total escort mass for sufficiently small absolute \(c_0>0\): take as exceptional all fibres with more than \(c_1 N^{4-2\rho}\) listed points, at most \((c_0/c_1)N^{1-\rho}\) fibres. Interpolate the remaining lists with \(K=\lfloor cN^{2-\rho}\rfloor\) and use the same mixed norm bound. This global claim uses the norm inequality again, not an assumption that all hard fibres have comparable probability.

**Mass even after deleting arbitrary fibres.** Define a positive-mass fibre to be rich if every degree-\(K\) curve leaves more than \(\theta=N^{-2\rho}/256\) of its conditional \(P\)-mass uncovered. For every set \(B\) of at most \(\lfloor cN^{1-\rho}\rfloor\) arbitrary values,
\[
 P(R\text{ is rich and }R\notin B)\ \ge\ N^{-2\rho}/128
\]
for sufficiently small absolute \(c>0\), \(K=\lfloor cN^{2-\rho}\rfloor\), and all sufficiently large \(N\). Indeed, leave \(B\) completely unrestricted and, outside \(B\), retain curves furnishing the good cover on every nonrich positive-mass fibre; use the empty list on the remaining fibres. The mixed-operator bound for this union tends to at most \(4cN^{-\rho}+o(N^{-\rho})\) in the sense of an upper bound (the terms are \(\beta^2,\ 2\beta\delta,\ \delta^2\), with \(\beta,\delta\le\sqrt c N^{-\rho/2}\)); take, for example, \(c=1/100\), so the bound is at most \(N^{-\rho}/4\) for large \(N\). By \(s=N^{-\rho}/2\) and Cauchy, the outside mass must be at least \(N^{-2\rho}/64\). But that outside mass is at most \(\theta+P(R\text{ rich outside }B)\), proving the claim with room. By interpolation the same rich fibres are hard for the corresponding point lists too. No mass per individual fibre is claimed.

## Shifts: arbitrary polynomial sections over additive state heights

A different argument uses the *genuine unnormalized endpoints* \(x,y\). Let \(F,G\) have, on each additive fibre \(t=z\), sections contained in polynomial curves in \((U,V)\) of degrees at most \(I,J\), respectively. Curves may vary arbitrarily with this state height and be reducible. Write \(k_h\) for the number of numerical gauge pairs \((c,d)\) actually present at physical shift \(h\) under the fixed covering assignment, and set
\[
 b_{\rm eff}=\frac{\sum_h k_h}{bN}\le b.
\]
Use the physical-uniform iid law. Then
\[
 \|\mathbf1_G T\mathbf1_F\|
 \le \frac{\sqrt2\,b_{\rm eff}\sqrt{IJ}}{N^2}
       +\frac{2}{\sqrt b\,N},
 \qquad
 \|\mathbf1_G T\|\le\frac{\sqrt{b_{\rm eff}J}}{N}
                         +\frac{1}{\sqrt b\,N}.
\]
For the adjoint one-sided bound replace the first term by \(\sqrt{2b_{\rm eff}I}/N\).

**Proof.** Write an edge as \(x=cu,\ y=dv,\ y-x=h\ne0\), starting at \((t,U,V)\) and ending at \((t+h,S,T')\), where \(S=Uu,\ T'=Vv\). At each covered point assign one complex irreducible component of its own fibre curve. At a fixed start, \(h,c,d\) determine the forward transport line in terminal multiplicative coordinates:
\[
    -\frac{c}{hU}\,S+\frac{d}{hV}\,T'=1 .
\]
If its line is not the assigned terminal component, the total number of allowed intersections with assigned transverse components is at most \(J\). Each intersection costs one physical edge at most for this specified gauge pair. Summing over cells gives forward nonexceptional degree \(\le J\sum_h k_h/(bN^3)=b_{\rm eff}J/N^2\). In reverse fix \(S,T'\) and \(h,c,d\). The source curve swept out by physical edges is
\[
    -\frac{cS}{hU}+\frac{dT'}{hV}=1 .
\]
This is an irreducible reciprocal line on the torus (inversion of a noncoset line); equivalently after clearing \(UV\) it is a degree-two hyperbola with nonzero coefficients and no boundary-line factor. By Bézout, at most \(2I\) points occur on transverse assigned components, giving reverse nonexceptional degree \(\le2b_{\rm eff}I/N^2\).

It is essential not to replace the remaining aligned transitions by free choices. Fix a terminal point \((t+h,S,T')\) together with its **assigned** component. If an arriving forward transport line is identical to that component, its normalized coefficients in the equation \(-a S+b' T'=1\) are uniquely fixed by the component. At this terminal point they determine \(x/h=aS,\ y/h=b'T'\). Thus per numerical \(h\) there is at most one possible physical edge: both actual endpoints have been identified and the covering indices were fixed, so there is no factor for alternate gauge names. Irrespective of the source state, the total backward mass of forward-exceptional moves is at most \(N/(bN^3)=1/(bN^2)\). The analogous reverse exception, at a fixed reached source point \((t,U,V)\), has unique coefficients in \(-a/U+b'/V=1\) and determines \(x/h=a/U,\ y/h=b'/V\); its forward mass is at most the same quantity. Empty or incompatible components produce no exception. Split into moves nonexceptional both ways, forward-exceptional, and the remaining reverse-exceptional. On the first part Schur uses both nonexceptional degree bounds, on either exceptional part use \(1/(bN^2)\) in one direction and one in the other. The one-sided estimate uses only terminal exceptions. Nothing was conditioned on a random closing pair when choosing the law.

For any law on physical edges the same proof replaces \(b_{\rm eff}/N^2\) by \(\Lambda=\sum_{h,c,d}\max_{e\text{ in cell }(h,c,d)}\nu(e)\) and \(1/(bN^2)\) by \(\Sigma=\sum_h\max_{e\text{ in row }h}\nu(e)\), with empty maxima zero. Thus rare cells can be controlled by their actual weight. This does not imply small \(\Lambda\) or small \(b_{\rm eff}\) universally.

**Many hard additive fibres when the cell budget permits.** For a set \(B\) of \(M\) completely unrestricted state-height fibres and \(L\) of degree \(K\) per other height, write \(\beta=\sqrt{M/N}\), \(\delta=\sqrt{K b_{\rm eff}}/N\). The restricted norm on \(\{t\in B\}\cup L\) is at most
\[
 \beta^2+(1+\sqrt2)\beta\delta+\sqrt2\,\delta^2+
 \frac{4}{\sqrt b\,N}.
\]
Between bad fibres both degrees are \(\le M/N\). From a bad fibre set to \(L\), forward nonexceptional mass is at most \(\delta^2\), reverse mass at most \(M/N\), and the terminal-exception norm at most \(1/(\sqrt b\,N)\); reverse orientation gives \(\sqrt2\beta\delta+1/(\sqrt b\,N)\). The remaining term is the two-sided estimate just proved.

Under actual all-law failure choose \(M=\lfloor cN^{1-\rho}\rfloor\), \(K=\lfloor cN^{2-\rho}/b_{\rm eff}\rfloor\) for small absolute \(c\); the geometric statement is useful when this degree is at least one. With \(c=1/100\) the norm upper bound is at most \(N^{-\rho}/4\) for sufficiently large \(N\). As in Slopes, call a positive-mass state-height rich if every degree-\(K\) curve misses more than \(N^{-2\rho}/256\) of its conditional escort mass. Outside *any* \(M\) state-height fibres, the rich ones carry at least \(N^{-2\rho}/128\) total escort mass. On each, every list of fewer than \(\binom{K+2}{2}\) multiplicative-coordinate pairs also misses this fraction of conditional mass by interpolation. These are genuine mixed-height/multiplicative spread bounds at small \(b_{\rm eff}\), not an extraction for arbitrary normalization gauges. All transfer statements again apply only to deterministic sections of the actual walk.

**A genuine AC-satisfying obstruction to deleting the gauge factor.** At \(b=2N^2+1\) a two-sided estimate forcing decay on every degree-one height bundle is false, *even when every single ratio class has mass only \(1/N\)*. Take \(h=1,\ldots,N\), a prime \(p>N+3\), and \(N^2\) otherwise distinct odd primes \(\ell_i\ne p\). Choose increasing positive integer gauges \(c_1,\ldots,c_b\) with \(v_p(c_j)=j\). Modulo \(\ell_i\) assign \(c_{2i-1}\equiv2,\ c_{2i}\equiv1\), and every other gauge \(\equiv1\). These conditions can be imposed by ordinary CRT on each gauge separately, including \(c_j\equiv p^j\bmod p^{j+1}\). At each new gauge choose it sufficiently large (e.g. successive ratios \(>4\)) and avoid finitely many exact values so that all quotients \(c_k/c_j\) for \(j<k\) are distinct. Within the new quotient batch equality is already impossible because older centers are distinct.

For every \(j<k\) at each height use normalized \(u=h/(2^h c_k-c_j),\ v=2^h u\) and actual endpoints \(x=c_j u=h/(2^h c_k/c_j-1)\), \(y=x+h=c_k v\). There are exactly \(bN^2\) records per height. All first endpoints are in \((0,1/2)\). The rational denominator \(2^h c_k/c_j-1\) is a \(p\)-unit congruent to \(-1\), so equal first endpoints force \(h\equiv h'\pmod p\), hence \(h=h'\). Then quotient distinctness gives equality of the pair. All second endpoints are correspondingly distinct by their integer parts, and none is a first endpoint. The fixed covering and positive endpoint requirements hold.

The physically uniform law moves the subgroup \(\{(t,U,V):t\in\mathbb Z,\ V=2^t U\}\) to itself, hence has restricted norm one there by finite-support Følner boxes. Each height fibre of that subgroup is just one line; the \(N\) numerical ratio classes \(v/u=2^h\) have equal masses. By contrast at \(h=1\) choose uniformly only the \(N^2\) disjoint designated gauge pairs: \(u_i=1/(2c_{2i}-c_{2i-1})\) has strictly negative valuation at \(\ell_i\), and all other selected \(u_k\) have valuation zero there. Therefore a true joint collision requires identical counts of every selected index on both lists. Its probability is at most \(m!/(N^2)^m\), giving the original (AC) at every fixed moment for sufficiently large \(N\). This exact obstruction concerns the operator on a proposed compressing bundle, not joint failure.

# Arbitrarily many Shifts gauges: moving noncoset curves with controlled coefficient changes

This complements the [physical chart operators](dot2-night-chart-operator.md). Use one original Shifts configuration and its uniform physical iid law. At state height \(t\), the source section is modeled by \((a_F(t)U,b_F(t)V)\in C\); at height \(s\) the target is modeled by \((a_G(s)S,b_G(s)W)\in D\). Coordinate scales are arbitrary positive reals. Sections may be subsets of these models. Assume \(C,D\) are irreducible complex curves in the two-dimensional algebraic torus, of affine closure degree at most \(d\), with no nonidentity stabilizer among the positive real points of the subgroup used below. In particular any geometrically irreducible curve that is not a translate of a one-dimensional algebraic subgroup has finite algebraic stabilizer and qualifies. For a finite stabilizer this follows from torsion-freeness of positive points; conversely a positive-dimensional stabilizer of an irreducible curve forces it to be a subgroup translate.

Assume that for each true physical shift \(h\) there is a finite menu \(M_h\) containing
\[
  \left(a_G(t+h)/a_F(t),\ b_G(t+h)/b_F(t)\right)
\]
for all relevant neighbouring heights (nonempty source and target sections suffice). The menu may be different at each \(h\); the pair selected can vary with \(t\). Put \(L=N^{-1}\sum_h |M_h|\). Then, for an absolute \(C_0\),
\[
 \|\mathbf1_GT\mathbf1_F\|_{2\to2}\le C_0 L(d+1)/N.
\]
If only the target is modeled by a curve and the source is arbitrary but supplied any normalizing functions witnessing the same transition-menu assumption, the bound is \(C_0 L\sqrt{(d+1)/N}\). There is no bound on \(b\).

**Proof.** Express nonnegative test amplitudes on each height fibre in their own normalized coordinates and extend by zero off the transformed state set. Enlarge the multiplicative group to the subgroup of the positive reals generated by the scales, the physical coordinates and the finitely many menus needed by the tests. In these coordinates a record \(l=(h,u,v)\) moves \(z\) to \(z(m_1u,m_2v)\) when the selected menu pair is \(m=(m_1,m_2)\). For fixed \(l,m,z\), sum the valid height translations:
\[
 \sum_{t:\ m(t,h)=m}f_t(z)g_{t+h}(z(m_1u,m_2v))
 \le F_*(z)\,G_*(z(m_1u,m_2v)),
\quad F_*=(\sum_t f_t^2)^{1/2},\quad G_*=(\sum_sg_s^2)^{1/2}.
\]
This is Cauchy and injectivity of \(t\mapsto t+h\); the selector is removed only *after* fixing a numerical move. Summing gives a dominating bilinear convolution of the two new amplitudes with positive measure
\[
 \widetilde\nu=\sum_{l}\nu(l)\sum_{m\in M_{h(l)}}\delta_{(m_1u,m_2v)}.
\]
Its mass is \(L\) by the true uniform height marginal. Each atom has mass at most \(L/N^2\): for a fixed \(h,m\) that atom fixes \(u,v\), and the physical label weight is at most \(N^{-3}\). If \(L=0\) the operator is zero. Otherwise the normalized law \(\eta=\widetilde\nu/L\) has largest atom \(w\le N^{-2}\).

For distinct projected starting states, two translates of the target curve are distinct irreducible curves and have at most \(d^2\) common points. The \(\eta\)-mass of common moves is therefore \(\le d^2w\); similarly for inverse moves to the source curve. By the proved incidence-to-operator lemma, \(\|\mathbf1_D T_\eta\mathbf1_C\|\ll(d+1)\sqrt w\). In the one-sided case square the norm: \(\|\mathbf1_DT_\eta\|^2=\|\mathbf1_DT_{\eta*\widetilde\eta}\mathbf1_D\|\), where here \(\widetilde\eta\) denotes the inverse probability. Its largest atom is still at most \(w\), so use the two-sided curve estimate on \(D,D\). Multiplying by \(L\) gives both claims. The test-function argument uses finitely supported amplitudes; density removes this restriction.

For example, take \(a_F=a_G=\alpha\), \(b_F=b_G=\beta\) with \(\alpha,\beta\) multiplicative-valued characters of the additive state-height group. Then \(L=1\): the models can move exponentially in \(t\), need not be algebraic in the ambient three-dimensional group, and may have an infinite height-direction stabilizer there. For the one-sided assertion the same normalizers can be assigned on every unrestricted source height. Thus for independently varying character twists and noncoset target curves \(D_j\), disjointifying the target sets and applying the one-sided estimate gives norm \(\ll(\sum_j (1+\deg D_j)/N)^{1/2}\). In the general finite-menu version put \(L_j^2(1+\deg D_j)\) in the sum instead. This rules out a low-complexity cover even at large \(b\); it does not derive such models for actual unrestricted witnesses. Coset curves are deliberately excluded: the genuine \(V=2^t U\) construction in the companion note has norm one.
