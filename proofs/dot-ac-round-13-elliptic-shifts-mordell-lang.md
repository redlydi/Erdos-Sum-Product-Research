# Round XIII: Every finite selection on a fixed elliptic shift fiber has low energy

**Proven (using uniform Mordell–Lang).** A fixed positive-rank triple-product fiber can have arbitrarily many disjoint rational replacements in one three-term product bin. Nevertheless **every** finite set of its rational first legs, not merely a favorably chosen subsequence, has essentially permutation-scale averaged product energy at every fixed moment. This conclusion needs neither a height restriction nor a bound on the multiplicative rank of the legs. There is also a version uniform as the elliptic fiber varies. This does not establish unrestricted Shifts AC.

## Uniform scalar collision theorem

Fix positive integers \(m,d\). There is \(K_{m,d}>1\) such that, for every elliptic curve \(E/\mathbb Q\), every nonconstant rational function \(f:E\to\mathbb P^1\) of degree at most \(d\), and every \(M\)-point subset \(S\) of a rational translate of a rank-\(r\) subgroup of \(E(\mathbb Q)\), one has
\[
 \#\{(P_1,\ldots,P_{2m})\in S^{2m}:
    \prod_{i=1}^{m} f(P_i)=\prod_{i=m+1}^{2m} f(P_i)\}
 \ \le K_{m,d}^{1+r} M^m .
\]
Here all selected values are finite and nonzero. The same count holds for additive collisions \(\sum_{i\le m} f(P_i)=\sum_{i>m}f(P_i)\) of finite values. For any one \(E/\mathbb Q\), the Mordell–Weil theorem permits using the full rational group, independently of the size, height or selection of the points. For a varying \(E\), \(r\) can be the rank of the subgroup of **differences of the selected points**; the ambient rank can be larger.

**Proof.** Translate the argument of \(f\) to absorb the common offset. Put \(s=2m\) and use the product polarization \(L=\boxtimes_{i=1}^{s}\mathcal O_E(O)\) on \(E^s\). The projective scalar product equation is the pullback under \(f^s\) of a multihomogeneous binomial of multidegree \((1,\ldots,1)\); the sum equation is similarly the homogenized signed sum of the \(s\) coordinates. Each is a nonzero section of \(\boxtimes f^*\mathcal O(1)\). Its effective zero divisor has \(L\)-degree \(s!\deg f\): numerically this line bundle has first Chern class \((\deg f)c_1(L)\), and \(c_1(L)^s=s!\). Thus the number of irreducible components and their individual degrees are bounded in terms of \(m,d\), even if boundary components are present.

