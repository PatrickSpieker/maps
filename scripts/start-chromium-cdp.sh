#!/usr/bin/env bash
set -euo pipefail

PROFILE=/tmp/chrome-profile
LOG=/tmp/chromium-cdp.log
mkdir -p "$PROFILE"

if curl -sf http://localhost:9222/json/version >/dev/null 2>&1; then
  echo "chromium CDP already up"
  exit 0
fi

setsid nohup chromium \
  --headless=new \
  --remote-debugging-port=9222 \
  --remote-debugging-address=0.0.0.0 \
  --user-data-dir="$PROFILE" \
  --no-first-run \
  --no-default-browser-check \
  --disable-features=Translate \
  >"$LOG" 2>&1 </dev/null &
disown

for _ in $(seq 1 20); do
  if curl -sf http://localhost:9222/json/version >/dev/null; then
    echo "chromium CDP ready on :9222"
    exit 0
  fi
  sleep 0.5
done

echo "chromium CDP did not come up; see $LOG" >&2
tail -n 40 "$LOG" >&2 || true
exit 1
