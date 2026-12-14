#!/usr/bin/env bash
# Report all findings; fail closed on scanner errors or critical findings.
set -euo pipefail
mkdir -p local/security
while IFS='=' read -r name image; do
  [[ "$name" =~ ^OMEGA_[A-Z_]+_IMAGE$ && "$image" =~ @sha256:[0-9a-f]{64}$ ]]
  docker run --rm -v "$PWD/local/security:/reports" aquasec/trivy:0.61.1 image --format json --output "/reports/$name.json" --severity HIGH,CRITICAL --exit-code 0 "$image"
done < local/images.env
# Scan the application image as well as the five upstream images.
python_ref=$(sed -n 's/^OMEGA_PYTHON_IMAGE=//p' local/images.env)
[[ "$python_ref" =~ @sha256:[0-9a-f]{64}$ ]]
docker build --build-arg "PYTHON_IMAGE=$python_ref" -t omega-protocols:security-ci ./protocols
docker save omega-protocols:security-ci -o local/security/protocols.tar
docker run --rm -v "$PWD/local/security:/reports" aquasec/trivy:0.61.1 image --input /reports/protocols.tar --format json --output /reports/protocols.json --severity HIGH,CRITICAL --exit-code 0
rm local/security/protocols.tar
python3 scripts/security-gate.py local/security
