#!/usr/bin/env bash
set -euo pipefail
base="${OMEGA_URL:-http://127.0.0.1:8080}"
curl --fail --silent --show-error --retry 8 --retry-connrefused "$base/healthz" | grep -Fx ok
curl -fsS "$base/api/health" | python3 -c 'import json,sys; d=json.load(sys.stdin); assert d["status"]=="ok" and d["node"]'
curl -fsSI "$base/" | grep -i '^x-content-type-options: nosniff'
test "$(curl -s -o /dev/null -w '%{http_code}' "$base/metrics")" = 403
test "$(curl -s -o /dev/null -w '%{http_code}' "$base/api/missing")" = 404
curl -fsS "$base/public-demo" | grep -F 'public synthetic demo'
curl -fsS "$base/" | grep -F 'Omega Proxy Studio'
echo "HTTP smoke checks passed"
