#!/usr/bin/env -S uv run --script
# /// script
# requires-python = ">=3.11"
# dependencies = ["scipy", "pandas", "pyarrow"]
# ///
"""Trust checks before reading outcomes: sample ratio mismatch, segment balance, arm crossover."""

import argparse
import json

import pandas as pd
from scipy import stats

THRESHOLD = 0.001

p = argparse.ArgumentParser(description=__doc__)
sub = p.add_subparsers(dest="check", required=True)
s = sub.add_parser("srm", help="observed vs configured split")
s.add_argument("--counts", nargs="+", metavar="ARM=N", help="observed units per arm")
s.add_argument("--data", help="CSV or Parquet, one row per assigned unit")
s.add_argument("--arm", default="arm")
s.add_argument("--expected", nargs="+", metavar="ARM=W", required=True, help="configured weights, e.g. control=50 treatment=50")
b = sub.add_parser("balance", help="segment composition by arm")
b.add_argument("--data", required=True)
b.add_argument("--arm", default="arm")
b.add_argument("--by", nargs="+", required=True, help="pre-treatment segment columns")
x = sub.add_parser("crossover", help="units seen in more than one arm")
x.add_argument("--data", required=True, help="exposure log, one row per event")
x.add_argument("--arm", default="arm")
x.add_argument("--unit", required=True)
a = p.parse_args()


def load(path):
    return pd.read_parquet(path) if path.endswith((".parquet", ".pq")) else pd.read_csv(path)


def pairs(items, cast):
    return {k: cast(v) for k, v in (i.split("=", 1) for i in items)}


out = {"check": a.check, "threshold": THRESHOLD}
if a.check == "srm":
    w = pairs(a.expected, float)
    if a.counts:
        obs = pairs(a.counts, int)
    elif a.data:
        obs = load(a.data)[a.arm].astype(str).value_counts().to_dict()
    else:
        p.error("give --counts or --data")
    if set(obs) != set(w):
        p.error(f"arms differ: observed {sorted(obs)}, expected {sorted(w)}")
    arms = sorted(w)
    total, wsum = sum(obs.values()), sum(w.values())
    exp = [total * w[k] / wsum for k in arms]
    chi2, pv = stats.chisquare([obs[k] for k in arms], exp)
    out.update(arms={k: {"observed": obs[k], "expected": e, "share": obs[k] / total} for k, e in zip(arms, exp)},
               chi2=chi2, p=pv, ok=bool(pv >= THRESHOLD))
    if not out["ok"]:
        out["action"] = "SRM: stop. Do not read outcomes. Find the cause (logging, assignment, redirects, bot filtering, triggering), fix, restart."
elif a.check == "balance":
    df = load(a.data)
    res = {}
    for col in a.by:
        tab = pd.crosstab(df[col], df[a.arm].astype(str))
        chi2, pv, *_ = stats.chi2_contingency(tab)
        res[col] = {"chi2": chi2, "p": pv, "ok": bool(pv >= THRESHOLD),
                    "shares": (tab / tab.sum()).round(4).to_dict()}
    out.update(segments=res, ok=all(r["ok"] for r in res.values()))
    if not out["ok"]:
        out["action"] = "Composition differs by arm. If SRM or randomisation is broken, the test is invalid: fix and re-run. If the treatment changed who stayed (differential attrition), analyse all assigned units (intent-to-treat)."
else:
    df = load(a.data)
    k = df.groupby(a.unit)[a.arm].nunique()
    crossed = int((k > 1).sum())
    out.update(units=len(k), crossed=crossed, share=crossed / len(k), ok=crossed == 0)
    if crossed:
        out["action"] = "Assignment is not sticky: some units saw both arms. Find the cause (cookie loss, unit mismatch) before trusting results."

print(json.dumps(out, indent=2, default=float))
