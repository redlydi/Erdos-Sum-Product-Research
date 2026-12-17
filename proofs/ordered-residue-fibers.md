# Ordered residue fibers for signed sums and shifted products

**PROVEN.** A nested divisibility test bounds the ambiguity of an arbitrary restricted set of pairs. In particular it applies simultaneously to signed sums and to shifted products, without assuming complete multiplication blocks, low prime support, or bounds on the sizes of the elements. No priority or formal verification is claimed for this proof.

## Ordered tests with individual list sizes

Let \(A,B\) be finite, \(E\subseteq A\times B\) nonempty, and \(F:E\to\Omega\). Give every \(y\in B\) a level \(j(y)\) in a totally ordered set. For each level \(j\) let \(\phi_j:A\to S_j\) and \(\psi_j:\Omega\to S_j\) be maps such that
\[
 j(y)\ge j\ \Longrightarrow\ \psi_j(F(x,y))=\phi_j(x)\qquad((x,y)\in E).
\]
Write \(L(x,j)=|\{u\in A:\phi_j(u)=\phi_j(x)\}|\), and assume that for fixed \(x\) and \(z\) there are at most \(D\) values of \(y\) with \((x,y)\in E\) and \(F(x,y)=z\). Then, for uniform \((X,Y)\in E\),
\[
 \log |F(E)|\ge \log |E|-\log(eD)-\mathbb E\log L(X,j(Y)).
 \tag{1}
\]
Any fixed logarithm base works. If one instead uses only edges with \(L(x,j(y))\le K\), then the corresponding image has size at least the number of these edges divided by \(DK\), with no factor \(e\).

To see this, fix an output \(z\) and sort its \(s\) preimages by increasing level, breaking ties arbitrarily. At rank \(i\) all \(s-i+1\) suffix edges have their first coordinates in the same \(\phi_{j(y_i)}\) fiber as \(x_i\). Since each first coordinate appears at most \(D\) times, \(L(x_i,j(y_i))\ge (s-i+1)/D\). Thus the sum of the log-list sizes across the \(s\) preimages is at least \(\log(s!)-s\log D\ge s\log(s/(eD))\). Averaging over outputs bounds \(H(X,Y\mid F(X,Y))\), since each conditional law is uniform on its fiber. This gives (1). For the uniform-list cutoff, take \(i=1\) within each fiber of the restricted edges. In particular this counts injectively if \(D=K=1\).

## Applying a single edge set to both operations

Take finite positive integers \(A,B\) and a chain of positive moduli \(M_0\mid M_1\mid\cdots\mid M_h\). Assign \(j(y)\) with \(M_{j(y)}\mid y\). For signed sums \(F(x,y)=x\pm y\), use \(\phi_j(x)=x\bmod M_j\) and \(\psi_j(z)=z\bmod M_j\). For shifted products \(F(x,y)=(x+t)(y+t)\), with \(t\in\mathbb Z\) and \(-t\notin A\), let
\[
 M'_j=M_j/\gcd(t,M_j).
\]
All later levels have \(M_j\mid y\), so from the output modulo \(M_j\) one obtains \(t x+t^2\bmod M_j\). This reveals \(x\bmod M'_j\): on possible outputs subtract \(t^2\), divide by \(g=\gcd(t,M_j)\) in the congruence, and invert \(t/g\bmod M'_j\). For \(M'_j=1\) take the constant test, including when \(t=0\). Multiplication by nonzero \(x+t\) recovers \(y\) from \(x,z\), so \(D=1\).

Since \(M'_j\mid M_j\), list sizes modulo \(M_j\) do not exceed those modulo \(M'_j\). Thus with \(L_t(x,y)=|\{u\in A:u\equiv x\bmod M'_{j(y)}\}|\) and any \(E\subseteq A\times B\), each of the three images on \(E\) has size at least
\[
 \frac{|E|}{e\,\exp\big(\mathbb E_{(X,Y)\in E}\ln L_t(X,Y)\big)}.
\]
If \(\gcd(t,M_h)=1\) the *same* lists work without any loss of modulus for every such shift \(t\). No restrictions on \(F\) away from \(E\) enter the proof. More generally congruence-dependent selectors can use a separate chain on each class of \(B\): condition on that class in the entropy proof, paying its label entropy in (1).

## Consequences

* **Bounded valuation fibers.** For \(q\ge2\) put \(v_q(a)=\max\{j:q^j\mid a\}\), not requiring \(q\) to be prime. Suppose \(A\) has \(n\) elements, each \(v_q\)-fiber has size at most \(K\), and \(\gcd(t,q)=1\), \(-t\notin A\). Choose \(E=\{(x,y):v_q(x)<v_q(y)\}\). Congruence modulo \(q^{v_q(y)}\) preserves the valuation of \(x\), so the list size is at most \(K\). Therefore each of \(A+A\), \(A-A\), and \((A+t)(A+t)\) has at least \(n(n-K)/(2K)\) elements. If \(K=1\), all the \(n(n-1)/2\) ordered edges with rising valuation have distinct shifted products (and distinct signed sums). The units of the numbers in \(A\) may be completely arbitrary.
* **Unbounded valuation fibers and variable lengths.** For a prime \(p\) and \(t\ne0\), on an edge with \(v_p(y)>v_p(t)\) the relevant modulus is \(p^{v_p(y)-v_p(t)}\). If at least \(n^{2-o(1)}\) edges have list size \(n^{o(1)}\), we obtain exponent \(2-o(1)\) simultaneously for the three operations, even when some whole valuation fibers are of polynomial size. The same conclusion holds if \(E\) has \(n^{2-o(1)}\) edges and the mean log-list size is \(o(\log n)\). Such hypotheses need not assume any factorization pattern in the unit parts. For instance use \(n=2m\), choose \(m\) positive odd representatives with distinct odd residues modulo \(2^h\), \(2^{h-1}\ge m\), and \(m\) arbitrary distinct positive multiples of \(2^h\). Cross edges have list size one for every odd \(t\ne-x\); both halves may each have a single valuation.

The criterion is additive and invariant under the stated modular substitutions, not an unconditional lower bound on how frequently the short lists occur for arbitrary sets.
