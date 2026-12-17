# Round XIII: two-sided adaptive valuation decoding in true product fibers

**PROVEN relative to [Round VII's robust block theorem](integer-robust-prime-blocks.md).** This is an inverse theorem for the unrestricted integer problem, not an independent proof of Erdős–Szemerédi. Fix $A\subset\mathbf Z_{>0}$, $n=|A|$, $N=\log_2 n$, $D_z=\{y\in A:z/y\in A\}$. Suppose $|A\pm A|\le n^{2-\delta}$ for one fixed sign, and $|AA|\le n^{2-d}$, for fixed $\delta,d>0$. Sample independent uniform $X,Y\in A$, $Z=XY$. The conditional law of $Y$ given $Z=z$ is uniform on the **true** fiber $D_z$. Bounds are for large $n$.

Fix a total order of the occurring primes, and read each operand as its valuation word. At each attained prefix a most frequent next value among elements of $A$ is heavy (fixed tie-break); the others are light. Every operand experiences at most $N$ light events, as each halves its remaining prefix population. A second version reads individual binary digits of prime valuations in any total order respecting least-significant-first within each prime. Use only the finitely many positions required by $A$, and designate heavy bits by the same rule. Write $L(a)$ for the set of primes having some light event on this path; $|L(a)|\le N$ in both versions. Given the product and previous paired digits, either operand's next digit determines the other: in the bit model the carry from lower-order bits of this prime is known. A different feasible pair changes both coordinates.

## A mask shared by the two operands

For the uniform law $P_G$ on a graph of ordered pairs $G$ of density $\alpha\ge n^{-\kappa}$, 
$$
 D(P_G\|U_A^2)=\log_2(1/\alpha)\le\kappa N,\quad I_G(X;Y)\le\kappa N,\quad H_G(Y|Z)\ge(d-\kappa)N.
$$
The last inequality follows by subtracting $H_G(Z)\le(2-d)N$ from $H_G(X,Y)=(2+\log_n\alpha)N$.

Suppose a deterministic mask $W=W(X,Y)\subset L(X)\cap L(Y)$ contains at most $h=\lfloor cN\rfloor$ primes, $0<c<1/2$. For either fixed operand there are at most $2^{Nh_2(c)}$ such subsets by binomial entropy. The interaction identity gives
$$
 H_G(W)\le H_G(W|X)+H_G(W|Y)+I_G(X;Y)\le (2h_2(c)+\kappa)N:
$$
the difference in the first inequality is $I_G(X;Y|W)+H_G(W|X,Y)$.

For fixed $0<\beta<\delta$, Round VII gives
$$
 H_G(v_W(Y)|Z,W)\le K(c)N+o(N),\qquad K(c)=O_{\delta,\beta}(c\log(2+1/c))
$$
when $h_2(c)+\kappa<\beta$. Indeed for fixed $y$ and fixed $P\subset L(y)$ of size at most $h$, the $q_P(\cdot|z)$ list of at most $2^{K(c)N}$ words misses the true word for $O(n^{1-\beta})$ partners: take a threshold larger than the robust upper bound on the mean loss over any partner set of size $\lceil n^{1-\beta}\rceil$. Union over the *personal* menu for each $y$, and divide the number of bad pairs by $|G|$. On error send $y$ itself with $N+O(1)$ bits. In the bit model transmit the **full valuations** at the selected primes. No union over the ambient prime set is involved.

## I. Every product-dependent low-mistake predictor captures little mass

Choose one slice $C_z\subseteq D_z$ per product, and any deterministic predictor that from $z,C_z$ and the decoded prefix proposes a feasible next $Y$-digit and thus an $X$-digit. There are $c,\kappa>0$ depending only on the two deficits such that the probability of $Y\in C_Z$ with at most $cN$ mistakes is $< n^{-\kappa}$, uniformly in these choices. Branching levels and predictions may change along a path. The full-$A$ order is fixed.

Take $G$ to be the graph of cheap paths. If dense, use the coding facts above. In $W$ mark every prime where a prediction was wrong and the actual digit pair was both-light. Then $|W|\le h$. Give the decoder $W,v_W(Y)$, and skip guessing on all its primes. At any remaining coordinate where the proposed pair is both-heavy, it must be correct: a different feasible pair would be both-light. Index the other remaining coordinates (predictions with at least one light) by encounter order. At a correct prediction such a coordinate charges one actual light event, and at a wrong one it charges a mistake. There are at most $M=2\lfloor N\rfloor+h$ of them. Send the subset of incorrect ordinals (at most $h$) and one bit per incorrect ordinal telling which operand's actual digit is heavy. At least one is heavy because the prime is outside $W$. This reconstructs the whole path; prime identities never have to be guessed from undecoded digits. The additional cost is
$$
 \log_2\sum_{j\le h}\binom{M}{j}+h+O(1)=O(c\log(2+1/c))N+O(1).
$$
The resulting entropy upper bound contradicts $(d-\kappa)N$ on choosing first $c$ and then $\kappa$ sufficiently small.

**Complete adaptive binary subtrees on distinct primes.** In the full-exponent trie give a leaf rank 0, pass ranks through unary nodes, and assign a branching node rank $\max(r_1,r_2+1)$ for its two highest child ranks $r_1\ge r_2$. Predict a largest-rank child. A mistake drops rank by at least one, and a correct step never increases it. This rank is the maximum height of a complete binary tree embedded with paths allowed in place of its edges: induct on the trie, continuing into a top child or using two child subtrees each of rank at least $r-1$. Thus every path in a rank-$h$ slice is cheap. Choosing one maximum-mass such slice per product bounds the expected largest conditional mass by $n^{-\kappa}$; by Markov, outside $n^{-\kappa/2}$ product mass, **every** rank-$h$ slice has conditional mass at most $n^{-\kappa/2}$. The typical actual fiber therefore contains a complete adaptive binary tree of height $\Omega(\log n)$, consisting of two actual distinct exponents at each branching and strictly advancing distinct primes along each path. Different branches may use different primes. A long comb has rank one however many coordinates branch: this extends the decoding scope of [Round XI's fixed-pivot bound](integer-round-11-light-trie-rank.md).

## II. Aligned actual light departures at linearly many distinct primes

In the bit model let $W$ consist of all primes where the operands are both light at the **same bit position** at least once. For full valuation words take $W=L(X)\cap L(Y)$. There are $c,\kappa>0$ depending only on $\delta,d$ such that for every fixed legal order
$$
 \Pr_{U_A^2}(|W|\le cN)<n^{-\kappa}.
$$
This is uniform in the fixed order, not an assertion about an unconstrained order chosen individually for every pair.

If not, let $G$ be the uniform low-intersection graph. Give the decoder $W,v_W(Y)$. At current paired prefixes let $\lambda_x,\lambda_y$ be the full-$A$ probabilities of taking a light child, and call the position high–high if both are at least $\tau$, a fixed small positive constant. For the KL estimate condition $P_G$ on $W=w$:
$$
 \sum_w P_G(w) D(P_{G|w}\|U_A^2)=D(P_G\|U_A^2)+H_G(W).
$$
In the filtration revealing paired digits the reference transition law factors into independent full-trie transitions at the two prefixes. At primes outside $w$ the actual conditional probability of simultaneous light is zero, whereas the reference gives $\lambda_x\lambda_y$. Data processing to this binary event gives local divergence at least $-\log_2(1-\lambda_x\lambda_y)\ge(\log_2e)\lambda_x\lambda_y$. By the KL chain rule the expected number of high–high positions outside $W$ is at most
$$
  [\kappa N+H_G(W)]/[(\log_2e)\tau^2].
$$
The KL filtration does not condition the reference on $z$, and the count does not charge multiple bit positions of a marked prime.

Outside $W$ the decoder need consider only the options where at least one operand is heavy. There are at most two. If there are two, each makes exactly one operand light, so there are at most $2N$ such ambiguous positions on an actual path. At a high–high ambiguity send a raw bit. The expected number of raw bits is at most the high–high bound; specify the stream length with $O(\log(2+N))$ bits. At any other ambiguity predict that the operand with smaller $\lambda$ is heavy, breaking ties deterministically. Each error entails a light child of probability at most $\tau$ on that operand's full trie. Each operand takes at most $N/\log_2(1/\tau)$ such children because its conditional child probabilities multiply to $1/n$. Indicate the error ordinals using a subset of at most $2N/\log_2(1/\tau)$ out of $2\lfloor N\rfloor$ possible low-ambiguity ordinals. With just one viable candidate no orientation need be sent. Previous decoded digits determine the carry, viable candidates, and ordinal indices.

The resulting upper bound for $H_G(Y|Z)/N$ is
$$
 2h_2(c)+\kappa+K(c)+O((\kappa+h_2(c))/\tau^2)+2h_2(1/\log_2(1/\tau))+o(1).
$$
Choose $\tau$ small first and then $c,\kappa$ sufficiently small to contradict $d-\kappa$. This proves II, also for full valuation coordinates. Applying Markov conditionally on $Z$ gives the corresponding conclusion on almost all mass in almost every actual product fiber.

**Separate operand-side information.** The conclusions of I and II persist if the decoder and predictor know arbitrary separately computed labels $f(X),g(Y)$ with at most $n^a$ possibilities each, and each operand's heavy rule is calculated within its own label class rather than all of $A$, for any fixed $a<d/2$. (The same fixed legal order is used.) For fixed $x$, its light-prime menu in its class is still personal and has size at most $N$, and likewise for $y$; its conditional child probabilities multiply to $1/|f^{-1}(f(x))|\ge1/n$. Transmit both labels at a total cost of at most $2aN+O(1)$. The robust tables are unchanged, since the per-operand union over candidate blocks used the original $A$ partner range, not a resampling from a label class. In the KL argument reveal the two labels before the digit pairs. Under $U_A^2$ the operands are then independent uniforms in their respective classes, giving precisely the required reference transitions; the nonnegative initial divergence for the label law can be discarded. All other code lengths remain as above. Choose the small constants against $d-2a>0$. This permits predictors and slices indexed by $(z,f(x),g(y))$ when labels are sent; it does not permit free pair-dependent side information of unrestricted size.

**Popular primes and robust binary shattering.** In the bit trie write $\ell_{p,j}$ for the marginal probability that a uniform operand takes a light child at digit $j$ of $v_p$. Their sum is at most $N$. The expected number of aligned light occurrences at positions with $\ell<c/4$ is at most $\sum_{\ell<c/4}\ell^2\le cN/4$, by independence. II therefore forces at least $cN/2$ distinct primes each having a bit of marginal light probability $\ge c/4$. One may first forbid any prime set $F$ with $H(v_F(Y))=o(N)$: prepend its bits in the order; by the entropy chain rule their total expected number of light bits is at most that prefix entropy, and discard their $o(N)$ contribution to the lower bound.

For $m=\lfloor\eta N\rfloor$, $0<\eta<\min(c/4,\varepsilon/3)$, choose one such bit at each of $m$ distinct available primes. Each bit has conditional entropy at least $c/2$ on average given **all** earlier full digits, since binary entropy is at least twice the smaller child probability. Restricting conditioning to earlier chosen bits only increases entropy; hence the $m$-bit word has entropy at least $cm/2$. Delete patterns of individual probability $<2^{-2m}$; their total mass is at most $2^{-m}$. The entropy chain rule implies that at least $2^{cm/3}$ patterns remain for large $m$. The Boolean Sauer bound $|\mathcal F|\le \sum_{j\le k}\binom mj$ for VC dimension $k$ gives a shattered subset of at least $\gamma m$ bits for any small $\gamma$ with $h_2(\gamma)<c/3$. For completeness, project away the final bit: the union of the two layers has dimension at most $k$, their intersection at most $k-1$, and their sizes sum to the original size, proving the bound by induction. Consequently **every assignment on $\Omega_{\delta,d,\varepsilon}(\log n)$ distinct fixed primes** occurs for at least $n2^{-2m}\ge n^{1-\varepsilon}$ actual elements of $A$, with tests the indicated actual bits of $v_p$. This is global, not fixed-prime shattering within every product fiber. The tests prescribe bits, not whole exponents.

## Exact arithmetic scope checks

1. **Small sums, long paths, many prime divisors.** At each binary tree node $u$ of depth $j-1<R$ pick a private prime $p_u>R$. Construct a positive affine binary cube $a_e=B+\sum_{i=1}^R e_i D_i$ by coefficientwise CRT imposing
$$
 a_e\equiv p_u+\#\{i\le j:e_i\ne (u1)_i\}\pmod{p_u^2}.
$$
The mismatch count is affine in the bits, so CRT applies to the coefficients separately; choose positive lifts. The $p_u$-valuation is exactly 1 on the right-child cylinder $u1$ and 0 otherwise. These indicators separate all $2^R$ leaves. With these primes in breadth-first order, all incidental primes read later are determined and never branch. One has $|A+A|\le 3^R$ and mean $\omega(a/\gcd A)\ge R/2$. Every path actually branches $R$ times, but at a single node of depth $j-1$ the branch probability is $2^{-(j-1)}$ and the light probability is $2^{-j}$. Hence the sum of squared light probabilities is bounded absolutely. All products of a fixed number of factors determine their unordered multisets: the valuation counts the right-child factors, and subtraction from the known parent count returns the left-child count recursively. This separates structural criteria; it is not an ES counterexample.
2. **A deep adaptive tree is not a fixed-prime Boolean cube within a single fiber.** Let $B$ be the products of the private primes assigned to right turns of a binary leaf, now without incidental primes, and $P=\prod p_u$. For a fresh prime $q$ take $A=B\cup\{qP/b:b\in B\}$. The two halves are disjoint and $D_{qP}=A$. The $B$ half contains a depth-$R$ adaptive binary subtree for breadth-first prime order. But every $k$ fixed primes yield at most $2(k+1)$ words: the right-child cylinders are laminar, admitting at most $k+1$ membership patterns (a nonempty pattern is determined by the smallest included cylinder), while the other half complements the patterns and has fixed orientation marker. Thus no four fixed primes are shattered in this actual fiber. Its mass is $1/|A|$, so this is not a typical-fiber counterexample.

[Finite checker](../experiments/round-13-adaptive-branch-check.js): all 1,023 nonempty subsets of ten small positive integers, six prime orders, every product and nonempty slice: 324,480 slice/order/product trials, 549,120 designated factors correctly reconstructed by both a two-sided orientation decoder and the optimal-rank predictor decoder. A CRT 16-element fixture had 81 sums, 136 unordered pair products and 816 unordered triple products. These exact checks of finite mechanisms are not proofs of the asymptotic statements.

**Unresolved.** Neither a deep moving-prime tree in typical multiplicative fibers nor robust global valuation-bit shattering has been shown to contradict small additive support. No independent proof of the unrestricted exponent is obtained.
