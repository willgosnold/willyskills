---
name: ab-prelaunch-checks
description: Validate an experiment before launch and monitor it while it runs, with simulated A/A tests, empirical power, assignment and layer checks, and a ramp plan. Use before launching an A/B test, after an experimentation platform or logging change, or when asked whether a metric or pipeline can be trusted.
---

# Pre-launch checks

## Simulations

Run both on historical data with one row per unit, using the metric definition and cap the analysis will use:

```sh
uv run <skill dir>/scripts/simulate.py aa hist.parquet --metric revenue --winsorize 0.99 --runs 1000
uv run <skill dir>/scripts/simulate.py aa hist.parquet --ratio clicks sessions --runs 1000
uv run <skill dir>/scripts/simulate.py power hist.parquet --metric revenue --n 8000 --lift 0.02 --winsorize 0.99
```

The A/A run passes at `healthy`. A `broken` result points at a pipeline bug, outliers, or analysis at a finer unit than randomisation. Fix it before any A/B test. Power passes at 0.8 for the planned n per arm and the MDE. Below that, go back to [ab-sample-size](../ab-sample-size/SKILL.md).

## Setup checklist

- [ ] Assignment uses a salted hash: the bucket is `hash(layer_id + "__" + unit_id) % 10000`, and the arm is `hash(experiment_id + "__" + unit_id)`.
- [ ] Changes to the same surface share a layer. Unrelated changes sit in separate layers. Changes that plausibly interact, such as a price and its discount display, run one after the other.
- [ ] Buckets reused from heavy earlier tests pass an A/A test, or get a new layer salt.
- [ ] A live A/A has run if the platform, logging, or hashing is new or changed.
- [ ] Trigger and exposure logging is identical in both arms.
- [ ] The ramp plan (such as 1 %, then 5 %, then 50 %) has guardrail alert thresholds.

## While it runs

Run `<skill dir>/../ab-trust-checks/scripts/trust.py srm` at every check. Watch guardrails for severe harm and bugs. Keep the planned duration whatever the primary metric shows. If early stopping is needed, choose a sequential method before launch. On SRM or a failed A/A, stop, fix the cause, and restart with clean assignment.
