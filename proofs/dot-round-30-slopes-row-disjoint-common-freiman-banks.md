# Row-disjoint common Freiman supplier banks and unavoidable code length

Round XXX, Astra. Elementary, rational, no auxiliary arithmetic assumption. This is a true positive structural consequence of failure of the original existential-law Slopes statement, NOT of high energy of the uniform law in isolation.

## Hypothesis

There are N native (nonzero positive rational) slopes, each with Q=N^2 physical addresses z=(x_z,y_z,r_z) on the line y=r_z x+b_r. Within a row the abscissae are distinct. Encode the joint abelian group by
\[
 a(z)=(x_z,y_z,v(r_z))\in\mathbb Q^2\oplus\mathbb Q^{(\mathcal P)}
\]
where v is the prime-valuation embedding. Assume every probability law on these physical addresses has iid signed m:m collision probability at least N^{-2 rho m}. All restrictions below inherit this assumption with the same original N. The statements also work with any Q.

## A bounded, genuine, simultaneous supplier code

In ANY remaining pool U, let B be a maximal subset of physical addresses whose equal m-sums in the joint group have identical address multisets (a mixed B_m set). Its uniform law has energy at most m! |B|^{-m}, so
\[
 |B|\le M=(m!)^{1/m}N^{2\rho}.
\]
For every remaining z not in B, some two different m-multisets on B union {z} have equal joint sum. The two z multiplicities must be different: if equal, cancellation and padding to m with any element of B would violate the B_m property unless the multisets coincide. Exchange the shores so the difference c of multiplicities is positive. Consequently, in a TRUE original joint collision,
\[
 1\le c\le m,\quad c\,a(z)=\sum_{b\in B}n_b a(b),\qquad
 \sum_b n_b=c,\qquad \sum_b|n_b|\le 2m-c.
 \tag{1}
\]
Indeed if k,l are the z multiplicities, c=k-l and the total remaining length is 2m-k-l. The argument does not assert these auxiliary words are iid, only that these are actual addresses and exact joint identities. The same relation holds on every m-Freiman deformation of the joint configuration. In numerical variables (1) is simultaneously c x_z=sum n_b x_b, c y_z=sum n_b y_b, and r_z^c=product r_b^{n_b}. The coefficients are small regardless of the native heights. Empty pools need not be used.

## Many pairwise row-disjoint COMMON banks

Repeat the construction on all addresses in the remaining rows, removing after each round every native row touched by B. Stop after L=floor(N/(2 ceil(M))) rounds, for sufficiently large N and fixed m. Then at least N/2 whole rows survive; the L common banks B_1,...,B_L are pairwise disjoint even by their native row sets. Every one of the >=NQ/2 surviving addresses has at least one true certificate (1) from EACH bank. A deletion of any <L supplier rows (even selected adversarially after seeing the entire construction) leaves at least one of the L banks untouched simultaneously for ALL surviving targets. The analogous address-only construction gives floor(NQ/(2 ceil(M))) disjoint address banks with a remaining >=NQ/2 addresses; it need not leave whole rows or separate supplier rows. There is no independence or random posterior inference here.

## What one genuine survivor row forces inside every bank

Choose one certificate per target and bank; normalize its coefficient vector to u_z=(n_b/c). Each such vector has support <=s=2m-1 and entries in a finite alphabet A_m of bounded rationals (including zero). For any surviving row r these Q vectors are distinct, since sum (u_z)_b x_b=x_z. They all lie in the same affine flat given by
\[
 \sum u_b=1,\quad \sum u_bv(r_b)=v(r),\quad
 \sum u_b(y_b-rx_b)=b_r .
\]
Let d be the *actual* affine dimension of their span in Q^B. Choose d original coordinate positions making coordinate projection injective on the affine span (a pivot minor of its difference space). Its projected vectors are still s-sparse, whence
\[
 Q\le \sum_{j=0}^{s} {d\choose j}(|A_m|-1)^j\le C_m(1+d)^s.
\]
Thus every bank, separately for every survivor row, has a fixed-native, fixed-intercept direction space of dimension >=c_m Q^{1/(2m-1)}-1 on which the coordinate functional x takes at least Q distinct code values on the original affine source. This does NOT mean the Q scalar x-values are linearly independent. The native valuation matrix on every bank has kernel dimension at least this large. Rank-O(log N) cannot describe these code differences in their label coordinates.

## Numerical cost and barrier

Across ALL physical targets, a normalized code of support <=j in any one fixed bank has at most C_m(1+M)^j choices and determines x,y,r uniquely. Thus with Q=N^2 each bank misses all but O_m(N^{2 rho j}) targets when restricted to support <=j. For every fixed j with 2 rho j<3, a uniform surviving target needs >j nonzero suppliers in a 1-o(1) fraction of its L banks with probability 1-o(1) (average the preceding proportion and use Markov). If 2 rho j + 1-2 rho < 3, with probability 1-o(1) it needs >j suppliers in EVERY bank (union bound). Here "needs" means no normalized certificate (1) of that support exists in the specified bank, not just that one chosen algorithm fails. In particular at rho=1/300000, almost all surviving targets need >300000 suppliers in every bank, and >449999 in most banks. When s is below one of these thresholds, the hypotheses are impossible, not a simultaneous assertion that shorter and longer codes exist. Already one bank forces 2 rho (2m-1)>=3 as N tends to infinity.

This common, near-linearly redundant supplier arrangement supplies a row-erasure-resistant joint code but does not yet solve unbounded fixed m. Each of m target slots may require different O(m) supplier addresses from its selected bank, at potentially quadratic total index cost. The banks' high intrinsic nullity does not prohibit native and planar projections from agreeing. No unmatched independent-pair assumption, low-rank quotient, or small-height control of actual numeric outputs follows.
