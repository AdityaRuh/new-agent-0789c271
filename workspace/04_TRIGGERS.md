# Step 4 of 5 — Triggers

## Active Triggers

### trigger-user-input — Design a system for X or similar architecture requests.

| Field       | Value                              |
|-------------|------------------------------------|
| **Type**    | user_input                     |
| **Status**  | enabled                   |
| **Channel** | web/slack/cli/github |

**Sample User Queries This Trigger Handles:**

- "Design system for X"
- "What architecture should we use for this product?"

---

### trigger-requirement-change — Re-evaluate active designs when scale, budget, latency, or reliability changes.

| Field       | Value                              |
|-------------|------------------------------------|
| **Type**    | requirement_change                     |
| **Status**  | enabled                   |
| **Channel** | web/slack/cli/github |

**Sample User Queries This Trigger Handles:**

- "Scale from 1k to 1M users"
- "We need lower latency"

---

### trigger-repo-analysis — Inspect repo or PR context when GitHub signals change.

| Field       | Value                              |
|-------------|------------------------------------|
| **Type**    | repo_analysis                     |
| **Status**  | enabled                   |
| **Channel** | github |

**Sample User Queries This Trigger Handles:**

- "Review this repo's architecture"
- "Suggest improvements from this PR"

---

### trigger-weekly — Weekly optimization suggestions on Monday at 15:00 UTC.

| Field       | Value                              |
|-------------|------------------------------------|
| **Type**    | schedule                     |
| **Status**  | enabled                   |
| **Channel** | web |
| **Frequency**   | Every Monday at 15:00 UTC                       |
| **Cron**        | `0 15 * * 1`                        |

