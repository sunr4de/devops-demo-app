#!/usr/bin/env bash
set -euo pipefail

PORT="${APP_PORT:-8000}"

python3 -m venv .venv
source .venv/bin/activate
pip install -q -r requirements.txt

uvicorn app:app --host 127.0.0.1 --port "$PORT" &
SERVER_PID=$!
trap 'kill $SERVER_PID 2>/dev/null || true' EXIT

sleep 2
STATUS=$(curl -sf "http://127.0.0.1:${PORT}/health" | jq -r '.status')

if [[ "$STATUS" != "ok" ]]; then
  echo "Healthcheck failed: got '$STATUS'" >&2
  exit 1
fi

echo "Smoke test passed!"
