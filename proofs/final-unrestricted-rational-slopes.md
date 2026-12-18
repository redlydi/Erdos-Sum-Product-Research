# Unrestricted rational Slopes via simultaneous Fourier sums

**Status.** Paper deduction subject to the precise auxiliary inputs below. I give the dependency on the very recent height and congruence literature explicitly. No independent sign-off or end-to-end formal verification is claimed.

**Claim.** Put $\rho=1/300000$. Fix *any* integer $m\ge1$. For all sufficiently large $N$ the uniform physical law on $N$ distinct positive rational slopes, with $N^2$ distinct rational abscissae per slope and arbitrary rational intercepts, satisfies
$$
 e_m=\Pr\left[\sum P_i=\sum P_i',\ \prod r_i=\prod r_i'\right]< N^{-2\rho m},
 \qquad P=(x,rx+t_r).
$$
The two lists are iid and independent. Even separate global injectivity of the coordinates is unnecessary here.

The new step is a signed Fourier argument. From the actual moment one obtains a single bounded-density spectral measure on which many true secants have positive mean. At a frequency carrying a large sum we find many different cells with large **absolute** Fourier sums. Subsets selected for their absolute sums need not have the same phase. A triangular congruence condition makes the product of those sums small in squared integral. The count of possible lists of cells is paid before integrating. No assumption on the cost of describing coordinates in a Freiman bank is needed.

## External inputs and attribution

