# A verified weighted energy estimate

**FORMALLY VERIFIED** in `VectorEnergy.lean`, theorem `SumProduct.vector_energy_bound`. For an arbitrary finite coordinate type $I$ and finite $Q\subset\mathbb Z^I$,

$$
\#\{(x,y,z,w)\in Q^4:x+y=z+w\}
\le \left(\sum_{q\in Q} \left(\prod_{i\in I} (|q_i|+1)\right)^2\right)^2.
$$

There are no hypotheses on the shape of the support. The proof uses `signed_flow` on $x,y,-z,-w$. The six resulting labels lie in a finite union of coordinate boxes. The two edges to the opposite pair at each vertex have coordinates between zero and the given coordinate of that vertex. Specifying those two labels and the vertex determines the third incident edge. Thus each local squared mass is bounded by the sum of squared box sizes. The relation count is at most the number of admissible labelings by surjectivity, and `network_sq_le` finishes the proof.

## Interpretation for rational numbers

For a finite set of positive rationals, take all primes occurring in any numerator or denominator as coordinates. Unique factorization identifies multiplicative energy with the displayed count. For a reduced fraction $a/b$ the product in parentheses is $\tau(a)\tau(b)$, where $\tau$ counts positive divisors. Thus a bound $a,b\le H$ gives energy at most $|Q|^2 (\max_{d\le H}\tau(d))^8$. This alternative to the more precise three-factor count has the same subpolynomial asymptotic loss. The passage through unique factorization and the divisor asymptotics are mathematical deductions outside the formal proof.

## Reproduction

Use the toolchain and dependencies in this directory. The explicit local build below also includes Flow, which is outside the two default Lake targets.

```sh
lake update
lake exe cache get Mathlib.Algebra.Order.BigOperators.Ring.Finset Mathlib.Data.Finset.Prod Mathlib.Data.Fintype.BigOperators Mathlib.Data.Int.Interval
mkdir -p .build/olean
lake env bash -ec '
  export LEAN_PATH="$PWD/.build/olean:$LEAN_PATH"
  lean -o .build/olean/GraphCS.olean GraphCS.lean
  lean -o .build/olean/Flow.olean Flow.lean
  lean VectorEnergy.lean
'
```

The attached log uses the same direct compiler procedure with the pinned module search paths set manually. It includes the three axiom audits.
