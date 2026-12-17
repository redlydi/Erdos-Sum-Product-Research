# Dot-2: arity rigidity for local factorizations of a rational pair \(X,1+X\)

**PROVEN.** A positive injective Cartesian table with arbitrary pairwise multiplicative factors for both \(X\) and \(1+X\) cannot have five long axes. The threshold is absolute and does not assume the initial tables are algebraic or of bounded height. Exact rational factorizations with at most \(d\) variables per factor have at most \(d^2\) active variables; the rational three-local case in fact has sharp maximum five. These are structural restrictions on a representation format, not a way of forcing that format from general failure of AC.

## The local four/five-axis calculation

Write \(F=\log X\), \(G=\log(1+X)=h(F)\), \(s=h'(F)=X/(1+X)\). On an open region where each considered \(F_i\ne0\), put \(a_{ij}=F_{ij}/(F_iF_j)\). If \(F,G\) have vanishing third mixed distinct-variable derivatives (in particular, they are sums of functions of at most two variables), then every triple satisfies
\[
 a_{ij}+a_{ik}+a_{jk}=2s-1=\lambda .
\]
On at least five indices the edge values all equal \(c=(2s-1)/3\): subtract the equations for triangles \((i,k,l)\) and \((j,k,l)\); the differences \(a_{ik}-a_{jk}\) have pairwise opposite values for at least three indices outside \(i,j\), hence all vanish. The common value must satisfy \(3c=\lambda\). For distinct \(i,j,k\), differentiate \(F_{ij}=c F_iF_j\) in \(k\). Then \(0=(c'(F)+2c^2)F_iF_jF_k\), impossible on a positive chart because \(c'=2s(1-s)/3\). On a complex chart with local logarithms, the coefficient \(2(s^2-s+1)/9\) only vanishes at two isolated values; it cannot vanish throughout an open chart with active derivatives.

For exactly four active coordinates, the opposite classes of edge values are \(U=a_{12}=a_{34}, V=a_{13}=a_{24}, W=a_{14}=a_{23}\) and \(U+V+W=\lambda\). Differentiating a representative of each pair class avoiding coordinate \(k\) gives \(\partial_k U=U(U-\lambda)F_k\), similarly \(V,W\). Differentiate their sum: \(UV+UW+VW=-s(1-s)\). Differentiating that identity then gives \(UVW=0\). Thus the classes are exactly \(0,s,s-1\), in locally fixed order. Holding coordinate 1 free, the relation \(\partial_1\log|F_j|=a_{1j}F_1\) shows that the \(j\)-th flow for \(X\) (\(j=2,3,4\)) is a scalar depending on the other three coordinates times one of \(X,X(1+X),1+X\). These three vector fields give projective flows respectively fixing two of \(0,-1,\infty\). Starting from a univariate function in the first coordinate, the Möbius map of the other three coordinates therefore has its preimage of each marked value depending only on the unique coordinate whose flow does not fix that value. It follows that \(X\) is locally a cross ratio of four univariate reparameterizations. For rational \(X\) these can be chosen rational: fix rational baseline coordinates and obtain Möbius coefficients by rational interpolation at three distinct first-coordinate inputs; the resulting identities extend as rational identities. This extremal calculation requires regular active derivatives, not any assertion about arbitrary finite tables.

## Arbitrary finite pair-factor tables: a bound of 512 per short axis

Suppose \(X>0\) is injective along each coordinate line of a full 5-dimensional product grid, and both \(X\) and \(1+X\) are products of positive one- or two-coordinate tables (arbitrary real or rational entries are allowed). Then not all five axes can have length at least 513.

Anchor all coordinates at a baseline and fix one alternate per coordinate. Write \(x_0\) for the base value, \(x_k\) for the value with only the \(k\)-th alternate set. For each of five axes record a type \(z_i=(u_i,u'_i(k_1),u'_i(k_2))\), the actual axis value \(u_i=X(i)\) and the two values with a second chosen coordinate switched to its alternate. Choose the respective auxiliary lists
\[
 \{2,3\},\quad \{1,3\},\quad \{1,2\},\quad \{1,2\},\quad \{1,2\}.
\]
For each pair \(i,j\), the lists intersect at a \(k\notin\{i,j\}\). By pair-factorization, the multiplicative switch ratio in the \(k\)-th coordinate on the \(ij\) face is
\[
 A=(x_0/x_k)(u'_i/u_i)(u'_j/u_j),\qquad
 B=\big((1+x_0)/(1+x_k)\big)
      \big((1+u'_i)/(1+u_i)\big)\big((1+u'_j)/(1+u_j)\big)
\]
for \(X\) and \(1+X\), respectively. Slice-injectivity forces \(A\ne B\), as a common ratio would give \(A=B=1\) and no switch. Thus the anchored face value is \(R_{ij}=(1-B)/(B-A)\). Write \(\alpha=x_0/x_k,\ \beta=(1+x_0)/(1+x_k)\), and let
\[
 L_{ij}=(1+u_i)(1+u_j)-\beta(1+u'_i)(1+u'_j),\quad
 M_{ij}=u_i u_j-\alpha u'_i u'_j,\quad
 D_{ij}=\beta u_i u_j(1+u'_i)(1+u'_j)
       -\alpha(1+u_i)(1+u_j)u'_i u'_j .
\]
Then \(R_{ij}=u_i u_j L_{ij}/D_{ij}\), \(1+R_{ij}=(1+u_i)(1+u_j)M_{ij}/D_{ij}\). By anchored pair reconstruction, the full represented rational functions on the product of the five type spaces are
\[
 R=x_0^6\frac{(\prod_i u_i)\prod_{i<j} L_{ij}}{\prod_{i<j}D_{ij}},\qquad
 T=(1+x_0)^6\frac{(\prod_i(1+u_i))\prod_{i<j} M_{ij}}{\prod_{i<j}D_{ij}} .
\]
They reproduce \(X,1+X\) on the grid (the usual reconstruction is the product of all anchored pair values divided by the product of anchored single values cubed, times the sixth power of the base). Their common denominator is nonzero at every sampled type tuple. The numerator of \(T-R-1\) has **separate total degree at most eight in each three-coordinate type block**.

For each type set take the common zero locus \(V_i\subseteq\mathbb C^3\) of all degree-\(\le8\) polynomials vanishing on that set. Polynomial interpolation in the sense of this definition, one block at a time, makes the numerator vanish on \(\prod_i V_i\). There are at most \(8^3=512\) irreducible components in each \(V_i\): intersect at most three times with generic linear combinations of its defining polynomials, at each step keeping components already contained and cutting every still-positive-dimensional non-contained component. Bézout bounds the sum of degrees, including mixed dimensions, by \(8^3\); remaining non-contained points can be discarded. Thus some irreducible component \(W_i\) contains two distinct sample types along each axis. On the product \(\prod_i W_i\), the rational identity \(T=1+R\) holds, and \(R\) depends genuinely on each factor since the chosen sample product is pole-free and slice-injective. The numerator/denominator factors are generically regular and nonzero. On a common smooth complex chart choose one local direction in each factor with nonzero derivative. Local logarithms then have the same pair-factor interaction structure, and the five-variable derivative contradiction proved above applies.

A sparse-domain consequence: with pair-factor tables supplied only on an injective \(H\subseteq[n]^5\), no complete \(t^5\) box is possible at \(t=513\). Hence \(|H|\ll_t n^{5-1/t^4}\). Induct on the number \(k\) of factors: a \(t\)-set in the last factor has a common link avoiding the \((k-1)\)-box; sum these link sizes and apply Jensen to \(\binom{\deg(x)}t\), with densities \(O(1/n)\) trivial. The base case \(k=1\) is immediate. Likewise on a full large grid at least a constant \(1/[10t^2\binom t2^3]\) fraction of uniformly specified 3-faces fail the eight-entry alternating product identity for at least one of \(X,1+X\): average over \(t\)-subboxes, each of which must contain a bad face (if all pass, anchored successive differences integrate to pair terms).

## Rational locality of arbitrary fixed order

Suppose \(X=P/Q\) and \(1+X=R/Q\), with \(P+Q=R\) in coprime nonzero polynomials over \(\mathbb C\). If the two rational functions factor into products/quotients of factors each involving at most \(d\) variables, all irreducible factors in the three colors \(P,Q,R\) involve at most \(d\) variables. For two differently colored irreducible factors \(p,q\) with disjoint supports \(S,T\), the irreducible product \(V(p)\times V(q)\) (times the unused affine space) lies in the third zero set; some third-color factor vanishes identically there. It must use every variable of both supports: forgetting a variable on which \(p\) depends projects \(V(p)\) dominantly, and omission of it would force the factor to vanish identically on \(V(q)\), contrary to coprimality. Thus \(|S|+|T|\le d\). Choose a factor with maximum support size \(d\) and a nonconstant factor of another color (there are at least two nonconstant colors for nonconstant \(X\)). Their intersecting supports have union of size at most \(2d-1\), meeting every factor of maximum size by the disjoint-support lemma. Pin these variables at generic constants; preserve activity of all remaining variables by avoiding finitely many nonzero partial derivative identities. Now the maximum support is \(\le d-1\). Induction gives at most \(d^2\) active variables, since \(\sum_{j=1}^d(2j-1)=d^2\).

For rational **three-local** factors the bound sharpens to five. A useful extension of the disjoint-support lemma is: if both \(S\setminus T,T\setminus S\) are nonempty, some factor of the third color contains all of \(S\triangle T\). Treat common variables as parameters in a function field and factor over its algebraic closure. Irreducibility by localization and conjugacy of the geometric factors ensure each geometric factor still depends on every corresponding exclusive variable. The disjoint-support proof applies on those variables. If a specialized third-color factor were instead divisible by a geometric component of \(q\), Galois conjugation would give divisibility by \(q\) over the function field, contrary to coprimality and the presence of exclusive variables. Thus \(|S\triangle T|\le d\).

Pin a support \(S\) of size three from a maximum factor of one color. Every factor of the two remaining colors either lies inside \(S\), or has at most one variable outside it by the symmetric-difference bound. Relabeling the high color if necessary (equivalently, writing a signed ratio of the two low colors), the two low colors now give a product of univariate functions, and the high-to-low ratio is that product minus one. For at least two active univariate factors, the latter has a nonconstant numerator zero factor (choose generic other values and solve one nonconstant rational function for a generic nonzero value). Every such factor must use *all* remaining active variables, since omission of any one would allow its univariate term to vary on the zero locus; coprimality with each univariate zero/pole ensures this argument is valid. So at most three active variables remain. If there are exactly three, an original high-color factor uses all three in a support \(S'\) disjoint from \(S\). Every nonconstant factor of either other color must intersect both \(S,S'\), and by the symmetric-difference bound have at least half its support in each. Thus it has size two, one variable from each support. Comparing it to the high factor on \(S\) forces a factor of the third color of size at least three, a contradiction (also if the third color were constant). Hence at most two variables remain and total active arity is at most five. A positive four-variable cross ratio with one variable replaced by a product of two independent variables attains five with three-local factors. This rational conclusion does not assert an analogous sharp arity bound for arbitrary three-factor finite tables.

The finite pair-table argument and the rational support argument were independently audited. They rule out shrinking physical dictionaries by indefinitely increasing the arity **within these local factor models**, not arbitrary rational Slopes/Shifts or AC.

## A stronger weighted support bound, and a dictionary consequence

Assign any nonnegative weights \(w_i\) to the variables, and let \(A,B,C\) be the largest support weights of an irreducible factor of each of the three colors (zero for a constant). Then
\[
  \sum_{i\text{ active}}w_i\ \le A+B+C .
\]
This strengthens the quadratic arity bound to at most \(3d\) for rational \(d\)-local factors. Prove it first for strictly positive weights. Choose a maximum support \(S\) of weight \(A\), after permuting colors to make \(A\ge B,C\). For any factor \(T\) of the second color extending outside \(S\), maximality implies \(S\setminus T\ne\varnothing\). The symmetric-difference lemma gives \(A-w(T)+2w(T\setminus S)\le C\), so its remaining weight after fixing \(S\) is at most \((B+C-A)/2\); the same is true of the third color. If \(A>B+C\), both those colors depend only on \(S\), so the entire ratio depends only on \(S\). Otherwise specialize \(S\) generically, preserving all other active variables, and the sum of maxima is at most \(A+2(B+C-A)/2=B+C\), a drop at least the removed weight \(A\). Iterate. Allow zero weights by a limit.

For any finite sample \(\mathcal T\) of tuples from a genuine symbolic rational parameter family, choose a uniform \(Z\) on \(\mathcal T\), and set \(w_i=H(Z_i\mid Z_1,\ldots,Z_{i-1})\). For every support \(S\), \(\sum_{i\in S}w_i\le H(Z_S)\le\log|\pi_S\mathcal T|\). Thus
\[
 \log|\mathcal T|\le
  \sum_{\text{three colors}}\max_{\text{factor supports }S}
       \log|\pi_S\mathcal T| .
\]
If each factor has genuine private prime coordinates indexed by its support tuples, any signed dictionary spanning these samples has size \(D\ge |\pi_S\mathcal T|\) by projection of the true valuations and rank. Then \(|\mathcal T|\le D^3\), even for a sparse sample. This rules out the failure-specific budget \(D=N^{2\rho+o(1)}\) for \(N^2\) targets within this marker class. It does not assert such an estimate for shared-prime specializations, numbers of distinct factor values without rank, or arbitrary Shifts.
