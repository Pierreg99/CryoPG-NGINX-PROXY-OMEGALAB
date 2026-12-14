# Operations / Betrieb

- Validate: `docker compose config -q`; `docker compose exec -T proxy nginx -t`.
- Metrics: `docker compose exec -T proxy wget -qO- http://127.0.0.1:8080/metrics`. The external path is intentionally denied. For Prometheus, add an authenticated/restricted exporter as a sidecar and configure a scrape job. See the optional monitoring stack in docs/advanced.md.
- Failover experiment: stop backend-a, call /api/health, restart backend-a. Confirm results; do not assume DNS refresh after container replacement.
- Kubernetes: on a disposable cluster run `kubectl apply -f k8s/lab.yaml`, wait for deployments, then `kubectl -n omega-lab port-forward svc/omega-proxy 8080:8080`. Request /api/ for backend HTML. This is a separate minimal demo, not feature parity with Compose. Cleanup: `kubectl delete -f k8s/lab.yaml`.
- WebSocket needs a dedicated route with HTTP/1.1 and validated Upgrade/Connection headers; gRPC needs HTTP/2 and grpc_pass. Runnable local WebSocket and gRPC services are included; see docs/advanced.md.
- Production gates: TLS and identity, WAF policy, secrets, non-root images, digest pins, scans, network policies, resilience, trusted forwarding, rollback and monitoring. Do not copy lab defaults into production.
- No automated production deploy; CI validates the local lab only.
