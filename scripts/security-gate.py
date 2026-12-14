"""Fail closed unless every expected report is present and no CRITICAL finding exists."""
import json
import sys
from pathlib import Path
EXPECTED = ("OMEGA_NGINX_IMAGE", "OMEGA_PYTHON_IMAGE", "OMEGA_PROMETHEUS_IMAGE",
            "OMEGA_GRAFANA_IMAGE", "OMEGA_WAF_IMAGE", "protocols")
def evaluate(directory):
    total = 0
    for name in EXPECTED:
        report = json.loads((directory / (name + ".json")).read_text())
        if not isinstance(report.get("Results"), list) or not report["Results"]:
            raise ValueError(f"{name}: missing scan results")
        findings = [v for result in report["Results"] for v in (result.get("Vulnerabilities") or [])]
        critical = sum(v.get("Severity") == "CRITICAL" for v in findings)
        high = sum(v.get("Severity") == "HIGH" for v in findings)
        print(f"{name}: HIGH={high}, CRITICAL={critical}")
        for finding in findings:
            if finding.get("Severity") == "CRITICAL":
                print(f"  {finding.get('VulnerabilityID')}: {finding.get('PkgName')} {finding.get('InstalledVersion')} -> {finding.get('FixedVersion') or 'no vendor fix reported'}")
        total += critical
    print(f"Critical findings total (not deduplicated): {total}")
    return int(total != 0)
if __name__ == "__main__":
    try:
        sys.exit(evaluate(Path(sys.argv[1])))
    except (OSError, ValueError, KeyError, IndexError, TypeError) as exc:
        print(f"Security evidence unavailable: {exc}", file=sys.stderr)
        sys.exit(2)