Use [X. Qiu, v1, 15 Dec 2026](https://doi.org/10.5281/zenodo.25202122), Prop. 7.1 only in the companion AC note, Thms. 9.1, 10.1 and Cor. 13.2 here. The first two arithmetic results (7.1 and 9.1) are stated under **V**, the rational truncated height inequality (5.1). See [dependency map](final-dependency-map.md). The sampling and digit results are finite unconditional results. We use neither estimate (2.3) or (2.4) nor a sum-product theorem. The use of blocks, valuation gaps and the normalization of the opposite coordinate is indebted to Qiu §14. We specify the inputs so that the new argument can be checked separately. All logs are binary. Call $r$ popular on a finite positive rational set $Z$ at cost $\theta$ if $|Z\cap rZ|\ge N^{-\theta}|Z|$, and similarly for translations on rational sets.

1. **Sampling (10.1).** Fix $0<a<1$, $0\le\theta\le a/1000$, $J\ge1$. Given $\le N^2$ distinct popular multipliers on $|Z|\le N^J$, use all primes of these numbers and $Z$, with weights $\log p$. The valuation vectors are injective and turn multiplication into addition. There are constants $B,C\ge1$, $0<\lambda<1$ fixed before the testing parameters $\beta,D_0>0$. For up to $N^{D_0}$ prescribed predictable tests there is a table of at most $B L$ rows, $L=\log N$, retaining at least an $N^{-a}$ fraction. Row $i$ has integer widths $d_{ip}\ge0$, support $P_i$, weight $W_i=\sum d_{ip}\log p>0$, and one sampled $p_i\in P_i$. Responses jointly distinguish the retained multipliers. Given earlier responses the next is a function of $v_{p_i}(r)$. Equal earlier responses imply the ratio is supported on $P_i$ and has $\sum_p |v_p(r/r')|\log p\le C W_i$. Different next responses in that prefix require a gap at least $\lambda d_{ip_i}$ in that exponent. Each test names $G_i\subseteq P_i$ before seeing the current sample, using the widths and permitted history. If $p_i\in G_i$ on any $\lfloor\beta L\rfloor$ rows, at least one of those rows has $\sum_{p\in G_i}d_{ip}\log p\ge cW_i$ with fixed $c>0$. The conclusion is simultaneous for the prescribed tests.
2. **Digits (13.2).** For two nonzero popular translations per label, on respective sets of size at most $N^J$, cost $\eta\le a/100$, any list of at most $BL$ primes allows retention of an $N^{-5a}$ fraction with at most $K=K(a,B,J)\ge2$ valuation pairs at each listed prime. The bound is known before sampling.
3. **Congruences (9.1).** For fixed $t$, each of $t$ slots ranges over at most $M\le N^{K'}$ positive rationals supported on a finite prime set $P$, height $\log\max(\mathrm{num},\mathrm{den})\le C'W$, where $W=\sum_P l_p\log p$ for positive integral precisions $l_p$. In each slot division by a fixed positive rational makes all candidates popular on the same $Z$ at cost $\theta$. For fixed signs and any rational $y$, count tuples for which on primes of total precision weight at least $c'W$ all entries are units and $v_p(\sum_j\epsilon_j g_j-y)\ge l_p$. The bound is $M^{\lfloor t/2\rfloor}N^{2t\theta+\zeta}$, uniformly in the data for fixed positive $c',C',K',J,\zeta$ (with $c'\le1$). The power loss does not depend on $c'$.

## 1. One spectral measure from the original law

Suppose $e_m\ge N^{-2\rho m}$. Work in the finitely generated abelian group of labels, or the direct product of the generated coordinate groups, using normalized Haar measure on its dual. For the actual uniform law $\mu$, let $f_j=\mu^{*j}$ with $f_0$ the point mass at identity. Since $\|f_m\|_2^2=e_m$, for some $j<m$ the norm ratio is at least $p=N^{-\rho}$. Set $f=f_j/\|f_j\|_2$, $g=f_{j+1}/\|f_{j+1}\|_2$. Thus
$$
 \mathbb E_{\ell\sim\mu}\langle\tau_\ell f,g\rangle\ge p.
$$
At least $p/2$ of the actual addresses have correlation at least $p/2$ (all are at most one). At least $pN/4$ rows have at least $pN^2/4$ such good addresses, by averaging.

Here and below take $a=1/50$, $\theta=1/100000$, $\eta=2\theta$, $J=10(m+1)$. Every good label supplies common popular moves in all three coordinates at cost $\theta$. Indeed $f^2,g^2$ are probability laws. Cauchy applied to the square roots of pointwise minima and maxima gives overlap of $\tau_\ell f^2,g^2$ at least $p^2/8$. The average of the two laws overlaps its own translate by at least $p^2/16$. Projection increases overlap. Round each marginal on its support of size at most $2N^{3m}$ to denominator $H=\lceil 2N^{3m+2}\rceil$ by floors and distribution of the remainder, losing at most $2N^{-2}$ in overlap. Lift multiplicities $m_u$ to the set of $u+jD$ or $uD^j$, $1\le j\le m_u$, with $D$ larger than the support diameter or extreme ratio, respectively, and greater than one. Equal indices witness the claimed overlaps, since $2\rho<\theta$. Write $Z$ for the multiplier set. For either additive set take its ordered difference multiset and lift again. Two moves give a simultaneous fraction at least $N^{-2\theta}$ on the Cartesian square, hence the same lower bound on multiset overlap after taking differences. Thus *any* difference of two good addresses on the same row supplies both translations at cost $\eta$ on fixed sets of size at most $H^2\le N^J$.

Let $\sigma$ be the probability measure with density $|\widehat f|^2$ on the joint dual. Its density is at most $|\mathrm{supp}(f)|\le N^{3m}\le N^J$. For each of the above rows average the translations of $f$ over its good points. The resulting vector has inner product at least $p/2$ with $g$, so its squared norm is at least $p^2/4$. By Plancherel this is the mean over two good points of the $\sigma$-integral of the character of their difference. The slope cancels. Diagonal weight is at most $4/(pN^2)=o(p^2)$. Hence on every such row we may fix an actual nonzero secant
$$
 V_r=(h_r,k_r)=(r(x-x'),x-x')
$$
(writing the planar coordinates in reversed order) with $\int\Re\chi(V_r)\,d\sigma\ge N^{-3\rho}$. Both translations and the original $r$ still have the stated popularity. We have at least $N^{1-2\rho}$ distinct rows. This step uses the full joint moment before passing to secants.

For **every** nonempty subset $F$ of these rows, even chosen later, write $A_F=\sum_{r\in F}\chi(V_r)$. For every even $t$,
$$
 \int |A_F|^t\,d\chi\ \ge\ N^{-J-3\rho t}|F|^t. \tag{1}
$$
Indeed use Jensen for $\sigma$ then its density bound. The left side counts ordered $t/2:t/2$ planar equalities, with multiplicities. This is a new lower bound on a different experiment deduced from the original one, with the density cost shown.

## 2. Table and a bound on residue multiplicities

Choose even $t>100(J+1)$ and integer $D>10(J+1)$. Fix $B,C,\lambda,K$ as above. Write $l_{ip}=\lceil\lambda d_{ip}/4\rceil$ on $P_i$. The tests for the table are indexed by $t$ row names, two reference names $u,v$ and a choice $z=h$ or $k$, all from the original selected rows. At row $i$ test all primes in $P_i$ satisfying, for every tuple entry $r$,
$$
 v_p(r)=v_p(u),\qquad v_p(z_r-z_v)\ge v_p(z_v)+l_{ip}. \tag{2}
$$
Use $v_p(0)=+\infty$. These rules require only the current widths and fixed data, and $D_0=t+4$ suffices. The small constant $\beta$ is specified in §3 using only pre-table constants. Apply sampling, then the digit result. The surviving set $E$ has size at least $N^{1-2\rho-6a}$.

A **cell** fixes a response prefix preceding a block of consecutive rows, and the exact pairs $(v_{p_i}(h_r),v_{p_i}(k_r))$ throughout the block. The responses to the end of the block are therefore fixed. Suppose a chosen coordinate $z$ on a cell $F$ has valuation $b_i$ at each $i$ in a subset $Q$ of $\lfloor\beta L\rfloor$ block positions. Read that coordinate modulo the additive subgroups
$$
 H_i=\{s:v_{p_i}(s)\ge b_i+l_{ip_i}\}\qquad(i\in Q).
$$
The product of these residue maps is denoted by $\phi$. We claim **every fiber on $F$ has at most $N^{1/10}$ rows**.

Indeed let $U$ be a nonempty fiber of size $M$, take $u=v$ any member, and take any of the true equalities counted by (1) on $U$. At every position of $Q$ the sampled prime passes (2). For this tuple, some row $i\in Q$ therefore has test weight at least $cW_i$. With $y_r$ the other coordinate use
$$
 (g_r,A)=
 \begin{cases}
 (u/r,h_v/u)&z=h,\\
 (r/u,uk_v)&z=k.
 \end{cases}
 \qquad y_r/A=g_r z_r/z_v .
$$
The $g_r$ are distinct. On tested primes they are units and congruent to $y_r/A$ at precision $l_{ip}$. Their signed sum is thus congruent to **zero** by actual opposite-coordinate balance. Their support is in $P_i$ and height at most $CW_i$ by prefix agreement with $u$. Dividing by $u$ or $1/u$ gives $1/r$ or $r$, popular on $Z$ by inversion symmetry. The new weight is between $\lambda W_i/4$ and $W_i$, so take $C'=4C/\lambda$, $c'=c\lambda/4$, $K'=1$, $\zeta=1$. Sum the congruence bound over at most $BL$ choices of $i$. By (1),
$$
 N^{-J-3\rho t}M^t\le BL\,M^{t/2}N^{2t\theta+1}.
$$
For $M>N^{1/10}$ this contradicts $(1/20-3\rho-2\theta)t>J+2$ for large $N$. The choice of a fiber after sampling was covered by enumerating the tuple and both names, without enumerating the fiber.

## 3. Simultaneous large complex sums

Choose $b>0$ so $b\log K<1/100$, and split the table into blocks of length $\lfloor bL\rfloor$ with a possible shorter last block. There are at most $H_0=\lceil2B/b\rceil+2$ blocks. Put $\gamma=1/(100H_0)$. Choose $\alpha>0$ so small that
$$
 \sum_{j\le\alpha L}\binom{\lceil BL\rceil}{j}K^j\le N^{\gamma/4}.
$$
Choose $0<\nu<\gamma/(10D)$ and then $0<\beta<\alpha/8$ so small that
$$
 4\binom{\lceil BL\rceil}{\lfloor\beta L\rfloor} K^{\lfloor\beta L\rfloor}\le N^\nu .
$$
Both choices hold for large $N$ by $\binom{n}{j}\le(en/j)^j$. This completes the parameter choices before the table. The eventual $c$ may be extremely small.

On a set of $\sigma$-mass at least $N^{-4\rho}$ one has $|A_E|\ge N^{-3\rho}|E|/2\ge N^{.87}$, by the mean and $|A_E|\le |E|$. Fix such a frequency only for the following selection.

Descend the tree of **block responses**, starting at $E$, whenever some response child has absolute sum at least $N^{-\gamma}$ times the parent's absolute sum. Every visited node has absolute sum at least $N^{.86}$. The final responses are injective, so the descent stops before the end. Write $M_0$ for the absolute sum there. The next block has at most $K^{bL}\le N^{.01}$ children. Children with absolute sum below $N^{.84}$ contribute in total at most $N^{.85}$ in absolute value. By the triangle inequality and the stopping rule at least $N^\gamma/2$ distinct children have absolute sum at least $N^{.84}$. In each pick one exact cell with absolute sum at least $N^{.83}$ by another triangle inequality, and one representative from it. The exact cells do not have to have the same phase.

We select $D$ of these cells in order. Each selected cell has a coordinate and a set of $\lfloor\beta L\rfloor$ positions on which **all later cells** vanish under its residue map from §2. Here is the full selection argument.

* For a fixed representative $r'$ at most $N^{\gamma/4}$ representatives have fewer than $\alpha L$ positions with $|v_{p_i}(r)-v_{p_i}(r')|\ge\lambda d_{ip_i}/2$. To encode a block response string, use the actual preceding prefix at each position. Predict using a feasible exponent nearest to the reference exponent, breaking ties deterministically. Outside the exceptional positions the true and predicted exponents differ by strictly less than $\lambda d_{ip_i}$, hence the response agrees. Record the exceptions and their replies. Our representatives have different response strings. The reference itself need not have the current prefix.
* While at least $N^{\gamma/2}$ representatives remain, at least half the ordered pairs have the stated separation on at least $\alpha L$ positions. Since $r=h_r/k_r$, on at least $\alpha L/4$ of these one coordinate and one orientation work throughout, with the high valuation exceeding the low by at least $l_{ip_i}$. Keep $\lfloor\beta L\rfloor$ such positions and record the low valuations. There are at most $N^\nu$ records including orientation. Some record occurs for at least half the squared population divided by $N^\nu$. Pick one low representative from those pairs and retain as candidates all high representatives occurring in those pairs. At least an $N^{-2\nu}$ fraction remain. The exact valuation pairs are constant on each cell, so every retained cell vanishes under the chosen low cell's map. No low cell can itself be high for this record.
* The initial count and $2D\nu<\gamma/5$ permit all $D$ steps, including the last. Earlier high conditions persist under restriction.

## 4. Paying for the choice of cells and concluding

Across **all** frequencies there are at most $N^{.16}$ candidate exact cells to consider. Indeed at each block start there are at most $N^{.14}$ prefixes of size at least $N^{.86}$, each gives at most $N^{.01}$ cells, and the number of blocks is fixed. We count only lists of cells admitting the triangular maps, choosing one witnessing system per list. No maps occur in the integrand.

For each such list $F_1,\ldots,F_D$, orthogonality gives
$$
 \int\prod_{i=1}^D |A_{F_i}|^2\,d\chi
 =\#\{r_i,s_i\in F_i:\sum V_{r_i}=\sum V_{s_i}\}
 \le N^{1.1D}.
$$
There are at most $N^D$ right lists. For a fixed right list decode the left from first to last. After subtracting earlier entries, the current map kills all later entries, so the current residue is prescribed. Section 2 gives at most $N^{.1}$ choices. This counts genuine sums in a common abelian group, even when the map changes coordinate at each step.

The set where all $D$ absolute sums exceed or equal $N^{.83}$ thus has Haar measure at most $N^{(1.1-1.66)D}$. Taking the union over lists and using the density bound gives
$$
 N^{-4\rho}\le N^{J+(.16+1.1-1.66)D}=N^{J-.40D},
$$
impossible. All strict margins are independent of the rational heights. Only $N$ tends to infinity. In particular $t,D$ are auxiliary fixed integers after $m$ and the induced size exponent, and the starting contradiction is at the original $m$, including equality at the threshold. This proves the claim under the listed inputs.
