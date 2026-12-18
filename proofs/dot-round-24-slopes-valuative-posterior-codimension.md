# Slopes XXIV: valuative codimension on the actual posterior, beyond torus translates

**Proved inverse under uniform failure, not unrestricted Slopes.** An arbitrary algebraic family of simultaneously guard-realizable slopes, even a nonlinear one, must have logarithmically growing codimension in the true multiplicative torus. This uses a single full-rank function-field valuation, not the assertion that codimension counts physically disjoint packets. All ranks are over the rationals. Work with numeric positive rational slopes, $Q=N^2$ points per row, $\rho=1/300000$, and fixed $m\ge2$.

## The full-rank valuation lemma

Let $\Gamma$ be a free abelian group of rank $d$, $T=\operatorname{Spec} k[\Gamma]$, $k=\overline{\mathbb Q}$. Let $r_i\in\Gamma$ be a finite list of distinct characters. Fix $w_i\in\mathbb Q^h$. Let $\mathcal R\subset T$ consist of those $t$ for which linear forms $X_t,Y_t$ exist over $k$ with
\[
  X_t(w_i)\ne0,\qquad Y_t(w_i)=r_i(t)X_t(w_i)\quad\text{for all }i.
\]
Let $C$ be ANY irreducible closed subvariety on which $\mathcal R$ is Zariski dense; write $s=d-\dim C$. There is a saturated subgroup $D\le\Gamma$ of rank $s$ such that the entire list $r_i$ lies in at most $h^2$ cosets of $D$. In particular this applies to every irreducible component of the closure of $\mathcal R$, including ones passing through the actual point. The conclusion refers to indices in the true group $\Gamma$, not the numerical values obtained by evaluating at unrelated torus points.

Proof. The rank conditions on the row matrix $(-r_i w_i,w_i)$ and each augmented guard row $(w_i,0)$ show constructibility. At the generic point of $C$, over $F=k(C)$, one can solve the homogeneous equations and avoid each zero-guard hyperplane simultaneously. Indeed the matrix ranks and augmented ranks agree with those on a nonempty open subset of $C$, and the finitely many proper hyperplanes cannot cover an $F$-vector space. (When $C$ is a point use the same argument over $k$.)

Set $n=\dim C$. A subset of $n$ restricted coordinate characters $f_1,\ldots,f_n$ is a transcendence basis: coordinate characters of any basis of $\Gamma$ generate $F$ as a field. Endow $k(f_1,\ldots,f_n)$ with the monomial valuation taking $f_j$ to the standard basis vectors in lexicographically ordered $\mathbb Z^n$ and trivial on $k$ (take the least exponent in a nonzero Laurent polynomial and extend by subtraction to fractions). Extend this valuation to $F$, a finite algebraic extension. We use only the standard extension theorem for valuations in algebraic extensions. For explicit rank control, any $u\in F^\times$ satisfies a nonzero polynomial relation over the rational function field; the minimum of the valuations of its nonzero terms must repeat, so a nonzero integral multiple of $v(u)$ belongs to $\mathbb Z^n$. Thus the restricted valuation map $\Gamma\to v(F^\times)$ has rational rank exactly $n$: it has at least $n$ independent images $v(f_j)$ and no larger rank. Its kernel $D$ is saturated of rank $d-n$. For $n=0$ take the trivial valuation.

In a $k$-vector space of dimension $h$ inside $F$, at most $h$ distinct values of $v$ occur on nonzero elements: a nonzero linear combination of elements of distinct values cannot cancel its unique minimum, because $v$ is trivial on $k^\times$. Each $r_i|_C$ is the quotient of a nonzero element in the $k$-span of the $h$ coefficients of $Y$ by one in the analogous span for $X$. Hence at most $h^2$ distinct values occur on these characters. Fibers of $v|\Gamma$ are precisely cosets of $D$, as required. This argument would not be justified by merely putting a random linear functional on the exponents and demanding that it be a valuation on an arbitrary nonlinear family.

## Applying the lemma to a common true physical dictionary

