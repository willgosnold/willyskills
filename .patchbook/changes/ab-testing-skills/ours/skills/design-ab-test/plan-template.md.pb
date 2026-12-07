# Experiment plan: <name>

Frozen on <date>. Changing anything below after launch invalidates the test.

## Hypothesis
By <change>, we will <increase/decrease> <primary metric> among <trigger population>, because <mechanism>.

Trigger condition: <event, logged in both arms>

## Metrics
| Role | Metric | Type | Definition (per unit, window) | Harm direction | Margin |
| --- | --- | --- | --- | --- | --- |
| Primary | | | | n/a | n/a |
| Secondary | | | | n/a | n/a |
| Guardrail | | | | up / down | |

Segments. Always reported: <…>. Must not break: <…>. Exploratory: <…>.

## Design
Estimand: <direct / total / long-term>. Interference: <none, or its type and the design that handles it>.
Randomisation unit: <…>. Analysis unit: <…>. Design: <A/B / cluster / geo / switchback>.

## Decision parameters
| α | Power | Practical MDE (absolute; relative) | Lower is better? |
| --- | --- | --- | --- |
| | | | |

## Variance reduction (analysis flags)
Cap: <value from history, or none>. Covariate: <column, pre-period window, ρ measured>. Other: <…>.
estimate.py flags for the primary: `<…>`

## Size and duration
Variance source: <table, window>. n per arm: <…>. Daily eligible units: <…>. Duration: <weeks> (<start> to <end>). Split: <…>. Ramp: <…>. Holdout: <…>.
Detectable MDE at this n: <…>.

## Pre-launch results
Simulated A/A: <FPR, KS p, verdict>. Empirical power: <…>. Layer: <…>. Live A/A: <done / not needed, why>.

## Analysis plan
Trust checks: SRM (expected weights <…>), balance on <segments>, crossover.
Primary: `estimate.py <flags>`. Guardrails, secondaries, segments: <…>.
Decision: `decide.py --mde <…> [--relative] [--lower-is-better]`.
