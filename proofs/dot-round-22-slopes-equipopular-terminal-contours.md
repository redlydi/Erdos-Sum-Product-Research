# Slopes XXII: equipopular contours at the actual packet centers, including an independent reverse test

**Conditional inverse, not unrestricted AC.** Two independent positive m-words of the uniform law U on the original N^3 actual addresses collide with probability E. All tests below are on this original experiment or on explicitly described fresh independent packets. Set s=2m and H=N². In a collision orient the first m slots positively and the second m negatively. Products of slopes as well as both planar sums are retained. The nonparallel directions and the H points on each named row are original labels; no height bound or row-local model is assumed.

## 1. A weighted drift bound on actual completions

Given the row names of a set S of signed slots let p_S be the planar signed-sum probability measure of independent uniform draws on those precise rows. For an actual word let u_S be its observed signed partial sum; p_empty is the origin atom. For a further slot i at planar point X_i put
\[
 a_i(S)=H^{-1}\#\{X'\in C_{r_i}:\ 
 p_S(u_S+\sigma_i(X_i-X'))\ \ge\ p_S(u_S)\}.
\]
In particular these are distinct *physical* alternatives to the drawn point; each alternative admits at least as many source fillings as the actually observed packet sum. A point on the correct direction somewhere on a translate of a sumset need not have this property. The multiplicative component of these same-row replacements does not change.

In any preassigned ordering of the signed slots let S_i denote the later slots. The true two-word collision satisfies the nonasymptotic estimate
\[
 {\mathbb E}_{C}\prod_i a_i(S_i)^{-1}
       \le (\sum_{j=1}^H 1/j)^s/E.
\tag{1}
\]
Indeed fix all the row names; if the slope product fails there is no contribution. At a prefix of a successful path its remaining planar residual is fixed. For each of the H next possible physical records compute the mass of suffix completions. Among candidates of positive mass, H a_i is the rank in the decreasing list with ties placed at the last tied position, for the realized candidate. Hence the sum over possible successful children of (H a_i)^(-1) is at most the harmonic sum; backwards induction proves the asserted bound before division by E. Zero-suffix-mass children need not be included. This is a joint counting argument, not multiplication of independent residual equalities. Consequently the expected sum of the actual costs -log a_i is at most -log E+s log(sum 1/j). The same high-probability bound with an additive eps log N applies simultaneously to every slot permutation, by Markov and the fixed s! union. The original unconditional iid law of the rows was used; after conditioning it need not remain iid.

## 2. Many of the same physical targets pass independent source tests

Hereafter assume E>=N^(-2 rho m), rho=1/300000, and m sufficiently large fixed before N. Take L=20, q=floor(m/(2L)), n=m-Lq, k=floor(n/2), delta=1/10, and Q=ceil(H N^(-delta)). Designate L disjoint ordered q-blocks on the positive shore and k further positive target slots. In each block choose an independent uniform integer t from floor(q/2),...,q-1, and use its first t records as S. Its public data include precisely those actual physical values and their known rows. Say the block **accepts** a given physical target X on row r when
\[
 \#\{X'\in C_r:p_S(u_S+X-X')\ge p_S(u_S)\}\ge Q.
\tag{2}
\]
Optionally require p_S(u_S)>=E N^(-eps) as well, for any fixed eps>0. Acceptance is computed without any hidden alternative supplied to the predictor. Once X is supplied as a test address, the displayed predicate uses just the original input and block. The set of ALL accepted physical addresses is therefore determined by that block alone.

With conditional probability at least c_m>0 under the **true collision**, all k physical targets are accepted by every one of the L blocks. To see it, randomly permute the positive slots in this assignment, leaving the negative slots first when applying (1). For a random pivot i and uniform positive S of size j excluding i, the sum over j=0,...,m-1 of the mean log costs is at most -log E+s log(sum 1/j). Costs are nonnegative. Thus for each block and uniform reserved pivot the mean log cost is at most that total divided by the number of eligible lengths (at least q/2). No independence of blocks under C has been used. The expected fraction of reserve points whose rank misses the threshold in any block is at most
\[
  \frac{2L(-\log E+s\log(\sum 1/j))}{q\delta\log N}.
\]
Failure of the rounded threshold implies a_i<N^(-delta). For large fixed m then large N the last bound is <1/5: asymptotically in m its principal bound is 8 rho L²/delta=0.1067.... By Markov, with probability bounded below at least half the n reserve slots pass every block. Uniformly choose the k designated targets in that reserve; they all pass with probability at least 1/binom(n,k) on this event. Exchangeability makes the result valid for the original fixed positions. For the optional cutoff, for each fixed S, condition on all row names and the records outside S. The chance of a true collision with p_S(u_S)<E N^(-eps) is at most E N^(-eps). A finite union suffices. Also any two slots have the same row with conditional probability <=N^(-1) E^(-2/s): freeze that pair and bound the Fourier coefficient of the remaining s-2 factors by E^((s-2)/s). Thus the designated targets can be required to have distinct rows at o(1) loss.

## 3. Forward AND reverse weighted masses on the same actual collision

Let A be the intersection of the physical acceptance sets of the L actual blocks (using their independent lengths). Let lambda_A be the restriction of the full probability U to A, unnormalized. Conversely, first specify k target addresses Z and form nu_Z: use an entirely fresh q-block of positive iid physical draws and its independent random length, retain it only when it accepts ALL of Z, and push this unnormalized restriction to the full **q-slot** mixed terminal. Set
\[
        b=sk/(k+Lq),\qquad a=sL/(k+Lq).
\]
There is positive collision probability depending only on m that all tests pass, and on this SAME draw
\[
 \|\widehat{\lambda_A}\|_b\ge c_m E^{(k+Lq)/(sk)},\qquad
 \|\widehat{\nu_Z}\|_a\ge c_m E^{(k+Lq)/(sL)}.
\tag{3}
\]
In particular a genuinely independent new packet accepts all k targets with probability at least c_m N^(-rho(q+k/L)), since its mass dominates its Fourier norm. The common physical class A has U-mass >=c_m N^(-rho(1+Lq/k)), so at least c_m N^(1-rho(1+Lq/k)) different actual row directions are represented in A.

For the first bound freeze the L independent blocks and their masks in the *unconditioned* numerator. The k targets each contribute the restricted polynomial of lambda_A; the s-k-Lq unrestricted factors contribute (up to conjugation) Uhat. Haar Hölder with exponents b and s bounds the Fourier coefficient of the required residual by the first norm to the kth power times E^((s-k-Lq)/s). For the reverse bound instead freeze just the k targets. Each of the L disjoint source blocks now genuinely has the same unnormalized terminal law nu_Z, including its whole q-product, and these blocks and their masks are independent **before** imposing equality. Fourier Hölder with a and s gives the second norm to the Lth power times that same E factor. In either direction all-pass collisions where the stated norm is below a sufficiently small c_m bound cost an arbitrarily small fixed fraction of E. Subtract both from §2. There is no assumption of L independent successes on the collision posterior.

One also obtains *actual terminal counts* there. Freeze all positions except targets: at their now determined group residual v, lambda_A^{*k}(v)>=c_m E on all but an arbitrarily small fixed portion of the all-pass collision mass. This follows by conditioning and discarding cells of smaller joint mass. In the reverse direction, freeze all positions outside the L complete source blocks, but not their random masks. At the determined group residual w, nu_Z^{*L}(w)>=c_m E by the same argument. The same draw can meet all four conclusions. Thus at least c_m E(NH)^k different actual target words and c_m E(NH)^(Lq) different actual source words (on the two respective residuals) are accounted for. Mask-averaging gives a lower bound for the number of distinct physical words admitting a successful mask: each word contributes with weight at most its unconditioned word probability. These two stars of alternative words are NOT automatically a full Cartesian rectangle.

**No enormous source block is being given for free.** For the genuinely independent test let lambda_{Z,t} be the unnormalized mixed t-terminal law of t fresh records whose own observed center passes (2) for all Z. Then nu_Z is the mean over t of lambda_{Z,t}*U^{*(q-t)}. Write p_t=s/(t+k/L). Triangle and Hölder give
\[
 \|\widehat{\nu_Z}\|_a\le
 \mathop{\rm mean}_t \|\widehat{\lambda_{Z,t}}\|_{p_t} E^{(q-t)/s}.
\]
Hence some t in the stated short range has norm >=c_m E^((t+k/L)/s). Both the source-success probability and the restricted source-terminal moment are necessary. Since (3)'s reverse conclusion depends only on the k targets, bounding the unrestricted residual by E^((s-k)/s) after fixing those targets shows that it holds for a set of *unconditional independent* k-target tuples of probability at least c_m E^(k/s)>=c_m N^(-rho k). This inference does not change the required order of the m and N limits.

**Geometric information at each public center.** For each represented row of A and each of the L packets, at least Q distinct points on the line through its ONE observed center u_S in that row direction have probability at least p_S(u_S). Rays from different directions meet only at u_S (use whole lines, orientation immaterial), hence if R is the row set of A,
\[
       (1+(Q-1)|R|)\,p_S(u_S)\le1
\]
for each packet. The displaced sums come from actual alternatives to actual A-addresses. Bounds (2)-(3) demand these high-level contours at widely occupied physical addresses AND substantial signed terminal counts. Pure direction support alone is weaker.

## 4. A true compatibility rectangle, with two fixed original mixed terminals

Select one deterministic vector of L lengths for which the §2 success probability is >=c_m under collision (averaging); this paragraph no longer averages masks. Partition the unconditional words by the full mixed target terminal v, the full mixed source terminal w, and all outside records. Collision depends only on this data. Conditional on it, the target and source words are independent uniform on their two prescribed positive-terminal word fibers, with masses p_k(v),p_{Lq}(w) before conditioning. All-pass is an ordinary bipartite graph on these two finite fibers. There exists a single collision cell with both masses >=c'_m E and graph edge density >=c'_m. Indeed the conditional-on-collision mass of cells with either terminal mass <xE is <=2x by revealing everything except the corresponding entire word; cells with graph density <x contribute at most x to success. Take x smaller than one fourth the bound in §2. This gives many actual compatible edges at **two fixed terminals** and with one common outside word.

Here is an explicit amplification that does not multiply planted posterior probabilities. In such a cell one may select c''_m log N different target words and at least floor(N^(1/2)) different source words so that **every cross pair** is a true all-pass collision with those original outside records. Each added target word has at least k-J+1 distinct row names new to all the earlier words, and in each newly selected source word, each actual tested t-block has at least t-J+1 fresh distinct names after avoiding all previously used rows (including earlier blocks of that word). One may take J=ceil(4 rho m+8). For large fixed m, t>=floor(q/2)>J. This is partial disjointness: we do not assert that every source name is fresh.

Details: for a prescribed set of O_m(N^(1/2)) old names, the unconditioned fraction of an n'-word for which a designated contiguous group of length u has fewer than u-J+1 distinct new names is O_m(N^(-J/2)); count the at least J slots using old names or a preceding name of that word instead of a new one. The bound also allows earlier blocks of the same word in the old list, by sequential exposure. In either fixed terminal fiber the bad fraction is <=O_m(N^(-J/2+2 rho m))<=O_m(N^-4) by its mass bound. For the targets this applies also with only O_m(log N) old names.

Draw a'=floor(c''_m log N) target words independently in the target fiber. The expected fraction of source words adjacent to them all is >=(c'_m)^{a'} by convexity over source degrees. Choose the coefficient small enough that this is >=N^(-1/2). The probability of any failed new-name test on the target list is O_m(a'N^-4). Thus some successful target list has a common source neighborhood of relative size >=N^(-1/2)/2. Within it successively select floor(N^(1/2)) source words. The total old names never exceed O_m(N^(1/2)), and in each step all bad-name tests together cover O_m(N^-4) of the entire source fiber, too small to exhaust that neighborhood. Each choice uses fresh rows, so the words are distinct. All tests use the same fixed mask pattern across the entire rectangle. Nothing here proves that the many selected source words are jointly iid or that each independent redraw would land in this rectangle. That quantitative, independent redraw statement applies only in §3 with its stated probability.

## 5. Genuine compact-plane barrier to an unconditional geometric packet-probability bound

One might try to finish by proving w(Z)=nu_Z(G)<=N^(-c k) for typical target tuples using only the actual-center contours (2), even allowing independent new packets and shared disjoint source words. The following genuine full-input example shows why the product part of the restricted moment matters. For r=i=1,...,N take
\[
  x=iH+j,\qquad y=2iNH+i j,\qquad 1\le j\le H.
\]
Every row is rational affine with the indicated slope. Disjoint intervals ensure all first coordinates, and separately all second coordinates, are distinct across the entire configuration. The first coordinate range is O(N³) and the second O(N⁴); hence each fixed m has at most O_m(N^7) different planar m-terminals. By Cauchy--Schwarz,
\[
 E_m^{\rm plane}\ge c_m N^{-7}.
\]
Yet the full mixed energy is at most N^(-m+o_m(1)): a fixed product of m positive integer slopes <=N^m has N^o_m(1) ordered factorizations by the elementary divisor bound (the subscript denotes fixed m). Thus this configuration passes the original uniform test very strongly.

All the mechanisms proving §§1--4 also apply to the **planar-only** collision and omit only the product coordinate in Fourier/terminal counting. Crucially, if no optional p_S floor is imposed, the geometric predicate (2), including all true equipopular multiplicities at the actual center and fresh physical address sampling, is *unchanged*. For all sufficiently large fixed m, E_m^plane exceeds N^(-2 rho m). In the reverse proof retain its actual stronger lower bound N^-7 up to constants. At least
\[
          c_m N^{-7k/(2m)}
\]
of ALL independent k-target tuples therefore satisfy
\[
    w(Z)\ \ge\ c_m N^{-7(q+k/L)/(2m)}.
\]
The exponents in these two lower bounds stay bounded as m grows, while k grows linearly in m. The projected analogue of the growing rectangle also follows at two fixed *planar* terminals. These claims concern bona fide physical points and the very same independent-source geometric test, but do not say these planar terminals determine suitable mixed terminals.

In fact the reverse mixed norm is uniformly tiny in this example. For every fixed finite p>=1, using an even integer p'>=p, positivity of the expanded p'-moment bounds the norm of the dominated restriction lambda_{Z,t} by that of U^{*t} in L^{p'}. Projecting collisions to slope products and applying the same ordered-divisor bound to p't/2 draws gives
\[
            \|\widehat{\lambda_{Z,t}}\|_{p}
                 \le N^{-t/2+o_{m,p}(1)} .
\]
This holds for every Z, with or without the optional contour-floor restriction. At the large t and k of §3 it is far below the near-base mixed norm demanded at failure. Thus passing many genuine, independently retested, high-multiplicity point-contour tests does not by itself give the unrestricted contradiction; the loss-of-product diagnosis here is quantitative.

### Source-depth obstruction even with failures of *both* marginal tests

For arbitrarily large fixed m consider N=2^(e+1) growing and choose d=floor(rho m/7)>=4. Select N vectors v_i in {1,...,N}^d such that every at most floor(d/2) distinct vectors are linearly independent over Q. Indeed independently sample uniform vectors. For a prescribed t-index list the probability of dependence is O_t(N^(-(d-t+1))): at each step a linear span of <=t-1 dimensions meets the grid in at most N^(t-1) points by independent-coordinate projection. Union bound over <=N^t choices and all t<=d/2. With positive probability none is dependent.

Let T=N^6, W=T^d and w_i=sum_{l=0}^{d-1}v_{il}T^l. Give all actual rows abscissae x=A_i+jw_i for 1<=j<=H. On the first half let r_i=i, A_i=iW, y=iW+i j w_i. On these rows each increment is o(W), even after multiplication by N, so the coordinate intervals of the rows are disjoint. The plane terminals of this sector have at most O_m(N^(1+7d)) possibilities: there is one shared high digit sum of indices and each of the d two-coordinate digit sums has O_m(N³) and O_m(N⁴) alternatives respectively. The sector alone therefore gives full planar marginal energy at least c_m N^(-1-7d)>N^(-2 rho m) when m is sufficiently large, by applying Cauchy--Schwarz on the sector and including the probability that all slots use it.

For the other N/2 rows use all products of subsets of e distinct odd primes divided by 2 as slopes; these are distinct nonintegers. Use very separated integer radix offsets A_i=(N^20 W)^i, i>N/2, in the specified abscissae. Choose the rational ordinate intercepts to avoid every repeated ordinate (the finite avoidance is independent by row). These rows alone give the whole slope marginal energy at least 2^(-2m)[4^(-m) binom(2m,m)]^e, again exceeding N^(-2 rho m) for all sufficiently large fixed m by the elementary central-binomial estimate. But the mixed uniform law passes: on the first half the integer divisor bound applies; on the second half equality of abscissa m-sums fixes the row multiplicities by the disjoint radix offsets since the *total* digit increments have magnitude far below N^20 W. Its energy is therefore <=m! (N/2)^(-m). Fourier Minkowski for the sector mixture gives E_m(U)<=N^(-m+o_m(1)). The same estimates hold at any fixed moment when bounding dominated restrictions.

Across the ENTIRE original physical input, not just in one sector, any tested packet of fewer than floor(d/2) rows fails to give even a single nontrivial anchored secant on ANY additional exterior row. A nonzero target abscissa difference h w_r equaling a signed sum of source abscissa differences would give h v_r=sum_j h_j v_{r_j}, where the digit coefficients are bounded by O_m(H). Indeed after collecting repeated source rows every coordinate of the potential difference has magnitude O_m(N³)<T, so zero radix value implies all coefficients are zero one coordinate after another modulo T. This contradicts the choice of the code vectors because r is not a source name, h is nonzero, and the total number of distinct vectors is <=floor(d/2). Thus every geometric source test of the kind (2) with Q>=2 requires source depth Omega(rho m) to serve new rows, even in a genuine configuration where both separate marginals fail their near-base tests. This prevents obtaining a number of independent disjoint source packets diverging with m solely from those marginal tests and the geometric mechanism. It is not a lower bound on packet size at a full mixed-energy failure.

As a finite illustration, a six-vector d=6 code on [6]^6 had all 20 three-vector minors tests of independence pass (at least one nonzero order-three minor for each triple); exact enumeration of 302,460 centered two-source difference sums yielded no nonzero target secant on any exterior row.

**Boundary.** The reverse threshold saves a factor L in the per-packet target cost; L in this argument is a large constant, not an amplifier diverging with m. The selected rectangle *does* grow with N and witnesses a real common set of contour-rich physical rows at many source packets, but selection prevents multiplying its success probabilities. No unrestricted estimate excludes high-multiplicity planar contours on arithmetically complicated slopes along with the true product residual. Thus unrestricted uniform Slopes is not proved.

**Reproducibility.** Exact integer checks of (1)'s prefix rank subprobability on N=2,3,4, m=2, three signed orderings: 159 product-compatible row-list flags, 59,037 individual anchored-flag paths, zero violations. Separately, for four physical target tuples, N=2,H=4,L=2,q=3, exact all-pass mask enumeration and the independently convolved unnormalized packet law agreed on all 1,116 two-packet residual bins. Neither finite check is used as proof.