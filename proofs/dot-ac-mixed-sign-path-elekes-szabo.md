# Round VII: Mixed-sign four- and five-path bounds

**PROVEN.** Extend the [same-sign bounds](dot-ac-four-five-path-elekes-szabo.md) to a prescribed sign pattern of four or five residual slots. Require two signed raw product equations, one on the departing endpoints and one on their shifted partners. Each real list contains at most D possible inputs, and ratios use only nonzero numbers with nonzero shifted partners. Four-slot counts are O(D^(12/7)) except the explicit balanced identity described below; five-slot counts are O(D^(8/3)) for every signing and every nonzero target pair. In particular these bounds apply to rational paths without height assumptions. Shifts may even differ per slot: divide each by its own nonzero shift, which only changes the two targets by the same nonzero signed product of the shifts. For a common shift in an actual path layer the exception is exactly as stated below.

## Four slots: the only exceptional signing and target

Invert both target products and signs if needed so that two slots z,w have positive signs. Write e,f∈{−1,1} for signs of x,y; if needed exchange x,y to put a mixed pair in order (+,−). After scaling to unit shift, write
`
 zw=S=P x^(−e)y^(−f),   (1+z)(1+w)=T=Q(1+x)^(−e)(1+y)^(−f).
`
Thus z is a root of z²+(1+S−T)z+S=0 and w=S/z. Work on the complement of the 0 and −1 coordinates and take the primitive polynomial obtained by clearing denominators; the removed content is supported on excluded coordinates because the leading coefficient before taking the primitive part is a product of excluded linear factors.

We verify that the double-root locus z=w=t admits a generic point with x,y,t pairwise distinct and all outside {0,−1}, and with y nonconstant along that locus. The ++ case is in the linked proof. For (+,−) one has
`
 y=x t²/P,  x=[Q−(1+t)²]/[(1+t)²−Qt²/P].
`
These are nonconstant (a constant x would force x=−1 by matching linear terms and then Q=0; a constant y contradicts the expression for (1+x)(1+t)²). They are generically unequal because t²≠P generically. If x=t identically then (1+t)^3=Q(1+t³/P), which has incompatible linear coefficients; if y=t then (t+P)(1+t)=Qt identically, impossible. For (−,−),
`
 xy=t²/P,  x+y=(1+t)²/Q−1−t²/P .
`
If x=y identically the sum is ±2t/√P, so comparing the constant and quadratic terms forces Q=P=1. If x=t or y=t identically then the sum is (1+1/P)t and the same comparison again forces Q=P=1. A constant x or y cannot produce the linear term in the sum because the other root is then a multiple of t². All listed roots are generically nonzero and different from −1 by the product equations. The exceptional (−,−), P=Q=1, precisely says xy=zw and (1+x)(1+y)=(1+z)(1+w); it forces identical unordered pairs by comparing the sums. There can be Θ(D²) ordered solutions there.

At the generic double root the x derivative of the defining signed shifted product is nonzero: its log-x derivative is Qe(a(x)−a(w)), where a(s)=s/(1+s), because w depends multiplicatively on x with exponent −e. Thus the discriminant of the monic quadratic has a simple zero, and it is not a square in C(x,y). The primitive cleared polynomial is irreducible. It depends nontrivially on x and y by the same local log derivatives and on z by the quadratic. On a regular sheet, let X,Y,W be logs of x,y,w. Exactly as in the same-sign proof, the log-derivative ratio H=(e/f)(a(x)−a(w))/(a(y)−a(w)) would have ∂_Y log H algebraic over C(y) if an analytic group form held on any generic open set. But W_Y=f(a(y)−a(z))/(a(z)−a(w)); the derivative of log H is
`
 −a'(y)/(a(y)−a(w)) + [a'(w)(a(x)−a(y))/((a(x)−a(w))(a(y)−a(w)))] W_Y,
`
where a'(s)=s/(1+s)² denotes the log derivative of a with respect to the input coordinate log s. This has a pole at the generic double-root curve and y is nonconstant there. A monic polynomial equation for it over C(y) is impossible by pole order. Hence [Solymosi–Zahl Theorem 1.4](https://arxiv.org/pdf/2211.13294) gives the claimed O(D^(12/7)) count. Eliminate a slot sharing its sign with another slot; in the general signing no claim is made about always eliminating the largest list.

## Five slots: no exceptional targets

Fix a slot u for slicing such that the four remaining signs include at least three with the same sign (with majority +, select a minority sign if there is one). For each admissible complex u the remaining four-slot case has no balanced exception, at the adjusted nonzero targets. Eliminate one of the slots in the majority of these four. The z-monic quadratic over C(x,y,u) is irreducible: a rational root would specialize for generic u to a rational root of the four-slot quadratic, which was excluded. Its primitive clearing is therefore irreducible by Gauss's lemma. It depends on all four coordinates since the monic constant coefficient depends nontrivially on x,y,u separately, and the degree in z is 2. On any generic open analytic group chart, freezing u would give a forbidden analytic group chart in the remaining three coordinates. [Raz–Sharir–de Zeeuw's four-dimensional theorem](https://arxiv.org/abs/1607.03600) gives O(D^(8/3)); the eliminated slot is uniquely determined.

## Layerwise decoding

For prescribed signed center traces, multiply known normalized signed products by the signed products of departing and arriving center factors respectively. This gives the raw targets at each layer regardless of dependencies between the actual lists. A four-slot balanced identity layer can produce only opposite-sign matches of the unordered pair of physical edges (since the shift is common and physical endpoints are distinct). If opposite-sign edge matches are prohibited then the exception contributes zero. Otherwise, of l layers with j nonidentity targets, the count per signed center trace is O_l(D^(2l−2j/7)). The five-slot count per trace is O_l(D^(8l/3)) without exceptions. The moment defect in (AC) is linear in arbitrarily large fixed m; no iteration of these fixed-slot upper bounds to that scale is established.
