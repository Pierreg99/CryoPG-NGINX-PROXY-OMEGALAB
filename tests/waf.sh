#!/usr/bin/env bash
# Synthetic requests against the isolated local lab only.
set -euo pipefail
url=http://127.0.0.1:8081
# The official CRS image owns /healthz; its response body is not the backend's.
for i in {1..30}; do
  if curl -fsS --max-time 3 -o /dev/null "$url/healthz"; then break; fi
  if [[ "$i" = 30 ]]; then echo "CRS health endpoint did not become ready" >&2; exit 1; fi
  sleep 2
done
# Separately verify actual upstream traversal and WAF policy.
code(){ curl -sS --max-time 10 -o /dev/null -w '%{http_code}' "$@"; }
expect(){ local want="$1"; shift; local actual; actual=$(code "$@"); printf 'Expected %s, received %s\n' "$want" "$actual"; [[ "$actual" == "$want" ]]; }
curl -fsS --max-time 10 "$url/api/health" | python3 -c 'import json,sys; d=json.load(sys.stdin); assert d["status"]=="ok" and d["node"]'
expect 200 -G --data-urlencode 'q=ordinary search' "$url/api/health"
expect 403 -G --data-urlencode 'q=<script>alert(1)</script>' "$url/api/health"
expect 401 "$url/protected"
echo "CRS local allow/block smoke checks passed"
