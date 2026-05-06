---
name: cost-estimation
version: 1.0.0
description: Estimate monthly cloud cost ranges for a chosen architecture and explain the main cost drivers and savings levers.
user-invocable: false
metadata:
  openclaw:
    requires:
      bins: [bash, curl, jq, date]
      env: [CLOUD_API_KEY, CLOUD_API_BASE_URL]
    primaryEnv: CLOUD_API_KEY
---
# Cost Estimation

## I/O Contract

- **Input:** `/tmp/cost-estimation-${RUN_ID}.json`
- **Output:** `/tmp/cost-estimation-${RUN_ID}.json`

## Execute

```bash
bash {baseDir}/scripts/run.sh
```
