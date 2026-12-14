#!/usr/bin/env bash
set -euo pipefail
base=http://127.0.0.1:8080
code(){ curl -sS -o /dev/null -w '%{http_code}' "$@"; }
test "$(code "$base/protected")" = 401
test "$(code -u omega:wrong "$base/protected")" = 401
test "$(code -u omega:omega-local-demo "$base/protected")" = 200
test "$(code -X POST "$base/edge-demo")" = 403
test "$(code "$base/edge-demo")" = 200
docker compose cp tests/protocols.py protocols:/tmp/protocols.py
docker compose exec -T protocols python /tmp/protocols.py
docker compose stop backend-a
trap 'docker compose start backend-a' EXIT
for i in 1 2 3; do curl -fsS "$base/api/health" | grep -F '"status":"ok"'; done
docker compose start backend-a
trap - EXIT
python3 tools/benchmark.py
