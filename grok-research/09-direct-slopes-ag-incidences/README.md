# Direct Slopes collisions

An independent attack on rational Slopes-(AC) by exact multiplicative energy of the small-primes hypercube, together with the incidence and dimension obstructions that stop the same method from reaching every moment.

| File | Role |
| --- | --- |
| [slopes-ag-incidences.md](slopes-ag-incidences.md) | Statements, proofs, borrowed inputs, and the open gap |
| [scripts/verify_slopes_ag.py](scripts/verify_slopes_ag.py) | Exact `fractions.Fraction` and integer checks |

From the repository root:

```bash
python3 grok-research/09-direct-slopes-ag-incidences/scripts/verify_slopes_ag.py
```

The script uses only the Python standard library. Passing it certifies the finite identities and the two integer thresholds. It does not certify the asymptotic quantifiers; those are the written proofs.
