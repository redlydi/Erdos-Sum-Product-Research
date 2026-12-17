# Round XVII: multiplicative energies of inverse rational-map index charts

**PROVEN.** A fixed-degree, fixed-parameter, height-free theorem. It covers the genuine triple-bin symmetric-index problem at every fixed moment, including either scalar projection of any fixed physical Shifts star (arbitrary opposite centers). The only supplied hypothesis is an actual bounded-rank rational GAP for the scalar indices. It does not assert such an index chart can be extracted from unrestricted all-law failure.

## Statement

Fix \(d,k,m\). Let \(H\subset\mathbf Q\) be any rational affine GAP with at most \(d\) generators, integer indices in \([0,D]\) (an arbitrary subset and nonproper representations are allowed). Let
\[
 \Phi(X)=A(X)/B(X)\in\mathbf Q(X)
\]
in reduced form, where \(A\) is monic of degree \(1\le k'\le k\), \(A(0)\ne0\), \(B\ne0\), \(\deg B<\deg A\), and \(B(0)=0\). There is no height restriction on either polynomial or the progression generators. Let \(X\) be any finite set of distinct nonzero rationals with \(\Phi(x)\in H\), defined at all \(x\in X\). For any probability law \(\mu\) on \(X\), the normalized multiplicative \(m\)-energy satisfies
\[
 E_m^\times(\mu)\le D^{o_{d,k,m}(1)}\big(\sum_{x\in X}\mu(x)^2\big)^m.
\]
Thus a uniform law has energy \(D^{o(1)}|X|^{-m}\). The statement also works when the GAP is replaced by a polynomial dictionary in a fixed number of shared rational parameters, of fixed degree and polynomially bounded integer coefficient lists indexed by at most \(D^{O(1)}\) words, choosing one word per distinct index value. More generally the monic equations for the inverse map may have any fixed-degree dependence on those shared parameters, provided the constant coefficient is a fixed nonzero quantity independent of the index and the full geometric root sets for distinct chosen indices are disjoint at the actual parameters. In that version impose their pairwise nonvanishing resultants as additional bounded-degree inequations in the specialization; injectivity only among selected original rational roots would not suffice.

The hypotheses include \(X+P/X\) (a genuine product-bin sum); and for a fixed positive Shifts triple-product bin \(P,Q\), the symmetric index \(a+b+c\) of an individual genuine leg is
\[
 \Phi(a)=(a^3+(Q-P-1)a-P)/(a(a+1)).
\]
For the fixed upper-shore leg \(a+1\), replace \(X\) by \(X-1\); the shifted cubic's constant is \(-Q\ne0\), and the denominator still vanishes at zero. In either chart a true normalized-label collision implies a collision of the accessible scalar. The theorem is independent of the bin's Jacobian rank.

## 1. Simultaneously specialize all true collision equations

For each distinct index value \(s=\Phi(x)\) choose one GAP word. The monic equation \(A(X)-s B(X)=0\) has at most \(k\) roots for each \(s\). Its constant term is \(A(0)\ne0\). Regard all rational coefficients of \(A,B\) and of the GAP as a fixed number of parameters. For every actual ordered \(m:m\) product collision, take the difference of the two products of the formal inverse roots for its slot indices. Multiply this difference over every independent choice of a root for each slot. This is an integral polynomial in the parameters (use the elementary symmetric polynomials of the roots of each monic equation separately), of degree bounded in \(d,k,m\), and coefficient magnitude \((2D)^{O_{d,k,m}(1)}\). It vanishes at the original parameters. The construction permits repeated indices and repeated roots. Keep each such polynomial as an equality, even though the number of actual collision tuples could be very large.

Keep the index values distinct via pairwise inequations; keep the numerator monic of the given degree, the denominator nonzero of degree less than the numerator, the resultant nonzero and \(A(0)\) nonzero. The zero constant coefficient of \(B\) remains an identity. The number of inequations is polynomial in \(D\) and their degrees are bounded. Apply the bounded-degree, bounded-height arithmetic specialization from [the fixed-rank projective chart proof](integer-round-16-projective-cross-chart-intersections.md): by taking an irreducible component not contained in any forbidden hypersurface, bounding its degree and Chow height by fixed-dimensional arithmetic Bézout and slicing on a polynomial-size integer grid, one gets a common specialization to a field \(K\) of degree \(O_{d,k,m}(1)\), all parameter heights \(O_{d,k,m}(\log(2D))\). Each equality and inequation survives. For each actual collision there is consequently *some* specialized assignment of a root to each slot making the product identity hold. There is no need to identify this assignment consistently across collisions.

Let \(S\) be the primes of \(K\) above rational primes in the denominator ideals of all specialized coefficients or numerator or denominator ideal of \(A(0)\). Its size is \(O_{d,k,m}(\log(2D)/\log\log(3D))\), since the coefficient heights and number of coefficients are bounded as above and the product of those ideal norms is polynomial in \(D\). Every specialized root \(z\) is an \(S\)-unit in the splitting field of its own index polynomial, by monicity, S-integrality and unit constant term. Its logarithmic height is \(O_{d,k,m}(\log(2D))\) by the standard height inequality for roots. Each such splitting field over \(K\) has degree at most \(k!\). The congruence and resultant inequations ensure that a specialized root is never a common zero of \(A,B\) and fixes its specialized index by \(s=A(z)/B(z)\). In particular one root can belong to at most one distinct index.

## 2. Bounded possibilities per isotypic component name

Take the compositum \(L\) of the finitely many splitting fields \(L_s/K\) of the specialized index polynomials, with \(G=\mathrm{Gal}(L/K)\). No bounded-degree claim is made about this full compositum. The \(\mathbb Q\)-vector space \(L^\times\otimes_\mathbf Z\mathbb Q\) has a \(G\)-action, and the span of the finitely many relevant orbits is a semisimple representation in characteristic zero. Write \(v_z=[z]\) for the multiplicative class of a root (additive notation for the vector space).

For each rational irreducible representation type \(\chi\) of \(G\), let \(e_\chi\) be its central rational isotypic projector. For a root in \(L_s\) its orbit representation factors through \(G_s=\mathrm{Gal}(L_s/K)\) of order at most \(k!\). Only representation types factoring through \(G_s\) can appear in its decomposition, at most \(k!\) of them. On that representation \(e_\chi\) agrees with the corresponding central idempotent in \(\mathbb Q[G_s]\), or is zero. By the finite-group character formula (sum the complex central idempotents in the Galois orbit), the coefficients of this rational idempotent are rational with denominators dividing \(|G_s|\) and numerators bounded in terms of \(k\). Indeed before dividing by \(|G_s|\) they are rational algebraic integers and bounded by the sum of the corresponding squared complex dimensions. Hence for a universal integer \(J=k!\), \(J e_\chi v_z=[w]\) for a product \(w\) of Galois conjugates of \(z\) to bounded signed integral powers. The unit \(w\in L_s\) has bounded logarithmic height \(O_{d,k,m}(\log(2D))\).

The name \(\chi\) specifies its kernel field \(F_\chi=L^{\ker\chi}\). For every occurring name this field is contained in the root's splitting field, and its degree over \(\mathbb Q\) is bounded in terms of \(d,k,m\). The action of \(\ker\chi\) fixes \(e_\chi v_z\) and hence \([w]\), so for each such automorphism the quotient \(\sigma(w)/w\) is torsion in \(L_s^\times\). Roots of unity in fields of the fixed degree bound have orders in a fixed finite set. Choose a universal positive multiple \(T\) of those orders. Then
\[
 w^T\in F_\chi,\qquad
 e_\chi v_z=(JT)^{-1}[w^T].
\]
The field is determined by the name, not by the root chosen. The element \(w^T\) is a unit outside the primes of \(F_\chi\) over the common bad rational primes (unit status descends from \(L_s\)), of logarithmic height \(O_{d,k,m}(\log(2D))\). Thus by [uniform unit scarcity](integer-round-17-bounded-height-unit-scarcity.md) the number of possible values of one component \(e_\chi v_z\), for each fixed name across **all** roots, is at most \(D^{o(1)}\), uniformly in the field. This includes the trivial type with fixed field \(K\).

Given a full component-name list and component values, \(v_z\) is determined by their sum. Any two bounded-degree roots with the same \(v_z\) have torsion quotient of bounded degree (in the compositum of the two root fields), so only \(O_{d,k,m}(1)\) distinct roots can give this same vector. Each such root determines its index by \(\Phi\), and each original index has at most \(k\) physical inverse labels. This also handles roots whose multiplicative class is entirely torsion.

## 3. Count with weighted entropy cover

In any genuine product collision there is some specialized root assignment satisfying the product identity. In the multiplicative vector space this implies \(\sum_i\pm v_{z_i}=0\). Every nontrivial isotypic name actually occurring with nonzero component in the tuple must appear in at least two slots: projecting a singleton name leaves a nonzero vector, impossible. Trivial components will be transmitted separately without any occurrence restriction. Each slot uses only \(O_k(1)\) names.

Fix the number of names at each slot, their equality pattern across slots, and their chosen ordering according to a fixed total order of the finite occurring names. This is a finite collection of templates depending only on \(k,m\). The abstract distinct nontrivial names form variables \(J_1,\ldots,J_\ell\); each appears in at least two slot projections. For a slot \(i\), let \(f_i(J_{I_i})\) be the sum of the original masses \(\mu(x)\) over all possible pairs (actual label, specialized root of its index polynomial) having that projected name list. Each actual label appears in at most \(k\) such pairs. For each fixed name list the number of pairs is \(D^{o(1)}\): the bounded number of component values, including the trivial component, each have \(D^{o(1)}\) possibilities, and reconstruction just proved bounded ambiguity from the full vector. Cauchy–Schwarz therefore gives
\[
 \sum f_i^2\le D^{o(1)}\sum_{x\in X}\mu(x)^2.
\]
The sum of weighted actual collisions is at most the sum, over templates, of \(\sum_{J}\prod_i f_i(J_{I_i})\); this overcounts all compatible root assignments and in particular covers every actual collision. The weighted Shearer inequality gives
\[
 \sum_J\prod_i f_i(J_{I_i})\le\prod_i\left(\sum f_i^2\right)^{1/2}.
\]
For completeness, on the finite nonzero support normalize the product as a probability law. The logarithm of its mass sum is the joint entropy plus the sum of expected \(\log f_i\). Shearer's inequality bounds the joint entropy by half the sum of the entropies of the slot projections; applying the entropy variational inequality to each \(f_i^2\) yields the claim. Zero total mass is trivial. Summing the boundedly many templates proves the weighted bound. No claim of independence of the various extensions or slot types was needed; only actual nonzero isotypic components and exact product relations.

**Boundary.** The proof is multiplicative: additive isotypic projections of S-units are generally not S-units. Quadratic and irreducible cubic cases also admit an additive argument using their single standard component and unit counting per splitting field, but arbitrary fixed degree is not asserted additively. The theorem does not force low-index charts or bounded-degree index maps with adequate coverage under arbitrary sum–product deficits. It does give genuine arbitrary-fixed-moment control of a considerably wider supplied class than a single low-rank elliptic bin.


## Upgrade after independent audit: the same weighted estimate holds additively

There is a simpler counting principle that removes the additive limitation noted above. It was identified by the independent Round XVII auditor. Keep precisely the bounded-degree, S-unit specialization and collision-norm construction, now including all actual additive identities of order \(m\) among the equal-status tests. For a specialized root \(z\), write its additive vector (\(z\in L\)) as the sum of its rational \(G\)-isotypic components. Let \(I(z)\) be the list of **nonzero nontrivial component names**. Define
\[
 F_{I}=L^{\bigcap_{\chi\in I}\ker\chi},\qquad F_\varnothing=K .
\]
This is the compositum of the kernel fields of the indicated names. It depends only on the list, not on the values of the components. Each occurring name factors through the bounded quotient \(\operatorname{Gal}(L_s/K)\) of the root's own index splitting field, hence \(F_I\subseteq L_s\) and its absolute degree is at most the same fixed bound. Every automorphism in the indicated intersection fixes each nontrivial component and also the trivial component. Thus it fixes **the root itself** in the additive representation, and \(z\in F_I\).

Now count roots, rather than trying to count additive component values as units: for a fixed occurring list \(I\), all specialized roots having that list are S-units of small logarithmic height in the *same* bounded-degree field \(F_I\). Unit status descends from the splitting field. The unit-scarcity lemma therefore bounds their whole population by \(D^{o(1)}\). Each root fixes its index and allows boundedly many original labels. This also covers the empty list.

In an actual additive collision take the specialized root assignment supplied by its norm polynomial. The sum equality in the additive representation implies that every nontrivial name occurring at all has at least two slots (projecting a singleton would give a nonzero vector). Repeat exactly the weighted template/Shearer proof of Section 3, using the new list-fiber bound in place of its multiplicative component-value count. It follows that
\[
 E_m^+(\mu)\le D^{o_{d,k,m}(1)}\big(\sum_{x\in X}\mu(x)^2\big)^m .
\]
This is an arbitrary-degree assertion under the *same* hypotheses. It is valid although the individual additive components need not be S-units; only the full root in its name-list field is counted. Taking uniform weights gives the simultaneous local sum and product growth at every fixed moment.

Even multiplicative counting can be simplified by this observation. Let \(I\) be the nonzero nontrivial isotypic names of the tensor class \([z]\). The same intersection of kernels fixes \([z]\), so each quotient \(\sigma(z)/z\) for such an automorphism is torsion in \(L_s\). Kill its bounded order by the universal exponent \(T\) from Section 2; then \(z^T\in F_I\), is an S-unit and has small height. Unit scarcity again bounds the whole population of roots, up to \(T\)-th root choices, directly, without estimating individual projected values. The previous multiplicative proof is also valid.
