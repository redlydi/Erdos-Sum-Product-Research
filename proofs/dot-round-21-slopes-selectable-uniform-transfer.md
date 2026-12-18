# Transfer from selectable to all-label-uniform Slopes with arbitrarily small exponent slack

For $0<\rho<1$ suppose at arbitrarily large $N$ some actual Slopes configuration ($N$ rows, $N^2$ points per row) has its literal uniform law $\mu$ satisfy $E_m(\mu)\ge N^{-2\rho m}$ for a single fixed $m$. Along the sequence there is a genuine $M$-by-$M^2$ subconfiguration, with $M\ge cN^{1-\rho}$ independent of the later choice of moment, such that **every** law $\nu$ on it obeys for **all** $k\ge1$
$$
 E_k(\nu)\ge (c_\rho M^{-\rho})^{2k}/(2N^{3m}).
$$
Consequently if the ordinary selectable-law Slopes assertion at exponent $\eta$ holds at arbitrarily large fixed moments for all sufficiently large configurations, and $\eta>\rho$, then the all-label uniform assertion at exponent $\rho$ holds for every fixed moment. No hypothesis about the intercepts or heights is added by extraction. Exact endpoint equality $\eta=\rho$ is not asserted. This is not an unrestricted proof of either version.

**Proof.** Write $u_j=\mu^{*j}$ with $u_0$ the point mass at the identity of the mixed abelian group. Since $\|u_m\|_2=E_m^{1/2}\ge N^{-\rho m}$, some $j<m$ has $\|u_{j+1}\|_2/\|u_j\|_2\ge N^{-\rho}$. Take $f,g$ to be the unit normalizations of $u_j,u_{j+1}$. On averaging over the literal uniform label $l$,
$$
 \mathbb E_l\langle \tau_l f,g\rangle
 =\|u_{j+1}\|_2/\|u_j\|_2\ge N^{-\rho}.
$$
Each summand lies in $[0,1]$. For $t\in[0,1]$ let $d(t)$ be the fraction of all original labels whose individual affinity is at least $t$. By layer cake $\int_0^1 d(t)\,dt\ge N^{-\rho}$. The thresholds with $d(t)<N^{-\rho}/2$ contribute at most $N^{-\rho}/2$ to this integral. Over the other thresholds set $h=\max_t t d(t)^\rho$ (attained for a finite nonempty family of values). Their contribution is at most
$$
 \int_0^1 \min(1,(h/t)^{1/\rho})\,dt\le h/(1-\rho).
$$
Choose a maximizing $t=q$, and put $d=d(q)$. Thus $d\ge N^{-\rho}/2$ and $q\ge(1-\rho)(dN)^{-\rho}/2$. Optimizing this threshold is what avoids a fixed exponent loss.

At least $dN/2$ original rows have $dN^2/2$ such actual points per row, by counting; the others together contribute at most $dN^3/2$. Choose $M=\lfloor dN/4\rfloor\ge dN/8$ for large $N$. Since $M^2\le dN^2/2$, we can retain exactly $M$ rich rows and $M^2$ such points per row without changing their geometric relationships. Each retained point has affinity $\ge q\ge c_\rho M^{-\rho}$, where $c_\rho=(1-\rho)8^{-\rho}/2$.

Take $U=\operatorname{supp}f\cup\operatorname{supp}g$ with $|U|\le2N^{3m}$. For any law $\nu$ on these retained labels let $K$ on $\ell^2(U)$ be the expectation of the group translation restricted to starts and ends in $U$. Then $\langle Kf,g\rangle\ge q$, so $\operatorname{tr}((KK^*)^k)\ge q^{2k}$. Expanding the nonnegative trace counts alternating signed walks of $2k$ independently drawn labels, never leaving $U$ (the intermediate points are summed only over $U$). Closure implies equality of the two $k$-fold aggregates because the group is abelian. Each favorable word has at most $|U|$ starts. Hence the trace is at most $|U|E_k(\nu)$. This proves the claimed finite inequality.

Finally choose any sufficiently large fixed successful moment $k$ for the selectable-law assertion with $2k(\eta-\rho)(1-\rho)>3m$. The lower bound is then strictly larger than $M^{-2\eta k}$ on the unbounded extracted sequence since $M^{2k(\eta-\rho)}/N^{3m}$ tends to infinity. Contradiction. The converse in the easy direction is immediate at the same exponent: a valid uniform law is one available choice.
