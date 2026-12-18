"""Adversarial exact lab for the Affine Collision test.

Run from the repository root:

    python3 grok-research/04-computational-lab/scripts/run_lab.py

Every energy written to results/lab_results.json is an exact rational produced
by integer convolution (or by the closed binomial formula for a pure
arithmetic progression). Float64 is used only inside mirror descent and
projected gradient; those outputs are rounded to integer weights and
re-evaluated exactly before they are saved. Random subfamilies use seed 172939.
"""

from __future__ import annotations

import json
import math
import random
import time
from collections import defaultdict
from fractions import Fraction
from pathlib import Path

from ac_core import (
    RHO,
    ap_uniform_energy,
    beats_threshold,
    best_interval_counting_bound,
    brute_energy,
    counting_bound_interval,
    embed_shifts,
    embed_slopes,
    entropy_nats,
    frac_str,
    frank_wolfe,
    free_energy,
    line_masses,
    mirror_descent,
    projected_gradient,
    rho_eff,
    self_test,
    summarize_law,
)

ROOT = Path(__file__).resolve().parents[1]
RESULTS = ROOT / "results"
SEED = 172939


def first_primes(n: int) -> list[int]:
    primes = []
    x = 2
    while len(primes) < n:
        if all(x % p for p in primes):
            primes.append(x)
        x += 1
    return primes


def smooth_numbers(y: int, limit: int) -> list[int]:
    primes = [p for p in first_primes(100) if p <= y]
    vals = [1]
    for p in primes:
        cur = list(vals)
        v = 1
        while v * p <= limit:
            v *= p
            for a in cur:
                if a * v <= limit:
                    vals.append(a * v)
    return sorted(set(vals))


def sunit_numbers(primes: tuple[int, ...], max_exp: int) -> list[int]:
    vals = [1]
    for p in primes:
        cur = list(vals)
        v = 1
        for _e in range(1, max_exp + 1):
            v *= p
            for a in cur:
                vals.append(a * v)
    return sorted(set(vals))


def validate_slopes(N: int, triples: list[tuple[Fraction, Fraction, Fraction]]) -> None:
    if len(triples) != N ** 3:
        raise AssertionError(f"expected {N**3} labels, got {len(triples)}")
    xs, ys, rs = set(), set(), set()
    by = defaultdict(list)
    for x, y, r in triples:
        if not (r > 0):
            raise AssertionError("slope not positive")
        xs.add(x)
        ys.add(y)
        rs.add(r)
        by[r].append((x, y))
    if len(xs) != N ** 3 or len(ys) != N ** 3 or len(rs) != N:
        raise AssertionError(
            f"distinctness failed x={len(xs)} y={len(ys)} r={len(rs)} N={N}"
        )
    for r, pts in by.items():
        if len(pts) != N * N:
            raise AssertionError("line cardinality")
        t0 = pts[0][1] - r * pts[0][0]
        for x, y in pts:
            if y - r * x != t0:
                raise AssertionError("not colinear")


def validate_shifts(N: int, b: int, triples: list[tuple[Fraction, Fraction, Fraction]], pair_count: dict) -> None:
    """triples are labels (h, u, v). pair_count maps h to the number of raw pairs."""
    if len(triples) != b * N ** 3:
        raise AssertionError(f"shift label count {len(triples)} != {b}*{N}^3")
    hs = {t[0] for t in triples}
    if len(hs) != N:
        raise AssertionError(f"expected {N} shifts, got {len(hs)}")
    if any(h == 0 for h in hs):
        raise AssertionError("zero shift")
    for h, c in pair_count.items():
        if c != b * N * N:
            raise AssertionError(f"shift {h} has {c} pairs")
    for h, u, v in triples:
        if u <= 0 or v <= 0:
            raise AssertionError("endpoint normalization not positive")


def pack_slopes(N: int, slopes: list[Fraction]) -> tuple[list, list]:
    """One AP of x-coordinates per line, minimal integer intercepts keeping y distinct."""
    if len(slopes) != N:
        raise AssertionError("need N slopes")
    L = N * N
    used = set()
    triples = []
    lines = []
    for k, r in enumerate(slopes):
        xs = [Fraction(k + j * N) for j in range(L)]
        y0 = [r * x for x in xs]
        den = 1
        for y in y0:
            den = math.lcm(den, int(y.denominator))
        base = [int(y * den) for y in y0]
        # Minimal nonnegative intercept in (1/den)Z.
        step = 1
        # Difference of the AP, used to jump to the next plausible slot.
        diffs = {base[j + 1] - base[j] for j in range(len(base) - 1)}
        s = 0
        guard = 0
        while True:
            if all((b + s) not in used for b in base):
                break
            s += step
            guard += 1
            if guard > 2_000_000:
                raise RuntimeError(f"intercept search failed for slope {r}")
        for b, x in zip(base, xs):
            used.add(b + s)
            triples.append((x, Fraction(b + s, den), r))
            lines.append(k)
        del diffs
    validate_slopes(N, triples)
    ys = [t[1] for t in triples]
    diameter = max(ys) - min(ys)
    return triples, lines, diameter


