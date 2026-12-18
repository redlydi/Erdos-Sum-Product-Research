# Affine gauge templates and a weighted rational-height transfer

**PROVEN (conditional model, not unrestricted Shifts).** A popular gauge template can move by arbitrary affine maps instead of just homotheties, and the true shift heights can come from distinct rational functions of shared parameters instead of a translated interval. We keep the original physical labels and one law. Below \(m\) and model complexities are fixed before \(N\) grows.

## 1. Weighted cancellation over small-height number-field values

Let \(K\) be any number field of degree at most \(D\) and \(A\subset(K^\times)^q\) finite, with absolute multiplicative height \(H(x_j)\le N^C\) in each of the \(q\) coordinates. For arbitrary nonnegative weights \(w\) on distinct vectors in \(A\),
\[
 \sum_{\prod_{i=1}^{m}x_i=\prod_{i=m+1}^{2m}x_i}\prod_{i=1}^{2m}w(x_i)
 \le \exp\!\left(O_{m,q,D,C}\!\left(\frac{\log(3N)}{\log\log(4N)}\right)\right)
       \left(\sum_{x\in A}w(x)^2\right)^m.                    \tag{1}
\]
The bound does not require bounded product fibres: pairs \((j,1/j)\) already show why a fibre bound is not true for finite sets of rationals of polynomial height.

Write \(\nu(x)\) for all prime-ideal valuations in all \(q\) coordinates and \(W(v)=\sum_{\nu(x)=v}w(x)\). A collision implies \(\sum_i\epsilon_i v_i=0\), where \(\epsilon_i=+1\) or \(-1\) is the slot sign. Fix a coordinate and a prime ideal. Assign the positive units of the signed exponents \(\epsilon_i(v_i)_{\mathfrak p}\) to the negative units by a fixed deterministic ordering. Thus there are directed pair markers: each stores the prime ideals and their nonnegative transported amounts, allowing a different direction at different primes. No circulation is allowed. All markers are determined by the tuple of valuations, and determine it by signed divergence. Each directed pair marker occurs in the local record at both its endpoints.

For fixed \(v_i\), the local record has at most
\(\prod_{j,\mathfrak p}(1+|(v_i)_{j,\mathfrak p}|)^{2m}\) possibilities. In each coordinate the product of the norms of the positive and negative ideal parts is at most \(H(x_j)^{2D}\), from the finite terms of the height formula for \(x_j\) and \(x_j^{-1}\). At most \(D\) prime ideals lie over a fixed rational prime. The divisor bound therefore makes the local-record bound \(Q=\exp(O_{m,q,D,C}(\log(3N)/\log\log(4N)))\), uniformly in the field and the label. For the weighted count of valuation tuples, put mass proportional to \(\prod_i W(v_i)\) on these tuples. If the total count is zero the desired bound is immediate. Otherwise Shearer on the pair markers and the conditional entropy bound on each local record give
\[
 H((v_i)_i)\le \tfrac12\sum_i H(v_i)+m\log Q .
\]
This entropy is Shannon entropy, distinct from multiplicative height. Adding the expected logarithm of the weights and using Gibbs' inequality separately in the \(2m\) slots gives \(Q^m(\sum_v W(v)^2)^m\).

It remains to bound the number of points of a valuation fibre. In each coordinate two such algebraic numbers differ by a unit. The height bound on a number and its inverse puts its vector of archimedean logarithms in a box of side \(O_{C,D}(\log N+1)\). Distinct unit log-vectors in degree \(\le D\) have a fixed uniform positive separation: units with all log absolute values in \([-1,1]\) have monic minimal polynomials in a finite bounded-coefficient list, and a unit with log-vector zero is torsion by Kronecker. The order and total number of roots of unity of bounded degree are bounded. Hence a fibre has \(O_{D,C,q}((1+\log N)^{Dq})\) points. Apply Cauchy–Schwarz in each fibre. This proves (1).

## 2. Simultaneous fixed-complexity rational-function model

