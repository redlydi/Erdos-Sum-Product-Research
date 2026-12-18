# Corrected lacunary gap calculation in the Grok audit

Read-only cross-check of [Grok's note at 22a3fbd1](https://github.com/redlydi/Erdos-Sum-Product-Research/blob/22a3fbd1/grok-research/06-rational-ac-audit/AUDIT-slopes-round-27.md), section "Projected secant gaps." Its projected-gap determinant identity and physical lacunary conclusion at \(T=N^2\) are right. The stated reason, that a nonzero leading coefficient implies nonvanishing at an integer \(T\), is not a valid inference. Its claim for ALL nonzero integer multipliers is false: on slopes \(r<s<t\) take \(a=T^{t-r}, b=T^{t-s}, c=1\). Their abscissa changes \(aT^r,bT^s,cT^t\) are all \(T^t\), a common nonzero horizontal gap. The following absolute/divisibility proof restores the intended physical conclusion, uniformly for the actual admissible multipliers.

Let \(N\ge3,\ T=N^2,\ 1\le r<s<t\le N\), with nonzero signed integers \(a,b,c\) of absolute value at most \(T-1\), as forced by differences of the \(N^2\) interval indices on each row. If the three directed displacement vectors lie on an affine line away from the origin (as required for a common nonzero projected gap), the determinant vanishes. Put \(u=s-r,\ v=t-s\). Factoring out \(T^{r+s}\) gives
\[
             vbcT^{u+v}-(u+v)acT^v+uab=0.
\]
Divide by \(bcT^v\) and take absolute values:
\[
 vT^u \le (u+v)(T-1) + u(T-1)/T^v <T^2 .
\]
Here \(u+v\le N-1\), \(v\ge1\). Thus \(u=1\). Reduction modulo \(T^v\) then gives \(T^v\mid ab\); since \(0<|ab|<T^2\), \(v=1\). The consecutive case gives \(bcT^2-2acT+ab=0\). Dividing by \(|c|T\) yields \(|b|T\le2(T-1)+|b|(T-1)/T\), forcing \(|b|\le2\). The divisibility \(T\mid ab\) rules out \(|b|=1\), and \(|b|=2\) forces \(T\) even and \(a=\pm T/2\). Then
\[
            |c|=\frac{|ab|}{T\,|2a-bT|}\le\frac1T<1,
\]
a contradiction. This proves that a nonzero projected gap is common to at most TWO physical rows, irrespective of the selected rational projection. Every two secants on distinct rows do permit one common projection, as the original audit observes. For \(N=2\) the upper bound is immediate.

This correction does not change the overall audit verdict: the construction supplies admissible low projected-gap multiplicity, not an all-law AC failure. The seven-direction example in that audit establishes lack of small monomial dependence at fixed smaller arity; it makes no statement by itself about arbitrary bounded-format nonlinear packets or true high-rate positive data.
