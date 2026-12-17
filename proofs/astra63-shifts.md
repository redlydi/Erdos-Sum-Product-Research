# Shifts — synchronizing unrelated local multiplicative groups

This is a fixed-moment sufficient condition for [rational AC](affine-collision-test.md), together with a necessary geometric condition for failure. This argument alone does not treat unrestricted Shifts. Throughout, $\rho=1/300000$. The proof uses the actual endpoint graph and product collisions. No overlap set or common valuation projection is assumed.

## 1. An inverse lemma for heterogeneous low-dimensional pieces

Let a random vector $Z$ in a finite-dimensional rational vector space have an auxiliary finite index $I$. Conditional on $I=i$ of positive probability, $Z$ lies in $t_i+W_i$ with $\dim W_i\le r$. Allow overlapping pieces, arbitrary offsets, unequal masses and arbitrary conditional laws with finite support. Define

$$
 A_d=\max_{\dim W\le d}\ \sum_i \Pr[I=i]\max_z\Pr[Z\in z+W\mid I=i].
$$

The maximum exists because only finitely many containment patterns on the support can occur. For $2m$ independent copies and any fixed nonzero rational coefficients $\sigma_j$,

$$
 \Pr\left[\sum_{j=1}^{2m}\sigma_j Z_j=0\right]
 \ \le\ \prod_{j=1}^{2m} A_{(j-1)r}
 \ \le\ A_{(2m-1)r}^{\,2m}. \tag{1}
$$

**Proof.** Condition on the indices $(i_1,\ldots,i_{2m})$. Put $V_{<j}=\sum_{\ell<j} W_{i_\ell}$. The equality forces all the events

$$
 \sigma_j Z_j+\sum_{\ell>j}\sigma_\ell Z_\ell+
                 \sum_{\ell<j}\sigma_\ell t_{i_\ell}\in V_{<j}.
$$

Reveal $Z_j$ in decreasing order of $j$. When the $j$th event is tested, later values are fixed and earlier indices have already been fixed, so the test is membership of $Z_j$ in a prescribed translate of $V_{<j}$. Its conditional probability is at most $c(i_j,V_{<j})=\max_z\Pr[Z\in z+V_{<j}\mid I=i_j]$. The event tests with larger indices involve only later values and the fixed indices. Conditional independence gives the upper bound $\prod_j c(i_j,V_{<j})$. Now integrate over indices, eliminating $i_{2m}$ first and proceeding downwards. Each elimination contributes at most $A_{(j-1)r}$ because $V_{<j}$ depends only on earlier indices. This proves (1).

In particular, probability at least $N^{-2\rho m}$ forces a **single** subspace $W$ of dimension at most $(2m-1)r$ and one translate per piece capturing mass at least $N^{-\rho}$. The dimension bound comes from a sum of earlier spaces. No enumeration of their possible names enters the estimate.

## 2. A Shifts consequence

Fix the integer parameters $B,m\ge1$, and $\delta>2\rho$. There is a constant $c=c(B,m,\delta)>0$ with the following property for all sufficiently large $N$. Use the exact Shifts hypotheses of AC, and fix any one shift $h\ne0$. Let $M>0$ edges be selected from that shift.

Split the center-side vertices by arbitrary partitions of their selected incident edges, independently on both sides. Count only occupied split vertices and denote their total number by $V$. At each split vertex suppose the raw endpoints have prime valuation vectors in a translate of **its own** rational subspace of dimension at most $r=\lfloor c\log N\rfloor$. Equivalently, their ratios at that vertex generate a multiplicative group of rank at most $r$. Assume

$$
 M/V\ \ge\ N^\delta . \tag{2}
$$

Then the original configuration satisfies AC at $m$. No restriction is imposed on the rank of the sum of all the local subspaces, on how many different subspaces occur, or on coefficient heights.

**Proof.** Suppose every law on the labels has collision probability at least $N^{-2\rho m}$. Take the uniform law on the $M$ raw edges, pushing it to the original labels, merging probabilities when labels coincide. With the left split vertex as index, use $Z=v(x/c_{j(x)})$ in (1), where $v$ is the prime valuation vector. This is just a translation of the raw valuation vector by a fixed offset within each piece. Only finitely many prime coordinates are involved. Collision in all coordinates implies the equality of the two left valuation sums, so its probability gives a lower bound for the left-only collision probability. Thus (1) captures at least $MN^{-\rho}$ edges in translates of one $W_L$, with one translate per left split vertex. Retain them.

Now use a **new** uniform law on these surviving edges, with the right split vertex as index and $Z=v(y/c_{j(y)})$. The failure assumption applies again. Retain at least $MN^{-2\rho}$ original edges, this time in translates of one $W_R$ at the right vertices, without losing the left condition. All junction ratios on this graph have valuations in $W_L+W_R$, of dimension at most $2(2m-1)r$. Indeed both the covering factor and the chosen affine offset cancel at a junction. The group $\Gamma$ of positive rationals with valuations in this sum has rank at most that dimension, by unique factorization. The two successive laws each use independent draws with one distribution, as AC requires.

