# Rational dispersion on exact Shifts sectors: primitive primes and p-adic depth

**PROVEN.** Two rational mechanisms give the true original fixed-moment AC bound on structured real sectors of Shifts. Neither follows solely from the rank cap, and neither is asserted on every original input. Use raw endpoints \(x,y=x+h\) and actual assigned gauges \(c,d>0\), so \((u,v)=(x/c,y/d)\).

## Matched cyclic center ratios on one fixed ray

Fix an actual row h and an exact normalized ray \(u/v=r>0\). Select \(e\) genuine edges with \(d/(r c)\in q^{\mathbb Z}\) for one fixed rational \(q>1\). There is **no** common scalar requirement on all selected centers. Put \(c_L=c\) and \(c_R=d/r\). Their bipartite graph splits into cosets of \(q^{\mathbb Z}\), because each used ratio is in that group. Treat gauge names as separate vertices (at most \(2b\) altogether), and choose a nonempty component with \(e_*/v_*\ge e/(2b)\). In it write \(c_L=\lambda q^{i}\), \(c_R=\lambda q^{j}\), for a common positive rational \(\lambda\). The raw equation gives
\[
 u=h/(c_R-c_L)= (h/\lambda)\,q^{-i}/(q^{j-i}-1).
\]
For a fixed signed difference \(k=j-i\ne0\) and one left vertex this specifies a unique raw x, so at most one original ID uses it. Thus there are at least \(e/(2b)\) signed differences and at least \(e/(4b)\) different positive exponents \(|k|\). (In fact sign of k is fixed by h, but no saving here is needed.) Discard exponents \(1,2,6\) and choose one true edge for every remaining exponent. Call their number K.

