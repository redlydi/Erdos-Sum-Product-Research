# Round XV: controlling triple-bin ranks by branch fields and ramification

**PROVEN.** Distinct fixed smooth positive Shifts triple-product bins have at most exponentially many common rational legs in the number of bad primes and certain **class-group**, not Jacobian, ranks. The class fields needed in the first criterion are the individual branch-value fields of degree at most four; there is no pair-specific degree-eight field. A second criterion uses an odd-degree field of degree at most nine and for quartics splitting in a 2-extension needs **no class-group budget at all**. Exceptional partners are included. A single bin with many actual legs of a star and small arithmetic budget gives the desired collision decay at every fixed moment. No assertion that arbitrary bins have small budget or that arbitrary physical stars admit such a bin.

## Arithmetic budgets

Use the notation of [Round XIV](dot-ac-round-14-triple-bin-cross-curves.md): normalized raw legs $a,1+a>0$, smooth bin $z=(P,Q)$, $K=Q-P-1$, and monic squarefree quartic
$$
 f_z(a)=(Ka-a^2-P)^2-4Pa(a+1)^2 .
$$
A leg with a positive rational completion on bin z has $f_z(a)$ square. For distinct smooth bins z,w put $F=\operatorname{lcm}(f_z,f_w)$ monic. Let S consist of 2, the primes in denominators of the coefficients of F, and the primes of nonzero valuation of $\operatorname{disc}F$. Define $\kappa(z)$ as the sum of the 2-ranks of the ordinary ideal class groups of the root fields $\mathbb Q[a]/(b(a))$ over all monic irreducible factors b of $f_z$. Here 2-rank means $\dim_{\mathbb F_2}\mathrm{Cl}(K)[2]$. Let D be the joint splitting field of the two quartics. Choose a Sylow 2-subgroup U of $\operatorname{Gal}(D/\mathbb Q)$ and $K_0=D^U$. Then $[K_0:\mathbb Q]\le9$, since the Galois group embeds in $S_4\times S_4$ and its odd part divides nine. Put
$$
 B(z,w)=1+|S|+\min\{\kappa(z)+\kappa(w),\ \dim_{\mathbb F_2}\mathrm{Cl}(K_0)[2]\}.
$$
For an absolute $C>1$, the number of common rational legs is at most $C^{B(z,w)}$, without any bound on the rational heights or the ranks of the source elliptic curves as extra hypotheses. In particular if both quartic splitting fields have 2-power degree then $K_0=\mathbb Q$ and no class-group term is needed. This includes quartics splitting into rational quadratics and the irreducible dihedral case. The cross discriminant in S matters: the two separate quartic discriminants alone need not detect collisions between their reductions.

## Two elementary 2-descent dimension bounds

