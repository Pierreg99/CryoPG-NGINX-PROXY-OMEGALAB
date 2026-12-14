#!/usr/bin/env bash
set -euo pipefail
name="omega-ci-$(date +%s)-$(od -An -N2 -tu2 /dev/urandom | tr -d ' ')"
kind create cluster --name "$name" --wait 120s
trap 'kind delete cluster --name "$name"' EXIT
kubectl apply --dry-run=server -f <(sed -n '1,/^---$/p' k8s/lab.yaml | head -n -1)
kubectl apply -f k8s/lab.yaml
kubectl apply --dry-run=server -f k8s/lab.yaml
kubectl -n omega-lab rollout status deploy/omega-backend --timeout=120s
kubectl -n omega-lab rollout status deploy/omega-proxy --timeout=120s
kubectl -n omega-lab port-forward svc/omega-proxy 18080:8080 >/tmp/omega-kube-port.log 2>&1 &
pid=$!
trap 'kill "$pid" 2>/dev/null || true; kind delete cluster --name "$name"' EXIT
curl -fsS --retry 12 --retry-connrefused http://127.0.0.1:18080/healthz | grep -Fx ok
curl -fsS http://127.0.0.1:18080/api/ | grep -i 'nginx'
