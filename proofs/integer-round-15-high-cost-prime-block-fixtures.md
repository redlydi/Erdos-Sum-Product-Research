# Two opposite dense high-cost fixtures on actual fibers

**PROVEN obstructions, not counterexamples to integer sum–product.** The number of primitive fourth-power-exceptional primes is not an entropy quantity. This can fail on asymptotically full pair mass even for nearly linear sum support, sublogarithmic operand dispersion, and rich genuine additive fibers. Conversely, on an actual ambiguous product, arbitrary prescribed high-cost blocks can carry essentially all the missing information. No complete external ES or AC theorem is used.

## Nearly linear sum support with superlogarithmic cost on almost every pair

Let m tend to infinity, N=log m, h=floor(N^(1/10)) and L=floor(N^(3/2)). Assign to each unordered pair of distinct rows 1<=i<j<=h its own L odd primes p>5 using the first binom(h,2)L such primes. Let Q be their product. The standard prime size bound p_k=O(k log(2k)) gives log Q=O(N^(17/10) log(2N))=o(N^2). At each p in the block for i,j prescribe all row offsets modulo p^2: c_i=1, c_j=p-1, and all other offsets 2. Choose representatives in [1,Q^2] by CRT. They are distinct. Set
```
 A={c_i+Q^2 r : 1<=i<=h, 1<=r<=m},    n=hm.
```
Every operand is a unit at Q. At p in the i,j block the sum of any two operands has valuation one if their row pair is i,j, and zero otherwise (the given residues verify this even for repeated rows). Hence (X+Y)/gcd(X,Y) has the *same* pattern. In particular with probability 1-1/h a fixed ordered pair has primitive quartic cost at least L, superlinear in log n. The ENTIRE word on Q, however, has at most 1+binom(h,2) values. It costs O(log h)=o(log n) bits unconditionally. These costs are not artifacts of rare pairs or pairs sharing common factors later canceled from the sum.

There are at most 2mh^2=2nh candidate sums. Rows with fewer than m^(1/2) ordered representations carry at most 2m^(-1/2) of the pair mass. Thus nearly all of the high-cost pairs are on genuine highly occupied additive fibers.

For additional control, E omega(X)=o(N), even counting all distinct primes. For q<=m not dividing Q, conditioning on the row gives probability at most 1/q+1/m of divisibility by q, by counting one residue in an interval of length m. The reciprocal-prime estimate gives O(log log m+1) after summation; the primes of Q never divide X. Every individual X has at most O(log(Q^2(m+1))/log m)=o(N) primes >m. The same argument applies to the primes OUTSIDE Q of S, conditioning also on the other operand. Therefore the mean primitive quartic cost outside the prescribed block is o(N); the mean Hamming distance of operand quartic classes is also o(N). Almost every pair has enormous raw cost, while removing a word of o(N) description length leaves o(N) *expected cardinality*. This says nothing about the entropy of the remaining sparse prime names.

## Nearly linear product support with the opposite behavior

Fix n>=3 and any L. For every gap k=1,...,n-1 choose its own L primes p>n, p=1 mod 8k (Dirichlet's theorem). Prescribe t modulo p of exact order 8k (cyclicity of the multiplicative group). Then t^(4k)=-1 mod p. Of its p possible lifts modulo p^2 precisely one solves t^(4k)=-1 mod p^2, since p does not divide 4k; discard that lift (choose p>4n if desired). CRT gives one positive integer t>=2 with all the prescribed good residues. Write R=t^4, A={R^i:1<=i<=n}. All quartic operand classes are trivial and |AA|=2n-1. Off diagonal, the primitive sum is 1+R^d with d=|i-j|.

At a prime assigned to k, R has order 2k mod p, so p divides 1+R^d exactly when d/k is an odd positive integer. Its valuation then is exactly one: writing the odd quotient e=d/k<n<p, the factor (1+R^(ke))/(1+R^k) reduces to e modulo p. In particular the largest block index occurring in the primitive mod-four sum word is precisely d; the diagonal of gap zero has no chosen block. The product R^(i+j) and the word restricted to the assigned primes therefore recover the ordered inputs up to exchange. Consequently the latter word has conditional entropy given the true product at least 2log n-log(2n-1)-1, even though its unnormalized cost is at least L everywhere off diagonal. The near-maximal sum support here follows directly from radix R>=3.

The first construction has the requisite additive compression, the second has the requisite multiplicative compression. Neither has both. They refute inferring useful conditional prime-name information purely from high primitive cost in one view, or inferring that it cannot encode genuine multiplicative ambiguity. The two-view arithmetic interaction is still essential.
