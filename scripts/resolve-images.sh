#!/usr/bin/env bash
# Resolve immutable registry references to a local lock. No secrets; review before committing.
set -euo pipefail
mkdir -p local
tmp=$(mktemp local/images.XXXXXX)
trap 'rm -f "$tmp"' EXIT
for spec in 'OMEGA_NGINX_IMAGE nginx:stable-alpine' 'OMEGA_PYTHON_IMAGE python:3.12-slim' 'OMEGA_PROMETHEUS_IMAGE prom/prometheus:v3.17.0' 'OMEGA_GRAFANA_IMAGE grafana/grafana:13.4.0' 'OMEGA_WAF_IMAGE owasp/modsecurity-crs:4.25.2-nginx-alpine-202612130112-lts'; do
  read -r key image <<< "$spec"
  digest=$(docker buildx imagetools inspect "$image" | awk '/^Digest:/ && !found {print $2; found=1}')
  [[ "$digest" =~ ^sha256:[0-9a-f]{64}$ ]]
  printf '%s=%s@%s\n' "$key" "$image" "$digest" >> "$tmp"
done
mv "$tmp" local/images.env
cat local/images.env
