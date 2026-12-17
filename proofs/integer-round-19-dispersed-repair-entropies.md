# Round XIX: product ambiguity dispersed across true primes and every actual repair palette

**PROVEN.** Use the [minimum forecast and shared pruning](integer-round-19-padic-minimum-forecasts.md) on an arbitrary integer set with $|A+A|\le n^{2-\delta}$, $|AA|\le n^{2-d}$, and the [XVIII physical common-operation palettes](integer-round-18-common-operation-dictionary.md). This improves the high-entropy exit threshold and supplies a distributional, genuinely correlated-witness interface for BOTH possible common operations. It does not construct an unconditionally sparse resolving scan or prove full independent ES. The last two sections strengthen the ensemble dispersion to a near-all-edges conditional statement on genuine individual switches, using the earlier local-table and capped-kernel lemmas. Logs are base two, $N=\log n$.

### Fast exit from common high entropy, with imbalance allowed

In a current actual rectangle $U\times V$, let $h_p(U)=H(v_p(X))$ under uniform $X\in U$, and define $h_p(V)$ likewise. Choose the least prime with $h_p(U)h_p(V)\ge B$, if any, and make the p-adic minimum/side comparison. This rule uses only the public rectangle and is finite, not an oracle for either hidden operand. Write $\pi,\sigma$ for the two level laws. The realized costs $L_X=-\log\pi_{v_p(X)}$, $L_Y=-\log\sigma_{v_p(Y)}$ belong to $[0,N]$. On each outcome the decrease of $\log(|U||V|)$ is at least $\min(L_X,L_Y)$, since the winning shore is fixed to its exact level (both if tied). Hence under this conditional rectangle law,
$$
 E[\text{decrease}]\ \ge\ E[L_XL_Y]/N
 = h_p(U)h_p(V)/N \ \ge B/N .
$$
The equality uses the independence of the *original* conditional rectangles, not independence on a fixed product. Summing over at most $k$ active comparisons gives $E[\min(T,k)] B/N\le2N$, where $T$ is the random duration until exit, by nonnegativity of the remaining log-area. Therefore $ET\le2N^2/B$ uniformly from every starting node. By conditional Markov, each epoch of $\lceil4N^2/B\rceil$ comparisons has conditional survival probability at most $1/2$. This works when $B\le N^2$, which covers the following choices for large $n$.

Take any $L=L_n\to\infty$ with $L=o(\sqrt{N/\log(2+N)})$ and $B=N\log(2+N)L^2$. Truncating after $\lceil L\rceil$ such epochs costs $O(N/(L\log(2+N))+L)$ singleton comparisons and has failure probability at most $2^{-\lceil L\rceil}$. Their total block weight is $o(N)$: the first term costs $O(N/L)$ and $L\log(2+N)=o(N)$. Except on $o(1)$ original mass, the resulting leaf obeys, simultaneously at all primes,
$$
 h_p(U)h_p(V)<N\log(2+N)L^2 .
$$
In particular $\min(h_p(U),h_p(V))\le\sqrt{N\log(2+N)}L$. Any fixed power $N^{1-\theta}$ with $\theta<1/2$ can be used as this latter bound by choosing a suitably slowly diverging $L$. Both true support deficits and the common doubly rich graph from the minimum-forecast theorem persist; there is no polynomial tail claim for this cutoff for arbitrary $L$.

### A single conditional entropy vector on the original integer primes

In a typical terminal leaf take the common retained graph $G\subseteq U\times V$ of density $\rho\ge1/2$. Delete original exceptional operands before pruning, as allowed there; every remaining operand has a repair in every one of the disjoint palettes. Let $P$ denote the uniform law on $G$, $Z=XY$. Every realized product on $G$ has at least $n^{d-\lambda-b}$ retained factorizations for fixed small positive forecast/pruning margins $\lambda,b$. Fix any order on the primes dividing some element of $A$ (other primes are constant). Define
$$
 t_p=H_P(v_p(X)\mid Z,v_{<p}(X)).
$$
Given $Z$, earlier valuations on X and Y determine each other by subtraction; the same holds for the current exponents. Thus using Y instead of X gives **the same vector**, not just the same sum. Unique factorization and uniformity on true product fibers imply
$$
 \sum_p t_p=H_P(X\mid Z)\ge(d-\lambda-b)N.