Let \(x_i(\theta)\) be finitely many distinct nonzero \(q\)-vectors at their actual common evaluation \(\theta\in\mathbb R^a\). Each coordinate is a ratio of two polynomials of total degree at most \(d\), each coefficient a rational of numerator and denominator at most \(N^C\) in absolute value. No bound on \(\theta\). Then (1) holds for the **actual** \(x_i(\theta)\), with \(D\) replaced in the constant by a dependence on \(a,d\).

For each product equality that truly holds at the actual point, record the cleared polynomial equations for the coordinates. Also record every denominator and numerator as nonzero and, for each pair of originally distinct vectors, one nonzero cross-multiplied coordinate difference. Keep the signs at \(\theta\). At fixed \(a,d,m\) all these polynomials have bounded degree and integer coefficient bits \(O(\log N)\) after clearing denominators. They need not be a fixed-length list. Quantitative sampling of realizable sign conditions by Basu–Pollack–Roy (*Algorithms in Real Algebraic Geometry*, 2nd ed., Algorithm 13.2 and Theorem 13.11) gives one real univariate-representation point with degree \(O_{a,d,m}(1)\) and coefficients of bits \(O_{a,d,m,C}(\log N)\); these bounds do not depend on the number of polynomials. The common field has bounded degree. The coordinates and their rational functions evaluated at that point have height \(N^{O_{a,d,m,C}(1)}\): use the standard height bounds for a bounded-degree root of a polynomial of polynomial height, and for fixed sums, products and quotients. The specialization stays injective on the original list and preserves every actual equality at moment \(m\). It may add equalities, which only enlarge the positive count. Apply (1). See [Basu's survey](https://arxiv.org/abs/1409.1534) for the sampling framework. The same proof allows negative nonzero coordinates. It does not allow an absorbing zero coordinate; discard it or handle its stratum separately.

In particular, for either coordinate or the pair of physical normalized Shifts values, or for the true multiplicative slope values, \(K_0\) distinct records in such a model support one uniform law with original joint energy at most \(K_0^{-m}N^{o(1)}\). Multiplicities can instead be pushed forward into the squared masses in (1). This gives an elementary route for joint values already in one sampled field, complementary to the earlier Galois-cell treatment of higher-degree moving-curve roots. If the true product equations are formal identities (for example the original parameters are algebraically independent), the parameter count can instead be arbitrarily large: include the finitely many nonzero numerators, denominators, and pairwise separating polynomials, and avoid their zeros on an integer grid of size larger than their total degrees by Schwartz–Zippel. For a polynomial-size catalogue of bounded-degree rational functions with polynomially many integer-coefficient monomials of polynomial height, or with a polynomially bounded common denominator per coordinate polynomial, both the grid size and the resulting output heights are polynomial. No assertion about real branch selection is needed in this formal variant; signs of represented nonzero coordinates need not be preserved.

## 3. Affine overlap transfer for arbitrary actual shift heights

Take a set of \(K_0\) distinct positive true heights \(h_i\), a genuine Shifts label \(T_i=(h_i,u_i,v_i)\) at each height, and one fixed \(v_0>0\). Put \(t_i=v_i/v_0\). Suppose
\[
 Z_i=h_i/(t_iQ_i), \qquad
 \prod_{j=1}^{m}Q_{i_j}=\prod_{j=1}^{m}Q_{i'_j}
 \quad\text{whenever}\quad \sum_jh_{i_j}=\sum_jh_{i'_j},              \tag{2}
\]
where \(Q_i>0\); taking \(Q_i=1\) always meets the latter test. The usual twist \(Q_i=q^{L_i}\) is valid if the sums of \(L_i\) are determined by the actual height sum, not just by an arbitrary choice of indices. A negative common sign of all heights is also allowed by using \(|h_i|\) in \(Z_i\).

Let \(S,Y\subset\mathbb Q_{>0}\), with \(|S|=s\), \(|Y|\le b\). For each \(i\) suppose at least \(\alpha s\) elements \(x\in S\) have
\[
 Z_i x+A_i\in Y,
\]
with \(A_i\in\mathbb Q\) completely arbitrary, possibly different for each row. Assume \(\alpha s\ge2\). The overlap need not be exact on all of \(S\), and its matching subsets may depend on \(i\).

For \(d>0\) rational put \(F(d)=\sqrt{\#\{x<x'\in S:x'-x=d\}}\) and analogously \(G(d)\) for \(Y\). Each good ordered increasing pair in \(S\) maps injectively to a pair of distance \(Z_i d\) in \(Y\). Its count at \(d\) is bounded by the minimum of the two gap multiplicities, thus by their geometric mean. Consequently \(\langle Z_i\star F,G\rangle\ge c\alpha^2s^2\) for an absolute \(c>0\); the translations have canceled. \(F,G\) have \(\ell^2\) norms at most \(s,b\), and \(\ell^1\) norms at most \(s^2,b^2\), respectively. On the compact dual of the finitely generated positive rational group used, Hölder and interpolation of \(\widehat F\overline{\widehat G}\) between norm \(1\) (at most \(sb\)) and norm \(\infty\) (at most \(s^2b^2\)) give, for every law \(\nu\) on the multipliers \(Z=\{Z_i\}\),
\[
 \left(\int|\widehat\nu|^{2m}\right)^{1/(2m)}
 \ge c\,\frac{\alpha^2s^2}{(sb)^{1+1/(2m)}}.
\]
Thus \(e_m^*(Z)\ge (sb)^{-1}(c\alpha^2s/b)^{2m}\), where \(e_m^*\) denotes minimum collision energy over laws.

Use the actual diagonal law uniform on pairs \((T_i,Z_i)\). By (2), a joint collision gives a collision of the products of the true heights. Suppose those heights lie in the model of §2 (or simply that their uniform product energy is at most \(K_0^{-m}N^{o(1)}\)). Tensor-minimality yields
\[
 e_m^*(T)\le K_0^{-m}N^{o(1)}\,sb
                  \left(\frac{C b}{\alpha^2s}\right)^{2m}.        \tag{3}
\]
For tensor-minimality, on either factor a minimizing law has signed \((2m-1)\)-fold repair potential at least its own energy everywhere on the allowed set, by taking a variation toward a point mass. The product law has product potential and hence the same first-variation optimality on the full Cartesian product; convexity proves minimality. The diagonal is a legitimate competitor on that product; the law optimizing \(e_m^*(T)\) is a single law on true labels, not conditioned on the closing draw.

For example, if \(K_0\gg N\), \(s\gg N\sqrt b\), \(\alpha s\ge2\), and \(b\le \alpha^4 N^{3-2\rho-\delta}\) for fixed \(\delta>0\), take a fixed moment \(M\ge m\) with \(M\delta>2B+2\). Here \(\alpha s\le b\) and the displayed cutoff with \(b\ge1\) implies \(\alpha\ge N^{-3/4}\), so \(sb\le N^{2B+3/4}\). For sufficiently large \(N\) the resulting optimizing law has \(E_M<N^{-2\rho M}\); monotonicity of the Fourier \(L^p\) norms on Haar probability gives \(E_m\le E_M^{m/M}\). Require the coupling in (2) at that chosen \(M\). Untwisted \(Q_i=1\) meets it at all moments. This proves the claimed all-fixed-moment result for the template. The same logic with no translations can instead test individual template points, with the older threshold near exponent four. No such affine template is shown to follow from arbitrary failure.


## 4. AP-height strengthening using independent affine multipliers

For true heights \(h_i=H_0+i>0\), \(1\le i\le N\), one has \(\operatorname{rank}\{h_i\}\gg N/\log N\) in positive rational valuation space by the [uniform AP-rank argument](dot2-night-physical-gauge-bicycles.md). With \(Z_i=h_i/t_i\) or \(q^{-i}h_i/t_i\), the rank of the heights is at most the ranks of the \(Z_i,t_i\) plus one. We can bound the rank of the \(Z_i\) in the affine template without the moment loss of (3).

For \(r\) independent \(Z_i\), make a bipartite graph on increasing pairs drawn from \(S\) and \(Y\) separately, with the color-\(i\) map \((x,x')\mapsto (Z_i x+A_i,Z_i x'+A_i)\) on good pairs. Each color is a matching, and there are \(\gg r\alpha^2s^2\) edges. Peel left vertices below \(E/(4s^2)\) and right below \(E/(4b^2)\), losing at most half the \(E\) edges. Suppose \(r\alpha^2\ge N^\eta\) and \(s\le N^C\) for fixed \(\eta,C>0\). If the right minimum-degree threshold exceeds \(2k+1\), count \(2k\)-step walks from one left pair with all colors distinct. At least \((E/(4s^2)-2k)^k\) choices are available on the left steps, and at least one on each right step. For each terminal pair, the ratio of terminal/start separations fixes \(\prod_{\mathrm{odd}} Z_i/\prod_{\mathrm{even}}Z_i\). Independence and distinctness recover both color sets; at most \((k!)^2\) orders are possible, and a starting vertex plus order determines the walk. There are at most \(s^2\) terminals. Choose fixed \(k>2C/\eta\) to reach a contradiction. Hence \(r\alpha^2s^2\ll_{\eta,C}b^2\). For \(\alpha=N^{-o(1)}\), \(s\gg N\sqrt b\), and \(b\le c\alpha^2N^3/\log N\) with sufficiently small constant \(c\), the AP-rank lower bound forces \(\gg N/\log N\) independent \(t_i\). Their uniform law on actual edges has energy \(\ll_m(\log N/N)^m\). Arbitrary affine offsets really cancel in pair differences. Neither argument extracts a common template from unrestricted Shifts.


## 5. Polynomial heights have nearly linear multiplicative rank, with unrestricted coefficients

The preceding affine-overlap rank improvement is not restricted to arithmetic progressions. For any nonconstant \(P\in\mathbb Q[X]\) of fixed degree \(d\), the rank of the nonzero values \(|P(i)|\), \(1\le i\le N\), is \(\gg_d N/\log N\), **uniformly** in its rational coefficients. To prove this, scale to a primitive integral polynomial \(F\), which costs at most one dimension. There is a consecutive interval of \(n\gg_d N\) integer inputs whose distance from every real part of a complex root of \(F\) is at least \(n\): take a suitably small middle part of the largest gap between these at most \(d\) clipped real parts and the endpoints. Hence \(|F(i)|\ge n^d\) there.

For each prime \(p\le y=cn\), factor \(F=a\prod_j(X-\alpha_j)\) over the \(p\)-adic algebraic closure, counting multiplicity. The primitive Gauss norm is one. Multiplicativity of the Gauss norm says \(v_p(a)+\sum_j \min(0,v_p(\alpha_j))=0\). For any integer input, roots of negative valuation contribute precisely that constant part; consequently
\[
 v_p(F(i))=\sum_{v_p(\alpha_j)\ge0} v_p(i-\alpha_j).
\]
For each integral \(p\)-adic root delete an index \(i_j\) maximizing this contribution on the consecutive block. Ultrametricity gives \(v_p(i-\alpha_j)\le v_p(i-i_j)\) for every other index. The sum of the latter valuations over the block other than \(i_j\) is at most \((n-1)/(p-1)\) by counting the two sides at every prime-power distance. At most \(d\pi(y)\) indices are deleted in total for all small primes, and on the rest the total small-prime log contribution is bounded by
\[
 dn\sum_{p\le y}\frac{\log p}{p-1}\le dn(\log y+C).
\]
Use the elementary Mertens upper bound and \(\pi(y)\ll y/\log y\) as in the AP proof of §4. Since every absolute value is at least \(n^d\), choosing \(c>0\) small in terms of \(d\) leaves \(\gg_d n/\log n\) surviving indices with an available prime \(p>cn\). For any such prime, primitivity makes \(F\bmod p\) a nonzero polynomial, with at most \(d\) root residue classes. Within the block it divides at most \(d(1+1/c)\) values. Greedily choose a row and one pivot prime, deleting the other rows divisible by it; the selected prime-valuation matrix is triangular with nonzero diagonal. This proves the claimed rank. For the affine overlap specialization of §4 this replaces AP heights by arbitrary nonconstant fixed-degree polynomial heights \(P(i)>0\); an optional \(q^{-i}\) twist costs only one rank in this argument and requires no recovery of \(\sum i\) from a height sum. A polynomial of degree \(d\) has at most \(d\) preimages per height; choose representatives if needed. No alternative arithmetic bound is assumed for an arbitrary rational function with arbitrarily huge numerator-denominator resultant.
