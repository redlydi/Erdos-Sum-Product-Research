# Uncompressed nonconstant exponential Shifts sectors

**PROVEN.** In an original rational Shifts configuration, suppose \(K\) distinct actual heights \(h\) occur at one **numerical** gauge pair \(c,d>0\) on a sector
\[
 u^a v^b=C\exp(\lambda h),\qquad \lambda\in\mathbb R\setminus\{0\},\quad (a,b)\in \mathbb Z^2 \text{ primitive}.
\]
The right normalized endpoint is \(v=y/d\), left \(u=x/c\), and \(y-x=h\). The exponent \(b\) here is unrelated to the number \(b_{\rm cen}\) of possible centers. Under all-law failure at a fixed \(m\),
\[
 K\ll_m N^{8\rho},\qquad
 K\ll_m N^{6\rho}\quad\text{for normal }\pm(1,-1).
\]
There are no rational height restrictions and no additive digit compression assumptions on the shifts or on the gauges. In particular a sector with \(E\ge b_{\rm cen}^2 N^{8\rho+\epsilon}\) genuine physical edges suffices for AC at every fixed \(m\) (use \(6\rho\) for the ratio). Constants are independent of denominator sizes, the chosen prime, or the magnitudes of the normal coordinates. This is a result about an already-found sector, not proof that arbitrary AC failure yields such a sector.

## A valuation lemma for genuine affine heights

Let \(J_{\rm all}\) be any finite set of distinct positive integers. Let \(h_j=D_0(Z+jD)\ne0\) be rational, with \(D_0\ne0\), \(Z,D\) coprime integers and \(D\ne0\). Let \(w_j\) be arbitrary nonzero rationals of \(v_p(w_j)=j\). Consider labels with observables \(h_j\) additively and
\[
   \kappa h_j^e(1-w_j)^{\pm1}
\]
multiplicatively for a fixed integer \(e\) and a common nonzero scalar \(\kappa\); original equality implies equality of these two observables. Write \(A_m=(m!)^{1/m}N^{2\rho}\). If no original law has energy below \(N^{-2\rho m}\) at this \(m\), then
\[
      |J_{\rm all}|\ll_{m,|e|} A_m^3 .
\]
Indeed any \(B_m\) set in the two observables has size at most \(A_m\): uniform collision probability on a \(B_m\) set of size \(L\) is at most \(m!L^{-m}\). Here \(B_m\) means equality of unordered multisets of \(m\) chosen indices, allowing repetitions. If \(e=0\) a subfamily with positive depths spaced by more than \(\log_p m\), also all greater than \(\log_p m\), is already multiplicatively \(B_m\) by the least-depth calculation below. For \(e<0\) invert the multiplicative observable. Thus it suffices to prove the lemma for \(e>0\), with either choice of sign on \(1-w\).

There are \(O_m(A_m)\) occupied dyadic depth bands \(J\le j<2J\). From too many bands choose arbitrarily one index in each sufficiently separated band, giving lacunary, hence additive \(B_m\), indices. Affine \(h_j\) preserves the equivalence of additive equalities of \(m\) terms. The number of small depths bounded in terms of \(m,e\) can be absorbed.

