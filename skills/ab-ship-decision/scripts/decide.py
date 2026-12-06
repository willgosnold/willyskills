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
p.add_argument("--guardrail", nargs="*", default=[], metavar="FILE:up|down[:MARGIN]",
               help="estimate JSON, the direction that is harm, and an optional non-inferiority margin in the metric's units")
p.add_argument("--secondary", nargs="*", default=[], help="estimate JSON outputs for secondary metrics")
p.add_argument("--fdr", type=float, default=0.05)
a = p.parse_args()


def load(path):
    with open(path) as f:
        return json.load(f)


def fmt(x):
    return f"{x:.4g}"


BLOCKING = {"covariate_imbalance"}  # estimate.py flags that make the data untrustworthy

out = {"reasons": []}
pr = load(a.primary)
guard_specs = []
for g in a.guardrail:
    path, harm, *margin = g.split(":")
    if harm not in ("up", "down") or len(margin) > 1:
        p.error(f"guardrail {g!r} must be FILE:up|down[:MARGIN]")
    guard_specs.append((load(path), harm, float(margin[0]) if margin else None))
estimates = [pr] + [r for r, _, _ in guard_specs] + [load(s) for s in a.secondary]
bad = [t.get("action", t["check"]) for t in map(load, a.trust) if not t.get("ok", False)]
bad += [f"{e['metric']}: {f}" for e in estimates for f in e.get("flags", []) if f in BLOCKING]
if bad:
    out.update(verdict="invalid", reasons=bad)
    print(json.dumps(out, indent=2))
    raise SystemExit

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
for r, harm, margin in guard_specs:
    glo, ghi = r["ci"]
    worst = ghi if harm == "up" else -glo  # harm-side CI bound, as a positive number when harmful
    harmed = glo > 0 if harm == "up" else ghi < 0
    if harmed:
        status = "harmed"
    elif margin is not None and worst >= abs(margin):
        status = "not_shown_safe"  # non-inferiority fails: harm up to the CI bound is still plausible
    elif (r["diff"] > 0) == (harm == "up"):
        status = "leaning_harm"
    else:
        status = "ok"
    guards.append({"metric": r["metric"], "diff": r["diff"], "ci": r["ci"], "p": r["p"], "margin": margin, "status": status})
if verdict == "ship" and any(g["status"] in ("harmed", "not_shown_safe") for g in guards):
    verdict = "blocked_by_guardrail"
    out["reasons"].append("a guardrail degraded significantly or could not be shown within its margin: "
                          "ship only if its owner accepts the trade-off")
if any(g["status"] == "leaning_harm" and g["margin"] is None for g in guards):
    out["reasons"].append("a guardrail without a margin leans toward harm: without a margin, an underpowered guardrail passes")

secs = estimates[1 + len(guard_specs):]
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
