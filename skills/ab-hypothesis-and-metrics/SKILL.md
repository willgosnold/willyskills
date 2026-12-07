---
name: ab-hypothesis-and-metrics
description: Write an A/B test hypothesis and give each metric its role. Use when framing an experiment, choosing what it measures, or checking that a hypothesis can be tested.
---

# Hypothesis and metrics

## Hypothesis

> By **[one specific change]**, we will **[increase or decrease] [one primary metric]** among **[units who meet the trigger condition]**, because **[mechanism]**.

Each part must be concrete: one change someone else could build, a metric you can query, a mechanism you could debug if the test fails, and a trigger condition. Log the trigger event in both arms on the same condition. Control units count when they would have seen the change.

## Metric roles

| Role | Rule |
| --- | --- |
| Primary | Exactly one, the metric the change moves most directly. It alone decides the ship call. |
| Secondary | Explains the mechanism. |
| Guardrail | Must not get worse. Find them by asking what could rise while hurting the business: latency (p50, p95), errors, crashes, unsubscribes, refunds, support tickets, effect by segment. Record each one's harm direction (up or down) and its margin, the largest harm you would accept. Without a margin, an underpowered guardrail passes. |

Leave out any metric with no causal path from the change.

## Metric type

The type picks the test in [ab-estimate](../ab-estimate/SKILL.md):

| Per unit | Type |
| --- | --- |
| One 0/1 value | proportion |
| One number | continuous |
| A numerator and a denominator that both vary (AOV, revenue per session) | ratio, as a ratio of totals |
| A median or P95 | quantile |

## Segments

List three groups: always reported (platform, geo tier, new or returning), must-not-break (key market, device, top-value users), and exploratory. Exploratory segments inform the next test and never the ship call.
