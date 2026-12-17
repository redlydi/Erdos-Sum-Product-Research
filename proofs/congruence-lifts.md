# Lifting between residues of sums and products

**PROVEN.** Congruence data supplies exact relations between additive and multiplicative fibers, and an entropy bound for pooled residue probes in the [congruence core](congruence-core-of-counterexamples.md). These are universal but do not yet exclude that core under both deficits.

## Product plus the sum at double precision

Let \(D\ge1\) and \(S=x+y,\ Z=xy\) for two integers. Knowing \(S\bmod D^2\) and \(Z\bmod D^2\) determines the unordered **local** residue pair
\[
 \{x\bmod p^e,\ y\bmod p^e\}\qquad(p^e\Vert D).
\]
Indeed for any other pair \(x',y'\) giving the same data,
\[
 (y'-x)(y'-y)
 = y'[(x'+y')-(x+y)]+xy-x'y'\equiv0\pmod{p^{2e}}.
\]
At least one factor on the left has valuation \(\ge e\). The residue of \(y'\) is therefore one of the original two, and subtraction recovers the residue of \(x'\). Neither oddness nor coprimality is needed. The local orientations may differ across primes; one must not conclude that a single global unordered pair modulo \(D\) is determined.

For arbitrary random positive integer \(X,Y\), let \(S=X+Y,\ Z=XY\). With the entire product known, the conditional uncertainty in \(Y\bmod D\) not accounted for by \(S\bmod D^2\) is at most \(\omega(D)\) bits:
\[
 H(Y\bmod D\mid Z)
 \le H(S\bmod D^2\mid Z)+H(Y\bmod D\mid Z,S\bmod D^2)
 \le H(S\bmod D^2\mid Z)+\omega(D).
\]
The last cost can be restricted to the expected number of unequal local residue pairs. If labeled valuations of both operands on these primes are given, an unequal valuation with minimum below \(e\) fixes its local orientation, so no orientation bit is needed there. If both valuations are at least \(e\), both residues are zero.

## Product fibers inside a congruence class

Conversely let \(x'y'=xy\) and suppose \(x'\equiv x\), \(y'\equiv y\pmod M\). Then \(xy\) and the two labeled residues determine \(x+y\) modulo
\[
 L=\prod_{p^e\Vert M}p^{\,e+\min(e,v_p(x-y))-\min(e,v_p(x),v_p(y))},
\]
where \(v_p(0)=+\infty\); the exponent is determined by the labeled residues modulo \(M\). To prove it, swap the operands locally if necessary so \(a=\min(v_p(x),v_p(y))=v_p(x)<e\). Then \(v_p(x')=a\) and
\[
 (x'+y')-(x+y)=\frac{(x'-x)(x'-y)}{x'}.
\]
Its valuation is at least \(e+\min(e,v_p(x-y))-a\). If both operands have valuation at least \(e\), the claimed exponent is just \(e\), automatic from their residues.

In particular for \(B\subseteq b+M\mathbb Z\), let \(g=\gcd(b,M)\). Each product fiber from \(B^2\) has all of its sums in a single residue class modulo \(L=M^2/g\). Since given exact sum and product there are at most two ordered operand pairs, one gets
\[
 |BB|\ge\frac{|B|^2}{2\max_{s\bmod L}|(B+B)\cap(s+L\mathbb Z)|}.
\]
Thus a polynomially small product set forces nearly all its popular fibers to use additive residue classes with polynomially many distinct sums. As a secondary bound, if \(B\) has minimum \(m>0\) and diameter \(W\), then within one product \(z\) all sums lie in an interval of length \(W^2/(4m)\), by \(S-2\sqrt z=(\sqrt x-\sqrt y)^2\). Its fiber size is at most \(2(1+g W^2/(4mM^2))\). There is no height restriction in the congruence or maximum-class bound; the interval estimate is only an optional improvement.

## Pooled residue probes, without independence between tests

Let \(B\subseteq A\) lie in \(b+M\mathbb Z\), \(X\) uniform on \(A\), \(Y\) uniform on \(B\), independently. Choose distinct primes in \(P\), powers \(p^{t_p}\), and one specified residue at each power. Let \(R(Y)\subseteq P\) be the mask of tests that \(Y\) passes, put \(D_R=\prod_{p\in R}p^{t_p}\), \(D=\prod_{p\in P}p^{t_p}\), and \(q=\min_{p\in P}\Pr(p\in R)\). Then
\[
 H(X+Y)\ge \log |B|+H(X\bmod M)
          +q\,H(X\bmod D\mid X\bmod M)-H(R\mid X+Y).
\]
To see this, \(X+Y\) and \(R\) specify the residues of \(X\) modulo \(M,D_R\). Given those residues and the mask, the operands remain independent; conditioning further on \(X\) shows that the conditional entropy of the sum is at least \(H(Y\mid R)\). Use \(H(R)+H(Y\mid R)=\log |B|\) and subtract \(H(R\mid X+Y)\). Finally for every fixed \(R\), expand \(H(X\bmod D_R\mid X\bmod M)\) in a fixed prime order. Omitting preceding tests not in \(R\) can only increase the conditional entropy of each present coordinate. Averaging gives at least \(q H(X\bmod D\mid X\bmod M)\), by CRT, without an independence assumption on the mask.

The open issue is to force enough residue information **in actual high-multiplicity product fibers**, and with sufficiently little orientation or mask cost, to violate the core bound. Merely having many balanced tests and little information per dense residue restriction does not supply that input.
