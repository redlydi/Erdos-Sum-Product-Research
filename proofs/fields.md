# Uniformity in the number field

**PROVEN.** The collision estimate also admits a degree parameter. This extension explains why the argument is consistent with known real counterexamples. It makes no claim to solve the unrestricted problem in a fixed field.

Let $F$ be any number field of degree $D$, and use the absolute logarithmic Weil height $h$. For $L\ge1$, let
$$
 A\subset u\Gamma\{z\in F^\times:h(z)\le L\},\qquad
 u\in F^\times,\quad \Gamma\le F^\times,\quad \operatorname{rank}\Gamma\le r.
$$
Assume $0<n=|A|<\infty$. With $B_k$ defined as in [the rational theorem](collisions.md), for fixed $k\ge2$,

$$
 B_k\le \exp\left(O_k\left(1+r+\frac{D L}{\log(2+L)}\right)\right)n^{k-2}|AA|.
$$

The implied constant does not depend on the field, its discriminant, the chosen generators or their heights. In particular $r+D L/\log(2+L)=o(\log n)$ suffices for the exponent $2-o(1)$. The group and field can change with $n$. This includes bounded perturbation height and $D+r=o(\log n)$.

## Height conventions and the ratio list

Use all $D$ embeddings $\sigma:F\hookrightarrow\mathbb C$, counting conjugate embeddings separately. Use the logarithmic vector
$$
 v(x)=D^{-1}\left((\log|\sigma(x)|)_\sigma,\ (-\operatorname{ord}_{\mathfrak p}(x)\log N\mathfrak p)_{\mathfrak p}\right).
$$
Here $N$ denotes ideal norm. The product formula gives $\sum v_i(x)=0$ and $h(x)=\sum_i\max(0,v_i(x))=\|v(x)\|_1/2$. For a vector take the local maximum with zero at each place before summing. The height inequalities in Step 1 follow by the triangle inequality for maxima and the product formula. For instance the height of a ratio is the sum of the local maxima of the two log entries minus the sum of the denominator entries, the latter sum being zero. These are precisely the conventions of [Evertse–Schlickewei–Schmidt, §§6–7](https://arxiv.org/pdf/math/0409604#page=17), who allow any number field. For the standard ideal facts used here see [MIT 18.785, lectures 3, 5, 6 and 13](https://math.mit.edu/classes/18.785/2025/lectures.html).

Apply the subspace argument of Step 1 over $F$ with these modifications.

* Use centers given by the actual signed coefficient ratios in $F^\times$. For indices $i,\ell$ the ratio of entries is close in height to $\lambda_\ell/\lambda_i$, since signs have height zero.
* A component containing a left index and no other indices is impossible because the entries are nonzero and the signed relation holds on each component. If no component contains two left indices, the $k$ components meeting the left side must therefore use at least $k$ right indices. They exhaust all indices and pair equal entries. This replaces positivity, including for complex elements.

Thus the same list of at most $\exp(O_k(1+r))$ centers works. For the packing argument take the same $L$-net on $v(g_a)$, whose span has dimension at most $r$ by additivity of $v$ and vanishing on torsion. Each cell has radius at most $3L$ on the actual vectors. The map can identify distinct elements. The argument counts centers, so this causes no problem. Step 3 applies unchanged. We prove the required cell estimate next.

## Cell estimate

Divide the elements of a cell by its center element. The resulting set $X$ has height at most $3L$. A principal fractional ideal $(x)$ for $x\in X$ has coprime numerator and denominator ideals of norms at most $\exp(3DL)$, by the finite contributions to the heights of $x^{-1}$ and $x$.

**Factor counts.** For either integral ideal of norm at most $\exp(3DL)$, its number of ordered factorizations into three integral ideals is
$\prod_{\mathfrak p^a\parallel I}\binom{a+2}2$, by unique factorization of ideals. Its logarithm is $O(DL/\log(2+L))$. Indeed for $L\ge4$, the prime ideals of norm above $\sqrt L$ have total exponent at most $6DL/\log L$, and $\binom{a+2}2\le3^a$. At most $D\lfloor\sqrt L\rfloor$ prime ideals have norm at most $\sqrt L$, since each rational prime has at most $D$ primes above it. Pad the list with zeros up to this bound. Their exponents sum to at most $3DL/\log 2$. Concavity of $\log(1+a)$ and $\binom{a+2}2\le(a+1)^2$ give a cost $O(D\sqrt L\log(2+L))$, which is $O(DL/\log(2+L))$. For $1\le L<4$ use $3^a$ throughout.

**Multiplicity of one ideal.** Fix the ideal and classify its representatives $x$ by the signed integer vector $(\lfloor\log|\sigma(x)|\rfloor)_\sigma$. Its absolute coordinate sum is at most $(6L+1)D$. Thus there are at most $2^D\binom{\lfloor(6L+1)D\rfloor+D}{D}\le (C(1+L))^D$ possibilities by counting weak compositions. In one class divide by a representative. All resulting elements are units in the ring of integers, with every conjugate of modulus at most $e$. Two different such elements have nonzero integral difference, whose absolute norm is at least one, so some embedding separates them by at least one. Partition the complex square $[-e,e]^2$ into a constant number of pieces of diameter strictly less than one, and take the product across the $D$ embeddings. This bounds the number in one class by $C_1^D$. The maximum multiplicity $M$ is therefore $\exp(O(D\log(2+L)))$. The use of **signed** log bins controls the small conjugates as well as the large ones.

**Energy.** Give each fractional ideal the weight $m(I)$ equal to its number of representatives in $X$. Every product equality gives an ideal product equality. Apply the [four-vertex matching proof](arithmetic.md#proof-for-the-small-ball) to the prime-ideal valuations, replacing each vertex indicator by its product with the weight of the incident ideal (the inverse ideal for an inverted vertex). No principality is required for the individual edge labels. Each local squared norm is at most
$$
 \exp(O(DL/\log(2+L)))\sum_I m(I)^2
 \le \exp(O(DL/\log(2+L)))M|X|.
$$
The preceding multiplicity bound is absorbed in the exponential because $\log^2(2+L)=O(L)$ for $L\ge1$. Graph Cauchy yields $E_\times(X)\le \exp(O(DL/\log(2+L)))|X|^2$. The two-cell Cauchy argument and packing now give the stated result.

The fields in [Bloom–Sawin–Schildkraut–Zhelezov](https://arxiv.org/abs/2605.28781) have degree comparable to $\log n$. Even with $L=1$ the degree term then need not be sublogarithmic. Their construction is not ruled out.

## Removing the lower cutoff on L

In fact the displayed collision bound holds for every $L\ge0$. Put
$\ell_k=\min_{2\le m<2k}\eta_m/(2m)>0$ with $\eta_m$ as in the rational proof. For $\ell_k<L<1$ apply the result at $1$ and absorb the loss into the constant depending on $k$. For $0\le L\le\ell_k$, every normalized circuit of size at least three has $h(z)\le2mL\le\eta_m$. Thus the subspace theorem always applies to such a circuit, regardless of the height of the group part. Recurse whenever one exists. At terminal nodes all circuit relations have size two, and each fixes a ratio exactly. The component argument now gives at most $\exp(O_k(1+r))$ possible exact ratios for some pair of left entries. For a fixed ratio and positions there are at most $n^{k-1}$ choices for the tuple. Since $|AA|\ge n$ this proves the claimed extension. This argument concerns $B_k$ only. For signed inputs a zero sum can have many presentations in two separate components, so the positive rational energy corollary should not be carried over verbatim.
