# Reverse tests for affine collision energy

These are necessary tests for the [unrestricted affine collision statement](https://github.com/redlydi/Erdos-Sum-Product-Research/blob/49b2a83833b4fff0481165cdec04f0bc37db64c9/proofs/affine-collision-test.md); they are not counterexamples unless input sets satisfying the numerical obstruction are actually supplied. Write \(A^{(m)}\) for the \(m\)-fold product set and \(mX\) for the \(m\)-fold additive sumset.

## 1. Shifts: realize a popular-translation graph with a prescribed multiplicative marginal

Let \(Q\subset\mathbb Q_{>0}\), \(X,Y\subset\mathbb Q\) be finite, and \(N\ge2\). Put \(t=|X\cup Y|\) and
\[
E=\{(a,q)\in X\times Q:a+q\in Y\}.
\]
Suppose \(|E|\ge 3N^3t\). Then there is a configuration with \(N\) nonzero shifts and \(b=Nt\) covering centers, in the sense of Shifts (with its bound \(b\le N^B\) if this additional numerical restriction holds), whose labels have, **for every probability law**, collision energy at least
\[
 \big((m(N-1)+1)|Q^{(m)}|\big)^{-1}. \tag{R}
\]

Choose the shifts \(h_j=L+j\), \(1\le j\le N\), with a positive integer \(L\) such that all \(h_j/q\) indexed by \((j,q)\) are distinct. For unequal indices their equality is either impossible or forbids at most one \(L\). Take centers
\[
 c_{j,u}=h_j(M+u)\quad (u\in X\cup Y).
\]
Choose a single sufficiently large positive integer \(M\). For each \(h_j\) and each \((a,q)\in E\), propose the pair
\[
 x=h_j(M+a)/q,\qquad y=h_j(M+a+q)/q=x+h_j.
\]
These endpoints and centers are positive. Centers with the same \(j\) are distinct, and across different \(j\) their affine slopes in \(M\) differ, so a finite exclusion makes all centers distinct. Between different \((j,q)\) groups the affine slopes in \(M\) of the endpoints are distinct, so a further finite exclusion makes all such endpoints disjoint. Within one \((j,q)\) group first endpoints are distinct and second endpoints are distinct. Each edge shares an endpoint with at most two other edges (from \(a+q\) and \(a-q\)), so a greedy independent set retains at least a third. Thus each shift gives at least \(|E|/3\ge b N^2\) pairwise disjoint pairs, which we can truncate to exactly \(bN^2\).

Cover the chosen endpoints by their displayed centers with normalized value in \(C=\{1/q:q\in Q\}\). The labels are \((h_j,1/q,1/q)\), so their \(m\)-fold support has size at most \((m(N-1)+1)|Q^{(m)}|\). Cauchy–Schwarz gives (R), regardless of the choice of distribution and of truncation.

**Consequence.** For fixed \(0<\delta<1\), let \(A\subset\mathbb Q_{>0}\), \(n=|A|\), and assume \(|A+A|\le n^{2-\delta}\). Use \(Q=X=A\), \(Y=A+A\), \(N=\lfloor n^{\delta/4}\rfloor\). For all sufficiently large \(n\), \(|E|=n^2\), \(t\le 2n^{2-\delta}\), and \(3N^3t\le6n^{2-\delta/4}\le n^2\); also \(b=Nt\le N^{\lceil9/\delta\rceil}\). Hence at each of the arbitrarily large fixed moments provided by unrestricted Shifts for this fixed \(B\), it would follow, uniformly for large \(n\) in this class, that
\[
 |A^{(m)}|>\frac{N^{2\rho m}}{m(N-1)+1}.
\]
Conversely, an asymptotic family violating this necessary inequality at one fixed moment and fixed \(B\) for unbounded \(N\) would refute the quantified assertion. Indeed on a compact probability dual, \(E_k(\mu)=\int|\widehat\mu|^{2k}\), and \(E_k(\mu)^{1/k}\) is nondecreasing in \(k\) by Hölder. After infimizing over laws the same monotonicity holds. Thus if every law on a configuration fails at moment \(m_0\), the same configuration fails at **every** larger moment. Conversely, success at arbitrarily large fixed moments ensures success at every fixed moment, by choosing a larger good moment before taking \(N\) large. A failure at only one bounded \(N\) still does not refute (AC). No such asymptotic input family is supplied here.

## 2. Slopes: global disjointness can be enforced at small support cost

Let \(R=\{r_1,\ldots,r_N\}\subset\mathbb Q_{>0}\) be distinct and suppose \(X,Y\subset\mathbb Q\) are such that each \(r_j\) has at least \(N^2\) pairs in \(X\times Y\) satisfying \(y=r_j x\). Pairs may originally share coordinates across slopes. Then there is an admissible Slopes configuration whose collision energy, for every law, is at least
\[
 \big((m(N-1)+1)^2\,|mX|\,|mY|\,|R^{(m)}|\big)^{-1}. \tag{S}
\]
For each \(j\) choose \(N^2\) pairs and send \((x,y)\) to \((x+Lj,y+Mj)\). Choose rational \(L,M\) outside finitely many forbidden values, so first coordinates and second coordinates separately are distinct across slopes. Within a slope they were already distinct because \(r_j>0\). The new intercept is \(Mj-r_jLj\). The two additive supports of \(m\)-fold label sums are contained in \(mX+L\{m,\ldots,mN\}\) and \(mY+M\{m,\ldots,mN\}\) and their multiplicative support is contained in \(R^{(m)}\), proving (S) by Cauchy–Schwarz. This does not produce small simultaneous sum and product supports, but shows why merely invoking original endpoint disjointness cannot rule them out.

## Status

Both constructions are deterministic and the support lower bounds apply to **every** law, not just the uniform law. They identify what an actual counterexample would require; they neither exhibit one nor prove unrestricted (AC).