def slopes_pow2(N: int):
    triples, lines = [], []
    for k in range(N):
        r = Fraction(2 ** k)
        for j in range(N * N):
            odd = 2 * j + 1
            x = Fraction(odd + k * (2 * N * N))
            y = Fraction((2 ** k) * odd)
            triples.append((x, y, r))
            lines.append(k)
    validate_slopes(N, triples)
    return triples, lines


def slopes_rational_ap_y(N: int):
    """y runs through the odd AP 1,3,...,2N^3-1 and x = y / 2^k on line k."""
    triples, lines = [], []
    for k in range(N):
        r = Fraction(2 ** k)
        for j in range(N * N):
            y = Fraction(2 * (j + k * N * N) + 1)
            x = y / r
            triples.append((x, y, r))
            lines.append(k)
    validate_slopes(N, triples)
    return triples, lines


def slopes_gap_rank2(N: int):
    """Per line, the odd parts sit on a rank-2 grid a + b*(2N), then y = 2^k x."""
    S = (N - 1) * (2 * N) + N + 2
    triples, lines = [], []
    for k in range(N):
        r = Fraction(2 ** k)
        j = 0
        local = []
        for b in range(N):
            for a in range(N):
                local.append(a + b * (2 * N) + k * S)
                j += 1
        if len(local) != N * N:
            raise AssertionError("grid size")
        for idx in local:
            y = Fraction(2 * idx + 1)
            x = y / r
            triples.append((x, y, r))
            lines.append(k)
    validate_slopes(N, triples)
    return triples, lines


def slopes_lacunary(N: int):
    """x = 3^{j + k N^2}, r = 2^k, y = r x. High-height geometric labels."""
    triples, lines = [], []
    for k in range(N):
        r = Fraction(2 ** k)
        for j in range(N * N):
            x = Fraction(3 ** (j + k * N * N))
            y = r * x
            triples.append((x, y, r))
            lines.append(k)
    validate_slopes(N, triples)
    return triples, lines


def slopes_disjoint_primes(N: int, omega: int = 4):
    primes = first_primes(N * omega)
    slopes = []
    for k in range(N):
        r = 1
        for i in range(omega):
            r *= primes[k * omega + i]
        slopes.append(Fraction(r))
    triples, lines, diameter = pack_slopes(N, slopes)
    return triples, lines, diameter, primes


def match_positive_differences(endpoints: list[int], N: int, pairs_needed: int):
    buckets = defaultdict(list)
    for i, x in enumerate(endpoints):
        for y in endpoints[i + 1 :]:
            if y == x:
                continue
            a, b = (x, y) if x < y else (y, x)
            buckets[b - a].append((a, b))
    ordered = sorted(buckets, key=lambda h: (-len(buckets[h]), h))
    chosen = []
    used = set()
    for h in ordered:
        if len(chosen) >= N:
            break
        take = []
        for a, b in buckets[h]:
            if a in used or b in used:
                continue
            take.append((a, b))
            if len(take) >= pairs_needed:
                break
        if len(take) >= pairs_needed:
            take = take[:pairs_needed]
            for a, b in take:
                used.add(a)
                used.add(b)
            chosen.append((h, take))
    if len(chosen) < N:
        return None
    return chosen


def shifts_from_matching(chosen, b_mode: str):
    """b_mode 'integer' gives b=1, c=1. 'parity' gives b=2 via odd/even dilates."""
    triples = []
    lines = []
    raw_pairs = {}
    endpoints = []
    for h, pairs in chosen:
        raw_pairs[Fraction(h)] = len(pairs)
        for x, y in pairs:
            endpoints.append(x)
            endpoints.append(y)
            if b_mode == "integer":
                triples.append((Fraction(h), Fraction(x), Fraction(y)))
            elif b_mode == "parity":
                def norm(z: int) -> Fraction:
                    return Fraction(z, 2) if z % 2 == 0 else Fraction(z)
                triples.append((Fraction(h), norm(x), norm(y)))
            else:
                raise ValueError(b_mode)
            lines.append(int(h))
    return triples, lines, raw_pairs, endpoints


def interval_shift_matching(N: int, copies: int = 1):
    """copies = b. Each shift gets b N^2 disjoint pairs in one integer dilate."""
    chosen = []
    for k in range(N):
        h = k + 1
        pairs = []
        block = copies * N * N
        for j in range(block):
            s = k * block + j
            x = s * (N + 1) + 1
            y = x + h
            pairs.append((x, y))
        chosen.append((h, pairs))
    # Endpoints must be globally distinct.
    seen = set()
    for _h, pairs in chosen:
        for x, y in pairs:
            if x in seen or y in seen or x == y:
                raise AssertionError("interval endpoints collide")
            seen.add(x)
            seen.add(y)
    return chosen


