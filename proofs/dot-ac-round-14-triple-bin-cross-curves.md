# Round XIV: intersections of distinct triple-product Shifts bins

**PROVEN.** Distinct fixed smooth positive triple-product bins have only finitely many common rational legs, even when both elliptic source curves have positive rank. Moreover every one of these bins has at most 24 partners for which the hyperelliptic cross-product curve has genus below two. For all other partners *only the occupied rank on that third curve's Jacobian*, not the ranks of the two elliptic curves, controls their common legs. There is a conditional, finite third-energy estimate for an arbitrary family of such bins. These facts do not establish original all-moment AC.

## The branch configurations

Write z=(P,Q) for the raw bin abc=P, (1+a)(1+b)(1+c)=Q with positive rationals. A positive physical shift h is reduced to this form by taking a=x/h, and a negative one by swapping shores first. Set K=Q-P-1. The curve of first legs is the double cover
\[
 y^2=f_z(a)=(Ka-a^2-P)^2-4Pa(a+1)^2 .
\]
Indeed bc=P/a and b+c=(Ka-a²-P)/(a(a+1)); one rational triple gives the indicated square by multiplying (b-c)² by a²(a+1)². Hence for any fixed first leg a there are at most two ordered completions, independently of any restriction to a particular finite alphabet.

For actual positive bins the quartic is smooth unless the entire bin is the unique all-equal triple. The leading coefficient is 1, and its values at 0 and -1 are P² and Q² respectively. Each finite root a thus corresponds to a repeated leg u=b=c, with P=a u² and Q=(1+a)(1+u)². Locally choose the two analytic branches u=±sqrt(P/a); the two functions (1+a)(1+u)² have distinct values there since a is not -1 and u is nonzero. The polynomial f_z(a) is precisely a² times the product of Q minus these two values (as is seen from their sum and product or the discriminant). So at an individual root multiplicity greater than one is equivalent to zero derivative of (1+a)(1+u(a))². Its derivative is (1+u)(1-u/a), and u=-1 is impossible. A repeated root gives P=a³, Q=(1+a)³. For P>0, write p=P^{1/3}>0. If a=p omega is a non-real cube root, reality of Q forces p=1 by the imaginary part of 3(a+a²), and then Q=-1, excluded. The real case Q=(1+p)³ is attained only by a=b=c=p: at fixed product P, a+b+c>=3p and ab+bc+ca>=3p², with equality only there. Conversely those unique bins pose no energy difficulty.

In the following take smooth bins and their four distinct branch values over the algebraic closure, none at infinity. Two distinct positive bins have distinct monic quartics: recover P from f(0)=P², and K from the cubic coefficient -2K-4P.

**Exceptional overlap lemma.** Fix two distinct complex numbers alpha,beta, neither 0 nor -1. At most four positive bins have both as branch values. Indeed
\[
 P=\alpha u^2=\beta v^2,\qquad
 Q=(1+\alpha)(1+u)^2=(1+\beta)(1+v)^2 .
\]
Thus v=su, 1+v=t(1+u) for a choice of one of each of the two square roots of alpha/beta and (1+alpha)/(1+beta). Each choice fixes u unless s=t, in which case there is no solution (s=t=1 would give alpha=beta). It then fixes P,Q. Taking the six pairs of roots of one bin shows it has at most 24 other bins sharing at least two branch values. No rank, height, or restriction on the number of bins is needed.

## Common legs and the third Jacobian

