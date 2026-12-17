# Slopes from an ambient ratio set, and a sharper reverse test

Continuation of [the p-adic tree](dot-ac-valuation-trees.md), [growth ladders](dot-ac-growth-ladders.md), and [inverse popularity](dot-ac-inverse-popularity.md). These are necessary restrictions or sufficient certificates, not a proof of unrestricted Slopes.

## 1. Ambient multiplicative structure of slopes is enough

Let \(D_0\ge1\) and integer \(m\ge1\) be fixed. There is \(\kappa=\kappa(D_0,m)>0\) such that the following holds for all large \(N\). If the set \(R\) of the \(N\) slopes is contained in \(T/T\), where \(T\subset\mathbb Q_{>0}\), \(|T|\le N^{D_0}\) and \(|TT|\le N^\kappa|T|\), then (AC) holds. The slopes themselves can have large doubling; no height, span-rank, or sparsity bound is imposed on the input. The rate by which any slopes are popular on \(T\) is not used.

Set \(P=T/T\), \(K=|TT|/|T|\). Plünnecke–Ruzsa gives \(|P|\le K^2|T|\) and \(K_P=|PP|/|P|\le K^4\), since \(|P|\ge|T|\). Apply [Pálvölgyi–Zhelezov, Theorem 1.1](https://arxiv.org/abs/2003.04648) to the prime valuations of \(P\). With a fixed query parameter \(\epsilon>0\), it produces \(U\subset P\), \(|U|\ge |P| K_P^{-4/\epsilon}\), of valuation query depth at most \(\epsilon\log_2 |P|\); the exponent \(4/\epsilon\) works for both versions of the cited theorem.

Each pair in \(R\times U\) produces a product in \(PP\). A product fiber has at least \(N|U|/|PP|\ge N K_P^{-1-4/\epsilon}\) pairs. Its first coordinates are in \(R\cap z/U\) for the corresponding fixed \(z\), with no repeats. This set inherits valuation query depth from \(U\), since multiplication by \(z\) and inversion only relabel answers. Fix \(C_m=4^m\) as in the tree inequality. Choose \(0<\epsilon<1\) small so \(2\epsilon(D_0+2)\log_2 C_m\le1/4\). Then choose \(\kappa\le1\) small so \(4\kappa(1+4/\epsilon)\le1/4\). There are at least \(N^{3/4}\) selected slopes and their depth is at most \(\epsilon(D_0+2)\log_2 N\). Hence their weighted leaf sum is at least \(N^{1/2}\), more than \(N^{4\rho}\) for the original \(\rho\). The p-adic tree bound gives (AC).

In particular, at a fixed moment, **any** polynomial-size scalar witness \(T\) on which all slopes are popular must have polynomial multiplicative doubling if Slopes fails (AC). This complements [the cross-doubling bound](dot-ac-witness-cross-doubling.md), which forces additive doubling of that same witness.

## 2. A finite-scale version on the witness, without first-step doubling

One can replace the small doubling assumption by \(|T^{(2^j)}|\le N^{D_0}\) at a sufficiently large fixed scale \(j=j(D_0,m)\). Normalize by a member of \(T\) so that the normalized \(T\) contains \(1\), without changing \(T/T\) or any product-set cardinality. The nested dyadic scale sizes telescope, so at one scale \(P_0=T^{(2^i)}\), \(0\le i<j\), one has \(|P_0P_0|/|P_0|\le N^{D_0/j}\), \(|P_0|\le N^{D_0}\), and \(T/T\subset P_0/P_0\). Choose \(D_0/j\le\kappa\) from §1 and apply it with \(P_0\). Thus failure forces fast growth of the scalar witness at the specified scale, not just of the actual slope set. This conclusion is still a necessary condition, not an exclusion of all witnesses.

## 3. Shared offsets sharpen the reverse Slopes construction

In the reverse [Slopes test](dot-ac-reverse-tests.md), \(R=\{r_1,\ldots,r_N\}\) and each \(r_j\) has at least \(N^2\) raw pairs \(y=r_j x\) in \(X\times Y\). As before, translate the pairs on line \(j\) by \((Lj,Mj)\) with generic rational \(L,M\) to make actual endpoints separately disjoint. In an \(m\)-fold sum of labels, both coordinates use **the same index total** \(J=\sum j\). Consequently the full mixed support size is bounded by
\[
 (m(N-1)+1)\,|mX|\,|mY|\,|R^{(m)}|,
\]
rather than the square of the first factor. Cauchy–Schwarz gives the reciprocal as a lower energy bound for every law. In particular one may take \(X=A\) and \(Y=RA\) for any positive rational \(A\) of size at least \(N^2\). This only tests a possible counterexample family. No family satisfying the needed support upper bounds at all sufficiently large fixed moments is asserted.

The ambient witness argument was independently checked. The unresolved case includes large and fast-growing scalar witness supports for which no short valuation tree is known.