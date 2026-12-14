#!/usr/bin/env bash
set -euo pipefail
for i in {1..30}; do
  if curl -fsSG http://127.0.0.1:9090/api/v1/query --data-urlencode 'query=omega_nginx_up' | python3 -c 'import json,sys; d=json.load(sys.stdin); assert any(x["value"][1]=="1" for x in d["data"]["result"])'; then break; fi
  if [[ "$i" = 30 ]]; then exit 1; fi
  sleep 2
done
curl -fsS --retry 20 --retry-connrefused -u admin:omega-local-demo http://127.0.0.1:3000/api/dashboards/uid/omega-lab | python3 -c 'import json,sys; assert len(json.load(sys.stdin)["dashboard"]["panels"])==3'
