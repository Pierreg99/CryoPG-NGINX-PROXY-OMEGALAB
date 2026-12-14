# OmegaLab Masterclass — English

Start the local Compose lab with make up first. Each lesson has a practical task; record actual output, not assumed results.

## 1. Reverse Proxy
Route /api/health to two upstreams; inspect the JSON response.

```text
make up
```

## 2. Security
Check response headers; study TLS example and do not expose HTTP.

```text
curl -I http://127.0.0.1:8080/
```

## 3. Load balancing
Repeat requests and inspect node names; stop one backend for a failover exercise.

```text
curl -fsS http://127.0.0.1:8080/api/health
```

## 4. Containers and Kubernetes
Inspect isolated backend network; use Kubernetes manifests on a disposable cluster.

```text
docker compose config -q
```

## 5. API gateway
Observe the 404 and path rewriting; local authentication and gRPC exercises are described in advanced.md.

```text
curl -i http://127.0.0.1:8080/api/missing
```

## 6. Performance
Measure sequential local requests; compare results without claiming production capacity.

```text
python3 tools/benchmark.py
```

## 7. Observability
Inspect JSON access logs; query stub_status inside the proxy container.

```text
docker compose logs proxy
```

## 8. Studio
Open in a browser; generate a configuration snippet and inspect health.

```text
http://127.0.0.1:8080/
```

## 9. AI-assisted engineering
Review deterministic findings; these are not an LLM inference or a full audit.

```text
python3 -m omega audit nginx/nginx.conf
```

## 10. Automation
Generate a validated snippet, review it and use nginx -t before reload.

```text
python3 -m omega generate backend-a 8080
```

## 11. DevSecOps
Run tests, then make validate and make test; review CI evidence.

```text
make unit
```

## 12. Masterclass
Clean up the lab and document observed results and unresolved risks.

```text
make down
```

## Advanced exercises
See [advanced lab](advanced.md), [edge design](edge-design.md). The browser, mTLS, protocols, monitoring and cluster tests are separate gates; report actual results.
