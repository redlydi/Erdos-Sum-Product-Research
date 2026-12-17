# Dot-2: projective return powers versus physical two-step paths

**PROVEN.** Distinguished real operand pairs \(\{u,v\}\) yield a uniform-degree-of-freedom incidence problem for every iterate, and a stronger near-invariance exclusion when both true physical legs are retained. The results need no height assumptions. Neither converts two support deficits into near-total almost invariance.

In a finite positive rational set \(A\), let \(R_s(x)=s-x,\ I_p(x)=p/x,\ T=R_sI_p\), where \(s=u+v,\ p=uv\), \(u<v\) is a real operand pair. Treat these on \(\mathbb P^1(\mathbb Q)\). With \(f(x)=(x-u)/(x-v)\), \(f(Tx)=(v/u)f(x)\).

## Absolute incidence bound for every common iterate

For any family of \(g\) distinct such pairs and any positive integer \(k\), the number of ordered incidences \(x,y\in A,\ y=T_{u,v}^k(x)\) is
\[
  O\big((g |A|^2)^{2/3}+g+|A|^2\big)
\]
with absolute constant **independent of \(k\)**. In particular it bounds the corresponding true alternating path count when the intermediate values are also in \(A\). All intermediate values on a path of prescribed type are deterministic once the actual pin and initial operand are known.

Proof: distinct maps \(T_{u,v}^k\) have distinct unordered fixed-point pairs, and their graphs meet at at most two points. Finite pole removal gives at most two graph arcs per map. To verify the other half of the two-degrees-of-freedom hypothesis, let \(t=v/u>1\) and fix two distinct incidences \((x_i,y_i)\) on a candidate graph. Both \(x_i\)'s and both \(y_i\)'s are distinct by invertibility. The equation \(f(y)=t^k f(x)\), in homogeneous form also at actual fixed points, becomes
\[
 (1-t^k)xy+[(t^{k+1}-1)x+(t^k-t)y]u+t(1-t^k)u^2=0.
\]
The difference of the two equations is \(H+Ju=0\) with \(H=(1-t^k)\Delta(xy)\), \(J=(t^{k+1}-1)\Delta x+(t^k-t)\Delta y\). If \(\Delta(xy)=0\), \(J\) is nonzero as a polynomial (its top coefficient is \(\Delta x\ne0\)); it has at most three positive roots by Descartes, each leaving at most two \(u\). Otherwise \(J\ne0\) at any admissible \(t>1\). Substitute \(u=-H/J\) and clear \(J^2\); the result is a Laurent-free polynomial with fewer than 100 terms, regardless of \(k\). It is not identically zero: as \(t\to\infty\), \(u\sim\Delta(xy)/(t\,\Delta x)\), and a pair of identities would imply \((x_i-u)(y_i-tu)=t^{-k}(y_i-u)(x_i-tu)\) for both \(i\), hence \(y_1=y_2=\Delta(xy)/\Delta x\), a contradiction. Descartes gives an absolute bound on the number of positive \(t\), and \(u\) is then fixed. Apply [Pach–Sharir's two-degrees-of-freedom incidence theorem](https://doi.org/10.1017/S0963548397003192) to points \(A\times A\) and the graph arcs. Wolfram expanded the cleared projective equation to the exact identity 0 in free symbolic variables.

## At most one near-preserving physical pin

There is an absolute \(\eta>0\) such that, for **any** finite set \(S\subset\mathbb P^1(\mathbb Q)\), at most one unordered positive pair can have both \(|S\cap R_s S|>(1-\eta)|S|\) and \(|S\cap I_p S|>(1-\eta)|S|\). Thus at most one genuine pin in \(A\) can have over \((1-\eta)|A|\) two-step paths whose intermediate value \(p/x\) and final value \(s-p/x\) both belong to \(A\).

Given two different unordered fixed pairs, there are two hyperbolic maps with disjoint fixed pairs in the group of the four involutions. If the pairs are disjoint, use their products. If they share one point \(w\), call the other points \(a,a'\). Either of the second pin's involutions sends \(w\) to \(a'\), and at least one does not fix \(a\): their respective positive fixed points \(s'/2,\sqrt{p'}\) differ. Such an involution cannot send \(a\) to \(w\) because the preimage of \(w\) is \(a'\). So its image of the first pair is disjoint from that pair; conjugate the first hyperbolic map by this involution. Large powers with disjoint fixed-point pairs generate a free group by ping-pong. Embed \(\mathrm{PGL}_2\) in \(\mathrm{GL}_3\) via the action on traceless matrices; the [strong Tits alternative](https://arxiv.org/abs/0804.1395) gives two freely generating words of length at most a universal \(D(3)\) in the four involutions and the identity.

The action of this free group on projective points has cyclic or trivial stabilizers, since a point stabilizer is solvable and a solvable subgroup of a free group is cyclic. Each component of its labelled Schreier graph has at most one independent cycle, so an induced finite set \(S\) has at most \(|S|\) internal undirected edges, counting loops/multiple edges in the usual Schreier multigraph. Of its \(4|S|\) oriented transitions at least \(2|S|\) leave (symmetry handles inverses), so one of the two generators moves at least \(|S|/2\) points out. If all four involutions moved fewer than \(\eta |S|\) points out, a word of length \(\le D\) moves fewer than \(D\eta |S|\) by a union bound along prefixes. Set \(\eta=1/(2D)\). A single exceptional pin does occur: take \(u=1,v=2\), the two anchors and \(f^{-1}(-2^j)\) for \(-L\le j\le L\), all positive. In integer \(j\) coordinates the involutions act by \(j\mapsto-j\) and \(j\mapsto-1-j\). Scaling gives positive integers.

Consequently any fixed law \(\sigma\) on different actual pins, followed by a uniform choice of the two involutions and by 1/2 laziness, has conductance at least \(\eta(1-\max\sigma)/4\) on its projective action. The usual reversible lazy Cheeger estimate gives \(\Pr_{\mathrm{unif}\,S}\{X_k\in S\}\le[1-\eta^2(1-\max\sigma)^2/32]^k\). This is a fixed-rate return-loss statement for the physical maps; it does not yield an exponent proportional to \(k\log n\).

## The intermediate operand cannot be dropped

For any fixed numbers of requested pins and iterates, and any small loss, there are examples with that many almost-complete **endpoint** returns for all those iterates at once. Set \(u=1,v_i=2^i\), \(1\le i\le r\). In coordinate \(w=1/(x-1)\) the map is \(w\mapsto(w+1)/2^i\). Take
\[
 W=\{(j+1/Q)/2^a:0\le a<L,\ 1\le j\le M\},\qquad Q=2^{L+1}-1.
\]
Layers are disjoint: equality between layers would imply \(Q\mid2^a-2^b\) for distinct indices in this range. Except for fractions at most \(r/L+2^L/M\) near the ends, \(T_i\) takes the index pair \((a,j)\) to \((a+i,j+2^a)\) inside \(W\). For any fixed bounded iterate the lost fraction is at most that iterate times the one-step loss. Add the anchors \(1,2^i\) to \(\{1+1/w:w\in W\}\), then clear denominators by one scaling, which conjugates all maps and preserves the incidences. Choosing \(L,M\) sufficiently large gives arbitrarily many near-full endpoint-preserving actual pins even though the previous theorem permits only one with both involutions near-preserving. Small sum and product supports have not been established for this fixture.
