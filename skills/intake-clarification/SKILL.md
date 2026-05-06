---
name: intake-clarification
version: 1.0.0
description: "Normalize the incoming architecture request, detect missing constraints, and ask only the questions that materially change the design."
user-invocable: true
metadata:
  openclaw:
    always: true
    requires:
      bins: [bash, python3]
      env: []
    primaryEnv: NONE
---
# Intake Clarification

## I/O Contract

- **Input:** `/tmp/request_${RUN_ID}.json`
- **Output:** `/tmp/intake-clarification_${RUN_ID}.json`

## Execute

```bash
bash {baseDir}/scripts/run.sh
```
