<p align="center"><img src="assets/omega.svg" width="120" alt="OmegaLab shield"></p>

# CRYOPG · NGINX PROXY OMEGALAB

**Reverse proxy · Security · Network Engineering · DevSecOps**

[![Quickstart](assets/start.svg)](#quickstart) [![Masterclass](assets/learn.svg)](docs/masterclass-en.md) [![Security](assets/security.svg)](SECURITY.md) [![Roadmap](assets/roadmap.svg)](docs/roadmap.md)

> Experimental local engineering lab. Not production-ready. / Experimentelles lokales Engineering-Labor.

## Quickstart

Prerequisites: Docker with Compose v2, Python 3.10+ and curl.

```bash
make up
curl -fsS http://127.0.0.1:8080/api/health
make unit
make validate
make test
```

Open [Omega Proxy Studio](http://127.0.0.1:8080/). Stop with `docker compose down`.

```mermaid
flowchart LR
  Browser --> Proxy[NGINX :8080]
  Proxy --> A[Backend A]
  Proxy --> B[Backend B]
  Proxy --> Studio[Static Studio]
```

| Area | Entry point |
|---|---|
| Reverse proxy / load balancing | [NGINX config](nginx/nginx.conf) |
| Security | [Security policy](SECURITY.md), [TLS example](examples/tls.conf) |
| Containers | [Compose](compose.yaml), [Kubernetes](k8s/lab.yaml) |
| API / performance | [Examples](docs/operations.md), [benchmark](tools/benchmark.py) |
| Monitoring | [Operations](docs/operations.md) |
| Studio | [Browser app](studio/index.html) |
| Automation / AI-assisted audit | [CLI](omega/__main__.py), [agent profiles](agents/README.md) |
| Tests / CI | [Tests](tests/), [CI](.github/workflows/ci.yml) |
| Education | [English](docs/masterclass-en.md) · [Deutsch](docs/masterclass-de.md) |

## Delivery status

Foundation extended with local protocol, mTLS and monitoring labs; see [advanced labs](docs/advanced.md) and CI for evidence. Kubernetes, TLS and monitoring have dedicated tests; a live AI provider and production readiness require separate approval. Development defaults are tags; a [local lab digest lock](config/images.lab.env) is available. The [security scan evidence](docs/security-evidence.md) includes critical findings; do not deploy to production. See [edge security design](docs/edge-design.md). See the [100-phase roadmap](docs/roadmap.md).

**DE:** Lokaler Proxy mit zwei Backends, Health-Dashboard, CLI und Sicherheitsdefaults. Keine Produktionsfreigabe. Die [deutsche Masterclass](docs/masterclass-de.md) führt durch alle zwölf Bereiche.

## Final hardening / Härtung
[OWASP CRS, version upgrades and strict security gate](docs/hardening.md). No production approval.
