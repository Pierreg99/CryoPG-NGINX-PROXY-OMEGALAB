# Security evidence / Sicherheitsnachweise

## Observed CI run
[Run 49395034711](https://github.com/Pierreg99/CryoPG-NGINX-PROXY-OMEGALAB/actions/runs/49395034711), revision 95a24369a52ce3a6bc39ca58e002377720de1218:
- Python, JavaScript syntax, Compose, NGINX, HTTP smoke and advanced protocol/failover tests passed.
- Sequential loopback benchmark: n=20, median 0.33 ms, max 5.72 ms. Not a throughput or production capacity claim.
- Browser installation failed because the runner selected Ubuntu 26.04, unsupported by the pinned Playwright version.
- Kind cluster name was invalid. Both test infrastructure issues corrected in d0bb5b8b5572ad04b795f83075bd47c1e4c36d5a.
- Trivy scan completed in report-only mode and reported HIGH and CRITICAL findings. A successful scan execution is not a vulnerability-free result. See the job log for component-specific findings; assess false positives and exposure before choosing updates.

The four registry references emitted by the scan are retained in config/images.lab.env for reproduction of the local test environment. They are NOT approved release images. No production deploy, no full CRS deployment, no external AI provider and no independent security audit. Production release remains blocked until vulnerable dependencies are remediated and a security gate with an appropriate severity policy passes.

DE: Die CI hat kritische Befunde gemeldet. Die festgehaltenen Digests dienen ausschließlich der Reproduzierbarkeit. Keine Freigabe für Produktion.

## Follow-up hardening
Baseline run 49395528514 additionally confirmed mTLS, monitoring, browser and Kubernetes. See hardening.md for candidate version changes, official CRS overlay and enforced critical-finding gate. Old findings remain open until rescanned; the historic lock is retained for comparison only.

## PR #3 audit — 2026-12-14
[Run 49396428134](https://github.com/Pierreg99/CryoPG-NGINX-PROXY-OMEGALAB/actions/runs/49396428134), artifact 16810357971: NGINX 3 HIGH/0 CRITICAL; Python 56/0; Prometheus 0/0; Grafana 9/0; WAF 69/1; protocols 56/0. Counts are scanner findings, not deduplicated. Prometheus and Grafana upgrades eliminated the previously reported critical findings in these scans.
The remaining critical finding is CVE-2026-6653, libxml2 2.12.7+dfsg+really2.9.14-2.1+deb13u3 in Debian 13.8; artifact reports no fixed version. Debian tracker: https://security-tracker.debian.org/tracker/CVE-2026-6653 . Switch WAF to the official Alpine variant of the same CRS release: https://hub.docker.com/r/owasp/modsecurity-crs/tags/ . This is a remediation candidate until CI confirms the scan and WAF smoke test; no finding suppressed. The gate now prints critical CVE/package details. High findings still need triage. No automatic release.

The PR #3 push workflow 49396418222 passed updated monitoring and mTLS, but failed CRS smoke readiness: the test required the upstream body `ok` at the official image's own /healthz. The official image documents HTTP 200 readiness, not a specific body. Corrected the readiness contract and added a separate upstream JSON check plus status diagnostics. Actual policy verification remains pending until CI passes. Source: https://github.com/coreruleset/modsecurity-crs-docker#container-health-checks .
