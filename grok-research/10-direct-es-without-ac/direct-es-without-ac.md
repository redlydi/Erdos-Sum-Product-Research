# Direct sum-product arguments that do not use the affine collision conjecture

The integer Erdős–Szemerédi conjecture is **OPEN**. Nothing in this note is a proof of it, an appeal to the affine collision conjecture, or a transcription of an external sum-product certificate.

What is proved is a constant-fraction quadratic sumset bound for one infinite family that the earlier non-AC note left conditional: geometric rectangles whose two bases each have a prime factor the other does not. The 2–3 grid is the model case. The argument is elementary. It does not use Vojta’s conjecture, the Schmidt subspace theorem, S-unit bounds, abc, or Qiu’s estimates.

Labels mean what they say.

- **PROVEN INDEPENDENTLY.** The argument is written here and does not quote an external sum-product theorem.
- **BORROWED.** A statement taken from elsewhere. None of these is an input to the proofs below. The one bibliographic pointer is context for why a real-variable argument cannot finish the conjecture.
- **REMAINING RESTRICTIONS & QUANTIFIERS.** Hypotheses that are still in force after the proof.
- **REFUTED.** A stated general claim is false, with a concrete witness.
- **OPEN.** A precise question this note does not settle.

Finite checks are checks, not proofs. From the repository root:

```sh
python3 grok-research/10-direct-es-without-ac/scripts/verify_direct_es.py
```

The script uses integer arithmetic and `fractions.Fraction`. It writes `data/direct-es-checks.json`. Every numerical constant quoted below is taken from a run of that script with zero failures.

## 1. What was already on the other branches

Read-only, not checked out and not modified:

| Source | Tip used | What it contributes here |
|---|---|---|
| `origin/cursor/non-ac-sum-product-bcd1` | `b348756` | The previous non-AC manuscript. It proves the archimedean divisor envelope, arithmetic and geometric progressions, separated dyadic skeletons, and the lower bound \(n^{3/2}/16\) for the square-free \(2\)-\(3\) rectangle. It leaves the cofactor multiplicity of \(3^\alpha+2^\beta\) open, and with it the passage from \(n^{3/2}\) to \(n^{2-\varepsilon}\). |
| `origin/research/sum-product-investigation` | `2045eb47` | Rounds XXVII–XXVIII. Those rounds are about Slopes and Shifts. Their “cofactor” is bookkeeping for projective slope data. They do not prove the integer sum-product conjecture, and this note does not continue that argument. |

The same base already contains `proofs/few-prime-factors.md`: if every element has \(o(\log n/\log\log n)\) distinct prime factors and a signed sumset is at most \(n^{2-\delta}\), the product set is \(n^{2-o(1)}\). The contrapositive, for a fixed pair of bases, already forces a sumset \(n^{2-\delta}\) once the product set is only linear, because each element then has a bounded number of prime factors. That loss is a positive \(\delta\), not a constant fraction of \(n^2\). The proof below does not use that argument. It gives \(|A+A|\ge n^2/32\) for every large rectangle in the family, with an explicit size threshold.

## 2. Notation

\(g,h\ge 2\) are integers. A prime \(p\) is **private to \(h\) against \(g\)** when \(p\) divides \(h\) and \(p\) does not divide \(g\). Private to \(g\) against \(h\) is symmetric. Write \(v_p\) for the \(p\)-adic valuation. \(A+A\) and \(AA\) are unordered with replacement, so \(|A+A|\) counts distinct sums \(a+b\) with \(a,b\in A\).

Throughout, \(L,M\ge 2\), \(n=LM\), and

\[
A=\{g^i h^j:0\le i<L,\ 0\le j<M\}.
\]

A pair of parameters is **strict** when the \(g\)-exponents and the \(h\)-exponents move in opposite directions: \(0\le i<i+\beta<L\) and \(0\le j<j+\alpha<M\) with \(\alpha,\beta\ge 1\). Its sum is

\[
g^i h^{j+\alpha}+g^{i+\beta}h^j=g^i h^j(h^\alpha+g^\beta).
\]

The **anchor** is \((i,j)\) and the **cofactor** is the positive integer \(h^\alpha+g^\beta\).

## 3. Valuation lemmas

**PROVEN INDEPENDENTLY.**

**Lemma 1 (odd prime).** Let \(q\) be an odd prime, let \(x\) be an integer not divisible by \(q\), and let \(k\ge 1\). Let \(d\) be the multiplicative order of \(x\) modulo \(q\), and let \(e=v_q(x^d-1)\). Then \(e\ge 1\), and

\[
v_q(x^k-1)=
\begin{cases}
e+v_q(k/d) & \text{if }d\mid k,\\
0 & \text{otherwise.}
\end{cases}
\]

In particular \(v_q(x^k-1)\le e+v_q(k)\).

**Proof.** If \(d\) does not divide \(k\), then \(x^k\not\equiv 1\pmod q\), so the valuation is zero. Now suppose \(d\mid k\) and set \(y=x^d=1+q^e m\) with \(q\nmid m\). It is enough to show that \(v_q(y^t-1)=e+v_q(t)\) for every integer \(t\ge 1\).

