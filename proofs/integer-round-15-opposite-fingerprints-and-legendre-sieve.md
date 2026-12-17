# Two arithmetic fingerprints on genuine diagonals, and a quadratic-character sieve for the high-cost case

**PROVEN partial results. The unrestricted integer sum–product problem is not solved here.** Logs are base two. Inputs are positive integers (or positive rationals after one common scaling). For independent uniform X,Y on a finite set A, write S=X+Y, Z=XY, g=gcd(X,Y), a=X/g, b=Y/g. Write [ ] for the prime-valuation word modulo four. Define U=[a], V=[b], F=[a+b]. These three colored prime sets have disjoint supports. Write W for their combined support size, d for the mean Hamming distance of [X],[Y], and W0=E W. At fixed S, or at fixed Z, the ratio a/b determines the ordered pair. All constants below are absolute.

## 1. Opposite fingerprints on actual additive and multiplicative fibers

One has
```
 H(F | S) = O(W0),               H(U,V | Z) = O(d).
```
Moreover if W0=o(log n), |A+A|<=n^(2-delta), then the names of *private* positive numerator primes alone have conditional entropy at least (delta-o(1))log n on additive fibers, as specified below. In the opposite direction the earlier product-diagonal denominator/name obstruction holds. Thus these are different certificates for actual ambiguity; neither is an independent-coordinate approximation.

Choose the coordinatewise mode C of [X]. Let D_X,D_Y be the two departure sets and I their intersection. E|D_X|<=d since for any discrete law its collision probability is <=its largest atom. Independence and h2(t^2)<=O(t) give H(I)<=sum_p h2(Pr(p in D_X)^2)=O(d). Write K=supp([S]-C). Since [S]=[g]+F and each coordinate of [g] is one operand's coordinate, |K|<=|D_X|+|D_Y|+W. When p is in supp F, actual valuations of both operands coincide at v_p(g). Outside I they must then equal C modulo four. Consequently F outside I is a subword of [S]-C (with exactly its indicated values wherever nonzero). Given S, encode I, at most 2|I| bits of F there, and at most |K| membership bits on K outside I. This proves the first inequality.

Given Z, the union of I with supp([Z]-2C) contains all operand departures; its expected size is O(d). Send I and the mod-four X residues in this union, at O(d) entropy cost. The Y residues follow. At the coordinates of disagreement (known, of mean count d), designate the operand with the lower true valuation using one bit each; all other minima are already determined modulo four. Subtract the gcd class to obtain U,V. This proves the second inequality even when W0 is very large.

Define private numerator words U*,V* by restricting U,V outside K union I. Outside this known set, a nonzero U_p occurs only where X departs and Y does not, and there v_p(X)>v_p(Y)=v_p(S). Indeed [S]=C and when U_p is nonzero, X is strictly higher and Y has class C. Symmetrically each V* name belongs to Y alone and v_p(Y)>v_p(S). Given S and the two *sets of names* supp U*,supp V*, recovering U,V,F costs O(1+W0) conditional entropy: send I; residues of U,V on K union I; at most 2 bits per private name; and F by the first code. The quartic share classes of X/S,Y/S are U-F,V-F. By the [uniform genus-three quartic count](integer-round-14-primitive-quartic-diagonals.md), these allow at most exp(O(1+W)) possible shares, with W known from the specified share classes (their union of supports). Consequently
```
 H(supp U*, supp V* | S) >= H(X,Y | S) - O(1+W0).
```
Here H(X,Y|S)>=2log n-log|A+A|. This is a private-name witness on actual sum fibers, not a deduction from Shannon-entropy loss to small support. A typical-sum consequence follows by Markov on the nonnegative conditional loss if W0=o(log n): outside sum mass o(1) its conditional mean is o(log n), and the sums with fewer than n^(delta/2) representations have total mass <=n^(-delta/2).

## 1a. Sparse correction even at large raw primitive cost

Set Ld=d log_2(2+W0/d), taken as zero when d=0. One can improve H(F|S)=O(W0) to O(Ld). Indeed, outside I, the only missing entries of the default word [S]-C on K are a subset J where F=0 and [g]!=C. Every such prime belongs to D_X union D_Y, so E|J|<=2d. The entropy of a chosen subset of a known random menu K of mean length M and mean chosen size u is at most M h2(u/M)<=u log_2(eM/u) (including endpoints by continuity): condition on the menu then use subadditivity, concavity and the perspective of binary entropy. Here E|K|<=W0+2d. Revealing I and F on I costs O(d). Encoding J at its entropy cost gives the improved inequality, including the case M is comparable to d by the trivial menu-size bound.

