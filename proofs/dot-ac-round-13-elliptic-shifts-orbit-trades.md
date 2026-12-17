# Round XIII: Translation-persistent triples and a linear independent palette on cyclic elliptic inputs

These refinements distinguish uniform identities from accidental specializations of the [six-edge triple fiber](dot-ac-round-11-shifts-local-trace.md). They are not a proof of unrestricted Shifts. The accompanying [elliptic scalar energy theorem](dot-ac-round-13-elliptic-shifts-mordell-lang.md) handles fixed moments on arbitrary rational points of a fixed elliptic fiber.

## Exactly which raw two-product trades persist under common elliptic translation?

Use a smooth genus-one fiber of \(abc=P\), \((1+a)(1+b)(1+c)=Q\), with nonzero \(P,Q\); assume the projective closure in \((\mathbb P^1)^3\) is smooth and contains no affine diagonal solution. These conditions hold for the Round XI fiber. For the latter, a diagonal value would satisfy \(t^3=4752\) and \(3t^2+3t=1547\), hence \(1550t=15803\), impossible since 4752 is not a rational cube. The quartic model of Round XI is squarefree; in the torus the equations' logarithmic gradients are independent off the diagonal. There are exactly six boundary points, the permutations of \((0,-1,\infty)\): the homogenized equations force one point of each kind at the boundary. Near \((0,-1,\infty)\) put \(a=u,b=-1+v,c=1/w\). The equations become \(u(-1+v)=Pw\), \((1+u)v(1+w)=Qw\). The invertible Jacobian with respect to \(u,v\) proves this boundary point smooth with \(w\) a uniformizer, and \(u,v\) each vanish to first order. Coordinate permutations give the other five cases.

Fix one cusp as elliptic origin. The cyclic permutation of the three legs is translation by an exact point \(T\) of order 3. Indeed it is an order-three automorphism without fixed points (no diagonal point); writing it as a translation composed with an origin-preserving automorphism \(\phi\), if \(\phi\ne1\) then \(1-\phi\) is a nonzero isogeny, so a fixed point would exist over the algebraic closure.

Let \(f=a,\ g=1+a\), and \(A,B\) be the two poles of \(f\), one per three-cusp orbit. By interchanging \(A,B\) we may write
\[
  \operatorname{div}f=[A+T]+[B-T]-[A]-[B],\qquad
  \operatorname{div}g=[A-T]+[B+T]-[A]-[B].
\]
This follows from the two opposite cyclic orders of \(0,-1,\infty\).

Take a finitely supported signed integer weight \(w_D\) on geometric elliptic points. Then **both** products \(\prod_D f(Z+D)^{w_D}\), \(\prod_D g(Z+D)^{w_D}\) are constant functions of the common variable \(Z\) if and only if the weights are constant on every \(T\)-orbit. Indeed in the integral group ring write \(C=\sum_D w_D[-D]\), \(t=[T]\), \(a_0=[A]\), \(b_0=[B]\). Vanishing divisors give
\[
 C(a_0(t-1)+b_0(t^2-1))=C(a_0(t^2-1)+b_0(t-1))=0.
\]
Eliminating \(b_0\) gives \(Ca_0\,3(t^2-t)=0\), since \(t^3=1\). The group ring is torsion-free additively and \(a_0,t\) are units, so \(Ct=C\). This is the required orbit invariance. Conversely the two products along one orbit are \(P,Q\) by the defining fiber equations.

In particular any non-orbit multiplicity difference with \(\sum_D |w_D|\le2m\) attains any prescribed simultaneous pair of nonzero targets for at most \(4m\) common admissible translations \(Z\). At least one of the two ratios is nonconstant; its pole degree is at most \(2\sum |w_D|\), since \(f,g\) both have degree 2. Thus only the intrinsic three-cycle trades are translation-persistent. This is not a bound for one highly singular population of unrelated accidental equalities at one \(Z\).

## Multiplicative independence on an arbitrary subset of a pointed cyclic orbit

Fix an elliptic curve over \(\mathbb Q\), a nonconstant rational function \(f\), and a rational zero or pole \(O\) of \(f\). Use \(O\) as group origin, choose fixed nontorsion \(U\in E(\mathbb Q)\), and let \(d_0\) be the number of geometric points in the support of \(\operatorname{div} f\). For any finite set of \(M\) positive indices \(n\) with \(f(nU)\) finite and nonzero, the values have a multiplicatively independent subpalette of size at least \((M-C(E,f,U))/d_0\). There is **no** upper bound on the indices; the conclusion gives independence at every moment simultaneously.

On an integral Weierstrass model, use [Silverman's elliptic primitive divisor theorem, Proposition 10](https://doi.org/10.1016/0022-314X(88)90019-4), also stated explicitly in the [introduction of Verzobio's effectiveness paper](https://msp.org/pjm/2023/325-2/pjm-v325-n2-p07-s.pdf). For all sufficiently large \(n\) there is a good prime \(p_n\) at which \(U\) has exact order \(n\) after reduction: a primitive divisor of the denominator of its \(n\)-fold multiple has that property away from bad reduction. We may exclude any fixed finite bad set, since a prime is primitive for at most one index. Also exclude the finite set where the divisor of \(f\) fails to specialize with its supports disjoint and no vertical factor (work over a splitting field if necessary). Reduction to the cusp \(O\) now forces \(v_{p_n}(f(nU))\ne0\).

For each earlier positive index \(k<n\), a nonzero valuation of \(f(kU)\) at \(p_n\) requires \(kU\) to reduce to a zero or pole. The reductions of \(U,2U,\ldots,(n-1)U\) are all distinct and avoid \(O\). Thus at most \(d_0-1\) earlier indices have nonzero valuation at \(p_n\). Discard the bounded set of exceptional indices and assign at most \(d_0\) colors in increasing order, never using a color previously assigned to an index seen by this prime. In any one color, \(p_n\) sees its own entry but none of the earlier entries. In any proposed finite nontrivial multiplicative relation the largest index with nonzero exponent gives a contradiction on taking its prime valuation. A largest color proves the bound.

For \(f=a\) on the triple elliptic fiber, \(d_0=4\). This gives a linear independent subpalette on *any* selection from the fixed cusp-based cyclic family, in contrast to merely constructing some favorable sequence. Fixed elliptic data and the pointed cyclic hypothesis in this second theorem are essential to the argument; no uniform primitive-divisor threshold across changing \(E,U\) is asserted.
