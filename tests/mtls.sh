#!/usr/bin/env bash
set -euo pipefail
url=https://localhost:8443/healthz
ca=local/certs/ca.crt
# Missing client cert must fail (TLS failure or HTTP 4xx).
if curl --fail --silent --cacert "$ca" "$url"; then
  echo "unexpected anonymous success" >&2; exit 1
fi
curl --fail --silent --show-error --cacert "$ca" --cert local/certs/client.crt --key local/certs/client.key "$url" | grep -Fx mtls-ok
