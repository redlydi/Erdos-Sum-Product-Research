# Rational affine collisions

This directory records an original Slopes collision argument on the mixed group \(\mathbb Q^2\times\mathbb Q_{>0}\). Shifts are not re-proved. The full rational affine-collision statement and a new Erdős–Szemerédi deduction remain open; the theorems below close two geometric-palette cases and give an explicit uniform bound for every geometric palette.

| File | Role |
| --- | --- |
| [rational-ac-mechanism.md](rational-ac-mechanism.md) | Statements, proofs, borrowed inputs, and the open gap |
| [scripts/verify_slopes_mechanism.py](scripts/verify_slopes_mechanism.py) | Exact finite checks of the identities used in those proofs |

Run the checks from the repository root:

```bash
python3 grok-research/05-rational-ac-proof/scripts/verify_slopes_mechanism.py
```

The script uses only the Python standard library. It checks valuation separation, the zero-intercept selection rule, the minor counting bound, geometric product energy, the one-point geometric obstruction, and its spaced repair. Passing the script does not certify the asymptotic statements; those are the written proofs.
