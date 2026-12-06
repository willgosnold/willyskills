#!/usr/bin/env -S uv run --script
# /// script
# requires-python = ">=3.11"
# dependencies = ["numpy", "scipy", "pandas", "pyarrow"]
# ///
"""Simulated A/A test (false-positive rate, p-value uniformity) or empirical power, on historical data."""

import argparse
import json

import numpy as np
import pandas as pd
from scipy import stats

p = argparse.ArgumentParser(description=__doc__)
p.add_argument("mode", choices=["aa", "power"])
p.add_argument("file", help="CSV or Parquet, one row per randomisation unit")
p.add_argument("--metric", help="metric column")
p.add_argument("--ratio", nargs=2, metavar=("NUM", "DEN"), help="ratio metric columns (aa only)")
p.add_argument("--winsorize", type=float, help="cap quantile, as pre-registered")
p.add_argument("--runs", type=int, default=1000)
p.add_argument("--alpha", type=float, default=0.05)
p.add_argument("--seed", type=int, default=0)
p.add_argument("--n", type=int, help="units per arm (power)")
p.add_argument("--lift", type=float, help="relative effect to inject (power), e.g. 0.02")
a = p.parse_args()
rng = np.random.default_rng(a.seed)
df = pd.read_parquet(a.file) if a.file.endswith((".parquet", ".pq")) else pd.read_csv(a.file)


def cap(v):
    return np.minimum(v, np.quantile(v, a.winsorize)) if a.winsorize else v


def ratio_var(x, y):
    n, mx, my = len(x), x.mean(), y.mean()
    cxy = np.cov(x, y, ddof=1)[0, 1] / n
    return x.var(ddof=1) / n / my**2 + mx**2 * y.var(ddof=1) / n / my**4 - 2 * mx * cxy / my**3


def delta_p(xt, yt, xc, yc):
    d = xt.sum() / yt.sum() - xc.sum() / yc.sum()
    return 2 * stats.norm.sf(abs(d) / np.sqrt(ratio_var(xt, yt) + ratio_var(xc, yc)))


def welch_p(t, c):
    return stats.ttest_ind(t, c, equal_var=False).pvalue


out = {"mode": a.mode, "runs": a.runs, "seed": a.seed, "alpha": a.alpha}
if a.mode == "aa":
    if a.ratio:
        num, den = (df[c].astype(float).to_numpy() for c in a.ratio)
    else:
        y = cap(df[a.metric].astype(float).to_numpy())
    n = len(df)
    ps = np.empty(a.runs)
    for i in range(a.runs):
        idx = rng.permutation(n)
        t, c = idx[: n // 2], idx[n // 2 :]
        if a.ratio:
            ps[i] = delta_p(num[t], den[t], num[c], den[c])
        else:
            ps[i] = welch_p(y[t], y[c])
    fpr = float((ps < a.alpha).mean())
    se = (a.alpha * (1 - a.alpha) / a.runs) ** 0.5  # SE of the false-positive rate if the system is healthy
    ks = float(stats.kstest(ps, "uniform").pvalue)
    high = float((ps > 1 - a.alpha).mean())
    if ks <= 0.05 or abs(fpr - a.alpha) > 2 * se:
        verdict = "broken: excess small p-values (bug, outliers, dependence)" if fpr > a.alpha else "over-conservative: variance overestimated"
    elif ks <= 0.10:
        verdict = "marginal: rerun with more --runs"
    else:
        verdict = "healthy"
    out.update(fpr=fpr, fpr_se=se, share_p_above_1_minus_alpha=high, ks_p=ks, verdict=verdict)
    if a.runs < 500:
        out["note"] = "use at least 500 runs"
else:
    if not (a.n and a.lift is not None and a.metric):
        p.error("power needs --metric, --n and --lift")
    y = df[a.metric].astype(float).to_numpy()
    binary = set(np.unique(y)) <= {0.0, 1.0}
    base = y.mean()
    flip = (base * a.lift) / (1 - base) if binary else None  # chance each 0 becomes 1
    hits = 0
    for _ in range(a.runs):
        c, t = rng.choice(y, a.n), rng.choice(y, a.n)
        if binary:
            t = np.where((t == 0) & (rng.random(a.n) < flip), 1.0, t)
        else:
            t = t * (1 + a.lift)
        hits += welch_p(cap(t), cap(c)) < a.alpha
    power = hits / a.runs
    verdict = "well-powered" if power >= 0.8 else "borderline: more units or longer" if power >= 0.6 else "underpowered"
    out.update(n_per_arm=a.n, lift=a.lift, binary=binary, power=power, verdict=verdict)

print(json.dumps(out, indent=2))