For two distinct smooth bins z,w write k for the number of common branch values, so 0<=k<=3. Over the algebraic closure of Q, f_z and f_w have distinct nonzero square classes in the rational function field, since both are squarefree and monic with distinct root sets. The connected normalized simultaneous double cover with function field Q(a)(sqrt(f_z),sqrt(f_w)) is thus a geometrically integral degree-four cover. There are 8-k branch values, each of geometric ramification index 2: even at a shared simple root the two functions differ locally by a unit with a square root in the completed field over the algebraic closure. Infinity is unramified. Riemann--Hurwitz gives genus 5-k>=2. Except possibly at the at most k shared roots (where normalizing a singular rational affine point need not give a rational lift), a common rational first leg lifts to a rational point of the smooth cover using both rational square roots. By [Faltings's finiteness theorem, recalled in DGH](https://annals.math.princeton.edu/2021/194-1/p04), every two distinct *fixed* smooth bins have only finitely many common rational legs. This is a fixed-pair conclusion, not an absolute cardinality bound.

There is a stronger uniform quantitative statement for all but the at most 24 exceptional partners per bin. For k<=1 let D=gcd(f_z,f_w) monic over Q. The curve
\[
        H_{zw}:\quad Y^2=f_z(a)f_w(a)/D(a)^2
\]
is smooth on projective normalization and has genus 3-k, equal to 2 or 3. Every non-shared-root common rational leg gives a rational point by multiplying the two square roots and dividing by D(a). For a selected finite set of such legs choose one point per leg, choose a base point among them, and let r_{zw} be the rank of the subgroup of the Jacobian generated by the differences of these chosen points. A set of zero or one point needs no rank information. Uniform Mordell--Lang for curves over the algebraic closure, [Dimitrov--Gao--Habegger and Kühne, quantitative subgroup form, Theorem 1.2 in Gao's ICM exposition](https://epubs.siam.org/doi/full/10.1137/25M1804091), bounds this set by C^{1+r_{zw}} for an absolute C>1 (only genera 2,3 occur). Add at most one omitted shared root. Alternatively this subgroup bound follows directly from [Gao--Ge--Kühne's uniform Mordell--Lang theorem, Thm. 1.1](https://pmihes.centre-mersenne.org/articles/10.5802/pmihes.26/), since the genus-g Abel--Jacobi curve has uniformly bounded degree for the principal polarization and contains no positive-dimensional abelian translate. Thus the original elliptic ranks need not be controlled. No claim is made that r_{zw} is necessarily small or bounded by either source rank.

## Explicit consequence for a variable collection of physical triple bins

Let A be any M distinct positive rational first-leg parameters, with the second leg 1+a. Let F be any family of their attained smooth triple bins, T_z the number of ordered A-triples attaining z, and L_z their set of occurring first legs. Then T_z<=2|L_z|. Suppose for every distinct pair in F with k<=1 the common-leg points of L_z intersect L_w (omitting shared roots) admit choices of lifts on H_zw with r_zw<=r. Put L=1+C^{1+r}. Then
\[
              \sum_{z\in F} T_z^2 \ \le\ 4\sqrt{ML}\,M^3+200M^2 .
\]
This is the restricted third collision count, before division by M^6 to obtain iid probability. Adding all singular attained bins costs at most M.

Proof: the exceptional-pair graph has degree at most 24, so partition its bins into at most 25 colors with no exceptional pairs inside a color. For any K bins in a color let I=sum |L_z|. Distinct pairs of these lists overlap in at most L positions by the third-Jacobian bound. Counting incidences at the M candidates and using Cauchy yields I²<=M(I+K(K-1)L), hence I<=M+K sqrt(ML). Apply this within one color to just the bins with |L_z|>=2sqrt(ML). Then I<=2M and the sum of T_z² there is at most (2M)(2I)<=8M². Summing this bound over colors gives 200M². On all other bins T_z<=4sqrt(ML) and sum T_z<=M³, which gives the displayed estimate. No uniformity over arbitrary elliptic or hyperelliptic ranks was used.

In particular high-overlap families are forced to use genuinely new higher-genus ranks: in any collection of 26 distinct fixed smooth bins containing the same M rational legs there is an ordinary pair, whose occupied cross-curve rank is at least log_C(M-1)-1 (for M>=2), for *any* choices of lifts. In a single growing family, neither control of these occupied ranks nor a route from the fixed third moment to arbitrarily large fixed moments has been established. The argument concerns raw products (and on a common normalization an unchanged scalar rescaling), not unrestricted normalized multi-center Shifts energy.