In fact |supp U|+|supp V| equals the Hamming distance of [X],[Y] exactly, since a and b are coprime. On the known set K union I the two disjoint supports can therefore be specified by one subset of mean cardinality <=d, plus orientation and nonzero residues at O(d) extra cost. Off this menu the two sets of private names suffice, again with O(d) extra bits for values. Encoding F by the tight bound and applying the matrix count in Section 2 yields
```
 H(supp U*,supp V* | S) >= H(X,Y | S)-O(1+k0+Ld).
```
This covers superlogarithmic W0 when operand dispersion d and the mean local descent nullity k0 are sufficiently small; it does not assert such hypotheses follow from a sum-support deficit. The conditional coding costs are for the deterministic private sets defined above, not for arbitrary chosen sets.

## 2. Local binary matrix instead of counting primes

For B a nonzero rational, multiply by a rational fourth power so that B is an integer with valuations 0,1,2,3. Write E_B: Y^2=X^3+BX. The following explicit binary matrix bounds the dimension of its classical rational 2-isogeny squareclass image, including when many primes occur. Vector coordinates are sign, 2, and all odd primes dividing B. To a vector attach its signed squarefree product t. For an odd p|B put k=v_p(B), B_p=B/p^k, e=v_p(t) and t_p=t/p^e. Write chi_p for the multiplicative Legendre symbol and ell_p for its additive binary version (+1 -> 0). Impose the following linear equations on the vector:
* k odd: ell_p(t_p)=e ell_p(B_p).
* k=2, p=1 mod 4, chi_p(B_p)=-1: e=0.
* k=2, p=1 mod 4, chi_p(B_p)=+1: ell_p(t_p)=e ell_p(h), h^2=-B_p mod p. Either root gives the same bit.
* k=2, p=3 mod 4, chi_p(B_p)=+1: e=0 and ell_p(t_p)=0.
* k=2, p=3 mod 4, chi_p(B_p)=-1: no test is imposed.

Call the nullity l(B), counting the sign and 2 as variables. No untested place is assumed soluble. The isogeny-squareclass image has dimension <=l(B). Indeed its usual homogeneous spaces have a primitive integral solution N^2=t L^4+(B/t) M^4 (clear denominators locally), with coprime L,M, including L=0 or M=0 for the special classes. For an odd p|B the model is p-integral. If k is odd and e=0, p|L makes k the smaller odd valuation, impossible; reduction gives chi_p(t_p)=+1. If e=1 then for k=1 the M term must be minimal with M a unit, and for k=3 the L term of valuation 1 cannot be strictly minimal: L must be divisible by p and M a unit. In both cases the nonzero leading square requires chi_p(B_p/t_p)=+1. For k=2 and e=0 the minimum is either 0 or 2, giving chi_p(t_p)=+1 or chi_p(B_p/t_p)=+1 respectively. For e=1 both L,M must be units, and reduction after removing one p gives (t_p (L/M)^2)^2=-B_p mod p. These statements imply exactly the necessary tests above. Primes not dividing 2B cannot enter the squareclass image by the elementary valuation argument in the linked Round XIV note. The image lies in the resulting binary kernel. Since the two rational isogenies compose to multiplication by 2,
```
 rank E_B(Q) <= l(B)+l(-4B).
```
Normalize each coefficient separately. This is a one-sided upper bound, not an asserted formula for rank or for the full Selmer group.

