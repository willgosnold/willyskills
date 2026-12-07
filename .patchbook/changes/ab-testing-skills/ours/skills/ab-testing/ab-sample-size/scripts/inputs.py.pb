#!/usr/bin/env -S uv run --script
# /// script
# requires-python = ">=3.11"
# dependencies = ["numpy", "pandas", "pyarrow"]
# ///
"""Measure sample-size inputs from historical data: mean, SD, outlier cap, CUPED rho, ICC."""

import argparse
import json

import numpy as np
import pandas as pd

p = argparse.ArgumentParser(description=__doc__)
p.add_argument("file", help="CSV or Parquet of historical data")
m = p.add_mutually_exclusive_group(required=True)
m.add_argument("--metric", help="metric column, over a window as long as the planned test")
m.add_argument("--ratio", nargs=2, metavar=("NUM", "DEN"), help="ratio metric: reports the ratio and its per-unit SD for sample_size.py")
p.add_argument("--unit", help="randomisation-unit column; rows are summed per unit first")
p.add_argument("--pre", help="pre-period covariate column (same metric, earlier window) for CUPED")
p.add_argument("--winsorize", type=float, help="cap quantile to evaluate, e.g. 0.99")
p.add_argument("--cluster", help="cluster column, to estimate ICC")
a = p.parse_args()

df = pd.read_parquet(a.file) if a.file.endswith((".parquet", ".pq")) else pd.read_csv(a.file)
if a.unit:
    agg = {c: "sum" for c in [a.metric, a.pre, *(a.ratio or [])] if c}
    if a.cluster:
        agg[a.cluster] = "first"
    df = df.groupby(a.unit, as_index=False).agg(agg)

if a.ratio:
    num, den = (df[c].astype(float).to_numpy() for c in a.ratio)
    r = num.sum() / den.sum()
    lin = (num - r * den) / den.mean()  # delta-method linearisation: Var(ratio) ~ Var(lin) / n
    print(json.dumps({"n": len(num), "mean": r, "sd": lin.std(ddof=1), "ratio": True,
                      "denominator_mean": den.mean(), "note": "pass mean and sd to sample_size.py --mean --sd"}, indent=2, default=float))
    raise SystemExit
y = df[a.metric].astype(float).to_numpy()
binary = set(np.unique(y)) <= {0.0, 1.0}
out = {"n": len(y), "mean": y.mean(), "sd": y.std(ddof=1), "binary": binary}
if not binary:
    out["quantiles"] = {k: float(np.quantile(y, q)) for k, q in [("p50", 0.5), ("p95", 0.95), ("p99", 0.99), ("max", 1.0)]}

var = y.var(ddof=1)
yw = y
if a.winsorize and not binary:
    cap = float(np.quantile(y, a.winsorize))
    yw = np.minimum(y, cap)
    out["winsorize"] = {"quantile": a.winsorize, "cap": cap, "sd": yw.std(ddof=1), "variance_reduction": 1 - yw.var(ddof=1) / var}

if a.pre:
    x = df[a.pre].astype(float)
    x = x.fillna(x.mean()).to_numpy()
    if a.winsorize and not binary:
        out.setdefault("winsorize", {})["covariate_cap"] = float(np.quantile(x, a.winsorize))
        x = np.minimum(x, out["winsorize"]["covariate_cap"])
    rho = float(np.corrcoef(x, yw)[0, 1])
    out["cuped"] = {
        "rho": rho,
        "rho_plan": max(0.0, rho - 0.05),
        "variance_reduction": rho**2,
        "combined_reduction_vs_raw": 1 - yw.var(ddof=1) * (1 - rho**2) / var,
        "missing_pre_share": float(df[a.pre].isna().mean()),
    }

if a.cluster:
    g = pd.DataFrame({"y": y, "c": df[a.cluster].to_numpy()}).groupby("c")["y"]
    sizes, means = g.size().to_numpy(), g.mean().to_numpy()
    k, n = len(sizes), sizes.sum()
    msb = (sizes * (means - y.mean()) ** 2).sum() / (k - 1)
    msw = ((y - g.transform("mean").to_numpy()) ** 2).sum() / (n - k)
    n0 = (n - (sizes**2).sum() / n) / (k - 1)
    icc = max(0.0, (msb - msw) / (msb + (n0 - 1) * msw))
    out["cluster"] = {"clusters": k, "mean_size": sizes.mean(), "size_cv": sizes.std() / sizes.mean(), "icc": icc,
                      "largest_cluster_share": float(sizes.max() / n)}

print(json.dumps(out, indent=2, default=float))
