# Sharp order for the deficit in dense multiplicative lattice products

**PROVEN.** This note compares with [Lemley and Chew, arXiv:2610.26737, Theorem 3.1](https://arxiv.org/html/2610.26737#S3), whose hypotheses include an exponent box. We give a sharper rate, an example matching that rate and a version without a box. The proof uses the ratio-list part of [the collision theorem](collisions.md) over [number fields](fields.md). It does not need the estimate for products of cells. Priority beyond the specific comparison is unverified.

## Statement

Let $F$ be a number field of degree $D$ and $\Gamma\le F^\times$ of rank $\rho\ge1$. Let $G\subseteq\Gamma$ be finite nonempty and $P\subset F$ finite, with $P^*=P\setminus\{0\}\ne\varnothing$. Define
$$
 A=PG,\quad n=|A|,\quad L=\max(1,\max_{p,p'\in P^*}h(p/p')),\qquad
 \Delta_k(A)=\binom{n+k-1}{k}-|kA|.
$$
For each fixed $k\ge2$,

$$
 \frac{\Delta_k(A)}{n^k}\le\frac{B_k(A)}{n^k}
 \ll_{k,D,\rho}\frac{(1+L)^\rho}{|G|}.
 \tag{1}
$$

In fact only the bound $|G|\ge c_G Y^\rho$ and $L\le1+C_h\log Y$ are needed for
$$
 \frac{|kA|}{n^k}=\frac1{k!}+O_{k,D,\rho,c_G,C_h}\left((\log Y/Y)^\rho\right)
 \quad (Y\ge2),
 \tag{2}
$$
where the error means a constant times $(\log Y/Y)^\rho$. There is no upper bound required on the exponents. For $k=2$ Lemley–Chew give an error $O((\log Y)^{3\rho+4}/Y)$ with their box hypothesis. The estimate here improves the logarithm for rank one and the power of $Y$ for higher ranks. For every fixed $\rho$ and $k$ the order in (2) is attained within the original box hypotheses by **positive integers**.

## Proof of the upper bound

For any finite set the deficit and the number of bad ordered tuples satisfy
$$
 \Delta_k\le B_k\le 2k!\Delta_k .
$$
A sum with $m\ge2$ distinct multiset representations contributes $m-1$ to the deficit and between $m$ and $k!m$ bad ordered tuples. Thus it suffices to work first with $A^*=P^*G$. Adding zero can raise the deficit by at most $\binom{n+k-2}{k-1}=O_k(n^{k-1})$, and $n\ge |G|$.

We use the bound
$$
 |\{\gamma\in\Gamma:h(\gamma)\le R\}|\ll_{D,\rho}(1+R)^\rho. \tag{3}
$$
Here are details on uniformity. There are finitely many nonzero algebraic numbers of degree at most $D$ and height at most $1$, by Northcott's theorem. Alternatively the primitive integer minimal polynomial of degree $d$ with positive leading coefficient $a$ satisfies $a\prod_i\max(1,|\alpha_i|)=\exp(dh(\alpha))$, so each coefficient is bounded by $2^D e^D$. The identity follows by using the product formula for $a$ and multiplicativity of the nonarchimedean polynomial maximum norm on the factorization into linear factors (after normalization, nonzero reductions have nonzero product). Height zero implies torsion, since all powers then have height zero and bounded degree. It follows that non-torsion heights are bounded below by a positive constant depending only on $D$, and the torsion subgroup has bounded order. In the log-vector space of [fields.md](fields.md) distinct vectors of group elements are therefore separated by a fixed positive distance depending only on $D$. They lie in dimension at most $\rho$. Packing in radius $2R$ and allowing the bounded torsion multiplicity gives (3).

For a subset $X\subseteq A^*$ with $h(x/x')\le R$ for every $x,x'\in X$, choose one representation $x=p_xg_x$ per element. Map
$$
 (x,g)\longmapsto (a,\gamma)=(p_xg,g/g_x),\qquad (x,g)\in X\times G .
$$
This is injective, since $x=a/\gamma$ recovers the first argument and then $g=\gamma g_x$. For fixed $a\in A^*$ any two resulting shifts $\gamma,\gamma'$ have $\gamma/\gamma'=x'/x\in\Gamma$ of height at most $R$. By (3) there are $O_{D,\rho}((1+R)^\rho)$ choices. Consequently
$$
 |X|\,|G|\ll_{D,\rho}|A^*|(1+R)^\rho. \tag{4}
$$
No uniqueness is assumed for representations in $P^*G$.

Divide $A^*$ by any fixed member of $P^*$. Its coefficients now have height at most $L$. By Step 1 of the collision theorem every bad tuple in $(A^*)^k$ has two distinct positions $i,j$ with $h(a_i/(t a_j))\le C'_kL$ for a member of a list of size $\exp(O_k(1+\rho))$. For each choice of $i,j,t$ and of the other $k-1$ entries, all possible $a_i$ form a set of height diameter at most $2C'_kL$. Apply (4) and sum. This proves (1), including zero by the preceding deficit argument, and (2) follows by expanding the binomial coefficient.

The same counting works with any subset of the nonzero model in which each element $x$ has at least $d$ distinct neighbors $a$ in the subset satisfying $a/x\in\Gamma$. In (4) count $(x,a)\mapsto(a,a/x)$ and replace $|G|$ by $d$. No exponent distribution is required.

## Matching lower example

Take integer $Y$ tending to infinity. Fix distinct primes $\ell_1,\dots,\ell_\rho$, put $Q=\prod_i\ell_i$ and take
$$
 P=[1,Y]\cap\mathbb Z,\qquad
 G=\{g_e=\prod_i\ell_i^{e_i}: e\in\{0,\dots,Y-1\}^\rho\}.
$$
The rank is $\rho$, the ratio heights in $P$ are at most $\log Y$, and the exponent box is full. We have $n\asymp_\rho Y^{\rho+1}$ when using the first $\rho$ primes, by restricting to coefficients coprime to $Q$ to obtain unique encodings.

Choose exponents $e$ with each coordinate between $Y/4$ and $Y/2$, and $e'=e+v$ with each coordinate of $v$ an integer between $1$ and $\lfloor\log Y/(2\log Q)\rfloor$. For large $Y$ both belong to the box, and $b=g_{e'}/g_e$ is an integer with $1<b\le\sqrt Y$. Take $p,p'$ in $[Y/4,Y/2]$ integral and coprime to $Q$. Each has $\gg_\rho Y$ choices by periodicity. Then
$$
 p g_e+p'g_{e'}=(p+b)g_e+(p'-1)g_{e'}.
$$
Both new coefficients belong to $P$. The first term changed and the new second term is divisible by $b g_e$, while the original first term is not. Hence the multisets differ. Unique encoding of the original terms shows that at least
$$
 \gg_\rho Y^{\rho+2}(\log Y)^\rho
 \gg_\rho n^2(\log Y/Y)^\rho
$$
distinct ordered pairs are bad. Appending any $k-2$ entries preserves multiset inequality, so $B_k\ge n^{k-2}B_2$. The lower bound on $\Delta_k$ follows from $B_k\le 2k!\Delta_k$. Finally $1/n=o((\log Y/Y)^\rho)$ here, so the normalized deficit dominates the binomial correction in (2). This proves sharpness of the rate.
