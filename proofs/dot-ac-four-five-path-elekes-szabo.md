# Round VII: Subquadratic four-path and subcubic five-path completion

**PROVEN.** Fix a real nonzero shift h, positive raw product targets P₀,Q₀, and k finite lists of ≤D eligible positive departing numbers, with positive shifted endpoints. For k=4 the number of ordered solutions to both product equations ∏x_i=P₀, ∏(x_i+h)=Q₀ is O(D^(12/7)); for k=5 it is O(D^(8/3)). Constants are absolute. No rational height, center rank or nondegeneracy condition is needed. Fixing k−2 entries and applying the quadratic decoder only gives O(D^(k−2)). This improves that exponent at four and five slots, not the moment dependence needed for AC.

## Four slots

Scale by h, with P=P₀/h⁴ and Q=Q₀/h⁴; eliminate w=P/(xyz). Away from x y z=0 the surface is
`
 F_{P,Q}(x,y,z)=(1+x)(1+y)(1+z)(xyz+P)−Qxyz=0.
`
The irreducibility and analytic statements below hold for all complex P,Q≠0. With A=(1+x)(1+y) and B=xy, the quadratic in z has coefficients AB, A(B+P)−QB, AP, with polynomial gcd 1. Its other root is w=P/(xyz). Along the double-root locus z=w=t one has xy=P/t² and x+y=Q/(1+t)²−1−P/t². For generic t the two roots x,y are distinct from each other and from t, since as t→∞ they tend to 0 and −1. They are nonzero and different from −1 at generic finite t because B,A are nonzero. Neither x nor y is constant on a component dominating t: a putative constant y=k would force (1+k)(1+P/(kt²))(1+t)²=Q identically, impossible.

Put a(s)=s/(1+s). At a generic double root F_x≠0: the log-x derivative of the defining product with y,z fixed and w=P/(xyz) is Q(a(x)−a(w)) at a solution, up to a nonzero factor passing back to F. By completing the square with leading coefficient AB≠0 the discriminant has a simple zero in the x direction. It is not a square in C(x,y). By primitivity F is irreducible; it depends nontrivially on every variable.

Use local coordinates X=log x,Y=log y,Z=log z and W=log w. The ratio of X and Y implicit derivatives (holding Z as a formal coordinate) on a regular sheet equals H=(a(x)−a(w))/(a(y)−a(w)). If a local analytic sum form φ(X)+ψ(Y)+χ(Z)=0 held, H=φ'(X)/ψ'(Y), so G=∂_Y log H along the sheet would depend only on Y. Such a G would be algebraic over C(y): fix a generic x in the analytic neighborhood, use the algebraicity of the roots there, and extend the resulting polynomial identity on the surface by irreducibility. But direct differentiation, with a'(s)=s/(1+s)² meaning the log-s derivative, gives
`
 G=−a'(y)/(a(y)−a(w))
    + a'(w)(a(x)−a(y))/((a(x)−a(w))(a(y)−a(w))) · (a(y)−a(z))/(a(z)−a(w)).
`
Here W_Y=(a(y)−a(z))/(a(z)−a(w)) follows by differentiating the two product identities. At the generic double-root locus only a(z)−a(w) vanishes in this expression; G has a pole there. As y is nonconstant along that locus, each nonzero rational function of y is a unit at its generic point. Thus no monic algebraic equation for G over C(y) is possible: its leading power has strictly larger pole order than all lower terms. This excludes the analytic sum form.

[Solymosi–Zahl Theorem 1.4](https://arxiv.org/pdf/2211.13294) gives O((ABC)^(4/7)+B√C) for real lists of sizes A≤B≤C on such an irreducible three-variable surface. Take the three smallest input lists, the remaining root being determined by the unshifted product. In particular we get O(D^(12/7)). The [complex version](https://arxiv.org/abs/1504.05012) also gives O(D^(11/6)) for genuinely complex lists.

## Five slots

Scale by h and eliminate the fifth variable; now P=P₀/h⁵ and Q=Q₀/h⁵, still nonzero even for negative h. In four variables x,y,z,u the polynomial is
`
 J=(1+x)(1+y)(1+z)(1+u)(xyzu+P)−Qxyzu .
`
For every u≠0,−1 this specializes to u(1+u) F_{P/u,Q/(1+u)}. The specialization is irreducible by the preceding proof. Any two purported factors of J of positive degree in x,y,z retain those degrees on a generic u specialization, impossible. A factor in C[u] alone is also impossible: it would make some specialization identically zero, but at u=0 and u=−1 the polynomial is nonzero, and away from these values use the formula. Thus J is irreducible and, by its dependence on the variables and their symmetry, all four partial derivatives are nonzero polynomials. An analytic additive-group form for J on a generic open set would specialize at a generic u to an analytic additive group form for the three-variable surface with two new nonzero targets (absorb the constant term into any one analytic map). This contradicts the preceding argument. Apply [Raz–Sharir–de Zeeuw, four-dimensional Theorem 1.1](https://arxiv.org/abs/1607.03600) and recover the uniquely determined fifth input, giving O(D^(8/3)).

## Actual path consequence

In a synchronized Shifts collision peel k same-side trajectories (k=4 or 5) and fix all others. Supply the word s_j of products of the k named physical center factors at each vertex time, with the two exterior values fixed. At each layer the normalized departure and arrival products are known, so multiplying by s_(j−1),s_j gives the two raw product targets above. With at most D possible departing edges per current dictionary, even after prohibiting degeneracies, apply the list bound at each actual joint history. Over l layers and K_k attainable internal center-product words, there are O_l(K_4 D^(12l/7)) or O_l(K_5 D^(8l/3)) completions respectively. The bounds need no independence, work for unrestricted height, and improve the fixed-boundary loss at k slots. Their constant number of peeled slots does not give a contradiction for arbitrarily large fixed m: one cannot multiply these conditional estimates for overlapping groups of unrevealed paths without a further argument.
