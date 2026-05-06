# Workflow — End-to-End Process Flow

Executed by the [Lobster runtime](https://github.com/openclaw/lobster) via `lobster run workflows/main.yaml`.
Steps run **sequentially** in the order shown below.

## Workflow Steps

1. **provision-schema** → `run: python3 scripts/data_writer.py provision` (timeout_ms=30000)
2. **intake_clarification** → skill `intake-clarification` (timeout_ms=120000)
3. **repo_context_analysis** → skill `repo-context-analysis` (when=repo_or_pr_context_available, timeout_ms=120000)
4. **architecture_synthesis** → skill `architecture-synthesis` (timeout_ms=180000)
5. **tradeoff_analysis** → skill `tradeoff-analysis` (timeout_ms=120000)
6. **cost_estimation** → skill `cost-estimation` (timeout_ms=120000)
7. **diagram_generation** → skill `diagram-generation` (timeout_ms=120000)
8. **deliver_result** → `run: message` (stdin=review-ready output, timeout_ms=60000)

## Diagram

```
provision-schema → intake_clarification → repo_context_analysis → architecture_synthesis → tradeoff_analysis → cost_estimation → diagram_generation → deliver_result
```