For positive canonical quartic coefficients c=[X/S], h=[Y/S] in multiplicative notation let
```
 K(c,h)=sum over B in the multiset {-c^2 h,-c h^2,c h} of (l(B)+l(-4B)).
```
The three elliptic factors and their isogeny to the Jacobian of cT^4+hU^4=1 are proved in [Round XIV](integer-round-14-primitive-quartic-diagonals.md). Applying the [genus-three uniform Mordell theorem](https://annals.math.princeton.edu/2021/194-1/p04) therefore bounds the number of rational shares in this cell by C0^(1+K(c,h)), regardless of primitive quartic cost, heights, or prime count. One can of course use the smaller of this and the old primitive-cost bound. In particular with k0=E K(c,h):
```
 H(X,Y | Z,F), H(X,Y | Z,[S]) <= O(1+d+k0),
 H(X,Y | S,[X],[Y]) <= O(1+k0).
```
For the first inequality give U,V by Section 1. Their values minus F specify both share classes. Alternatively give [X],[Y] given Z by the same code and use [S] directly. For the last inequality both share classes are given by subtraction. Each admissible share determines the ordered operands when the exact Z or S is supplied. Under a product support deficit, even arbitrarily high-cost denominator words require polynomial conditional information if d+k0=o(log n). On the additive side if a fixed positive fraction of pairs have K=o(log n) uniformly and the operands occupy n^o(1) quartic classes, counting at fixed S and fixed two classes gives |A+A|>=n^(2-o(1)), with NO primitive-cost restriction.

## 3. Twin Legendre graphs on genuine sums of fourth powers

Let s be a positive integer which is the sum of two positive integral fourth powers, and c the canonical positive fourth-power-free representative of 1/s. Write O for the odd primes with v_p(c) odd and T for the odd primes with v_p(c)=2. Every member of O union T is 1 mod 8: after dividing out the fourth power of the gcd of the two integer roots, any such prime divides a primitive sum of fourth powers, and their nonzero ratio has order 8 modulo p. Write b+ for the binary nullity of the graph Laplacian on O with an undirected edge pq if chi_p(q)=-1. Quadratic reciprocity gives symmetry. The empty matrix has nullity zero.

Form a second square binary matrix indexed by O union T. At p put c_p=c/p^v_p(c).
* If p is in T and chi_p(c_p)=-1 use the coordinate row e_p=0.
* Otherwise put ell_p(q) in every off-diagonal column q, and put ell_p(c_p) in the diagonal for p in O, or ell_p(sqrt(c_p)) for p in T. The latter square root exists and its choice is immaterial.

Write b- for its nullity. With r4(s) the ordered number of representations of s as a sum of two positive fourth powers, one has
```
                      r4(s) <= C0^(13+4 b- +2 b+).
```
Thus even in the presence of arbitrarily many exceptional-to-fourth-power primes, large actual additive multiplicity requires a large binary kernel. The support size of s itself is no bound needed in this estimate.

Indeed the quartic shares have c=h. The two repeated factors are E_(-c^3) and the remaining factor is E_(c^2). At p in O the odd tests for -c^3 and its dual both have diagonal ell_p(c_p). At p in T each has reduced exponent 2. The unit character of the normalized coefficient is chi_p(c_p). If it is +1 the new diagonal character is ell_p(sqrt(c_p)), since odd cube powers preserve the character of a square root and sqrt(-1), 2 are quadratic residues modulo p. Quartic normalization changes the local unit by a fourth power and so does not affect the relevant root character. The sign and 2 columns are zero here because p=1 mod 8 (allow both in the dimension bound). This gives nullity at most b-+2 for each of the two isogenous descents. For c^2 and -4c^2 only O remains in the odd support. The local exponent is 2 with square unit; the diagonal is ell_p(c_p), the degree parity in the O graph, and the off-diagonal entries are exactly its adjacency bits. These two kernels have dimension at most b++2. Summing ranks of the Jacobian factors gives at most 4b-+2b++12, as claimed.

If T is empty then b-=b+, and an odd number of spanning trees implies b+=1 for nonempty O, by the matrix-tree theorem. Thus the representation bound is absolute for such s even at unbounded primitive prime cost. This condition on prime data is not a disguised bound on cardinality: for any finite simple graph on r vertices choose successive primes 1 mod 8 with prescribed quadratic characters at earlier ones via CRT and Dirichlet's theorem (quadratic reciprocity gives the new row). Taking a product with odd exponents realizes the graph in the quartic kernel. This observation does not assert that every such product is represented. If T is nonempty but O is empty, the matrix on T is again a usual Laplacian when c is odd: then c is a square with v_p(c)=2 and sqrt(c_p) has character given by the other vertices; a possible factor 2 must be tracked in general. No matrix distribution among actual represented sums, let alone all mixed-class additive fibers, is assumed.

**Remaining obstruction.** Large true fibers can still have high mixed quartic-class complexity, many independent local descent directions, or both. The tests do not imply their scarcity in arbitrary sets. Both the private numerator-name witness and the denominator-name witness can coexist; identifying them as contradictory without a new incidence estimate would be invalid.