def weight_summary(weights: list[int], lines: list[int]) -> dict:
    total = sum(weights)
    ranked = sorted(((w, i) for i, w in enumerate(weights) if w), reverse=True)
    masses = line_masses(weights, lines)
    return {
        "entropy_nats": entropy_nats(weights),
        "positive": len(ranked),
        "max_mass": frac_str(Fraction(ranked[0][0], total)),
        "line_mass": {str(k): frac_str(v) for k, v in masses.items()},
        "top": [
            {"index": i, "weight": w, "mass": frac_str(Fraction(w, total)), "line": lines[i]}
            for w, i in ranked[:6]
        ],
    }


def pack_energy(name: str, energy: Fraction, lower: Fraction, N: int, m: int, extra: dict | None = None) -> dict:
    rec = {
        "energy": frac_str(energy),
        "lower": frac_str(lower),
        "rho_eff": rho_eff(energy, N, m),
        "rho_eff_lower_bound_on_optimum": rho_eff(energy, N, m),
        "rho_eff_upper_bound_on_optimum": rho_eff(lower, N, m) if lower > 0 else None,
        "beats_ac_threshold": beats_threshold(energy, N, m),
        "lower_bound_meets_or_exceeds_threshold": (lower > 0) and (not beats_threshold(lower, N, m)),
    }
    # rho_eff(energy) is a lower bound on the optimal rho_eff because energy >= e_m
    # and rho decreases as energy increases. rho_eff(lower) is an upper bound on the
    # optimal rho_eff when lower <= e_m, since e_m >= lower implies rho(e_m) <= rho(lower).
    if extra:
        rec.update(extra)
    return rec


