#!/usr/bin/env -S uv run --script
# /// script
# requires-python = ">=3.11"
# ///
"""Ship verdict from trust checks, the primary CI vs the MDE, guardrails, and BH-corrected secondaries."""

import argparse
import json

p = argparse.ArgumentParser(description=__doc__)
p.add_argument("--primary", required=True, help="estimate.py JSON for the primary metric")
p.add_argument("--mde", type=float, required=True, help="pre-registered MDE, in the primary's units")
p.add_argument("--relative", action="store_true", help="--mde is relative: compare the relative CI")
p.add_argument("--lower-is-better", action="store_true", help="the primary improves when it falls")
p.add_argument("--trust", nargs="*", default=[], help="trust.py JSON outputs")
p.add_argument("--guardrail", nargs="*", default=[], metavar="FILE:up|down", help="estimate JSON and the direction that is harm")
p.add_argument("--secondary", nargs="*", default=[], help="estimate JSON outputs for secondary metrics")
p.add_argument("--fdr", type=float, default=0.05)
a = p.parse_args()


def load(path):
    with open(path) as f:
        return json.load(f)


def fmt(x):
    return f"{x:.4g}"


out = {"reasons": []}
bad = [t for t in map(load, a.trust) if not t.get("ok", False)]
if bad:
    out.update(verdict="invalid", reasons=[t.get("action", t["check"]) for t in bad])
    print(json.dumps(out, indent=2))
    raise SystemExit

pr = load(a.primary)
key, cikey = ("relative", "relative_ci") if a.relative else ("diff", "ci")
est, (lo, hi) = pr[key], pr[cikey]
sign = -1 if a.lower_is_better else 1
e = sign * est
l, h = sorted([sign * lo, sign * hi])
mde = abs(a.mde)

if h < 0:
    verdict = "dont_ship_harmful"
elif l > mde:
    verdict = "ship"
elif l > 0 and h < mde:
    verdict = "dont_ship_too_small"
elif l > 0:
    verdict = "ship" if e >= mde else "dont_ship_too_small"
    out["reasons"].append("CI excludes 0 and straddles the MDE: decided on the point estimate")
elif h >= mde:
    verdict = "underpowered_extend"
else:
    verdict = "stop_no_meaningful_effect"

guards = []
for g in a.guardrail:
    path, _, harm = g.rpartition(":")
    if harm not in ("up", "down"):
        p.error(f"guardrail {g!r} needs :up or :down")
    r = load(path)
    glo, ghi = r["ci"]
    harmed = glo > 0 if harm == "up" else ghi < 0
    leaning = (r["diff"] > 0) == (harm == "up")
    guards.append({"metric": r["metric"], "diff": r["diff"], "ci": r["ci"], "p": r["p"],
                   "status": "harmed" if harmed else "leaning_harm" if leaning else "ok"})
if verdict == "ship" and any(g["status"] == "harmed" for g in guards):
    verdict = "blocked_by_guardrail"
    out["reasons"].append("a guardrail degraded significantly: ship only if its owner accepts the trade-off")

secs = [load(s) for s in a.secondary]
tested = [(i, s["p"]) for i, s in enumerate(secs) if s.get("p") is not None]
order = sorted(tested, key=lambda t: t[1])
k = len(order)
cut = max((r for r, (_, pv) in enumerate(order, 1) if pv <= r / k * a.fdr), default=0)
sig = {order[r][0] for r in range(cut)}
secondaries = [{"metric": s["metric"], "diff": s["diff"], "ci": s["ci"], "p": s.get("p"), "significant_bh": i in sig}
               for i, s in enumerate(secs)]

out.update(verdict=verdict, primary={"metric": pr["metric"], key: est, cikey: [lo, hi], "p": pr.get("p"), "mde": a.mde},
           guardrails=guards, secondaries=secondaries)
if verdict == "underpowered_extend":
    out["reasons"].append("extend only to the pre-planned maximum or re-run larger; never stop on a later significant peek")
gtxt = ", ".join(f"{g['metric']} {g['status']}" for g in guards) or "none"
unit = " (relative)" if a.relative else ""
pval = f"p = {fmt(pr['p'])}" if pr.get("p") is not None else "bootstrap"
out["summary"] = (f"Treatment changed {pr['metric']} by {fmt(est)}{unit} ({int(round((1 - pr.get('alpha', 0.05)) * 100))}% CI "
                  f"[{fmt(lo)}, {fmt(hi)}]; {pval}), against a pre-specified MDE of {fmt(a.mde)}{unit}. "
                  f"Guardrails: {gtxt}. Verdict: {verdict}.")
print(json.dumps(out, indent=2))
