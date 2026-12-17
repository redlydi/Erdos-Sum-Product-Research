# P-adic energy codes and a second near-quadratic criterion

**PROVEN.** These results use two distinct p-adic mechanisms. They give conditional-on-structure bounds for binary cubes, not an unrestricted cube theorem. No novelty or priority claim.

## Prefix codes for resonances

Assume the setup of [the p-adic Sidon criterion](padic-sidon.md), keeping distinct valuations and the spacing assumptions but allowing resonances. Let \(T_i\) be the candidates \(j>i\) of its sparse-resonance result and \(t_i=|T_i|\). Let \(E_+\) be the ordered additive energy of the full cube and \(E_{\rm prim}\) the energy of the ordered coprime representations (the second bound assumes pairwise coprime generators). Then
\[
 E_+\le 2^r+4\sum_{i=1}^r 2^{i-1}4^{r-i}(3/2)^{t_i},\quad
 E_{\rm prim}\le 1+4\sum_{i=1}^r 3^{r-i}(5/3)^{t_i}.
\]

**Proof.** Two pairs with different first single indices cannot represent the same sum: the first total discrepancy is no later than the smaller first single, so the earlier truncation has no single coordinates and its signed sum is zero, contradicting the nonzero required valuation. The same applies if exactly one pair has no single, and distinct no-single pairs have distinct sums \(2x\). Thus each remaining fiber of unordered pairs has a fixed first single \(i\). Orient every pair so that \(i\) belongs to its first member. Its code records one orientation bit at each \(j\in T_i\) whose total digit is 1, in increasing order.

Any two different pairs with the same sum have a first discrepancy \(k\) in their total digits, since otherwise the products would also match. The truncated factorization forces some \(j\in T_i\), \(j<k\), to be a single with opposite orientations. The totals, hence the positions recorded by both bit strings, agree up through \(j\). The strings therefore differ at a common position; neither is a prefix of the other. If a fiber has \(M\) members and their code lengths are \(D_\nu\), Kraft's inequality (disjoint binary cylinders) and Cauchy–Schwarz give \(M^2\le\sum_\nu 2^{D_\nu}\).

For all full-cube pairs oriented at \(i\), choose the \(2^{i-1}\) common prefixes. At each later candidate the aggregate weight is \(1+1+2+2=6\) for the four possible digits, instead of 4 at other positions. In a primitive pair the prefix is entirely absent and the aggregate weight is 5 instead of 3 at candidates. Multiplying by 4 changes squared unordered multiplicities to squared ordered multiplicities, except diagonal contributions counted separately. This proves the bounds.

In particular, the primitive energy conjecture holds if \(\max_i\{t_i\log_2(5/3)-i\log_2 3\}=o(r)\) or is bounded above by \(o(r)\). For example \(t_i\le2i+o(r)\) uniformly suffices. For the full cube the estimate gives \(E_+\le4^r2^{o(r)}\) if \(\max_i\{t_i\log_2(3/2)-i\}\le o(r)\); Cauchy–Schwarz yields \(|A+A|\ge2^{2r-o(r)}\).

**Residue sieve for candidates.** For odd \(p\), write \(u_i=(g_i-1)/p^{w_i}\bmod p\). An actual resonance also requires \(u_i u_j/u_k\in\{\pm1,\pm2\}\) in \(\mathbb F_p\) (in the primitive case only \(\pm1\)). Indeed the leading unit of the truncated factorization is \(\pm u_i u_j\), since all factors omitted from its leading term are \(1\bmod p\), and the restored \(k\)-term has leading unit \(\Delta u_k\). Thus candidates may be restricted accordingly. If \(p\ge7\), all \(u_i=3\) excludes even full collisions for any distinct positive valuations, including consecutive ones. At \(p=5\), all \(u_i=2\) excludes primitive collisions. Pairwise coprime generators of prescribed units and valuations exist: letting \(H\) be the product of earlier generators, take \(g_i=1+p^{w_i}Hc_i\) with \(1\le c_i<p\) and \(Hc_i\equiv u_i\bmod p\). These branch-specific conclusions do not bound primitive energy uniformly over all generators.

## Separating pairs by residues, without a resonance condition

