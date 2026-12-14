"""Prometheus text exporter for the local NGINX stub_status endpoint."""
from http.server import BaseHTTPRequestHandler, ThreadingHTTPServer
import re
from urllib.request import urlopen

def parse(text):
    active = re.search(r"Active connections:\s+(\d+)", text)
    totals = re.search(r"^\s*(\d+)\s+(\d+)\s+(\d+)\s*$", text, re.M)
    states = re.search(r"Reading:\s+(\d+)\s+Writing:\s+(\d+)\s+Waiting:\s+(\d+)", text)
    if not all((active, totals, states)):
        raise ValueError("Malformed stub status")
    names = ["connections_active", "connections_accepted_total", "connections_handled_total", "http_requests_total", "connections_reading", "connections_writing", "connections_waiting"]
    values = [active[1], *totals.groups(), *states.groups()]
    return "".join(f"omega_nginx_{name} {value}\n" for name,value in zip(names,values))

class Handler(BaseHTTPRequestHandler):
    def do_GET(self):
        if self.path != "/metrics":
            self.send_error(404)
            return
        try:
            with urlopen("http://127.0.0.1:8080/metrics", timeout=2) as response:
                body = ("omega_nginx_up 1\n" + parse(response.read(4096).decode())).encode()
        except (OSError, ValueError):
            body = b"omega_nginx_up 0\n"
        self.send_response(200)
        self.send_header("Content-Type", "text/plain; version=0.0.4")
        self.send_header("Content-Length", str(len(body)))
        self.end_headers()
        self.wfile.write(body)
if __name__ == "__main__":
    ThreadingHTTPServer(("0.0.0.0", 9113), Handler).serve_forever()
