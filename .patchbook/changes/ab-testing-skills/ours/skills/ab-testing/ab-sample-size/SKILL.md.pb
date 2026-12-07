---
name: ab-sample-size
description: Size an A/B test and plan its variance reduction from historical data. Use when asked how many users or how long a test needs, what effect is detectable, or whether capping outliers or CUPED would help.
---

# Sample size and variance reduction

Take every number from the scripts. Run them with `uv run`. Each one documents its options under `--help`.

## 1. Measure inputs

Use the last 4 to 8 weeks of the exact metric definition, summed per randomisation unit over a window as long as the planned test:

```sh
uv run <skill dir>/scripts/inputs.py hist.parquet --metric revenue --unit user_id \
  --pre revenue_prev_period --winsorize 0.99 [--cluster team_id]
uv run <skill dir>/scripts/inputs.py hist.parquet --ratio revenue orders --unit user_id
```

## 2. Choose variance reduction

| Situation | Pre-register | estimate.py flag |
| --- | --- | --- |
| Right skew from a few big values | The p99 cap from `inputs.py`. Remove only bots, test accounts, and pipeline errors. Skip the cap when the treatment targets the biggest units. | `--cap` |
| A pre-period covariate with ρ ≥ 0.4 | Regression adjustment on the same metric's earlier window | `--covariate` |
| Both | The cap, then the adjustment, with the covariate capped too | `--cap --covariate --covariate-cap` |
| Extreme skew where a geometric mean is acceptable | Log transform | `--log` |
| Many analysed units never see the change | Analyse triggered units only, as defined in [ab-hypothesis-and-metrics](../ab-hypothesis-and-metrics/SKILL.md) | filter rows |

A covariate must be measured before assignment. If ρ stays below 0.4, CUPAC is next: a frozen ML prediction made before assignment, validated out of time.

## 3. Size

```sh
uv run <skill dir>/scripts/sample_size.py --baseline 0.035 --mde 0.05 --relative --daily-units 75000
uv run <skill dir>/scripts/sample_size.py --sd 35.4 --mean 45 --mde 0.02 --relative --rho 0.85 --daily-units 9000
uv run <skill dir>/scripts/sample_size.py --baseline 0.035 --days 14 --daily-units 75000
```

Pass the capped SD when you cap. `--daily-units` is new eligible units per day, counting triggered users rather than daily active users.

| Situation | α | Power |
| --- | --- | --- |
| Default | 0.05 | 0.8 |
| Irreversible change or pricing | 0.01 | 0.8 |
| Cheap exploration you will confirm later | 0.10 | 0.8 |
| Costly or one-shot test, or detecting harm | 0.05 | 0.9 |

Split 50:50 unless there is a ramp or holdout reason. Plan whole weeks, and two weeks when the product has strong weekly cycles or the change is visible enough for novelty. Avoid holidays.

## 4. Detectable MDE above the practical MDE

The practical MDE is the smallest effect worth shipping, set by the user before launch. When the detectable MDE is larger, reduce variance, pick a more sensitive primary metric, run longer, or have the user accept the larger MDE. Keep the practical MDE as the user set it.

For skewed or heavy-tailed metrics, confirm power with `<skill dir>/../ab-prelaunch-checks/scripts/simulate.py power`.
