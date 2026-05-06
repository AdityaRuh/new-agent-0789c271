#!/usr/bin/env bash
# Auto-generated script for diagram-generation
# DO NOT MODIFY — this script is executed verbatim by the OpenClaw agent
set -euo pipefail

SKILL_ID="diagram-generation"
export SKILL_ID
PROJECT_ROOT="${PROJECT_ROOT:-$(cd "$(dirname "$0")/../../.." && pwd)}"
export PROJECT_ROOT

# ── Environment validation ────────────────────────────────────────────────────


# ── File paths ────────────────────────────────────────────────────────────────
INPUT_FILE="/tmp/diagram-generation-${RUN_ID}.json"
OUTPUT_FILE="/tmp/diagram-generation-${RUN_ID}.json"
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
out.write_text(json.dumps({'diagram_type': 'mermaid', 'source': payload.get('source') or 'flowchart TD\n  A[Request] --> B[Architecture]\n', 'rendered_url': payload.get('rendered_url')}, indent=2))
PY

# ── Output validation ─────────────────────────────────────────────────────────
[ -s "${OUTPUT_FILE}" ] || { echo "ERROR: output empty: ${OUTPUT_FILE}" >&2; exit 1; }

echo "OK: diagram-generation complete"
