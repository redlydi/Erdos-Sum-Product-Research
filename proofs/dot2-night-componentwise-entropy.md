# Componentwise short matching with unrelated partners and low-rank drift

Notation \(F_T\) means positive rationals whose reduced numerator and denominator are at most \(T\). Let \(S\) be \(n\) **distinct** \(D\)-vectors of positive rational numbers, or of classes in \(\prod_j(\mathbb Q_{>0}/\Gamma_j)\). The true tested collision may include other information, but it must imply equal products in every displayed coordinate. Fix \(m\). A pair of left/right slots is short in coordinate \(j\) if their ratio there has a lift in \(F_Q\); choose one partial matching separately in each coordinate, with completely different partners allowed. For slot \(i\), let \(J_i\) be its set of matched coordinates and \(f_i\) the largest fibre of the projection of \(S\) onto \(J_i\) (use \(n\) when empty). Sort these numbers decreasingly as \(f_{(1)},\ldots,f_{(2m)}\). Then the count of true ordered collisions satisfying those particular matchings is at most
\[
 n^{m+o(1)}\left(\prod_{i=3}^{2m} f_{(i)}\right)^{1/2}.       \tag{1}
\]
For fixed \(D,m\), it suffices that each nuisance-group rank is \(O(\log n)\) and \(\log(2Q)=o(\log n\log\log n)\). At \(Q=n^C\) this also holds for \(D=o(\log\log n)\) without nuisances, and \(D=o(\log\log n/\log\log\log n)\) with separate nuisances of those ranks. Enumeration over all \(\exp(O_m(D))\) coordinate matching patterns still costs \(n^{o(1)}\). Fibre size rather than a count of matched coordinates is what matters.

## 1. Compact quotients

For one scalar group \(\Gamma\) of rank \(O(\log n)\), choose pivot primes whose valuations inject its rational span. For \(\gamma\in\Gamma\cap F_T\), the absolute valuations have total logarithmic weight at most \(2\log T\). Write \(H=\log n\). Pivots \(p\le \sqrt H\) contribute at most \(\exp(O(\sqrt H\log(2+\log T)))\) possible vectors. On the others the \(\ell^1\) budget is \(O(\log T/\log H)\) on \(O(H)\) integer coordinates; by stars-and-bars this gives \(\exp(o(H))\) possibilities when \(\log T=o(H\log H)\), and a log-count \(O(H\log\log H/\log H+\sqrt H\log H)\) when \(\log T=O(H)\). Thus \(|\Gamma\cap F_T|=n^{o(1)}\) in the first regime, independently of generator heights.

Choose one bounded-height lift for each distinct coset meeting \(F_T\). In a \(2r\)-moment, a quotient collision forces the ratio of the two ordinary products into \(\Gamma\cap F_{T^{2r}}\). For every fixed ratio, the contribution is bounded by the ordinary \(2r\)-moment by Cauchy–Schwarz on the product distribution and its translate. Apply the [weighted rational compact-box bound](dot2-night-clipped-high-moments.md). For complex weights first use the absolute coefficient bound at even norm. Tensor the scalar \(\Lambda_q\) bounds by iteration and Minkowski, and interpolate for other fixed \(q\ge2\). This yields a norm loss \(n^{o(1)}\) on any translated product of the quotient images of \(F_{Q^{R_0}}\), for fixed \(R_0,q\) in the displayed regimes. Tensoring uses a product space for the characters; **the records need not be independent across coordinates**.

## 2. Grouped-pair padding and fibre-sensitive counting

For each of the at most \(m^2\) slot pairs \((i,j)\), group the dimensions matched by that pair and project the alphabet \(S\) to their vector of coordinates. There are at most \(n\) distinct projected vectors. Make a graph on them joining pairs short in **all** coordinates of the block. The independent random common-center partition from the previous clipped proof at radius bound \(R_0\) retains each eligible paired move with probability \(\ge n^{-2/R_0}\). This also holds for coincident projected vectors. A cell divided coordinatewise by its vector center lies in the product of the quotient images of \(F_{Q^{R_0}}\). Use one partition per slot pair, not per coordinate, so survival probability is \(\ge n^{-2m^2/R_0}\).

For fixed partitions sum over a chosen cell per nonempty slot-pair block. At slot \(i\) let \(U_i\subseteq S\) be the actual records meeting its incident restrictions. For a fixed \(q\ge2\) its full joint character sum satisfies
\[
 \|F_{U_i}\|_q\le n^{o(1)} f_i^{\,1/2-1/q}\sqrt{|U_i|}.       \tag{2}
\]
Indeed condition on complementary-coordinate phases and apply the compact-box bound to the projected coordinates in \(J_i\); take the \(L^q\)-norm of the resulting \(\ell^2\) expression by Minkowski. For one \(J_i\)-value the complementary tuples are distinct and at most \(f_i\), and their \(q\)-norm is bounded by Parseval/sup interpolation as \(f_i^{1/2-1/q}\) times the square root of the local fibre size. This proves (2), including \(J_i=\varnothing\). Use ordinary joint characters in the synthetic product of quotient groups: every tested true collision is included in this integral, not necessarily every synthetic collision is true. Give the two factors for the largest \(f_i\)'s exponent \(2/(1-(2m-2)/q)\) and all others a large fixed exponent \(q>2m\). The fibre loss is at most the right hand fibre factor in (1) times \(n^{(2m-2)/q}\).

