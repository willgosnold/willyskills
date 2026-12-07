---
name: analyse-ab-test
description: Analyse a finished A/B test and make the ship call. Use when asked to read, analyse, or write up an experiment's results, or whether to ship a tested change.
---

# Analyse an A/B test

Start from the pre-registration plan written by [design-ab-test](../design-ab-test/SKILL.md), and use its metrics, flags, α, and MDE. With no plan, ask the user for the primary metric, MDE, and α before opening any results, and label everything chosen later as exploratory. Save each script's JSON in `results/` beside the plan.

1. Follow [ab-trust-checks](../ab-trust-checks/SKILL.md). If any check fails, report it and stop.
2. Build the input table: one row per randomisation unit, triggered units only if the plan says so, with metrics summed over the planned window.
3. Follow [ab-estimate](../ab-estimate/SKILL.md) for the primary metric, each guardrail, each secondary, and the pre-registered segments. Done when every metric has a JSON result and every `notes` warning is resolved or reported.
4. Follow [ab-ship-decision](../ab-ship-decision/SKILL.md). Write its readout to `results/readout.md`, and reply with the verdict and summary line.

Run each analysis once, as planned. Report any unavoidable deviation from the plan next to the verdict.
