# OmegaLab Masterclass — Deutsch

Starte zuerst das lokale Compose-Labor mit make up. Jede Lektion enthält eine praktische Aufgabe; dokumentiere echte Ausgaben statt Annahmen.

## 1. Reverse Proxy
Route /api/health zu zwei Backends; prüfe die JSON-Antwort.

```text
make up
```

## 2. Sicherheit
Prüfe Header und TLS-Beispiel; HTTP nicht öffentlich freigeben.

```text
curl -I http://127.0.0.1:8080/
```

## 3. Lastverteilung
Wiederhole Anfragen und prüfe Node-Namen; stoppe testweise ein Backend.

```text
curl -fsS http://127.0.0.1:8080/api/health
```

## 4. Container und Kubernetes
Prüfe Backend-Netz; nutze Kubernetes-Manifeste nur im Testcluster.

```text
docker compose config -q
```

## 5. API-Gateway
Beobachte 404 und Pfadumschreibung; lokale Authentifizierung und gRPC-Übungen stehen in advanced.md.

```text
curl -i http://127.0.0.1:8080/api/missing
```

## 6. Performance
Miss lokale Anfragen; daraus keine Produktionskapazität ableiten.

```text
python3 tools/benchmark.py
```

## 7. Beobachtbarkeit
Analysiere JSON-Logs; rufe stub_status im Proxy-Container ab.

```text
docker compose logs proxy
```

## 8. Studio
Im Browser öffnen; Konfiguration erzeugen und Health prüfen.

```text
http://127.0.0.1:8080/
```

## 9. KI-gestützte Entwicklung
Prüfe regelbasierte Hinweise; keine LLM-Inferenz oder vollständige Sicherheitsprüfung.

```text
python3 -m omega audit nginx/nginx.conf
```

## 10. Automatisierung
Erzeuge ein validiertes Snippet, prüfe es und nutze nginx -t vor Reload.

```text
python3 -m omega generate backend-a 8080
```

## 11. DevSecOps
Führe Tests, danach make validate und make test aus; prüfe CI-Nachweise.

```text
make unit
```

## 12. Masterclass
Räume das Labor auf und dokumentiere Ergebnisse und offene Risiken.

```text
make down
```

## Fortgeschrittene Übungen
Siehe [erweitertes Labor](advanced.md), [Edge-Design](edge-design.md). Browser-, mTLS-, Protokoll-, Monitoring- und Cluster-Tests sind separate Prüfschritte; dokumentiere echte Ergebnisse.
