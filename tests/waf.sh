#!/usr/bin/env bash
# Synthetic requests against the isolated local lab only.
set -euo pipefail
url=http://127.0.0.1:8081
for i in {1..30}; do
  if curl -fsS "$url/healthz" | grep -Fx ok; then break; fi
  if [[ "$i" = 30 ]]; then exit 1; fi
  sleep 2
done
code(){ curl -sS -o /dev/null -w '%{http_code}' "$@"; }
test "$(code "$url/api/health")" = 200
test "$(code -G --data-urlencode 'q=ordinary search' "$url/api/health")" = 200
test "$(code -G --data-urlencode 'q=<script>alert(1)</script>' "$url/api/health")" = 403
test "$(code "$url/protected")" = 401
echo "CRS local allow/block smoke checks passed"
