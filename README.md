# 🏗️ AutoSys Architect

AI system design and optimization agent that generates realistic architectures, asks smart clarification questions, compares tradeoffs, estimates cost, and adapts as constraints change.

## Quick Start

```bash
git clone git@github.com:${GITHUB_OWNER}/autosys-architect.git
cd autosys-architect

# 1. Configure
cp .env.example .env
# Edit .env with your credentials (see "Required Environment Variables" below)

# 2. One-shot setup: validates env, installs deps, provisions DB, registers cron
chmod +x setup.sh
./setup.sh
```

## Manual Setup (if you prefer step-by-step)

```bash
cp .env.example .env             # then edit it
set -a; source .env; set +a       # load vars into the current shell
bash check-environment.sh         # verify everything required is set
bash install-dependencies.sh      # pip install psycopg2-binary, pyyaml
python3 scripts/data_writer.py provision   # create tables in your schema
openclaw cron add --file cron/weekly-optimization.json
```

## Running

```bash
bash test-workflow.sh             # run every skill in order locally (smoke test)
openclaw cron run --name weekly-optimization    # trigger manually
openclaw cron list                # see registered jobs
openclaw cron runs                # see run history
```

## Required Environment Variables

| Variable | Description |
|----------|-------------|
| `ORG_ID` | Organization ID |
| `AGENT_ID` | Agent ID |
| `GITHUB_TOKEN` | GitHub token |
| `CLOUD_API_KEY` | Cloud API key |
| `CLOUD_API_BASE_URL` | Cloud API base URL |
| `NOTION_TOKEN` | Notion token |
| `NOTION_DATABASE_ID` | Notion database ID |

## Skills

| Skill | Mode | Description |
|-------|------|-------------|
| `data-writer` | Auto | Provision, write, and query the agent database schema via scripts/data_writer.py. Use for all PostgreSQL operations and any result-table persistence. |
| `result-query` | User-invocable | Read stored records from the agent result tables for inspection and follow-up questions. |
| `github-action` | User-invocable | Git branch + PR workflow for syncing agent changes to GitHub. Creates feature branches, commits changes, and opens pull requests against main. NEVER pushes to main directly. MANDATORY for every agent. |
| `intake-clarification` | User-invocable | Normalize the incoming architecture request, detect missing constraints, and ask only the questions that materially change the design. |
| `repo-context-analysis` | Auto | Read GitHub repo or PR context and extract architecture-relevant signals such as stack, deployment, constraints, and change scope. |
| `architecture-synthesis` | Auto | Produce a practical baseline architecture and at least one realistic alternative when tradeoffs matter. |
| `tradeoff-analysis` | Auto | Compare candidate architectures across cost, latency, reliability, and operational complexity, then rank the best option. |
| `cost-estimation` | Auto | Estimate monthly cloud cost ranges for a chosen architecture and explain the main cost drivers and savings levers. |
| `diagram-generation` | Auto | Generate Mermaid diagram source for the recommended architecture and optional render metadata for review. |

## Scheduled Jobs

| Job Name | Schedule | Notes |
|----------|----------|-------|
| `weekly-optimization` | `0 15 * * 1` | Timezone: UTC |


## Architecture

- **Runtime**: OpenClaw AI agent framework
- **Data Layer**: PostgreSQL via `scripts/data_writer.py`
- **Scheduling**: OpenClaw cron
- **Schema**: `org_{org_id}_a_autosys_architect`

## Directory Structure

```
autosys-architect/
├── README.md
├── openclaw.json
├── result-schema.yml
├── env-manifest.yml
├── .env.example
├── requirements.txt
├── .gitignore
├── check-environment.sh
├── install-dependencies.sh
├── test-workflow.sh
├── cron/
├── workflows/
├── scripts/
│   ├── data_writer.py
│   └── github_action.py
├── skills/
└── workspace/
    ├── SOUL.md
    ├── 01_IDENTITY.md
    ├── 02_RULES.md
    ├── 03_SKILLS.md
    ├── 04_TRIGGERS.md
    ├── 05_ACCESS.md
    ├── 06_WORKFLOW.md
    └── 07_REVIEW.md
```
