# Sharp orientation and overlap costs with sparse prime marginals

**PROVEN.** Even if a signed sumset is small and individual primes occur with vanishing probability, knowing the product can leave almost two bits of support orientation per selected prime. Overlapping primes contribute a separate exponent ambiguity. This is not a counterexample to exponent \(2-o(1)\).

Take \(M\ge8r\) distinct primes \(p_1,\dots,p_M\), put \(P=\prod_i p_i\), and let \(L\ge2\). Let \(G\) be the integers obtained by choosing exactly \(r\) of those primes, with independent exponents from \(\{L+1,\ldots,2L\}\). Fix an integer \(a\ge2\), let \(T=P^{2aL}\), take \(B\) the primes in \([T,2T]\), and set \(A=BG\). The representation of an input is unique by prime factorization and \(n=|B|\binom Mr L^r\); none of the primes of \(B\) divide \(P\). Each \(p_i\) occurs with probability \(r/M\); each prime of \(B\) with probability \(1/|B|\). Since \(\max G\le P^{2L}=T^{1/a}\), the prime count \(|B|\gg T/\log T\) implies \(\max(|A+A|,|A-A|)\le4T^{1+1/a}\le n^{1+1/a+o(1)}\).

For independent uniform \(X,Y\in A\), let \(K_X,K_Y\) be their supports on the first \(M\) primes, \(I=|K_X\cap K_Y|\), \(Z=XY\). The valuation ranges for singleton and overlapping primes in \(Z\) are disjoint, so \(Z\) reveals the overlap and the singleton locations but not the singleton orientations. Exactly \(\binom{2(r-I)}{r-I}\) orientations are consistent, all equally likely. Conditional on the product, their choice is independent of the positive exponent splits on overlapping primes and of the large-prime labels. Therefore
\[
\begin{aligned}
 H(K_Y\mid Z)&=\mathbb E\log_2\binom{2(r-I)}{r-I},\\
 H((v_{p_i}(Y))_{i\le M}\mid Z)&=H(K_Y\mid Z)+(r^2/M) H(U\mid U+V),
\end{aligned}
\]
where \(U,V\) are iid uniform on \(\{1,\dots,L\}\) and \(\log_2 L-1\le H(U\mid U+V)\le\log_2 L\). Independence of the splits follows because all exponent choices before observing \(Z\) are independent and each observed exponent sum involves a different coordinate. Independently, the large-prime part costs \(1-1/|B|\) additional bits. Since \(\mathbb E I=r^2/M\), elementary Stirling bounds give
\[
 H(K_Y\mid Z)=2r-2r^2/M-\tfrac12\log_2 r+O(1).
\]
Indeed \(\log_2\binom{2j}{j}=2j-\tfrac12\log_2(1+j)+O(1)\) uniformly; the event \(I>r/2\) has exponentially small probability in \(r\), by a union bound over subsets of \(K_X\) of size \(\lceil r/2\rceil\) and \(M\ge8r\). On its complement \(\log_2(1+r-I)=\log_2 r+O(1)\).

Thus the linear orientation term in [rare-overlap decoding](rare-valuation-overlap.md) cannot in general be replaced by \(o(r)\) on sparse-marginal examples. The extra exponent cost has precisely the overlap coefficient \(\sum_{i\le M}\Pr(p_i\mid Y)^2=r^2/M\).
