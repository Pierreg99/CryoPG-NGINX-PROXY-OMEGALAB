# Security / Sicherheit
Local lab only; HTTP is intentionally bound to loopback. Do not expose directly to the Internet. Terminate TLS at a controlled edge, restrict the network, pin and scan images, authenticate private endpoints, and review trusted proxy handling before deployment. Never commit certificates, keys or tokens. The UI generates text only. Report vulnerabilities privately to the maintainer using GitHub private reporting if enabled; do not post secrets in issues.

Das Labor ist kein produktionsreifes Gateway. Keine öffentliche Freigabe ohne TLS, Authentifizierung, Netzwerkregeln, getestete Härtung und Freigabe.
