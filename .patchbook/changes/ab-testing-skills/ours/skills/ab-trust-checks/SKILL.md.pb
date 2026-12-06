---
name: ab-trust-checks
description: Check that an experiment's data can be trusted before reading outcomes, with sample ratio mismatch (SRM), segment balance, and arm crossover checks. Use first when reading any A/B test, or when arm counts look off or an aggregate result contradicts every segment.
---

# Trust checks

Run these before opening any outcome metric:

```sh
uv run <skill dir>/scripts/trust.py srm --data assignments.parquet --expected control=50 treatment=50 > srm.json
uv run <skill dir>/scripts/trust.py balance --data units.parquet --by platform country > balance.json
uv run <skill dir>/scripts/trust.py crossover --data exposures.parquet --unit user_id > crossover.json
```

- `--expected` is the configured split, such as `control=90 treatment=10` for a 90/10 test. Count triggered units when the analysis is triggered.
- `--by` takes segment columns fixed before assignment.
- When `ok` is false, report the `action` field and stop.

Check one thing by hand: the test ran exactly its planned duration.