def analyze_configuration(cfg: dict, moments: list[int], optimize: bool) -> dict:
    vecs = cfg["vectors"]
    lines = cfg["lines"]
    N = cfg["N"]
    n = len(vecs)
    out_moments = []
    t0 = time.time()
    for m in moments:
        t_m = time.time()
        uni_w = [1] * n
        uni = summarize_law(vecs, uni_w, m)
        free = free_energy(uni_w, m)
        cs = Fraction(1, uni["support_m"])
        lower = uni["lower"] if uni["lower"] > cs else cs
        if lower > uni["energy"]:
            lower = uni["energy"]
        line_energies = []
        by = defaultdict(list)
        for v, line in zip(vecs, lines):
            by[line].append(v)
        for line, sub in sorted(by.items(), key=lambda kv: kv[0]):
            info = summarize_law(sub, [1] * len(sub), m)
            line_energies.append(
                {
                    "line": line,
                    "n": len(sub),
                    "energy": frac_str(info["energy"]),
                    "rho_eff": rho_eff(info["energy"], N, m),
                    "certified_optimal_on_line": info["certified_optimal"],
                }
            )
        best_line = min(line_energies, key=lambda r: Fraction(r["energy"]))
        record = {
            "m": m,
            "n": n,
            "uniform": pack_energy(
                "uniform",
                uni["energy"],
                lower,
                N,
                m,
                {
                    "certified_optimal": uni["certified_optimal"] and lower == uni["energy"],
                    "support_m": uni["support_m"],
                    "free_energy": frac_str(free),
                    "dependence_ratio_exact": frac_str(uni["energy"] / free),
                    "dependence_ratio": float(uni["energy"] / free),
                    "cs_lower": frac_str(cs),
                    "duality_lower": frac_str(uni["lower"]),
                    "seconds": time.time() - t_m,
                },
            ),
            "best_line_uniform": best_line,
            "mixing_gain": float(Fraction(best_line["energy"]) / uni["energy"]),
        }
        best_upper = uni["energy"]
        best_lower = lower
        best_name = "uniform"
        best_weights = uni_w
        best_certified = record["uniform"]["certified_optimal"]
        line_E = Fraction(best_line["energy"])
        if line_E < best_upper:
            best_upper = line_E
            best_name = "best_line_uniform"
            best_weights = uni_w
            best_certified = False

        def consider(
            name: str,
            energy: Fraction,
            low: Fraction,
            weights: list[int],
            certified: bool,
            payload: dict,
            adopt_lower: bool = True,
        ):
            nonlocal best_upper, best_lower, best_name, best_weights, best_certified
            record[name] = payload
            if energy < best_upper or (energy == best_upper and certified and not best_certified):
                best_upper = energy
                best_name = name
                best_weights = weights
                best_certified = certified
            # `low` is a lower bound for the whole configuration only when adopt_lower is set.
            if adopt_lower and low > best_lower:
                best_lower = low

        if optimize and m >= 2 and n <= 80:
            steps = 12 if n > 40 else 18
            fw = frank_wolfe(vecs, m, steps=steps, start=[1] * n)
            fw_sum = summarize_law(vecs, fw["weights"], m)
            consider(
                "frank_wolfe",
                fw_sum["energy"],
                fw_sum["lower"],
                fw["weights"],
                fw_sum["certified_optimal"],
                pack_energy(
                    "fw",
                    fw_sum["energy"],
                    fw_sum["lower"],
                    N,
                    m,
                    {
                        "certified_optimal": fw_sum["certified_optimal"],
                        "steps_run": fw["steps_run"],
                        "positive": fw_sum["positive"],
                        "support_m": fw_sum["support_m"],
                        "weights": weight_summary(fw["weights"], lines),
                        "history": fw["history_energies"],
                    },
                ),
            )
            # Restart on the empirically best line.
            start = [1 if line == best_line["line"] else 0 for line in lines]
            fw2 = frank_wolfe(vecs, m, steps=max(6, steps // 2), start=start)
            fw2_sum = summarize_law(vecs, fw2["weights"], m)
            consider(
                "frank_wolfe_from_best_line",
                fw2_sum["energy"],
                fw2_sum["lower"],
                fw2["weights"],
                fw2_sum["certified_optimal"],
                pack_energy(
                    "fw2",
                    fw2_sum["energy"],
                    fw2_sum["lower"],
                    N,
                    m,
                    {
                        "certified_optimal": fw2_sum["certified_optimal"],
                        "positive": fw2_sum["positive"],
                        "weights": weight_summary(fw2["weights"], lines),
                    },
                ),
            )
            if n <= 64 and m <= 3:
                for eta, tag in ((1.5, "mirror_descent"), (8.0, "mirror_descent_large_step")):
                    md = mirror_descent(vecs, m, steps=16 if n > 30 else 24, eta0=eta, round_denom=3000)
                    consider(
                        tag,
                        md["energy"],
                        md["lower"],
                        md["weights"],
                        md["certified_optimal"],
                        pack_energy(
                            tag,
                            md["energy"],
                            md["lower"],
                            N,
                            m,
                            {
                                "certified_optimal": md["certified_optimal"],
                                "float_energy_not_reported_as_exact": md["float_energy"],
                                "positive": md["positive"],
                                "weights": weight_summary(md["weights"], lines),
                                "eta0": eta,
                            },
                        ),
                    )
                pg = projected_gradient(vecs, m, steps=16 if n > 30 else 24, eta0=0.8, round_denom=3000)
                consider(
                    "projected_gradient",
                    pg["energy"],
                    pg["lower"],
                    pg["weights"],
                    pg["certified_optimal"],
                    pack_energy(
                        "pg",
                        pg["energy"],
                        pg["lower"],
                        N,
                        m,
                        {
                            "certified_optimal": pg["certified_optimal"],
                            "float_energy_not_reported_as_exact": pg["float_energy"],
                            "positive": pg["positive"],
                            "weights": weight_summary(pg["weights"], lines),
                        },
                    ),
                )
            if m == 2 and 4 < n <= 64:
                rng = random.Random(SEED + 17 * N + n)
                best_sub = None
                for size in (max(2, n // 4), max(2, n // 2)):
                    for _trial in range(3):
                        idx = rng.sample(range(n), size)
                        sub = [vecs[i] for i in idx]
                        info = summarize_law(sub, [1] * size, m)
                        if best_sub is None or info["energy"] < best_sub[0]:
                            best_sub = (info["energy"], size, info["lower"], info["certified_optimal"])
                consider(
                    "random_subfamily_uniform",
                    best_sub[0],
                    best_sub[2],
                    uni_w,
                    False,
                    {
                        "energy": frac_str(best_sub[0]),
                        "subset_size": best_sub[1],
                        "lower_on_subset_not_global": frac_str(best_sub[2]),
                        "rho_eff": rho_eff(best_sub[0], N, m),
                        "beats_ac_threshold": beats_threshold(best_sub[0], N, m),
                        "seed": SEED,
                    },
                    adopt_lower=False,
                )
        if best_lower > best_upper:
            raise AssertionError(
                f"lower bound {best_lower} exceeds exhibited energy {best_upper} for {cfg['name']} m={m}"
            )
        record["best_upper"] = pack_energy(
            best_name,
            best_upper,
            best_lower,
            N,
            m,
            {
                "source": best_name,
                "certified_optimal": best_certified and best_lower == best_upper,
                "weights": weight_summary(best_weights, lines)
                if best_name.startswith("frank")
                or best_name.startswith("mirror")
                or best_name.startswith("projected")
                else None,
            },
        )
        record["instance_ac_holds"] = beats_threshold(best_upper, N, m)
        record["instance_is_finite_counterexample"] = (best_lower > 0) and (not beats_threshold(best_lower, N, m))
        out_moments.append(record)
        print(
            f"  {cfg['name']} N={N} m={m} uniform={record['uniform']['energy']} "
            f"rho={record['uniform']['rho_eff']:.6f} best={record['best_upper']['energy']} "
            f"src={best_name} ac={record['instance_ac_holds']} "
            f"counterex={record['instance_is_finite_counterexample']} "
            f"mix={record['mixing_gain']:.4g} ({time.time()-t_m:.2f}s)",
            flush=True,
        )
    cfg_out = {
        "name": cfg["name"],
        "kind": cfg["kind"],
        "N": N,
        "b": cfg.get("b", 1),
        "n_labels": n,
        "dimension": len(vecs[0]) if vecs else 0,
        "notes": cfg.get("notes", ""),
        "metadata": cfg.get("metadata", {}),
        "seconds": time.time() - t0,
        "moments": out_moments,
    }
    return cfg_out


def build_slopes(name: str, N: int, triples, lines, notes: str, metadata=None) -> dict:
    vecs = embed_slopes(triples)
    return {
        "name": name,
        "kind": "slopes",
        "N": N,
        "b": 1,
        "lines": lines,
        "vectors": vecs,
        "notes": notes,
        "metadata": metadata or {},
    }


def build_shifts(name, N, b, triples, lines, notes, metadata=None) -> dict:
    vecs = embed_shifts(triples)
    return {
        "name": name,
        "kind": "shifts",
        "N": N,
        "b": b,
        "lines": lines,
        "vectors": vecs,
        "notes": notes,
        "metadata": metadata or {},
    }


def arithmetic_progression_study() -> dict:
    rows = []
    for M in (2, 3, 4, 5, 6, 8, 12, 20, 40, 80):
        for m in (1, 2, 3, 4, 6):
            if M >= 40 and m > 4:
                continue
            if M >= 80 and m > 3:
                continue
            E = ap_uniform_energy(M, m)
            # Asymptotic constant √(3/π) / (M √m), recorded only as a comparison.
            const = float(E) * M * math.sqrt(m)
            row = {
                "M": M,
                "m": m,
                "uniform_energy": frac_str(E),
                "scaled_constant_E_M_sqrt_m": const,
                "limit_shape_sqrt_3_over_pi": math.sqrt(3 / math.pi),
            }
            if M <= 7 and m <= 4:
                vecs = [(i,) for i in range(M)]
                fw = frank_wolfe(vecs, m, steps=16, start=[1] * M)
                info = summarize_law(vecs, fw["weights"], m)
                uni = summarize_law(vecs, [1] * M, m)
                row["uniform_certified"] = uni["certified_optimal"]
                row["frank_wolfe_energy"] = frac_str(info["energy"])
                row["frank_wolfe_certified"] = info["certified_optimal"]
                row["frank_wolfe_weights"] = fw["weights"]
                row["uniform_is_best_found"] = info["energy"] >= uni["energy"]
            rows.append(row)
            print(f"  AP M={M} m={m} E={frac_str(E)} c={const:.6f}", flush=True)
    return {"rows": rows}


def counting_study() -> dict:
    rows = []
    for M, m in ((4, 1), (4, 2), (4, 3), (8, 2), (8, 3), (8, 4), (16, 2), (16, 4), (16, 6)):
        E = ap_uniform_energy(M, m)
        best = best_interval_counting_bound(M, m)
        bound = best["bound"]
        rows.append(
            {
                "M": M,
                "m": m,
                "uniform_energy": frac_str(E),
                "best_interval_L": best["L"],
                "best_interval_p": frac_str(best["p"]),
                "counting_lower_bound": frac_str(bound),
                "ratio_energy_over_counting_bound": float(E / bound) if bound else None,
                "predicted_L": (M - 1) * (2 * m + 1),
                "inequality_holds": E >= bound,
            }
        )
        if E < bound:
            raise AssertionError(f"counting lemma violated for M={M} m={m}")
        print(
            f"  count M={M} m={m} E/bound={float(E/bound):.4f} L={best['L']}",
            flush=True,
        )
    return {"rows": rows}


def tensorization_study() -> dict:
    S = [(0,), (1,), (2,)]
    T = [(0,), (1,)]
    prod = [(s[0], t[0]) for s in S for t in T]
    out = {"moments": []}
    for m in (1, 2, 3):
        eS = summarize_law(S, [1, 1, 1], m)
        eT = summarize_law(T, [1, 1], m)
        # Optima on these small sets via Frank-Wolfe, then certificate.
        fwS = frank_wolfe(S, m, steps=20)
        fwT = frank_wolfe(T, m, steps=20)
        fwP = frank_wolfe(prod, m, steps=24)
        sS = summarize_law(S, fwS["weights"], m)
        sT = summarize_law(T, fwT["weights"], m)
        sP = summarize_law(prod, fwP["weights"], m)
        product = sS["energy"] * sT["energy"]
        out["moments"].append(
            {
                "m": m,
                "e_S": frac_str(sS["energy"]),
                "e_T": frac_str(sT["energy"]),
                "e_S_times_e_T": frac_str(product),
                "e_product_upper": frac_str(sP["energy"]),
                "S_certified": sS["certified_optimal"],
                "T_certified": sT["certified_optimal"],
                "product_certified": sP["certified_optimal"],
                "uniform_S": frac_str(eS["energy"]),
                "uniform_product": frac_str(summarize_law(prod, [1] * 6, m)["energy"]),
                "identity_holds_for_certified_values": (
                    sS["certified_optimal"]
                    and sT["certified_optimal"]
                    and sP["certified_optimal"]
                    and sP["energy"] == product
                ),
            }
        )
        print(
            f"  tensor m={m} S*T={product} prod={sP['energy']} "
            f"certified={out['moments'][-1]['identity_holds_for_certified_values']}",
            flush=True,
        )
    return out


def geometric_progression_diagnostic() -> dict:
    rows = []
    for q in (2, 3, 5):
        for L in (10, 20, 30):
            pts = [q ** i for i in range(L)]
            mult = defaultdict(int)
            for i, x in enumerate(pts):
                for y in pts[i + 1 :]:
                    mult[y - x] += 1
            max_mult = max(mult.values()) if mult else 0
            rows.append({"q": q, "length": L, "max_difference_multiplicity": max_mult, "differences": len(mult)})
            if max_mult != 1:
                raise AssertionError("unexpected repeated GP difference")
    # A rank-2 geometric grid does repeat differences; record one example.
    grid = sunit_numbers((2, 3), 5)
    mult = defaultdict(int)
    for i, x in enumerate(grid):
        for y in grid[i + 1 :]:
            mult[y - x] += 1
    top = sorted(mult.items(), key=lambda kv: -kv[1])[:5]
    return {
        "pure_geometric_progressions": rows,
        "sunit_2_3_exp5_size": len(grid),
        "sunit_top_differences": [{"h": h, "multiplicity": c} for h, c in top],
    }


def try_endpoint_family(name: str, N: int, endpoints: list[int], notes: str, metadata: dict):
    needed = N * N
    chosen = match_positive_differences(endpoints, N, needed)
    if chosen is None:
        return {
            "name": name,
            "kind": "shifts",
            "N": N,
            "built": False,
            "notes": notes,
            "metadata": {**metadata, "endpoints": len(endpoints), "reason": "not enough disjoint pairs"},
        }
    triples, lines, raw_pairs, ends = shifts_from_matching(chosen, "integer")
    validate_shifts(N, 1, triples, raw_pairs)
    hs = [h for h, _ in chosen]
    cfg = build_shifts(
        name,
        N,
        1,
        triples,
        lines,
        notes,
        {
            **metadata,
            "shifts": hs,
            "endpoint_count_available": len(endpoints),
            "endpoints_used": len(set(ends)),
            "h_diameter": max(hs) - min(hs),
        },
    )
    cfg["built"] = True
    return cfg


def height_identity_checks(N: int = 3) -> dict:
    triples, lines = slopes_pow2(N)
    base = embed_slopes(triples)
    K = 10 ** 9 + 7
    scaled = [(x * K, y * K, r) for x, y, r in triples]
    divided = [(x / K, y / K, r) for x, y, r in triples]
    e_base = summarize_law(base, [1] * len(base), 2)["energy"]
    e_scaled = summarize_law(embed_slopes(scaled), [1] * len(scaled), 2)["energy"]
    vec_div = embed_slopes(divided)
    line_vecs = [base[i] for i, line in enumerate(lines) if line == 0]
    lacunary_line = []
    for j in range(N * N):
        lacunary_line.append((3 ** j,))
    e_line = summarize_law(line_vecs, [1] * len(line_vecs), 2)["energy"]
    e_lac = summarize_law(lacunary_line, [1] * len(lacunary_line), 2)["energy"]
    e_ap = ap_uniform_energy(N * N, 2)
    return {
        "N": N,
        "m": 2,
        "pow2_energy": frac_str(e_base),
        "scaled_by_1e9_plus_7_energy": frac_str(e_scaled),
        "scaled_matches": e_scaled == e_base,
        "divided_embedding_matches": vec_div == base,
        "line0_matches_ap_formula": e_line == e_ap,
        "ap_energy": frac_str(e_ap),
        "lacunary_line_energy": frac_str(e_lac),
        "lacunary_lower_than_ap": e_lac < e_ap,
    }


def shift_scale_identity(N: int = 3) -> dict:
    chosen = interval_shift_matching(N)
    triples, lines, raw, _ends = shifts_from_matching(chosen, "integer")
    validate_shifts(N, 1, triples, raw)
    D = Fraction(10 ** 6 + 3)
    scaled = [(h / D, u / D, v / D) for h, u, v in triples]
    v1 = embed_shifts(triples)
    v2 = embed_shifts(scaled)
    e1 = summarize_law(v1, [1] * len(v1), 2)["energy"]
    e2 = summarize_law(v2, [1] * len(v2), 2)["energy"]
    # Dividing every positive coordinate by D adds the constant valuation -v(D).
    # Collision equality is unchanged, but the embedded vectors grow by those
    # primes when D introduces a new one, so the tuples need not be identical.
    # Private prime in each normalized endpoint, legally: new endpoints are old/p,
    # and the difference h changes, so this is a different configuration.
    primes = first_primes(2 * len(triples))
    priv = []
    for i, (h, u, v) in enumerate(triples):
        pu, pv = primes[2 * i], primes[2 * i + 1]
        # x' = x/pu, y' = y/pv, h' = y' - x' is not the old h.
        # Keep the group labels (h, u/pu, v/pv): h-sums unchanged, products separated.
        priv.append((h, u / pu, v / pv))
    vp = embed_shifts(priv)
    ep = summarize_law(vp, [1] * len(vp), 2)["energy"]
    free = free_energy([1] * len(vp), 2)
    return {
        "N": N,
        "integer_energy_m2": frac_str(e1),
        "scaled_rational_energy_m2": frac_str(e2),
        "scaled_energy_matches": e1 == e2,
        "scaled_embedding_identical": v1 == v2,
        "private_prime_endpoint_energy_m2": frac_str(ep),
        "private_prime_free_energy_m2": frac_str(free),
        "private_prime_equals_free": ep == free,
        "private_prime_smaller_than_integer": ep < e1,
    }


def main() -> None:
    t_all = time.time()
    print("self-test", flush=True)
    self_test()
    print("identities", flush=True)
    height = height_identity_checks(3)
    shift_id = shift_scale_identity(3)
    print(json.dumps({"height": height, "shift": shift_id}, indent=2), flush=True)
    if not height["scaled_matches"] or not height["divided_embedding_matches"] or not height["line0_matches_ap_formula"]:
        raise SystemExit("height identity failed")
    if not shift_id["scaled_energy_matches"]:
        raise SystemExit("shift scale identity failed")

    print("AP study", flush=True)
    ap = arithmetic_progression_study()
    print("counting lemma", flush=True)
    counting = counting_study()
    print("tensorization", flush=True)
    tensor = tensorization_study()
    print("geometric progression diagnostic", flush=True)
    gp = geometric_progression_diagnostic()

    configs = []

    def add_slopes(name, N, builder, notes, moments, optimize, metadata=None):
        print(f"build slopes {name} N={N}", flush=True)
        built = builder(N)
        if len(built) == 2:
            triples, lines = built
            meta = metadata or {}
        else:
            triples, lines, *rest = built
            meta = dict(metadata or {})
            meta["extra"] = [str(x) if not isinstance(x, (int, float, str, list)) else x for x in rest]
        cfg = build_slopes(name, N, triples, lines, notes, meta)
        configs.append(analyze_configuration(cfg, moments, optimize))

    add_slopes(
        "slopes_pow2_odd_blocks",
        2,
        slopes_pow2,
        "Integer slopes r=2^k, odd x-blocks. Each line is an AP.",
        [1, 2, 3, 4, 5, 6],
        True,
    )
    for N, moments, opt in ((3, [1, 2, 3, 4], True), (4, [1, 2, 3], True), (5, [1, 2], False)):
        add_slopes(
            "slopes_pow2_odd_blocks",
            N,
            slopes_pow2,
            "Integer slopes r=2^k, odd x-blocks. Each line is an AP.",
            moments,
            opt,
        )
    for N, moments, opt in ((2, [1, 2, 3, 4], True), (3, [1, 2, 3], True), (4, [1, 2, 3], True), (5, [1, 2], False)):
        add_slopes(
            "slopes_rational_ap_y",
            N,
            slopes_rational_ap_y,
            "Rational x=y/2^k with y the global odd AP. Multiplicative rank 1.",
            moments,
            opt,
        )
    for N in (2, 3, 4):
        add_slopes(
            "slopes_consecutive_integer",
            N,
            lambda N: pack_slopes(N, [Fraction(k + 1) for k in range(N)])[:2],
            "Slopes r=1..N, x an AP on each line, greedy minimal intercepts.",
            [1, 2, 3] if N <= 3 else [1, 2],
            N <= 3,
        )
    for N in (2, 3, 4):
        smooth = [Fraction(s) for s in smooth_numbers(5, 200)[:N]]
        add_slopes(
            "slopes_5smooth",
            N,
            lambda N, smooth=smooth: pack_slopes(N, smooth)[:2],
            "First N five-smooth positive integers as slopes.",
            [1, 2, 3] if N <= 3 else [1, 2],
            N <= 3,
            {"slopes": [str(s) for s in smooth]},
        )
    for N in (2, 3):
        add_slopes(
            "slopes_disjoint_prime_blocks",
            N,
            lambda N: slopes_disjoint_primes(N, 4)[:2],
            "Each slope is a product of 4 private primes. High height, full multiplicative rank.",
            [1, 2, 3],
            True,
        )
    for N in (2, 3):
        add_slopes(
            "slopes_lacunary_geometric",
            N,
            slopes_lacunary,
            "x=3^{j+k N^2}, r=2^k. High-height geometric labels.",
            [1, 2, 3],
            False,
        )
    for N in (2, 3, 4):
        add_slopes(
            "slopes_rank2_gap",
            N,
            slopes_gap_rank2,
            "Odd parts lie on a rank-2 grid; slopes are powers of 2.",
            [1, 2, 3] if N <= 3 else [1, 2],
            N <= 3,
        )

    # Shifts.
    print("shifts interval", flush=True)
    for N, moments, opt in ((2, [1, 2, 3, 4, 5], True), (3, [1, 2, 3, 4], True), (4, [1, 2, 3], True)):
        jobs = (
            (1, "integer", "shifts_interval_b1", "b=1 integer endpoints, h=1..N, one dilate."),
            (2, "integer", "shifts_interval_b2", "b=2 integer endpoints, twice as many pairs, one dilate."),
            (2, "parity", "shifts_interval_b2_parity", "b=2 pairs normalized by parity dilates c=1 and c=2."),
        )
        for copies, mode, tag, note in jobs:
            chosen = interval_shift_matching(N, copies)
            triples, lines, raw, ends = shifts_from_matching(chosen, mode)
            validate_shifts(N, copies, triples, raw)
            cfg = build_shifts(
                tag,
                N,
                copies,
                triples,
                lines,
                note,
                {"h": [h for h, _ in chosen], "endpoints_used": len(set(ends)), "pairs_per_shift": copies * N * N},
            )
            do_opt = bool(opt and len(cfg["vectors"]) <= 32)
            use_moments = moments if len(cfg["vectors"]) <= 80 else [m for m in moments if m <= 2]
            configs.append(analyze_configuration(cfg, use_moments, do_opt))

    print("shifts s-unit and smooth and gap", flush=True)
    sunit_jobs = [
        ("shifts_sunit_2_3", (2, 3), 8, [2, 3]),
        ("shifts_sunit_2_3_5", (2, 3, 5), 5, [2, 3, 4]),
        ("shifts_sunit_2_3_5_7", (2, 3, 5, 7), 4, [2, 3, 4]),
    ]
    for name, primes, exp, Ns in sunit_jobs:
        endpoints = sunit_numbers(primes, exp)
        for N in Ns:
            print(f"match {name} N={N} |S|={len(endpoints)}", flush=True)
            cfg = try_endpoint_family(
                name,
                N,
                endpoints,
                "Popular differences inside a multiplicative S-unit grid, disjoint pairs, b=1.",
                {"primes": list(primes), "max_exp": exp},
            )
            if not cfg.get("built", True):
                configs.append(cfg)
                print("  not built", flush=True)
                continue
            moments = [1, 2, 3] if N <= 3 else [1, 2]
            configs.append(analyze_configuration(cfg, moments, optimize=N <= 3 and len(cfg["vectors"]) <= 32))

    for y, limit, Ns in ((7, 400, [2, 3]), (11, 1500, [2, 3, 4])):
        endpoints = smooth_numbers(y, limit)
        for N in Ns:
            print(f"match smooth-{y}<={limit} N={N} |S|={len(endpoints)}", flush=True)
            cfg = try_endpoint_family(
                f"shifts_smooth_{y}",
                N,
                endpoints,
                f"Popular differences among {y}-smooth positives up to {limit}.",
                {"y_smooth": y, "limit": limit},
            )
            if not cfg.get("built", True):
                configs.append(cfg)
                print("  not built", flush=True)
                continue
            moments = [1, 2, 3] if N <= 3 else [1, 2]
            configs.append(analyze_configuration(cfg, moments, optimize=N <= 3))

    # Rank-2 GAP endpoint set: i + j*(L1+1), enough points for N=3 (54 endpoints).
    for N, L1, L2 in ((2, 4, 8), (3, 6, 12)):
        step = L1 + 1
        # Shift by 1 so every endpoint is a positive integer, as Shifts requires.
        endpoints = [1 + i + j * step for j in range(L2) for i in range(L1)]
        print(f"match gap N={N} |S|={len(endpoints)}", flush=True)
        cfg = try_endpoint_family(
            "shifts_rank2_gap",
            N,
            endpoints,
            "Popular differences in the rank-2 GAP [L1] + step[L2].",
            {"L1": L1, "L2": L2, "step": step},
        )
        if not cfg.get("built", True):
            configs.append(cfg)
            print("  not built", flush=True)
        else:
            configs.append(analyze_configuration(cfg, [1, 2, 3, 4] if N == 2 else [1, 2, 3], optimize=True))

    payload = {
        "rho": frac_str(RHO),
        "seed": SEED,
        "python": f"{__import__('sys').version.split()[0]}",
        "seconds": time.time() - t_all,
        "definitions": {
            "energy": "||nu^{*m}||_2^2 = Pr[L_1*...*L_m = L'_1*...*L'_m]",
            "rho_eff": "-log(E)/(2 m log N), any fixed base",
            "threshold": "N^{-2 rho m} with rho=1/300000",
            "ac_holds_for_instance": "some explicit law has energy strictly below the threshold",
            "finite_counterexample": "a proven lower bound on every law meets or exceeds the threshold",
        },
        "height_and_scale_identities": height,
        "shift_scale_identity": shift_id,
        "arithmetic_progressions": ap,
        "counting_lemma": counting,
        "tensorization": tensor,
        "geometric_progression_diagnostic": gp,
        "configurations": configs,
    }
    RESULTS.mkdir(parents=True, exist_ok=True)
    out = RESULTS / "lab_results.json"
    out.write_text(json.dumps(payload, indent=2, sort_keys=False) + "\n")
    print(f"wrote {out} in {time.time()-t_all:.1f}s", flush=True)


if __name__ == "__main__":
    main()
