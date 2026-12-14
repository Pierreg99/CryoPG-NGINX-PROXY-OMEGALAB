import argparse
import re
from pathlib import Path

def generate(host: str, port: int) -> str:
    labels = host.split(".")
    if len(host) > 253 or not all(re.fullmatch(r"[A-Za-z0-9](?:[A-Za-z0-9-]{0,61}[A-Za-z0-9])?", label) for label in labels):
        raise ValueError("Invalid DNS hostname")
    if not isinstance(port, int) or isinstance(port, bool) or not 1 <= port <= 65535:
        raise ValueError("Invalid port")
    return f"location /api/ {{\n    proxy_pass http://{host}:{port}/;\n}}"

def audit(config: str) -> list[str]:
    checks = {"server_tokens off": "Hide version tokens", "limit_req_zone": "Define rate limit", "client_max_body_size": "Limit request body", "proxy_read_timeout": "Set upstream timeout", "X-Content-Type-Options": "Set security header"}
    uncommented = "\n".join(line.split("#", 1)[0] for line in config.splitlines())
    return [message for needle, message in checks.items() if needle not in uncommented]

def main():
    parser = argparse.ArgumentParser(description="OmegaLab local tools; preview and heuristic audit only")
    commands = parser.add_subparsers(dest="command", required=True)
    gen = commands.add_parser("generate")
    gen.add_argument("host")
    gen.add_argument("port", type=int)
    review = commands.add_parser("audit")
    review.add_argument("path", type=Path)
    args = parser.parse_args()
    try:
        if args.command == "generate":
            print(generate(args.host, args.port))
        else:
            findings = audit(args.path.read_text(encoding="utf-8"))
            print("\n".join(findings) if findings else "No missing markers; not a security certification.")
            return int(bool(findings))
    except (ValueError, OSError) as exc:
        parser.error(str(exc))
    return 0

if __name__ == "__main__":
    raise SystemExit(main())
