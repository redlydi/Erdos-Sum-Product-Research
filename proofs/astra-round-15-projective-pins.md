# Round XV: a projective Bessel bound for actual Slopes energies

**PROVEN (B2).** Work with any one true iid law \(\mu\) on original physical labels, with slope masses \(\pi_r\). There is no transversal, height or rank assumption. Put \(D=(\sum_r\pi_r^2)^m\). On two independently sampled length-\(m\) lists let \(E_+\) be exact equality of both additive coordinates, put \(I_+=\Pr(E_+)\), and attach to the ordered lists the rational function
\[
  F(T)=\prod_r(T-r)^{w_r},
\]
where \(w_r\) is the signed count of that slope, with total 0. For a pin \((a,b)\), \(a\ne b\), off the slope support (and possibly with one point at infinity), put \(I_{ab}=\Pr(E_+,\ F(a)=F(b))\). Evaluation at infinity is 1. This is the mixed energy with the ratio of projective slope evaluations replacing the third coordinate (when a signed projective slope chart is chosen to keep the target slope labels legal). The pin \((0,\infty)\) gives the original mixed energy. For some \(C_m\) depending only on the fixed moment, for every finite pin family,
\[
 \sum_{(a,b)} I_{ab}\,(I_{ab}-C_m D)_+
 \ \le\ 2(m-1)^2 I_+^2 .
\]
In particular only a bounded number of pins can retain a given fixed fraction of planar collisions above the diagonal scale. This does not exclude one exceptional pin being the original identity.

**Subfield bound.** For a proper intermediate field \(K=\mathbb C(\phi)\subset\mathbb C(T)\), \(2\le\deg\phi\le2m\), consider the quotient of the divisor group on \(\mathbb P^1_{\mathbb C}\) by full pullbacks of point divisors under \(\phi\). A signed slope word is the class of the sum of its signed point divisors. A membership \(F\in f K^\times\) for any rational function \(f\) therefore implies a specified class. Partition supported directions into at most \(2m\) colors with at most one noncritical point per geometric fiber of \(\phi\) per color, and assign each of the at most \(4m-2\) critical points its own color. For a noncritical color the included points are independent in the quotient, since each has at least one other geometric point in its full fiber, and fibers are disjoint. The \(L^{2m}\) norm of the partial Fourier sum is therefore at most \(m!^{1/(2m)}(\sum_{\rm color}\pi_r^2)^{1/2}\) (balanced multisets must coincide). A singleton color at worst has norm \(\pi_r\). By triangle and Cauchy–Schwarz the full Fourier sum has \(2m\)-energy at most \(C_m D\). Any target signed-sum probability is bounded by the zero target by autocorrelation Cauchy–Schwarz. This proves \(\Pr(F\in fK^\times)\le C_m D\) before conditioning, even for complex \(\phi\). It also bounds the constant-word event by imposing exact equality of the original slope multisets.

**Two words.** Draw independent \(F,G\) under \(E_+\). For a pin let \(\theta_{ab}=I_{ab}/I_+\). The chance that both functions are pinned is \(\theta_{ab}^2\). The chance that both are pinned but \(\mathbb C(F,G)\ne\mathbb C(T)\) is at most \(C_m D\,\theta_{ab}/I_+\): if \(F\) is constant use the constant-word bound and independence of the second pin event. Otherwise condition on the first pinned \(F\). By Lüroth, all proper intermediate fields over \(\mathbb C(F)\) have the indicated form, degree at most \(m\). There are at most \(2^{m!}\) of them, by the separable normal closure subgroup bound. Use the subfield estimate for \(G\) divided by \(I_+\); the other pin condition need not be imposed for this upper bound. This accounts only the bad mass at that pin, not a constant deduction at every pin.

For a birational pair \(F,G\) of nonconstant functions of degrees \(\le m\), the equations \(F(a)=F(b)\), \(G(a)=G(b)\), formed with base-point-free homogeneous representatives, after diagonal division have bidegrees at most \((m-1,m-1)\) each. They share no off-diagonal component by birationality, nor a residual diagonal component in characteristic zero (nonzero derivative). Their off-diagonal intersection has at most \(2(m-1)^2\) points by intersection on \(\mathbb P^1\times\mathbb P^1\). Sum the good mass over pins and multiply by \(I_+^2\).

**Four word form for actual mixed collisions.** Instead condition on any fixed genuine event of full mixed collision of positive probability \(I\) and draw four independent words, using \(G=F_1/F_2,\ H=F_3/F_4\). For any pin \(\kappa_{ab}=\Pr(G(a)=G(b))\) is the collision probability of the two independent conditional defect values \(F_i(a)/F_i(b)\). The same proof gives
\[
 \sum_{(a,b)}\kappa_{ab}(\kappa_{ab}-C_mD/I)_+
 \ \le\ 2(2m-1)^2 .
\]
For the subfield test fix \(F_2\) or \(F_4\) and use the coset bound and then average. If more than \(4(2m-1)^2 K^2\) off-diagonal pins have \(\kappa_{ab}\ge1/K\), then \(I\le 2C_m K D\). Thus a genuinely abundant family of small effective defect supports would give a low original energy; no such family is yet forced from arbitrary physical Slopes.