Write \(t=q^s u\) with \(q\nmid u\) and \(s\ge 0\). If \(s=0\), then

\[
y^t-1=(y-1)(1+y+\cdots+y^{t-1}).
\]

Each power of \(y\) is \(1\) modulo \(q\), so the sum of \(t\) such terms is \(t\not\equiv 0\pmod q\). The valuation equals \(e\).

Next, \(v_q(y^q-1)=e+1\). Expand \(y=1+z\) with \(z=q^e m\) and

\[
\sum_{j=0}^{q-1} y^j
=\sum_{i\ge 0} z^i\sum_{j=i}^{q-1}\binom{j}{i}.
\]

The \(i=0\) term is \(q\), of valuation \(1\). The \(i=1\) term is \(z\cdot q(q-1)/2\), of valuation \(e+1\), because \(q>2\) divides neither \(2\) nor \(q-1\). For \(i\ge 2\) the valuation is at least \(2e\ge e+1\ge 2>1\). The sum therefore has valuation exactly \(1\), and \(v_q(y^q-1)=e+1\).

Iterating gives \(v_q(y^{q^s}-1)=e+s\). Multiplying the exponent by the \(q\)-free factor \(u\) does not raise the valuation, by the coprime case already proved. Hence \(v_q(y^t-1)=e+s=e+v_q(t)\).

**Lemma 2 (the prime \(2\)).** Let \(x\) be odd and \(k\ge 1\). Set \(e=v_2(x^2-1)\). Then \(e\ge 3\) and \(v_2(x^k-1)\le e+v_2(k)\). More precisely, the valuation equals \(v_2(x-1)\) when \(k\) is odd, and equals \(e+v_2(k)-1\) when \(k\) is even.

**Proof.** The two even numbers \(x-1\) and \(x+1\) differ by \(2\), so one of them is divisible by \(4\). Their product has valuation at least \(3\).

If \(k\) is odd, \(x^k-1=(x-1)(1+x+\cdots+x^{k-1})\). There are \(k\) odd summands, so the sum is odd and the valuation equals \(v_2(x-1)\).

If \(v_2(y-1)=f\ge 2\), write \(y=1+2^f m\) with \(m\) odd. Then

\[
y^2-1=2^{f+1}m+2^{2f}m^2=2^{f+1}(m+2^{f-1}m^2),
\]

and the term in parentheses is odd because \(f\ge 2\). Thus \(v_2(y^2-1)=f+1\). Starting from \(v_2(x^2-1)=e\ge 3\) and iterating, \(v_2(x^{2^s}-1)=e+s-1\) for \(s\ge 1\). For \(k=2^s t\) with \(t\) odd and \(s\ge 1\), the odd-exponent case applied to \(x^{2^s}\) gives

\[
v_2(x^k-1)=e+s-1=e+v_2(k)-1.
\]

**REMAINING RESTRICTIONS & QUANTIFIERS.** Lemmas 1 and 2 are for a single prime not dividing the base. They are not a bound on the number of prime factors of \(x^k-1\).

The script compares the inequality \(v_p(x^k-1)\le e+v_p(k)\) on \(1441\) triples \((p,x,k)\). There were no failures. That run does not replace the proof.

## 4. Collisions of two pure powers

**PROVEN INDEPENDENTLY.**

Fix \(g,h\ge 2\) with a private prime on each side. Let \(q\) be the least prime dividing \(g\) but not \(h\), let \(p\) be the least prime dividing \(h\) but not \(g\), and write \(v=v_q(g)\). Let \(e_q\) be the constant of Lemma 1 or 2 for the base \(h\) at the prime \(q\), and let \(e_p\) be the constant for the base \(g\) at the prime \(p\).

**Lemma 3 (orientation and the cell equation).** Suppose

\[
h^{\alpha}+g^{\beta}=h^{\alpha'}+g^{\beta'}
\]

with positive integers \(\alpha>\alpha'\) and \(\beta,\beta'\ge 1\). Then \(\beta'>\beta\). Setting \(c=\alpha'\), \(b=\beta\), \(w=\alpha-\alpha'\) and \(u=\beta'-\beta\), one has \(c,b,w,u\ge 1\) and

\[
h^c(h^w-1)=g^b(g^u-1).
\]

Different unordered pairs of representations produce different cells \((c,b)\) or different solutions \((w,u)\) of that cell. For a fixed cell and a fixed \(w\), there is at most one \(u\).

