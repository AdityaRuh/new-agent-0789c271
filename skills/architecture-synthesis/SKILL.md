---
name: architecture-synthesis
version: 1.0.0
description: Produce a practical baseline architecture and at least one realistic alternative when tradeoffs matter.
user-invocable: false
metadata:
  openclaw:
    requires:
      bins: [bash]
      env: []
    primaryEnv: NONE
---
# Architecture Synthesis

## I/O Contract

- **Input:** `/tmp/architecture-synthesis-${RUN_ID}.json`
- **Output:** `/tmp/architecture-synthesis-${RUN_ID}.json`

## Execute

```bash
bash {baseDir}/scripts/run.sh
```