Assume $e=E_m(U)\ge N^{-2\rho m}$ for the original uniform physical law $U$. Put $a=e^{1/(2m)}$, $c=2m-1$, $L=\lceil N^{2\rho}(\log N)^6\rceil$, $b=cL$. By [pin-free quadrature at one target slot](dot-round-23-slopes-pinfree-terminal-quadrature.md), fix a signed dictionary of $b$ actual records (distinct source rows, one point each) which recovers a set of actual records $A$ of original one-slot collision-posterior probability $1-o(1)$. The one-slot marginal is the same at every signed position by within-shore symmetry and shore interchange. Every record has posterior probability at most $N^\rho/N^3$, by the Fourier bound $e^{1-1/(2m)}$ on the unconditioned chance of success with that slot fixed. Discard from $A$ any row having fewer than two represented points. This loses at most $N\cdot N^\rho/N^3=o(1)$ posterior mass. Call the remaining row set $S$, so the event that **all** $2m$ slots lie on $S$ has posterior probability $1-o(1)$.

For each $r\in S$, choose words representing two distinct actual points of this row in the same dictionary. Their difference $w_r$ is an integer word with $\|w_r\|_1\le 2c$, annihilated by the source slope exponent map. Its coordinate forms obey $X(w_r)\ne0$ and $Y(w_r)=rX(w_r)$. Work in the span $W$ of these chosen differences and put $h=\dim W\le b$ (projection to pivot positions preserves rationality). Take $\Gamma=\langle r:r\in S\rangle$ or the full original true slope group, as preferred. The actual character evaluation is a point of the corresponding realization locus $\mathcal R$. Any $C$ as above yields $S$ in at most
\[
   B\le h^2\le N^{4\rho+o(1)}
\]
cosets of a common rank-$s$ group in the original prime valuation lattice. In particular we need neither small free-address rank nor genericity of the actual rational numbers. The same row set $S$ still carries nearly the entire conditional collision law, not just a counting-density slice.

### Fourier recombination on the same law

Let those cosets have $M_j$ retained rows each; $\sum_j M_j\le N$. Write $U_j$ for the uniform law on all $Q$ original points of each of those rows and $U_S=\sum_j(M_j/N)U_j$ for the unnormalized restriction. Positivity on the true collision event gives $\|\widehat U_S\|_{2m}^{2m}\ge(1-o(1))e$. Use the [physical rank-slice estimate (1)](dot-round-21-slopes-uniform-finite-endpoint.md) with $p=2m-1$:
\[
 \|\widehat U_j\|_{2m}
 \le M_j^{-1/(4m)}
 \big[Q^{-1/2}+p^{s/2}M_j^{-1/4}Q^{-1/(4m)}\big].
\]
The rank bound applies to an affine coset because pivot primes distinguish all different slopes in the slice. Triangle inequality followed by $\sum_j M_j^{1-\theta}\le B^\theta N^{1-\theta}$ yields
\[
 (1-o(1))a\le
 Q^{-1/2}(B/N)^{1/(4m)}
 +p^{s/2}Q^{-1/(4m)}(B/N)^{(m+1)/(4m)}.              \tag{1}
\]
The first term is $o(N^{-\rho})$. Since $a\ge N^{-\rho}$, $Q=N^2$, every such component satisfies
\[
 \boxed{\displaystyle
  s\ge\frac{2\log N}{\log(2m-1)}
     \left[\frac1{2m}+(1-4\rho)\frac{m+1}{4m}
                        -\rho-o_m(1)\right].}           \tag{2}
\]
One may substitute the actual $B$ or $h^2$ in (1). In particular unrestricted failure forces the closure of the **simultaneously guarded, true-posterior** realization locus to have codimension $\Omega_m(\log N)$ at the actual point. This is stronger than the codimension obtained by simply packing determinants and dividing the total Newton rank by the largest witness width. It applies to nonlinear generic realization families as well as torus translates. It does not assert (2) for arbitrary components of a larger unguarded determinantal variety.

**Limit.** Codimension $\gg_m\log N$ is not nonexistence of a rational point; the true multiplicative rank of a relevant dictionary can be as large as $b=N^{2\rho+o(1)}$. A lower bound on the dimension of a guard-realizable family through the actual rational tuple, or a separately proved arithmetic exclusion on all remaining exceptional specializations, is missing. This note gives no such generic lift, no Lean certificate, and no full uniform AC.