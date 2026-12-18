"""Exact symmetric grid search for the additive collision minimum on a short AP.

Uniform measure on {0,...,M-1} is the m=1 minimizer. For m>1 the endpoints
are sum-distinct from the centre, and a symmetric law that puts more mass
on the endpoints beats the uniform law. Every energy below is an exact
rational, recomputed by integer convolution. The duality lower bound is the
convex Frank-Wolfe gap at that same rational law.
"""

from __future__ import annotations

import json
from pathlib import Path

from ac_core import frac_str, summarize_law

ROOT = Path(__file__).resolve().parents[1]


def best_symmetric(M: int, m: int, Q: int) -> dict:
    k = (M + 1) // 2
    cur = [0] * k
    best = None

    def rec(i: int) -> None:
        nonlocal best
        if i == k:
            weights = [0] * M
            for j in range(k):
                weights[j] = cur[j]
                weights[M - 1 - j] = cur[j]
            if sum(weights) == 0:
                return
            info = summarize_law([(t,) for t in range(M)], weights, m)
            if best is None or info["energy"] < best["energy"]:
                best = {
                    "energy": info["energy"],
                    "lower": info["lower"],
                    "certified_optimal": info["certified_optimal"],
                    "weights": weights,
                }
            return
        for v in range(Q + 1):
            cur[i] = v
            rec(i + 1)

    rec(0)
    uni = summarize_law([(t,) for t in range(M)], [1] * M, m)
    assert best is not None
    return {
        "M": M,
        "m": m,
        "grid_Q": Q,
        "weights": best["weights"],
        "energy": frac_str(best["energy"]),
        "duality_lower": frac_str(best["lower"]),
        "certified_optimal": best["certified_optimal"],
        "uniform_energy": frac_str(uni["energy"]),
        "beats_uniform": best["energy"] < uni["energy"],
        "gap_ratio": float((best["energy"] - best["lower"]) / best["energy"]),
        "improvement_over_uniform": float(1 - best["energy"] / uni["energy"]),
    }


def main() -> None:
    jobs = [
        (3, 2, 30),
        (3, 3, 20),
        (3, 4, 12),
        (4, 2, 16),
        (4, 3, 8),
        (5, 2, 8),
        (5, 3, 5),
        (6, 2, 6),
    ]
    rows = []
    for M, m, Q in jobs:
        row = best_symmetric(M, m, Q)
        rows.append(row)
        print(
            f"M={M} m={m} w={row['weights']} E={row['energy']} "
            f"lower={row['duality_lower']} beats_uniform={row['beats_uniform']} "
            f"impr={row['improvement_over_uniform']:.4f}",
            flush=True,
        )
    out = ROOT / "results" / "ap_symmetric.json"
    out.parent.mkdir(parents=True, exist_ok=True)
    out.write_text(json.dumps({"rows": rows}, indent=2) + "\n")
    print(f"wrote {out}")


if __name__ == "__main__":
    main()