Apply [Gao–Ge–Kühne, Theorem 1.1](https://pmihes.centre-mersenne.org/articles/10.5802/pmihes.26/) to each (geometric) irreducible component with the product subgroup \(\Gamma^s\), of rank \(sr\). This covers all its subgroup points by at most \(C_{m,d}^{1+sr}\) translates of connected abelian subvarieties contained in the divisor, after absorbing the component count. Discard translates that do not meet the open locus appropriate to the equation (all coordinates finite and, for products, nonzero). On every remaining translate \(a+H\), the scalar identity holds as a rational-function identity on \(H\).

The \(i\)-th coordinate map on \(a+H\) is \(a_i+\phi_i\), with \(\phi_i:H\to E\) a homomorphism, either zero or surjective. Let \(D_i=(\ker\phi_i)^0\) for each nonzero \(\phi_i\). All components of the zero and pole divisors of \(f(a_i+\phi_i)\) are translates of \(D_i\). The pullback has nonempty pole divisor, with zero and pole divisors disjoint. In the product equation the signed sum of the divisors is zero. Therefore a component from coordinate \(i\) must appear with nonzero coefficient at another coordinate. For the sum equation the same conclusion follows from a pole: a single negative valuation and otherwise nonnegative valuations cannot sum to zero. A common prime divisor is a translate of both connected kernels, which are equal by taking its translation stabilizer. Every kernel class of nonconstant coordinates thus has at least two members.

Select one coordinate per such class, at most \(m\) in all. Projection from \(H\) to these coordinates has finite kernel: the identity component of its kernel lies in every \(D_i\), consequently is killed by all coordinate maps, and \(H\) is a subgroup of the product. For fixed values of the selected coordinates, two rational tuples in \(a+H\) differ by a *rational torsion tuple*, no matter how large the geometric degree of the projection or over which field the translate is defined. By [Mazur's torsion theorem, Theorem 8](https://www.numdam.org/articles/10.1007/BF02684339/), each elliptic coordinate has at most 16 rational torsion points. Each representative tuple therefore extends to at most \(16^s\) rational tuples on this translate. This also covers zero-dimensional translates. There are at most \(M^m\) choices for the representatives. Summing proves the theorem, with a larger \(K_{m,d}\).

For finite sets of image **values**, just choose one rational lift per value. In particular every \(M\)-element subset of a fixed elliptic image has scalar additive and multiplicative iid collision probabilities \(O_{E,d,m}(M^{-m})\). These are separate bounds, not requiring simultaneous equality.

## What this clears in the Shifts problem

Write \(a=x/h\) with \(h>0\), after swapping ends if needed. The [Round XI positive-rank fixture](dot-ac-round-11-shifts-local-trace.md) comes from
\[
 abc=4752,\qquad(1+a)(1+b)(1+c)=6300.
\]
On its smooth elliptic completion \(a\) is a degree-two function: for each generic \(a\) the equations determine the sum and product of \(b,c\), with the two orderings distinct. Each first leg in **any** family of positive rational solutions therefore belongs to one fixed elliptic image. All three legs are on that same image by coordinate permutation. Consequently any \(M\) distinct legs, however chosen or clustered in individual product bins, have scalar product energy at most \(C_m M^{-m}\) as probabilities. The \(\Omega(M)\) three-term substitutions in one bin are compatible with this averaged statement.

If \(L\) genuine physical edges in a Shifts row use such legs, at a left center at least \(M\ge L/b\) of them remain. They are distinct, and the original normalization only multiplies those first legs by one common nonzero scalar. Equal-length product coincidences are unchanged there. Thus for **arbitrary assigned centers**, \(L/b\ge N^{2\rho+\epsilon}\) suffices for (AC) at each fixed \(m\) if the elliptic fiber is fixed. With a variable curve of bounded coordinate degree the same follows when the lifted points in this star have rank of differences \(o(\log N)\), or at most \(c_{m,d,\epsilon}\log N\) for a sufficiently small constant. One may use the right star and \(1+a\) in place of the left star and \(a\).

## A cubic twist present in every physical row

Partition any left or right star by the single class of \(a(1+a)\) in \(\mathbb Q_{>0}^{\times}/(\mathbb Q_{>0}^{\times})^3\). On one class choose a positive rational representative \(k\), and put \(a(1+a)=k t^3\). The assigned point
\[
  (X,Y)=(4kt,\,4k(2a+1))\in E_k(\mathbb Q),\qquad E_k:Y^2=X^3+16k^2,
\]
is rational by direct substitution. The two physical values \(a\) and \(1+a\) are degree-three functions of this point, since \(a=(Y/(4k)-1)/2\). The affine rescaling used for the normalized coordinate on its own star is harmless.

In particular, under genuine all-law failure \(e_m\ge N^{-2\rho m}\), **every** same-class sublist of \(M\) such points in an individual star has
\[
    m\log(M/N^{2\rho})\ \le\ (1+r)\log K_{m,3},
\]
where \(r\) is the rank of the subgroup of the Mordell curve generated by their differences. A star class of size \(N^{2\rho+\epsilon}\) would consequently force an elliptic group of rank \(\gg_{m,\epsilon}\log N\). This pins one mixed cubic class, not two separate power classes, and requires no bound on its prime support. The rank here is an elliptic, not multiplicative, rank. The inequality is also unconditional as a rank-sensitive upper bound for the energy of the chosen star sublist.

**Missing for full AC.** A row may spread across many such cubic classes at every center, and occupied elliptic ranks may grow. Neither the two raw product equations nor the center graph presently force the needed concentration or rule out these behaviors. The theorem clears fixed elliptic sources, not arbitrary shift rows or the full Erdős–Szemerédi conjecture.
