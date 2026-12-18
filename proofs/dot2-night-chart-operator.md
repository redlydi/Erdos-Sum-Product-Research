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

Including ratio planes gives more precise pairwise bounds. Denote \(F_k=\{V=kU\}\), \(p_r=\nu(v/u=r)\). Between \(F_k\) and \(F_{k'}\) the norm is **exactly** \(p_{k'/k}\): only that multiplier class acts, and after translating the target back by any one of these labels the operator is convolution of that subprobability on the kernel \(V=U\). The \(\ell^2\) norm equals its mass by the same finite-support box argument; zero mass is trivial.

From \(F_k\) to \(t=aU+bV+c\), split the label law into subprobabilities indexed by \(r=v/u\). Their targets occupy pairwise disjoint ratio sectors \(F_{kr}\). In the \(r\)-part a fixed start determines \(u\) from \(h\) if \(a+bkr\ne0\), since \(t+h=(a+bkr)Uu+c\); hence the forward mass is \(\le N^{-2}\). If \(a+bkr=0\), it fixes \(h\), costing \(\le N^{-1}\). The reverse mass is at most \(p_r\). By Schur for each part and orthogonality of their target sectors,
\[
 \|\mathbf1_G T\mathbf1_{F_k}\|^2
 \le N^{-2}\sum_{a+bkr\ne0}p_r+ N^{-1}\sum_{a+bkr=0}p_r.
\]
Use the adjoint and the inverse physical labels for the reversed direction. Between \(F_k\) and a vertical noncoset target \(aU+bV=c\), \(abc\ne0\), in the \(r\)-part the relation \((a+bkr)Uu=c\) fixes \(u\) or has no solutions. Forward mass \(\le N^{-2}\), so the same orthogonality gives \(O(1/N)\) norm in either direction. A vertical coordinate target already had this bound. In particular only pairs of ratio planes escape even an \(O(N^{-1/2})\) norm decay. The latter exponent for mixed pairs cannot be upgraded uniformly: in the diagonal fixture take target \(t=c\), source restricted to \(U=V\) and the \(N\) height layers \(c-h\). Use amplitudes equal on these layers and on a common growing multiplicative Følner box in \(U\); the overlap with a normalized box on the target layer tends to \(1/\sqrt N\), because the matching height on each source layer has mass \(1/N\). These estimates do not prohibit energy escape through many different charts.