Suppose \(p\ge5\) is prime and \(p\nmid \prod_i g_i\). Put \(w_i=v_p(g_i^{p-1}-1)\) and suppose all \(w_i\) are distinct. Here the generators need not be pairwise coprime. Let \(h\) count the distinct residues of cube members in \(\mathbb F_p^\times\). If at least one generator is not \(\pm1\bmod p\), then
\[
   \min(|A+A|,|A-A|)\ge \frac{|A|^2}{2h}\ge \frac{|A|^2}{2(p-1)} .
\]
More generally, for \(B\subseteq A\) let \(h_B\) count its residues and \(\kappa_B\) be the maximum size of one residue class modulo sign. Then \(\min(|B+B|,|B-B|)\ge |B|(|B|-\kappa_B)/h_B\) for nonempty \(B\).

**Proof.** The \((p-1)\)st powers of generators are \(1\bmod p\) with distinct valuations, so the leading-term formula from the preceding proof applied to their products shows injectivity of the digit encoding. Put \(u_i=(g_i^{p-1}-1)/p^{w_i}\bmod p\). For distinct \(x,x'\) having the same residue \(\alpha\), let \(i\) be the index of smallest \(w_i\) where they differ. Their power difference has valuation \(w_i\) and leading unit \(\Delta u_i\), \(\Delta=\pm1\): factor out common generators and expand. The cofactor of \(x-x'\) in the difference of \((p-1)\)st powers is \((p-1)\alpha^{p-2}\bmod p\), which is nonzero. Hence \(x-x'\) has valuation \(w_i\) and leading unit \(\alpha\Delta u_i/(p-1)\).

In a fixed pair of residues \((\alpha,\beta)\) with \(\alpha\ne\pm\beta\), the map \((x,y)\mapsto x\pm y\) is injective. For a collision of distinct pairs, \(x-x'=\mp(y-y')\ne0\) forces the same smallest differing valuation and then \(\alpha=\pm\beta\) by comparing the leading units. For any fixed signed value and residue \(\alpha\) of its first member, the residue \(\beta\) is determined. Thus each value accounts for at most \(h_B\) ordered pairs with residues unequal up to sign. There are at least \(|B|(|B|-\kappa_B)\) such pairs in \(B^2\). For the full cube with a generator not \(\pm1\), pair the two choices of that input digit in the first member for every fixed second member and other first digits. At least one choice has an eligible residue, giving at least \(|A|^2/2\) pairs. This also applies if a subcube of rank \(r-o(r)\) satisfies the hypotheses with \(p=2^{o(r)}\).

### Selector and tied valuations

Let \(B\) be generated by \(g_i\equiv1\bmod p\) and let \(A=B\cup tB\), where \(t\) is a positive integer with \(t\not\equiv0,\pm1\bmod p\). With distinct \(v_p(g_i-1)\) the map \(B\times tB\to B\pm tB\) is injective by the residue-pair proof, and \(|A\pm A|\ge |A|^2/4\) independent of \(p\).

Tied valuations are allowed under the following local hypothesis at each level \(w\): the map
\[
 ((\epsilon_i,\delta_i))_{v_p(g_i-1)=w}\longmapsto
 \sum_{v_p(g_i-1)=w} u_i(\epsilon_i\pm t\delta_i)\pmod p
\]
is injective for both signs, with \(u_i=(g_i-1)/p^w\bmod p\). In a hypothetical collision, take the earliest level where at least one of the two words changes. The common lower products in each summand are \(1\bmod p\). Divide the collision by \(p^w\) and reduce modulo \(p\); higher levels vanish and the displayed local map would identify distinct digits. This also proves injectivity of the single-product encoding. For example, with at most \(k\) generators in each level assign them distinct units from \(1,2,\ldots,2^{k-1}\) (powers of two), take \(t=2^k\) and a prime \(p>4^k\). The integers encoded at any level are all distinct for each sign, in an interval of length below \(4^k\). Thus the bound holds with an arbitrary number of such levels. If desired, impose pairwise coprimality including \(t\) in the preceding recursive generator construction by including \(t\) in the initial product \(H\).

The same argument gives a block statement without primality. For an integer modulus \(Q\ge2\), let \(B=\prod_{j=1}^R B_j\) with \(B_j\subset 1+Q^j\mathbb Z\) finite sets of positive integers, and let \(D_j=\{(b-1)/Q^j\bmod Q:b\in B_j\}\). For every integer \(t\) and fixed sign,
\[
 |B\pm tB|\ge\prod_{j=1}^R |D_j\pm tD_j|.
\]
Fix a representative pair for each local residue sum. For two sequences of local residue sums, all representative pairs before their first difference \(j\) are identical, and the two earlier products are \(1\bmod Q\). Expansion modulo \(Q^{j+1}\) shows the difference of the integer outputs is \(Q^j\) times the nonzero local residue difference modulo \(Q^{j+1}\). This proves injectivity from the sequences, with no bound on the sizes of the represented integers.
