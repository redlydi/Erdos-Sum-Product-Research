# Arbitrary-degree additive AND multiplicative inverse-chart energies from component-name fields

**PROVEN.** Under the rational-map and bounded-index hypotheses of the [general multiplicative inverse-chart theorem](integer-round-17-rational-map-isotypic-energy.md), the **same bound holds for additive \(m\)-energy at every fixed degree**, including degrees above three. This also simplifies the multiplicative argument. Besides the usual specialization, the only input is the bounded-height scarcity of units in a *fixed component-name-list field*. No additive linear combination of units is asserted to be a unit.

More explicitly, fix \(m,d,k\), let \(H\) be a rational affine GAP of rank at most \(d\) with sides at most \(D\), and \(\Phi=A/B\) in reduced form over \(\mathbb Q\), \(A\) monic of degree at most \(k\), \(A(0)\ne0,\ \deg B<\deg A,\ B\ne0,\ B(0)=0\). For any finite set \(X\) of distinct rational inverse labels with \(\Phi(x)\in H\), and any probability law \(\mu\) on \(X\),
\[
 \max(E_m^+(\mu),E_m^\times(\mu))
 \le D^{o_{d,k,m}(1)}\left(\sum_{x\in X}\mu(x)^2\right)^m .
\]
An index may be represented nonproperly, and the original rational heights are unrestricted. The argument applies as well to bounded-complexity monic dictionaries with a common nonzero constant coefficient, common bounded number of parameters, and disjoint full geometric root sets for distinct indices (retain the pairwise nonzero resultants in specialization). The rational-map case already has disjoint fibers by coprimality.

## Specialization and the key field observation

Specialize simultaneously all bounded-order true additive and multiplicative collision polynomials by the independent-slot norms of the inverse-chart proof, along with index distinctions, coprimality, leading and constant coefficient tests. The norm of a difference of sums is as legitimate a symmetric polynomial as the norm of a difference of products. Equivalently one may use [coherent branch specialization](integer-round-17-coherent-real-branch-specialization.md) on real branches, though coherence is not necessary here. Denote the common bounded-degree parameter field by \(K\), the individual index splitting fields by \(L_s\) (degree over \(K\) at most \(k!\)), and their possibly huge compositum by \(L\). Every assigned root \(z\) has height \(O(\log(2D))\) and is a unit outside the primes of \(L_s\) above the same \(O(\log(2D)/\log\log(3D))\) rational bad primes, of total log-norm budget \(O(\log(2D))\) at bounded degree. These follow from monicity, unit constant term, shared coefficient height and fixed degree. Every original collision admits some specialized root assignment satisfying the same equation.

Let \(G=\mathrm{Gal}(L/K)\). In the additive case use the vector \(v_z=z\) in the additive rational representation \(L\). For multiplication use \(v_z=[z]\) in \(L^\times\otimes_{\mathbb Z}\mathbb Q\). In both situations it suffices to work in the finite-dimensional semisimple span of the relevant orbits. Write \(I(z)\) for the list of **nontrivial** rational irreducible isotypic names having nonzero component of \(v_z\). It has bounded length because the orbit representation factors through \(\mathrm{Gal}(L_s/K)\) of bounded order. For each name \(\chi\) use the intrinsic kernel of that representation type in \(G\). Its fixed field \(F_\chi\) is contained in every \(L_s\) in which this name occurs.

For a **full** name list \(I\) that occurs, form
\[
  F_I = L^{\bigcap_{\chi\in I}\ker\chi}
      = \prod_{\chi\in I} F_\chi\quad\text{(field compositum)},\qquad F_\varnothing=K .
\]
This field depends on \(I\), not on the particular \(s\) or root. Crucially, if \(I=I(z)\) then *all* these constituents occur in the same root's representation, hence \(F_I\subseteq L_s\). In particular \([F_I:\mathbb Q]\) is bounded uniformly; there is no degree loss from the unrestricted full compositum.

The intersection of the kernels fixes all isotypic components of \(v_z\), also the trivial component if present. In the **additive** case it therefore fixes \(z\) itself, so \(z\in F_I^\times\). Its S-unit property descends to \(F_I\), and its absolute height is unchanged. The bounded-height unit count in this fixed field shows that for **any fixed realized list** there are at most \(D^{o(1)}\) possible roots over all eligible indices. This reasoning counts roots, not values of the individual additive projections.

In the **multiplicative** case the same subgroup fixes \([z]\); thus \(\sigma(z)/z\) is torsion in \(L_s\), since \(L_s/K\) is normal. Let \(W\) be a fixed common multiple of root-of-unity orders in fields of the bounded absolute degree of \(L_s\). Then \(z^W\in F_I\) is still a unit of height \(O(\log(2D))\), and the same count in \(F_I\) followed by at most \(W\) root choices proves the same list-fiber bound. No integral expression for separate projectors is needed. This also treats empty lists in both operations.

## Weighted count

Any specialized additive or multiplicative collision gives \(\sum_i\pm v_{z_i}=0\) in its respective representation. Projecting shows that every occurring nontrivial name appears in at least two slots; the projections themselves need not be arithmetic units and no independence of fields is imposed. Each root determines one index, with at most \(k\) physical inverse labels. Conversely a physical label has at most \(k\) possible specialized roots. Thus for any fixed full name list the number of admissible (physical label, specialized root) pairs is \(D^{o(1)}\). For a template of name-list lengths and equality pattern over \(2m\) slots, let the slot function be the sum of original weights of those pairs matching its names. Cauchy–Schwarz and bounded root multiplicity give squared \(\ell^2\)-norm at most \(D^{o(1)}\sum\mu(x)^2\) for each slot function. Apply the weighted Shearer inequality to the product over the slots: every free name variable occurs in at least two factors, so the sum of products is bounded by the product of their \(\ell^2\)-norms. Sum the \(O_{k,m}(1)\) templates. This yields both displayed bounds (separately, on the same specialized parameters if desired).

**Scope.** This is a joint output bound on a supplied bounded-rank bounded-degree inverse chart. It is not a coloring theorem for arbitrary degrees, does not extract a chart from arbitrary small sum and product supports, and does not resolve unrestricted Erdős–Szemerédi.
