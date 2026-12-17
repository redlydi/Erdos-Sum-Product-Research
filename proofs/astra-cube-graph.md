# A graph reduction for the integer sum–product problem

**Status.** The combinatorial implication below is proved here. Its two arithmetic inputs are Estimates I and II of [Xihe Qiu, 15 December 2026, §§2, 5–14](https://doi.org/10.5281/zenodo.25202122), which that preprint deduces from a truncated height inequality. See [the precise dependency and checks](vojta-input.md). The proof depends on these cited inputs. Neither those inputs nor the graph argument have been formalized in this branch.

The distinction from the complete-pair argument in Qiu §§2–4 is that the two operands can be correlated. We use a random homomorphism of a Boolean cube, two simultaneous information estimates and a covering on the partner side. The same edge set must support both operations. The underlying idea of comparing weighted alternating paths, including the exclusion of dilations that obstruct decoding, comes from Qiu.

## Statement

Let $A\subset\mathbb Q_{>0}$ have $n$ elements. For a directed graph $G\subseteq A^2$ (loops allowed) write $S_G,P_G$ for the sets of sums and products on its edges. For any fixed $0<\delta<1$ put

$$
 \lambda=\delta/16,\quad \gamma=\delta^2/10^8,\quad
 \sigma=\gamma^2/10^9=\delta^4/10^{25}.
$$

**Claim under I and II.** For all sufficiently large $n$,

$$
 |G|\ge n^{2-\sigma}\quad\Longrightarrow\quad
 \max(|S_G|,|P_G|)>n^{2-\delta}.
 \tag{1}
$$

There is no bound on the height, prime support, rank or geometry of $A$. For $G=A^2$ this gives the requested integer conclusion. For $0<\varepsilon<1$ take $\delta=\varepsilon$ and decrease the constant for finitely many smaller cardinalities. For $\varepsilon\ge1$ a fixed translate already has size $n$. We use nonempty sets throughout.

A further consequence concerns the **full** ordered multiplicities $r_+,r_\times$ on $A^2$. The set of pairs with both $r_+(x+y),r_\times(xy)\ge n^\delta$ has size below $n^{2-\sigma}$. Indeed the number of such popular output values for either operation is at most $n^{2-\delta}$ by summing multiplicities. Apply (1) to precisely these pairs. This is a power saving for every fixed threshold exponent. It does not give a first-moment bound of $n^{2+o(1)}$.

## 1. Arithmetic inputs and an exact finite lift

All logarithms are binary, $L=\log n$. Define

$$
 H_u(T)=\{h:|T\cap(T+h)|\ge n^{-u}|T|\},\qquad
 R_v(Z)=\{r>0:|Z\cap rZ|\ge n^{-v}|Z|\}.
$$

The sets $T,U$ are finite nonempty rational sets and $Z$ is a finite nonempty positive rational set. The size of each is at most a fixed power of $n$. These powers may be chosen **after** the exponents below. Fix $0<a\le1$ and the exponents $u,v$ in the indicated ranges. We use the following statements uniformly over sets for sufficiently large $n$, with threshold allowed to depend on these parameters and the fixed size exponents.

* **I.** If $u\le a/10^4$ and $v\le a/10^5$ are nonnegative then
  $|R_v(Z)\cap(H_u(T)/H_u(U))|<n^a$. Omit zero denominators.
* **II.** Suppose $D\subset\mathbb Q_{>0}$ has size at most $n$ and is partitioned into $b$ classes, within each of which all quotients belong to the same $R_v(Z)$, $0\le v<a/16$. For every nonzero $h$, $|D\cap(D+h)|\le b n^a$.

Here is a lossless device for using these inputs. Represent any probability law on rationals with integer multiplicities $m_x$ and total multiplicity $M$ by the **set** of $x+jB$ for $1\le j\le m_x$, taking an integer $B$ larger than the support diameter. For every $h$, its fractional overlap with its translate is at least $\sum_x\min(m_x,m_{x+h})/M$ by matching equal indices. On positive rationals use $xB^j$ with $B$ larger than the ratio of extreme support values. This works simultaneously for every shift or dilation.

In particular for arbitrary fixed rational coefficients $c_i$,

$$
 \sum_{i=1}^\ell c_i H_u(T)\subset H_{\ell u}(T'),\qquad
 R_v(Z)^{(\ell)}\subset R_{\ell v}(Z'),
 \tag{2}
$$

where the second left side denotes products of $\ell$ elements, $|T'|=|T|^\ell$ and $|Z'|=|Z|^\ell$. Take the image multiset of all tuples under the indicated linear form or product. Coordinatewise moves give an injection on at least the claimed fraction of tuples. Above each image value at most the smaller of the two multiplicities moves, so the set construction applies. It allows arbitrary coefficients, including zeros.

## 2. Simultaneous smoothing on a graph

Assume the edge lower bound of (1). Replace $G$ by $G\cup G^\top$, which preserves both images. We will find $E\subset G$ of size at least $n^{2-\gamma}/2$ (here and below $G$ denotes the symmetrized graph), and sets $T,Z$ of polynomial size, such that

* for each sum, its edges in $E$ split into at most $n^\lambda$ groups with first-coordinate differences in $H_{6\gamma}(T)$ within each group,
* for each product there is a separate splitting into at most $n^\lambda$ groups with first-coordinate quotients in $R_{6\gamma}(Z)$ within each group.

The two splittings need not agree. For equal products the second-coordinate quotients automatically lie in the same inverse-closed set.

### Why independent sampling cannot just be reused

For $n=2m$ take the disjoint union of an interval $[m]$ and the powers $B^1,\ldots,B^m$ of an integer $B>2m$, and put all edges inside each half only. For a uniform edge $(X,Y)$ the mutual information is one bit. Yet $H(X\mid X+Y)\ge(\log m-O(1))/2$, while for an independent copy $X'$ one has $2H(X)-H(X+X')=(\log m)/4+O(1)$. To see this condition on the two branch bits. Interval sums have entropy $\log m+O(1)$, cross sums are injective in each orientation, and power sums determine the unordered pair. Thus adding the mutual information as an error to the independent sum deficit need not suffice.

### Sampling a cube

Set $s=\lceil1024/\gamma\rceil$. Use a uniform random assignment of elements of $A$ to vertices of the $s$-cube such that every adjacent pair maps to an edge. Repeated values are permitted. With $p=|G|/n^2$, the number of assignments is at least

$$
 n^{2^s}p^{s2^{s-1}}.
 \tag{3}
$$

This is the hypercube case of Sidorenko's inequality (see [Hatami](https://arxiv.org/abs/0806.0047)). For completeness form the graph on the ordered edges of $G$ whose adjacency requires adjacency in both coordinates. Its directed edge count is the number of labelled 4-cycle homomorphisms into $G$, at least $n^4p^4$ by twice applying Cauchy–Schwarz to common-neighbor counts and degrees. Its density is thus at least $p^2$. An $s$-cube assignment to $G$ is exactly an $(s-1)$-cube assignment to this new graph. Induction from dimension one proves (3), also with loops.

Write $D_t$ for the entropy of the full array on a fixed $t$-face. Cube symmetries make this independent of the face. Then $D_s/2^s\ge (1-s\sigma/2)L$ and $D_t/2^t$ is nonincreasing by subadditivity. For each of the two operations $\circ$ write $h_t^\circ$ for the entropy of the aggregate of the face (sum or product).

Split a $(t+1)$-face into two $t$-faces of size $m=2^t$, matching their vertices across the split in a fixed order. Write $e_i=(U_i,V_i)$ for the matched edges. For one operation put $S_i=U_i\circ V_i$ and

$$
 b_j^\circ=H(U_1\circ\cdots\circ U_j\mid S_1,\ldots,S_j),\qquad b_0^\circ=0.
$$

These $b_j$ refer to the current split. The aggregate of the $S_i$ is the operation applied to the two half aggregates. Given it, either half aggregate determines the other. Write $U_*,V_*$ for those two aggregates. Conditioning on the full output list is at least as informative as conditioning on its aggregate. The chain rule and subadditivity give

$$
 b_m^\circ\le H(U_*,V_*)-H(U_*\circ V_*)\le 2h_t^\circ-h_{t+1}^\circ.
$$

Divide by $2^t$ and sum over $0\le t<s$. The difference telescopes, giving at most $2L$ for each operation. Choose one split for which

$$
 (b_m^++b_m^\times)/m\le(4/s)L.
 \tag{4}
$$

### Selecting one edge and two reference laws

At index $i$ let $F=(e_1,\ldots,e_{i-1})$, $e=(U,V)=e_i$ and $d_i=2L-H(e\mid F)$. The average of $d_i$ is $2L-D_{t+1}/m\le s\sigma L$. For each operation separately let $R$ be its previous list of outputs, $W$ the aggregate of previous first coordinates (identity for the empty list), $S=U\circ V$ and $Y=U\circ W$. The exact identity

$$
 I(e;Y\mid S,R)=b_i^\circ-b_{i-1}^\circ+I(e;W\mid R)
 \tag{5}
$$

follows because $S$ is a function of $e$ and applying $U$ is invertible. Also $I(e;W\mid R)\le I(e;F)\le d_i$. Consequently some index has

$$
 d_i+\sum_{\circ}\big[I(e;W\mid R)+I(e;Y\mid S,R)\big]
 \le (4/s+5s\sigma)L<\gamma L/100.
 \tag{6}
$$

Use relative entropy in bits. The left side is an expectation over $(F,e)$ of five nonnegative costs. The first is the divergence of the edge law given $F$ from uniform on $A^2$. The other four, two per operation, are

$$
 D_{\rm KL}(\mathcal L(W\mid R,e)\Vert\mathcal L(W\mid R)),\qquad
 D_{\rm KL}(\mathcal L(Y\mid R,e)\Vert\mathcal L(Y\mid R,S)).
$$

Fix $F=f$ with the conditional average below $\gamma L/100$. This fixes the two values of $R$. **Keep the reference laws conditioned only as displayed.** Conditioning the noise itself on the full prefix would make it deterministic.

For any laws $P,Q$ the $P$-expectation of the positive part of $\log(P/Q)$ is at most $D_{\rm KL}(P\Vert Q)+1$ by bounding the negative part using $\log_2 x\le x$ for $x\ge1$. Thus, under the edge law given $f$, the mass of atoms larger than $n^{-2+\gamma}$ is at most $1/100+1/(\gamma L)$. The mass with any of the four other costs above $\gamma L/8$ is at most $8/100$ by Markov. For large $n$ the remaining distinct edges form the required $E$ of size at least $n^{2-\gamma}/2$.

### Covering each output

Fix an operation and output. Let $P_e$ be the law of $U\circ W$ given $R,e$, $P_u$ the translate (or dilation) by $u=U$ of the common law of $W$ given $R$, and $Q$ the law of $Y$ given $R,S$. Both divergences from $P_e$ to $P_u,Q$ are at most $\gamma L/8$ by invertibility and the selection. Remove from $P_e$ atoms where it exceeds $n^\gamma$ times either reference law. By the same positive-part inequality the remaining submeasure $F_e$ has mass at least $1/2$ and is bounded by both $n^\gamma P_u$ and $n^\gamma Q$.

Lift the common noise law to an ordinary set as in §1. The multiplicities count cube assignments with fixed $R$, so the set has size at most $n^{2^s}$. Join edges of this output when the first-coordinate move is popular on that set at exponent $3\gamma$. For nonneighbors $\sum\min(P_u,P_{u'})<n^{-3\gamma}$ by the lift. For $q$ independent vertices, Cauchy–Schwarz gives

$$
 q^2/4\le\sum_{z:Q(z)>0}\frac{(\sum_e F_e(z))^2}{Q(z)}
 \le n^\gamma q+q^2 n^{-\gamma}.
$$

Indeed $F_e^2/Q\le n^\gamma F_e$ and $F_e F_{e'}/Q\le n^{2\gamma}\min(P_u,P_{u'})$. Thus $q\le8n^\gamma\le n^\lambda$ for large $n$. A maximal independent set covers by closed neighborhoods. Assign each edge to one center. Within groups, moves are compositions of two popular moves, so (2) gives exponent $6\gamma$ on a common set. This proves both asserted splittings.

## 3. Cover the second coordinates only

Assume for contradiction that both images are at most $n^{2-\delta}$. Put $H=H_{6\gamma}(T)$, $R=R_{6\gamma}(Z)$. On the whole partner set $A$ put $B(y)=A\cap yR$, including $y$. Bin second coordinates by

$$
 n^\mu\le |B(y)|\le n^{\mu+\lambda},\qquad \mu\in\{0,\lambda,2\lambda,\ldots\},\quad \mu\le1
$$

using a deterministic choice at ties. Retain the bin $D$ incident to the most edges of $E$. There are at most $K=1+\lceil 1/\lambda\rceil$ bins. Delete all first-coordinate rows now having degree below $n^{1-\lambda}$. Call the remaining graph $F$ and write $d(x)$ for its row degrees. We have

$$
 |F|\ge n^{2-\gamma}/(2K)-n^{2-\lambda}\ge n^{2-\gamma}/(4K)
$$

for large $n$. We need two opposite bounds.

1. For $r\in R$ put $d_R(r)=|\{y\in D:y/r\in D\}|$. Then $\sum_{r\in R} d_R(r)\le n^{1+\mu+\lambda}$ by counting within the balls.
2. Select a maximal disjoint family of balls $B(y)$ centered in $D$, using the **full** balls in $A$. There are at most $n^{1-\mu}$ centers. Assign each member of $D$ to a center whose ball meets its own. Within each class any quotient is a product of four elements of $R$ by symmetry. By (2) these lie in $R_{24\gamma}(Z')$ with $|Z'|=|Z|^4$. Input II with $a=\lambda$ gives
   $|D\cap(D+h)|\le n^{1-\mu+\lambda}$ for each $h\ne0$, since $24\gamma<\lambda/16$.

In particular the partition is needed only for the second count. We never require the groups of product representations to preserve these classes.

## 4. A weighted walk and the contradiction

Restrict the groups from §2 to $F$ separately for sums and products. On rows of positive degree, pick a uniform incident edge $(x,y)$, then a uniform edge $(x',y')$ in its group, and move to $x'$. If the restricted group has size below $n^{\delta-2\lambda}$, fail instead. In the additive step also fail if $x'=x$. Denote the two substochastic transition matrices by $P$ (sum) and $M$ (product).

For either matrix $K_0$, the measure $\pi(x)=d(x)/|F|$ satisfies detailed balance. Each allowed pair of edges of a group of size $q$ has flow $1/(|F|q)$ in either direction. Thus $\pi K_0\le\pi$. From $\pi$, failing because of small groups costs at most

$$
 n^{2-\delta} n^\lambda n^{\delta-2\lambda}/|F|=o(1).
$$

Additive self-transitions cost at most $n^{-\delta+2\lambda}$, as an output and first coordinate determine the entire edge.

Every surviving translation $h=x'-x$ is in $H$ and forces $y'=y-h$. Every surviving dilation $r=x'/x$ is in $R$ and forces $y'=y/r$. Given the original edge and the move there is at most one new edge. Hence §3 gives

$$
 P(x,x+h)\le \frac{n^{1-\mu+\lambda}}{n^{1-\lambda}n^{\delta-2\lambda}}
 = n^{-\delta-\mu+4\lambda},\qquad
 M(x,rx)\le w(r):=d_R(r)n^{-1-\delta+3\lambda}.
$$

In particular $\max w\le n^{-\delta+3\lambda}$ and $\sum_R w\le n^{\mu-\delta+4\lambda}$.

Take $k=\lceil 2/\delta\rceil$ rounds, each a dilation followed by a translation. Given previous dilations define $V_0=\{0\}$ and $V_j=r_jV_{j-1}+H$. At round $i$ forbid every $r\in R$ for which

$$
 r(V_{i-1}-V_{i-1})\cap(H-H)
 \quad\text{contains a nonzero element}.
 \tag{7}
$$

There are none initially. Subsequently the two difference sets are linear combinations of at most $2k$ copies of $H$, with coefficients fixed by history. By (2) and I with $a=\lambda$ fewer than $n^\lambda$ dilations are forbidden. Indeed $k\le3/\delta$, $12k\gamma\le\lambda/10^4$ and $6\gamma\le\lambda/10^5$. The auxiliary size bounds are fixed powers, independent of the history, and I is uniform in the sets.

Start with $\pi$. At each time the surviving mass is bounded pointwise by $\pi$ because the unpruned matrices preserve that domination and further deletions decrease mass. The ordinary losses over the fixed number of steps are $o(1)$. The extra cost of (7) at any history is at most $n^{-\delta+4\lambda}$. Therefore survival has probability $1-o(1)$.

For an allowed dilation sequence, the map $(v,h)\mapsto r_i v+h$ is injective on $V_{i-1}\times H$ by (7). Subtracting $(\prod_i r_i)x$ from the endpoint and decoding backwards determines every translation. Thus for each fixed start, endpoint and multiplier sequence there is at most one surviving **vertex path**. The transition weights already sum over partner choices. Summing the upper bounds over the at most $n$ endpoints and then all multiplier sequences gives survival at most

$$
 n\left(n^{-\delta-\mu+4\lambda}\sum_{r\in R} w(r)\right)^k
 \le n^{1-k(2\delta-8\lambda)}
 \le n^{-2}.
 \tag{8}
$$

This contradicts the preceding lower bound. The cancellation of $\mu$ in (8) is why small and large balls require no separate structural hypotheses.

## 5. What follows independently of the external arithmetic

All steps up to the **use** of II in §3 and I in §4 are finite arguments. In particular any unbounded family violating (1) would yield, along a subsequence, at least one of the following witnesses of polynomial size, with a fixed size exponent depending only on $\delta$.

* The specific ball partition of §3 with $b$ centers and a nonzero shift represented more than $b n^\lambda$ times.
* A list of at most $k-1$ dilations for which (7) holds for at least $n^\lambda$ distinct members of $R$. By (2) this gives a violation of I with the actual weighted sums of popular moves.

Indeed if neither witness occurs, (8) and the survival lower bound follow verbatim. This dichotomy, including the smoothing lemma, does not depend on Vojta. Excluding both witnesses here uses the arithmetic results cited above. The proof makes no claim that the source arithmetic has been independently formalized.

[Scalar and finite checks](../experiments/astra_cube_checks.py) cover the numerical margins and small examples. They do not prove the asymptotic statements.
