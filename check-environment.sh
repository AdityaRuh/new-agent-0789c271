#!/usr/bin/env bash
# Check required environment variables are set.
set -euo pipefail

missing=0
if [ -z "${ORG_ID:-}" ]; then echo "MISSING: ORG_ID"; missing=$((missing+1)); fi
if [ -z "${AGENT_ID:-}" ]; then echo "MISSING: AGENT_ID"; missing=$((missing+1)); fi
if [ -z "${GITHUB_TOKEN:-}" ]; then echo "MISSING: GITHUB_TOKEN"; missing=$((missing+1)); fi
if [ -z "${CLOUD_API_KEY:-}" ]; then echo "MISSING: CLOUD_API_KEY"; missing=$((missing+1)); fi
if [ -z "${CLOUD_API_BASE_URL:-}" ]; then echo "MISSING: CLOUD_API_BASE_URL"; missing=$((missing+1)); fi
if [ -z "${NOTION_TOKEN:-}" ]; then echo "MISSING: NOTION_TOKEN"; missing=$((missing+1)); fi
if [ -z "${NOTION_DATABASE_ID:-}" ]; then echo "MISSING: NOTION_DATABASE_ID"; missing=$((missing+1)); fi

if [ $missing -gt 0 ]; then
    echo "$missing required env var(s) missing"
    exit 1
fi
echo "OK: all required env vars set"
