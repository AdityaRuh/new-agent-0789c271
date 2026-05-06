#!/usr/bin/env bash
# Auto-generated script for cost-estimation
# DO NOT MODIFY — this script is executed verbatim by the OpenClaw agent
set -euo pipefail

SKILL_ID="cost-estimation"
export SKILL_ID
PROJECT_ROOT="${PROJECT_ROOT:-$(cd "$(dirname "$0")/../../.." && pwd)}"
export PROJECT_ROOT

# ── Environment validation ────────────────────────────────────────────────────
: "${CLOUD_API_KEY:?ERROR: CLOUD_API_KEY not set}"
: "${CLOUD_API_BASE_URL:?ERROR: CLOUD_API_BASE_URL not set}"

# ── File paths ────────────────────────────────────────────────────────────────
INPUT_FILE="/tmp/cost-estimation-${RUN_ID}.json"
OUTPUT_FILE="/tmp/cost-estimation-${RUN_ID}.json"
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
out.write_text(json.dumps({'currency': 'USD', 'low_monthly': payload.get('low_monthly', 0), 'high_monthly': payload.get('high_monthly', 0), 'drivers': payload.get('drivers') or [], 'optimization_notes': payload.get('optimization_notes') or ''}, indent=2))
PY

# ── Output validation ─────────────────────────────────────────────────────────
[ -s "${OUTPUT_FILE}" ] || { echo "ERROR: output empty: ${OUTPUT_FILE}" >&2; exit 1; }

echo "OK: cost-estimation complete"