Write \(q=A/B\) in coprime positive integers. [Bang–Zsigmondy](https://zenodo.org/records/2131326) gives a prime dividing \(A^n-B^n\) and no \(A^j-B^j\) for \(0<j<n\), at each retained n. That prime does not divide AB. In an equality of products of two equally long lists of these normalized u values, the shared factor \(h/\lambda\) cancels; all factors that are powers of q are units at that prime. Take the largest retained exponent whose multiplicities differ between the lists, and cancel all larger exponents (there is only one chosen edge per exponent). Its primitive prime has a nonzero signed valuation contribution, and every remaining smaller exponent contributes zero. Contradiction. Thus **every** product collision is a permutation of the chosen edges, and their actual uniform law gives \(E_m\le m!/K^m\), for all m with the same law. In particular \(e\ge bN^{2\rho+\epsilon}\) suffices for original AC at each fixed m. There is no height restriction on q, \(\lambda\) or any centers, and no small-rank assumption on the full transverse parameter values. Personal gauges must have the stated matched cyclic ratio on the selected edges; no such match is forced by the general exponential-ray inverse.

## A p-adic depth criterion with arbitrary opposing gauge names

Fix a prime p and one actual **right** gauge name d. On physical edges with \(j=v_p(x/y)>0\) the tested \(v=(h/d)/(1-x/y)\). The left gauge may be entirely arbitrary. Suppose the shift values are represented in a rational additive progression
\[
 h=\sum_{i=1}^{r_0}A_i s_i,\qquad A_i\in\mathbb Q,\quad s_i\in\mathbb Z,\quad |s_i|\le T
\]
where \(r_0=N^{o(1)}\), \(\log(2+T)=N^{o(1)}\); the \(A_i\)'s need no height bound. A constant shift, or an affine progression with an arbitrary offset, is included by allowing a fixed digit 1. If this right star contains \(N^{2\rho+\epsilon}\) distinct positive depths j, original AC at each fixed m holds on its true labels. The reflected statement uses a fixed **left** gauge with \(v_p(y/x)>0\) and \(u=(-h/c)/(1-y/x)\).

For reference: if integer rows in dimension D have coefficients bounded by L in absolute value, the finite p-adic valuations of their nonzero evaluations on any fixed rational vector are coverable by at most D windows of width \(O(D\log_p(2DL))\). Otherwise D+1 valuations can be chosen pairwise farther apart. A minimal rational dependence among those rows has nonzero integer cofactor ratios with coefficients bounded by \((DL)^D\) (use a pivot submatrix and Hadamard). Thus the least valuation after multiplying by those coefficients is unique, impossible in a zero sum. Greedy selection of disjoint levels proves the window claim. For a fixed m all nonzero m-products of h's and their nonzero pairwise differences are evaluations on the common monomials of degree m in the \(A_i\), with \(D=\binom{r_0+m-1}{m}\) and \(L\le2(r_0T)^m\). Consequently all finite valuations of
\[
 \prod_{i=1}^m h_i/\prod_{i=1}^m h'_i-1
\]
lie in at most \(D^2\) windows of total integer length \(N^{o(1)}\). This only uses a finite coefficient alphabet in fixed length, not bounded coefficients \(A_i\).

Select one actual edge per j. Let \(w=1+\lfloor\log_p m\rfloor\). Discard the \(N^{o(1)}\) levels whose intervals \([j,j+w]\) meet any forbidden window or \(j\le w\); retain one congruence class modulo \(w+1\) for spacing, still \(K\ge N^{2\rho+\epsilon-o(1)}\) real labels. In a non-permutation equality of m-products of v, compare the product of \((1-x/y)\) factors on the two sides. After cancelling identical labels, let j be the least depth with nonzero signed count k; the corresponding unique actual ratio has depth j. Its contribution to the product minus 1 has exact valuation \(j+v_p(k)\). Indeed the linear coefficient is \(-k\) and the higher terms are integral binomial terms, even for negative integer k as a convergent p-adic series. All terms quadratic in depth j have valuation at least \(2j>j+v_p(k)\); everything from larger retained depths likewise has strictly larger valuation. This nonzero quotient-minus-one would equal the corresponding shift-product-ratio-minus-one, contradicting the excluded windows or its exact zero. Uniform law on the actual retained labels gives \(m!K^{-m}\). Thus the result controls true favorable raw depths even when ratios and opposite names vary freely.

## All primitive normals on a nonconstant exponential sheet

Fix one true pair of numerical gauges \(c,d\), and a sector with \(\chi(u,v)=u^a v^b=C e^{\lambda h}\), \(\lambda\ne0\), with the shifts in the preceding low-complexity additive progression. Write the finitely many distinct rational heights as \(h=h_0+\Delta s\) with integers s and with their differences generating \(\Delta\mathbb Z\) (choose their rational gcd). Then \(q=e^{\lambda\Delta}\ne1\) is rational, because a Bezout product of ratios of actual rational \(\chi\) values gives q. Choose any prime p with \(v_p(q)\ne0\). With \(\alpha=v_p(x),\ \beta=v_p(y),\ t=v_p(h)\), the affine relation \(a\alpha+b\beta=\mathrm{constant}+s v_p(q)\) makes \((\alpha,\beta)\) identify at most one original height. From the linear-forms lemma for m=1, t takes \(N^{o(1)}\) different integer values.

If \(\alpha>\beta\), then \(\beta=t\), and each fixed t together with \(\alpha-\beta\) pins the height; use the right-star criterion. If \(\beta>\alpha\), use the left one. If \(\alpha=\beta<t\), use the tested quotient \(v/u=(c/d)(1+h/x)\): distinct positive depths \(t-\alpha\) now give multiplicative multiset uniqueness by the same least-depth argument **without any** numerator correction. If \(\alpha=\beta=t\), the number of heights is only \(N^{o(1)}\). In all nontrivial cases \(N^{2\rho+\epsilon}\) distinct heights on the fixed pair therefore yield \(N^{2\rho+\epsilon-o(1)}\) distinct favorable depths in one regime. This applies to arbitrary integral nonzero \((a,b)\), even with growing exponent size, and to signed h. For each h a fixed numerical gauge pair supports at most two edges of the specified character level (one-turning-point derivative). In particular a common exponential sector of mass \(N^{-\eta}\) or more in the full physical measure suffices when \(b\le N^{3-2\rho-\eta-\epsilon}\), by pigeonhole across at most \(b^2\) true gauge pairs. Beyond that size or without the shift progression, this argument does not force any such pair.




## Compressed gauges remove the common-pair requirement

A stronger direct version controls actual labels with many distinct valuation pairs at one place, without any phase constraint. Suppose among chosen actual IDs the h's, left gauge values c and right gauge values d each belong to additive progressions as above, possibly with different rational generating constants; use the union of \(r_0\) constants and the maximum digit bound T. No height control on those constants is used. If
\[
  \#\{(v_p u,v_p v):\hbox{chosen actual IDs}\}=K\ge N^{2\rho+\epsilon},
\]
then original AC holds for every fixed m. To see it, \(t=v_p h,v_p c,v_p d\) each take \(N^{o(1)}\) integer values by the linear-forms lemma; for each of the three active ultrametric regimes their triple and depth determine \((v_p u,v_p v)\). The all-equal case \(\alpha=\beta=t\) contributes only \(N^{o(1)}\) pairs. In a remaining regime choose \(K/N^{o(1)}\) distinct depths. The observable that was \(v,u\), or \(v/u\) above is now a rational correction G times a depth unit or its reciprocal:
\[
  \alpha>\beta:\ v=(h/d)/(1-x/y);\quad
  \beta>\alpha:\ u=(-h/c)/(1-y/x);\quad
  \alpha=\beta<t:\ v/u=(c/d)(1+h/x).
\]
Products of G (and differences after cross-multiplication) are evaluations of integer polynomials of degree at most \(2m\) in the combined progression generators, with coefficients \(\le 2(r_0T)^{2m}\); pad affine codes by a constant generator if needed. The same coefficient windows for their finite valuations and their differences show that \(\prod G_i/\prod G'_i-1\) excludes only \(N^{o(1)}\) depths. The same least-unequal-depth contradiction gives permutation energy. More quantitatively the individual code valuations have \(O(r_0^2(1+\log(2r_0 T)))\) levels, and the total forbidden integer depths are \(O_m(D^3(1+\log(2r_0T)+\log D))\), \(D=\binom{r_0+2m-1}{2m}\); the loss before deletion is at most the cube of the individual level count, up to constants.

In a common nonconstant exponential sector \(\chi=e^{\lambda h}C\), pick one **actual** ID per occupied height and choose \(p\mid q\) in the sense \(v_p(q)\ne0\) as above. Distinct heights automatically give distinct valuation pairs, regardless of both gauge names, since their \(a v_pu+b v_pv\) differ. Thus the same conclusion applies to arbitrarily many gauge pairs and arbitrarily large polynomial b if these selected raw gauge values and heights admit the additive compression. This is complementary to the matched geometric-ratio test and not implied by the earlier rank/height factorization of \(u,v\) themselves.

No Lean certificate. No counterexample to rational AC and no universal elimination of the moving exponential case is asserted.
