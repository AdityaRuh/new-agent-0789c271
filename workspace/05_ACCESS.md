# Step 5 of 5 — Access

## User Access

### Authorized Teams

| Team               | Access Level | Members (approx) |
|--------------------|-------------|-------------------|
| Product Engineering | read-write | backend engineers, tech leads, founders |
| Platform / DevOps | read-write | infra engineers, cloud architects |

### Restricted From

| Team / Role          | Reason                          |
|----------------------|---------------------------------|
| low_level_codegen | This agent is intentionally scoped to architecture guidance, not code implementation. |
| unreviewed_production_changes | Final production changes must be approved through normal engineering review. |

## HiTL Approvers

| Skill                | Action                         | Approver             | Fallback Approver    |
|----------------------|--------------------------------|----------------------|----------------------|
| intake-clarification | Missing critical constraint follow-up | requesting user or workspace owner | Proceed with explicit assumptions only if the request is non-critical |
| architecture-synthesis | Recommendation selection | tech lead or architect | Present conservative baseline and alternatives |
| weekly_optimization | Advisory suggestions | workspace owner | Skip optimization if context is stale |

## Model Configuration

| Field                | Value                          |
|----------------------|--------------------------------|
| **Primary Model**    | gpt-4.1   |
| **Fallback Model**   | gpt-4.1-mini  |

## Token Budget

| Field                  | Value                  |
|------------------------|------------------------|
| **Monthly Budget**     | 500000 tokens |
| **Alert Threshold**    | 400000 tokens |
| **Auto-Pause on Limit**| Yes |

## Security & Permissions

| Permission                         | Allowed    |
|------------------------------------|------------|
| read_github_repo | ✅ |
| write_github_pr_comment | ✅ |
| read_notion_docs | ✅ |
| write_notion_docs | ✅ |
| query_cloud_pricing | ✅ |
| send_slack_messages | ✅ |
| persist_request_memory | ✅ |
