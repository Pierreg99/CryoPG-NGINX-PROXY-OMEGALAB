# Hardening / Härtung

Baseline CI [49395528514](https://github.com/Pierreg99/CryoPG-NGINX-PROXY-OMEGALAB/actions/runs/49395528514) completed successfully, including mTLS, monitoring, browser and Kubernetes. The former scan was report-only, not a production security pass.

Remediation candidates: Prometheus 3.17.0 and Grafana 13.4.0 replace 3.5.0 and 12.1.1; vendor releases: https://prometheus.io/download/ and https://grafana.com/grafana/download. Re-scan all five upstream images plus built protocols; critical findings cause CI failure. High findings still require triage. The previous lab lock is historical evidence, not the current approved lock. The security workflow preserves new resolved digests and JSON reports. No automatic release.

Local WAF: `make up`, then `docker compose -f compose.yaml -f compose.waf.yaml up -d`; `bash tests/waf.sh`. Uses official ModSecurity/OWASP CRS image, blocking PL1 and inbound score 5. Port 8081 is bound to loopback. Original 8080/8082 remain direct local lab interfaces, **not protected by CRS**; never expose them. No production ingress, no WAF bypass claims, no broad efficacy claim from one synthetic smoke case. Audit logging disabled for synthetic lab privacy; real deployments require reviewed logging and redaction. Source: https://github.com/coreruleset/modsecurity-crs-docker.

DE: Keine automatische Freigabe. Kritische Befunde blockieren den Sicherheitsjob. WAF nur im lokalen Labor; produktive Zertifikate, Identität, Netzwerkregeln, Logging und unabhängige Prüfung bleiben erforderlich.
