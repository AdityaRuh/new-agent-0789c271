---
name: tradeoff-analysis
version: 1.0.0
description: "Compare candidate architectures across cost, latency, reliability, and operational complexity, then rank the best option."
user-invocable: false
metadata:
  openclaw:
    requires:
      bins: [bash]
      env: []
    primaryEnv: NONE
---
# Tradeoff Analysis

## I/O Contract

- **Input:** `/tmp/tradeoff-analysis-${RUN_ID}.json`
- **Output:** `/tmp/tradeoff-analysis-${RUN_ID}.json`

## Execute

```bash
bash {baseDir}/scripts/run.sh
```
