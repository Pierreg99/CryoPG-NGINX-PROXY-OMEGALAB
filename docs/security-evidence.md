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
