# Slopes XXV: robust bottom spectrum on one original positive terminal

**Proved inverse under uniform failure, not unrestricted AC.** This is about the entire true, ordered, positive word fiber at a *single* typical three-coordinate terminal. No signed representations or artificial address relations are substituted. The dimension bound is stable even if an adversary first deletes arbitrary words inside that terminal. It controls all approximate additive observables on the surviving fiber, not just the two plane coordinates and the prime valuations.

Write $n=N^3$ for the number of records, $U$ for the true uniform law, $p_j=U^{*j}$ on the mixed group, $e_j=\sum_t p_j(t)^2$ and $\rho=1/300000$. Suppose $e_m\ge N^{-2\rho m}$, $m\ge4$ fixed. The following holds directly at $j=m$ (and also at any $3\le j\le m$ with the exact ratio below). Sample $t$ with its original $j$-collision probability $p_j(t)^2/e_j$, and let $P_t$ be the original conditional law of the positive ordered $j$-word with sum $t$. Records on an edge may repeat.

### A terminal statistic and an adversarial pruning lemma

Set
\[
  \Xi_t=n^2\sum_{u,v}P_t(Z_1=u,Z_2=v)^2 .
\]
Then the exact identities
\[
 \mathbb E_t\Xi_t=\frac{e_{j-2}}{e_j},\qquad
 \mathbb E_t\, n\sum_u P_t(Z_1=u)^2=\frac{e_{j-1}}{e_j}
 \tag{1}
\]
follow by substituting $P_t(Z_1=u,Z_2=v)=n^{-2}p_{j-2}(t-u-v)/p_j(t)$ and summing $t,u,v$ (and similarly with one slot). Omitting $p_j(t)=0$ costs nothing because then all its nonnegative completion terms are zero. Hölder gives that $\log(e_{i-1}/e_i)$ is nonincreasing, with sum up to $m$ at most $2\rho m\log N$. In particular at $j=m$, $e_{m-2}/e_m\le N^{4\rho}$ by the average of the last two increments (and $e_{m-1}/e_m\le N^{2\rho}$). For $1-o(1)$ of this original **terminal** law, both statistics are at most $\log N$ times their respective means.

Fix such a terminal, and grant an adversary any symmetric retention weight $0\le w\le1$ on its ordered words of $P_t$-mass $\beta>0$. It can depend on the complete true word and the terminal. An unsymmetric deletion can instead be symmetrized if one tests permutation-invariant relations. From $wP_t$ repeatedly remove any record with positive remaining one-slot mass less than $\beta\lambda/n$, deleting all incident words, where $0<j\lambda<1$. After finitely many steps the surviving unnormalized mass $B$ is at least $\beta(1-j\lambda)$: by exchangeability each removed record costs at most $j\beta\lambda/n$, and there are at most $n$ records. The normalized surviving law $P$ is exchangeable, still has the same positive terminal, and every record in its support has marginal $\mu(u)\ge\beta\lambda/(n B)\ge\lambda/n$. Its ordered sibling law $L(u,v)=P(Z_1=u,Z_2=v)$ satisfies $L\le P_t^{(2)}/B$ coefficientwise. The prior factor $B$ cancels when using the sharper marginal floor. Consequently
\[
 \sum_{u,v:\mu(u)\mu(v)>0}\frac{L(u,v)^2}{\mu(u)\mu(v)}
       \ \le\ \frac{\Xi_t}{\beta^2\lambda^2}.                 \tag{2}
\]
This construction and bound hold *for every* choice of deletion at the same good $t$; there is no union bound over adversaries. For orientation, if $w=1$ the result holds on $1-o(1)$ of conditional words by taking $\lambda=1/(j\log N)$. Then (1) also implies that the surviving marginal uses at least $N^{3-2\rho-o(1)}$ original physical records at $j=m$ by Cauchy. For general $w$ the analogous support lower bound is $B^2n/(n\sum(P_t^{(1)})^2)$.

### The observable space of this actual fiber

On $L^2(\mu)$ let $(Kf)(u)=\mathbb E_P[f(Z_2)\mid Z_1=u]$. It is a reversible self-adjoint Markov operator. For every centered complex observable $f$ on these physical records,
\[
 \operatorname{Var}_P\!\left[\sum_{i=1}^j f(Z_i)\right]
 =j\|f\|_{L^2(\mu)}^2+j(j-1)\langle f,Kf\rangle_\mu .
 \tag{3}
\]
In particular $K\ge-1/(j-1)$, and the space of centered observables whose $j$-word sum is constant on every surviving word is *exactly* its bottom eigenspace at $-1/(j-1)$ (possibly absent). The exact statement follows by nonnegativity in (3); under the centering the constant is zero. This includes arbitrary rational relabelings preserving these positive-sum relations, row-constant homomorphism features of the actual slope products, and both actual coordinates.

More generally for $0\le\eta<1$, consider ANY linear space of centered functions on which
$\operatorname{Var}_P(\sum_i f(Z_i))\le\eta j\operatorname{Var}_\mu(f)$ for every member. Its dimension satisfies
\[
 \boxed{\quad \dim\le \frac{(j-1)^2}{(1-\eta)^2}
        \left(\frac{\Xi_t}{\beta^2\lambda^2}-1\right).\quad}     \tag{4}
\]
Indeed (2) bounds the squared Hilbert-Schmidt norm of $K$ in the $\mu$-weighted basis. Remove the eigenvalue $1$ of the constant function. The min-max principle on the centered subspace and (3) force at least the claimed space dimension many eigenvalues at most $-(1-\eta)/(j-1)$, each paying that squared amount. Equivalently a $d$-member centered orthonormal family satisfies the robust trace bound
\[
 {1\over d}\sum_{\ell=1}^d
  \operatorname{Var}_P\!\left[\sum_i f_\ell(Z_i)\right]
 \ \ge j\left[1-(j-1)\sqrt{(\Xi_t/(\beta^2\lambda^2)-1)/d}\right] ,
\]
by Hilbert-Schmidt Cauchy. At the original $j=m$, for $\beta=N^{-o(1)}$, $\lambda=1/(m\log N)$ and fixed $\eta<1$ the dimension in (4) is at most $N^{4\rho+o(1)}$. If the actual terminal statistic or last-moment growth is smaller use (1)–(4) without the worst-case exponent.

**A weighted versus unweighted distinction.** A fiber that merely has many disjoint positive representations can have one independent sum-preserving scalar parameter per private block; this proof instead uses the original terminal pair-square mass and the entire weighted sibling operator. Before pruning, rare components with extremely small marginals can give arbitrarily many negative eigenvalues without carrying appreciable conditional mass. Deleting or forgetting such labels without recomputing the sibling law would not justify (4). The core may depend on the deletion. The positive estimate constrains all surviving observables but its dimension allowance is still a small power of $N$, not a universal bound or an arithmetic contradiction.