Each cell index appears in the two functions at its ends, so repeated Cauchy–Schwarz gives
\[
 \sum_{\text{cell indices}}\prod_i\sqrt{|U_i|}
 \ \le\ \prod_i\left(\sum_{\text{incident cells at }i}|U_i|\right)^{1/2}
 \ =n^m .
\]
Equivalently this is graph Hölder on the independent cell variables; summing any cell variable uses Cauchy between its two surviving functions. For one slot the incident cells partition its records, giving the last equality. Pay the padding loss and take fixed \(q,R_0\) arbitrarily large, then \(N\) large. This proves (1).

## 3. Simultaneous entropy weights across actual palettes

Suppose \(S\) has \(p\) distinct **injective descriptions** (each a vector; e.g. one per palette) of at most \(2L\) coordinates each, and concatenate their vectors. Independently for each description form the prefix trie of the original set. For each leaf record
\[
 b_j=\left\lceil\log_2\bigl(\#\text{leaves at parent}/
                               \#\text{leaves at child}\bigr)\right\rceil
\]
along its path. The sum is between \(\log_2n\) and \(\log_2n+2L\). Keep the largest joint vector class across all \(p\) descriptions; with \(pL\log\log n=o(\log n)\) it has \(n'=n^{1-o(1)}\) records. For one description of growing dimension \(D=o(\log n)\) one can instead count possible vectors by the stars-and-bars bound \(\binom{\lceil\log_2 n\rceil+2D}{D}=\exp(o(\log n))\). Each retained prefix has at most \(2^{b_j}\) retained children, since all retained children at that node had at least that fraction \(2^{-b_j}\) of its original leaf mass. Thus, writing \(w_{a,j}=b_j/\sum b\) within each description \(a\), the weights sum to one **separately in every description**. For fixed coordinates \(J_i\) the largest possible fibre in the common subset is at most
\[
 (n')^{1-\max_a\sum_{j\in J_i\cap a}w_{a,j}+o(1)} .
\]
Indeed fixing coordinates in any one description leaves at most the product of branch bounds on its other levels. No joint factorization assumption on the actual records is involved.

In a true collision choose maximum short matchings in every coordinate independently. Write \(k_{a,j}\) for their sizes and \(t_i=\max_a\sum_{j\in J_i\cap a} w_{a,j}\). If the one genuine uniform law on \(S'\) has at least \((n')^{2m-d}\) ordered true collisions, then conditionally on such a collision, with probability \(1-o(1)\), the sum of the \(2m-2\) largest \(t_i\)'s is at most \(2d-2+\epsilon\), for each fixed \(\epsilon>0\). This follows from (1), whose exponent is at most \(2m-1\) minus half that sum, and a union bound over the allowed patterns. The discarded two slots are the **smallest controls**. In each description separately this gives
\[
 \sum_j w_{a,j} k_{a,j}\le m(d-1)/(m-1)+O_m(\epsilon).
\]
Thus some one actual coordinate in **each** description already has matching size no larger than this bound, with no division by the number of coordinates. Its identity may depend on the collision; some fixed coordinate also has conditional mean no larger than this bound up to the vanishing tail. The statement concerns genuine collisions of the same law, not energies of independently chosen marginals.

**True Shifts application.** Use \(p\) palettes in the [same thick canonical signature](dot2-night-rank-quotient-wedges.md), with \(p=o(\log\log N)\) without nuisances and \(p=o(\log\log N/\log\log\log N)\) with nuisances at polynomial cutoff. Preassign an arbitrary nuisance group separately to each \(U,V\) coordinate of every palette component, each of rank \(o(\log N)\) uniformly; the choice is fixed before sampling. The finitely many groups per palette generate a group of rank \(o(\log N)\). In a true row with \(e\ge bN^{2-2\rho-o(1)}\), a fixed joint pair class modulo that palette's group has \(\le bN^{o(1)}\) actual copies by the physical gauge-walk cap. Greedily choose \(n=N^{2-2\rho-o(1)}\) physical records injective in joint classes **in every palette**: deleting the conflicts of one selection costs at most \(p bN^{o(1)}\). A complete palette's coordinate record determines the label in this population, since multiplying contributions yields its normalized pair coset. True order-\(m\) collisions split by canonical components, also in the quotients. The common trie selection and uniform law are therefore physical. Under all-law failure \(d=2\rho m\log N/\log n'\). The displayed deficiency holds in each palette even if the matching partners differ by component and height-unbounded low-rank gauge drift is removed. None of these true necessary conditions by itself yields a contradiction.

**Dimension limit.** For \(n=2^K\) take the full Boolean cube of \(K\) independent prime bits with primes \(\ll K\log K\) and split the bits into \(D\asymp\log K\) coordinate blocks. Each coordinate value is the product of the selected primes in its block. Every pair of lists admits perfect short matchings in every coordinate at \(Q=n^C\) for a fixed sufficiently large \(C\), yet uniform joint collision is \([\binom{2m}{m}/4^m]^K=n^{-\gamma_m}\) with \(\gamma_m<m\) for \(m\ge2\). Hence the fully matched \(n^{m+o(1)}\) count cannot simply extend to dimension \(\Theta(\log\log n)\). This is an abstract rational-label cube, not a physical Shifts counterexample.
