---
name: ab-choose-design
description: Choose an experiment's randomisation unit and design, such as user, cluster, geo, switchback, or holdout. Use when units can affect each other (social features, marketplaces, regions), when the treatment can't target individuals, or when choosing between user, session, and account randomisation.
---

# Choose the design

## 1. Estimand

Choose what to measure: the direct effect on treated units, the total effect at full rollout, or the long-term effect.

## 2. Interference

| Question | If yes |
| --- | --- |
| Are units connected through a graph, messaging, or shared feeds? | Spillover makes the effect look smaller. Use clusters. |
| Do units compete for a limited supply, such as drivers, inventory, or ad budget? | Cannibalisation makes the effect look bigger. Use a switchback. |
| Does the treatment reach a whole area, such as TV ads or local prices? | Use geo. |
| Does the treatment differ between units, as with a personaliser's discounts? | Define the treatment as the policy. |

If every answer is no, run a user-level A/B test.

## 3. Unit and design

| Situation | Unit | Design | Conditions |
| --- | --- | --- | --- |
| A change users can notice | user_id. Use account_id for shared accounts, device_id when login is optional | A/B | Analyse per randomisation unit, or as a ratio metric |
| Each session independent, such as search | session_id | A/B | Nothing carries over between sessions |
| Social or team spillover | company, team, community, or store | Cluster | At least 50 % of interactions inside the cluster (70 % is better), at least 20 to 30 clusters per arm, no whale clusters, no reassignment mid-test |
| Area-level treatment or market equilibrium | region | Geo: matched or stratified markets, estimated with DiD, TBR, or synthetic control | A pre-period of 8 weeks or more (12 to 26 if seasonal), 5 to 10 donor regions, a cooldown, placebo-date and leave-one-out checks, permutation inference |
| Shared supply with a fast response, such as dispatch | region × time window | Switchback | Random windows balanced across hour and weekday, a burn-in dropped after each switch, analysis per window |
| Cumulative impact of many launches | user | Holdout of about 5 % for 3 to 6 months | Stratified assignment with standardised mean differences below 0.1, and a fresh holdout each cycle |

Randomise at the level where users notice the change, and analyse at the level you randomised.

## 4. Cost

Measure the ICC with `<skill dir>/../ab-sample-size/scripts/inputs.py --cluster`, then size the design with `<skill dir>/../ab-sample-size/scripts/sample_size.py --icc --cluster-size`. Power depends on how many clusters or windows there are. When the script reports DEFF above 20 or too few clusters, use smaller sub-units that keep cluster purity, run longer, or accept a larger MDE.

Analyse cluster and switchback tests with `<skill dir>/../ab-estimate/scripts/estimate.py --cluster`. Analyse geo tests with GeoLift, CausalImpact, or augsynth, and report their placebo results.