$$
For each prime, $\rho\,H_P(v_p(X))\le h_p(U)$ by concavity of entropy on the decomposition of the original uniform rectangle into the retained graph and its complement. Similarly for Y. In particular
$$
 0\le t_p\le\rho^{-1}\min(h_p(U),h_p(V))\le 2\sqrt{N\log(2+N)}\,L.
$$
There are at least $\Omega_{d,\lambda,b}(\sqrt{N/\log(2+N)}/L)$ distinct positive coordinates. This first entropy estimate by itself averages over products; the stronger per-switch statement below uses a further genuine-graph refinement. More precisely, for every prime subset $F$, removing all earlier conditioning coordinates outside $F$ in the chain rule gives
$$
 \sum_{p\in F}t_p\le H_P(v_F(X)\mid Z)=H_P(v_F(Y)\mid Z).              \tag{1}
$$
A union of $o(\sqrt{N/\log(2+N)}/L)$ chosen coordinate positions carries $o(N)$ of this vector's mass, regardless of the ordering used to define it. The upper bound on the actual block entropy also holds at these small cardinalities since $H_P(v_F(X)\mid Z)\le\sum_{p\in F}\rho^{-1}\min(h_p(U),h_p(V))$: use either shore separately at each coordinate after conditioning on $Z$. There is no assumption of independence among primes.

### Every physical dictionary pays, even with coordinated choices

For **each** available palette $B_i$ and for either shore $D\in\{X,Y\}$, select a legal ordered triple $(a_i,b_i,c_i)$ of distinct seeds in $B_i$ that repairs the true $D$. Choices may use the entire pair, $Z$, every other selected witness, and even additional correlated randomness. Such choices exist on every edge of $G$. No independence, uniformity of seed roles, or product forecast of their names is postulated. In the product-dictionary branch, for every $F$, equation (1) gives the simultaneous capacity inequality
$$
 \sum_{p\in F}t_p
 \le H_P(v_F(a_i),v_F(b_i),v_F(c_i)\mid Z)
 \le \sum_{h\in\{a_i,b_i,c_i\}} H_P(v_F(h)\mid Z) .                  \tag{2}
$$
The first bound uses $v_F(D)=v_F(a_i)+v_F(b_i)-v_F(c_i)$. Here and below the final sum is over the three *roles*, with all random choices included in the sampling law.

For the additive-dictionary branch, put $e_p=1+\max_{a\in A}v_p(a)$, $M_F=\prod_{p\in F}p^{e_p}$. Replace each seed observation $v_F(h)$ on the right of (2) by its physical residue $h\bmod M_F$. Then (2) still holds, because $D=a_i+b_i-c_i$ makes $D\bmod M_F$, and hence its true $v_F(D)$, a function of those three residues. The precision is finite but may be huge; **no** low-height or unit-digit forecast follows. Rationals can be cleared to a common denominator before this version.

In particular for **every** $p$ with $t_p>0$, every repaired palette and either shore exhibits a genuine product fiber with at least two alternatives on which the valuations of some selected seed role differ (residues modulo $p^{e_p}$ in the additive branch). To see the physical claim even for random selection, note $H_P(v_p(D)\mid Z)>0$ forces an actual same-product pair of alternatives having different root valuations; on ANY selected representations of those two endpoints, at least one seed role has different observation. The alternatives, role, and product need not be common across different $p$. For $F$ the full prime set one of the three seed roles in *every* palette carries at least $(d-\lambda-b)N/3$ conditional observation entropy; this concerns a distribution on real operands, not an arbitrary number of formal formula strings. These conclusions hold at once after adversarial deletion of any seeds provided an intact prescribed palette remains, since the common $t_p$ does not depend on seed selection. The erasures here affect which palettes survive, not the preselected graph law.

### Stronger batch estimate: linear entropy survives deletion of a linear-size prime menu

