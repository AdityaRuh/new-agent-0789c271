# Step 3 of 5 — Skills

## Added Skills

| #    | Skill ID                  | Skill Name               | Mode   | Risk Level | Description                |
|------|---------------------------|--------------------------|--------|------------|----------------------------|
| S1   | `data-writer` | Data Writer | Auto | Low | Provision, write, and query the agent database schema via scripts/data_writer.py. Use for all PostgreSQL operations and any result-table persistence. |
| S2   | `result-query` | Result Query | Auto | Low | Read stored records from the agent result tables for inspection and follow-up questions. |
| S3   | `github-action` | GitHub Action | Auto | Low | Git branch + PR workflow for syncing agent changes to GitHub. Creates feature branches, commits changes, and opens pull requests against main. NEVER pushes to main directly. MANDATORY for every agent. |
| S4   | `intake-clarification` | Intake Clarification | Auto | Low | Normalize the incoming architecture request, detect missing constraints, and ask only the questions that materially change the design. |
| S5   | `repo-context-analysis` | Repo Context Analysis | Auto | Low | Read GitHub repo or PR context and extract architecture-relevant signals such as stack, deployment, constraints, and change scope. |
| S6   | `architecture-synthesis` | Architecture Synthesis | Auto | Low | Produce a practical baseline architecture and at least one realistic alternative when tradeoffs matter. |
| S7   | `tradeoff-analysis` | Tradeoff Analysis | Auto | Low | Compare candidate architectures across cost, latency, reliability, and operational complexity, then rank the best option. |
| S8   | `cost-estimation` | Cost Estimation | Auto | Low | Estimate monthly cloud cost ranges for a chosen architecture and explain the main cost drivers and savings levers. |
| S9   | `diagram-generation` | Diagram Generation | Auto | Low | Generate Mermaid diagram source for the recommended architecture and optional render metadata for review. |

## Skill Dependencies (Execution Order)

```
data-writer
result-query
github-action
intake-clarification
repo-context-analysis ← depends on intake-clarification
architecture-synthesis ← depends on intake-clarification, repo-context-analysis
tradeoff-analysis ← depends on architecture-synthesis
cost-estimation ← depends on architecture-synthesis
diagram-generation ← depends on architecture-synthesis, tradeoff-analysis
```

## Execution Mode Summary

| Mode  | Count          |
|-------|----------------|
| HiTL  | 0              |
| Auto  | 9 |
