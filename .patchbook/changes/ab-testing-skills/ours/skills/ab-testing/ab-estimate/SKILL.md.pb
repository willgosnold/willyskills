---
name: ab-estimate
description: Estimate an A/B test effect with the test the metric type needs, and the pre-registered outlier caps, CUPED, or regression adjustment. Use when computing an experiment metric's lift, confidence interval, or p-value, overall or by segment.
---

# Estimate an effect

Run once per metric. The input has one row per randomisation unit (per user with `--cluster`), an arm column, and metric columns summed over the experiment window.

```sh
E="uv run <skill dir>/scripts/estimate.py data.parquet --control control --treatment treatment"
$E --metric converted                                     # proportion
$E --metric revenue --cap 270 --covariate pre_revenue --covariate-cap 250 > primary.json
$E --ratio revenue orders                                 # ratio
$E --metric load_ms --quantile 0.95                       # quantile, CI only
$E --metric revenue --log                                 # geometric mean
$E --metric y --cluster team_id                           # cluster-randomised
$E --metric converted --by platform                       # per segment, BH-adjusted
```

| Metric | Flag |
| --- | --- |
| Continuous or proportion | `--metric` |
| Ratio | `--ratio NUM DEN` |
| Quantile | `--metric --quantile` |
| Cluster-randomised | `--metric --cluster` |

- Pass only the adjustments and `--alpha` from the plan.
- Resolve each warning in `notes` before using the number, or report it next to the number. `decide.py` stops on the blocking codes in `flags`.
- When `variance_reduction` falls well short of the planned ρ², report it.
- Check for novelty with `--by` on a days-since-first-exposure bucket, or on new versus returning users. An effect that fades over time is novelty. An effect that grows over time is change aversion wearing off.
- With more than two arms, run once per `--treatment`.

Pass the JSON to `<skill dir>/../ab-ship-decision/scripts/decide.py`.