A typical leaf also satisfies the FULL cap $|U+V|\le |U||V|n^{-\xi}$, with fixed $\xi>0$. Use the [XVII block table](integer-round-17-product-forecast-controls.md) on this rectangle with receiver $V$, independent witness $U$ and any finite fixed $F$ of $r$ primes. Under the uniform rectangle the nonnegative forecast cost for $v_F(X)$ given $Z$ is at most $C_\xi(1+r\log(2+N/r))$ in mean (take the full receiver row in its uniform subset bound). Conditioning to the common retained graph increases this mean by at most $\rho^{-1}\le2$. Thus
$
 \sum_{p\in F}t_p\le H_P(v_F(X)\mid Z)
 \le 2C_\xi(1+r\log(2+N/r)).
$
This *deterministic entropy inequality* holds for each $F$ and therefore simultaneously as a constraint for all subsets; it is not a pointwise guarantee at an adaptively chosen $F_Z$. Choose fixed $a>0$ sufficiently small depending on the deficit margins and $\xi$. Then removal of ANY $aN$ specified prime positions deletes at most $(d-\lambda-b)N/2$ of the common vector's mass, and moreover $H_P(X\mid Z,v_F(X))\ge (d-\lambda-b)N/2$ for such a block. In particular at least $\Omega(N)$ genuinely varying prime positions are needed for the ensemble; this improves the earlier scalar concentration bound without invalidating the separate entropy-product exit guarantee. Neither the batch estimate nor the following argument requires the high-entropy exit condition itself.

### The same physical switch changes many prime coordinates in every palette

This strengthens (2) in a different direction, from an ensemble statement to a typical actual pair of factorizations with the SAME $z$. We explicitly reuse the bounded-width/positive-kernel technique from [the earlier capped metric estimate](capped-kernel-popular-products.md), not a newly invented unconditional metric bound.

Keep only leaves satisfying the full additive cap just used (a polynomially small pair mass is lost). On each such leaf, for every prime $p$ take its single-prime table and include in $\mathcal L_p(z)$ the levels of forecast probability $\ge 2^{-C\log(2+N)}$, where $C$ depends only on $\xi$. By the table's *every fixed sender, every sufficiently large subset of its row* conclusion, taking $C$ large ensures
$
    \Pr_{y\in V}[v_p(x)\notin\mathcal L_p(xy)]\le n^{-\eta}
    \quad\text{for each fixed }x\in U,\ p
$
with fixed $\eta>0$. The deterministic list size is $(2+N)^{O_\xi(1)}$. In the chosen prime order, predict $v_p(X)$ from earlier X levels by its conditional mode under $\mathrm{Unif}(U)$. At a node with departure chance $s$, Shannon entropy is at least $-\log_2(1-s)\ge s$. Hence averaging over X, the total number of departures has mean at most $\log|U|\le N$. Delete a pair if any actual departure is absent from its corresponding product table. Summing the row-conditional errors at just the departing primes deletes at most $N n^{-\eta}$ of the uniform rectangle, even when the number of primes is not bounded in terms of $n$. After this refinement keep the cheap-label pairs, delete uncoded operands and repeat the two-sided cheap-bin peeling of the companion proof. All these losses together are polynomially small in original mass, and every remaining $(j,z)$ and $(j,s)$ fiber still has its near-original degree bound. On every remaining product fiber with preceding valuations fixed, at most
$
                  W_0=1+(2+N)^{O_\xi(1)}
$
next X valuations occur: the own-prefix mode or a list member. Further pruning only removes options. If just $k$ prime positions vary at all on such a fiber, the prefix tree has at most $W_0^k$ leaves (other positions have one child). Thus **every retained actual product/leaf** has at least $\Omega(N/\log(2+N))$ genuinely varying prime positions.

In fact a typical individual true switch changes that many positions at once. Set $b_0=\lceil\log_2 W_0\rceil+1$ and define
$
 d_{b_0}(x,x')=\sum_p\min(b_0,\log_2(1+|v_p(x)-v_p(x')|)).
