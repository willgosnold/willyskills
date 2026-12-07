---
name: design-ab-test
description: Design an A/B test end to end and write its pre-registration plan. Use when planning a new experiment, or reviewing someone else's experiment plan.
---

# Design an A/B test

Ask the user for what only they know: the change, the cost of being wrong, the practical MDE, traffic, and where the historical data lives. Compute every number with the step skills' scripts. Fill in [plan-template.md](plan-template.md) as you go.

1. Follow [ab-hypothesis-and-metrics](../ab-hypothesis-and-metrics/SKILL.md). Done when the hypothesis has all four parts and every metric has a role and a type, and every guardrail has a harm direction and a margin.
2. Follow [ab-choose-design](../ab-choose-design/SKILL.md). Done when the estimand, randomisation unit, analysis unit, and design are chosen.
3. Follow [ab-sample-size](../ab-sample-size/SKILL.md). Done when α, power, the cap, the covariate, n per arm, and the duration in whole weeks come from script output, and the detectable MDE is at or below the practical MDE, or the user has accepted the gap.
4. Follow [ab-prelaunch-checks](../ab-prelaunch-checks/SKILL.md). Done when the simulated A/A says `healthy`, empirical power is at least 0.8, and the setup checklist is complete.
5. Write the plan to the path the user names (default `experiments/<name>/plan.md`), with each script's JSON saved beside it.

When a step can't finish (a broken A/A, too little power, interference with no affordable design), stop and give the user the failure and their options.
