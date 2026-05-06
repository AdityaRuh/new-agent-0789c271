---
name: diagram-generation
version: 1.0.0
description: Generate Mermaid diagram source for the recommended architecture and optional render metadata for review.
user-invocable: false
metadata:
  openclaw:
    requires:
      bins: [bash]
      env: []
    primaryEnv: NONE
---
# Diagram Generation

## I/O Contract

- **Input:** `/tmp/diagram-generation-${RUN_ID}.json`
- **Output:** `/tmp/diagram-generation-${RUN_ID}.json`

## Execute

```bash
bash {baseDir}/scripts/run.sh
```
