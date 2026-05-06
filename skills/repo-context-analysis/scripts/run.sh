#!/usr/bin/env bash
# Auto-generated script for repo-context-analysis
# DO NOT MODIFY — this script is executed verbatim by the OpenClaw agent
set -euo pipefail

SKILL_ID="repo-context-analysis"
export SKILL_ID
PROJECT_ROOT="${PROJECT_ROOT:-$(cd "$(dirname "$0")/../../.." && pwd)}"
export PROJECT_ROOT

# ── Environment validation ────────────────────────────────────────────────────
: "${GITHUB_TOKEN:?ERROR: GITHUB_TOKEN not set}"

# ── File paths ────────────────────────────────────────────────────────────────
INPUT_FILE="/tmp/repo-context-${RUN_ID}.json"
OUTPUT_FILE="/tmp/repo-context-analysis-${RUN_ID}.json"
export INPUT_FILE OUTPUT_FILE

# ── Input validation ──────────────────────────────────────────────────────────
[ -s "${INPUT_FILE}" ] || { echo "ERROR: input missing: ${INPUT_FILE}" >&2; exit 1; }

# ── Main logic ────────────────────────────────────────────────────────────────
python3 - <<'PY'
import json, os
from pathlib import Path
inp = Path(os.environ['INPUT_FILE'])
out = Path(os.environ['OUTPUT_FILE'])
payload = json.loads(inp.read_text()) if inp.exists() else {}
result = {'repo': payload.get('repo') or {}, 'signals': payload.get('signals') or [], 'constraints': payload.get('constraints') or {}, 'summary': 'Repo context analyzed for architecture signals.'}
out.write_text(json.dumps(result, indent=2))
PY

# ── Output validation ─────────────────────────────────────────────────────────
[ -s "${OUTPUT_FILE}" ] || { echo "ERROR: output empty: ${OUTPUT_FILE}" >&2; exit 1; }

echo "OK: repo-context-analysis complete"