Fix one large band. A nonpermutation product collision among spaced depths (\(|j-j'|>\log_p m\)) gives a nonzero homogeneous binary polynomial
\[
 P(X,Y)=\prod_{i=1}^{m}(X+j_iY)^e-\prod_{i=1}^{m}(X+j_i'Y)^e .
\]
Nonzero follows from unique linear factors over \(\mathbb Q[X,Y]\). For fixed \(m,e\), all primitive irreducible homogeneous factors of all such differences, and their contents, have heights \(J^{O_{m,e}(1)}\); this is the fixed-degree coefficient factor bound, including the factor \(Y\) if present (e.g. dehomogenize and apply Mahler measure, then restore the homogeneous factor at infinity). For two distinct primitive irreducibles, their nonzero homogeneous resultant has size bounded by a fixed power of \(2J\). At the primitive pair \((Z,D)\), at least one entry is a \(p\)-unit. Evaluate the resultant Bézout identity in that affine chart; both factors cannot have evaluations of valuation \(>C_{m,e}\log_p(2J)\) for a sufficiently large constant. Therefore over the whole band at most one factor \(F\), up to sign, has such unusually large valuation \(V\), allowing \(V=+\infty\).

Discard the at most one \(j\) in the band with \(v_p(Z+jD)>\log_p(2J)\). If \(p\mid D\) then \(Z\) is a unit; otherwise two discarded \(j\)'s would have difference divisible by a power of \(p>2J\). After canceling identical factors on the two sides of a putative product collision let \(j_0\) be the least surviving depth; its signed multiplicity \(k_0\) is nonzero and \(|k_0|\le m\). The quotient of the \(1-w\) products, minus 1, has valuation \(j_0+v_p(k_0)\): the first term is \(\pm k_0 w_{j_0}\), all higher powers have valuation at least \(2j_0\), and all other depths exceed \(j_0+\log_p m\). This holds whether the quotient was inverted or not. Hence a collision requires \(P(Z,D)\ne0\) and
\[
 v_p(P(Z,D))=j_0+O_{m,e}(\log_p(2J)).
\]
In fact that valuation is at least \(j_0\), since denominator valuations are nonnegative. For large \(J\) this requires the exceptional factor \(F\) with \(V<\infty\), and then
\[
   |j_0-\ell V|\le C'_{m,e}\log_p(2J),\qquad 1\le\ell\le me ,
\]
where \(\ell=\operatorname{ord}_F P\). With no exceptional factor, or with only \(V=\infty\), no such collision is possible after the deletion. Otherwise all depths outside those finitely many windows are jointly \(B_m\) after spacing at a constant cost. Any relevant window has \(V\gg_{m,e}J\), so the multiples \(\ell V\) are separated by much more than \(\log(2J)\).

For each window, separate signs of \(j-\ell V\) and \(j=\ell V\), and sort by dyadic distance \(W\le|j-\ell V|<2W\). Each side/window has \(O_m(A_m)\) occupied bands, by the same lacunarity argument in the shifted additive coordinate. In such a band recenter \(j=j_*+k\), for example using its least occupied index, and replace \((Z,D)\) by the still primitive pair \((Z+j_*D,D)\). Discard at most one local denominator of valuation \(>\log_p(2W)\). Every hypothesized product collision now gives a polynomial in the shifted variables of coefficients \(O(W^{O_{m,e}(1)})\). Its exceptional factor is the primitive transform \(F'(X,Y)=F(X-j_*Y,Y)\): it **divides this particular small polynomial**, so its own factor height is bounded locally, regardless of its prior expression. Its evaluation is exactly the same \(V\). Its multiplicity is preserved by the unimodular substitution and is the window's \(\ell\), by the global separation. All other irreducible factors have evaluation of valuation \(O_{m,e}(\log_p(2W))\) by the resultant with \(F'\). Therefore \(|j_0-\ell V|\ll_{m,e}\log_p(2W)\), impossible for \(W\) large in terms of \(m,e\) alone. For bounded \(W\) the whole band has boundedly many integer depths. Every distance band thus has \(O_{m,e}(A_m)\) depths. The first dyadic level, the distance-band level and the \(B_m\) bound give \(O_{m,e}(A_m^3)\) in total. The temporary discarded denominators are at most one per relevant band and fit the same count.

## From the actual sector to the lemma

The case of at most one height is immediate. Otherwise select one genuine edge per distinct height. Write \(h=h_0+\Delta s\) with integer \(s\) and \(\gcd(s)=1\) after taking \(h_0\) from the sector and the positive rational gcd of nonzero shift differences. The sector gives \(q=\exp(\lambda\Delta)\in\mathbb Q_{>0}\setminus\{1\}\): its powers \(q^s\) are ratios of true positive rational character values, and Bézout extracts \(q\). Choose any \(p\) with \(k=v_p(q)\ne0\). Failure allows at most \(O_m(A_m)\) different \(t=v_p h\), for choosing sufficiently separated valuations gives an additive \(B_m\) subfamily (valuation of the least unmatched term equals its depth plus valuation of its nonzero signed multiplicity, which is at most \(\log_p m\)).

At fixed \(t\), put \(\alpha=v_p(x)\), \(\beta=v_p(y)\). The true character equation gives
\[
    a\alpha+b\beta = C_0+ks .
\]
If \(\alpha>\beta\), then \(\beta=t\) and \(j=\alpha-\beta>0\). If \(a=0\) there is at most one \(s\). Otherwise \(j\) is affine-injective in \(s\), hence \(h\) is affine in \(j\), and the actual normalized observable is \(v=h/[d(1-x/y)]\) with \(v_p(x/y)=j\). This is the lemma with \(e=1\). If \(\beta>\alpha\), exchange roles (and use \(-h\) where appropriate). If \(\alpha=\beta<t\) and \(a+b\ne0\), the depths \(j=t-\alpha\) are distinct; \(v/u=(c/d)(1+h/x)\) directly gives a \(B_m\) subfamily by depth spacing. If \(a+b=0\) there is at most one \(s\) in this equal-depth branch. When \(\alpha=\beta=t\) there is at most one \(s\) at fixed \(t\). This proves \(K\ll_m A_m^4\). For the ratio normal \(\pm(1,-1)\), \(\alpha-\beta\) itself is already affine-injective in \(s\), so split it into its positive and negative signs and one zero; the lemma applies without first slicing on \(t\). This proves \(K\ll_m A_m^3\).

For each fixed numerical gauge pair and height a sector supplies at most two physical edges: as a function of actual \(x>0,x+h>0\) the logarithmic derivative of its character is \(((a+b)x+ah)/(x(x+h))\), with at most one zero. It is not identically zero for \(h\ne0,(a,b)\ne(0,0)\). Hence at least one of the \(b_{\rm cen}^2\) numerical pairs supports at least \(E/(2b_{\rm cen}^2)\) different heights. Counting indexed assignments instead of numerical pairs is unnecessary.

## A genuinely varying-gauge version

The same estimates apply to one chart of edges \(c=c_0\eta^s |h|^L,\ d=d_0\xi^s |h|^M\), for positive rational \(c_0,d_0,\eta,\xi\) and fixed integers \(L,M\), if \(q\eta^a\xi^b\ne1\). Split by sign of \(h\). An original equality of sums implies equality of the sums of \(s\)'s, so \(u\eta^s\) and \(v\xi^s\) are legitimate multiplicative observables. Choose \(p\) with \(v_p(q\eta^a\xi^b)\ne0\); at fixed \(t\), the affine-injective raw-depth logic is unchanged because all powers of \(|h|\) add a constant on this valuation slice. The observables use \(e=1-M\) and \(e=1-L\) in the unequal cases and \(e=L-M\) in the equal-depth case; apply the generalized affine lemma to the latter if \(e\ne0\). The \(N^{8\rho}\) exponent is unchanged. For the ratio normal without power factors (\(L=M=0\)), the slice-free \(N^{6\rho}\) still holds. More generally the \(N^{6\rho}\) bound is retained when \(L=M\), since the ratio still removes the difference of the two depth corrections and the unequal-case affine lemma handles the common-power factors. A chart has at most two edges per height; a union of a specified small number of such charts is thus a different sufficient counting criterion than the gauge-pair count.

These are uniform \(B_m\)-selection statements for actual labels. No extraction of an exponential sector is assumed proved. The determinant/height-free resultant proof and all degenerate regimes were independently checked; no Lean certification of this theorem is claimed.

## Physical obstruction to forcing cross-height center cycles

Take any genuine diagonal seed at shift 1, with \(x=cv,y=dv\), distinct endpoints, \(g\) side-distinguished numerical gauge names in total, and at least \(gN^3\) edges. Keep exactly \(gN^3\). Such seeds exist for \(g\asymp N^3\) with a large constant: choose generic positive \(c_i<d_j\) on a complete bipartite center grid, set \(v_{ij}=1/(d_j-c_i)\), and avoid the finitely many nontrivial endpoint-equality equations. Let \(h_i=H+i\). For each row scale raw endpoints of the seed by \(h_i\); choose as new gauges \(h_i c/q^i\) on the left and \(h_i d\) on the right, with \(q>1\) rational. Generic positive rational \(q,H\) avoid all unwanted cross-row coincidences. This gives \(b_{\rm cen}=Ng\), exactly \(b_{\rm cen}N^2\) real edges per row and labels \((h_i,q^i v,v)\). All gauges are private to one height, even though \(\chi=u/v\) is nonconstant exponential on the entire configuration.

Every label has \(\gg N\) mutually row-disjoint exact three-source repairs: for \(i\le N/2\) use the same \(v\) in rows \(i+a,i+b,i+a+b\) with signs \(+,+,-\), taking distinct positive \(a,b\le N/4\); reflect for larger \(i\). There are \(\gg N^2\) triples and each row meets \(O(N)\), so a greedy matching yields the assertion. This does not produce a cross-height center cycle: none exists in the underlying graph. More precisely, if \(E_m^\ast(V)\) is the infimum of multiplicative energy over seed laws, the optimum of the full configuration is between \(E_m^\ast(V)/(m(N-1)+1)\) and \(E_m^\ast(V)\). The upper bound uses one row; for the lower bound the output is completely determined by the shift sum and the product of seed coordinates, then use Cauchy–Schwarz over the possible shift sums. Thus an exponential sector and many disjoint repairs alone need not force a new linear-in-\(m\) improvement over the diagonal seed. This is not a counterexample to AC.
