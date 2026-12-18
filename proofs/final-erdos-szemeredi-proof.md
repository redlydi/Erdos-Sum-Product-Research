# From Affine Collision to the integer sum–product bound

**Status.** Deduction conditional on [AC](final-affine-collision-theorem.md) with its stated external inputs. This is the complete-pair specialization of the repository's [cube smoothing](astra-cube-graph.md) and [AC reduction](affine-collision-test.md). Independence of the original pair simplifies the smoothing proof. No arithmetic intersection or fixed-difference estimate is used in this implication.

For every $\varepsilon>0$ there is $c_\varepsilon>0$ such that every nonempty finite set $A$ of positive integers satisfies
$$
 \max(|A+A|,|AA|)\ge c_\varepsilon |A|^{2-\varepsilon}.
$$
The proof works for positive rationals. For $\varepsilon\ge1$ a fixed translate suffices. Write $n=|A|$, $\delta=\varepsilon\in(0,1)$, $L=\log_2 n$. Suppose both sizes are at most $n^{2-\delta}$ for arbitrarily large $n$. Fix
$$
 \lambda=\delta/16,\quad \gamma=\delta^2/10^8,\quad
 s=\lceil1024/\gamma\rceil,\quad J=2^{s+1},\quad
 k=\lceil4/\delta\rceil,\quad B=\lceil8/\delta\rceil,\quad
 N=\lfloor n^{3\lambda}\rfloor .
$$

## 1. Common moves and the AC obstruction

A move is popular at cost $u$ on a finite set if a fraction at least $n^{-u}$ stays in the set. We use addition on rationals and multiplication on positive rationals. Probabilities with integer counts $m_x$ of total $M$ can be lifted to a set of size $M$ by replacing each $x$ by $x+jD$ or $xD^j$, $1\le j\le m_x$, for a base above the support diameter or ratio and above one. Equal indices witness at least the sum of corresponding minimum probabilities as overlap. If moves act separately on sets, the product fraction survives on the Cartesian product. Push the uniform law forward by a linear form or a product map and lift. The image move is popular at the sum of costs since each surviving tuple maps to a distinct destination tuple before projection. This holds simultaneously for all moves with that same fixed map.

If every label in a layout moves at least a fraction $p$ of one finite nonempty set $W$ back into it, **every** law has collision probability at least $p^{2m}/|W|$. Indeed average the restricted translation matrices with those probabilities into $K$. Its pairing with the constant unit vector is at least $p$, so $\mathrm{tr}((KK^\top)^m)\ge p^{2m}$ by singular values. For fixed draws this trace counts alternating closed walks. At most $|W|$ starts are possible, and commutativity makes the mixed equality necessary for closure. Taking expectations gives the bound.

## 2. Simultaneous smoothing for independent pairs

For either operation $\circ$, take $M=2^t$ iid uniform ordered pairs $(U_i,V_i)\in A^2$, put $S_i=U_i\circ V_i$, and let $h_t$ be the entropy of the aggregate of $2^t$ independent uniform elements. Let $b_i$ be the entropy of the aggregate of $U_1,\ldots,U_i$ given $S_1,\ldots,S_i$, $b_0=0$. Both half aggregates determine one another given the aggregate of all outputs. Thus
$$
 b_M\le 2h_t-h_{t+1}.
$$
Sum after dividing by $2^t$ for $0\le t<s$. Telescoping costs at most $2L$ per operation. Choose a common $t$ with $(b_M^++b_M^\times)/M\le4L/s$. For each operation write $R=(S_1,\ldots,S_{i-1})$, $W$ the previous first-coordinate aggregate, $e=(U_i,V_i)$ and $Y=U_i\circ W$. Independence of $e$ from the past gives
$$
 I(e;Y\mid R,S_i)=b_i-b_{i-1}.
$$
Choose one index with sum of these two informations at most $4L/s$, then one realization of the past pairs with conditional average of the two corresponding divergences at most this amount. Explicitly these compare the law of $Y$ given $R,e$ to its law given $R,S_i$. Only the values of $R$ are substituted into the reference distributions. The current edge still ranges uniformly over $A^2$.

By Markov at least half the edges have each divergence at most $\gamma L/8$. Keep them as $E$. For a fixed output and operation the first law is the translate by $U_i$ of the common conditional law of $W$ given $R$, denoted $P_u$, and the second is a common $Q$. Remove atoms where $P_u>n^\gamma Q$. Under $P_u$ the expected positive log ratio is at most the divergence plus one bit (bound the negative part by summing $Q$). The remaining submeasure $F_e$ therefore has mass at least $1/2$ for large $n$ and satisfies $F_e\le P_u,n^\gamma Q$.

Lift the conditional noise law to a set, using counts of possible past pairs, of size at most $n^{2^s}$. Join edges of this output if their first-coordinate difference or ratio is popular at cost $3\gamma$ on this set. For an independent family of $q$ vertices the distinct laws have pairwise overlap below $n^{-3\gamma}$ by the lift. Cauchy gives
$$
 q^2/4\le\sum_{Q>0}(\sum_e F_e)^2/Q
 \le q n^\gamma+q^2 n^{-\gamma}.
$$
Indeed off diagonal $F_e F_{e'}/Q\le n^{2\gamma}\min(P_u,P_{u'})$. Hence $q\le8n^\gamma\le n^\lambda$ for large $n$. Assign each edge to a neighboring center of a maximal independent family or itself. Two moves through its center give cost $6\gamma$ after a two-factor lift, using symmetry under inverses. Thus for each sum and separately for each product there are at most $n^\lambda$ groups on $E$ whose first-coordinate moves are popular on common sets $T,Z$ respectively of sizes at most $n^J$. The groups need not agree across operations.

