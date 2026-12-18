# Affine Collision for the two original layouts

**Status.** Paper deduction under the auxiliary results in [the dependency map](final-dependency-map.md). The scope is the [original test](affine-collision-test.md), including the ability to put weight on a subfamily.

For every fixed integer $B\ge1$ and **every** fixed integer $m\ge1$, for all sufficiently large $N$ depending only on $B,m$, each physical layout below admits an iid law with joint $m:m$ collision probability strictly below $N^{-2\rho m}$, $\rho=1/300000$. Coordinates and gauges are rational with no height bound.

* Slopes has $N$ distinct positive $r$, $N^2$ pairs per line $y=rx+t_r$ and separate global distinctness of both point coordinates. The group label is $(x,y,r)$ with two sums and one product. Use the uniform physical law by [the spectral argument](final-unrestricted-rational-slopes.md).
* Shifts has $N$ distinct nonzero $h$, $bN^2$ pairs per shift, $1\le b\le N^B$, $y=x+h$, with all endpoints distinct and positive. The assigned gauge at each endpoint is one of $b$ positive rational values, as in the original covering by dilates. The group label is $(h,x/c_{j(x)},y/c_{j(y)})$ with one sum and two products. Use the uniform law on **any one** shift row. Its additive condition is automatic. The proof follows.

## Physical Shifts without importing a fixed-difference estimate

We give a shorter proof at the needed threshold using the physical walk of [DOT-1 XXVII](https://github.com/redlydi/Erdos-Sum-Product-Research/blob/71eacbed46bcfa65181f1f30ee3bfdaaba9d90b1/proofs/dot-round-27-shifts-weighted-physical-restriction.md). This bypasses the weighted unit-equation restriction theorem. Only the following single-block case of [Qiu v1](https://doi.org/10.5281/zenodo.25202122), Prop. 7.1, is used. It assumes the truncated height inequality V.

For fixed $t,K,J,\zeta>0$ with integral $t$, let a random positive rational vector $g$ of length $t$ have support size at most $N^K$. Suppose each coordinate moves a fraction at least $N^{-\theta}$ of the same finite positive rational set $Z$ back into it by multiplication, $|Z|\le N^J$. For a fixed list $U$ of Laurent monomials in $g$ satisfying one nondegenerate equation $\sum a_i U_i=1$ with fixed nonzero rational coefficients, its entropy in bits is at most $(2t\theta+\zeta)\log_2 N$ for sufficiently large $N$. The exponents and list length are fixed, the estimate is uniform in coefficients. Nondegeneracy excludes a nonempty proper vanishing subsum including the term $-1$. We use normalizing multipliers equal to one.

Suppose the specified row law fails, so the two-product collision is at least $N^{-2\rho m}$. Apply the norm-ratio argument of §1 of the Slopes proof in the two multiplicative coordinates. It uses only an iid probability measure, so repeated numerical labels count at full physical multiplicity. For clarity, successive normalized convolution powers give nonnegative unit vectors $f,g$ with average translation correlation at least $p=N^{-\rho}$. At least $p/2$ of the physical edges have correlation at least $p/2$. For both their coordinates the average law $(f^2+g^2)/2$ projects to an overlap at least $p^2/16$. The supports before projection have size at most $2N^{(B+2)m}$. Rounding to denominator $\lceil 2N^{(B+2)m+2}\rceil$ and lifting as in that proof gives two polynomial-size sets with overlap at least $N^{-\theta}$ for $\theta=1/100000>2\rho$. Take the product multiset of one member of each and lift by powers of a large base. A move in either factor, keeping the other fixed, witnesses the same fraction on this one set $Z$, with $J=4(B+2)(m+1)$ sufficient.

Make a bipartite multigraph on the two copies of the gauge names using these good physical edges. If their count is $s$, delete vertices of current degree below $s/(4b)$, losing at most $s/2$ edges. Start at a fixed remaining left vertex. Walk $q=B+2$ steps, alternating from left to right and back. In traversal order let $u_i,v_i$ be the two normalized endpoint values and $\epsilon_i=(-1)^{i+1}$. If $C_i$ denotes the gauge at the current vertex divided by $h$, then
$$
 C_i=(u_i C_{i-1}+\epsilon_i)/v_i .
$$
This holds for either sign of $h$. Expand recursively as a sum, starting with the nonzero term $C_0$. Maintain no nonempty zero subsum. A new zero subsum must use the new term, so it prescribes $u_i=-\epsilon_i/S$ for a nonempty sum $S$ of the preceding terms. There are at most $2^i$ exclusions, each removing at most one edge at this named vertex by distinct raw endpoints. Thus at least $N^{2-\rho}/16$ choices remain at each step for large $N$.

Choose a common terminal vertex retaining at least
$$
 M\ge b^{-1}(N^{2-\rho}/16)^q
$$
walks, and call its scaled gauge $D$. Sample uniformly on these walks. Use the vector of the $2q$ traversed endpoint values as $g$, with support size at most $N^{(B+2)q}$. Take monomials
$$
 a=\prod_i u_i/v_i,\qquad f_i=v_i^{-1}\prod_{j>i}u_j/v_j .
$$
They satisfy $(C_0/D)a+\sum_i(\epsilon_i/D)f_i=1$. The maintained condition also precludes any proper zero block containing $-1$, by complementation. The tuple decodes the walk: $u_1=a/f_1$, then $u_i=v_{i-1}f_{i-1}/f_i$ for $i>1$. At the known vertex each $u_i$ determines the physical edge and its arrival value. No separate independence of names or parallel edges is needed.

Consequently $\log_2 M\le(4q\theta+1)\log_2 N$ by the auxiliary entropy bound with $\zeta=1$. This contradicts $(2-\rho)q-B>4q\theta+1$ for large $N$. This proves the claimed Shifts law. Taking the maximum of the two uniform thresholds works for the very same $m$. No conclusion about a stronger weighted norm is required for AC.
