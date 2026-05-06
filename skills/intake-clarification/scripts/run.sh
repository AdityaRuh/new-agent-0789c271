#!/usr/bin/env bash
# Auto-generated script for intake-clarification
# DO NOT MODIFY — this script is executed verbatim by the OpenClaw agent
set -euo pipefail

SKILL_ID="intake-clarification"
export SKILL_ID
PROJECT_ROOT="${PROJECT_ROOT:-$(cd "$(dirname "$0")/../../.." && pwd)}"
export PROJECT_ROOT

# ── Environment validation ────────────────────────────────────────────────────


# ── File paths ────────────────────────────────────────────────────────────────
INPUT_FILE="/tmp/request_${RUN_ID}.json"
OUTPUT_FILE="/tmp/intake-clarification_${RUN_ID}.json"
export INPUT_FILE OUTPUT_FILE

# ── Input validation ──────────────────────────────────────────────────────────
[ -s "${INPUT_FILE}" ] || { echo "ERROR: input missing: ${INPUT_FILE}" >&2; exit 1; }

# ── Main logic ────────────────────────────────────────────────────────────────
python3 - <<'PY'
import hashlib, json, os
from pathlib import Path
inp = Path(os.environ['INPUT_FILE'])
out = Path(os.environ['OUTPUT_FILE'])
payload = json.loads(inp.read_text()) if inp.exists() else {}
user_id = str(payload.get('user_id') or 'unknown-user')
project_name = str(payload.get('project_name') or 'unknown-project')
prompt = str(payload.get('prompt') or payload.get('message') or '')
request_id = str(payload.get('request_id') or ('req-' + hashlib.sha1((user_id+project_name+prompt).encode()).hexdigest()[:12]))
scale = payload.get('scale') or payload.get('traffic') or ''
latency = payload.get('latency_target') or payload.get('latency') or ''
budget = payload.get('budget_range') or payload.get('budget') or ''
deployment = payload.get('deployment_environment') or payload.get('deployment') or ''
goals = payload.get('goals') or payload.get('product_goals') or []
if isinstance(goals, str): goals = [goals]
missing = []
if not goals and not prompt: missing.append('goal')
if not scale: missing.append('scale')
if not latency: missing.append('latency')
if not budget: missing.append('budget')
if not deployment: missing.append('deployment')
questions = {
  'goal': 'What is the primary product or system goal we should optimize for?',
  'scale': 'What traffic, throughput, or growth range should the design handle?',
  'latency': 'What latency or responsiveness target matters most?',
  'budget': 'What monthly infra budget range or cost ceiling should I respect?',
  'deployment': 'Where does this need to run today or eventually (cloud, region, on-prem, hybrid)?'
}
status = 'needs_clarification' if missing else 'ready_for_synthesis'
result = {
  'request_id': request_id,
  'user_id': user_id,
  'project_name': project_name,
  'status': status,
  'ready_for_synthesis': status == 'ready_for_synthesis',
  'canonical_brief': {'goals': goals, 'scale': scale, 'latency_target': latency, 'budget_range': budget, 'deployment_environment': deployment, 'constraints': payload.get('constraints') or {}},
  'assumptions': payload.get('assumptions') or [],
  'missing_fields': missing,
  'clarification_questions': [questions[m] for m in missing if m in questions],
  'summary': prompt[:280]
}
out.write_text(json.dumps(result, indent=2, ensure_ascii=False))
PY
python3 "${PROJECT_ROOT}/scripts/data_writer.py" write --table result_design_requests --conflict request_id --run-id "${RUN_ID}" --records "$(cat \"$OUTPUT_FILE\")"

# ── Output validation ─────────────────────────────────────────────────────────
[ -s "${OUTPUT_FILE}" ] || { echo "ERROR: output empty: ${OUTPUT_FILE}" >&2; exit 1; }

echo "OK: intake-clarification complete"
