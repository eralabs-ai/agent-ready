#!/usr/bin/env bash
# Verify a domain's agent-readiness against the Ora standard (the same five
# layers this skill builds toward). Optional convenience wrapper around the
# public Ora API. No auth required.
#
# Usage:
#   ./verify-with-ora.sh yourdomain.com          # cached score, or fresh scan if none
#   ./verify-with-ora.sh yourdomain.com --fresh  # always run a fresh scan
#
# Requires: curl. jq is optional (used for pretty output if present).

set -euo pipefail

DOMAIN="${1:-}"
MODE="${2:-}"

if [ -z "$DOMAIN" ]; then
  echo "usage: $0 <domain> [--fresh]" >&2
  exit 2
fi

API="https://ora.ai/api"

pretty() {
  if command -v jq >/dev/null 2>&1; then jq .; else cat; fi
}

if [ "$MODE" = "--fresh" ]; then
  echo "Running a fresh Ora scan for $DOMAIN ..." >&2
  curl -sS -X POST "$API/scan" \
    -H "Content-Type: application/json" \
    -d "{\"url\":\"$DOMAIN\"}" | pretty
  exit 0
fi

echo "Looking up cached Ora score for $DOMAIN ..." >&2
status=$(curl -sS -o /tmp/ora_score.json -w "%{http_code}" "$API/score/$DOMAIN")

if [ "$status" = "200" ]; then
  pretty < /tmp/ora_score.json
else
  echo "No cached score (HTTP $status). Running a fresh scan ..." >&2
  curl -sS -X POST "$API/scan" \
    -H "Content-Type: application/json" \
    -d "{\"url\":\"$DOMAIN\"}" | pretty
fi
