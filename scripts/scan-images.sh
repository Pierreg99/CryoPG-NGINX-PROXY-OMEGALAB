#!/usr/bin/env bash
# Report all findings; fail closed on scanner errors or critical findings.
set -euo pipefail
mkdir -p local/security
status=0
while IFS='=' read -r name image; do
  [[ "$name" =~ ^OMEGA_[A-Z_]+_IMAGE$ && "$image" =~ @sha256:[0-9a-f]{64}$ ]]
  docker run --rm -v "$PWD/local/security:/reports" aquasec/trivy:0.61.1 image --format json --output "/reports/$name.json" --severity HIGH,CRITICAL --exit-code 0 "$image"
done < local/images.env
# Scan the application image as well as the five upstream images.
docker compose --env-file local/images.env build protocols
image_id=$(docker compose --env-file local/images.env images -q protocols | head -n 1)
# Compose images lists running containers; use the built Compose tag if none exist.
if [[ -z "$image_id" ]]; then image_id=$(docker image inspect "$(docker compose --env-file local/images.env config --images | grep -- '-protocols$' | head -n 1)" --format '{{.Id}}'); fi
docker save "$image_id" -o local/security/protocols.tar
docker run --rm -v "$PWD/local/security:/reports" aquasec/trivy:0.61.1 image --input /reports/protocols.tar --format json --output /reports/protocols.json --severity HIGH,CRITICAL --exit-code 0
rm local/security/protocols.tar
python3 scripts/security-gate.py local/security
