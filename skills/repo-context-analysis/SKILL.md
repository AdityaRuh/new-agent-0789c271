---
name: repo-context-analysis
version: 1.0.0
description: "Read GitHub repo or PR context and extract architecture-relevant signals such as stack, deployment, constraints, and change scope."
user-invocable: false
metadata:
  openclaw:
    requires:
      bins: [bash, curl, jq]
      env: [GITHUB_TOKEN]
    primaryEnv: GITHUB_TOKEN
---
# Repo Context Analysis

## I/O Contract

- **Input:** `/tmp/repo-context-${RUN_ID}.json`
- **Output:** `/tmp/repo-context-analysis-${RUN_ID}.json`

## Execute

```bash
bash {baseDir}/scripts/run.sh
```
