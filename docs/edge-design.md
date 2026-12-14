# Edge security review / Sicherheitsreview

## Design
Internet exposure is out of scope. For a production architecture, terminate TLS at an approved edge with a maintained ModSecurity/OWASP CRS deployment, request body limits, authenticated routes, explicit allowed upstreams, rate limits and logging of event metadata only. Keep the upstream network private. Deploy CRS in detection mode against a representative non-sensitive traffic corpus, review false positives, then enable blocking in a controlled environment. Test request methods, malformed payload handling, size limits, auth rejection and service recovery. Do not introduce bypass exceptions without documented owner, path and expiry.

The optional local CRS overlay is documented in [hardening.md](hardening.md); direct loopback interfaces are outside CRS. The runnable local `/edge-demo` rule blocks methods other than GET/HEAD. It is not a CRS engine and does not defend against general application-layer attacks. Basic Auth uses a public lab password and is unsuitable for real accounts. h2c and HTTP are loopback-only. mTLS uses short-lived synthetic certificates. No production edge policy has been evaluated.

## Acceptance and rollback
- Test deny/allow cases and protected routes using tests/advanced.sh.
- Test client certificate requirements with tests/mtls.sh.
- Review dependency scan output, do not treat report-only scanning as a release gate.
- For real deployments, require a security reviewer, certificate management and a tested rollback; revert the dedicated feature commit or restore the last validated config. Do not automatically publish or merge.