**Proof.** The left side of \(h^{\alpha}-h^{\alpha'}=g^{\beta'}-g^{\beta}\) is positive, so \(\beta'>\beta\). The displayed equation is that identity factored. The map from an unordered pair of distinct representations to \((c,b,w,u)\) is injective because \(\alpha=c+w\), \(\beta=b\), \(\alpha'=c\) and \(\beta'=b+u\). If two solutions of the same cell shared \(w\), they would share the positive integer \(g^u=1+h^c(h^w-1)/g^b\), hence share \(u\).

**Lemma 4 (exponent ceiling).** In the notation of Lemma 3, with \(1\le u,w<X\),

\[
c\le e_p+\lfloor\log_2(X-1)\rfloor,
\qquad
b\le e_q+\lfloor\log_2(X-1)\rfloor.
\]

**Proof.** The private prime \(p\) does not divide \(g\), and \(h^w-1\equiv -1\pmod p\), so

\[
c\,v_p(h)=v_p(h^c(h^w-1))=v_p(g^b(g^u-1))=v_p(g^u-1).
\]

Lemma 1 or 2 bounds the right side by \(e_p+v_p(u)\). Also \(v_p(u)\le\lfloor\log_2 u\rfloor\) because \(u\ge 2^{v_p(u)}\), and \(u\le X-1\). Since \(v_p(h)\ge 1\),

\[
c\le e_p+\lfloor\log_2(X-1)\rfloor.
\]

The same reading at \(q\), using \(g^u-1\equiv -1\pmod q\), gives \(b\,v=v_q(h^w-1)\le e_q+v_q(w)\), and the bound on \(b\) follows.

**Lemma 5 (gap inside one cell).** Let \(\mu\ge 1\) be minimal with \(h^\mu\ge g\), and let \(\lambda\ge 1\) be minimal with \((q^v)^\lambda\ge h\). For \(X\ge 2\) let \(t_X\ge 1\) be minimal with

\[
h^{t_X}\ge X\,q^{e_q}.
\]

Set \(r=\lambda t_X-1\). Both \(\lambda\) and \(t_X\) are at least \(1\), so \(r\ge 0\). If \(r=0\), the cell equation has at most one solution with \(1\le w<X\). If \(r\ge 1\), set \(W=\mu r\). Then that number of solutions is at most \(W\).

**Proof.** Let \((w,u)\) and \((w',u')\) be solutions of the same cell with \(w'>w\ge 1\). Lemma 3 forces \(u'>u\). Subtracting the two copies of the cell equation yields

\[
h^{c+w}(h^{w'-w}-1)=g^{b+u}(g^{u'-u}-1).
\]

The prime \(q\) does not divide \(h\), and \(g^{u'-u}-1\equiv -1\pmod q\), so

\[
v_q(h^{w'-w}-1)=(b+u)v.
\]

Lemma 1 or 2 then gives \((b+u)v\le e_q+v_q(w'-w)\). Once the exponent \((b+u)v-e_q\) is at least \(1\), \(w'-w\) is divisible by that power of \(q\) and is therefore at least the power itself.

The size identity \(g^{b+u}=h^c(h^w-1)+g^b\) and \(h^w-1\ge h^{w-1}\) give the strict inequality \(g^{b+u}>h^{c+w-1}\). Let \(t=t_X\). If \(c+w-1\ge \mu r\), then \(h^{c+w-1}\ge h^{\mu r}\ge g^r\). The largest integer \(s\) with \(g^s\le h^{c+w-1}\) therefore satisfies \(s\ge r\). The integer \(g^{b+u}\) is a pure power of \(g\) and is strictly larger than \(g^s\), so \(b+u\ge s+1\ge r+1=\lambda t\). Hence \((b+u)v-e_q\ge v\lambda t-e_q\). The next display shows that this exponent is at least \(1\), so the divisibility above applies and

\[
w'-w\ge q^{v\lambda t-e_q}.
\]

By definition of \(\lambda\) and \(t_X\), \((q^v)^{\lambda t}\ge h^t\ge X q^{e_q}\). Since \(q\ge 2\), the exponent \(v\lambda t-e_q\) is nonnegative, and the displayed power of \(q\) is at least \(X\ge 2\). Any later solution therefore jumps by at least \(X\).

If \(r=0\), then \(\lambda=t_X=1\). Every solution has \(c+w-1\ge 1>\mu r=0\), so every solution jumps by at least \(X\). At most one can satisfy \(w<X\).

If \(r\ge 1\), the same jump applies to every solution with \(w\ge W=\mu r\), because then \(c+w-1\ge w\ge W\). At most one solution lies in \([W,X)\). Each integer \(w\) contributes at most one solution, so \([1,W)\) contributes at most \(W-1\). The total is at most \(W\).

**Theorem 6 (bad representations below an exponent).** Let \(X\ge 2\) and let \(R(X)\) be the number of pairs \((\alpha,\beta)\) with \(1\le\alpha,\beta<X\) for which \(h^\alpha+g^\beta\) has a second representation \(h^{\alpha'}+g^{\beta'}\) with \(1\le\alpha',\beta'<X\). Let \(c_{\mathrm{cap}}=e_p+\lfloor\log_2(X-1)\rfloor\), \(b_{\mathrm{cap}}=e_q+\lfloor\log_2(X-1)\rfloor\), and let \(B_{\mathrm{cell}}\) be the per-cell maximum from Lemma 5. Then

\[
R(X)\le 2\,c_{\mathrm{cap}}\,b_{\mathrm{cap}}\,B_{\mathrm{cell}}.
\]

**Proof.** Every colliding unordered pair of representations contributes one solution of one cell, and Lemma 4 puts that cell inside \(\{1,\ldots,c_{\mathrm{cap}}\}\times\{1,\ldots,b_{\mathrm{cap}}\}\). Lemma 5 bounds the solutions in each cell. A representation counted by \(R(X)\) lies in at least one such unordered pair, and each pair contains two representations, so \(R(X)\) is at most twice the number of pairs.

**REMAINING RESTRICTIONS & QUANTIFIERS.** The bound depends on \(g\) and \(h\) through \(p,q,e_p,e_q,\mu,\lambda\), and it grows with \(X\). It is not an absolute bound on the number of solutions in all positive integers. For \((g,h)=(2,3)\) and \(X=60\) the script finds exactly three colliding values,

\[
11=3^2+2^1=3^1+2^3,\qquad
35=3^3+2^3=3^1+2^5,\qquad
259=3^5+2^4=3^1+2^8,
\]

six bad representations, and one solution in each cell, against a proved allowance of \(1056\) bad representations. The search is evidence that the allowance is loose. It is not a proof that a fourth value never appears.

## 5. The rectangle

**PROVEN INDEPENDENTLY.**

**Lemma 7 (reading the anchor).** Assume \(g\) and \(h\) each have a private prime, and let \(p,q,v\) be as in §4. For every strict sum

\[
\sigma=g^i h^j(h^\alpha+g^\beta)
\]

one has \(v_p(\sigma)=j\,v_p(h)\) and \(v_q(\sigma)=i\,v\). In particular the anchor is a function of \(\sigma\). Consequently two strict pairs with distinct pairs \((\text{anchor},\text{cofactor})\) have distinct sums, the parametrization \((i,j)\mapsto g^i h^j\) is injective, and

\[
|AA|=(2L-1)(2M-1).
\]

**Proof.** The private prime \(p\) divides \(h^\alpha\) and does not divide \(g^\beta\), so \(v_p(h^\alpha+g^\beta)=0\). It also does not divide \(g^i\). Therefore \(v_p(\sigma)=j\,v_p(h)\). The symmetric computation at \(q\) recovers \(i\). Different anchors produce different sums, and the same anchor with two different cofactor integers produces different sums. Applying the same reading to a pure product \(g^{i+i'}h^{j+j'}\) shows that exponent sums are unique, and those sums fill a rectangle of side lengths \(2L-1\) and \(2M-1\).

The cofactor may share a prime factor with \(gh\). Privacy of \(p\) and \(q\) is what keeps the valuation of the cofactor equal to zero at those two primes. Coprimeness of \(g\) and \(h\) is not required.

**Lemma 8 (strict pairs).** The number of strict pairs is

\[
N=\frac{L(L-1)M(M-1)}{4}.
\]

Furthermore

\[
N-\frac{n^2}{16}
=\frac{LM}{16}\bigl((L-2)(3M-4)+2(M-2)\bigr)\ge 0,
\]

with equality if and only if \(L=M=2\).

**Proof.** For each \(\alpha\in\{1,\ldots,M-1\}\) and \(\beta\in\{1,\ldots,L-1\}\) there are \((M-\alpha)(L-\beta)\) anchors. Summing the product of two independent triangular numbers gives \(N\). The identity is

\[
4(L-1)(M-1)-LM=(L-2)(3M-4)+2(M-2),
\]

and both factors on the right are nonnegative for \(L,M\ge 2\).

**Theorem 9 (private-prime rectangles).** Assume each of \(g,h\ge 2\) has a private prime against the other. Let \(X=\max(L,M)\), let \(R(X)\) be the number of bad representations in Theorem 6, and let \(B(X)\) be the explicit upper bound proved there. Then \(R(X)\le B(X)\) and

\[
|A+A|\ge N-n\,R(X)\ge N-n\,B(X),
\]

with \(N=L(L-1)M(M-1)/4\), and \(|AA|=(2L-1)(2M-1)\). Let \(n_0(g,h)\) be the least integer \(n\ge 4\) such that \(B(m)\le m/32\) for every integer \(m\ge n\). This integer exists. For every rectangle with \(LM\ge n_0(g,h)\),

\[
|A+A|\ge\frac{n^2}{32}.
\]

**Proof.** Distinct pairs \((\text{anchor},\text{cofactor})\) give distinct sums by Lemma 7, so the number of distinct strict sums equals \(N\) minus the number of redundant strict pairs. A redundant representation uses a cofactor value that has another representation inside the same grid, hence both representations have exponents strictly less than \(X\). Each bad representation sits in at most \(LM=n\) anchors. Therefore the number of redundant strict pairs is at most \(n\,R(X)\le n\,B(X)\).

For the constant-factor form, \(B\) is nondecreasing in the exponent limit: increasing \(X\) cannot decrease \(\lfloor\log_2(X-1)\rfloor\) or \(t_X\). Also \(\max(L,M)\le n/2\le n\) when \(L,M\ge 2\), so \(B(\max(L,M))\le B(n)\). Lemma 8 gives \(N\ge n^2/16\). Once \(B(n)\le n/32\),

\[
|A+A|\ge N-n\,B(\max(L,M))\ge\frac{n^2}{16}-n B(n)\ge\frac{n^2}{16}-\frac{n^2}{32}=\frac{n^2}{32}.
\]

The integer \(n_0\) is the first point after which the test never fails. A single crossing \(B(n)\le n/32\) is not enough: \(B\) is constant on stretches and then jumps. For bases \(4\) and \(15\) the first success is \(n=307648\), where \(B=9614\). At \(n=355958\) the allowance jumps to \(11362\), and the test fails on the integers from \(355958\) through \(363583\). The stable threshold is \(363584\).

Existence, and an explicit point after which the test cannot fail, come from a closed majorant. Let \(s=\lfloor\log_2(q^{e_q})\rfloor\). For \(n\ge 2\) write \(x=\lfloor\log_2 n\rfloor\), so \(2^x\le n<2^{x+1}\). Then

\[
e_p+\lfloor\log_2(n-1)\rfloor\le e_p+x,
\]

and the same bound holds for \(e_q\). Also \(t_n\le x+s+2\). Indeed \(h\ge 2\), so \(h^t\ge 2^t\), and the least integer \(t\) with \(2^t>n q^{e_q}\) equals \(\lfloor\log_2(n q^{e_q})\rfloor+1\). The integer \(q^{e_q}\) satisfies \(q^{e_q}<2^{s+1}\), and \(n<2^{x+1}\), hence

\[
n\,q^{e_q}<2^{x+s+2}.
\]

That least \(t\) is at most \(x+s+2\), and so is \(t_n\). Lemma 5 bounds the solutions in one cell by \(\mu\lambda t_n\). Multiplying the two caps, this cell bound, and the factor \(2\) from Theorem 6 gives

\[
B(n)\le 2(e_p+x)(e_q+x)\mu\lambda(x+s+2).
\]

Set \(P(y)=64\mu\lambda(e_p+y)(e_q+y)(y+s+2)\). The estimate says \(32 B(n)\le P(x)\). The constants satisfy \(e_p\ge 1\), \(e_q\ge 1\) and \(s\ge 0\). Cross-multiplying the first comparison gives the nonnegative difference \(e_p-1\), so for every integer \(y\ge 1\)

\[
\frac{e_p+y+1}{e_p+y}\le\frac{y+2}{y+1},
\]

and the same comparison holds for \(e_q\). Cross-multiplying the third factor gives the positive difference \(s+1\), hence

\[
\frac{y+s+3}{y+s+2}\le\frac{y+2}{y+1}.
\]

For \(y\ge 4\), cross-multiplying \((y+2)/(y+1)\) against \(6/5\) gives the nonnegative difference \(y-4\). The quotient \(P(y+1)/P(y)\) is the product of those three factors, so each factor is at most \(6/5\) and

\[
\frac{P(y+1)}{P(y)}\le\Bigl(\frac{6}{5}\Bigr)^3=\frac{216}{125}<2,
\]

the last step because \(216<250\).

Let \(x_0\ge 4\) be the least integer with \(P(x_0)\le 2^{x_0}\). The ratio bound gives \(P(x)\le 2^x\) for every integer \(x\ge x_0\). Every \(n\ge 2^{x_0}\) then has \(x\ge x_0\) and \(32 B(n)\le P(x)\le 2^x\le n\). The script computes this \(x_0\), walks each plateau of \(B\) on the finite range \(4\le m<2^{x_0}\), and returns the least \(n_0\) whose tail satisfies the test. It does not build rectangles of cardinality \(n_0\).

**REMAINING RESTRICTIONS & QUANTIFIERS.**

- Both bases are fixed before \(n\) tends to infinity. The threshold \(n_0(g,h)\) and the allowance \(B(n)\) depend on those two integers.
- Each base must have a prime factor the other does not. The witness in §8 shows that this hypothesis cannot be omitted from the anchor step.
- The closed lower bound \(N-n B(X)\) is often negative for small rectangles, because \(B(X)\) counts a window of representations rather than the collisions present on a small grid. On the \(6\times 6\) grid of bases \(2,3\), \(N=225\) and the allowance produces a negative number, while the exact sumset has size \(480\). The inequality \(|A+A|\ge n^2/32\) is claimed only for \(n\ge n_0(g,h)\).
- Below that threshold the theorem still supplies \(|A+A|\ge N-n R(X)\), and the exact identity \(|A+A|\ge(\text{number of distinct strict sums})\) is valid for every finite rectangle. The script checks the latter, together with anchor reading, on \(40\) rectangles. It does not check rectangles of cardinality \(n_0\).

**Thresholds computed from Theorem 6.** For each pair in this table, \(B(n_0)=n_0/32\), the preceding integer fails the test, and \(B(m)\le m/32\) for every \(m\ge n_0\). The column \(x_0\) is the tail exponent: the majorant gives the test for every \(n\ge 2^{x_0}\).

| \(g\) | \(h\) | \(n_0(g,h)\) | \(B(n_0)\) | \(x_0\) |
|---:|---:|---:|---:|---:|
| \(2\) | \(3\) | \(816640\) | \(25520\) | \(21\) |
| \(3\) | \(2\) | \(1298304\) | \(40572\) | \(21\) |
| \(2\) | \(5\) | \(816640\) | \(25520\) | \(22\) |
| \(3\) | \(5\) | \(392768\) | \(12274\) | \(21\) |
| \(4\) | \(9\) | \(401280\) | \(12540\) | \(21\) |
| \(6\) | \(35\) | \(816640\) | \(25520\) | \(23\) |
| \(8\) | \(3\) | \(827904\) | \(25872\) | \(21\) |
| \(9\) | \(2\) | \(3238400\) | \(101200\) | \(22\) |
| \(4\) | \(15\) | \(363584\) | \(11362\) | \(21\) |
| \(10\) | \(21\) | \(857472\) | \(26796\) | \(23\) |

For bases \(2\) and \(3\), every rectangle with \(n\ge 816640\) therefore satisfies \(|A+A|\ge n^2/32\), while \(|AA|=(2L-1)(2M-1)\le 4n\). This is the full \(2-\varepsilon\) statement for this family, with a constant fraction rather than an \(\varepsilon\)-loss. It removes the cofactor hypothesis that `b348756` left open, and it applies to every pair of primes, not only \(\{2,3\}\).

The same statement includes bases that are not coprime, provided the private-prime condition holds. On the \(4\times 5\) rectangle of bases \(6\) and \(15\), \(\gcd(6,15)=3\), sixty strict cofactors share a prime factor with \(90\), and the anchor reading still has no mismatches and no cross-anchor sums. The exact sumset has size \(207\) and the product set has size \(63=(2\cdot 4-1)(2\cdot 5-1)\).

## 6. Geometric progressions

**PROVEN INDEPENDENTLY.**

**Theorem 10.** Let \(a>b\ge 1\) with \(\gcd(a,b)=1\), and let \(K\) be a finite set of integers. Suppose that for every \(k\in K\) the number \(x_k=c(a/b)^k\) is a positive integer, for one fixed positive rational \(c\), and that the \(x_k\) are pairwise distinct. Then all \(n(n+1)/2\) unordered pair sums are distinct, where \(n=|K|\).

**Proof.** Let \(p\) be a prime divisor of \(a\). Then \(p\) does not divide \(b\), so \(v_p(x_k)=v_p(c)+k\,v_p(a)\) is strictly increasing in \(k\), even if \(v_p(c)\) is negative. If \(i<j\), then \(v_p(x_j)\ge v_p(x_i)+1\), and there is no cancellation in the sum:

\[
v_p(x_i+x_j)=v_p(x_i).
\]

A mixed sum therefore determines its smaller index. Two mixed sums that are equal share that index, and cancelling the common term forces the larger indices to agree. Two doubles agree only when they are the same term.

The remaining case is a double equal to a mixed sum, \(2x_k=x_i+x_j\) with \(i<j\). If \(j=k\), cancelling \(x_k\) forces \(x_i=x_k\), contradicting distinctness. Assume \(j\neq k\). Dividing by the positive rational \(x_i\) gives

\[
2\Bigl(\frac{a}{b}\Bigr)^{k-i}=1+\Bigl(\frac{a}{b}\Bigr)^{j-i}.
\]

Set \(\alpha=k-i\) and \(\beta=j-i\ge 1\).

If \(k<i\), set \(\gamma=i-k\ge 1\). Clearing the denominator produces \(2b^{\gamma+\beta}=a^\gamma(b^\beta+a^\beta)\). A prime divisor of \(b\), if \(b>1\), divides the left side and does not divide the right side, because it divides neither \(a\) nor \(b^\beta+a^\beta\equiv a^\beta\pmod b\). If \(b=1\), then \(2=a^\gamma(1+a^\beta)\ge 2(1+2)=6\).

If \(i\le k<j\), then \(\beta>\alpha\ge 0\) and \(2a^\alpha b^{\beta-\alpha}=b^\beta+a^\beta\). For \(b>1\) the same prime divides the left side and misses the right side. For \(b=1\), \(a^\alpha(2-a^{\beta-\alpha})=1\). Here \(a^{\beta-\alpha}\ge 2\), so the second factor is at most \(0\) and the product is at most \(0\).

If \(j<k\), then \(\alpha>\beta\ge 1\) and \(2a^\alpha=b^\alpha+a^\beta b^{\alpha-\beta}\). The left side is divisible by \(a\) and the right side is congruent to \(b^\alpha\not\equiv 0\pmod a\).

Every ordering of \(k\) against the pair \(\{i,j\}\) falls into one of these cases.

**REMAINING RESTRICTIONS & QUANTIFIERS.** The ratio has to be rational and different from \(1\), and every term has to be a positive integer. A geometric progression of real ratio \(3/2\) that is not an integer progression is not covered, and it need not have distinct sums inside a larger real set.

The script checks consecutive progressions for nine ratios, including \(101/100\), and four non-consecutive exponent sets, comparing each integer term with the same power of a `fractions.Fraction`. No sum collision occurred. It also searches the cleared equation \(2(a/b)^\alpha=1+(a/b)^\beta\) for \(2\le a\le 20\), \(1\le b<a\), \(\gcd(a,b)=1\), \(1\le\beta\le 15\) and \(-12\le\alpha\le 15\), and finds no solution. That search checks the case analysis. It does not replace it.

This is the rank-one boundary of the rectangle theorem. A set \(\{g^{i_0+at}h^{j_0+bt}\}\) with \((a,b)\neq(0,0)\) is a progression of Theorem 10 after the ratio \(g^a h^b\) is written in lowest terms, whenever the terms are positive integers. Private primes are not required for Theorem 10; a single prime in the numerator of the ratio is enough.

## 7. Popular ratios, and why iterating them does not finish the conjecture

**PROVEN INDEPENDENTLY.**

**Lemma 11.** Let \(A\) be a finite set of positive rationals, \(n=|A|\), and let \(r(q)\) be the number of ordered pairs \((a,b)\in A^2\) with \(a/b=q\). Then

\[
\sum_q r(q)^2=\bigl|\{(a,b,c,d)\in A^4:ab=cd\}\bigr|.
\]

In particular the left side is at least \(n^4/|AA|\). If \(|AA|\le n^{1+\varepsilon}\) for some \(0\le\varepsilon<1\), some ratio \(q\neq 1\) has

\[
r(q)\ge n^{1-\varepsilon}-1.
\]

For that \(q\), written \(u/v\) in lowest terms with \(u,v\) positive integers, there is a set \(T\) of positive rationals with \(|T|=r(q)\), \(uT\subset A\) and \(vT\subset A\). If \(A\) consists of positive integers, then so does \(T\). Hence \(|T+T|\le|A+A|\) and \(|TT|\le|AA|\).

**Proof.** For positive rationals, \(ab=cd\) if and only if \(a/c=d/b\). The same count is \(\sum_q r(q)^2\), because \(ad=bc\) if and only if \(a/b=c/d\), and the map \((a,b,c,d)\mapsto(a,d,c,b)\) exchanges the two equations. Cauchy–Schwarz supplies the energy lower bound. The diagonal ratio \(q=1\) contributes \(n^2\), and the sum of the remaining multiplicities is at most \(n^2\), so the largest of them is at least \((n^4/|AA|-n^2)/n^2\). The hypothesis \(|AA|\le n^{1+\varepsilon}\) gives the displayed size. The element \(t=a/u\) equals \(b/v\) and is a positive rational. If \(a\) is a positive integer, coprimeness of \(u\) and \(v\) forces \(u\) to divide \(a\), so \(t\) is a positive integer.

**Proposition 12 (the iteration makes the deficit worse).** Suppose \(|A+A|\) and \(|AA|\) are both at most \(n^{1+\varepsilon}\), and \(|T|\ge n^{1-\varepsilon}-1\) is the fiber of Lemma 11, with \(|T|\ge 1\). Then

\[
|T+T|\le(2|T|)^{(1+\varepsilon)/(1-\varepsilon)},
\]

and the same bound holds for \(|TT|\). Writing \(\varepsilon'=2\varepsilon/(1-\varepsilon)\), this is

\[
|T+T|\le 2^{(1+\varepsilon)/(1-\varepsilon)}\,|T|^{1+\varepsilon'}.
\]

The exponent \(\varepsilon'\) is strictly larger than \(\varepsilon\) whenever \(0<\varepsilon<1\). For every \(\delta>0\) and all sufficiently large \(|T|\), both doubling quantities are at most \(|T|^{1+\varepsilon'+\delta}\).

**Proof.** The hypothesis \(|T|\ge n^{1-\varepsilon}-1\) rearranges to \(n\le(|T|+1)^{1/(1-\varepsilon)}\). For \(|T|\ge 1\) one has \(|T|+1\le 2|T|\), so \(n\le(2|T|)^{1/(1-\varepsilon)}\). Both doubling quantities of \(T\) are at most \(n^{1+\varepsilon}\), and raising the comparison to the power \(1+\varepsilon\) produces the displayed bound. The identity \((1+\varepsilon)/(1-\varepsilon)=1+2\varepsilon/(1-\varepsilon)\) is the definition of \(\varepsilon'\). The constant factor is absorbed by a slightly larger exponent once \(|T|\ge 2^{(1+\varepsilon)/((1-\varepsilon)\delta)}\). The script checks \(\varepsilon'=2\varepsilon/(1-\varepsilon)\), \(\varepsilon'>\varepsilon\), and \((1+\varepsilon)/(1-\varepsilon)=1+\varepsilon'\) as equalities of `fractions.Fraction` at \(\varepsilon\in\{1/100,1/20,1/10,1/5\}\).

**REMAINING RESTRICTIONS & QUANTIFIERS.** Lemma 11 needs \(\varepsilon<1\) and \(n\) large enough that the fiber has at least two elements. It does not put \(T\) inside a progression, a rectangle, or a box of polynomial height.

This is the obstruction to closing the conjecture by popular ratios. The output of the iteration is another simultaneous small-sum and small-product set, with a strictly worse exponent. It is not a set to which Theorem 9 applies, and it is not smaller in the sense that would feed the divisor bound. The ratio-fiber computation in the script is consistent with the identities and does not show a uniform improvement of the exponent: the ratio-\(2\) fiber inside a \(4\times 3\) grid of bases \(2,3\) has size \(9\), sumset \(33\) and product set \(25\), while the grid itself has size \(12\), sumset \(53\) and product set \(35\).

## 8. Refuted claims

**REFUTED.** Anchor reading extends to every pair of integer bases \(g,h\ge 2\).

Witness, inside \(\{4^i 6^j:0\le i<3,\ 0\le j<3\}\):

\[
4^0\cdot 6^2+4^1\cdot 6^0=36+4=40,
\qquad
4^1\cdot 6^1+4^2\cdot 6^0=24+16=40.
\]

The anchors are \((0,0)\) and \((1,0)\). The base \(4=2^2\) has no prime that does not divide \(6\). On the \(5\times 4\) rectangle the script finds \(7\) sums that arise from more than one anchor, \(n=20\), sumset \(199\) and product set \(63\). The example kills anchor uniqueness. It is not a counterexample to the sum-product conjecture: \(199>20^{3/2}/16\).

**REFUTED.** A quadratic lower bound for the \(2\)-\(3\) rectangle requires a multiplicity bound for \(3^\alpha+2^\beta\) that is independent of the exponents. Theorem 9 uses only the logarithmic window bound of Theorem 6. An absolute multiplicity bound may still be true. It is not an intermediate step in this argument.

**Not refuted.** No rectangle, progression, or fiber in the script is a counterexample to the integer conjecture. The \(4,6\) witness is a counterexample to an anchor lemma only.

## 9. What remains open

**OPEN.** The integer Erdős–Szemerédi conjecture. The hypothesis \(|A+A|\le|A|^{1+\varepsilon}\) and \(|AA|\le|A|^{1+\varepsilon}\) for every \(\varepsilon>0\), or even \(\max(|A+A|,|AA|)\le|A|^{2-c}\) for a universal \(c>0\), is not led to a contradiction for a general finite \(A\subset\mathbb Z_{>0}\).

**OPEN.** Rectangles in which one radical divides the other. The family \(\{4^i 6^j\}\) is the model. Small values have large sumsets, and the set embeds into the \(2\)-\(3\) grid as the sheared set \(\{2^{2i+j}3^j\}\). Theorem 9 does not apply to a proper subset of a rectangle, and this note does not supply a replacement count.

**OPEN.** Arbitrary subsets of a private-prime rectangle. A collinear subset is a geometric progression and falls under Theorem 10. A subset with a small product set has a small sumset in the exponent lattice \(\mathbb Z^2\). Polynomial additive doubling in \(\mathbb Z^2\) does not, by itself, produce a large combinatorial subrectangle to which Theorem 9 applies.

**OPEN.** Any route from Lemma 11 to a contradiction for general \(A\). Proposition 12 records that the natural iteration increases the deficit exponent.

**OPEN.** Whether \(R(X)\) in Theorem 6 can be replaced by an absolute constant. The proof allows a polylogarithmic growth, and the searches are finite.

**BORROWED, not used.** `literature/status.md` records that Bloom–Sawin–Schildkraut–Zhelezov construct arbitrarily large positive-real sets with \(\max(|A+A|,|AA|)\le n^{2-c}\). Any argument that never uses integrality, valuations, or prime factorization cannot reach the integer conjecture. This note does not re-prove that construction. Solymosi’s inequality and its real-variable sharpenings are in the same position: they are why the argument above had to use the private prime rather than an energy increment that transfers to \(\mathbb R\).

## 10. Dependency audit

| Input | Used in Theorems 6–10? |
|---|---|
| Affine collision conjecture, Slopes, Shifts | No |
| Qiu’s estimates I–II, or any external sum-product certificate | No |
| Vojta, Schmidt subspace theorem, S-unit theorem, abc, Goel’s compressed-fiber lemma | No |
| `proofs/few-prime-factors.md` | No. Compared in §1 only |
| Lemmas 1 and 2 | Proved in §3 |
| Finite script output | Checks only |

The core count is the strict-pair injection of Lemma 7 together with the cell gap of Lemma 5. Both are specific to the integer factorization of the two bases.

## 11. Reproducing the constants

Command, from the repository root, with Python 3 and the standard library only:

```sh
python3 grok-research/10-direct-es-without-ac/scripts/verify_direct_es.py
```

The run that produced `data/direct-es-checks.json` reported `failures=0`, with \(1441\) valuation comparisons, \(29\) collision searches, and \(40\) rectangles. The \(2\)-\(3\) search through exponents \(60\) found the three values listed in Theorem 6 and no others. The inequality \((16N)^2\ge n^3\), which is \(N\ge n^{3/2}/16\), holds for every \(2\le L,M\le 20\); the main term \(N\) of Theorem 9 is already past the \(n^{3/2}/16\) bound of the earlier note on that range, before the collision allowance is subtracted.
