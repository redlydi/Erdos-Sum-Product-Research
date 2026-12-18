# Rich actual Shift cells have asymptotically small projective endpoint height

**Scope.** Fixed-dimension truncated Vojta (V) as stated in the companion note "Simple external primes for shifted values on a genuine positive terminal" (blob 3164ddde). This does not invoke either Qiu AC estimate. It is an upper bound on the same true terminal as the arithmetic conditions there, not a proof of rational Shifts AC.

Let a genuine exchangeable positive j-word Shifts law have one-slot law mu. Its records are (h,x,y,c_i,c_l), where h nonzero, x,y=x+h>0, and c_i,c_l>0 are the assigned centers. The two positive multiplicative labels are x/c_i and y/c_l; their j-fold products are separately fixed. Clear denominators in the two scalar channels (separately or with a common factor) to obtain positive integers X=x/(c_i u),Y=y/(c_l v) for suitable positive rationals u,v. The terminal products T_X,T_Y are integers. Put C=T_X T_Y and
$$\log C=j(E_\mu\log X+E_\mu\log Y).$$
In particular every true normalized X,Y is at most C, divides C, and none of these bounds assume row or center heights bounded. Let a cell mean a fixed triple (h,c_i,c_l). The raw endpoints within a cell are distinct. Write h_W for the usual logarithmic rational height and z=x/h, so 1+z=y/h.

### 1. Conditional height collapse on diffuse cells

Uniformly over all such true cells having conditional max atom <=alpha→0, one has
$$E_{\mu\mid cell}h_W(z)=o(\log C).$$
Here j is fixed; the function tending to zero can be chosen independent of the terminal data and cell. No convergence rate claimed.

Indeed set a=c_i u/h and b=c_l v/h, which need not have bounded input heights. All record pairs in the cell satisfy
$$bY-aX=1,\quad z=aX,\quad 1+z=bY.$$
A cell of size >=2 has distinct X's. For any two of its distinct realized pairs this linear system for (a,b) is nonsingular, since scalar-multiple rows would give proportional left sides and the common nonzero right side forces equal rows. Cramer's rule, each X,Y<=C, gives numerator and denominator of each of a,b in lowest terms bounded by 2C^2, so h_W(a),h_W(b)<=2log C+log 2. In particular every record of that cell satisfies h_W(z)<=3log C+O(1). The union of {0,-1,infinity} conductor primes of *all* its z divides the product of C and the numerators/denominators of a,b. Thus its log radical is <=log C+2h_W(a)+2h_W(b)<=9log C+O(1).

Take k independent samples from this cell's one-slot conditional law. The tuple's truncated count is at most 9log C+O(1), independently of k. Since x and h determine z and all x's in the cell are distinct, maxatom(z)<=alpha. Outside the fixed proper exceptional set, apply (V) on (P^1)^k with three marks per factor; marks themselves are never hit in Q. Its input height is sum of individual h_W(z)'s. The exceptional set has probability O_{k,Z}(alpha) by polynomial zero counting. Because ALL point heights in the cell are <=3log C+O(1), the exceptional height loss is <=k O_{k,Z}(alpha)(log C+1). Hence
$$(1-\epsilon)E_{\mu\mid cell}h_W(z)
 \le (9/k+O_{k,Z}(\alpha))\log C+O_{k,\epsilon,Z}(1).$$
Distinct integer X's and maxatom <=alpha force C→infinity uniformly. Fix epsilon=1/2, choose any large fixed k, then take alpha small, then let k→infinity to get the assertion. This argument uses a single true cell law; independent samples are not claimed to be one word. The same proof holds for arbitrary rational scalings and signs of h.

### 2. Good cells carry almost all actual one-slot mass for moderate b

Suppose there are N shifts, <=b centers, n=bN^3 records, with unique raw endpoints. Assume the canonical true terminal posterior (possibly symmetrically retained) obeys
$$ \sum_z \mu(z)^2\le N^{2\sigma+o(1)}/n. $$
This is just the unweighted one-slot chi-square bound, not a pointwise uniformity hypothesis. For any fixed delta>0 with b<=N^{2-2sigma-delta}, all but o(1) of mu lies in triples of conditional max atom <=N^{-c_delta}. In fact there are at most M=N b^2 cells; cells with mass <N^{-delta/4}/M have total mass <=N^{-delta/4}. Over the other cells, the mass-weighted conditional sum of squared atom masses is bounded by
$$ M N^{\delta/4}\sum_z\mu(z)^2\le b N^{-2+2\sigma+\delta/4+o(1)}\le N^{-3\delta/4+o(1)}.$$
If the conditional maxatom is >N^{-delta/8}, the conditional squared mass exceeds N^{-delta/4}; Markov proves the assertion. All retained good cells therefore obey the same uniform o(log C) bound, even with arbitrarily large physical centers. This proves
$$E_\mu[1_{\rm good} h_W(x/h)]=o(\log C),\qquad \mu({\rm good})=1-o(1).$$
There is no full untruncated expectation assertion for arbitrary moving centers on the remaining singleton cells.

### 3. No center variation: most height is true same-row content

For b=1, use the same common rational scaling for both endpoint channels, so X=x/w,Y=y/w are positive integers and H_h=h/w=Y-X is a nonzero integer. Each physical row has h_W(x/h)=h_W(X/H_h)<=log C+O(1), even on singleton rows. If sigma<1, §2 therefore yields a full true-terminal mean:
$$ E_\mu h_W(Y/X)=o(\log C).$$
Indeed Y/X=1+1/z and the projective heights differ by at most log 2. Writing g=gcd(X,Y) on each actual record, h_W(Y/X)=log(max(X,Y)/g), hence
$$E_\mu[\log(X/g)+\log(Y/g)]=o(E_\mu\log X+E_\mu\log Y),$$
and g divides |H_h| exactly. Consequently the two raw normalized endpoint logarithms have asymptotically equal means and almost all their mean magnitude resides in an actual divisor of the normalized physical shift. One can choose w as the rational gcd across the whole supported endpoint set, thus not introducing an artificial universal integer factor. This is a relative *height*-collapse, not a bound on the number of different primitive parts; their heights can still be arbitrarily large absolutely. There is no contradiction from globally high, row-dependent common content.

**Outstanding:** for b much larger than N^2 the genuine graph of center pairs in a row need not have diffuse parallel edges, even though its average degree is large. No right to conflate distinct center pairs, transfer the normalized denominator to a raw shift without charging it, or assert similarly collapsed Slopes secants. No unconditional arithmetic upper bound for both failure laws has been reached.