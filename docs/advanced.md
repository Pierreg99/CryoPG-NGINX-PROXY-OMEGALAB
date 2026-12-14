# Advanced lab / Erweitertes Labor

Run `make up` (generates disposable local basic-auth credentials), then `make advanced`. The basic authentication password is a public demonstration value; never expose or reuse it. WebSocket /ws and h2c gRPC /omega.Echo/Ping are local demos. The edge method allowlist is **not a full WAF**. For production use a reviewed OWASP CRS/ModSecurity or equivalent layer and tune it against legitimate traffic. Never trust arbitrary forwarded headers.

`make tls` generates a two-day CA and certificates under ignored local/, validates a client certificate and rejects anonymous requests. Delete local/certs and local/tls-conf after use. This is not a trusted production PKI.

Monitoring: `docker compose -f compose.yaml -f compose.monitoring.yaml up -d`; Prometheus on loopback 9090, Grafana on loopback 3000 (admin / omega-local-demo). No public deployment. Run `bash tests/monitoring.sh`. Exporter shares proxy network namespace; do not expose port 9113. Cleanup with all enabled compose files. For basic auth credentials and Grafana, use the public lab password only inside a trusted local machine. Metrics are stub-status counters only; no request payloads.

Kubernetes: `bash tests/kubernetes.sh` creates and deletes a dedicated **local** kind cluster named omega-ci-<timestamp>-<random>. Do not run against production. The Kubernetes deployment is a basic proxy example, not feature parity with Compose.

Image locking: `bash scripts/resolve-images.sh` resolves immutable digests to ignored local/images.env; review the registry output and use `docker compose --env-file local/images.env ...`. The observed local lab lock is committed at config/images.lab.env: use it with --env-file for reproducibility. It is not a production release lock; see security-evidence.md.

DE: Alle Beispiele sind lokale Übungen. Kein öffentlicher Betrieb, keine produktiven Zugangsdaten, keine Freigabe ohne zusätzliche Härtung. Der Browser-Test prüft grundlegende Bedienung und Labels, keine vollständige Barrierefreiheit.