For completeness, here is the walk contradiction. Delete vertices of degree below $d=N^{\delta-2\rho}/2$ until none remain. Fewer than or at most $Vd\le MN^{-2\rho}/2$ edges are lost, so the remaining graph is nonempty. Choose a fixed integer $\ell$ with $(\delta-2\rho)\ell>B+2$. Start at a fixed oriented surviving edge from left to right with raw arrival $w_1$. Continue for $\ell$ junctions, at each step with departure-to-arrival ratio $q_i\in\Gamma$. Thus $w_{i+1}=q_iw_i+(-1)^i h$. Distinct outgoing edges give distinct ratios, since all raw endpoints are disjoint.

Keep the expanded expression for each arrival free of nonempty zero subsums. This holds for $w_1>0$. Multiplying all old terms by $q_i$ preserves it, and appending the constant rules out at most $2^i$ ratios, one per old nonempty subsum. For large $N$ we retain at least $(d/2)^\ell$ walks. Put $P_j=q_j\cdots q_\ell$ and $P_{\ell+1}=1$. On fixing the terminal oriented edge (its orientation is determined by parity), each walk yields

$$
 w_1P_1+\sum_{j=2}^{\ell+1}(-1)^{j-1}hP_j-w_{\ell+1}=0 .
$$

There is no proper nonempty zero subsum, by construction and complementation. Move the final constant $(-1)^\ell h$ to the right and divide by its negative. This is a nondegenerate equation with $\ell+1$ nonzero coefficients fixed by the two edges and $h$, unknowns $(P_1,\ldots,P_\ell,1)$ in a multiplicative group of rank at most $2\ell(2m-1)r$. By [Evertse–Schlickewei–Schmidt, Theorem 1.1](https://arxiv.org/abs/math/0409604), at most

$$
 \exp\big(C_\ell(2\ell(2m-1)r+1)\big),\qquad C_\ell=(6(\ell+1))^{3(\ell+1)}
$$

tuples are possible. Each tuple recovers the ratios $q_i=P_i/P_{i+1}$, and the walk from its first edge by distinctness. There are at most $bN^2\le N^{B+2}$ terminal edges. Consequently

$$
 4^{-\ell}N^{(\delta-2\rho)\ell}
 \le N^{B+2}\exp\big(C_\ell(2\ell(2m-1)r+1)\big).
$$

Choose $c>0$ so $2C_\ell\ell(2m-1)c<(\delta-2\rho)\ell-(B+2)$. This contradicts the inequality for large $N$. In fact, the two uniform-law tests above suffice, since failure of both would produce this same contradiction.

## 3. Local sparse descriptions can use incompatible bases

For fixed $\varepsilon,\gamma\ge0$ with $\varepsilon+\gamma<2-4\rho$, suppose at a fixed shift we have $M\ge bN^{2-\varepsilon}$ selected edges. At each center-side vertex partition the selected endpoints into at most $N^\gamma$ classes. In **each** class permit a separate rational basis of the valuation space and an arbitrary offset. Suppose each raw endpoint valuation in its class, after subtracting that offset, has support size at most $s\le c'\log N$ in that class's basis. The supports may vary within a class. Then for small enough $c'=c'(B,m,\varepsilon,\gamma)>0$ AC holds.

Indeed choose $2\rho<a<2-\varepsilon-\gamma-2\rho$ and $2\rho<\delta<2-\varepsilon-\gamma-a$. If in any one class there are at least $N^a$ distinct supports, select one edge per support **from that class only**. Equal-length collisions cancel the fixed offset and covering index, so [the sparse count, §2](affine-energy-sparse.md) in that basis gives energy at most $(2^{2m}+1)^{2ms}N^{-am}$. Choose $2c'\log(2^{2m}+1)<a-2\rho$. Otherwise split further by those supports. Now $V\le 2bN^{\gamma+a}$ and every split vertex has affine rank at most $s$. Thus $M/V\ge N^\delta$ eventually. Reduce $c'$ if necessary to apply §2. No pooling of distinct valuation projections was used.

In particular, the local sparse-anchor hypothesis with a single common rational basis and $\varepsilon+\gamma<2-8\rho$ from [Dot, §1](https://github.com/redlydi/Erdos-Sum-Product-Research/blob/f6b6376deae569b1106c947d1b8ba06fdfe693e6/proofs/dot-ac-local-sparse-prime-sets.md) is covered, with greater slack. The present argument does not require counting support words along the walk.

## 4. What failure would have to look like

At **each** fixed shift and for every fixed $\delta>2\rho$, remove, at each center-side vertex, as many disjoint subsets of size at least $N^\delta$ and affine rank at most $\lfloor c\log N\rfloor$ as possible. Take any such maximal deletion independently on the two sides. The edges whose endpoints were both removed number at most $2bN^{2-\delta+\delta'}$ for any fixed $2\rho<\delta'<\delta$ with $c=c(B,m,\delta')$ chosen in §2. In fact there were at most $2bN^{2-\delta}$ deleted pieces in total. Restrict each to the doubly removed edges and apply the contrapositive of (2) at $\delta'$.

Thus failure forces nearly every edge to retain at least one endpoint in an undeleted residue in which *no* such large low-rank piece exists. This is a necessary local nonconcentration statement. It does not show existence of the pieces from high collision energy alone. Scalar cubes give a warning: any affine $r$-flat contains at most $2^r$ vertices of a binary cube (choose $r$ separating coordinate rows), although the entire cube has only $(m+1)^d$ distinct $m$-sums in dimension $d$. Ruling out a graph with these nonconcentrated residues at one or both ends, while using $y=x+h$, remains an additional arithmetic problem.
