# Joint mixed forecast rank and address expansion in actual positive repairs

**PROVEN necessary condition on the true uniform collision posterior (not unrestricted Slopes).** A joint prediction of mixed linear tests pays for the actual number of independent row and point constraints, not just for a product forecast. A consequence is a nontrivial source-address expansion requirement on the positive-prefix circuits of XXIII: no sharing or adaptively selecting representations can evade the address budget. This does not assume the source words are sampled independently.

Let \(G=\mathbb Q^2\times\mathbb Q_{>0}^{\times}\), written additively, with multiplicative coordinate interpreted in the positive-rational group. \(Z\) denotes one original physical label; \(U\) is its uniform law over \(n=NH=N^3\) distinct records, \(H=N^2\) per row. Fix \(p=2m\), let \(C\) be the actual signed \(p\)-word collision, \(E=\Pr C\ge N^{-\rho p}\), and \(\rho=1/300000\). A scalar multiple of a mixed label means multiplication in its additive coordinates and an integer power in the third. The mixed group is torsion-free; rational division in it, if it exists, is unique.

## 1. Conditional posterior and linear prediction

If an event \(A\) depends on a specified set of \(v\le p\) original slots (and independent public randomness), then
\[
                        \Pr(A\mid C)\le E^{-v/p}\Pr_{\rm iid}(A)
                                     \le N^{\rho v}\Pr_{\rm iid}(A).      \tag{1}
\]
Indeed the other \(p-v\) independent original labels must hit one exact signed terminal. Fourier inversion and Hölder on normalized Haar give max probability at most \(\int|\widehat U|^{p-v}\le E^{1-v/p}\) (for \(p=v\) use the trivial bound one). The randomness can be averaged after conditioning; the conditioning event \(C\) uses only original slots. This is an upper likelihood-ratio bound, not a claim of conditional independence.

Fix \(k\) hidden original slots and \(r\) distinct other revealed slots, \(v=k+r\le p\). For each realized reveal (and public design) allow a finite catalog of matrices of bounded integer entries in \(d\times k\), each of rank \(d\), where all bounds may depend on fixed \(m\). For one such matrix \(M\), suppose its \(d\) mixed aggregate outputs \(MZ\) are predicted jointly by a set of size at most \(N^\gamma\). The set may be chosen arbitrarily as a function of the reveals and the nonpivot hidden values, provided the \(d\) pivot columns are specified by \(M\) and its choice is accounted for in the finite catalog. Then
\[
     \Pr_C[\text{some such full-rank joint prediction hits}]
             \ \le C_m N^{\rho(k+r)-3d+\gamma}.                         \tag{2}
\]
Here and below a fixed-size catalog is absorbed in \(C_m\); a growing catalog is charged by its actual cardinality. To see the count, freeze the revealed records and \(k-d\) nonpivot records. Given one predicted \(d\)-tuple, a nonzero integer determinant of \(d\) pivot columns determines all the \(d\) pivot mixed labels uniquely if there is a solution: multiply the equations by the adjugate, and use torsion-freeness. Each slot bank has exactly \(n\) distinct labels. Thus the iid conditional success is at most \(N^\gamma n^{-d}\). Union bound, then (1). Boundedness of coefficients is required only to keep the catalog size fixed; no bounds on label heights. This also applies when the rows of \(M\) have signs or multiplicative powers.

There is a mixed row/point version. Allow \(d_r\) independent signed slope-product tests on the \(k\) hidden **row names** (coefficient matrices in a finite catalog). After those names are chosen, allow \(d_x\) independent linear tests on abscissae of the \(k\) hidden points. Their rational coefficient matrix is permitted to depend arbitrarily on the row tuple and revealed records, but not on the unknown pivot abscissae; choice from a finite catalog is also allowed. A joint forecast can be given by a list of at most \(N^\gamma\) addresses: each address fixes all \(d_r\) predicted numerical slope products before hidden rows are chosen, then all \(d_x\) predicted coordinate values as a function of the resulting row tuple and nonpivot point values. Thus one may reuse the *same* list in the two types of tests, instead of multiplying its size. Then
\[
              \Pr_C[\text{hit}]\le C_m N^{\rho(k+r)-d_r-2d_x+\gamma}.   \tag{3}
\]
Indeed conditional on revealed values each address gives at most \(N^{k-d_r}\) ordered row tuples by the same torsion-free determinant argument, and for each row tuple gives at most \(H^{k-d_x}\) ordered point tuples by pivot solving and the actual injectivity of abscissae on rows. The order of dependence is essential: a multiplicative matrix or its address's predicted products cannot silently depend on the unknown pivot rows. The same proof works with only ordinates; one may also use mixed linear equations coupling both coordinates after substituting the actual line relations. If some forecast data use additional original slots, their number must be included in \(r\). No independence of test successes is used.

## 2. Source-address expansion for simultaneous genuine repairs

Take a predeclared source alphabet \(\mathcal P\) of at most \(A_m N^\lambda\) actual physical labels, \(\lambda>0\) fixed, or of \(N^{\lambda+o(1)}\) labels. This may be a fixed finite number (depending on \(m\)) of the small source books from pin-free quadrature, whose entries are fixed before the original posterior word is sampled; repetitions are allowed. Public choices independent of the original collision are also allowed. Do not absorb a growing number of book-round choices into \(A_m\).

