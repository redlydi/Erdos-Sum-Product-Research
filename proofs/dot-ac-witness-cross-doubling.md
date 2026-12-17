# Cross-doubling constraints on scalar popularity witnesses

These necessary conditions apply to the scalar witnesses in [the inverse popularity theorem](dot-ac-inverse-popularity.md). They use classical growth estimates but do not assume rank or height bounds.

## Additive noise must expand under multiplication

Let \(T\subset\mathbb Q\) be finite, \(n=|T|\), and suppose at least \(M\ge c N^\alpha\) distinct nonzero shifts each have overlap \(|T\cap(T+h)|\ge pn\) with \(p=N^{-u}\), fixed \(c,\alpha>0\). Summing representations of all shifts gives \(Mpn\le n^2\), hence \(n\ge cN^{\alpha-u}\).

Set \(K_\times=|TT|/|T|\). If \(0<u<3\alpha/7\), then
\[
 K_\times\gg N^{(3\alpha-7u)/(4C)}
\]
for a fixed absolute \(C>0\) supplied by [Hanson–Roche-Newton–Zhelezov II, Theorem 1.7](https://arxiv.org/abs/1806.01697) at \(\gamma=1/4\). Indeed, removing zero from \(T\) loses at most two representations for any one shift, and the remaining product doubling is at most \(2K_\times\) once \(n\ge2\). The theorem bounds the number of ordered pairs in the remaining set satisfying \((x-y)/h=1\) by \(n^{1/4}(2K_\times)^C\). Here \(pn\gg N^{\alpha-2u}\to\infty\), so this is at least \(pn/2\) by popularity. Therefore \(K_\times^C\gg p n^{3/4}\gg N^{(3\alpha-7u)/4}\).

## Multiplicative noise must expand under addition

Let \(Z\subset\mathbb Q_{>0}\), \(n=|Z|\), with at least \(M\ge cN^\alpha\) popular ratios, each with \(|Z\cap rZ|\ge pn\). Set \(K_+=|Z+Z|/|Z|\). Their contribution to multiplicative energy is at least \(M(pn)^2\); [Solymosi's multiplicative energy bound](https://arxiv.org/abs/0806.1040) gives \(E_\times(Z)\le4\lceil\log_2 n\rceil |Z+Z|^2\) for \(n\ge2\). Thus
\[
 K_+\ge p\sqrt{M/(4\lceil\log_2 n\rceil)}.
\]
If also \(n\le N^D\) with fixed \(D\), this is \(\gg_{c,D} N^{\alpha/2-u}/\sqrt{\log N}\).

## Apply to the original labels

- In Slopes, there are \(N^3\) distinct first coordinates and \(N^3\) distinct second coordinates, so each additive scalar witness has \(\alpha=3\) (omit a possible zero). The slope witness has \(\alpha=1\).
- In Shifts, the nonzero shift coordinate has \(\alpha=1\). On each normalized endpoint side there are \(bN^3\) distinct actual endpoints. A specified normalized value can yield at most \(b\) distinct endpoints, one per center, so each side has at least \(N^3\) distinct normalized values and its scalar witness has \(\alpha=3\).

In particular, at the inverse theorem's witness scale \(p\gg N^{-2\rho}\) (or with any fixed slightly larger \(u>2\rho\)), every additive witness must have polynomial multiplicative doubling, and every multiplicative witness must have polynomial additive doubling. Small **cross**-doubling cannot explain any counterexample to (AC); this does not force the witnesses to have small doubling in their own operations, and does not exclude arbitrary witnesses. No such doubling assumption should be inserted into the original problem.