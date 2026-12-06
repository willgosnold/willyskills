---
name: ab-ship-decision
description: Decide whether to ship a tested change from its primary metric's CI against the pre-registered MDE, its guardrails, and its secondaries, then write the readout. Use when asked whether to ship, or to interpret or write up a finished experiment's result.
---

# Ship decision

```sh
uv run <skill dir>/scripts/decide.py --primary primary.json --mde 0.5 [--relative] [--lower-is-better] \
  --trust srm.json balance.json \
  --guardrail latency.json:up:20 refunds.json:up:0.002 revenue.json:down:0.5 \
  --secondary aov.json items.json
```

Take the MDE and each guardrail's margin from the plan. Report `verdict` and `reasons` as the script prints them. A blocking flag from `estimate.py` makes the verdict `invalid`. A `blocked_by_guardrail` result means a guardrail got significantly worse or couldn't be shown within its margin, and it needs the guardrail owner to accept the trade-off before shipping.

Before signing off:

- Explain which secondaries moved and whether that matches the hypothesis's mechanism. For a ratio primary, give its numerator and denominator.
- For a visible change or a shallow metric such as CTR, check novelty as [ab-estimate](../ab-estimate/SKILL.md) describes.
- For high-stakes changes, recommend a holdout or a validated proxy metric. A short test overstates wins.
- Decide on the primary metric alone. Secondaries and segments explain the result.

## Readout

Open with the script's `summary`. Then give the trust check results, secondaries and mechanism, segment notes (labelled exploratory unless pre-registered), risks, and follow-ups.