Suppose for \(d\) of the physical target slots there exist arbitrary bounded-length, bounded-integer-coefficient representations of each individual actual mixed label by sources in \(\mathcal P\), in the full group. Rational divisions with bounded denominators are permitted. Let \(q\) be the number of **distinct actual source records** used by the union of the representations of these \(d\) targets. Bounds on lengths, numerator coefficients, and denominators are fixed with \(m\) (and may be very large); hence \(q\) is bounded with \(m\). For each \(q\), the entire \(d\)-tuple of targets belongs to a joint candidate set of at most
\[
                            C_m |\mathcal P|^q
\]
different numerical \(d\)-tuples, since one can choose the \(q\) records in order and one finite coefficient template. Some descriptions may be infeasible, and different ones may coincide; both decrease the number. The representations may have been chosen *after* observing the entire collision, and need not be unique. This upper count includes all such choices before testing their success. Apply (2) with \(M=I_d,k=d,r=0\). For every fixed \(\epsilon>0\), on an event of original collision probability \(1-O_{m,\epsilon}(N^{-\epsilon+o(1)})\), simultaneously for every nonempty subset \(I\) of the \(p\) target slots and every permitted choice of these representations one has
\[
       \boxed{\quad \lambda\left|\bigcup_{i\in I}\operatorname{supp}_{\rm rec}(w_i)\right|
                    \ge (3-\rho)|I|-\epsilon . \quad}                  \tag{4}
\]
An empty family of representations poses no claim. The finite masks and all \(q\)'s cost only a constant. For a fixed finite family of independently designed alphabets the same assertion holds simultaneously. A growing \(B\)-round family can be charged by \(B\) in the tail bound or averaged: for \(1-o(1)\) of original words at least \(1-o(1)\) of any number of predeclared equal-budget rounds obey the expansion condition, by Markov on the fraction of bad rounds. Neither method identifies dependent post-selected rounds with independent samples.

If each source label is drawn from one of finitely many pools of possibly different rates \(\lambda_a\), count a labeled address as \((a,\text{source record})\); if desired count a duplicated record only once by choosing one pool for it and expressing all its occurrences through that address. The same proof gives the weighted budget \(\sum_{u\in\cup_{i\in I}S_i}\lambda_{a(u)}\ge(3-\rho)|I|-\epsilon\), where \(S_i\) is the address support of the selected representation. Any choice from finitely many pool assignments is included in the templates. In particular with one-point-per-row books disjoint across their slots, these are also genuinely distinct physical source **row names**.

For the uniform rate case, (4) and the elementary bipartite Hall theorem imply a matching with \(c\) distinct assigned source records for every represented target, where
\[
                     c=\left\lfloor(3-\rho-\epsilon)/\lambda\right\rfloor .
\]
Indeed for every subset of targets its union of neighbors is at least \(c|I|\); split each target into \(c\) identical demand vertices and apply Hall. These assigned records are disjoint among targets but need not individually be private to their representation; their neighborhood incidence and multiplicative relations are not asserted to be independent. The weighted version instead yields a fractional assignment of total capacity \(3-\rho-\epsilon\) per represented target using the source-rate capacities (fractional Hall/max-flow). The assignment follows from the actual support expansion, not from assumptions about abstract words.

A slope-only version replaces 3 by 1. A version for points with known row names uses (3), charging the cost of all relevant exposed slots; one may not use them free. More generally a rank-\(d\) family of aggregate predictions represented from the same \(q\) source addresses must pay the right-hand side of (2) with \(\gamma=\lambda q\), not \(d\) times the complete source alphabet size.

## 3. Application to the true positive terminal and all punctures

At the neighboring moment \(j\) in XXIII's [positive prefix circuits](dot-round-23-slopes-positive-prefix-circuits.md) use the true original \(j\)-collision posterior; the size \(L=N^{\lambda+o_m(1)}\) of its books satisfies \(\lambda=2\rho+O(\rho/\sqrt m)\), with \(j\in[m-\sqrt m,m]\). The same proof uses a posterior inflation per slot \(\rho_j=\rho m/j\) because \(E_j\ge N^{-2\rho m}\); this is important, no assumption \(E_j\ge N^{-2\rho j}\) is made.

On a good round choose any genuine positive \(j\)-word \(A\) for the actual terminal \(t\), and for each relevant original actual label \(z_i\) any genuine positive \(j-1\)-word \(B_i\) for \(t-z_i\), all from the indicated fixed small books. Then \(z_i=A-B_i\). For every nonempty subset \(I\) of either shore, and indeed of both shores together when the common \(A\) is available, the union of the actual source records used by \(A\) and the \(B_i\) obeys, outside the stated negligible original posterior mass,
\[
           |\operatorname{supp}_{\rm rec}(A)\cup\bigcup_{i\in I}
                           \operatorname{supp}_{\rm rec}(B_i)|
                        \ge ((3-\rho_j)|I|-\epsilon)/\lambda .          \tag{5}
\]
This covers *all* choices of true positive source representations, including maximally reusing source values. For \(j\) sufficiently large the rate approaches \((3-\rho)/(2\rho)\), roughly 450,000 distinct assigned source addresses per target in the Hall sense. At the original \(m\) using \(L=N^{4\rho+o}\) the analogous rate is roughly half as large. If one reveals an entire opposite original word so \(t\) is known, the common \(A\) can instead be omitted; (1) with \(r=j\) pays the extra \(\rho_j j\) in the numerator but then the union bound is on the \(B_i\) only. These estimates are in addition to the existence and relative multiplicity of the source representations, not substitutes for those facts.

**Limit.** At arbitrarily large fixed \(m\) the \(j^2\) address slots of a positive-prefix circuit can still exceed this linear expansion requirement by a large factor. Hall assignment does not guarantee disjoint actual repair words or algebraic independence of assigned labels. A new arithmetic contradiction to these expanding and erasure-stable true relations is needed. This result gives a quantitative target for proposed 'shared dictionary' compression strategies and keeps the full mixed physical information, but does not close unrestricted Slopes. No ready external proof or Lean claim.