Let f be a monic squarefree polynomial of even degree $d=2g+2$ with integral coefficients and unit discriminant away from a finite set S containing 2. Integrality is only outside S. The positive-genus Jacobian J of $y^2=f(a)$ has good reduction away from S by the smooth double-cover model, including its unramified infinity chart. Its 2-torsion is the even subsets of the d branch roots modulo complements; equivalently, writing V for the permutation module of the roots over $\mathbb F_2$ and $V_0$ for the kernel of coordinate sum, $J[2]=V_0/\langle{\bf1}\rangle$. See [Poonen--Schaefer, §6](https://math.mit.edu/~poonen/papers/descent.pdf) for branch-divisor descent. All modules are unramified outside S. Every rational-point Kummer class is also unramified there: over the proper good abelian model a point extends, and its inverse image under [2] is finite étale at odd good primes.

First we show
$$
 \operatorname{rk} J(\mathbb Q)\ \le\ 2+|S|+d(1+|S|)
                    +\sum_{b\mid f\ {\rm irreducible}} d_2\mathrm{Cl}(\mathbb Q[a]/b).
 \tag{1}
$$
In $0\to\mathbb F_2\to V_0\to J[2]\to0$ the obstruction to lifting a Kummer class belongs to $H^2(\mathbb Q,\mathbb F_2)=\mathrm{Br}(\mathbb Q)[2]$. At every finite place outside S it vanishes: the class factors through the unramified quotient since inertia acts trivially and the class is unramified; that quotient is procyclic of cohomological dimension one. By the [global Brauer exact sequence](https://www.jmilne.org/math/CourseNotes/cft.html), the obstruction image has dimension at most $|S|+1$, allowing the real place. If the obstruction vanishes take a continuous $V_0$-cocycle lifting it. At each good prime its inertia lies in the diagonal $\mathbb F_2$, since all modules are unramified and equality of $J[2]$ cocycle classes implies equality on inertia. There are finitely many places of nonzero such inertia. At each, the wild inertia is pro-p for odd p and the tame inertia has a unique nonzero quadratic character. Twist the lift by the global diagonal quadratic character given by the square root of the product of those rational primes. Outside S this character has exactly the required inertia (2 is already in S). The adjusted lift is unramified outside S.

The kernel of $H^1(\mathbb Q,V_0)\to H^1(\mathbb Q,V)$ has dimension at most one by the sequence ending in $V/V_0=\mathbb F_2$. By Shapiro's lemma each orbit of roots in V contributes an ordinary quadratic-character group of its root field T. Local restriction in Shapiro carries an unramified cocycle to characters unramified at every place outside $S_T$, the primes of T above S. Their dimension is at most
$$
 [T:\mathbb Q]+|S_T|+d_2\mathrm{Cl}(T).
$$
Indeed their square classes have even valuations outside $S_T$; taking half the ideal divisor modulo squares yields a class in $\mathrm{Cl}(\mathcal O_{T,S_T})[2]$, with kernel the $S_T$-units modulo squares. The localized class group's 2-rank does not exceed the ordinary one's (a quotient of finite abelian groups); Dirichlet's unit theorem gives the claimed unit bound. Summing the degrees gives d; also $|S_T|\le [T:\mathbb Q]|S|$. Combining the bounds on the obstruction, its kernel, and the permutation classes bounds the dimension of $J(\mathbb Q)/2J(\mathbb Q)$, hence the rank as in (1).

Second, over any number field T where the finite splitting extension of $J[2]$ has 2-power degree, we have
$$
 \operatorname{rk}J(T) \ \le\ 2g\big([T:\mathbb Q]+|S_T|+d_2\mathrm{Cl}(T)\big).
 \tag{2}
$$
In fact each rational-point cocycle together with the $J[2]$ action gives a representation into a semidirect product of two finite 2-groups, unramified off $S_T$. It factors through the maximal pro-2 Galois group unramified off $S_T$ (no condition at infinity). This pro-2 group is topologically generated by at most $[T:\mathbb Q]+|S_T|+d_2\mathrm{Cl}(T)$ elements: its elementary Frattini quotient is dual to its quadratic characters, bounded by the preceding square-class argument; the pro-2 Frattini generation theorem lifts a basis. For a fixed module action a cocycle is determined by its values on these generators, giving (2) by Kummer. This proof works for arbitrary abelian varieties of dimension g with the given 2-division field and good reduction. We need no assumption on class numbers of the entire splitting field.

## Common legs, including exceptional pairs

Let $k=\deg\gcd(f_z,f_w)$, $0\le k\le3$, and set $f=f_zf_w/\gcd(f_z,f_w)^2$. The simultaneous normalized degree-four cover X is geometrically integral of genus $5-k\ge2$ by the Round XIV argument. Its three character quotients are the quartic curves $y^2=f_z$, $y^2=f_w$ and the smooth model $y^2=f$, of genera $1,1,3-k$. Its Jacobian is isogenous over $\mathbb Q$ to the product of their Jacobians (omit the genus-zero factor). Indeed the pullback differentials on the three quotients lie in the three distinct sign characters, and their dimensions add to the genus of X; in characteristic zero the corresponding product of maps on Jacobians is an isogeny. Every one of these polynomials is monic with simple roots included in F, integral with unit discriminant off S (roots are integral there and pairwise differences units). Apply (1) to each positive-genus quotient. All their root fields already occur for z or w; bounded multiplicities are harmless. Alternatively use (2) over $K_0$, since the splitting field D over $K_0$ is a 2-extension. The rank over $\mathbb Q$ is at most the rank after extension. In either argument we get $\operatorname{rk}\operatorname{Jac}(X)(\mathbb Q)=O(B(z,w))$. For $k\le1$ it is enough to use the third quotient of genus 2 or 3 alone, as in Round XIV.

By [Dimitrov--Gao--Habegger, Theorem 1.1](https://annals.math.princeton.edu/2021/194-1/p04) rational points of X number at most $C^{1+\operatorname{rk}\operatorname{Jac}(X)(\mathbb Q)}$ with absolute C here since the possible genera are 2 through 5. All but at most k common legs lift rationally to X: away from shared roots the geometric affine fiber-product model is smooth, and square roots on both individual covers are rational. Adding those omitted values proves the assertion. Neither known class-group results nor these rank estimates bound B for all possible physical bin pairs.

For any family of bins on an M-element alphabet for which $B(z,w)\le u$ for all pairs, put $L=C^u$. If $T_z$ counts the ordered triples belonging to z, the incidence proof in Round XIV now gives, **without exceptional-pair coloring**,
$$
               \sum_z T_z^2 \le 4\sqrt{ML}\,M^3+8M^2 .
$$
Indeed every pair of leg lists overlaps in ≤L, a list of first legs has at least $T_z/2$ elements, and a subfamily of K lists with total incidence I satisfies $I\le M+K\sqrt{ML}$ by incidence Cauchy. Lists of size at least $2\sqrt{ML}$ thus have total incidence ≤2M, and on smaller lists $T_z\le4\sqrt{ML}$. Singular singleton bins can be reinserted at additional cost ≤M. This third-moment estimate is not by itself a large-moment AC result.

## One rich bin on an actual star gives every fixed moment

For a single z define $B(z)$ with F replaced by $f_z$ and the minimum of $\kappa(z)$ and the 2-class rank of its own splitting field's Sylow-fixed odd subfield (now degree ≤3). The two descent bounds give $\operatorname{rk}E_z(\mathbb Q)=O(B(z))$ for the smooth elliptic quartic model (it has rational points at infinity). Suppose R distinct actual edges on a left or right star of a single physical shift have their parameters a in this bin's set of rational first legs. Rational completions on the bin suffice; they need not be star edges. After flipping shores for a negative shift, the fixed shore's normalized scalar is a constant multiple of a or of $1+a$, a degree-two function on the elliptic quartic. Therefore the [single-class elliptic counting theorem](dot-ac-round-14-mixed-elliptic-star-classes.md) gives for the uniform law on the actual R edges
$$
              E_m \le C_m^{1+B(z)}R^{-m}.
$$
A normalized joint collision implies a collision of that scalar, so no opposite-center correction is assumed. Consequently $R\ge N^{2\rho+\epsilon}$ under all-law failure requires $B(z)\ge c_{m,\epsilon}\log N$ for all sufficiently large N. This is a true arbitrary-fixed-moment implication, not an iteration of the third energy estimate. There is no proof that an arbitrary physical configuration must have a sufficiently rich bin of low arithmetic cost.