## 3. Partner covering and large shifts

Let $H,R$ now denote the moves popular at cost $6\gamma$ on $T,Z$, restricted to $A-A,A/A$. They contain the identities and are inverse closed. Use full balls $B(y)=A\cap yR$. Partition partners into constantly many bins $n^\mu\le |B(y)|\le n^{\mu+\lambda}$ with $\mu$ a multiple of $\lambda$ in $[0,1]$. Keep a bin $D$ incident to the most edges, then delete first-coordinate rows of degree below $n^{1-\lambda}$. The resulting $F$ has size $\gg_\delta n^2$ since deletion costs at most $n^{2-\lambda}$. Take a maximal disjoint collection of full balls centered in $D$. There are $b\le n^{1-\mu}\le N^B$ centers for large $n$. Assign each $z\in D$ a center $c_{j(z)}$ whose ball meets its own, so $z/c_{j(z)}\in RR$. Also
$$
 d_R(r)=|\{y\in D:y/r\in D\}|,\qquad
 \sum_{r\in R}d_R(r)\le n^{1+\mu+\lambda}.
$$

Call $0\ne h\in H$ bad if $|D\cap(D+h)|>8bN^3$. If at least $N$ are bad, choose $N$ of them and $bN^2$ pairs per shift greedily. Fewer than $2bN^3$ used endpoints exclude fewer than $4bN^3$ pairs at each choice. This gives Shifts, with the assigned gauges and the set of normalized endpoints as common base set. Otherwise delete all such shifts from the walks below.

## 4. Weighted alternating walk and large slopes

On positive-degree rows $x$ choose an incident edge of $F$ uniformly, then another edge uniformly in its restricted sum group or product group, moving to its first coordinate $x'$. Fail if the group has size below $n^{\delta-2\lambda}$. On sum steps also fail on self-transitions and the deleted shifts. Write $P$ for the sum step, $M$ for the product step. Before extra deletions the substochastic steps are reversible for $\pi(x)=\deg_F(x)/|F|$ by the symmetric pair weight $1/(|F|\cdot\text{group size})$. From $\pi$ small groups cost at most $n^{2-\delta}n^\lambda n^{\delta-2\lambda}/|F|=o(1)$ and sum self-transitions at most $n^{-\delta+2\lambda}$.

Each shift or ratio fixes the partner's new value as $y-h$ or $y/r$. A specified shift costs at most $n^{-\delta+3\lambda}$ per row using at most $n$ partners. Thus deleted shifts cost at most $N n^{-\delta+3\lambda}=o(1)$. On surviving steps
$$
 P(x,x+h)\le 8N^3 n^{-\delta-\mu+3\lambda},\qquad
 M(x,rx)\le w(r)=d_R(r)n^{-1-\delta+3\lambda},
$$
with $\max w\le n^{-\delta+3\lambda}$ and $\sum w\le n^{\mu-\delta+4\lambda}$.

Take $k$ rounds of product then sum. At a multiplier history put $V_0=\{0\}$, $V_i=r_i V_{i-1}+H$. Before step $i$ call $r\in R$ bad if some $z$ has more than $4N^3$ representations $rv+h=z$ on $V_{i-1}\times H$. If at least $N$ are bad, choose $N$ slopes with a fixed $z$ for each. On the lines $(v,-h)$ of intercept $-z$ select $N^2$ points each, never repeating either coordinate. Fewer than $2N^3$ choices are excluded per selection since $r\ne0$. This gives Slopes.

Otherwise remove these multipliers at every history at cost at most $N\max w=o(1)$ per step. Starting from $\pi$, the surviving marginal remains dominated by $\pi$ at each time, since unpruned kernels preserve domination and history-dependent deletion can only reduce the marginal. Consequently survival is $1-o(1)$. For given start, end and multiplier list subtract the dilated start from the end. Each backwards residual has at most $4N^3$ possible predecessor and shift pairs. Thus there are at most $(4N^3)^k$ vertex paths. Summing transition bounds over the $n$ endpoints and all multiplier lists bounds survival by
$$
 n(32N^6 n^{-2\delta+7\lambda})^k
 \le 32^k n^{1-7k\lambda}=o(1),
$$
since $k\lambda\ge1/4$. Hence at least one original layout exists.

## 5. Contradiction at a common fixed moment

For Slopes the first coordinate is a sum of $i-1$ elements of $H$ with fixed history coefficients. Lift this linear form on $T^{i-1}$ (singleton at $i=1$) and take its product with $T$ for $-h$ and $Z$ for $r$. For Shifts take $T$ and two copies of the product lift of $Z^2$ for the normalized endpoints in $RR$. Every label thus acts on a common set of size at most $n^{(k+1)J}$ with return fraction at least $n^{-6(k+1)\gamma}$, using $30\gamma$ in the shift case.

Since $6(k+1)\gamma\le36\delta/10^8<3\lambda\rho$, fix a common AC moment so large that
$$
 12(k+1)\gamma+(k+1)J/m <6\lambda\rho.
$$
Only now let $n$ tend to infinity. The lower bound in §1 is strictly above $N^{-2\rho m}$ for large $n$, using $\log N/\log n\to3\lambda$. This contradicts AC for this fixed $B,m$ in either layout. Reducing the positive constant for finitely many smaller cardinalities proves the stated conclusion.
