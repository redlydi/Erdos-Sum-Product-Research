# All-moduli residue regularity without a product deficit

**PROVEN.** Even checking every composite modulus and every near-full congruence core cannot rule out the residue pattern established in [the congruence-core theorem](congruence-core-of-counterexamples.md) using the additive hypothesis alone. This strengthens the [fixed CRT shadow obstruction](local-shadow-obstruction.md); the sets below have maximally many products, so they do not refute the use of genuine multiplicative ambiguity.

For every rank \(r\ge2\) there is a positive integer set \(A=\{b+\sum_{i=1}^r\epsilon_i t_i:\epsilon\in\{0,1\}^r\}\) of size \(n=2^r\), with \(|A+A|=3^r\) and \(|AA|=\binom{n+1}{2}\), having the following properties. Every residue class \(B=A\cap(a+M\mathbb Z)\) of size \(>2\) is a subcube, say of dimension \(d\). There are at least \(d\) designated primes each dividing exactly half the elements of \(B\). For all \(D\ge1\), writing \(X,Y\) for independent uniform on \(A,B\), respectively,
\[
 H(X\bmod D\mid X\bmod M)
 \ \le\ \left(1+\frac1{d-1}\right)
    \left[-\log_2\max_{v}\Pr(Y\equiv v\bmod D)\right].
\]
The coefficient tends to one uniformly on all near-full classes.

## Construct the binary offsets

Take \(K\ge9^r\) large enough to contain \(r\) distinct anchor primes \(p_1,\dots,p_r\). For every prime \(p\le K\), prescribe the \(r\) valuations \(v_p(t_i)\) to be a permutation of \(0,\dots,r-1\); at \(p_i\) set the \(i\)-th valuation to zero. This can be imposed by congruences \(t_i\equiv p^{v_p(t_i)}\pmod{p^{v_p(t_i)+1}}\).

Inductively choose positive integers \(t_i>4\sum_{j<i}t_j\) with these prescriptions and with the additional condition that, for every prime \(p>K\), no two nonparallel nonzero forms \(u\cdot t,v\cdot t\), \(u,v\in\{-1,0,1\}^i\), vanish modulo \(p\). Pairs of forms with \(u_i=v_i=0\) are covered by induction. For the other pairs a simultaneous zero requires \(p\) to divide the integer
\[
 v_i\,(u_{<i}\cdot t_{<i})-u_i\,(v_{<i}\cdot t_{<i}).
\]
It is nonzero: its coefficient vector is nonzero by nonparallelism and has coefficients of absolute value at most two, and the largest nonzero term dominates all earlier ones. Thus only finitely many primes \(p>K\) must be considered at this stage. For each, the pair forbids at most one residue of \(t_i\), since a nonzero last coefficient is \(\pm1\). There are fewer than \(9^r\) pairs, so a permitted residue exists at each of these primes. CRT combines them with the small-prime prescriptions, and one may take \(t_i\) as large as required.

Choose \(b\) a positive multiple of all the anchor primes and larger than \((\sum_i t_i)^2\). Sum digit patterns in \(\{0,1,2\}^r\) are distinct by the size separation. Equal products after shifting by \(b\) imply equality of the offset sums, since \(b\) is larger than the largest possible difference of offset products; they then have equal offset products as well, determining the unordered offset pairs.

## Prove the simultaneous residue bounds

For \(p\le K\), the valuation of the difference of two words is exactly the least \(v_p(t_i)\) at a differing bit, because these valuations are distinct. Modulo \(p^e\) the partition therefore reveals exactly the label coordinates with \(v_p(t_i)<e\). At any \(p>K\), a residue fiber has at most two words. Otherwise the differences from one of three distinct binary words give two nonparallel forms vanishing simultaneously (no three vertices of a binary cube are collinear). Thus \(B\) of size \(>2\) occurs only when \(M\) has exclusively small prime factors, and its residue class fixes precisely a subset of the bits. Each unfixed bit \(i\) gives the promised balanced anchor \(p_i\), by the prescriptions and the choice of \(b\).

If \(D\) also contains only small prime factors, its projection reveals a union of label coordinates by CRT. On conditioning on \(X\bmod M\), its remaining coordinates are unbiased independent bits. Their number is both the conditional entropy and the negative log of the largest atom on \(B\). If \(D\) contains a large prime, its fibers have size at most two. The conditional entropy is at most \(H(X\mid X\bmod M)=d\), while the negative log of the largest atom in \(B\) is at least \(d-1\). This proves the claim uniformly over all moduli and all such \(B\).

A finite illustration, independent of the large-prime CRT construction, uses offsets \((15,70,612)\), anchors \(2,3,5\), and shift \(485820>697^2\). Every modulus causing a collision divides one of the positive offset differences, leaving only 49 moduli to check (including 1). The largest finite entropy-to-min-entropy ratio at \(M=1\) is \(3/2\), for modulus \(17\) with residue multiplicities \(4,2,2\). The eight elements have 27 sums and 36 products. The asymptotic construction, not this finite computation, gives the general statement.