$
For each leaf with shore sizes $m_j,M_j$, apply the cited abstract bounded-width rectangular kernel bound (use X as its indexed second shore). For all sufficiently large fixed $u$ it gives
$
 \sum_z\sum_{\substack{e,e'\ {\rm retained}\\Z(e)=Z(e')=z,\ J(e)=J(e')=j}}
       2^{-u d_{b_0}(x,x')}
 \le (m_j M_j)^{1+C_0 2^{-u}} .
$
Here $C_0$ is absolute, and the common upper bound on the width may be used for every leaf. Sum over leaves using $\sum m_jM_j\le n^2$, hence the right side is at most $n^{2+2C_0 2^{-u}}$. If the X shores differ on at most $k$ primes, their metric distance is at most $b_0 k$. Choose an edge uniformly among all retained edges, then a second edge uniformly in its same true product/leaf fiber. Each particular ordered switch has probability $O(n^{-2-d+\lambda+b})$ by near-full retained mass and the uniform fiber lower bound (here $b$ remains the **pruning** margin, not $b_0$). Consequently
$
 \Pr[\#\{p:v_p(X)\ne v_p(X')\}\le k]\ \ll\
 n^{-d+\lambda+b+2C_0 2^{-u}}\ 2^{u b_0 k}.
$
Choose $u$ sufficiently large and $k=c_*N/\log(2+N)$ with $c_*>0$ sufficiently small. The exceptional switch probability is polynomially small. By Markov the same conclusion with a weaker power holds conditionally at almost every original retained starting edge, not just for a randomly reweighted product. Any fixed or logarithmic number of intervening true sum/product switches with uniform transitions may be used: each transition on retained edges preserves their uniform stationary law, so union bound applies to each designated product step.

For this **same realized switch** $xy=x'y'$ on the same adaptive leaf and same common graph, the Y exponents necessarily change at every prime where the X exponents do. In every clean palette for either shore, compare any legal choice of the ordered repairs for the old and new endpoint. At every one of these $\Omega(N/\log(2+N))$ positions, some physical seed role changes its valuation (product branch) or residue modulo $p^{e_p}$ (additive branch), since otherwise the reconstructed levels would agree. Pigeonholing, at least one of the three roles changes its observation at at least one third of the positions, per palette/shore/switch. The alternatives are genuine, choices of correlated witnesses arbitrary, and disjoint palettes give disjoint seed inventories. This does not claim statistical independence across different primes or palettes: the same underlying changes may be copied redundantly into every color. Nor does it rule out many individually low-rate valuations carrying high total uncertainty.

### Synchronized change in a polynomial number of disjoint physical palettes

Fix ONE of the preceding genuine typical switches and take any $k=\lfloor c_*N/\log(2+N)\rfloor$ of its differing primes. Fix the legal ordered repairs in all $q\ge n^{d_0+c(d_0)}$ disjoint intact palettes supplied by XVIII (or in the currently available subfamily, with $q$ its size). In the product-dictionary branch, for each chosen prime and each palette record the first seed role whose valuation changes on X, the sign of that change, and the same two data on Y. This gives at most $36$ choices per prime. At least $q/36^k=q n^{-o(1)}$ palettes have the identical entire pattern. On at least $k/36$ of the actual chosen primes the pattern has one fixed role and sign on each shore, simultaneously in every one of these palettes. On the X shore take the indicated pair of old/new real seeds, orienting their quotient according to the common sign so its valuation is positive. Its **reduced numerator** is divisible by the same squarefree integer $D$, the product of those $\ge k/36$ primes. The analogous statement holds simultaneously on Y with its own fixed role/orientation and exactly the same divisor $D$. Distinct primes imply $D\ge \lfloor k/36\rfloor! = \exp(\Omega(k\log(2+k)))\ge n^{c'}$ for some fixed $c'>0$ and all large $n$. On either shore each selected pair has two distinct elements (their valuations changed), and pairs from different palettes have disjoint physical endpoints. If disjointness between the two shore families is wanted, use half of the palettes on each shore. This divisibility of REDUCED ratios, unlike mere divisibility of operands, is invariant under scaling all inputs. It does not assert a global $D$ common to unrelated switches.

In the additive branch record only the pair of seed roles differing modulo $p^{e_p}$. There are at most $9$ choices per prime; at least $q/9^k$ palettes have the same pattern and at least $k/9$ common positions have one fixed pair of roles for both shores. This yields synchronized physical **noncongruences** at those precisions, not divisibility of additive seed differences by their product. None of these pigeonhole steps assumes independent witness selections; their subpower cost comes from the actual relation $k=O(N/\log N)$ versus polynomially many genuinely disjoint palettes.
