#!/usr/bin/env -S uv run --script
# /// script
# requires-python = ">=3.11"
# dependencies = ["scipy"]
# ///
"""Sample size and duration for a fixed MDE, or the detectable MDE for a fixed run length."""

import argparse
import json
import math

from scipy.stats import norm

p = argparse.ArgumentParser(description=__doc__)
g = p.add_mutually_exclusive_group(required=True)
g.add_argument("--baseline", type=float, help="baseline rate of a 0/1 metric")
g.add_argument("--sd", type=float, help="standard deviation of a continuous metric per randomisation unit")
p.add_argument("--mean", type=float, help="baseline mean of a continuous metric (needed for --relative)")
p.add_argument("--mde", type=float, help="minimum detectable effect, absolute unless --relative")
p.add_argument("--relative", action="store_true", help="--mde is a relative lift (0.05 = +5%%)")
p.add_argument("--alpha", type=float, default=0.05)
p.add_argument("--power", type=float, default=0.8)
p.add_argument("--one-sided", action="store_true")
p.add_argument("--treat-share", type=float, default=0.5, help="treatment share of experiment traffic (two arms)")
p.add_argument("--arms", type=int, default=2, help="arms including control, equal shares")
p.add_argument("--rho", type=float, default=0.0, help="CUPED correlation measured on history; planned as rho-0.05")
p.add_argument("--icc", type=float, help="intra-cluster correlation, for cluster or switchback designs")
p.add_argument("--cluster-size", type=float, help="mean units per cluster or observations per window")
p.add_argument("--daily-units", type=float, help="new eligible units entering per day, all arms")
p.add_argument("--traffic-share", type=float, default=1.0, help="share of eligible traffic in the experiment")
p.add_argument("--days", type=int, help="fixed run length: report the detectable MDE instead")
a = p.parse_args()

if a.baseline is not None:
    base, var = a.baseline, a.baseline * (1 - a.baseline)
else:
    base, var = a.mean, a.sd**2
rho_plan = max(0.0, a.rho - 0.05) if a.rho else 0.0
var_adj = var * (1 - rho_plan**2)
deff = 1 + (a.cluster_size - 1) * a.icc if a.icc is not None and a.cluster_size else 1.0
inflate = (1 - rho_plan**2) * deff
za = norm.ppf(1 - a.alpha / (1 if a.one_sided else 2))
zb = norm.ppf(a.power)
z = za + zb
q = a.treat_share if a.arms == 2 else 0.5
daily = a.daily_units * a.traffic_share if a.daily_units else None


def n_pair_for(delta):
    """Units in one treatment-vs-control comparison needed to detect delta."""
    if a.baseline is None:
        return z**2 * var * inflate / (q * (1 - q) * delta**2)
    pc, pt = base, base + delta  # proportions: pooled variance under H0, unpooled under H1
    pbar = (1 - q) * pc + q * pt
    v0 = pbar * (1 - pbar) * (1 / (1 - q) + 1 / q)
    v1 = pc * (1 - pc) / (1 - q) + pt * (1 - pt) / q
    return inflate * (za * math.sqrt(v0) + zb * math.sqrt(v1)) ** 2 / delta**2


out = {"variance": var, "rho_plan": rho_plan, "variance_adjusted": var_adj, "deff": deff, "z_sum": z}
notes = []

if a.days is not None:
    if not daily:
        p.error("--days needs --daily-units")
    total = a.days * daily
    n_pair = total * (1 if a.arms == 2 else 2 / a.arms)  # units in one treatment-vs-control comparison
    lo, hi = 1e-12, (1 - base - 1e-9) if a.baseline is not None else 1e12
    for _ in range(200):  # n_pair_for falls as delta grows: bisect for the delta this traffic detects
        mid = (lo + hi) / 2
        lo, hi = (mid, hi) if n_pair_for(mid) > n_pair else (lo, mid)
    delta = hi
    out.update(days=a.days, n_total=total, detectable_mde_abs=delta)
    if base:
        out["detectable_mde_rel"] = delta / base
else:
    if a.mde is None:
        p.error("give --mde, or --days to get the detectable MDE")
    if a.relative:
        if not base:
            p.error("--relative needs --baseline or --mean")
        delta = a.mde * base
    else:
        delta = a.mde
    n_pair = n_pair_for(delta)
    if a.arms == 2:
        arms = {"control": math.ceil((1 - q) * n_pair), "treatment": math.ceil(q * n_pair)}
        total = sum(arms.values())
    else:
        per_arm = math.ceil(n_pair / 2)
        arms = {"per_arm": per_arm}
        total = per_arm * a.arms
        notes.append("each treatment-vs-control comparison is a separate test; divide --alpha if the family needs FWER control")
    out.update(mde_abs=delta, n=arms, n_total=total)
    if base:
        out["mde_rel"] = delta / base
    if q != 0.5:
        out["split_multiplier_vs_50_50"] = 0.25 / (q * (1 - q))
    if daily:
        raw = total / daily
        out.update(days_raw=raw, duration_days=7 * max(1, math.ceil(raw / 7)))
        notes.append("duration rounded up to whole weeks")

if deff > 1:
    out["clusters_per_arm"] = (out["n_total"] / (a.arms if a.arms > 2 else 2)) / a.cluster_size
    if deff > 20:
        notes.append("DEFF > 20: there may not be enough units for a cluster design")
    if out["clusters_per_arm"] < 20:
        notes.append("fewer than 20 clusters per arm: power and cluster-robust SEs are unreliable")
out["notes"] = notes
print(json.dumps(out, indent=2))
